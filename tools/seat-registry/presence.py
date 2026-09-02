#!/usr/bin/env python3
"""Presence projection — G-D checkpoint (C3).

Extends `tools/seat-registry/` (imports `resolve_membership.py`, which
imports `render_orgchart.py` — same parser, same fold rules, same journal;
this module adds a THIRD layer, it does not re-parse anything). Read the SOW
before changing behavior, not this docstring:
  projects/zero-employee/sow/watchdog-t0-orgchart-stage-a/
    watchdog-t0-orgchart-stage-a-SOW-01-consolidated-charter-lease-and-fifty-probe-ledger.md
  projects/zero-employee/briefs/26-principal-orgchart-presence-and-watchdog-t0-amendment-2026-09-01.md
    (digest c01cc6293b2c90f63f1ac051f456fbb84ebbe077b317c82805ac6a5b630f974d)
  projects/zero-employee/briefs/28-principal-gap-gd-presence-projection-incorporation-2026-09-01.md
    (digest bf0fe3bf838dae50917b8dd4c2e639e57f8f0864cca7145487e8354de91f9387)

ONE TYPED INPUT, THREE RENDERERS (probe 50). `derive_presence()` is the ONLY
function that decides a public state or reads a clock into a compact label.
`render_markdown()` and `render_json()` are pure formatters over its output —
neither one branches on a clock value or an occupancy fact that
`derive_presence()` did not already resolve. The (future) Console R0
`SeatPresence` object is the same `PresenceResult.to_seat_presence()` dict a
third renderer would format differently, not a second derivation. If a future
edit makes any renderer compute a state or clock itself instead of reading it
from `PresenceResult`, that edit breaks probe 50 and must not land under this
SOW.

THREE CLOCKS, NOT FOUR (SOW-01 SS4.1, R-HB1). The load-bearing split remains
runtime liveness / accountable contact / material progress, exactly as C2's
`tools/seat-watchdog/watchdog.py` models it (`Clocks` there owns the first
three; this module owns the remaining four generated-view fields:
`last_occupancy_change_at`, `last_inbox_read_at`, `last_durable_act_at`,
`projection_cutoff` — file 28 SS2 draws that line explicitly). See
`PresenceClocks` below for the full eight-field, non-collapsible set. Do not
write "four clocks" anywhere in this module.

FIVE PUBLIC STATES, PLUS FAIL-CLOSED (file 28 SS1, verbatim table):
  VACANT                       defined seat; no current occupancy and no
                                pending RELEASED/ENDED-awaiting-successor
  OCCUPIED-ACTIVE               one occupant; recent durable act or valid
                                WORKING/READY_TO_DELIVER; no overdue response
  OCCUPIED-QUIET                 one occupant; inside SLA or valid
                                AVAILABLE/WAITING/BLOCKED/NO_MATERIAL_CHANGE
  OCCUPIED-UNRESPONSIVE          one occupant; R-HB5 recorded response
                                failure; occupancy remains in force
  RELEASED-AWAITING-SUCCESSOR    latest controlled transition is
                                ENDED/RELEASED and no successor claim follows
  AMBIGUOUS / UNKNOWN            fail-closed refusal outcomes, never
                                omitted merely to keep a five-state UI
                                exhaustive (file 28 SS1)

GRANTS NOTHING (probe 47, carried forward from C1's Stage A probe 16 — see
that module's docstring for the fuller statement). This module has no verb
that claims, releases, re-seats, approves or merges. `derive_presence` is
read-only: it is a pure function of `PresenceInput` and produces a
`PresenceResult`; nothing it returns is a lease/grant token, and every
occupant row it emits keeps the `authority_class` the resolver already
stamped (`LEGACY_UNLEASED` in T0 — never invented here, never upgraded here).

GENERATED VIEWS ARE DISPOSABLE, NEVER COMMITTED (SOW-01 SS3, file 28 SS3).
`write_views()` writes `.zeo/orgchart-presence.md` and
`.zeo/orgchart-presence.json` at runtime. `.zeo/` is not leased under this
checkpoint and is already gitignored; nothing in this module or its CLI ever
calls `git add` on those paths, and the test suite asserts they stay
untracked after a run.

Usage:
    presence.py render --seat <seat> --project <project> [--repo O/N] [--issue N]
                        [--out-dir DIR] [--no-write]
    presence.py render --seat <seat> --project <project> --from-file PATH
                        --clocks-file PATH [--out-dir DIR] [--no-write]

`--from-file` mirrors `resolve_membership.py`'s fixture entry point: a JSON
array of GitHub-API-shaped comment objects, no network. `--clocks-file` is
this module's own fixture entry point for the evidence `resolve_membership`
does not carry — availability, binding health, and the four generated-view
fields — shaped exactly like `PresenceInput.clocks`/`availability`/
`binding_health` fields below (see fixtures/clocks-*.json for real examples).
Omitting `--clocks-file` in fixture mode is a refusal (exit 1): a presence
render with no clock evidence at all is not the same as one that legitimately
observed no evidence yet, and this module never fabricates the difference.

Stdlib only. No secret is ever accepted as an argument or emitted in output
(reuses `resolve_membership.redact`-equivalent pattern independently, same
discipline as watchdog.py: this module fails closed even if a sibling
changes).
"""

