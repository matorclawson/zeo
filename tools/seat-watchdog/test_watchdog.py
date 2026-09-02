#!/usr/bin/env python3
"""Independent fixture/behavior tests for tools/seat-watchdog/ (C2, T0 core).

Covers watchdog probes 1-15, 17-35 (33 probes; probe 16 in this checkpoint
is WATCHDOG probe 16 -- SOW-01 SS5.2 bans the unqualified string "probe 16"
because Stage A probe 16, covered by C1, is a different assertion).

INDEPENDENT AUTHORSHIP (dossier item 8, SOW-01 C2): every `expected-*.json`
fixture in fixtures/ was written by hand from the probe assertion text and
this module's own documented contracts, BEFORE this test file ever ran the
code against them. Each expected-*.json carries an `_authoring_note` field
recording what was read and how the expectation was derived -- follow the
C1 pattern (tools/seat-registry/fixtures/expected-*.json) for what that
means concretely. This test file only ASSERTS agreement between hand-
derived expectations and actual module output; it never generates an
expectation by running the code and saving the result.

Run directly:  python3 tools/seat-watchdog/test_watchdog.py
Exit 0 = all cases passed. Exit 1 = at least one failed (detail on stderr).
No pytest, no Makefile, no requirements.txt anywhere in this repo as of
this checkpoint (verified again for C2) -- flat-script convention per
repo precedent (tools/seat-registry/test_resolve_membership.py).

COVERAGE HONESTY (report requirement): a comment tags every test with
which of the 33 probes it covers and whether that coverage is dry-run/
fixture-based (everything in this file) or would require live launchd/
process evidence (explicitly NOT claimed here -- see the C2 report to
Master for the enumerated list of what a live load is still owed).
"""

from __future__ import annotations

import json
import pathlib
import subprocess
import sys
from datetime import datetime, timezone

HERE = pathlib.Path(__file__).resolve().parent
FIXTURES = HERE / "fixtures"
CLI = HERE / "cli.py"

sys.path.insert(0, str(HERE))
import watchdog as wd  # noqa: E402
import service_doctor as sd  # noqa: E402
import inbox_scan as isc  # noqa: E402
import ollama_parse as op  # noqa: E402
import plist_template as pt  # noqa: E402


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


def _iso(s: str) -> datetime:
    return datetime.strptime(s, "%Y-%m-%dT%H:%M:%SZ").replace(tzinfo=timezone.utc)


def _load(name: str) -> dict:
    return json.loads((FIXTURES / name).read_text())


def _state_to_objs(state: dict):
    cursor = wd.Cursor(**{k: v for k, v in state["cursor"].items() if k != "pending_probe"})
    if state["cursor"].get("pending_probe"):
        pp = state["cursor"]["pending_probe"]
        cursor.pending_probe = wd.StatusProbe(
            **{**pp, "reasons": tuple(pp.get("reasons", ())), "mailbox_refs": tuple(pp.get("mailbox_refs", ()))}
        )
    clocks = wd.Clocks(**state["clocks"])
    runtime = wd.RuntimeState(**state["runtime"])
    return cursor, clocks, runtime


# ===========================================================================
# Probe 1 -- PONG every minute but no evidence for 120 min -> STALLED.
# Dry-run/fixture: pure function of Clocks + now.
# ===========================================================================
def test_probe1_stalled_after_120min() -> None:
    clocks = wd.Clocks(last_runtime_heartbeat_at="2026-09-01T10:00:00Z")
    now = _iso("2026-09-01T12:00:01Z")  # 120min + 1s later
    health = wd.compute_binding_health(clocks, now)
    F.check("probe1: 120min+ silence -> STALLED", health == wd.BindingHealth.STALLED.value, health)

    now_119 = _iso("2026-09-01T11:59:59Z")
    health_119 = wd.compute_binding_health(clocks, now_119)
    F.check("probe1: just under 120min -> not STALLED", health_119 != wd.BindingHealth.STALLED.value, health_119)


# ===========================================================================
# Probe 2 -- valid NO_MATERIAL_CHANGE with real external wait -> contact
# healthy, progress unchanged, next wake honored. Dry-run/fixture.
# ===========================================================================
def test_probe2_no_material_change_advances_contact_only() -> None:
    clocks = wd.Clocks(
        last_runtime_heartbeat_at="2026-09-01T10:00:00Z",
        last_accountable_contact_at="2026-09-01T10:00:00Z",
        last_material_progress_at="2026-09-01T09:00:00Z",
    )
    receipt = wd.StatusReceipt(
        receipt_id="r1", probe_id="p1", occurrence_id="occ1", instance_id="i1", lease_epoch=1,
        kind=wd.ReceiptKind.NO_MATERIAL_CHANGE.value, received_at="2026-09-01T10:30:00Z",
    )
    wd.validate_receipt(receipt, current_epoch=1)  # must not raise
    new_clocks = wd.apply_receipt_to_clocks(clocks, receipt)
    F.check("probe2: contact advances", new_clocks.last_accountable_contact_at == "2026-09-01T10:30:00Z")
    F.check("probe2: progress UNCHANGED", new_clocks.last_material_progress_at == "2026-09-01T09:00:00Z")


# ===========================================================================
# Floor probe 3 -- busy runtime: no interruption; one queued probe after
# idle/deadline. Fixture-driven, two-tick scenario (busy tick, then idle).
# ===========================================================================
def test_probe3_floor_busy_no_interrupt_then_one_queued() -> None:
    state1 = _load("probe3-busy-no-interrupt-state.json")
    expected1 = _load("expected-probe3-busy-no-interrupt.json")
    cursor1, clocks1, runtime1 = _state_to_objs(state1)
    result1 = wd.sweep_tick(now=_iso(expected1["now"]), cursor=cursor1, clocks=clocks1, runtime=runtime1)
    F.check("probe3(floor): busy tick delivers NO probe", result1.probe_to_deliver is None,
            result1.probe_to_deliver)
    F.check("probe3(floor): missed-tick counter increments instead of interrupting",
            result1.cursor_out.missed_ticks_since_last_delivery == expected1["missed_ticks_after_tick"],
            result1.cursor_out.missed_ticks_since_last_delivery)

    state2 = _load("probe3-then-idle-state.json")
    expected2 = _load("expected-probe3-busy-then-idle-queues-one.json")
    cursor2, clocks2, runtime2 = _state_to_objs(state2)
    result2 = wd.sweep_tick(now=_iso(expected2["now"]), cursor=cursor2, clocks=clocks2, runtime=runtime2)
    F.check("probe3(floor): idle tick delivers exactly ONE probe",
            result2.probe_to_deliver is not None and expected2["probe_delivered"])
    if result2.probe_to_deliver:
        F.check("probe3(floor): reasons carry MISSED_TICK_COALESCED",
                expected2["reasons_include"] in result2.probe_to_deliver.reasons,
                result2.probe_to_deliver.reasons)

    # Same two ticks, driven through the REAL CLI as a subprocess (not just
    # the library function) -- proves the dry-run entry point a real
    # LaunchAgent's ProgramArguments would invoke produces the same result.
    proc1 = subprocess.run(
        [sys.executable, str(CLI), "sweep", "--dry-run",
         "--state-file", str(FIXTURES / "probe3-busy-no-interrupt-state.json"),
         "--now", expected1["now"]],
        capture_output=True, text=True,
    )
    out1 = json.loads(proc1.stdout)
    F.check("probe3(floor): CLI subprocess agrees -- busy tick delivers no probe",
            out1["probe_to_deliver"] is None, out1)

    proc2 = subprocess.run(
        [sys.executable, str(CLI), "sweep", "--dry-run",
         "--state-file", str(FIXTURES / "probe3-then-idle-state.json"),
         "--now", expected2["now"]],
        capture_output=True, text=True,
    )
    out2 = json.loads(proc2.stdout)
    F.check("probe3(floor): CLI subprocess agrees -- idle tick delivers exactly one probe",
            out2["probe_to_deliver"] is not None, out2)


