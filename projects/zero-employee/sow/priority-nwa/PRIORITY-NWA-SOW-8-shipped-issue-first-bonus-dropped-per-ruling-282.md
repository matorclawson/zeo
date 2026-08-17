---
sow: priority-nwa
project: zero-employee
n: 8
rev: 8
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: 7
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
resolved_by: "ruling: 282"
requested_by: null
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee
branch: priority-nwa/drop-issue-first-bonus
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 748929b32db1d62e27019e63eb449bd2e78ca1e5
done_when: "met this rev: impact_raw drops the issue_first bonus term (Impact = citation-graph cited_by count only); issue_first_by_stream removed as dead code; regression test proves issue_first: true + 0 real citations now scores impact_raw=0.0 not 1.0; companion test proves a stream WITH real citations still scores correctly; a synthetic multi-stream --priority fixture confirms the ranking orders by citation-count difference, not a tie; make verify green. NOT yet met: merge to trunk and Master's independent re-verification against the real org corpus (this filing's own restaufwand)."
restaufwand: 1
ledger:
  - claim: impact-raw-issue-first-bonus-dropped
    state: SHIPPED
    commit: zero-employee@748929b
    check: >-
      cd /Users/rodbot/code/zeroemployeeorg/zero-employee && make verify ->
      693 passed, format-check and lint clean. Specifically:
      tests/test_nutzwertanalyse.py::test_issue_first_bonus_dropped_zero_citations_scores_impact_zero_not_one,
      ::test_issue_first_true_with_real_citations_still_scores_by_citation_count_alone,
      ::test_priority_ranking_no_longer_mass_ties_when_only_citation_counts_differ
      all pass -- direct behavioral proof against a synthetic 3-stream fixture
      that same-issue_first-value streams with different citation counts (0,
      1, 2) now rank distinctly (two-cites > one-cite > no-cites) instead of
      tying, per this filing's own body s2 for the full before/after CLI
      output.
    gate: "make verify"
---

# PRIORITY-NWA-SOW-8 — shipped: `issue_first` Impact bonus dropped (RULING-282)

## 0 — what this closes

`PRIORITY-NWA-SOW-7` chartered the mechanical fix RULING-282 ruled: `impact_raw`
in `nutzwertanalyse()` was adding a flat `+1.0` when a stream's `issue_first:`
field was `true`. This filing reports the fix built, tested, and gated green
on a feature branch — **not yet merged to trunk**. Per the charter's own merge
ritual (s4) and this chain's standing discipline (SOW-5 → SOW-6), Master
independently re-verifies and performs the merge; this filing does not claim
that step.

## 1 — verified against live bytes before trusting the charter's numbers

Charter/RULING-282 measured `727/730` (`issue_first: true`/total) at ruling
time. Re-measured this session, same corpus, same command:

```
grep -rl "issue_first: true"  --include="*.md" projects/ ruling/  →  729
grep -rl "issue_first: false" --include="*.md" projects/ ruling/  →  4
grep -rln "issue_first:"      --include="*.md" projects/ ruling/  →  732
```

729/732 = 99.6% — the corpus grew by 2 filings since the ruling (one new
`issue_first: false`, net), same conclusion, same order of magnitude. Not
re-derived from scratch per the task's instruction, but independently
confirmed against current disk rather than trusted blind.

## 2 — the fix

`src/zero_employee/core.py`, `nutzwertanalyse()`:

```python
# BEFORE:
issue_first_by_stream = {}
for path, fm in files_fm:
    sid = str(fm.get("sow") or pathlib.Path(path).parent.name)
    if str(fm.get("issue_first", "")).strip().lower() == "true":
        issue_first_by_stream[sid] = True
...
impact_raw[sid] = float(len(g["cited_by"])) + (1.0 if issue_first_by_stream.get(sid) else 0.0)

# AFTER:
impact_raw[sid] = float(len(g["cited_by"]))
```

`issue_first_by_stream` and its building loop are removed entirely — not left
computed-and-unused. `files_fm` itself is still used elsewhere in
`nutzwertanalyse()` (feeding `board_rows`/`awaiting_ruling`), so nothing else
went dead alongside it.

## 3 — tests added (`tests/test_nutzwertanalyse.py`)

1. `test_issue_first_bonus_dropped_zero_citations_scores_impact_zero_not_one` —
   a stream with `issue_first: true` and 0 real citations now scores
   `impact_raw == 0.0` (checked both via the ranked row's `impact_count` and
   directly against `out["criteria"]["impact_raw"]`), not the old `1.0`.
2. `test_issue_first_true_with_real_citations_still_scores_by_citation_count_alone` —
   a stream with `issue_first: true` and 2 real citations (a ruling its own
   request produced, `binds:` naming two other streams) scores
   `impact_raw == 2.0` — the flag now neither adds nor subtracts anything.
