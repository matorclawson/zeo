#!/usr/bin/env python3
"""Seat watchdog — deterministic sweep/reconciliation core (C2, T0 core).

Extends the T0 charter (SOW-01, watchdog-t0-orgchart-stage-a, checkpoint C2).
Read the SOW before changing behavior, not this docstring:
  projects/zero-employee/sow/watchdog-t0-orgchart-stage-a/
    watchdog-t0-orgchart-stage-a-SOW-01-consolidated-charter-lease-and-fifty-probe-ledger.md

WHAT THIS MODULE IS: the pure, injectable-clock, injectable-storage engine
that decides, on every 60-second sweep tick, whether a seat is due a probe,
whether a queued probe should fire now or wait, whether a receipt satisfies
its typed contract, and whether a stall episode has already been reported
(so it is not reported twice). It never calls a frontier model. It never
shells out to `gh` on the sweep path (that is `inbox.py`'s job, invoked
separately and only for the 30-second inbox-scan schedule). It never grants,
releases, re-seats, merges, approves, or mutates a work repository — SOW-01
Stage A probe 16 and watchdog probes 23/35 forbid exactly that, and there is
no verb anywhere in this file or its CLI that does any of those things.

THREE CLOCKS (SOW-01 §4.1, R-HB1 — "three", not "four"):
  liveness  — last_runtime_heartbeat_at  — advances on PONG only.
  contact   — last_accountable_contact_at — advances on NO_MATERIAL_CHANGE
              or any accepted StatusReceipt.
  progress  — last_material_progress_at  — advances only on durable evidence
              (a commit, a filed SOW/ruling, an accepted receipt with
              material=true) — never inferred from liveness or contact.

EIGHT NON-COLLAPSIBLE FIELDS (SOW-01 §4.1, file 28 §2):
  last_runtime_heartbeat_at, last_accountable_contact_at,
  last_material_progress_at, last_occupancy_change_at, last_inbox_read_at,
  last_durable_act_at, next_update_due_at, projection_cutoff.
`last_durable_act_at` is the only field a compact label may call "last
active" (a heartbeat is not a durable act). This module owns the first
three plus `next_update_due_at`; `last_occupancy_change_at`,
`last_inbox_read_at`, `last_durable_act_at` and `projection_cutoff` are
C3/C1 territory (presence projection, resolver) and are only *read* here
where the busy-safe SLA needs them, never written.

MODELLESS BY CONSTRUCTION (probes 18, 21, 33): every function in this file
that decides whether a probe is due, whether a receipt is valid, or whether
an incident should be raised is pure Python control flow over typed data —
no LLM call anywhere on this path. `ollama_parse.py` is the ONLY place a
local model appears, and only to parse free-text receipt prose into typed
fields; it refuses rather than guesses (probe 22).

Stdlib only. No secret is ever accepted as an argument or written to any
journal, log, plist or incident envelope (probe 30) — see `redact()`.
"""

from __future__ import annotations

import dataclasses
import json
import re
import uuid
from datetime import datetime, timedelta, timezone
from enum import Enum
from typing import Optional

# ---------------------------------------------------------------------------
# Schedules (SOW-01 §5.5, file 25 §5) — binding constants, not tunables.
# ---------------------------------------------------------------------------

SWEEP_INTERVAL_SECONDS = 60
INBOX_SCAN_INTERVAL_SECONDS = 30
PROBE_DUE_AFTER_SECONDS = 60 * 60          # 60 min since last qualifying event
RECEIPT_SLA_SECONDS = 10 * 60              # 10 min after confirmed idle-safe delivery
AT_RISK_SECONDS = 90 * 60                  # 90 min
STALLED_SECONDS = 120 * 60                 # 120 min

LAUNCHAGENT_LABEL = "org.zeroemployee.watchdog"

# ---------------------------------------------------------------------------
# Secret redaction (hard constraint: no secret in argv, plist, logs, journal,
# or incident envelope — probe 30). Reused pattern from
# tools/seat-registry/resolve_membership.py's _redact, kept independent on
# purpose: this module must fail closed even if that sibling module changes.
# ---------------------------------------------------------------------------

_SECRET_PATTERNS = [
    re.compile(r"gh[pousr]_[A-Za-z0-9]{20,}"),          # GitHub classic PAT prefixes
    re.compile(r"github_pat_[A-Za-z0-9_]{20,}"),         # GitHub fine-grained PAT
    re.compile(r"(?i)\bbearer\s+[A-Za-z0-9._-]{10,}"),   # generic bearer token
    re.compile(r"(?i)\bsk-[A-Za-z0-9]{20,}"),            # generic API-key shape
]