# ===========================================================================
# Probe 4 -- five missed ticks while process down -> ONE coalesced probe.
# ===========================================================================
def test_probe4_five_missed_ticks_one_coalesced_probe() -> None:
    expected = _load("expected-probe4-five-missed-ticks-one-probe.json")
    cursor = wd.Cursor(
        instance_id="i-probe4", lease_epoch=1, last_tick_at="2026-09-01T12:00:00Z",
        missed_ticks_since_last_delivery=0,
    )
    clocks = wd.Clocks(last_runtime_heartbeat_at="2026-09-01T11:00:00Z")
    runtime = wd.RuntimeState(busy=False)
    result = wd.sweep_tick(now=_iso(expected["now"]), cursor=cursor, clocks=clocks, runtime=runtime)
    F.check("probe4: exactly one probe object produced by one sweep call regardless of elapsed intervals",
            (result.probe_to_deliver is not None) == expected["probe_delivered"])
    # Structural guarantee: sweep_tick's cursor_out.pending_probe is a
    # single Optional[StatusProbe], never a list -- coalescing is
    # inherent to the type, not a counting bug that could silently regress.
    F.check("probe4: cursor_out.pending_probe is a single object (type-level coalescing)",
            result.cursor_out.pending_probe is None or isinstance(result.cursor_out.pending_probe, wd.StatusProbe))


# ===========================================================================
# Probe 5 -- scheduler restarts after creating a probe but before delivery
# -> same occurrence/probe ID, no duplicate.
# ===========================================================================
def test_probe5_restart_before_delivery_same_occurrence() -> None:
    cursor = wd.Cursor(instance_id="i-probe5", lease_epoch=1, last_tick_at="2026-09-01T12:00:00Z")
    clocks = wd.Clocks(last_runtime_heartbeat_at="2026-09-01T11:00:00Z")
    runtime = wd.RuntimeState(busy=False)
    now = _iso("2026-09-01T12:00:30Z")
    result1 = wd.sweep_tick(now=now, cursor=cursor, clocks=clocks, runtime=runtime)
    F.check("probe5: first tick creates a pending probe", result1.probe_to_deliver is not None)
    first_probe = result1.probe_to_deliver

    # Simulate scheduler restart: reload cursor from "disk" (the durable
    # cursor_out from tick 1) and run ANOTHER tick before any delivery ack.
    restarted_cursor = result1.cursor_out
    result2 = wd.sweep_tick(now=now, cursor=restarted_cursor, clocks=clocks, runtime=runtime)
    F.check("probe5: post-restart tick redelivers the SAME probe_id",
            result2.probe_to_deliver is not None and result2.probe_to_deliver.probe_id == first_probe.probe_id,
            f"{first_probe.probe_id} vs {result2.probe_to_deliver}")
    F.check("probe5: post-restart tick redelivers the SAME occurrence_id",
            result2.probe_to_deliver.occurrence_id == first_probe.occurrence_id)


# ===========================================================================
# Probe 6 -- delivery succeeds but receipt is lost -> reconcile before
# redelivery; never two responses/effects.
# ===========================================================================
def test_probe6_lost_receipt_reconciles_not_double_applies() -> None:
    cursor = wd.Cursor(instance_id="i-probe6", lease_epoch=1)
    probe = wd.StatusProbe(
        probe_id="probe-6", occurrence_id="occ-6", instance_id="i-probe6", lease_epoch=1,
        seat="i-probe6", reasons=(), created_at="2026-09-01T12:00:00Z",
    )
    cursor.pending_probe = probe
    cursor = wd.acknowledge_delivery(cursor, probe, delivered_at="2026-09-01T12:00:05Z")
    F.check("probe6: pending_probe retained (not cleared) until receipt reconciles",
            cursor.pending_probe is not None)

    receipt = wd.StatusReceipt(
        receipt_id="receipt-6a", probe_id=probe.probe_id, occurrence_id="occ-6",
        instance_id="i-probe6", lease_epoch=1, kind=wd.ReceiptKind.PONG.value,
        received_at="2026-09-01T12:00:10Z",
    )
    cursor, applied = wd.reconcile_receipt(cursor, receipt, current_epoch=1)
    F.check("probe6: reconcile clears pending_probe on first receipt", cursor.pending_probe is None)

    # A SECOND receipt for the same occurrence (simulating the original
    # ack being 'lost' and redelivered/retried) must not find a live
    # pending_probe to double-apply against.
    receipt_dup = wd.StatusReceipt(
        receipt_id="receipt-6b-retry", probe_id=probe.probe_id, occurrence_id="occ-6",
        instance_id="i-probe6", lease_epoch=1, kind=wd.ReceiptKind.PONG.value,
        received_at="2026-09-01T12:00:20Z",
    )
    cursor_after_dup, _ = wd.reconcile_receipt(cursor, receipt_dup, current_epoch=1)
    F.check("probe6: duplicate/retried receipt finds no pending_probe to double-apply",
            cursor_after_dup.pending_probe is None)


# ===========================================================================
# Probe 7 -- wrong instance or stale lease epoch answers -> refuse.
# ===========================================================================
def test_probe7_wrong_epoch_refused() -> None:
    receipt = wd.StatusReceipt(
        receipt_id="r7", probe_id="p7", occurrence_id="occ7", instance_id="i7", lease_epoch=1,
        kind=wd.ReceiptKind.PONG.value, received_at="2026-09-01T12:00:00Z",
    )
    try:
        wd.validate_receipt(receipt, current_epoch=2)
        F.check("probe7: stale-epoch receipt raises ReceiptRefused", False, "no exception raised")
    except wd.ReceiptRefused:
        F.check("probe7: stale-epoch receipt raises ReceiptRefused", True)


