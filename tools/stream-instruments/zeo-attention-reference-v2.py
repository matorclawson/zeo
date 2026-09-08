#!/usr/bin/env python3
"""PROVES: bounded design-policy examples, not the production Go planner.
PAID-FAILURE: source presence and attractive fixtures do not establish integration.
proven-at: see the issue 641 execution receipt; synthetic day/week inputs only.
"""

from dataclasses import asdict, dataclass
import hashlib
import json
import unittest


@dataclass(frozen=True)
class Work:
    id: str
    organization: str
    ready: int
    minutes: int
    priority: int = 0
    missed: bool = False


def propose(work, windows, now=0):
    """Minute offsets in one explicit horizon; no calendar discovery or writes."""
    windows = sorted(windows)
    if any(start >= end for start, end in windows):
        raise ValueError("invalid availability")
    if any(windows[i][1] > windows[i + 1][0] for i in range(len(windows) - 1)):
        raise ValueError("overlapping operator windows")
    if len({w.id for w in work}) != len(work) or any(w.minutes <= 0 for w in work):
        raise ValueError("invalid work identity or estimate")
    ordered = sorted(work, key=lambda w: (w.priority, w.organization, w.id))
    free = [(max(start, now), end) for start, end in windows if end > now]
    scheduled, held = [], []
    for item in ordered:
        if item.missed:
            held.append({"id": item.id, "reason": "missed window; explicit replan required"})
            continue
        for index, (start, end) in enumerate(free):
            begin = max(start, item.ready)
            if begin + item.minutes <= end:
                scheduled.append({"id": item.id, "organization": item.organization, "start": begin, "end": begin + item.minutes})
                # Keep the earlier free span when higher-priority work is not ready yet.
                free[index:index + 1] = ([(start, begin)] if start < begin else []) + ([(begin + item.minutes, end)] if begin + item.minutes < end else [])
                break
        else:
            held.append({"id": item.id, "reason": "no coherent ready slot"})
    basis = {"work": [asdict(w) for w in ordered], "windows": windows, "now": now}
    revision = hashlib.sha256(json.dumps(basis, sort_keys=True, separators=(",", ":")).encode()).hexdigest()
    return {"revision": revision, "state": "PROPOSED", "scheduled": scheduled, "held": held}


def present(kind, minute, windows, rest, *, requested=False, suppressed=(), cross_window=(), cross_rest=()):
    """Permission to draw attention only; never effect authorization."""
    if kind in suppressed:
        return "INSPECTION_ONLY" if requested else "QUIET"
    if requested:
        return "INSPECTION_ONLY"
    if any(start <= minute < end for start, end in rest):
        return "EXPLICIT_EXCEPTION" if kind in cross_rest else "QUIET"
    if any(start <= minute < end for start, end in windows):
        return "SCHEDULED"
    return "EXPLICIT_EXCEPTION" if kind in cross_window else "QUIET"


DAY = [Work("readme", "zeroemployee", 530, 20, 0), Work("lesson", "profrod", 520, 35, 1), Work("release", "ducktyper", 540, 45, 2)]
DAY_WINDOWS = [(540, 600), (840, 900)]
WEEK = [Work("quote", "print-shop", 2300, 25, 0), Work("paper-choice", "print-shop", 2300, 10, 1)]
WEEK_WINDOWS = [(2400, 2460)]  # One declared Tuesday window, not a fetched calendar.


