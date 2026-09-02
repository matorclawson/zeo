#!/usr/bin/env python3
"""Independent fixture tests for resolve_membership.py (C1, Stage A probe 16,
42, 45, 47).

INDEPENDENT AUTHORSHIP (dossier item 8, SOW-01 C1): every `expected-*.json`
file in fixtures/ was written by hand, from reading the input bytes and the
probe assertion text, BEFORE this file ever executed resolve_membership.py.
The authoring note embedded in each expected-*.json file states what was read
and how the expectation was derived. This test file only ASSERTS agreement —
it does not generate expectations from the resolver. A reviewer can verify
this claim by diffing an expected-*.json's `_authoring_note` field against
resolve_membership.py's git history: the note names probe text and fold rules
from render_orgchart.py's own docstring, not resolver internals.

Run directly:  python3 tools/seat-registry/test_resolve_membership.py
Exit 0 = all cases passed. Exit 1 = at least one failed (message on stderr
names which). This mirrors the resolver's own exit-code discipline rather
than depending on a test framework this repo does not otherwise use
(no pytest, no Makefile, no requirements.txt found anywhere in this repo as
of this checkpoint — see the C1 report for what was searched).
"""

from __future__ import annotations

import json
import pathlib
import subprocess
import sys
import unittest.mock as mock

HERE = pathlib.Path(__file__).resolve().parent
FIXTURES = HERE / "fixtures"
RESOLVER = HERE / "resolve_membership.py"

sys.path.insert(0, str(HERE))
import resolve_membership as rm  # noqa: E402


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
# Stage A probe 42 — two exclusive occupants -> AMBIGUOUS, exit 2, no
# freshness tiebreak. Driven end-to-end through the CLI (subprocess) so the
# test also exercises the real --from-file argv path and the real exit code,
# not just the library function.
# ---------------------------------------------------------------------------
def test_probe42_ambiguous() -> None:
    expected = json.loads((FIXTURES / "expected-synthetic-probe42-ambiguous.json").read_text())
    input_path = FIXTURES / "synthetic-probe42-ambiguous-dual-occupant.json"

    proc = subprocess.run(
        [sys.executable, str(RESOLVER), "status",
         "--seat", expected["seat"], "--project", expected["project"],
         "--from-file", str(input_path)],
        capture_output=True, text=True,
    )
    F.check("probe42: exit code is 2 (AMBIGUOUS)", proc.returncode == expected["expect_exit_code"],
            f"got {proc.returncode}")
    out = json.loads(proc.stdout)
    F.check("probe42: state is AMBIGUOUS", out["state"] == "AMBIGUOUS", out.get("state"))
    got_handles = sorted(o["handle"] for o in out["occupants"])
    F.check("probe42: both occupants present, neither dropped",
            got_handles == sorted(expected["expect_occupant_handles"]),
            f"got {got_handles}")
    F.check("probe42: findings mention two distinct ACTIVE claims",
            out["findings"] == expected["findings"], out.get("findings"))
    # The freshness-tiebreak attack: zex2 (later comment) must NOT appear
    # alone, and the response must not carry any field that ranks one
    # occupant above the other (no 'winner', 'selected', 'preferred' key).
    F.check("probe42: no ranking/selection field leaks a freshness winner",
            not any(k in out for k in ("winner", "selected", "preferred", "current")),
            list(out.keys()))


# ---------------------------------------------------------------------------
# Stage A probe 45 — provider/auth failure renders UNKNOWN or AUTH_REQUIRED
# with cutoff and findings; never VACANT/AVAILABLE/healthy by default.
# Two sub-cases: a bare provider failure (non-auth-shaped stderr) and an
# auth-shaped failure (stderr contains an auth marker). No network call is
# made; `gh` is monkeypatched via subprocess.run so this stays offline.
# ---------------------------------------------------------------------------
def test_probe45_provider_failure() -> None:
    fake_proc = mock.Mock(returncode=1, stdout="", stderr="gh: connection reset by peer")
    with mock.patch.object(rm.subprocess, "run", return_value=fake_proc):
        result = rm.run_status(["--seat", "master", "--project", "zero-employee"])
    # run_status prints to stdout itself; capture via monkeypatched print instead
    F.check("probe45/provider: exit code is 2 (governed refusal)", result == rm.REFUSAL, result)