from __future__ import annotations

import dataclasses
import hashlib
import json
import pathlib
import re
import sys
from datetime import datetime, timezone
from typing import Optional

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import resolve_membership as rm  # noqa: E402  (sibling module — reused, not re-derived)

SCHEMA_VERSION = 1

# ---------------------------------------------------------------------------
# Secret redaction — independent copy of the pattern in resolve_membership.py
# and watchdog.py, kept independent on purpose (same rationale watchdog.py
# states: this module must fail closed even if a sibling module changes).
# ---------------------------------------------------------------------------

_SECRET_PATTERNS = [
    re.compile(r"gh[pousr]_[A-Za-z0-9]{20,}"),
    re.compile(r"github_pat_[A-Za-z0-9_]{20,}"),
    re.compile(r"(?i)\bbearer\s+[A-Za-z0-9._-]{10,}"),
    re.compile(r"(?i)\bsk-[A-Za-z0-9]{20,}"),
]


def redact(text: str) -> str:
    if text is None:
        return text
    for pattern in _SECRET_PATTERNS:
        text = pattern.sub("[REDACTED]", text)
    return text


def _utc_now_iso() -> str:
    return datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")


# ---------------------------------------------------------------------------
# Typed input — the ONE structure both renderers (and the future R0 fixture)
# consume. Nothing downstream of this dataclass re-reads raw comment bytes.
# ---------------------------------------------------------------------------

@dataclasses.dataclass(frozen=True)
class PresenceClocks:
    """The eight non-collapsible fields (SOW-01 SS4.1; file 28 SS2). None of
    these may be dropped, renamed, or folded into a ninth "last active"
    field — there is no unqualified "last active" field anywhere (file 26
    SS5)."""
    last_runtime_heartbeat_at: Optional[str] = None
    last_accountable_contact_at: Optional[str] = None
    last_material_progress_at: Optional[str] = None
    last_occupancy_change_at: Optional[str] = None
    last_inbox_read_at: Optional[str] = None
    last_durable_act_at: Optional[str] = None
    next_update_due_at: Optional[str] = None
    projection_cutoff: Optional[str] = None

    def to_dict(self) -> dict:
        return dataclasses.asdict(self)


@dataclasses.dataclass(frozen=True)
class PresenceInput:
    """One typed input to `derive_presence`. Everything a renderer needs,
    already resolved by the resolver / caller — this module adds ZERO new
    fact-finding of its own about occupancy (that stays resolve_membership's
    job); it only maps resolved facts onto the five-state public vocabulary
    and assembles the eight-field clock block.
    """
    seat: str
    project: str
    cutoff: str
    # Occupancy axis, straight from resolve_membership: one of VACANT,
    # OCCUPIED_LEGACY_UNLEASED, AMBIGUOUS, AUTH_REQUIRED, UNKNOWN.
    resolver_state: str
    occupants: tuple[dict, ...] = ()          # resolver's own occupant rows
    findings: tuple[str, ...] = ()
    # Released-awaiting-successor evidence (file 28 SS1/SS4): the seat's most
    # recent non-ACTIVE row (RELEASED/ENDED/TERMINATED/SUPERSEDED), if the
    # current resolver_state is VACANT and this is the newest event on the
    # seat/project. None when there is no such row, or a successor claim is
    # already the newest event (in which case resolver_state is OCCUPIED and
    # this field is irrelevant to state selection but still carried for
    # predecessor-history display — probe 48's "preserves predecessor
    # history" half).
    released_predecessor: Optional[dict] = None
    # Availability / binding-health axis (file 26 SS4.2/SS4.3): evidence-
    # backed, never guessed. UNKNOWN is the fail-closed default, exactly as
    # "a runtime PONG alone yields liveness and availability UNKNOWN."
    availability: str = "UNKNOWN"
    binding_health: str = "UNKNOWN"
    overdue_response: bool = False
    clocks: PresenceClocks = dataclasses.field(default_factory=PresenceClocks)
    source_digest: Optional[str] = None
    active_packet_id: Optional[str] = None
    evidence_refs: tuple[str, ...] = ()


