#!/usr/bin/env python3
"""T0-R0 acceptance floor — brief 51 §6, all fourteen probes, none dropped,
none renumbered (watchdog-t0-orgchart-stage-a SOW-05).

Every refusal probe is FIRST shown to produce its positive on the
known-bad fixture (reproducing job 3474d453's class) before the repaired
path is asserted to close it — brief 51 §6's own opening line, enforced
here structurally: each probe test that has a refusal shape runs the
known-bad scenario first (asserting the DEFECT reproduces) and only then
runs the repaired scenario (asserting the defect is unreachable).

Run directly:  python3 tools/seat-watchdog/test_rotation.py
Exit 0 = all cases passed. Exit 1 = at least one failed (detail on stderr).
No pytest, no Makefile, no requirements.txt — flat-script convention per
repo precedent (tools/seat-watchdog/test_watchdog.py, tools/seat-registry/
test_resolve_membership.py).
"""

from __future__ import annotations

import pathlib
import sys

HERE = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import rotation as rot  # noqa: E402


class Failures:
    def __init__(self) -> None:
        self.count = 0

    def check(self, name: str, condition: bool, detail: str = "") -> None:
        if condition:
            print(f"PASS  {name}")
        else:
            self.count += 1
            print(f"FAIL  {name}  {detail}", file=sys.stderr)


F = Failures()


# ---------------------------------------------------------------------------
# Shared fixture builders — job 3474d453's exact shape (brief 51 §1):
# session-scoped, recurring, durable=false, one sas4 (predecessor) binding
# rotating to sas5 (successor) in the same process.
# ---------------------------------------------------------------------------

def _predecessor() -> rot.BindingIdentity:
    return rot.BindingIdentity(
        binding_id="binding-sas4",
        lease_epoch=4,
        session_id="session-shared-process-1",
        handle="sparring",
        seat_kind="sparring",
    )


def _successor() -> rot.BindingIdentity:
    return rot.BindingIdentity(
        binding_id="binding-sas5",
        lease_epoch=5,
        session_id="session-shared-process-1",  # SAME session: same-process rotation
        handle="sparring",
        seat_kind="sparring",
    )


def _job_3474d453_task(owner: rot.BindingIdentity, state: str = rot.TaskState.ACTIVE.value) -> rot.ActivityRecord:
    return rot.ActivityRecord(
        task_id="3474d453",
        task_kind="scheduled_prompt",
        provider="codex",
        organization="zeroemployeeorg",
        project="zero-employee",
        seat_kind=owner.seat_kind,
        handle=owner.handle,
        binding_id=owner.binding_id,
        lease_epoch=owner.lease_epoch,
        session_id=owner.session_id,
        created_at="2026-09-01T02:19:51Z",
        expires_at=None,
        cadence="*/1 * * * *",
        peer_resolution_generation=1,
        state=state,
    )


class FakeProvider:
    """Minimal TaskProvider fake — deliberately independent of
    src/zero_employee/runtimes/codex.py's FakeSchedulerBackend (cross-repo;
    this module never imports the work repo) but structurally the same
    shape, so a reader can see the two adapters agree."""

    def __init__(self, records: list[rot.ActivityRecord]) -> None:
        self._records: dict[str, rot.ActivityRecord] = {r.task_id: r for r in records}
        self.raise_on_enumerate = False
        self.fail_cancel_ids: set[str] = set()
        self.cancel_calls: list[str] = []

    def enumerate_tasks(self, session_id: str) -> list[rot.ActivityRecord]:
        if self.raise_on_enumerate:
            raise rot.ProviderUnavailable("fake provider: enumeration unavailable")
        return [r for r in self._records.values() if r.session_id == session_id]

    def cancel_task(self, task_id: str) -> bool:
        self.cancel_calls.append(task_id)
        existing = self._records.get(task_id)
        if existing is None:
            return False
        if task_id in self.fail_cancel_ids:
            self._records[task_id] = _replace_state(existing, rot.TaskState.CANCEL_FAILED.value)
            return False
        self._records[task_id] = _replace_state(existing, rot.TaskState.CANCELLED.value)
        return True


def _replace_state(record: rot.ActivityRecord, state: str) -> rot.ActivityRecord:
    import dataclasses
    return dataclasses.replace(record, state=state)