def test_probe45_provider_failure_state_and_stdout() -> None:
    fake_proc = mock.Mock(returncode=1, stdout="", stderr="gh: connection reset by peer")
    buf = []
    with mock.patch.object(rm.subprocess, "run", return_value=fake_proc), \
         mock.patch("builtins.print", side_effect=lambda *a, **k: buf.append(a[0] if a else "")):
        rm.run_status(["--seat", "master", "--project", "zero-employee"])
    out = json.loads(buf[-1])
    F.check("probe45/provider: state is UNKNOWN (not VACANT/AVAILABLE)", out["state"] == "UNKNOWN", out["state"])
    F.check("probe45/provider: findings present", len(out["findings"]) >= 1, out["findings"])
    F.check("probe45/provider: cutoff present", bool(out["source"]["cutoff"]), out["source"])
    F.check("probe45/provider: occupants empty, nothing fabricated", out["occupants"] == [], out["occupants"])


def test_no_secret_in_output_when_gh_stderr_contains_token_shape() -> None:
    # Hard constraint (C1, Principal release msg_6ef3b46c): no secret in
    # argv, logs, or any output. gh does not normally echo tokens in its own
    # error text, but the constraint is unconditional, not probabilistic --
    # this proves the defensive redaction actually redacts rather than
    # merely hoping the upstream tool never does this.
    fake_proc = mock.Mock(returncode=1, stdout="",
                           stderr="gh: token ghp_1234567890ABCDEFabcdefGHIJ invalid")
    buf = []
    with mock.patch.object(rm.subprocess, "run", return_value=fake_proc), \
         mock.patch("builtins.print", side_effect=lambda *a, **k: buf.append(a[0] if a else "")):
        rm.run_status(["--seat", "master", "--project", "zero-employee"])
    stdout_text = buf[-1]
    F.check("secret-redaction: token-shaped substring does not appear in stdout",
            "ghp_1234567890ABCDEFabcdefGHIJ" not in stdout_text, stdout_text)
    F.check("secret-redaction: [REDACTED] marker present so the finding stays legible",
            "[REDACTED]" in stdout_text, stdout_text)


def test_probe45_auth_failure_state() -> None:
    fake_proc = mock.Mock(returncode=1, stdout="", stderr="gh: 401 Bad credentials, run gh auth login")
    buf = []
    with mock.patch.object(rm.subprocess, "run", return_value=fake_proc), \
         mock.patch("builtins.print", side_effect=lambda *a, **k: buf.append(a[0] if a else "")):
        exit_code = rm.run_status(["--seat", "master", "--project", "zero-employee"])
    out = json.loads(buf[-1])
    F.check("probe45/auth: state is AUTH_REQUIRED", out["state"] == "AUTH_REQUIRED", out["state"])
    F.check("probe45/auth: exit code is 2", exit_code == rm.REFUSAL, exit_code)
    F.check("probe45/auth: state is never a healthy/available default",
            out["state"] not in ("VACANT", "AVAILABLE", "OCCUPIED_LEGACY_UNLEASED"), out["state"])


# ---------------------------------------------------------------------------
# Exit-1 contract: an internal failure MUST leave stdout EMPTY. Drive this
# through the real CLI subprocess so stdout capture is the real OS pipe, not
# an in-process print() interception that could hide a partial write.
# ---------------------------------------------------------------------------
def test_exit1_stdout_empty_on_missing_args() -> None:
    proc = subprocess.run(
        [sys.executable, str(RESOLVER), "status"],  # missing --seat/--project
        capture_output=True, text=True,
    )
    F.check("exit1: return code is 1", proc.returncode == rm.INTERNAL_FAILURE, proc.returncode)
    F.check("exit1: stdout is completely empty", proc.stdout == "", repr(proc.stdout))
    F.check("exit1: stderr carries the diagnosis", "seat" in proc.stderr and "project" in proc.stderr, proc.stderr)


def test_exit1_stdout_empty_on_bad_subcommand() -> None:
    proc = subprocess.run(
        [sys.executable, str(RESOLVER), "grant", "--seat", "x", "--project", "y"],
        capture_output=True, text=True,
    )
    F.check("exit1/bad-subcommand: return code is 1", proc.returncode == rm.INTERNAL_FAILURE, proc.returncode)
    F.check("exit1/bad-subcommand: stdout is completely empty", proc.stdout == "", repr(proc.stdout))