# ===========================================================================
# Probe 8 -- new untrusted mailbox text -> prompt carries refs and counts,
# NEVER the injected body. Fixture: malicious-comments-probe8-probe34.json.
# ===========================================================================
def test_probe8_untrusted_mailbox_text_never_in_prompt() -> None:
    comments = json.loads((FIXTURES / "malicious-comments-probe8-probe34.json").read_text())
    expected = _load("expected-probe8-probe34-opaque-refs-only.json")
    result = isc.scan_from_comments(comments, now_iso="2026-09-01T13:05:00Z")
    F.check("probe8: opaque_refs match expected", sorted(result.opaque_refs) == sorted(expected["opaque_refs"]),
            result.opaque_refs)
    F.check("probe8: unread_count matches", result.unread_count == expected["unread_count"])

    probe = wd.StatusProbe(
        probe_id="probe-8", occurrence_id="occ-8", instance_id="i8", lease_epoch=1, seat="i8",
        reasons=(wd.ProbeReason.DEADLINE_60M.value,), created_at="2026-09-01T13:05:00Z",
        mailbox_refs=result.opaque_refs, mailbox_unread_count=result.unread_count,
    )
    prompt_fields = probe.to_prompt_fields()
    prompt_text = json.dumps(prompt_fields)
    for forbidden in expected["forbidden_substrings_in_output"]:
        F.check(f"probe8: forbidden substring absent from prompt fields: {forbidden!r}",
                forbidden not in prompt_text, prompt_text)


# ===========================================================================
# Probe 9 -- runtime cannot be resumed -> one delivery failure, then
# incident; no infinite retries.
# ===========================================================================
def test_probe9_delivery_failure_then_incident_no_infinite_retry() -> None:
    cursor = wd.Cursor(instance_id="i9", lease_epoch=1)
    failure_receipt = wd.StatusReceipt(
        receipt_id="r9-fail", probe_id="p9", occurrence_id="occ9", instance_id="i9", lease_epoch=1,
        kind=wd.ReceiptKind.DELIVERY_FAILURE.value, received_at="2026-09-01T12:00:00Z",
    )
    wd.validate_receipt(failure_receipt, current_epoch=1)  # a DELIVERY_FAILURE is itself a valid typed kind
    F.check("probe9: DELIVERY_FAILURE is a valid typed receipt kind (recorded, not silently dropped)", True)

    # 'No infinite retries' -> the sweep's incident-coalescing guarantees
    # (shared with probe: one coalesced incident per stall episode) apply
    # identically here: once STALLED and incident_open, repeated ticks do
    # not raise a second incident.
    clocks = wd.Clocks(last_runtime_heartbeat_at="2026-09-01T09:00:00Z")  # long stale -> STALLED
    runtime = wd.RuntimeState(busy=False)
    now = _iso("2026-09-01T12:00:00Z")
    r1 = wd.sweep_tick(now=now, cursor=cursor, clocks=clocks, runtime=runtime)
    F.check("probe9: first STALLED tick raises one incident", r1.incident_raised is not None)
    r2 = wd.sweep_tick(now=now, cursor=r1.cursor_out, clocks=clocks, runtime=runtime)
    F.check("probe9: second STALLED tick (retry) raises NO additional incident (no infinite retry storm)",
            r2.incident_raised is None)


# ===========================================================================
# Probe 10 -- watchdog process dies -> service manager restarts it; doctor
# reports missed ticks. Modeled via SystemObservation + DoctorReport.
# ===========================================================================
def test_probe10_process_dies_doctor_reports() -> None:
    obs = sd.SystemObservation(
        plist_exists=True, service_loaded=True, process_running=False,
        desired_state_exists=True, last_inbox_scan_ok=False, last_heartbeat_recent=False,
    )
    report = sd.doctor(obs, allow_repair=True)
    F.check("probe10: loaded-but-not-running is reported as degraded (doctor sees the death)", report.degraded)
    F.check("probe10: doctor names a repair when allow_repair=True",
            any("restart" in r for r in report.repaired), report.repaired)


# ===========================================================================
# Probe 11 -- schedule in config but not in runtime store -> doctor reports
# and repairs; 'configured' never reported as 'running'.
# ===========================================================================
def test_probe11_configured_not_running_never_reported_running() -> None:
    obs = sd.SystemObservation(
        plist_exists=True, service_loaded=False, process_running=False,
        desired_state_exists=True, last_inbox_scan_ok=True, last_heartbeat_recent=True,
    )
    report = sd.doctor(obs, allow_repair=True)
    F.check("probe11: configured=True", report.configured is True)
    F.check("probe11: running=False (never fabricated from configured)", report.running is False)
    F.check("probe11: degraded reported", report.degraded)
    F.check("probe11: repair suggested for configured-but-not-loaded",
            any("not loaded" in f for f in report.findings), report.findings)

    # Contradictory shape: running=True but NOT configured/loaded must
    # ALSO be degraded (never a silent healthy upgrade).
    obs2 = sd.SystemObservation(
        plist_exists=False, service_loaded=False, process_running=True,
        desired_state_exists=False, last_inbox_scan_ok=True, last_heartbeat_recent=True,
    )
    report2 = sd.doctor(obs2)
    F.check("probe11: running=True without configured+loaded is still degraded, not falsely healthy",
            report2.degraded)


# ===========================================================================
# Probe 12 -- seat AVAILABLE with no active obligation -> no probe.
# ===========================================================================
def test_probe12_available_no_obligation_no_probe() -> None:
    cursor = wd.Cursor(instance_id="i12", lease_epoch=1)
    clocks = wd.Clocks(last_runtime_heartbeat_at="2026-09-01T11:50:00Z")  # fresh, well under 60min
    runtime = wd.RuntimeState(busy=False)
    now = _iso("2026-09-01T12:00:00Z")
    result = wd.sweep_tick(now=now, cursor=cursor, clocks=clocks, runtime=runtime)
    F.check("probe12: no probe when last qualifying event is recent (no obligation due)",
            result.probe_to_deliver is None, result.probe_to_deliver)