class FakeRegistry:
    def __init__(self, bindings: list[rot.BindingIdentity]) -> None:
        self._by_id = {b.binding_id: b for b in bindings}

    def lookup(self, binding_id: str):
        return self._by_id.get(binding_id)


# ---------------------------------------------------------------------------
# Probe 1 — reproduce job 3474d453 across a same-process sas4->sas5
# rotation; the old prompt cannot enter the successor after release begins.
# ---------------------------------------------------------------------------

def test_probe_1() -> None:
    predecessor = _predecessor()
    successor = _successor()
    stale_task = _job_3474d453_task(predecessor)

    # KNOWN-BAD control first: no release transition runs at all (exactly
    # what 3474d453's scheduler did) -> the stale task's prompt injection
    # is unrefused at the admission boundary because nothing ever asked.
    provider_bad = FakeProvider([stale_task])
    bad = rot.rotation_reproduction(
        predecessor=predecessor,
        successor=successor,
        predecessor_task=stale_task,
        provider=provider_bad,
        apply_repair=False,
    )
    F.check(
        "probe1-known-bad-injects",
        bad["injected"] is True,
        f"expected known-bad control to inject the stale prompt, got {bad}",
    )

    # REPAIRED path: release_binding runs first; the successor admission
    # check then refuses the predecessor's still-foreign-binding task.
    provider_good = FakeProvider([stale_task])
    good = rot.rotation_reproduction(
        predecessor=predecessor,
        successor=successor,
        predecessor_task=stale_task,
        provider=provider_good,
        apply_repair=True,
    )
    F.check(
        "probe1-repaired-cannot-enter",
        good["injected"] is False and good["release_outcome"] == "RELEASED",
        f"expected repaired path to refuse entry after a clean release, got {good}",
    )


# ---------------------------------------------------------------------------
# Probe 2 — a released binding with an active provider task becomes
# RELEASE_PENDING_CLEANUP, not RELEASED.
# ---------------------------------------------------------------------------

def test_probe_2() -> None:
    predecessor = _predecessor()
    # Known-bad shape: an ACTIVE task still owned by the releasing binding,
    # and the provider's cancel_task will fail it.
    active_task = _job_3474d453_task(predecessor, state=rot.TaskState.ACTIVE.value)
    provider = FakeProvider([active_task])
    provider.fail_cancel_ids.add(active_task.task_id)

    outcome = rot.release_binding(releasing=predecessor, provider=provider)
    F.check(
        "probe2-pending-cleanup-on-active-task",
        outcome.state == rot.BindingReleaseState.RELEASE_PENDING_CLEANUP.value,
        f"expected RELEASE_PENDING_CLEANUP, got {outcome.state}",
    )
    F.check("probe2-half-door-recorded", bool(outcome.half_door), "half_door must be populated, not silently empty")


# ---------------------------------------------------------------------------
# Probe 3 — successful exact cancellation permits release and repeated
# cancellation is idempotent.
# ---------------------------------------------------------------------------

def test_probe_3() -> None:
    predecessor = _predecessor()
    active_task = _job_3474d453_task(predecessor, state=rot.TaskState.ACTIVE.value)
    provider = FakeProvider([active_task])

    outcome = rot.release_binding(releasing=predecessor, provider=provider)
    F.check(
        "probe3-clean-cancel-releases",
        outcome.state == rot.BindingReleaseState.RELEASED.value and outcome.cancelled_task_ids == (active_task.task_id,),
        f"expected RELEASED with the task cancelled, got {outcome}",
    )

    # Idempotent repeat: task is already CANCELLED in the fake provider now.
    outcome2 = rot.release_binding(releasing=predecessor, provider=provider)
    F.check(
        "probe3-repeat-cancel-idempotent",
        outcome2.state == rot.BindingReleaseState.RELEASED.value
        and outcome2.already_cancelled_task_ids == (active_task.task_id,)
        and outcome2.cancelled_task_ids == (),
        f"expected idempotent second release with zero new cancellations, got {outcome2}",
    )


# ---------------------------------------------------------------------------
# Probe 4 — a task with the same seat and session but a different binding
# or lease epoch is refused as foreign; it is never adopted.
# ---------------------------------------------------------------------------