# ---------------------------------------------------------------------------
# Typed result — what both renderers format, and nothing else.
# ---------------------------------------------------------------------------

VALID_PUBLIC_STATES = (
    "VACANT",
    "OCCUPIED-ACTIVE",
    "OCCUPIED-QUIET",
    "OCCUPIED-UNRESPONSIVE",
    "RELEASED-AWAITING-SUCCESSOR",
    "AMBIGUOUS",
    "UNKNOWN",
)

_ACTIVE_RECEIPT_STATES = {"WORKING", "READY_TO_DELIVER"}
_QUIET_RECEIPT_STATES = {"AVAILABLE", "WAITING", "BLOCKED", "NO_MATERIAL_CHANGE"}


@dataclasses.dataclass(frozen=True)
class PresenceResult:
    schema_version: int
    seat: str
    project: str
    public_state: str
    occupants: tuple[dict, ...]
    clocks: PresenceClocks
    findings: tuple[str, ...]
    source_cutoff: str
    source_digest: Optional[str]
    source_authority_class: str
    active_packet_id: Optional[str]
    evidence_refs: tuple[str, ...]
    exit_code: int
    predecessor: Optional[dict] = None

    def to_seat_presence(self) -> dict:
        """The `SeatPresence` compatibility object for Console R0 (file 28
        SS5). Same fields `derive_presence` already resolved — a Console
        renderer is a FOURTH formatter over this, not a second derivation.
        Preserves, verbatim from file 28 SS5's requirement list: the five
        public states plus AMBIGUOUS/UNKNOWN; all detailed clocks and
        evidence refs; cutoff, source digest, authority class; and (by
        omission of any grant/release/re-seat field) that the projection
        grants nothing."""
        return {
            "schema_version": self.schema_version,
            "seat": self.seat,
            "project": self.project,
            "public_state": self.public_state,
            "occupants": list(self.occupants),
            "clocks": self.clocks.to_dict(),
            "findings": list(self.findings),
            "predecessor": self.predecessor,
            "active_packet_id": self.active_packet_id,
            "evidence_refs": list(self.evidence_refs),
            "source": {
                "cutoff": self.source_cutoff,
                "digest": self.source_digest,
                "authority_class": self.source_authority_class,
            },
        }


# ---------------------------------------------------------------------------
# The ONE derivation function. Probe 50 lives here: everything a renderer
# needs is decided in this function, once, from `PresenceInput` alone.
# ---------------------------------------------------------------------------

