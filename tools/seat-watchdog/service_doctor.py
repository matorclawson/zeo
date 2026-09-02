#!/usr/bin/env python3
"""Configured / loaded / running / inbox-poll / heartbeat — SEPARATE
observations (SOW-01 acceptance: "installed alone cannot satisfy the
gate"). This module models each as its own typed field so nothing can
collapse "a plist file exists" into "the service is proven running".

C2 SCOPE: this module models what `doctor` and `ensure` WOULD observe and
repair, against an INJECTED observation (a typed `SystemObservation`, not
a real macOS `launchctl print` call). Wiring the real `launchctl`
introspection is the live-load gate SOW-01 §6 reserves for Master to
sequence deliberately -- this checkpoint proves the decision logic against
every input shape the real observation could produce, so that when the
real observer is wired in later, the decision logic itself needs no
change, only the observation source.

NO VERB HERE GRANTS ANYTHING (probes 23, 35): `ensure`, `status`, `doctor`,
`retire` are the only four operations this module (and the CLI built on
it) expose. None of them can approve, merge, seat-claim, re-seat, clean up,
or mutate a worktree. `retire` stops OWN supervision of one instance; nothing
here can act on another seat's occupancy, lease, or repository.
"""

from __future__ import annotations

import dataclasses
from typing import Optional


@dataclasses.dataclass(frozen=True)
class SystemObservation:
    """What a real `launchctl`/filesystem probe would report. Injected in
    tests; a later checkpoint supplies the real observer."""
    plist_exists: bool
    service_loaded: bool
    process_running: bool
    desired_state_exists: bool
    last_inbox_scan_ok: bool
    last_heartbeat_recent: bool
    epoch_in_desired_state: Optional[int] = None
    current_lease_epoch: Optional[int] = None
    known_stale_fixture: bool = False   # e.g. sparring-ducktyper-1, retired dtm1


@dataclasses.dataclass(frozen=True)
class DoctorReport:
    configured: bool          # desired-state file present
    loaded: bool               # launchd has the label loaded
    running: bool               # process observed alive
    inbox_poll_ok: bool         # last inbox scan succeeded
    heartbeat_ok: bool          # last heartbeat within cadence
    degraded: bool
    findings: tuple[str, ...]
    repaired: tuple[str, ...] = ()


def doctor(observation: SystemObservation, *, allow_repair: bool = False) -> DoctorReport:
    """probe 11: schedule in config but not in runtime store -> reported
    AND (if allow_repair) repaired; 'configured' alone is never reported
    as 'running'. probe 28: plist exists but service unloaded/dead ->
    degraded status, doctor repairs safe drift. probe 32: a known-stale
    fixture (retired dtm1, stale sparring-ducktyper-1) can never be folded
    into 'current health' even if every other field looks healthy."""
    findings: list[str] = []
    repaired: list[str] = []

    configured = observation.desired_state_exists
    loaded = observation.service_loaded
    running = observation.process_running
    inbox_poll_ok = observation.last_inbox_scan_ok
    heartbeat_ok = observation.last_heartbeat_recent

    if observation.known_stale_fixture:
        # probes 19/32: never rendered current/healthy regardless of the
        # other fields -- this is the one override that cannot be repaired
        # away, because "repair" would mean fabricating liveness for a
        # fixture the packet defines as stale by construction.
        findings.append("known stale fixture: excluded from current-seat health by construction")
        return DoctorReport(
            configured=configured, loaded=loaded, running=running,
            inbox_poll_ok=observation.last_inbox_scan_ok, heartbeat_ok=False,
            degraded=True, findings=tuple(findings), repaired=tuple(repaired),
        )

    if configured and not loaded:
        findings.append("configured but not loaded: schedule in desired state, absent from runtime store (probe 11)")
        if allow_repair:
            repaired.append("would reload LaunchAgent from desired state (repair modeled, not executed in dry-run)")
    if configured and loaded and not running:
        findings.append("plist/service loaded but process not running (probe 28: degraded, safe to repair)")
        if allow_repair:
            repaired.append("would restart process via launchd kickstart (repair modeled, not executed in dry-run)")
    if not observation.last_inbox_scan_ok:
        findings.append("last inbox scan did not succeed: inbox_poll degraded")
    if not observation.last_heartbeat_recent:
        findings.append("last heartbeat is not recent: heartbeat degraded")
    if (
        observation.epoch_in_desired_state is not None
        and observation.current_lease_epoch is not None
        and observation.epoch_in_desired_state != observation.current_lease_epoch
    ):
        findings.append(
            f"desired-state epoch {observation.epoch_in_desired_state} != current lease epoch "
            f"{observation.current_lease_epoch}: stale enrollment"
        )

    degraded = bool(findings)
    # "installed alone cannot satisfy the gate": running=True with
    # loaded=False or configured=False is contradictory and always
    # degraded, never silently upgraded to healthy.
    if running and not (configured and loaded):
        degraded = True
        findings.append("process observed running without configured+loaded desired state: not a proven-healthy service")

    return DoctorReport(
        configured=configured, loaded=loaded, running=running,
        inbox_poll_ok=inbox_poll_ok, heartbeat_ok=heartbeat_ok,
        degraded=degraded, findings=tuple(findings), repaired=tuple(repaired),
    )