def redact(text: str) -> str:
    if text is None:
        return text
    for pattern in _SECRET_PATTERNS:
        text = pattern.sub("[REDACTED]", text)
    return text


def _utc_now_iso() -> str:
    return datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")


def _parse_iso(value: str) -> datetime:
    v = value.replace("Z", "+00:00")
    dt = datetime.fromisoformat(v)
    if dt.tzinfo is None:
        dt = dt.replace(tzinfo=timezone.utc)
    return dt


# ---------------------------------------------------------------------------
# Typed enums
# ---------------------------------------------------------------------------

class BindingHealth(str, Enum):
    HEALTHY = "HEALTHY"
    AT_RISK = "AT_RISK"
    STALLED = "STALLED"
    UNRESPONSIVE = "UNRESPONSIVE"


class ProbeReason(str, Enum):
    DEADLINE_60M = "DEADLINE_60M"
    MISSED_TICK_COALESCED = "MISSED_TICK_COALESCED"
    QUEUED_AFTER_BUSY = "QUEUED_AFTER_BUSY"


class ReceiptKind(str, Enum):
    PONG = "PONG"
    NO_MATERIAL_CHANGE = "NO_MATERIAL_CHANGE"
    STATUS = "STATUS"           # carries state incl. BLOCKED, requires typed fields
    DELIVERY_FAILURE = "DELIVERY_FAILURE"


class ReceiptState(str, Enum):
    AVAILABLE = "AVAILABLE"
    BUSY = "BUSY"
    BLOCKED = "BLOCKED"


# ---------------------------------------------------------------------------
# Typed data model: StatusProbe / StatusReceipt / journal entries
# ---------------------------------------------------------------------------

@dataclasses.dataclass(frozen=True)
class StatusProbe:
    """One outbound wake. `occurrence_id` is stable across scheduler
    restarts for the SAME logical due-event (probe 5): it is derived from
    (instance_id, lease_epoch, due_at-rounded-to-tick), not minted fresh
    per delivery attempt."""
    probe_id: str
    occurrence_id: str
    instance_id: str
    lease_epoch: int
    seat: str
    reasons: tuple[str, ...]        # ProbeReason values; probe 15 allows >1
    created_at: str
    delivered_at: Optional[str] = None
    # Untrusted mailbox text NEVER lands here as prose (probe 8/34) — only
    # opaque references and counts.
    mailbox_refs: tuple[str, ...] = ()
    mailbox_unread_count: int = 0

    def to_prompt_fields(self) -> dict:
        """The only thing that may reach a wake prompt: refs and counts.
        Never raw mailbox body text (probe 8), never an issue-comment body
        that names a seat (probe 34) beyond an opaque reference token."""
        return {
            "probe_id": self.probe_id,
            "reasons": list(self.reasons),
            "mailbox_refs": list(self.mailbox_refs),
            "mailbox_unread_count": self.mailbox_unread_count,
        }


@dataclasses.dataclass(frozen=True)
class StatusReceipt:
    receipt_id: str
    probe_id: Optional[str]         # None for a spontaneous PONG/NMC, not a probe reply
    occurrence_id: Optional[str]
    instance_id: str
    lease_epoch: int
    kind: str                       # ReceiptKind
    state: Optional[str] = None     # ReceiptState, required when kind == STATUS
    blocker_owner: Optional[str] = None
    blocker_evidence: Optional[str] = None
    next_wake_at: Optional[str] = None
    material: bool = False
    received_at: str = ""


class ReceiptRefused(Exception):
    """Raised by validate_receipt for a receipt that fails its typed
    contract (probe 13, probe 22). The caller must never apply a refused
    receipt's effects — no clock advances, no state changes."""


def validate_receipt(receipt: StatusReceipt, current_epoch: int) -> None:
    """Fail-closed structural validation. Raises ReceiptRefused; never
    guesses a missing field (probe 13, probe 22)."""
    if receipt.lease_epoch != current_epoch:
        # watchdog probe 7 / probe 16: wrong or stale epoch answers refuse.
        raise ReceiptRefused(
            f"receipt lease_epoch={receipt.lease_epoch} != current_epoch={current_epoch}"
        )
    if receipt.kind == ReceiptKind.STATUS.value:
        if receipt.state is None:
            raise ReceiptRefused("STATUS receipt missing required field: state")
        if receipt.state == ReceiptState.BLOCKED.value:
            missing = [
                name for name, val in (
                    ("blocker_owner", receipt.blocker_owner),
                    ("blocker_evidence", receipt.blocker_evidence),
                    ("next_wake_at", receipt.next_wake_at),
                )
                if not val
            ]
            if missing:
                # probe 13: BLOCKED without owner/evidence/next-wake is refused.
                raise ReceiptRefused(
                    f"BLOCKED receipt missing required field(s): {', '.join(missing)}"
                )
    elif receipt.kind not in (ReceiptKind.PONG.value, ReceiptKind.NO_MATERIAL_CHANGE.value,
                               ReceiptKind.DELIVERY_FAILURE.value):
        raise ReceiptRefused(f"unknown receipt kind: {receipt.kind!r}")