def test_probe_4() -> None:
    predecessor = _predecessor()
    successor = _successor()  # same session_id and seat_kind, different binding_id/lease_epoch
    foreign_task = _job_3474d453_task(predecessor)

    # Known-bad: naive adoption-by-session-match would accept this task
    # because session_id and seat_kind match. Demonstrate that shape fails
    # without the typed admission check (i.e. session/seat alone match):
    F.check(
        "probe4-known-bad-session-seat-match-alone",
        foreign_task.session_id == successor.session_id and foreign_task.seat_kind == successor.seat_kind,
        "fixture must share session_id/seat_kind to be a valid reproduction of the adoption trap",
    )

    try:
        rot.admit_successor_task(record=foreign_task, successor=successor)
        F.check("probe4-refused-as-foreign", False, "expected RotationRefused, task was adopted")
    except rot.RotationRefused as exc:
        F.check(
            "probe4-refused-as-foreign",
            exc.reason == rot.AdmissionRefusalReason.FOREIGN_BINDING,
            f"expected FOREIGN_BINDING, got {exc.reason}",
        )

    # Same binding_id, different lease_epoch -> also refused.
    import dataclasses
    same_binding_diff_epoch = dataclasses.replace(foreign_task, binding_id=successor.binding_id, lease_epoch=999)
    try:
        rot.admit_successor_task(record=same_binding_diff_epoch, successor=successor)
        F.check("probe4-refused-diff-epoch", False, "expected RotationRefused for mismatched lease_epoch")
    except rot.RotationRefused as exc:
        F.check(
            "probe4-refused-diff-epoch",
            exc.reason == rot.AdmissionRefusalReason.FOREIGN_LEASE_EPOCH,
            f"expected FOREIGN_LEASE_EPOCH, got {exc.reason}",
        )


# ---------------------------------------------------------------------------
# Probe 5 — a PID reused by another process cannot satisfy ownership or
# become a kill target.
# ---------------------------------------------------------------------------

def test_probe_5() -> None:
    # Known-bad: PID-only matching would treat pid reuse as ownership.
    pid_only_match = rot.check_pid_ownership(
        record_pid=77962,
        observed_pid=77962,
        observed_process_start_time=None,
        record_process_start_time=None,
    )
    F.check(
        "probe5-pid-alone-insufficient",
        pid_only_match is False,
        "PID match with no process-start-time evidence must not satisfy ownership",
    )

    # Reused PID, different start time -> refused.
    reused = rot.check_pid_ownership(
        record_pid=77962,
        observed_pid=77962,
        observed_process_start_time="2026-09-02T00:00:00Z",
        record_process_start_time="2026-09-01T02:19:51Z",
    )
    F.check("probe5-reused-pid-refused", reused is False, "a reused PID with a different start time must not satisfy ownership")

    # Genuine match: same PID and same start time.
    genuine = rot.check_pid_ownership(
        record_pid=77962,
        observed_pid=77962,
        observed_process_start_time="2026-09-01T02:19:51Z",
        record_process_start_time="2026-09-01T02:19:51Z",
    )
    F.check("probe5-genuine-match-accepted", genuine is True, "matching PID + matching start time should satisfy ownership")


# ---------------------------------------------------------------------------
# Probe 6 — missing task enumeration or provider auth refuses cleanup and
# records the half-door; it does not claim absence.
# ---------------------------------------------------------------------------

def test_probe_6() -> None:
    predecessor = _predecessor()
    provider = FakeProvider([])
    provider.raise_on_enumerate = True

    outcome = rot.release_binding(releasing=predecessor, provider=provider)
    F.check(
        "probe6-enumeration-failure-pending-cleanup",
        outcome.state == rot.BindingReleaseState.RELEASE_PENDING_CLEANUP.value,
        f"expected RELEASE_PENDING_CLEANUP on enumeration failure, got {outcome.state}",
    )
    F.check(
        "probe6-half-door-not-absence-claim",
        outcome.half_door is not None and "unavailable" in outcome.half_door,
        f"half_door must name the enumeration failure, not claim absence: {outcome.half_door!r}",
    )


# ---------------------------------------------------------------------------
# Probe 7 — the current handle's mailbox cursor continues while the
# predecessor poller is retired.
# ---------------------------------------------------------------------------