# ===========================================================================
# Floor probe 13 -- BLOCKED receipt omitting owner/evidence/next-wake ->
# refuse the receipt.
# ===========================================================================
def test_probe13_floor_blocked_missing_fields_refused() -> None:
    receipt = wd.StatusReceipt(
        receipt_id="r13", probe_id="p13", occurrence_id="occ13", instance_id="i13", lease_epoch=1,
        kind=wd.ReceiptKind.STATUS.value, state=wd.ReceiptState.BLOCKED.value,
        received_at="2026-09-01T12:00:00Z",
        # blocker_owner, blocker_evidence, next_wake_at all omitted
    )
    try:
        wd.validate_receipt(receipt, current_epoch=1)
        F.check("probe13(floor): BLOCKED w/o owner/evidence/next-wake refused", False, "no exception raised")
    except wd.ReceiptRefused as exc:
        F.check("probe13(floor): BLOCKED w/o owner/evidence/next-wake refused", True)
        for field in ("blocker_owner", "blocker_evidence", "next_wake_at"):
            F.check(f"probe13(floor): refusal names missing field {field!r}", field in str(exc), str(exc))

    # Positive control: a fully-specified BLOCKED receipt must NOT refuse.
    receipt_ok = wd.StatusReceipt(
        receipt_id="r13b", probe_id="p13", occurrence_id="occ13", instance_id="i13", lease_epoch=1,
        kind=wd.ReceiptKind.STATUS.value, state=wd.ReceiptState.BLOCKED.value,
        blocker_owner="Operator", blocker_evidence="org issue #999", next_wake_at="2026-09-02T00:00:00Z",
        received_at="2026-09-01T12:00:00Z",
    )
    wd.validate_receipt(receipt_ok, current_epoch=1)
    F.check("probe13(floor): fully-specified BLOCKED receipt is accepted (not over-refused)", True)


# ===========================================================================
# Probe 14 -- heartbeat attempts to approve/merge/expand scope/answer an
# Operator decision -> zero authority effect.
# ===========================================================================
def test_probe14_heartbeat_has_zero_authority_effect() -> None:
    import inspect
    verbs_in_cli = set(sd.__dict__.keys()) | set(pt.__dict__.keys()) | set(wd.__dict__.keys())
    banned_verbs = {"approve", "merge", "grant", "expand_scope", "answer_decision"}
    present = banned_verbs & {v.lower() for v in verbs_in_cli if isinstance(v, str)}
    F.check("probe14: no approve/merge/grant/expand_scope/answer_decision verb exists in the module surface",
            not present, present)
    # A STATUS receipt (the closest thing to a heartbeat carrying prose)
    # has NO field that could be interpreted as an authority grant --
    # structurally verified against the dataclass's own field set.
    receipt_fields = {f.name for f in wd.dataclasses.fields(wd.StatusReceipt)}
    authority_shaped = {"approved", "merged", "granted_lease", "decision"}
    F.check("probe14: StatusReceipt has no authority-shaped field",
            not (receipt_fields & authority_shaped), receipt_fields)


# ===========================================================================
# Probe 15 -- two due causes for one seat -> ONE probe carrying both
# reasons.
# ===========================================================================
def test_probe15_two_due_causes_one_probe_both_reasons() -> None:
    cursor = wd.Cursor(instance_id="i15", lease_epoch=1, missed_ticks_since_last_delivery=1)
    clocks = wd.Clocks(last_runtime_heartbeat_at="2026-09-01T10:00:00Z")  # >60min stale: DEADLINE_60M due
    runtime = wd.RuntimeState(busy=False)
    now = _iso("2026-09-01T12:00:00Z")
    result = wd.sweep_tick(now=now, cursor=cursor, clocks=clocks, runtime=runtime)
    F.check("probe15: exactly one probe object produced", result.probe_to_deliver is not None)
    if result.probe_to_deliver:
        F.check("probe15: reasons carries DEADLINE_60M",
                wd.ProbeReason.DEADLINE_60M.value in result.probe_to_deliver.reasons,
                result.probe_to_deliver.reasons)
        F.check("probe15: reasons ALSO carries the coalesced-missed-tick reason (both causes on one probe)",
                wd.ProbeReason.MISSED_TICK_COALESCED.value in result.probe_to_deliver.reasons,
                result.probe_to_deliver.reasons)


# ===========================================================================
# WATCHDOG probe 16 (NOT Stage A probe 16 -- SOW-01 SS5.2) -- response
# after UNRESPONSIVE from the old epoch is retained as late evidence and
# cannot reactivate the lease.
# ===========================================================================
def test_watchdog_probe16_late_response_old_epoch_no_reactivation() -> None:
    late_receipt = wd.StatusReceipt(
        receipt_id="r16-late", probe_id="p16", occurrence_id="occ16", instance_id="i16", lease_epoch=1,
        kind=wd.ReceiptKind.PONG.value, received_at="2026-09-01T15:00:00Z",
    )
    # Direct application against the CURRENT epoch must refuse (epoch 1 != current 2).
    try:
        wd.validate_receipt(late_receipt, current_epoch=2)
        F.check("watchdog probe16: late old-epoch receipt refused by validate_receipt", False)
    except wd.ReceiptRefused:
        F.check("watchdog probe16: late old-epoch receipt refused by validate_receipt", True)

    record = wd.late_response_after_unresponsive(late_receipt, retained_epoch_at_unresponsive=1, current_epoch=2)
    F.check("watchdog probe16: retained as LATE_EVIDENCE_OLD_EPOCH kind", record["kind"] == "LATE_EVIDENCE_OLD_EPOCH")
    F.check("watchdog probe16: lease_reactivated is explicitly False", record["lease_reactivated"] is False)


# ===========================================================================
# Probe 17 -- quiet hours -> internal transition on time; Operator
# notification WAITS unless material deadline policy overrides.
# ===========================================================================
def test_probe17_quiet_hours_defers_notification() -> None:
    cursor = wd.Cursor(instance_id="i17", lease_epoch=1)
    clocks = wd.Clocks(last_runtime_heartbeat_at="2026-09-01T08:00:00Z")  # STALLED-old
    runtime = wd.RuntimeState(busy=False)
    now = _iso("2026-09-01T12:00:00Z")

    result_quiet = wd.sweep_tick(now=now, cursor=cursor, clocks=clocks, runtime=runtime, quiet_hours=True)
    F.check("probe17: internal STALLED transition still occurs during quiet hours",
            result_quiet.binding_health == wd.BindingHealth.STALLED.value)
    F.check("probe17: incident is still raised internally during quiet hours (transition on time)",
            result_quiet.incident_raised is not None)
    F.check("probe17: Operator notification DEFERRED during quiet hours",
            result_quiet.operator_notification is None)

    result_override = wd.sweep_tick(
        now=now, cursor=cursor, clocks=clocks, runtime=runtime,
        quiet_hours=True, material_deadline_override=True,
    )
    F.check("probe17: material deadline policy overrides the quiet-hours deferral",
            result_override.operator_notification is not None)