class AttentionReferenceTests(unittest.TestCase):
    def test_operator_shape_is_one_shared_capacity(self):
        plan = propose(DAY, DAY_WINDOWS)
        self.assertEqual([(r["id"], r["start"], r["end"]) for r in plan["scheduled"]], [("readme", 540, 560), ("lesson", 560, 595), ("release", 840, 885)])
        self.assertEqual(plan["state"], "PROPOSED")
        self.assertEqual(plan["held"], [])

    def test_ready_work_can_use_prefix_before_a_later_ready_item(self):
        plan = propose([Work("later", "one", 580, 20, 0), Work("earlier", "two", 540, 35, 1)], [(540, 600)])
        self.assertEqual([(r["id"], r["start"], r["end"]) for r in plan["scheduled"]], [("later", 580, 600), ("earlier", 540, 575)])
        self.assertEqual(plan["held"], [])

    def test_david_week_has_one_shared_window(self):
        plan = propose(WEEK, WEEK_WINDOWS)
        self.assertEqual([(r["start"], r["end"]) for r in plan["scheduled"]], [(2400, 2425), (2425, 2435)])

    def test_no_arbitrary_session_splitting(self):
        plan = propose([Work("coherent", "profrod", 0, 45)], [(0, 30), (60, 75)])
        self.assertEqual(plan["scheduled"], [])
        self.assertEqual(plan["held"][0]["reason"], "no coherent ready slot")

    def test_input_permutation_is_deterministic_and_change_invalidates(self):
        self.assertEqual(propose(DAY, DAY_WINDOWS), propose(list(reversed(DAY)), list(reversed(DAY_WINDOWS))))
        self.assertNotEqual(propose(DAY, DAY_WINDOWS)["revision"], propose(DAY, [(550, 600), (840, 900)])["revision"])

    def test_empty_and_invalid_inputs(self):
        self.assertEqual(propose([], [])['scheduled'], [])
        self.assertEqual(len(propose(DAY, [])['held']), 3)
        with self.assertRaises(ValueError):
            propose(DAY, [(0, 20), (10, 30)])
        with self.assertRaises(ValueError):
            propose([DAY[0], DAY[0]], DAY_WINDOWS)

    def test_missed_window_does_not_roll_forward(self):
        plan = propose([Work("missed", "zeroemployee", 0, 10, missed=True)], [(0, 10), (20, 30)], now=11)
        self.assertEqual(plan['scheduled'], [])
        self.assertEqual(plan['held'][0]['reason'], "missed window; explicit replan required")

    def test_rest_emits_zero_automatic_presentations_without_explicit_class(self):
        rest = [(0, 480), (1080, 1440)]
        for kind in ["BRIEFING", "ARTIFACT_REVIEW", "EXCEPTION", "BLOCKED_REPAIR", "UNCERTAINTY"]:
            for minute in list(range(480)) + list(range(1080, 1440)):
                self.assertEqual(present(kind, minute, DAY_WINDOWS, rest, cross_window=(kind,)), "QUIET")
        self.assertEqual(present("EXCEPTION", 100, DAY_WINDOWS, rest, cross_rest=("EXCEPTION",)), "EXPLICIT_EXCEPTION")

    def test_scheduled_salience_and_deliberate_inspection_are_distinct(self):
        self.assertEqual(present("ARTIFACT_REVIEW", 539, DAY_WINDOWS, []), "QUIET")
        self.assertEqual(present("ARTIFACT_REVIEW", 540, DAY_WINDOWS, []), "SCHEDULED")
        self.assertEqual(present("ARTIFACT_REVIEW", 600, DAY_WINDOWS, []), "QUIET")
        self.assertEqual(present("ARTIFACT_REVIEW", 539, DAY_WINDOWS, [], requested=True), "INSPECTION_ONLY")

    def test_durable_answer_suppresses_class_without_authorizing_work(self):
        for minute in [540, 550, 845]:
            self.assertEqual(present("routine_question", minute, DAY_WINDOWS, [], suppressed=("routine_question",)), "QUIET")
        self.assertEqual(propose(DAY, DAY_WINDOWS)['state'], "PROPOSED")


if __name__ == "__main__":
    print(json.dumps({"scope": "synthetic reference model; not Go runtime or live calendar proof", "operator_day": propose(DAY, DAY_WINDOWS), "david_week": propose(WEEK, WEEK_WINDOWS)}, indent=2), flush=True)
    unittest.main(verbosity=2)
