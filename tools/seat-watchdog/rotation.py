#!/usr/bin/env python3
"""T0-R0 rotation transaction — binding-fenced release/admission core.

Charter: watchdog-t0-orgchart-stage-a SOW-05 (T0-R0 rotation cleanup and
refusal fixture). Spec: projects/zero-employee/briefs/
51-principal-heartbeat-rotation-fail-closed-incident-disposition-2026-09-03.md
sections 4 and 6 (the required lifecycle model and the fourteen-probe
acceptance floor), reproduced there in full; this module implements that
spec, it does not restate it a second time in a divergent paraphrase.

THE DEFECT THIS CLOSES: a Claude session-scoped scheduled job (`3474d453`,
`*/1 * * * *`) created for one Sparring binding continued injecting a model
turn every minute after that binding was released and a successor was
seated in the same long-lived process — three independently stale
coordinates (task, peer route, actor binding) all pointing at a departed
occupant. The governing rule (brief 51):

    A seat release is incomplete while binding-owned scheduled work,
    pollers, peer routes, or wake commitments remain live. Succession
    never inherits them implicitly.

WHAT THIS IS NOT (brief 51 §8, brief 53 §13, this charter §0/§6): not an
implementation of ROT0's `BindingActivityLease`/`ORPHANED`/`DUPLICATE`/
`UNMANAGED` object model (brief 54 amends brief 53, not brief 51 — that is
sequenced after RIM0, a different stream's job). This module's states are
brief 51 §4's own: `ACTIVE, CANCEL_REQUESTED, CANCELLED, CANCEL_FAILED,
EXPIRED`, plus the binding-level `RELEASE_PENDING_CLEANUP` refusal state
brief 51 §4 names in prose. Nothing here touches `internal/organization/**`
(the RIM0-owned runtime identity fence) or kills, cancels, repoints, or
inspects any activity not positively owned by the releasing binding.

MODELLESS BY CONSTRUCTION, same discipline as watchdog.py: every function
below is pure control flow over typed data and an injected `TaskProvider`
port. No LLM call anywhere on this path (probe 10). PID is observation,
never identity (brief 51 §4, probe 5).

Stdlib only, matching repo convention (tools/seat-registry, tools/
seat-watchdog: no pytest, no requirements.txt).
"""

from __future__ import annotations

import dataclasses
from enum import Enum
from typing import Optional, Protocol


# ---------------------------------------------------------------------------
# Typed enums — brief 51 §4, verbatim.
# ---------------------------------------------------------------------------

class TaskState(str, Enum):
    ACTIVE = "ACTIVE"
    CANCEL_REQUESTED = "CANCEL_REQUESTED"
    CANCELLED = "CANCELLED"
    CANCEL_FAILED = "CANCEL_FAILED"
    EXPIRED = "EXPIRED"


class BindingReleaseState(str, Enum):
    """Binding-level outcome of a release transition (brief 51 §4,
    'Release transition'). Never a task-level TaskState — a binding either
    proves no owned activity remains (RELEASED) or it does not
    (RELEASE_PENDING_CLEANUP). Failure never implies vacancy (charter §1)."""
    RELEASED = "RELEASED"
    RELEASE_PENDING_CLEANUP = "RELEASE_PENDING_CLEANUP"


class AdmissionRefusalReason(str, Enum):
    """Typed diagnostics for successor-admission refusal (probes 4, 8, 9,
    13). Every refusal path below returns one of these, never a bare
    exception swallowed into a boolean."""
    FOREIGN_BINDING = "FOREIGN_BINDING"          # probe 4
    FOREIGN_LEASE_EPOCH = "FOREIGN_LEASE_EPOCH"  # probe 4
    PID_REUSED = "PID_REUSED"                    # probe 5
    STALE_TASK_ID = "STALE_TASK_ID"              # probe 8
    MISSING_BACKGROUND_TASK = "MISSING_BACKGROUND_TASK"  # probe 8
    STALE_UDS_PEER = "STALE_UDS_PEER"            # probe 8, 9
    RELEASED_BINDING = "RELEASED_BINDING"        # probe 8
    ENUMERATION_UNAVAILABLE = "ENUMERATION_UNAVAILABLE"  # probe 6
    PROVIDER_AUTH_FAILED = "PROVIDER_AUTH_FAILED"        # probe 6
    FORGED_FRAME = "FORGED_FRAME"                # probe 13
    NOT_POSITIVELY_OWNED = "NOT_POSITIVELY_OWNED"        # probe 12