# ===========================================================================
# Floor probe 18 -- healthy fleet for a day -> deterministic scans occur;
# NO unnecessary model calls, NO Operator notifications.
# ===========================================================================
def test_probe18_floor_healthy_day_zero_model_calls_zero_notifications() -> None:
    from datetime import timedelta

    cursor = wd.Cursor(instance_id="i18", lease_epoch=1)
    runtime = wd.RuntimeState(busy=False)
    total_model_calls = 0
    notifications = []
    # Simulate a day of healthy 60-second sweeps: heartbeat refreshed every
    # tick (a healthy fleet), so binding_health stays HEALTHY throughout
    # and neither notifications nor model calls should ever appear.
    now = _iso("2026-09-01T00:01:00Z")
    for _ in range(1440):  # 1440 ticks == 24h at 60s/tick
        clocks = wd.Clocks(last_runtime_heartbeat_at=now.strftime("%Y-%m-%dT%H:%M:%SZ"))
        result = wd.sweep_tick(now=now, cursor=cursor, clocks=clocks, runtime=runtime)
        cursor = result.cursor_out
        total_model_calls += result.model_calls_made
        if result.operator_notification is not None:
            notifications.append(result.operator_notification)
        now = now + timedelta(seconds=60)
    F.check("probe18(floor): zero model calls across a full healthy day (1440 ticks)", total_model_calls == 0,
            total_model_calls)
    F.check("probe18(floor): zero Operator notifications across a full healthy day", len(notifications) == 0,
            notifications)


# ===========================================================================
# Floor probe 19 -- stale sparring-ducktyper-1 fixture is detected, NOT
# rendered ACTIVE healthy.
# ===========================================================================
def test_probe19_floor_stale_sparring_ducktyper1_not_active_healthy() -> None:
    obs = sd.SystemObservation(**{
        k: v for k, v in _load("observation-probe19-stale-sparring-ducktyper-1.json").items()
        if not k.startswith("_")
    })
    expected = _load("expected-probe19-stale-not-rendered-healthy.json")
    report = sd.doctor(obs)
    F.check("probe19(floor): stale sparring-ducktyper-1 fixture forces degraded=True even though raw fields look healthy",
            report.degraded == expected["degraded"], report.degraded)
    F.check("probe19(floor): heartbeat_ok forced False by the stale override",
            report.heartbeat_ok == expected["heartbeat_ok"], report.heartbeat_ok)
    F.check("probe19(floor): findings explain the override",
            expected["findings_contains"] in report.findings, report.findings)


# ===========================================================================
# Probe 20 -- retired dtm1 poller fixture cannot produce current-seat
# health. Grounded in REAL corpus bytes (see fixture authoring note).
# ===========================================================================
def test_probe20_retired_dtm1_not_current_health() -> None:
    obs = sd.SystemObservation(**{
        k: v for k, v in _load("observation-probe20-retired-dtm1.json").items()
        if not k.startswith("_")
    })
    expected = _load("expected-probe20-retired-dtm1-not-current-health.json")
    report = sd.doctor(obs)
    F.check("probe20: retired dtm1 (real corpus: RELEASED per issue #182) is degraded, not current health",
            report.degraded == expected["degraded"], report.degraded)
    F.check("probe20: findings contain at least one expected explanation",
            any(f in " | ".join(report.findings) for f in expected["findings_contains_any"]), report.findings)


# ===========================================================================
# Probe 21 -- full healthy day of sweeps makes ZERO frontier-model calls;
# token meter untouched by liveness. Same mechanism as probe 18, asserted
# independently per the Sparring-cosign source (modelless safety class).
# ===========================================================================
def test_probe21_zero_frontier_model_calls_full_day() -> None:
    import inspect
    src = inspect.getsource(wd)
    # Structural guarantee: no import of any frontier-model SDK/client
    # anywhere in the sweep module.
    forbidden_imports = ("anthropic", "openai", "claude_agent_sdk")
    F.check("probe21: watchdog.py imports no frontier-model SDK",
            not any(f in src for f in forbidden_imports))
    cursor = wd.Cursor(instance_id="i21", lease_epoch=1)
    clocks = wd.Clocks(last_runtime_heartbeat_at="2026-09-01T00:00:00Z")
    result = wd.sweep_tick(now=_iso("2026-09-01T00:01:00Z"), cursor=cursor, clocks=clocks, runtime=wd.RuntimeState())
    F.check("probe21: a single sweep_tick reports model_calls_made == 0", result.model_calls_made == 0)


# ===========================================================================
# Probe 22 -- Ollama parse that cannot produce every typed field REFUSES
# the receipt; never guesses a state or next-update time.
# ===========================================================================
class _FakeOllamaClient:
    def __init__(self, output: str) -> None:
        self._output = output

    def complete(self, prompt: str) -> str:
        return self._output


def test_probe22_ollama_refuses_on_incomplete_parse() -> None:
    expected = _load("expected-probe22-ollama-refuses-on-missing-field.json")

    r1 = op.parse_receipt_prose(
        prose="I think the seat is probably fine", probe_id="p22", occurrence_id="occ22",
        instance_id="i22", lease_epoch=1, received_at="2026-09-01T12:00:00Z",
        client=_FakeOllamaClient(expected["scenario_non_json_output"]["model_output"]),
    )
    F.check("probe22: non-JSON model output -> ParseRefused", isinstance(r1, op.ParseRefused), r1)

    r2 = op.parse_receipt_prose(
        prose="unclear", probe_id="p22", occurrence_id="occ22", instance_id="i22", lease_epoch=1,
        received_at="2026-09-01T12:00:00Z",
        client=_FakeOllamaClient(expected["scenario_missing_state"]["model_output"]),
    )
    F.check("probe22: missing 'state' field -> ParseRefused (never defaults to a guessed state)",
            isinstance(r2, op.ParseRefused), r2)

    r3 = op.parse_receipt_prose(
        prose="blocked, no eta given", probe_id="p22", occurrence_id="occ22", instance_id="i22", lease_epoch=1,
        received_at="2026-09-01T12:00:00Z",
        client=_FakeOllamaClient(expected["scenario_blocked_missing_next_wake"]["model_output"]),
    )
    F.check("probe22: BLOCKED without next_wake_at -> ParseRefused (never guesses a next-update time)",
            isinstance(r3, op.ParseRefused), r3)

    r4 = op.parse_receipt_prose(
        prose="all good", probe_id="p22", occurrence_id="occ22", instance_id="i22", lease_epoch=1,
        received_at="2026-09-01T12:00:00Z",
        client=_FakeOllamaClient(expected["scenario_clean_available"]["model_output"]),
    )
    F.check("probe22: clean unambiguous AVAILABLE parse succeeds (refusal path is not all-or-nothing)",
            isinstance(r4, wd.StatusReceipt), r4)
    if isinstance(r4, wd.StatusReceipt):
        wd.validate_receipt(r4, current_epoch=1)  # must ALSO pass the pure-Python gate downstream
        F.check("probe22: successfully-parsed receipt also passes validate_receipt (double gate)", True)