# ---------------------------------------------------------------------------
# Clock model — pure function of (prior clocks, event). Never mutates a
# clock the event's kind does not own (probes 39, 40, 41).
# ---------------------------------------------------------------------------

@dataclasses.dataclass
class Clocks:
    last_runtime_heartbeat_at: Optional[str] = None
    last_accountable_contact_at: Optional[str] = None
    last_material_progress_at: Optional[str] = None


def apply_receipt_to_clocks(clocks: Clocks, receipt: StatusReceipt) -> Clocks:
    """Returns a NEW Clocks (never mutates in place, so a caller cannot
    accidentally advance a clock as a side effect of merely inspecting one).
    Assumes `receipt` has already passed validate_receipt."""
    at = receipt.received_at
    out = dataclasses.replace(clocks)
    if receipt.kind == ReceiptKind.PONG.value:
        # probe 39: liveness advances; contact and progress do not.
        out.last_runtime_heartbeat_at = at
    elif receipt.kind == ReceiptKind.NO_MATERIAL_CHANGE.value:
        # probe 40 / probe 2: contact advances only; progress age continues.
        out.last_accountable_contact_at = at
        out.last_runtime_heartbeat_at = at  # a receipt is itself live evidence
    elif receipt.kind == ReceiptKind.STATUS.value:
        out.last_accountable_contact_at = at
        out.last_runtime_heartbeat_at = at
        if receipt.material:
            # probe 41: commit/evidence advances progress but not liveness
            # ALONE — here it is bundled with a receipt so contact/liveness
            # also legitimately advance from the receipt itself; the
            # governing case for "progress without a fresh heartbeat" is
            # exercised directly in tests via a durable-evidence event that
            # carries no receipt at all (see apply_durable_evidence below).
            out.last_material_progress_at = at
    return out


def apply_durable_evidence(clocks: Clocks, at: str) -> Clocks:
    """Progress-only advance with NO liveness/contact side effect — this is
    probe 41's precise shape: "commit/evidence advances progress but not
    runtime liveness." A commit lands from git history, not from a
    heartbeat, so this path takes no receipt at all."""
    out = dataclasses.replace(clocks)
    out.last_material_progress_at = at
    return out


# ---------------------------------------------------------------------------
# Busy state — declared long-running command in progress. The sweep must
# never interrupt one (floor probe 3).
# ---------------------------------------------------------------------------

@dataclasses.dataclass
class RuntimeState:
    busy: bool = False
    busy_declared_command: Optional[str] = None
    busy_since: Optional[str] = None
    busy_deadline: Optional[str] = None   # optional declared deadline


def is_idle_or_deadline(runtime: RuntimeState, now: datetime) -> bool:
    """R-HB4 busy exemption: IDLE, or a declared deadline has passed."""
    if not runtime.busy:
        return True
    if runtime.busy_deadline:
        return now >= _parse_iso(runtime.busy_deadline)
    return False


# ---------------------------------------------------------------------------
# Durable polling cursor / journal entry (append-only; scheduler-restart
# safe — probe 5).
# ---------------------------------------------------------------------------

@dataclasses.dataclass
class Cursor:
    """Durable state surviving scheduler restarts. `pending_probe` is set
    the instant a probe is CREATED (before delivery) so a restart between
    creation and delivery redelivers the SAME probe_id/occurrence_id
    (probe 5) instead of minting a new one."""
    instance_id: str
    lease_epoch: int
    last_tick_at: Optional[str] = None
    last_qualifying_event_at: Optional[str] = None
    pending_probe: Optional[StatusProbe] = None
    missed_ticks_since_last_delivery: int = 0
    last_incident_id_for_stall: Optional[str] = None
    incident_open: bool = False
    last_inbox_scan_ok_at: Optional[str] = None
    inbox_health: str = "OK"          # OK | AUTH_REQUIRED | UNKNOWN
    last_inbox_findings: tuple[str, ...] = ()