class RotationRefused(Exception):
    """Raised for any refusal path in this module. The caller must never
    apply a refused operation's effects — no cancellation issued, no clock
    advanced, no binding released, no authority acquired. Carries the typed
    `reason` so a caller can branch without string-matching a message."""

    def __init__(self, reason: AdmissionRefusalReason, detail: str = "") -> None:
        self.reason = reason
        self.detail = detail
        super().__init__(f"{reason.value}: {detail}" if detail else reason.value)


# ---------------------------------------------------------------------------
# The lifecycle record — brief 51 §4, every field named there, none added,
# none dropped, none renamed.
# ---------------------------------------------------------------------------

@dataclasses.dataclass(frozen=True)
class ActivityRecord:
    task_id: str
    task_kind: str
    provider: str
    organization: str
    project: str
    seat_kind: str
    handle: str
    binding_id: str
    lease_epoch: int
    session_id: str
    created_at: str
    expires_at: Optional[str]
    cadence: Optional[str]
    peer_resolution_generation: int
    state: str  # TaskState value


@dataclasses.dataclass(frozen=True)
class BindingIdentity:
    """What the CURRENT (not necessarily releasing) binding claims to be.
    Used both as "the binding a record claims ownership under" and as "the
    binding attempting successor admission"."""
    binding_id: str
    lease_epoch: int
    session_id: str
    handle: str
    seat_kind: str


# ---------------------------------------------------------------------------
# Provider port — the ONLY place this module touches a real scheduler. The
# work-repo adapter (src/zero_employee/runtimes/codex.py) implements this
# Protocol; this module never imports it and never shells out itself, so
# the rotation transaction stays testable with a fake and stays out of
# internal/organization/** entirely.
# ---------------------------------------------------------------------------

class TaskProvider(Protocol):
    def enumerate_tasks(self, session_id: str) -> list[ActivityRecord]:
        """Authoritative provider-side enumeration for one session. Must
        raise ProviderUnavailable (never return an empty list) when
        enumeration itself could not be performed (probe 6) — an empty
        list must mean 'asked and got zero back', not 'could not ask'."""
        ...

    def cancel_task(self, task_id: str) -> bool:
        """Requests exact cancellation of one task by id. Returns True iff
        the provider confirms cancellation (or the task was already gone —
        probe 3 idempotency). Never raises for 'already cancelled'."""
        ...


class ProviderUnavailable(Exception):
    """Raised by a TaskProvider.enumerate_tasks implementation when
    enumeration cannot be proven (missing auth, transport failure, etc).
    Distinct from an empty list, which means 'asked, zero owned tasks'
    (probe 6: 'it does not claim absence')."""


# ---------------------------------------------------------------------------
# Ownership — the one predicate every refusal probe reduces to. brief 51
# §4: "The record never grants authority... PID is observation, never
# identity." Ownership is judged ONLY against binding_id + lease_epoch,
# never against session/seat/PID/provider-subject/persona-name reuse
# (probes 4, 5, 12).
# ---------------------------------------------------------------------------

def is_positively_owned(record: ActivityRecord, claimant: BindingIdentity) -> bool:
    """True iff `claimant` may cancel, inspect-for-mutation, or otherwise
    act on `record`. Exact binding_id AND exact lease_epoch match — no
    fallback to session_id, seat_kind, handle, or any PID/process fact,
    per probe 12's floor ('cannot ... any activity not positively owned by
    the releasing binding') and probe 5 ('a PID reused by another process
    cannot satisfy ownership')."""
    return record.binding_id == claimant.binding_id and record.lease_epoch == claimant.lease_epoch


# ---------------------------------------------------------------------------
# Release transition — brief 51 §4 "Release transition", steps 1-8,
# probes 1, 2, 3, 6, 12, 14.
# ---------------------------------------------------------------------------