def derive_presence(inp: PresenceInput) -> PresenceResult:
    authority_class = "LEGACY_UNLEASED"
    predecessor = inp.released_predecessor

    if inp.resolver_state == "AMBIGUOUS":
        # Stage A probe 42 / presence probe: neither claimant is selected by
        # freshness. Fail closed, preserve both.
        return PresenceResult(
            schema_version=SCHEMA_VERSION, seat=inp.seat, project=inp.project,
            public_state="AMBIGUOUS", occupants=inp.occupants, clocks=inp.clocks,
            findings=inp.findings, source_cutoff=inp.cutoff, source_digest=inp.source_digest,
            source_authority_class=authority_class, active_packet_id=None,
            evidence_refs=inp.evidence_refs, exit_code=rm.REFUSAL, predecessor=predecessor,
        )

    if inp.resolver_state in ("UNKNOWN", "AUTH_REQUIRED"):
        # probe 45 (Stage A) / probe 49: provider/auth failure can never
        # render VACANT, AVAILABLE, or healthy by default.
        return PresenceResult(
            schema_version=SCHEMA_VERSION, seat=inp.seat, project=inp.project,
            public_state=inp.resolver_state, occupants=(), clocks=inp.clocks,
            findings=inp.findings, source_cutoff=inp.cutoff, source_digest=inp.source_digest,
            source_authority_class=authority_class, active_packet_id=None,
            evidence_refs=inp.evidence_refs, exit_code=rm.REFUSAL, predecessor=None,
        )

    if inp.resolver_state == "VACANT":
        if predecessor is not None:
            # file 28 SS1/SS4: latest controlled transition is ENDED/RELEASED
            # and no successor claim follows it.
            return PresenceResult(
                schema_version=SCHEMA_VERSION, seat=inp.seat, project=inp.project,
                public_state="RELEASED-AWAITING-SUCCESSOR", occupants=(), clocks=inp.clocks,
                findings=inp.findings, source_cutoff=inp.cutoff, source_digest=inp.source_digest,
                source_authority_class=authority_class, active_packet_id=None,
                evidence_refs=inp.evidence_refs, exit_code=rm.OK, predecessor=predecessor,
            )
        # Genuinely no current occupancy and no pending release either.
        return PresenceResult(
            schema_version=SCHEMA_VERSION, seat=inp.seat, project=inp.project,
            public_state="VACANT", occupants=(), clocks=inp.clocks,
            findings=inp.findings, source_cutoff=inp.cutoff, source_digest=inp.source_digest,
            source_authority_class=authority_class, active_packet_id=None,
            evidence_refs=inp.evidence_refs, exit_code=rm.OK, predecessor=None,
        )

    if inp.resolver_state == "OCCUPIED_LEGACY_UNLEASED":
        # G-D P-a gate (probe 38): binding health drives UNRESPONSIVE FIRST,
        # unconditionally — a live claim plus a recorded R-HB5 failure is
        # OCCUPIED-UNRESPONSIVE, never VACANT, never OCCUPIED-ACTIVE, no
        # matter what the availability/receipt axis says.
        if inp.binding_health == "UNRESPONSIVE":
            public_state = "OCCUPIED-UNRESPONSIVE"
        elif inp.availability in _ACTIVE_RECEIPT_STATES and not inp.overdue_response:
            public_state = "OCCUPIED-ACTIVE"
        elif inp.availability in _QUIET_RECEIPT_STATES and not inp.overdue_response:
            public_state = "OCCUPIED-QUIET"
        elif inp.availability == "UNRESPONSIVE" or inp.overdue_response:
            public_state = "OCCUPIED-UNRESPONSIVE"
        else:
            # No qualifying receipt/evidence yet, and binding health is not
            # (yet) UNRESPONSIVE either (e.g. freshly claimed, PONG-only —
            # probe 39: "availability remains UNKNOWN"). Occupancy still
            # never becomes VACANT; the fail-closed default inside occupied
            # is the quiet-but-uncertain reading, never a fabricated ACTIVE.
            public_state = "OCCUPIED-QUIET"
        return PresenceResult(
            schema_version=SCHEMA_VERSION, seat=inp.seat, project=inp.project,
            public_state=public_state, occupants=inp.occupants, clocks=inp.clocks,
            findings=inp.findings, source_cutoff=inp.cutoff, source_digest=inp.source_digest,
            source_authority_class=authority_class, active_packet_id=inp.active_packet_id,
            evidence_refs=inp.evidence_refs, exit_code=rm.OK, predecessor=predecessor,
        )

    # Unrecognized resolver_state: fail closed rather than guess a public
    # state for a value this module was never told about.
    return PresenceResult(
        schema_version=SCHEMA_VERSION, seat=inp.seat, project=inp.project,
        public_state="UNKNOWN", occupants=(), clocks=inp.clocks,
        findings=tuple(inp.findings) + (f"unrecognized resolver_state: {inp.resolver_state!r}",),
        source_cutoff=inp.cutoff, source_digest=inp.source_digest,
        source_authority_class=authority_class, active_packet_id=None,
        evidence_refs=inp.evidence_refs, exit_code=rm.REFUSAL, predecessor=None,
    )


# ---------------------------------------------------------------------------
# Renderers — pure formatters. Neither one computes a state or reads a raw
# clock the PresenceResult did not already carry (probe 50, probe 46: every
# displayed freshness value traces to an exact evidence ref and clock class
# — the ref/class ARE the PresenceResult fields, formatted, not recomputed).
# ---------------------------------------------------------------------------