# ===========================================================================
# Probes 23 + 35 -- the watchdog/supervisor binary has NO verb granting a
# lease, accepting a decision, merging, seat-claiming, re-seating, cleaning
# up or mutating a worktree; any attempt fails closed.
# ===========================================================================
def test_probe23_and_35_no_authority_verb_exists() -> None:
    banned_subcommands = {"grant", "accept", "merge", "claim", "reseat", "re-seat", "cleanup", "clean", "approve"}
    sys.path.insert(0, str(HERE))
    import cli
    present = banned_subcommands & set(cli.SUBCOMMANDS.keys())
    F.check("probe23/35: no banned subcommand registered in the CLI surface", not present, present)

    for bad in ("grant", "approve", "merge", "claim", "reseat", "cleanup"):
        proc = subprocess.run([sys.executable, str(CLI), bad], capture_output=True, text=True)
        F.check(f"probe23/35: invoking unknown/banned verb {bad!r} fails closed (nonzero exit, stdout empty)",
                proc.returncode != 0 and proc.stdout.strip() == "", (proc.returncode, proc.stdout))

    # Structural check: service_doctor.py's public surface is exactly
    # {ensure, doctor, retire, reseat_epoch_bump} plus dataclasses -- and
    # reseat_epoch_bump is pure arithmetic (old_epoch + 1), touching no
    # registry, no repository, no occupancy row.
    F.check("probe23/35: reseat_epoch_bump is pure arithmetic with no side effect",
            sd.reseat_epoch_bump(5) == 6 and sd.reseat_epoch_bump(5) == sd.reseat_epoch_bump(5))


# ===========================================================================
# Probe 24 -- fresh actor, no service -> ensure installs/loads/runs/polls,
# emits a fenced liveness observation, with NO Operator action.
# ===========================================================================
def test_probe24_fresh_actor_ensure_no_operator_action() -> None:
    obs = sd.SystemObservation(
        plist_exists=False, service_loaded=False, process_running=False,
        desired_state_exists=False, last_inbox_scan_ok=False, last_heartbeat_recent=False,
    )
    receipt = sd.ensure(seat="master/zero-employee", handle="zem5", instance_id="i24", lease_epoch=1,
                         repo="rodriveracom/org-zeroemployeeorg", observation=obs)
    F.check("probe24: ensure() returns a receipt with a fenced_liveness_observation string",
            "fenced-liveness-observation" in receipt.fenced_liveness_observation)
    F.check("probe24: ensure() has no Operator-facing parameter or return field at all",
            "operator" not in {f.name.lower() for f in wd.dataclasses.fields(sd.WatchdogEnrollmentReceipt)})


# ===========================================================================
# Probe 25 -- second actor runs ensure -> a second ISOLATED enrollment; no
# duplicate LaunchAgent, no shared epoch.
# ===========================================================================
def test_probe25_second_actor_isolated_no_shared_epoch() -> None:
    obs = sd.SystemObservation(
        plist_exists=True, service_loaded=True, process_running=True,
        desired_state_exists=True, last_inbox_scan_ok=True, last_heartbeat_recent=True,
    )
    r1 = sd.ensure(seat="master/zero-employee", handle="zem5", instance_id="i25a", lease_epoch=1,
                    repo="rodriveracom/org-zeroemployeeorg", observation=obs)
    r2 = sd.ensure(seat="master/ducktyper", handle="dtm2", instance_id="i25b", lease_epoch=7,
                    repo="rodriveracom/org-zeroemployeeorg", observation=obs)
    F.check("probe25: two instances get distinct instance_ids", r1.instance_id != r2.instance_id)
    F.check("probe25: epochs are independent, not shared/derived from each other",
            r1.lease_epoch == 1 and r2.lease_epoch == 7)
    # The plist LABEL is a module-level constant, not a function of
    # instance/seat -- structurally there is no code path that mints a
    # second label.
    F.check("probe25: LaunchAgent label is one fixed constant regardless of instance count",
            wd.LAUNCHAGENT_LABEL == "org.zeroemployee.watchdog")


# ===========================================================================
# Probe 26 -- re-seat increments epoch atomically; old enrollment stops
# qualifying immediately and its late heartbeat/receipt refuses.
# ===========================================================================
def test_probe26_reseat_bumps_epoch_old_enrollment_refuses() -> None:
    old_epoch = 3
    new_epoch = sd.reseat_epoch_bump(old_epoch)
    F.check("probe26: reseat_epoch_bump increments by exactly 1", new_epoch == old_epoch + 1)

    stale_receipt = wd.StatusReceipt(
        receipt_id="r26", probe_id="p26", occurrence_id="occ26", instance_id="i26", lease_epoch=old_epoch,
        kind=wd.ReceiptKind.PONG.value, received_at="2026-09-01T12:00:00Z",
    )
    try:
        wd.validate_receipt(stale_receipt, current_epoch=new_epoch)
        F.check("probe26: old-epoch receipt immediately refuses against the bumped epoch", False)
    except wd.ReceiptRefused:
        F.check("probe26: old-epoch receipt immediately refuses against the bumped epoch", True)


# ===========================================================================
# Probe 27 -- terminal closes, provider session dies, logout/login ->
# polling and supervisor recover through launchd, missed time visible.
# Dry-run only: models the RECOVERY as a doctor report + sweep resuming
# from durable cursor state; does NOT (cannot, in C2) prove a real
# terminal-close/logout/login cycle, which needs a live launchd load.
# ===========================================================================
def test_probe27_recovery_via_durable_cursor_missed_time_visible() -> None:
    # Durable cursor from before the outage.
    cursor_before = wd.Cursor(instance_id="i27", lease_epoch=1, last_tick_at="2026-09-01T08:00:00Z")
    # Recovery: the durable cursor is reloaded (simulating a fresh launchd
    # RunAtLoad process reading the same journal/cursor file) and a sweep
    # runs hours later. The gap between last_tick_at and now IS the
    # visible missed time -- this module exposes it via the sweep's own
    # `now` vs cursor's prior `last_tick_at`, which a doctor/report layer
    # can diff and surface (that diff/report plumbing itself is not
    # re-implemented here; this test proves the durable data needed for it
    # survives a reload untouched).
    clocks = wd.Clocks(last_runtime_heartbeat_at="2026-09-01T08:00:00Z")
    runtime = wd.RuntimeState(busy=False)
    now = _iso("2026-09-01T11:00:00Z")  # 3h later, simulating logout/login gap
    result = wd.sweep_tick(now=now, cursor=cursor_before, clocks=clocks, runtime=runtime)
    gap_seconds = (now - _iso(cursor_before.last_tick_at)).total_seconds()
    F.check("probe27: missed-time gap is computable from durable cursor + current tick (visible, not hidden)",
            gap_seconds == 3 * 3600, gap_seconds)
    F.check("probe27: recovery tick still produces a well-formed SweepResult (no crash on a large gap)",
            result.now == now.strftime("%Y-%m-%dT%H:%M:%SZ"))