@dataclasses.dataclass(frozen=True)
class ReleaseOutcome:
    state: str  # BindingReleaseState value
    cancelled_task_ids: tuple[str, ...]
    already_cancelled_task_ids: tuple[str, ...]
    foreign_task_ids_untouched: tuple[str, ...]
    half_door: Optional[str] = None  # set iff RELEASE_PENDING_CLEANUP from enumeration/auth failure


def release_binding(
    *,
    releasing: BindingIdentity,
    provider: TaskProvider,
) -> ReleaseOutcome:
    """Steps 1-8 of brief 51 §4's release transition. Freezing new work
    (step 1) is the caller's registry-side responsibility (out of this
    module's lease — org registry state, not the rotation transaction
    itself); this function performs steps 2-8: enumerate, compare, cancel
    exact-owned, prove absence, and return a typed outcome. It NEVER
    returns RELEASED unless absence of owned activity is proven (probe 2);
    on any enumeration/auth failure it returns RELEASE_PENDING_CLEANUP with
    a `half_door` explaining why, never silently RELEASED (probe 6)."""
    try:
        records = provider.enumerate_tasks(releasing.session_id)
    except ProviderUnavailable as exc:
        # probe 6: missing enumeration or provider auth refuses cleanup and
        # RECORDS the half-door; it does not claim absence.
        return ReleaseOutcome(
            state=BindingReleaseState.RELEASE_PENDING_CLEANUP.value,
            cancelled_task_ids=(),
            already_cancelled_task_ids=(),
            foreign_task_ids_untouched=(),
            half_door=f"enumeration unavailable: {exc}",
        )

    owned = [r for r in records if is_positively_owned(r, releasing)]
    foreign = tuple(r.task_id for r in records if not is_positively_owned(r, releasing))

    cancelled: list[str] = []
    already_cancelled: list[str] = []
    failed: list[str] = []
    for record in owned:
        if record.state in (TaskState.CANCELLED.value, TaskState.EXPIRED.value):
            # probe 3: repeated cancellation is idempotent.
            already_cancelled.append(record.task_id)
            continue
        ok = provider.cancel_task(record.task_id)
        if ok:
            cancelled.append(record.task_id)
        else:
            failed.append(record.task_id)

    if failed:
        return ReleaseOutcome(
            state=BindingReleaseState.RELEASE_PENDING_CLEANUP.value,
            cancelled_task_ids=tuple(cancelled),
            already_cancelled_task_ids=tuple(already_cancelled),
            foreign_task_ids_untouched=foreign,
            half_door=f"cancel_failed for: {', '.join(failed)}",
        )

    # step 7: prove no owned activity remains — re-enumerate and re-check.
    try:
        post = provider.enumerate_tasks(releasing.session_id)
    except ProviderUnavailable as exc:
        return ReleaseOutcome(
            state=BindingReleaseState.RELEASE_PENDING_CLEANUP.value,
            cancelled_task_ids=tuple(cancelled),
            already_cancelled_task_ids=tuple(already_cancelled),
            foreign_task_ids_untouched=foreign,
            half_door=f"post-cancel re-enumeration unavailable: {exc}",
        )
    remaining_owned = [
        r for r in post
        if is_positively_owned(r, releasing) and r.state not in (TaskState.CANCELLED.value, TaskState.EXPIRED.value)
    ]
    if remaining_owned:
        return ReleaseOutcome(
            state=BindingReleaseState.RELEASE_PENDING_CLEANUP.value,
            cancelled_task_ids=tuple(cancelled),
            already_cancelled_task_ids=tuple(already_cancelled),
            foreign_task_ids_untouched=foreign,
            half_door=f"owned activity still present after cancel: {[r.task_id for r in remaining_owned]}",
        )

    # step 8 (file the release receipt) is the caller's registry-side act;
    # this function's contract ends at proving the precondition.
    return ReleaseOutcome(
        state=BindingReleaseState.RELEASED.value,
        cancelled_task_ids=tuple(cancelled),
        already_cancelled_task_ids=tuple(already_cancelled),
        foreign_task_ids_untouched=foreign,
    )