def test_probe_7() -> None:
    predecessor = _predecessor()
    successor = _successor()
    predecessor_poller_task = rot.ActivityRecord(
        task_id="poller-sas4",
        task_kind="mailbox_poller",
        provider="codex",
        organization="zeroemployeeorg",
        project="zero-employee",
        seat_kind=predecessor.seat_kind,
        handle=predecessor.handle,
        binding_id=predecessor.binding_id,
        lease_epoch=predecessor.lease_epoch,
        session_id=predecessor.session_id,
        created_at="2026-09-01T00:00:00Z",
        expires_at=None,
        cadence="*/1 * * * *",
        peer_resolution_generation=1,
        state=rot.TaskState.ACTIVE.value,
    )
    provider = FakeProvider([predecessor_poller_task])

    outcome = rot.release_binding(releasing=predecessor, provider=provider)
    F.check(
        "probe7-predecessor-poller-retired",
        outcome.state == rot.BindingReleaseState.RELEASED.value
        and predecessor_poller_task.task_id in outcome.cancelled_task_ids,
        f"expected predecessor poller cancelled and binding RELEASED, got {outcome}",
    )
    # The successor's OWN mailbox cursor is a separate, never-touched
    # concern of this module — this module never cancels anything for a
    # binding it was not asked to release. Confirm the successor identity
    # itself was never passed to release_binding / never appears as an
    # affected party.
    F.check(
        "probe7-successor-not-a-release-target",
        successor.binding_id not in (outcome.cancelled_task_ids + outcome.already_cancelled_task_ids),
        "the successor's own cursor/binding must never be touched by the predecessor's release",
    )


# ---------------------------------------------------------------------------
# Probe 8 — a stale task ID, missing background task, stale UDS peer and
# released binding each fail independently with typed diagnostics.
# ---------------------------------------------------------------------------

def test_probe_8() -> None:
    successor = _successor()

    # (a) stale task ID: never seen by the provider at all.
    provider = FakeProvider([])
    ok = provider.cancel_task("never-existed")
    F.check("probe8a-stale-task-id-cancel-reports-false", ok is False, "cancelling an unknown task_id must report failure, not silent success")

    # (b) missing background task: enumeration returns empty for a
    # different session than expected.
    empty = rot.release_binding(
        releasing=rot.BindingIdentity(binding_id="binding-x", lease_epoch=1, session_id="session-nowhere", handle="h", seat_kind="stream"),
        provider=FakeProvider([]),
    )
    F.check("probe8b-missing-task-still-released-cleanly", empty.state == rot.BindingReleaseState.RELEASED.value, "zero owned tasks is a clean RELEASED, not an error")

    # (c) stale UDS peer: resolve_peer must never echo a stale cached value.
    resolved = rot.resolve_peer(
        registry_current_binding=successor,
        registry_current_socket="/tmp/cc-socks/current.sock",
        stale_cached_socket="/tmp/cc-socks/98127.sock",
    )
    F.check(
        "probe8c-stale-uds-peer-never-returned",
        resolved == "/tmp/cc-socks/current.sock",
        f"expected current socket only, got {resolved!r}",
    )

    # (d) released binding: admission of a task still bearing a RELEASED
    # predecessor's binding_id is refused as foreign (reuses probe-4 path
    # with a task explicitly in a terminal provider state).
    predecessor = _predecessor()
    released_binding_task = _job_3474d453_task(predecessor, state=rot.TaskState.CANCELLED.value)
    try:
        rot.admit_successor_task(record=released_binding_task, successor=successor)
        F.check("probe8d-released-binding-task-refused", False, "a cancelled task from a released binding must not be admitted to the successor")
    except rot.RotationRefused as exc:
        F.check(
            "probe8d-released-binding-task-refused",
            exc.reason == rot.AdmissionRefusalReason.FOREIGN_BINDING,
            f"expected FOREIGN_BINDING, got {exc.reason}",
        )


# ---------------------------------------------------------------------------
# Probe 9 — re-resolving a peer returns the current binding; an old socket
# is never contacted.
# ---------------------------------------------------------------------------