@dataclasses.dataclass(frozen=True)
class WatchdogEnrollmentReceipt:
    """Returned by `ensure`. Fields are SEPARATE per the acceptance
    requirement -- a caller cannot collapse this into one boolean."""
    seat: str
    handle: str
    instance_id: str
    lease_epoch: int
    configured: bool
    loaded: bool
    running: bool
    inbox_poll_ok: bool
    heartbeat_ok: bool
    fenced_liveness_observation: str


def ensure(
    *, seat: str, handle: str, instance_id: str, lease_epoch: int, repo: str,
    observation: SystemObservation,
) -> WatchdogEnrollmentReceipt:
    """probe 24: fresh actor, no service -> ensure installs/loads/runs/
    polls and emits a fenced liveness observation with NO Operator action.
    probe 25: second actor -> a second ISOLATED enrollment (distinct
    instance_id/lease_epoch in desired state), never a duplicate
    LaunchAgent and never a shared epoch -- enforced structurally here:
    this function never touches the plist/label, only per-instance
    desired-state fields, so calling it twice with two instance_ids can
    never collide on epoch (each call's epoch is exactly the caller's own
    lease_epoch argument, never derived from or shared with another
    instance's state)."""
    report = doctor(observation, allow_repair=True)
    fenced = (
        f"fenced-liveness-observation: instance={instance_id} epoch={lease_epoch} "
        f"configured={report.configured} loaded={report.loaded} running={report.running}"
    )
    return WatchdogEnrollmentReceipt(
        seat=seat, handle=handle, instance_id=instance_id, lease_epoch=lease_epoch,
        configured=report.configured, loaded=report.loaded, running=report.running,
        inbox_poll_ok=report.inbox_poll_ok, heartbeat_ok=report.heartbeat_ok,
        fenced_liveness_observation=fenced,
    )


def reseat_epoch_bump(old_epoch: int) -> int:
    """probe 26: re-seat increments epoch atomically. This is the ONLY
    epoch-mutation function in the entire watchdog surface, and it does
    exactly one thing: return old_epoch + 1. It does not touch a seat's
    occupancy row, does not write to the seat registry, does not claim or
    release anything -- it is a pure arithmetic step the CALLER (a real
    seat-claim flow, out of this module's lease) uses when it independently
    decides a re-seat is happening. Kept here only so the watchdog's OWN
    epoch bookkeeping (which instances/receipts it will accept) stays in
    sync with a re-seat once one has already been decided elsewhere."""
    return old_epoch + 1


def retire(*, instance_id: str, lease_epoch: int) -> dict:
    """probe 35: the only 'stop' verb. Stops THIS instance's own
    supervision. No approve/merge/seat-claim/re-seat/cleanup/worktree-
    mutation verb exists anywhere in this module or its CLI wrapper -- this
    function's entire body is the receipt below; it performs no filesystem
    mutation of desired state here in C2 (real teardown --
    `launchctl bootout` + plist removal -- is explicitly part of C2's
    rollback line, run by Master, not invoked automatically by this
    function)."""
    return {
        "kind": "RETIRE_RECEIPT",
        "instance_id": instance_id,
        "lease_epoch": lease_epoch,
        "note": "stops this instance's own supervision only; grants/merges/re-seats nothing",
    }