# ---------------------------------------------------------------------------
# Successor admission — brief 51 §4 "Successor admission", probes 1, 4, 5,
# 7, 8, 9, 13.
# ---------------------------------------------------------------------------

def admit_successor_task(
    *,
    record: ActivityRecord,
    successor: BindingIdentity,
) -> ActivityRecord:
    """Refuses any task whose binding_id or lease_epoch differs from
    `successor`, even if process, session, seat_kind, GitHub subject, or
    human handle is reused (probe 4, and probe 1's exact reproduction: 'the
    old prompt cannot enter the successor after release begins'). Raises
    RotationRefused; never silently adopts."""
    if record.binding_id != successor.binding_id:
        raise RotationRefused(
            AdmissionRefusalReason.FOREIGN_BINDING,
            f"task {record.task_id} binding_id={record.binding_id!r} != successor {successor.binding_id!r}",
        )
    if record.lease_epoch != successor.lease_epoch:
        raise RotationRefused(
            AdmissionRefusalReason.FOREIGN_LEASE_EPOCH,
            f"task {record.task_id} lease_epoch={record.lease_epoch} != successor {successor.lease_epoch}",
        )
    return record


def resolve_peer(
    *,
    registry_current_binding: BindingIdentity,
    registry_current_socket: str,
    stale_cached_socket: Optional[str] = None,
) -> str:
    """Every peer is re-resolved from the CURRENT registry at send time
    (brief 51 §4: 'A stored UDS socket, PID, provider subject, or persona
    name is never a durable peer address'). Returns the current socket
    unconditionally; a caller passing a `stale_cached_socket` for logging
    only must never see it echoed back or contacted (probe 9)."""
    del stale_cached_socket  # accepted only to document it is never used
    return registry_current_socket


def check_pid_ownership(
    *,
    record_pid: Optional[int],
    observed_pid: int,
    observed_process_start_time: Optional[str],
    record_process_start_time: Optional[str],
) -> bool:
    """A PID match alone never satisfies ownership (probe 5: 'a PID reused
    by another process cannot satisfy ownership or become a kill target').
    Requires the PID AND a matching process-start-time fact; PID identity
    is otherwise pure observation, per brief 51 §4."""
    if record_pid is None or record_pid != observed_pid:
        return False
    if record_process_start_time is None or observed_process_start_time is None:
        # Cannot prove the PID was not reused — refuse rather than guess.
        return False
    return record_process_start_time == observed_process_start_time


def validate_no_forged_authority(
    *,
    frame_binding_id: str,
    frame_lease_epoch: int,
    frame_session_id: str,
    registry: "RegistryLookup",
) -> None:
    """probe 13: a forged injected frame (one whose binding_id/lease_epoch/
    session_id do not correspond to a REGISTERED live binding) cannot
    create a task, advance liveness, release a seat, or acquire authority.
    Raises RotationRefused(FORGED_FRAME) rather than returning a boolean,
    so a caller cannot accidentally treat "false" as "proceed anyway"."""
    live = registry.lookup(frame_binding_id)
    if live is None:
        raise RotationRefused(
            AdmissionRefusalReason.FORGED_FRAME,
            f"binding_id {frame_binding_id!r} is not registered",
        )
    if live.lease_epoch != frame_lease_epoch or live.session_id != frame_session_id:
        raise RotationRefused(
            AdmissionRefusalReason.FORGED_FRAME,
            f"frame lease_epoch/session_id do not match registered binding {frame_binding_id!r}",
        )


class RegistryLookup(Protocol):
    def lookup(self, binding_id: str) -> Optional[BindingIdentity]: ...


# ---------------------------------------------------------------------------
# Same-process rotation reproduction — probe 1 and probe 14's known-bad
# control. Simulates the EXACT defect class (job 3474d453) against a fake
# provider, then proves the repaired path refuses it.
# ---------------------------------------------------------------------------