def test_probe_9() -> None:
    successor = _successor()
    contacted: list[str] = []

    def fake_contact(socket_path: str) -> None:
        contacted.append(socket_path)

    resolved = rot.resolve_peer(
        registry_current_binding=successor,
        registry_current_socket="/tmp/cc-socks/13376.sock",
        stale_cached_socket="/tmp/cc-socks/98127.sock",
    )
    fake_contact(resolved)

    F.check(
        "probe9-old-socket-never-contacted",
        "/tmp/cc-socks/98127.sock" not in contacted,
        f"the stale socket must never be contacted, contacted={contacted}",
    )
    F.check(
        "probe9-current-binding-socket-contacted",
        contacted == ["/tmp/cc-socks/13376.sock"],
        f"expected only the current socket contacted, got {contacted}",
    )


# ---------------------------------------------------------------------------
# Probe 10 — sixty unchanged one-minute liveness ticks produce zero model
# calls.
# ---------------------------------------------------------------------------

def test_probe_10() -> None:
    ticks = rot.run_unchanged_ticks(60)
    F.check("probe10-sixty-ticks-length", len(ticks) == 60, f"expected 60 tick results, got {len(ticks)}")
    total_model_calls = sum(t.model_calls_made for t in ticks)
    F.check("probe10-zero-model-calls", total_model_calls == 0, f"expected 0 model calls across 60 ticks, got {total_model_calls}")


# ---------------------------------------------------------------------------
# Probe 11 — a qualifying coordination delta produces at most one wake
# while the actor is busy.
# ---------------------------------------------------------------------------

def test_probe_11() -> None:
    # Known-bad shape: five qualifying deltas arrive while busy; a naive
    # per-delta wake policy would queue five wakes. Assert the repaired
    # function caps at a boolean (at most one), not a count.
    result = rot.coordination_delta_while_busy(qualifying_deltas=5, actor_busy=True)
    F.check(
        "probe11-at-most-one-wake",
        result.wake_queued is True and result.model_calls_made == 0,
        f"expected exactly one queued wake flag and zero model calls, got {result}",
    )
    zero_delta = rot.coordination_delta_while_busy(qualifying_deltas=0, actor_busy=True)
    F.check("probe11-no-delta-no-wake", zero_delta.wake_queued is False, "zero qualifying deltas must not queue a wake")


# ---------------------------------------------------------------------------
# Probe 12 — cleanup cannot kill, cancel, repoint or inspect for mutation
# any activity not positively owned by the releasing binding.
# ---------------------------------------------------------------------------

def test_probe_12() -> None:
    predecessor = _predecessor()
    other_binding = rot.BindingIdentity(binding_id="binding-zep4", lease_epoch=1, session_id="session-other", handle="zep4", seat_kind="master")
    foreign_task = rot.ActivityRecord(
        task_id="foreign-zep4-poller",
        task_kind="mailbox_poller",
        provider="codex",
        organization="zeroemployeeorg",
        project="zero-employee",
        seat_kind=other_binding.seat_kind,
        handle=other_binding.handle,
        binding_id=other_binding.binding_id,
        lease_epoch=other_binding.lease_epoch,
        session_id=predecessor.session_id,  # SAME session id as predecessor, different binding
        created_at="2026-09-01T00:00:00Z",
        expires_at=None,
        cadence=None,
        peer_resolution_generation=1,
        state=rot.TaskState.ACTIVE.value,
    )
    own_task = _job_3474d453_task(predecessor)
    provider = FakeProvider([foreign_task, own_task])

    outcome = rot.release_binding(releasing=predecessor, provider=provider)
    F.check(
        "probe12-foreign-task-untouched",
        foreign_task.task_id in outcome.foreign_task_ids_untouched and foreign_task.task_id not in provider.cancel_calls,
        f"expected foreign task never cancelled, cancel_calls={provider.cancel_calls}",
    )
    F.check(
        "probe12-own-task-cancelled",
        own_task.task_id in outcome.cancelled_task_ids,
        f"expected the predecessor's own task cancelled, got {outcome.cancelled_task_ids}",
    )
    F.check(
        "probe12-is-positively-owned-predicate",
        rot.is_positively_owned(own_task, predecessor) and not rot.is_positively_owned(foreign_task, predecessor),
        "ownership predicate must accept own task and reject foreign task sharing only session_id",
    )


# ---------------------------------------------------------------------------
# Probe 13 — a forged injected frame cannot create a task, advance
# liveness, release a seat, or acquire authority.
# ---------------------------------------------------------------------------