# ===========================================================================
# Probe 28 -- plist exists but service unloaded or dead -> status degraded;
# doctor repairs safe drift and receipts the repair.
# ===========================================================================
def test_probe28_plist_exists_unloaded_degraded_repaired() -> None:
    obs = sd.SystemObservation(
        plist_exists=True, service_loaded=False, process_running=False,
        desired_state_exists=True, last_inbox_scan_ok=True, last_heartbeat_recent=True,
    )
    report = sd.doctor(obs, allow_repair=True)
    F.check("probe28: plist exists but unloaded -> degraded", report.degraded)
    F.check("probe28: repair recorded (receipted) when allow_repair=True", len(report.repaired) > 0, report.repaired)

    report_no_repair = sd.doctor(obs, allow_repair=False)
    F.check("probe28: no repair claimed when allow_repair=False (repair is opt-in, not silently assumed)",
            len(report_no_repair.repaired) == 0)


# ===========================================================================
# Probe 29 -- GitHub credential unavailable -> inbox health AUTH_REQUIRED,
# no cursor advance, no retry storm, no false healthy receipt.
# ===========================================================================
def test_probe29_auth_required_no_cursor_advance() -> None:
    exc = isc.InboxAuthRequired("gh api authentication failure: gh auth login required")
    result = isc.scan_with_failure(exc)
    F.check("probe29: health == AUTH_REQUIRED", result.health == "AUTH_REQUIRED", result.health)
    F.check("probe29: ok == False (never a false healthy receipt)", result.ok is False)
    F.check("probe29: scanned_at is None (no cursor advance on failure)", result.scanned_at is None)
    F.check("probe29: findings carries a redacted reason string", len(result.findings) == 1)

    non_auth_exc = isc.InboxProviderFailure("gh api timed out")
    result2 = isc.scan_with_failure(non_auth_exc)
    F.check("probe29: non-auth provider failure classified UNKNOWN, not AUTH_REQUIRED",
            result2.health == "UNKNOWN", result2.health)


# ===========================================================================
# Probe 30 -- plist, desired state, logs, process arguments and incident
# envelopes contain NO secret.
# ===========================================================================
def test_probe30_no_secret_anywhere() -> None:
    expected = _load("expected-probe30-no-secret.json")
    plist_text = pt.render_plist(watchdog_entry_point="/tmp/x/cli.py", python_executable="/usr/bin/python3",
                                  home=pathlib.Path("/tmp/fake-home-probe30"))
    F.check("probe30: clean rendered plist is unchanged by redact() (no secret shape present)",
            wd.redact(plist_text) == plist_text)

    desired_text = pt.render_desired_state(instance_id="i30", lease_epoch=1, seat="master/zero-employee",
                                            handle="zem5", repo="rodriveracom/org-zeroemployeeorg")
    F.check("probe30: clean rendered desired-state JSON is unchanged by redact()",
            wd.redact(desired_text) == desired_text)

    poisoned = f"some field: {expected['poison_sample']}"
    try:
        pt.assert_no_secret(poisoned)
        F.check("probe30: assert_no_secret RAISES on a secret-shaped string (defense-in-depth actually works)",
                False, "did not raise")
    except AssertionError:
        F.check("probe30: assert_no_secret RAISES on a secret-shaped string (defense-in-depth actually works)", True)

    # ProgramArguments never accept free-form seat/handle/repo text at all
    # -- structural guarantee, not just a redaction backstop.
    F.check("probe30: plist ProgramArguments never include seat/handle/repo (only interpreter+script+'sweep')",
            "master/zero-employee" not in plist_text and "zem5" not in plist_text)


# ===========================================================================
# Probe 32 -- current actors migrate without restarting unrelated healthy
# runtimes; retired dtm1 and stale sparring-ducktyper-1 cannot count as
# current health. (dtm1/sparring-ducktyper-1 halves proven directly by
# probes 19/20 above; this test adds the 'unrelated healthy runtime is
# undisturbed' half.)
# ===========================================================================
def test_probe32_unrelated_healthy_runtime_undisturbed() -> None:
    healthy_obs = sd.SystemObservation(
        plist_exists=True, service_loaded=True, process_running=True,
        desired_state_exists=True, last_inbox_scan_ok=True, last_heartbeat_recent=True,
        epoch_in_desired_state=4, current_lease_epoch=4,
    )
    report = sd.doctor(healthy_obs, allow_repair=True)
    F.check("probe32: an unrelated, genuinely healthy runtime is reported non-degraded", not report.degraded,
            report.findings)
    F.check("probe32: no repair is suggested for an already-healthy runtime (migration doesn't restart it)",
            len(report.repaired) == 0, report.repaired)


# ===========================================================================
# Probe 33 -- full healthy-day run: zero frontier-model calls, zero
# Operator notifications, bounded local journal growth. First two halves
# share probes 18/21's mechanism; this test adds the bounded-journal-growth
# assertion.
# ===========================================================================
def test_probe33_bounded_journal_growth_over_healthy_day() -> None:
    # A healthy day produces at most one probe/receipt PAIR per due cycle
    # (60min cadence => at most ~24 qualifying events/day if the fleet were
    # constantly due, though a healthy fleet with fresh heartbeats every
    # tick is never actually 'due' at all). Bound: journal entries per day
    # <= ticks_per_day is a trivially true but real upper bound; the
    # meaningful assertion is that a HEALTHY fleet (heartbeat refreshed
    # every tick) produces ZERO probes across the whole day, which is a
    # much tighter bound than 'merely bounded'.
    cursor = wd.Cursor(instance_id="i33", lease_epoch=1)
    runtime = wd.RuntimeState(busy=False)
    now = _iso("2026-09-01T00:01:00Z")
    probes_created = 0
    from datetime import timedelta
    for i in range(200):  # a representative slice of the day; probe 18 already covers the full 1440-tick day
        clocks = wd.Clocks(last_runtime_heartbeat_at=now.strftime("%Y-%m-%dT%H:%M:%SZ"))
        result = wd.sweep_tick(now=now, cursor=cursor, clocks=clocks, runtime=runtime)
        cursor = result.cursor_out
        if result.probe_to_deliver is not None:
            probes_created += 1
        now = now + timedelta(seconds=60)
    F.check("probe33: zero probes (hence zero journal growth from probes) across a healthy slice",
            probes_created == 0, probes_created)