def render_json(result: PresenceResult) -> str:
    payload = {
        "schema_version": result.schema_version,
        "source": {
            "cutoff": result.source_cutoff,
            "digest": result.source_digest,
            "authority_class": result.source_authority_class,
        },
        "seat": result.seat,
        "project": result.project,
        "public_state": result.public_state,
        "occupants": list(result.occupants),
        "predecessor": result.predecessor,
        "clocks": result.clocks.to_dict(),
        "active_packet_id": result.active_packet_id,
        "evidence_refs": list(result.evidence_refs),
        "findings": list(result.findings),
        "seat_presence": result.to_seat_presence(),
    }
    return json.dumps(payload, indent=2, sort_keys=True) + "\n"


def render_markdown(result: PresenceResult) -> str:
    lines = [
        "# ORG-CHART PRESENCE — generated view",
        "",
        f"> GENERATED at cutoff {result.source_cutoff} — DO NOT EDIT, DO NOT COMMIT.",
        "> `.zeo/` is a local disposable view, never authority. Re-run",
        "> `tools/seat-registry/presence.py render` for a fresh view. This",
        "> renderer grants nothing (probe 47) — it displays and refuses.",
        "",
        f"## {result.project} / {result.seat}",
        "",
        f"**Public state:** `{result.public_state}`",
        "",
    ]
    if result.public_state in ("AMBIGUOUS", "UNKNOWN", "AUTH_REQUIRED"):
        lines.append("**FAIL-CLOSED** — no occupant is selected by freshness or default.")
        lines.append("")
    if result.occupants:
        lines += [
            "| Handle | Availability | Binding health | Subject | Authority class |",
            "| --- | --- | --- | --- | --- |",
        ]
        for occ in result.occupants:
            lines.append(
                f"| {occ.get('handle', '?')} | {occ.get('availability', 'UNKNOWN')} "
                f"| {occ.get('binding_health', 'UNKNOWN')} | {occ.get('subject', '?')} "
                f"| {occ.get('authority_class', '?')} |"
            )
        lines.append("")
    if result.predecessor:
        p = result.predecessor
        lines += [
            "**Predecessor history (preserved):**",
            f"- handle `{p.get('handle', '?')}` — status `{p.get('status', '?')}` "
            f"at `{p.get('last_event', '?')}`",
            "",
        ]
    c = result.clocks
    lines += [
        "**Clocks (eight non-collapsible fields — SOW-01 SS4.1):**",
        "",
        f"- `last_runtime_heartbeat_at`: {c.last_runtime_heartbeat_at}",
        f"- `last_accountable_contact_at`: {c.last_accountable_contact_at}",
        f"- `last_material_progress_at`: {c.last_material_progress_at}",
        f"- `last_occupancy_change_at`: {c.last_occupancy_change_at}",
        f"- `last_inbox_read_at`: {c.last_inbox_read_at}",
        f"- `last_durable_act_at`: {c.last_durable_act_at}",
        f"- `next_update_due_at`: {c.next_update_due_at}",
        f"- `projection_cutoff`: {c.projection_cutoff}",
        "",
        f"**Compact board (only these three may be called \"last active\", and only "
        f"`last_durable_act_at` may claim it):** last_durable_act_at={c.last_durable_act_at} "
        f"· last_inbox_read_at={c.last_inbox_read_at} · next_update_due_at={c.next_update_due_at}",
        "",
    ]
    if result.active_packet_id:
        lines.append(f"**Active packet:** {result.active_packet_id}")
        lines.append("")
    if result.findings:
        lines.append("**Findings:**")
        for f in result.findings:
            lines.append(f"- {f}")
        lines.append("")
    if result.evidence_refs:
        lines.append("**Evidence refs:** " + ", ".join(result.evidence_refs))
        lines.append("")
    return "\n".join(lines).rstrip() + "\n"


# ---------------------------------------------------------------------------
# Glue: assemble a PresenceInput by reusing resolve_membership's typed
# result, PLUS the released-predecessor lookup (file 28 SS1/SS4's
# RELEASED-AWAITING-SUCCESSOR rule, which resolve_seat() does not compute —
# it only ever looks at ACTIVE rows, by its own documented contract).
# ---------------------------------------------------------------------------