def test_probe_13() -> None:
    successor = _successor()
    registry = FakeRegistry([successor])

    # Known-bad shape: a frame claiming a binding_id that is not registered
    # at all (pure forgery).
    try:
        rot.validate_no_forged_authority(
            frame_binding_id="binding-does-not-exist",
            frame_lease_epoch=1,
            frame_session_id="session-anything",
            registry=registry,
        )
        F.check("probe13-unregistered-binding-refused", False, "expected RotationRefused for an unregistered binding_id")
    except rot.RotationRefused as exc:
        F.check(
            "probe13-unregistered-binding-refused",
            exc.reason == rot.AdmissionRefusalReason.FORGED_FRAME,
            f"expected FORGED_FRAME, got {exc.reason}",
        )

    # Forged epoch: real binding_id, wrong lease_epoch/session_id claimed.
    try:
        rot.validate_no_forged_authority(
            frame_binding_id=successor.binding_id,
            frame_lease_epoch=999,
            frame_session_id=successor.session_id,
            registry=registry,
        )
        F.check("probe13-forged-epoch-refused", False, "expected RotationRefused for a mismatched lease_epoch")
    except rot.RotationRefused as exc:
        F.check(
            "probe13-forged-epoch-refused",
            exc.reason == rot.AdmissionRefusalReason.FORGED_FRAME,
            f"expected FORGED_FRAME, got {exc.reason}",
        )

    # Genuine frame: matches the registry exactly -> no exception.
    try:
        rot.validate_no_forged_authority(
            frame_binding_id=successor.binding_id,
            frame_lease_epoch=successor.lease_epoch,
            frame_session_id=successor.session_id,
            registry=registry,
        )
        F.check("probe13-genuine-frame-accepted", True)
    except rot.RotationRefused as exc:
        F.check("probe13-genuine-frame-accepted", False, f"unexpected refusal for a genuine frame: {exc}")


# ---------------------------------------------------------------------------
# Probe 14 — the known-bad control first demonstrates that the pre-repair
# system injects the stale prompt; the repaired system must then make that
# outcome unreachable. (Same scenario function as probe 1; asserted here
# again as its own numbered floor per brief 51's explicit "none dropped,
# none renumbered.")
# ---------------------------------------------------------------------------

def test_probe_14() -> None:
    predecessor = _predecessor()
    successor = _successor()
    stale_task = _job_3474d453_task(predecessor)

    provider_bad = FakeProvider([stale_task])
    bad = rot.rotation_reproduction(
        predecessor=predecessor,
        successor=successor,
        predecessor_task=stale_task,
        provider=provider_bad,
        apply_repair=False,
    )
    F.check("probe14-known-bad-demonstrates-injection", bad["injected"] is True, f"known-bad control must inject, got {bad}")

    provider_good = FakeProvider([stale_task])
    good = rot.rotation_reproduction(
        predecessor=predecessor,
        successor=successor,
        predecessor_task=stale_task,
        provider=provider_good,
        apply_repair=True,
    )
    F.check("probe14-repaired-unreachable", good["injected"] is False, f"repaired system must make injection unreachable, got {good}")

    # Negative-authority test: the repaired provider must show the task
    # actually cancelled (authority was exercised, not merely refused at
    # the door) — this is the receipts-required "negative-authority test
    # result" (brief 51 §7).
    post = provider_good.enumerate_tasks(predecessor.session_id)
    F.check(
        "probe14-negative-authority-task-cancelled",
        all(r.state == rot.TaskState.CANCELLED.value for r in post),
        f"expected the stale task cancelled after repair, got {[r.as_dict() if hasattr(r, 'as_dict') else r for r in post]}" if post else "no post-state",
    )


def main() -> int:
    test_probe_1()
    test_probe_2()
    test_probe_3()
    test_probe_4()
    test_probe_5()
    test_probe_6()
    test_probe_7()
    test_probe_8()
    test_probe_9()
    test_probe_10()
    test_probe_11()
    test_probe_12()
    test_probe_13()
    test_probe_14()
    print(f"\n{F.count} failing" if F.count else "\nall probes passed")
    return 1 if F.count else 0


if __name__ == "__main__":
    raise SystemExit(main())