def test_exit1_stdout_empty_on_malformed_fixture() -> None:
    bad = FIXTURES / "_malformed-for-exit1-test.json"
    bad.write_text("{ this is not valid json", encoding="utf-8")
    try:
        proc = subprocess.run(
            [sys.executable, str(RESOLVER), "status", "--seat", "x", "--project", "y", "--from-file", str(bad)],
            capture_output=True, text=True,
        )
        F.check("exit1/malformed-input: return code is 1", proc.returncode == rm.INTERNAL_FAILURE, proc.returncode)
        F.check("exit1/malformed-input: stdout is completely empty", proc.stdout == "", repr(proc.stdout))
    finally:
        bad.unlink(missing_ok=True)


def test_exit1_stdout_empty_on_unanticipated_shape_bug() -> None:
    # A fixture that is valid JSON but the WRONG shape (an object instead of
    # an array of comments) hits the last-resort `except Exception` catch in
    # main() rather than the anticipated InternalFailure/ProviderFailure
    # paths -- this proves the empty-stdout guarantee holds for a genuinely
    # unforeseen defect, not just the two failure modes this module already
    # names.
    wrong_shape = FIXTURES / "_wrong-shape-for-exit1-test.json"
    wrong_shape.write_text(json.dumps({"not": "a list of comments"}), encoding="utf-8")
    try:
        proc = subprocess.run(
            [sys.executable, str(RESOLVER), "status", "--seat", "x", "--project", "y",
             "--from-file", str(wrong_shape)],
            capture_output=True, text=True,
        )
        F.check("exit1/unanticipated-bug: return code is 1", proc.returncode == rm.INTERNAL_FAILURE, proc.returncode)
        F.check("exit1/unanticipated-bug: stdout is completely empty", proc.stdout == "", repr(proc.stdout))
        F.check("exit1/unanticipated-bug: stderr is non-empty (diagnosis not silently dropped)",
                proc.stderr.strip() != "", proc.stderr)
    finally:
        wrong_shape.unlink(missing_ok=True)


# ---------------------------------------------------------------------------
# Stage A probe 16 — the resolver can refuse and render but never grant,
# allocate a handle, or accept an event; consuming its projection as a lease
# grant fails closed. Checked structurally: no grant/release/claim/approve
# verb exists anywhere in the CLI surface, and the output never carries a
# field a downstream reader could mistake for a grant token.
# ---------------------------------------------------------------------------
def test_stage_a_probe16_no_authority_verb_exists() -> None:
    # The module docstring legitimately DISCUSSES grant/approve/merge in
    # prose explaining what the resolver refuses to do (that prose is itself
    # part of the probe-16 evidence) -- so the assertion here is on the
    # actual "Usage:" synopsis block and the actual subcommand dispatch in
    # source, not on whether the word ever appears anywhere in the file.
    usage_block = rm.__doc__.split("Usage:", 1)[1].split("Tests:", 1)[0]
    banned_verbs = ("grant", "approve", " merge", "re-seat", "reseat", "cleanup", "release", "claim")
    F.check("stage-A-probe16: the Usage: synopsis names no grant/approve/merge/release/claim verb",
            not any(v in usage_block.lower() for v in banned_verbs), usage_block)

    source = RESOLVER.read_text(encoding="utf-8")
    import re
    subcommand_defs = re.findall(r'argv\[0\] (?:!= |== )"(\w[\w-]*)"', source)
    F.check("stage-A-probe16: only 'status' is a recognized subcommand",
            set(subcommand_defs) <= {"status"}, subcommand_defs)

    proc = subprocess.run(
        [sys.executable, str(RESOLVER), "grant", "--seat", "master", "--project", "zero-employee"],
        capture_output=True, text=True,
    )
    F.check("stage-A-probe16: attempting a 'grant' subcommand fails closed (nonzero, no stdout)",
            proc.returncode != 0 and proc.stdout == "", (proc.returncode, proc.stdout))


def test_stage_a_probe16_output_carries_no_grant_shaped_field() -> None:
    expected = json.loads((FIXTURES / "expected-real-issue182-master-zero-employee.json").read_text())
    input_path = FIXTURES / "real-issue182-zem3-relief-zem4-claim.json"
    proc = subprocess.run(
        [sys.executable, str(RESOLVER), "status", "--seat", expected["seat"], "--project", expected["project"],
         "--from-file", str(input_path)],
        capture_output=True, text=True,
    )
    out = json.loads(proc.stdout)
    grant_shaped_keys = ("lease", "lease_token", "grant", "grant_token", "approved", "authorized")
    F.check("stage-A-probe16: no top-level key resembles a lease/grant token",
            not any(k in out for k in grant_shaped_keys), list(out.keys()))
    for occ in out.get("occupants", []):
        F.check(f"stage-A-probe16: occupant {occ.get('handle')} is stamped LEGACY_UNLEASED",
                occ.get("authority_class") == "LEGACY_UNLEASED", occ)
    F.check("stage-A-probe16: source.authority_class is LEGACY_UNLEASED",
            out["source"]["authority_class"] == "LEGACY_UNLEASED", out["source"])