3. `test_priority_ranking_no_longer_mass_ties_when_only_citation_counts_differ` —
   the direct behavioral proof: three streams, all `issue_first: true`
   (matching the corpus's ~99.6% norm), identical restaufwand/dringlichkeit/
   risiko, citation counts 0/1/2. Confirms `nutzwert` is no longer a 3-way tie
   (`len({...}) == 3`) and the ranking orders `two-cites > one-cite > no-cites`.

All pre-existing tests in `test_nutzwertanalyse.py` and `test_priority_cli.py`
still pass unmodified — this is a pure narrowing of `impact_raw`'s inputs, no
other criterion touched.

## 4 — before/after, synthetic fixture, full `--priority` output

Same fixture as test 3 above (6 rankable streams: `no-cites`/`one-cite`/
`two-cites` all `issue_first: true`, restaufwand 5, plus three uncited
dependency streams `dep-1..3`), run through the real CLI entrypoint both ways.
**Before** was reproduced via `git worktree add` at the pre-fix commit
(`58f6615`) — not `git stash`, which this repo's own guard blocks corpus-wide
for stash-collision risk across shared worktrees.

**BEFORE (issue_first bonus active, pre-fix code at 58f6615):**
```
FUNDED - top 6 for the next session's tokens:
  1. two-cites   nutzwert=0.001829  impact=3  restaufwand~410tok
  2. one-cite    nutzwert=0.001585  impact=2  restaufwand~410tok
  3. no-cites    nutzwert=0.001341  impact=1  restaufwand~410tok
  4. dep-1       nutzwert=0.001098  impact=0  restaufwand~410tok
  5. dep-2       nutzwert=0.001098  impact=0  restaufwand~410tok
  6. dep-3       nutzwert=0.001098  impact=0  restaufwand~410tok
```
Note `no-cites` shows `impact=1` despite having ZERO real citations — the
bonus alone, indistinguishable in this output from a stream with one genuine
citation. On the real corpus, where nearly every rankable stream shares
`issue_first: true`, this constant addition is what collapsed 11 of 12
streams to an identical Nutzwert (RULING-282's own finding); this fixture
reproduces the mechanism, not the exact tie count, at small scale.

**AFTER (this fix, branch `priority-nwa/drop-issue-first-bonus` @ 748929b):**
```
FUNDED - top 6 for the next session's tokens:
  1. two-cites   nutzwert=0.001829  impact=2  restaufwand~410tok
  2. one-cite    nutzwert=0.001463  impact=1  restaufwand~410tok
  3. dep-1       nutzwert=0.001098  impact=0  restaufwand~410tok
  4. dep-2       nutzwert=0.001098  impact=0  restaufwand~410tok
  5. dep-3       nutzwert=0.001098  impact=0  restaufwand~410tok
  6. no-cites    nutzwert=0.001098  impact=0  restaufwand~410tok
```
`no-cites` now correctly reports `impact=0` and sits at the same Nutzwert
floor as the genuinely-uncited `dep-*` streams — no longer misleadingly
elevated by a flag 99.6% of the corpus carries. `two-cites`/`one-cite` still
rank above the floor, now purely on real citation-graph signal.

## 5 — gate

```
cd /Users/rodbot/code/zeroemployeeorg/zero-employee && make verify
=== make verify GREEN ===
[1/3] format-check: 102 files already formatted
[2/3] lint: All checks passed!
[3/3] test: 693 passed in 11.52s
```
(Baseline before this session's two new files' worth of tests was 23 tests in
`test_nutzwertanalyse.py`+`test_priority_cli.py` combined pre-existing, all
still passing; net +3 new tests, 693 total vs prior chain's reported 682.)

## 6 — explicitly NOT done here (RULING-282 s3, charter s3)

No replacement materiality-floor field was designed. RULING-282 named that as
an open question, not a chartered task, and the charter repeated the same
instruction. Noted here per the charter's own request, not attempted.

## 7 — restaufwand: 1

One unit of work remains on this charter: the merge ritual itself (rebase
onto current `origin/main`, gate on branch, `--no-ff` merge, gate on `main`,
push, Master's independent re-verification against the real org corpus) —
explicitly Master's step per the charter s4 and this chain's own SOW-5→SOW-6
precedent, not self-merged here.

## 8 — where the work sits

- **zero-employee repo:** branch `priority-nwa/drop-issue-first-bonus`,
  commit `748929b`, NOT pushed to origin, NOT merged to `main`. Two files
  changed: `src/zero_employee/core.py`, `tests/test_nutzwertanalyse.py`.
- **org repo (this filing):** this file, on `main` in the sow_worktree at the
  time of authoring — left for Master to commit/review per this task's own
  stated discretion, OR committed directly by this stream on a feature branch
  if the operator prefers; see final report for which was chosen.

## CHANNEL AUDIT

All decisions this session are filed in this SOW: yes. No ruling-request was
needed — RULING-282 already answered the only open question this charter
carried (whether to drop the bonus; it ruled yes, mechanically). The
out-of-scope materiality-floor temptation (s6) is named, not designed, per
the charter's explicit instruction not to scope-creep it in.

— priority-nwa (STREAM, AGENT), 2026-08-17