def occurrence_id_for(instance_id: str, lease_epoch: int, due_at_bucket: str) -> str:
    """Deterministic (not random) so the SAME logical due-event always
    produces the SAME occurrence_id, which is exactly what probe 5 needs:
    a scheduler restart between probe creation and delivery must not mint a
    second id for the same occurrence."""
    return f"occ-{instance_id}-{lease_epoch}-{due_at_bucket}"


def _bucket_to_tick(dt: datetime) -> str:
    """Round down to the sweep tick boundary so jitter within one tick
    still maps to the same bucket (supports probe 4's coalescing)."""
    epoch = int(dt.timestamp())
    bucket = epoch - (epoch % SWEEP_INTERVAL_SECONDS)
    return str(bucket)


# ---------------------------------------------------------------------------
# The sweep: the ONE function a 60-second tick calls. Deterministic. No
# model call anywhere in this function or anything it calls (probes 18, 21).
# ---------------------------------------------------------------------------

@dataclasses.dataclass
class SweepResult:
    now: str
    binding_health: str
    probe_to_deliver: Optional[StatusProbe]
    cursor_out: Cursor
    incident_raised: Optional[dict]
    operator_notification: Optional[dict]
    model_calls_made: int = 0        # asserted == 0 by every healthy-day test


def compute_binding_health(clocks: Clocks, now: datetime) -> str:
    """Health is driven by the LIVENESS clock only (heartbeat cadence),
    per the dossier's probe 1 wording ('emits PONG... but no evidence for
    120 minutes'). Contact/progress staleness is a separate, non-blocking
    concern surfaced elsewhere (presence projection, C3), not folded into
    this binding-health enum."""
    reference = clocks.last_runtime_heartbeat_at or clocks.last_accountable_contact_at
    if reference is None:
        return BindingHealth.STALLED.value
    age = (now - _parse_iso(reference)).total_seconds()
    if age >= STALLED_SECONDS:
        return BindingHealth.STALLED.value
    if age >= AT_RISK_SECONDS:
        return BindingHealth.AT_RISK.value
    return BindingHealth.HEALTHY.value


def sweep_tick(
    *,
    now: datetime,
    cursor: Cursor,
    clocks: Clocks,
    runtime: RuntimeState,
    mailbox_refs: tuple[str, ...] = (),
    mailbox_unread_count: int = 0,
    quiet_hours: bool = False,
    material_deadline_override: bool = False,
) -> SweepResult:
    """One deterministic 60-second evaluation. Pure function of its inputs;
    callers own persistence. Model calls made: always 0 (probe 18/21)."""
    now_iso = now.strftime("%Y-%m-%dT%H:%M:%SZ")
    cursor_out = dataclasses.replace(cursor, last_tick_at=now_iso)
    binding_health = compute_binding_health(clocks, now)

    # --- floor probe 3 + probe 4: busy-safe queued/coalesced wakes -------
    reference = clocks.last_runtime_heartbeat_at or clocks.last_accountable_contact_at
    due = False
    reasons: list[str] = []
    if reference is None or (now - _parse_iso(reference)).total_seconds() >= PROBE_DUE_AFTER_SECONDS:
        due = True
        reasons.append(ProbeReason.DEADLINE_60M.value)

    probe_to_deliver: Optional[StatusProbe] = None

    if cursor.pending_probe is not None:
        # probe 5: a probe already exists for this occurrence (created but
        # maybe not delivered across a restart). Redeliver the SAME object,
        # never mint a second one.
        probe_to_deliver = cursor.pending_probe
    elif due:
        if not is_idle_or_deadline(runtime, now):
            # floor probe 3: runtime busy on a declared command -> no
            # interruption. Coalesce: bump the missed-tick counter, do not
            # create a probe yet; probe 4 collapses N missed ticks into one.
            cursor_out.missed_ticks_since_last_delivery += 1
        else:
            bucket = _bucket_to_tick(now)
            occ = occurrence_id_for(cursor.instance_id, cursor.lease_epoch, bucket)
            missed = cursor.missed_ticks_since_last_delivery
            if missed > 0 and ProbeReason.MISSED_TICK_COALESCED.value not in reasons:
                # Probe 15: two due causes for one seat -> ONE probe
                # carrying BOTH reasons. Append, never overwrite -- a prior
                # bug here replaced `reasons` outright and silently dropped
                # DEADLINE_60M whenever a coalesced miss was also present.
                reasons.append(ProbeReason.MISSED_TICK_COALESCED.value)
            probe_to_deliver = StatusProbe(
                probe_id=f"probe-{uuid.uuid5(uuid.NAMESPACE_URL, occ)}",
                occurrence_id=occ,
                instance_id=cursor.instance_id,
                lease_epoch=cursor.lease_epoch,
                seat=cursor.instance_id,
                reasons=tuple(reasons),
                created_at=now_iso,
                mailbox_refs=mailbox_refs,
                mailbox_unread_count=mailbox_unread_count,
            )
            cursor_out.pending_probe = probe_to_deliver
            cursor_out.missed_ticks_since_last_delivery = 0

    # --- stall incident: ONE coalesced incident per stall episode --------
    incident_raised = None
    if binding_health == BindingHealth.STALLED.value:
        if not cursor.incident_open:
            incident_id = f"incident-{cursor.instance_id}-{cursor.lease_epoch}-{now_iso}"
            incident_raised = {
                "incident_id": incident_id,
                "instance_id": cursor.instance_id,
                "lease_epoch": cursor.lease_epoch,
                "opened_at": now_iso,
                "reason": "STALLED",
            }
            cursor_out.incident_open = True
            cursor_out.last_incident_id_for_stall = incident_id
        # else: already-open incident for this episode -> no second one
        # (probe: "one coalesced incident per stall episode").
    else:
        cursor_out.incident_open = False

    # --- operator notification policy -------------------------------------
    operator_notification = None
    if binding_health == BindingHealth.HEALTHY.value:
        # probe 18/33 floor: healthy fleet -> zero Operator notifications.
        operator_notification = None
    elif quiet_hours and not material_deadline_override:
        # probe 17: quiet hours -> internal transition on time, Operator
        # notification WAITS unless a material deadline policy overrides.
        operator_notification = None
    elif incident_raised is not None:
        operator_notification = {"incident_id": incident_raised["incident_id"], "deferred": False}

    return SweepResult(
        now=now_iso,
        binding_health=binding_health,
        probe_to_deliver=probe_to_deliver,
        cursor_out=cursor_out,
        incident_raised=incident_raised,
        operator_notification=operator_notification,
        model_calls_made=0,
    )