def find_released_predecessor(rows: dict[str, dict], seat: str, project: str) -> Optional[dict]:
    """The most recent non-ACTIVE row for this (seat, project), if any. Used
    ONLY when the resolver's own ACTIVE-only view is VACANT — this never
    overrides an AMBIGUOUS or OCCUPIED_LEGACY_UNLEASED resolver_state,
    because those already answer the occupancy question and a released
    predecessor is then just history to preserve, not the state driver."""
    candidates = [
        dict(r, handle=h)
        for h, r in rows.items()
        if r.get("seat") == seat and r.get("project") == project
        and r.get("status") in ("RELEASED", "ENDED", "TERMINATED", "SUPERSEDED")
    ]
    if not candidates:
        return None
    candidates.sort(key=lambda r: r.get("last_event", ""))
    return candidates[-1]


def build_presence_input(
    *,
    seat: str,
    project: str,
    comments: list[dict],
    availability: str = "UNKNOWN",
    binding_health: str = "UNKNOWN",
    overdue_response: bool = False,
    clocks: Optional[PresenceClocks] = None,
    active_packet_id: Optional[str] = None,
    evidence_refs: tuple[str, ...] = (),
    cutoff: Optional[str] = None,
    source_digest: Optional[str] = None,
) -> PresenceInput:
    """The ONE assembly path for both the CLI and the tests. Calls
    resolve_membership's own typed functions (`annotate_authorship`,
    `resolve_seat`) rather than re-parsing comment bytes — this is the "ONE
    resolver serves both Stage A and the presence projection" requirement
    (SOW-01 SS3)."""
    cutoff = cutoff or _utc_now_iso()
    rows = rm.annotate_authorship(comments)
    resolution = rm.resolve_seat(rows, seat, project)
    predecessor = None
    if resolution["state"] == "VACANT":
        predecessor = find_released_predecessor(rows, seat, project)
    occupants = tuple(
        dict(o, availability=availability, binding_health=binding_health)
        for o in resolution["occupants"]
    )
    clocks = clocks or PresenceClocks()
    clocks = dataclasses.replace(clocks, projection_cutoff=clocks.projection_cutoff or cutoff)
    return PresenceInput(
        seat=seat, project=project, cutoff=cutoff, resolver_state=resolution["state"],
        occupants=occupants, findings=(resolution["reason"],), released_predecessor=predecessor,
        availability=availability, binding_health=binding_health, overdue_response=overdue_response,
        clocks=clocks, source_digest=source_digest, active_packet_id=active_packet_id,
        evidence_refs=evidence_refs,
    )


def build_presence_input_degraded(
    *, seat: str, project: str, kind: str, findings: tuple[str, ...], cutoff: Optional[str] = None,
) -> PresenceInput:
    """provider/auth failure path (probe 45/49): never falls through to the
    VACANT/OCCUPIED branch at all — resolver_state is UNKNOWN/AUTH_REQUIRED
    from the start, so derive_presence's degraded branch is the only branch
    that can ever run for this input."""
    cutoff = cutoff or _utc_now_iso()
    return PresenceInput(
        seat=seat, project=project, cutoff=cutoff, resolver_state=kind, findings=findings,
        clocks=PresenceClocks(projection_cutoff=cutoff),
    )


# ---------------------------------------------------------------------------
# Generated-view writer. `.zeo/` is NOT leased and NOT committed (R2) — this
# function only ever writes files; nothing in this module runs `git add`.
# ---------------------------------------------------------------------------

def write_views(result: PresenceResult, out_dir: pathlib.Path) -> tuple[pathlib.Path, pathlib.Path]:
    out_dir.mkdir(parents=True, exist_ok=True)
    md_path = out_dir / "orgchart-presence.md"
    json_path = out_dir / "orgchart-presence.json"
    md_path.write_text(render_markdown(result), encoding="utf-8")
    json_path.write_text(render_json(result), encoding="utf-8")
    return md_path, json_path


def digest_of(comments: list[dict]) -> str:
    raw = json.dumps(comments, sort_keys=True).encode("utf-8")
    return "sha256:" + hashlib.sha256(raw).hexdigest()


# ---------------------------------------------------------------------------
# CLI
# ---------------------------------------------------------------------------

class CliRefusal(Exception):
    pass