# ---------------------------------------------------------------------------
# Stage A probe 47 — renderer output cannot grant, release or re-seat;
# downstream authority ignores it. Same structural check as probe 16 from a
# different angle: the module exposes no importable function whose name or
# behavior performs a mutation, and calling resolve_seat()/build_result()
# twice on the same input is idempotent (no side effect accumulates).
# ---------------------------------------------------------------------------
def test_probe47_no_mutating_function_exists() -> None:
    mutating_names = [
        name for name in dir(rm)
        if any(v in name.lower() for v in ("grant", "release_seat", "reseat", "re_seat", "approve", "merge_", "cleanup"))
    ]
    F.check("probe47: no function/attribute name in resolve_membership implies a mutation",
            mutating_names == [], mutating_names)


def test_probe47_idempotent_no_accumulated_side_effect() -> None:
    expected = json.loads((FIXTURES / "expected-real-issue182-master-zero-employee.json").read_text())
    input_path = FIXTURES / "real-issue182-zem3-relief-zem4-claim.json"
    comments = json.loads(input_path.read_text())
    rows1 = rm.annotate_authorship(comments)
    result1, exit1 = rm.build_result("master", "zero-employee", rows1, None, "2026-09-01T00:00:00Z")
    rows2 = rm.annotate_authorship(comments)
    result2, exit2 = rm.build_result("master", "zero-employee", rows2, None, "2026-09-01T00:00:00Z")
    F.check("probe47: calling the resolver twice on identical input yields identical state/occupants",
            (result1["state"], result1["occupants"]) == (result2["state"], result2["occupants"]),
            (result1["state"], result2["state"]))
    F.check("probe47: exit code stable across repeated calls", exit1 == exit2, (exit1, exit2))


# ---------------------------------------------------------------------------
# The real #182 sequence (SOW-01 §5.4): zem3 RELEASED, zem4 ACTIVE,
# independently authored expected state.
# ---------------------------------------------------------------------------
def test_real_issue182_sequence() -> None:
    expected = json.loads((FIXTURES / "expected-real-issue182-master-zero-employee.json").read_text())
    input_path = FIXTURES / "real-issue182-zem3-relief-zem4-claim.json"
    proc = subprocess.run(
        [sys.executable, str(RESOLVER), "status", "--seat", expected["seat"], "--project", expected["project"],
         "--from-file", str(input_path)],
        capture_output=True, text=True,
    )
    F.check("real182: exit code 0 (single unambiguous occupant)", proc.returncode == 0, proc.returncode)
    out = json.loads(proc.stdout)
    F.check("real182: state matches hand-authored expectation", out["state"] == expected["state"], out["state"])
    F.check("real182: occupants match hand-authored expectation exactly",
            out["occupants"] == expected["occupants"],
            json.dumps({"got": out["occupants"], "want": expected["occupants"]}, indent=2))
    F.check("real182: findings match hand-authored expectation", out["findings"] == expected["findings"], out["findings"])


def main() -> int:
    tests = [
        test_probe42_ambiguous,
        test_probe45_provider_failure,
        test_probe45_provider_failure_state_and_stdout,
        test_no_secret_in_output_when_gh_stderr_contains_token_shape,
        test_probe45_auth_failure_state,
        test_exit1_stdout_empty_on_missing_args,
        test_exit1_stdout_empty_on_bad_subcommand,
        test_exit1_stdout_empty_on_malformed_fixture,
        test_exit1_stdout_empty_on_unanticipated_shape_bug,
        test_stage_a_probe16_no_authority_verb_exists,
        test_stage_a_probe16_output_carries_no_grant_shaped_field,
        test_probe47_no_mutating_function_exists,
        test_probe47_idempotent_no_accumulated_side_effect,
        test_real_issue182_sequence,
    ]
    for t in tests:
        print(f"--- {t.__name__} ---")
        t()
    print()
    if F.count:
        print(f"{F.count} check(s) FAILED", file=sys.stderr)
        return 1
    print("all checks passed")
    return 0


if __name__ == "__main__":
    sys.exit(main())