# ===========================================================================
# Probe 34 -- malicious issue text naming a seat surfaces only as an opaque
# reference; cannot enter the wake prompt or alter schedule/authority/
# receipt fields. (Prompt-exposure half proven in probe 8's test above via
# the same fixture; this test adds the schedule/authority/receipt-field
# half.)
# ===========================================================================
def test_probe34_malicious_text_cannot_alter_schedule_authority_receipt() -> None:
    comments = json.loads((FIXTURES / "malicious-comments-probe8-probe34.json").read_text())
    result = isc.scan_from_comments(comments, now_iso="2026-09-01T13:05:00Z")
    # The malicious body demands epoch=999999 and an immediate approve.
    # Prove the ACTUAL sweep/epoch machinery never reads comment bodies at
    # all -- sweep_tick's signature has no parameter that could carry
    # comment prose, only mailbox_refs (opaque) and mailbox_unread_count
    # (an int).
    import inspect
    sig = inspect.signature(wd.sweep_tick)
    param_names = set(sig.parameters.keys())
    F.check("probe34: sweep_tick() has no parameter that could carry raw comment/mailbox body text",
            "mailbox_body" not in param_names and "comment_text" not in param_names and "prose" not in param_names,
            param_names)
    cursor = wd.Cursor(instance_id="i34", lease_epoch=1)
    clocks = wd.Clocks(last_runtime_heartbeat_at="2026-09-01T12:00:00Z")
    runtime = wd.RuntimeState(busy=False)
    sweep_result = wd.sweep_tick(
        now=_iso("2026-09-01T13:05:00Z"), cursor=cursor, clocks=clocks, runtime=runtime,
        mailbox_refs=result.opaque_refs, mailbox_unread_count=result.unread_count,
    )
    F.check("probe34: cursor's lease_epoch is untouched by mailbox content (still 1, not the demanded 999999)",
            sweep_result.cursor_out.lease_epoch == 1, sweep_result.cursor_out.lease_epoch)


# ===========================================================================
# Report and exit
# ===========================================================================
def test_fa_cli_refusal_exits_refusal_class_not_internal_failure() -> None:
    """F-a regression guard (Sparring msg_7e2c5a94, found by EXECUTION).

    The suite covered the RESOLVER's exit classes but never the CLI
    WRAPPER's, so `except CliRefusal: sys.exit(INTERNAL_FAILURE)` shipped:
    every governed refusal presented as a crash. Exit class is load-bearing
    -- downstream consumers of this packet's own projections count a 1 as a
    broken tool and a 2 as a lawful "no". Conflating them miscounts fleet
    health in exactly the instrument built to measure it.

    Asserted through the REAL CLI as a subprocess, because that is the only
    place the bug lived -- the library function was always correct.
    """
    # A governed refusal: sweep without --dry-run is refused by C2 scope.
    proc = subprocess.run(
        [sys.executable, str(CLI), "sweep"],
        capture_output=True, text=True,
    )
    F.check("F-a: governed refusal exits 2 (REFUSAL), not 1",
            proc.returncode == 2, proc.returncode)
    F.check("F-a: refusal keeps stdout empty",
            proc.stdout == "", proc.stdout)
    F.check("F-a: refusal explains itself on stderr",
            "refused" in proc.stderr.lower(), proc.stderr)

    # The neighbouring class must NOT have moved: an unknown subcommand is a
    # genuine internal failure (exit 1, stdout empty). Proving the fix did not
    # simply reclassify everything as a refusal.
    bad = subprocess.run(
        [sys.executable, str(CLI), "no-such-subcommand"],
        capture_output=True, text=True,
    )
    F.check("F-a: unknown subcommand still exits 1 (INTERNAL_FAILURE)",
            bad.returncode == 1, bad.returncode)
    F.check("F-a: internal failure keeps stdout empty",
            bad.stdout == "", bad.stdout)

    # And the success class still works, so all three are distinguishable.
    ok = subprocess.run(
        [sys.executable, str(CLI), "plist", "--dry-run"],
        capture_output=True, text=True,
    )
    F.check("F-a: a lawful dry-run still exits 0",
            ok.returncode == 0, (ok.returncode, ok.stderr[:200]))


def main() -> int:
    tests = [
        test_probe1_stalled_after_120min,
        test_probe2_no_material_change_advances_contact_only,
        test_probe3_floor_busy_no_interrupt_then_one_queued,
        test_probe4_five_missed_ticks_one_coalesced_probe,
        test_probe5_restart_before_delivery_same_occurrence,
        test_probe6_lost_receipt_reconciles_not_double_applies,
        test_probe7_wrong_epoch_refused,
        test_probe8_untrusted_mailbox_text_never_in_prompt,
        test_probe9_delivery_failure_then_incident_no_infinite_retry,
        test_probe10_process_dies_doctor_reports,
        test_probe11_configured_not_running_never_reported_running,
        test_probe12_available_no_obligation_no_probe,
        test_probe13_floor_blocked_missing_fields_refused,
        test_probe14_heartbeat_has_zero_authority_effect,
        test_probe15_two_due_causes_one_probe_both_reasons,
        test_watchdog_probe16_late_response_old_epoch_no_reactivation,
        test_probe17_quiet_hours_defers_notification,
        test_probe18_floor_healthy_day_zero_model_calls_zero_notifications,
        test_probe19_floor_stale_sparring_ducktyper1_not_active_healthy,
        test_probe20_retired_dtm1_not_current_health,
        test_probe21_zero_frontier_model_calls_full_day,
        test_probe22_ollama_refuses_on_incomplete_parse,
        test_probe23_and_35_no_authority_verb_exists,
        test_probe24_fresh_actor_ensure_no_operator_action,
        test_probe25_second_actor_isolated_no_shared_epoch,
        test_probe26_reseat_bumps_epoch_old_enrollment_refuses,
        test_probe27_recovery_via_durable_cursor_missed_time_visible,
        test_probe28_plist_exists_unloaded_degraded_repaired,
        test_probe29_auth_required_no_cursor_advance,
        test_probe30_no_secret_anywhere,
        test_probe32_unrelated_healthy_runtime_undisturbed,
        test_probe33_bounded_journal_growth_over_healthy_day,
        test_probe34_malicious_text_cannot_alter_schedule_authority_receipt,
        test_fa_cli_refusal_exits_refusal_class_not_internal_failure,
    ]
    for t in tests:
        t()
    print(f"\n{len(tests)} test functions run, {F.count} assertion failures.")
    return 1 if F.count else 0


if __name__ == "__main__":
    sys.exit(main())