def acknowledge_delivery(cursor: Cursor, probe: StatusProbe, delivered_at: str) -> Cursor:
    """Marks the pending probe delivered. Still retained until a receipt
    reconciles it (probe 6: delivery succeeds but receipt is lost -> must
    reconcile before redelivery, never two responses/effects)."""
    delivered_probe = dataclasses.replace(probe, delivered_at=delivered_at)
    return dataclasses.replace(cursor, pending_probe=delivered_probe)


def reconcile_receipt(
    cursor: Cursor, receipt: StatusReceipt, current_epoch: int
) -> tuple[Cursor, StatusReceipt]:
    """The one path that clears cursor.pending_probe. Validates first
    (raises ReceiptRefused, cursor untouched, on any typed-contract
    failure or epoch mismatch — probes 7, 13, 16, 22). On success, clears
    the pending probe so a lost-then-resent receipt cannot double-apply
    (probe 6): once occurrence_id is cleared, a second receipt for the same
    occurrence_id is recognized as a duplicate delivery of an already-
    reconciled outcome, not a new event."""
    validate_receipt(receipt, current_epoch)
    if cursor.pending_probe is not None and receipt.occurrence_id == cursor.pending_probe.occurrence_id:
        cursor = dataclasses.replace(cursor, pending_probe=None)
    return cursor, receipt


def late_response_after_unresponsive(
    receipt: StatusReceipt, retained_epoch_at_unresponsive: int, current_epoch: int
) -> dict:
    """watchdog probe 16 (NOT Stage A probe 16 — SOW-01 §5.2 bans the
    unqualified string): a response arriving after the UNRESPONSIVE
    transition, from the OLD epoch, is retained as LATE EVIDENCE. It never
    reactivates the lease and it never advances any clock as if it were a
    live receipt. Returns a typed 'late evidence' record; the caller must
    NOT call reconcile_receipt with this receipt against the current
    epoch — the epoch mismatch inside validate_receipt would refuse it
    outright, which is correct, but the caller still owes a durable trace
    that the late bytes were seen and archived rather than silently
    dropped."""
    return {
        "kind": "LATE_EVIDENCE_OLD_EPOCH",
        "receipt_id": receipt.receipt_id,
        "old_epoch": receipt.lease_epoch,
        "epoch_at_unresponsive": retained_epoch_at_unresponsive,
        "current_epoch": current_epoch,
        "lease_reactivated": False,
        "note": "retained as late evidence per watchdog probe 16; no clock advanced, no lease reactivated",
    }
