---
sow: resolved-by-cites-fix
project: zero-employee
rev: a
n: 1
schema_rev: 17
seat: STREAM
created: 2026-08-21
updated: 2026-08-21
requested_by: "GOVERNANCE/org Master, dispatching a stream to land the follow-on
  fix named but deliberately not landed in
  session-handover-2026-08-21-governance-SOW-1 §6: a peer session root-caused
  `_resolved_by_cites` mishandling comma-separated `resolved_by:` citations,
  but core.py was mid-edit by the v0.4.4 release stream at discovery time, so
  the fix itself was left for a successor. This SOW is that successor."
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee
branch: main
last_host: rodbot
last_head_work_repo: 4fa172acb2209035bad2d6a78e270012be6fb125
resolved_by: "commit: zero-employee@4fa172acb2209035bad2d6a78e270012be6fb125"
restaufwand: 0
done_when: "N/A -- terminal state, this filing IS the done record. make verify
  green, 880 tests passing (878 baseline + 2 new). Direct repro of the exact
  reported case confirmed True/True post-fix, was False/False pre-fix."
ledger:
  - claim: "_resolved_by_cites-now-checks-each-comma-separated-segment-independently"
    state: SHIPPED
    commit: zero-employee@4fa172a
    check: "make verify -> 880 passed (878 baseline + 2 new:
      test_comma_separated_multi_ruling_citation_satisfies_the_FIRST_ruling_named,
      test_comma_separated_multi_ruling_citation_satisfies_the_SECOND_ruling_named);
      direct repro: _resolved_by_cites({'resolved_by': 'ruling: RULING-211,
      ruling: RULING-212'}, 211) and (..., 212) both True post-fix (both False
      pre-fix); check_resolved_by (the sibling gate function) untouched,
      confirmed unchanged by diff and independently re-run post-fix,
      still tolerant of the same comma-separated input as before."
genre: sow
---

# RESOLVED-BY-CITES-FIX SOW-1 — fixed and shipped

## 0 — provenance, verified before work started

Chartered directly by GOVERNANCE/org Master's dispatch, citing
`session-handover-2026-08-21-governance-SOW-1` §6 as the origin of this finding.
Before writing anything, this stream independently re-verified the finding rather
than trusting the handover's prose:

- Confirmed `zero-employee` main at `HEAD 20c2f3b`, clean, matching the handover's
  §1 table exactly.
- Ran `make verify` before any edit: **878 passed**, matching the handover's claimed
  baseline exactly.
- Reproduced the defect live, the exact command the dispatch specified:
  `uv run python3 -c "from zero_employee.core import _resolved_by_cites; fm =
  {'resolved_by': 'ruling: RULING-211, ruling: RULING-212'}; print(_resolved_by_cites(fm,
  211), _resolved_by_cites(fm, 212))"` → printed **`False False`**, confirming both
  rulings (not just the second) fail to be cited — matching the handover's own root
  cause description exactly, not just its symptom claim.
- Read `_resolved_by_cites` (core.py, pre-fix ~line 2169) and its sibling
  `check_resolved_by` (~line 4993) in full before editing either. Confirmed
  `check_resolved_by`'s `ruling` kind already extracts a leading integer via
  `re.match(r"^(?:RULING-)?(\d+)\s*(.*)$", target)` rather than requiring the whole
  target string to parse as a clean int — the pattern the dispatch pointed at as the
  model to adapt.
- Searched the test suite for existing coverage
  (`grep -rl "_resolved_by_cites\|resolved_by_cites\|check_ruling_receipts" tests/`):
  hits in `test_ruling_receipts.py`, `test_open_questions_sow25_chain_fixture.py`,
  `test_cli_stream_index_and_receipts.py`, `test_nutzwertanalyse.py` — none exercised
  a comma-separated `resolved_by:` value. No regression test existed for this shape.

## 1 — root cause, precisely

`_resolved_by_cites(fm, ruling_nnn)` (core.py) called `rb.partition(":")` **once**, on
the first colon in the whole `resolved_by:` string. For a single citation
(`"ruling: RULING-200"`) this is fine — `target` is exactly `" RULING-200"`. For a
comma-separated multi-ruling citation (`"ruling: RULING-211, ruling: RULING-212"`),
the single partition left `target` holding the **entire remainder past the first
colon**: `" RULING-211, ruling: RULING-212"`. `int(t)` then raised `ValueError` on the
embedded comma/colon, and the string-fallback compare (`t.lstrip("0") ==
str(ruling_nnn).lstrip("0")`) also failed because `t` still contained the full
multi-segment string, not a bare number. The function returned `False` for **both**
211 and 212 — the whole field became unparseable the moment a second citation
appeared, not merely the second citation.

`check_resolved_by` (the sibling gate function used by `zeo --commit-check`) does
**not** have this bug: it only checks whether a `ruling` target names a ruling file
that exists on disk (via a leading-number regex extraction), not whether it names one
**specific** ruling number — so its single-target-shaped check happens to tolerate
comma-separated input without needing the fix this SOW makes. This was independently
confirmed, not assumed: `check_resolved_by({'resolved_by': 'ruling: RULING-211,
ruling: RULING-212'}, root)` was re-run after this fix and still returns the same
`('ruling', 'RULING-211, ruling: RULING-212', False, 'no such ruling on disk')` shape
as before — untouched, exactly as chartered.

## 2 — the fix

`src/zero_employee/core.py`, `_resolved_by_cites`: now splits `resolved_by` on `","`
first, then applies the same per-segment `kind:`/leading-number extraction the
original single-target code already had (adapted, not the regex form —
`_resolved_by_cites` only needs a boolean match against one `ruling_nnn`, not the
trailing-text detail `check_resolved_by` also returns). Returns `True` as soon as any
segment cites the given ruling number; `False` if none do or the field is empty.
Non-`ruling` kinds (`commit:`, `rev:`, etc.) inside a comma-separated field are
correctly skipped rather than short-circuiting the whole field to `False`.

Commit: `zero-employee@4fa172a`.

## 3 — regression tests

Two new tests added to `tests/test_ruling_receipts.py`, placed after the existing
RULING-320 chain-walk guardrails, exercised through `check_ruling_receipts` (the real
caller, not just the bare function) for end-to-end coverage:

1. `test_comma_separated_multi_ruling_citation_satisfies_the_FIRST_ruling_named` — a
   SOW with `resolved_by: "ruling: RULING-211, ruling: RULING-212"` correctly
   satisfies a ruling naming it that cites **RULING-211** (the first segment).
2. `test_comma_separated_multi_ruling_citation_satisfies_the_SECOND_ruling_named` —
   same fixture, satisfies a ruling that cites **RULING-212** (the second segment) —
   named explicitly because a naive fix that only re-parsed the tail past the first
   colon could pass the first test while still failing the second; both must hold,
   since the original bug in fact broke both, not just the second.

All pre-existing tests in the file (single-citation, non-ruling-kind, RULING-320
chain-walk cases) pass unmodified.

## 4 — verification

Before fix: `uv run python3 -c "from zero_employee.core import _resolved_by_cites; fm
= {'resolved_by': 'ruling: RULING-211, ruling: RULING-212'}; print(_resolved_by_cites(fm,
211), _resolved_by_cites(fm, 212))"` → `False False`.

After fix: same command → `True True`. A non-cited ruling number (213) against the
same fixture correctly still returns `False`. Additional edge cases checked directly
in a REPL, not just assumed from the diff: single-citation fields unchanged
(`True`/`False` as before), non-`ruling` kinds (`commit:`) still correctly `False`,
leading-zero ruling numbers (`RULING-0200`) still match via the string fallback, and a
mixed-kind comma field (`"rev: 17, ruling: RULING-212"`) correctly matches only the
`ruling:` segment.

`make verify` before: **878 passed** (baseline, matches handover exactly). `make
verify` after: **880 passed** (878 + 2 new), format-check and lint both clean, `===
make verify GREEN ===`.

## 5 — landed

Landed directly on `zero-employee` main at `4fa172a`, scoped to exactly the two files
named in the diff (`src/zero_employee/core.py`, `tests/test_ruling_receipts.py`),
staged and committed by explicit pathspec — no sweep, no foreign-file risk.
`check_resolved_by` itself was read but never edited, per the charter's explicit
instruction not to touch it. The existing filed workaround this bug's discoverer used
(primary ruling gets the citation, secondary cites the primary via `requested_by`) is
unaffected — this fix adds correctness for a shape that previously required a
workaround; it does not remove the workaround's own validity.

## 6 — reception

Reporting back to GOVERNANCE/org Master directly, per charter. `org`,
`ducktyper` untouched this session, per the charter's explicit instruction. No further
action owed from this stream; `session-handover-2026-08-21-governance-SOW-1` §6 is now
closed by this filing.