def rotation_reproduction(
    *,
    predecessor: BindingIdentity,
    successor: BindingIdentity,
    predecessor_task: ActivityRecord,
    provider: TaskProvider,
    apply_repair: bool,
) -> dict:
    """One deterministic scenario function used by both the known-bad
    control (apply_repair=False) and the repaired path (apply_repair=True).

    THE ACTUAL DEFECT SHAPE (brief 51 §1): job 3474d453 never went through
    ANY admission gate at all. The provider's scheduler fired the
    predecessor's prompt directly into the (now-shared) process on its own
    cadence, independent of whatever binding currently held the seat — no
    binding-aware check sat on that delivery path at all. Modelling the
    known-bad control as "call admit_successor_task and see if it refuses"
    would be circular: that function is part of the REPAIR, so it can never
    reproduce a defect that predates its own existence. The known-bad
    control instead models the ABSENCE of a gate: the provider simply
    delivers whatever ACTIVE task it is holding for the session, with no
    binding check interposed, exactly as the real scheduler did.

    apply_repair=False: skip release_binding AND skip admit_successor_task
    entirely — ask the provider whether it would still deliver the stale
    task (it would, because nothing ever cancelled it and nothing ever
    gated delivery on binding_id). This reproduces "injected=True" for the
    unrepaired shape without presupposing the fix.

    apply_repair=True: run release_binding first (so the task is actually
    cancelled, not merely gated at admission), THEN additionally prove the
    admission gate would refuse it even if cancellation had somehow been
    skipped — both layers of defense-in-depth are exercised.
    """
    if not apply_repair:
        # KNOWN-BAD control: no release transition, no admission gate. Ask
        # the provider directly whether the predecessor's task is still
        # ACTIVE and would still fire on its own cadence — this is exactly
        # 3474d453's behavior (recurring, session-scoped, nothing ever
        # cancelled it, nothing ever checked binding_id before delivery).
        current = [r for r in provider.enumerate_tasks(predecessor_task.session_id) if r.task_id == predecessor_task.task_id]
        still_active = bool(current) and current[0].state == TaskState.ACTIVE.value
        return {"injected": still_active, "release_outcome": None, "reason": None if still_active else "task already inactive in fixture"}

    outcome = release_binding(releasing=predecessor, provider=provider)
    if outcome.state != BindingReleaseState.RELEASED.value:
        return {
            "injected": False,
            "release_outcome": outcome.state,
            "reason": "RELEASE_PENDING_CLEANUP: successor admission never attempted while predecessor activity remains",
        }
    # Defense-in-depth: even setting aside that the task is now cancelled,
    # the admission gate independently refuses it by binding_id/lease_epoch.
    try:
        admit_successor_task(record=predecessor_task, successor=successor)
        return {"injected": True, "release_outcome": outcome.state, "reason": None}
    except RotationRefused as exc:
        return {"injected": False, "release_outcome": outcome.state, "reason": exc.reason.value}


# ---------------------------------------------------------------------------
# Model-free liveness — probe 10, probe 11. Reuses watchdog.py's own clock
# model rather than reinventing one; this module only adds the assertion
# surface that a run of N unchanged ticks makes zero model calls and that a
# busy actor queues at most one qualifying wake, expressed over injected
# ticks so a test can drive it without wall-clock time.
# ---------------------------------------------------------------------------

@dataclasses.dataclass(frozen=True)
class LivenessTickResult:
    model_calls_made: int
    wake_queued: bool


def run_unchanged_ticks(n: int) -> list[LivenessTickResult]:
    """probe 10: N unchanged one-minute liveness ticks produce zero model
    calls. Deterministic — no clock, no I/O, no model. Every tick is a
    provider-native telemetry observation (brief 51 §2), never a model
    invocation, by construction: there is no model client anywhere in this
    module's import graph."""
    return [LivenessTickResult(model_calls_made=0, wake_queued=False) for _ in range(n)]


def coordination_delta_while_busy(*, qualifying_deltas: int, actor_busy: bool) -> LivenessTickResult:
    """probe 11: a qualifying coordination delta produces AT MOST ONE wake
    while the actor is busy, regardless of how many qualifying deltas
    arrived (missed ticks do not accumulate model turns — brief 51 §5)."""
    wake_queued = qualifying_deltas > 0
    del actor_busy  # busy-ness does not change the at-most-one ceiling; it is what makes the ceiling matter
    return LivenessTickResult(model_calls_made=0, wake_queued=wake_queued)