def _load_clocks_file(path: pathlib.Path) -> PresenceInput:
    """Fixture mode reads a JSON object shaped like:
    {"availability": ..., "binding_health": ..., "overdue_response": bool,
     "clocks": {...eight fields...}, "active_packet_id": ..., "evidence_refs": [...]}
    """
    data = json.loads(path.read_text(encoding="utf-8"))
    clocks_raw = data.get("clocks", {})
    clocks = PresenceClocks(**{
        k: clocks_raw.get(k) for k in (
            "last_runtime_heartbeat_at", "last_accountable_contact_at",
            "last_material_progress_at", "last_occupancy_change_at",
            "last_inbox_read_at", "last_durable_act_at", "next_update_due_at",
            "projection_cutoff",
        )
    })
    return clocks, data.get("availability", "UNKNOWN"), data.get("binding_health", "UNKNOWN"), \
        bool(data.get("overdue_response", False)), data.get("active_packet_id"), \
        tuple(data.get("evidence_refs", ()))


def run_render(argv: list[str]) -> int:
    repo, issue = "rodriveracom/org-zeroemployeeorg", 182
    seat = project = None
    from_file: Optional[pathlib.Path] = None
    clocks_file: Optional[pathlib.Path] = None
    out_dir = pathlib.Path(".zeo")
    do_write = True
    it = iter(argv)
    for flag in it:
        if flag == "--repo":
            repo = next(it)
        elif flag == "--issue":
            issue = int(next(it))
        elif flag == "--seat":
            seat = next(it)
        elif flag == "--project":
            project = next(it)
        elif flag == "--from-file":
            from_file = pathlib.Path(next(it))
        elif flag == "--clocks-file":
            clocks_file = pathlib.Path(next(it))
        elif flag == "--out-dir":
            out_dir = pathlib.Path(next(it))
        elif flag == "--no-write":
            do_write = False
        else:
            raise CliRefusal(f"unrecognized argument: {flag}")

    if not seat or not project:
        raise CliRefusal("--seat and --project are required")

    if from_file is not None:
        if clocks_file is None:
            # No clock evidence provided at all in fixture mode is a
            # refusal, not a silent UNKNOWN-everything render (module
            # docstring, "Usage:" section).
            raise CliRefusal("--clocks-file is required alongside --from-file")
        comments = json.loads(from_file.read_text(encoding="utf-8"))
        clocks, availability, binding_health, overdue, packet_id, refs = _load_clocks_file(clocks_file)
        inp = build_presence_input(
            seat=seat, project=project, comments=comments, availability=availability,
            binding_health=binding_health, overdue_response=overdue, clocks=clocks,
            active_packet_id=packet_id, evidence_refs=refs, source_digest=digest_of(comments),
        )
    else:
        try:
            comments, _ = rm.fetch_comments_or_raise(repo, issue)
        except rm.AuthFailure as exc:
            inp = build_presence_input_degraded(
                seat=seat, project=project, kind="AUTH_REQUIRED", findings=(str(exc),),
            )
            result = derive_presence(inp)
            print(render_json(result))
            if do_write:
                write_views(result, out_dir)
            return result.exit_code
        except rm.ProviderFailure as exc:
            inp = build_presence_input_degraded(
                seat=seat, project=project, kind="UNKNOWN", findings=(str(exc),),
            )
            result = derive_presence(inp)
            print(render_json(result))
            if do_write:
                write_views(result, out_dir)
            return result.exit_code
        inp = build_presence_input(
            seat=seat, project=project, comments=comments, source_digest=digest_of(comments),
        )

    result = derive_presence(inp)
    print(render_json(result))
    if do_write:
        write_views(result, out_dir)
    return result.exit_code


def main(argv: list[str]) -> int:
    if not argv:
        print("presence: a subcommand is required (render)", file=sys.stderr)
        return 1
    if argv[0] in ("-h", "--help"):
        print(__doc__)
        return 0
    if argv[0] != "render":
        print(
            f"presence: unknown subcommand {argv[0]!r} — no grant/release/re-seat verb "
            "exists (Stage A probe 16 / probe 47)", file=sys.stderr,
        )
        return 1
    try:
        return run_render(argv[1:])
    except CliRefusal as exc:
        print(f"presence: refused: {exc}", file=sys.stderr)
        return 1


if __name__ == "__main__":
    try:
        sys.exit(main(sys.argv[1:]))
    except Exception as exc:  # noqa: BLE001 — last-resort fail-closed catch
        print(f"presence: unexpected internal failure: {redact(str(exc))}", file=sys.stderr)
        sys.exit(1)
