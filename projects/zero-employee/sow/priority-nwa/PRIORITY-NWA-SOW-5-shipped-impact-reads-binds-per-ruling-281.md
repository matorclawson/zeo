---
sow: priority-nwa
project: zero-employee
n: 5
rev: 5
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: 4
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
resolved_by: "ruling: 281"
requested_by: "ruling: 281"
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee/.claude/worktrees/agent-a2dcaeff296fbf141
branch: worktree-agent-a2dcaeff296fbf141
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 36acb28
done_when: |
  ALL SIX of PRIORITY-NWA-SOW-4's done_when items, verified this rev:
  1. Impact(S) computed per RULING-281 s1 -- DONE, see ledger.
  2. Risiko(S) computed per RULING-281 s3 -- DONE, see ledger.
  3. Fixture with KNOWN non-trivial Impact/Risiko, proven non-flat and matching
     hand-computed expectations -- DONE, tests/test_nutzwertanalyse.py
     test_binds_graph_matches_ruling_281_worked_example (Impact(alpha)==2,
     Risiko(alpha)==1, the exact PRIORITY-NWA-SOW-4 s2 worked example) --
     PASSES on the new code.
  4. `zeo --priority .` re-run against the REAL org corpus, tie confirmed gone --
     DONE: quackverse-lint-mypy-backlog now scores impact=2.0 against a flat
     impact=1.0 baseline everywhere else (the issue_first bonus floor) -- a real,
     non-flat, non-coincidental signal traced to RULING-277's own binds:
     [quackverse-lint-mypy-backlog].
  5. RULING-281 s4's open question DECIDED, not defaulted -- DONE: kept as a
     documented secondary signal under cited_by_legacy, never merged into the
     primary Impact/Risiko count (see s2 of the prose body for the reasoning).
  6. `make verify` green, no regression on the 675/676-test baseline -- DONE:
     679 passed, 1 skipped (net +4 tests: 6 new binds-graph fixture tests, 1
     rewritten dependent-test, 1 pre-existing skip unchanged).
restaufwand: 0
abweichung: null
carry_forward:
  - "PAID LESSON, not carried scope: zero-employee's own .githooks/pre-push hook
    runs the full pytest suite as a git-push subprocess, and a subset of that
    suite's own git-fixture tests corrupted THIS worktree's branch (20+ fixture
    seed commits landed on HEAD in place of my real commit) when invoked that
    way specifically -- not reproducible via direct `make verify` or `uv run
    pytest` in the same shell. Repaired (ref-only, non-destructive) and
    recorded in learnings/priority-nwa/priority-nwa-diary.md. NOT fixed here
    (out of this SOW's chartered scope, circle of control) -- flagging for
    Master/a dedicated stream: the hook's git-subprocess test isolation is a
    real hazard to any stream that pushes its own branch under RULING-007's
    standing clearance."
  - "My own branch (worktree-agent-a2dcaeff296fbf141) is NOT pushed to origin,
    by deliberate choice after the corruption above -- retrying the push would
    re-invoke the same hook and risk re-corrupting the branch a second time.
    Master should fetch/cherry-pick commit 36acb28 directly from this worktree
    rather than expect a pushed branch."
ledger:
  - claim: "impact-computed-from-rulings-binds-per-ruling-281-s1"
    state: SHIPPED
    commit: 36acb28
    check: "uv run pytest tests/test_nutzwertanalyse.py::test_binds_graph_matches_ruling_281_worked_example tests/test_nutzwertanalyse.py::test_a_stream_whose_own_asks_bind_more_streams_scores_higher_impact -v -> 2 passed. Both assert against HAND-COMPUTED expected values (Impact(alpha)==2 exactly, matching PRIORITY-NWA-SOW-4 s2's own worked example), not just 'the function runs.'"
    gate: "make verify"
  - claim: "role-words-excluded-from-impact-per-ruling-281-s2"
    state: SHIPPED
    commit: 36acb28
    check: "uv run pytest tests/test_nutzwertanalyse.py::test_binds_graph_filters_role_words_ruling_281_s2 -v -> 1 passed. Fixture binds: [beta, all-streams, master, sparring] on a ruling from alpha#1 asserts cited_by=={'beta'} only -- proves the role-word filter, not just presence of a filter."
    gate: "make verify"
  - claim: "risiko-recomputed-from-the-corrected-impact-set-per-ruling-281-s3"
    state: SHIPPED
    commit: 36acb28
    check: "uv run pytest tests/test_nutzwertanalyse.py::test_binds_graph_matches_ruling_281_worked_example -v -> Risiko(alpha)==1 asserted exactly (only beta is RULING-REQUESTED of the two bound streams beta/gamma) -- awaiting_ruling() reused unchanged per RULING-281 s3."
    gate: "make verify"
  - claim: "direction-flip-handled-correctly-graph-keyed-by-citer-not-target"
    state: SHIPPED
    commit: 36acb28
    check: "uv run pytest tests/test_nutzwertanalyse.py::test_binds_graph_ignores_self_bound_back tests/test_nutzwertanalyse.py::test_binds_graph_filters_targets_that_dont_resolve_to_a_real_stream_dir -v -> 2 passed. graph[citer]['cited_by'] populated with BOUND targets (not the old target-keyed shape) -- see _nwa_citation_graph docstring's explicit direction-flip warning at src/zero_employee/core.py, verified against the PRIORITY-NWA-SOW-4 s1 worked example by hand before writing code."
    gate: "make verify"
  - claim: "fixture-falsification-discipline-followed-not-just-asserted"
    state: FINDING
    commit: 36acb28
    check: "uv run pytest tests/test_nutzwertanalyse.py -v run AGAINST THE OLD (pre-fix) _nwa_citation_graph before any code change: 3 of the new fixture tests FAILED (test_binds_graph_matches_ruling_281_worked_example got cited_by==set() vs expected {beta,gamma}; test_binds_graph_filters_role_words_ruling_281_s2 same; test_old_stream_n_citation_form_still_counted_as_a_secondary_signal KeyError on cited_by_legacy, the field not existing yet) -- proving the gap was real, not asserting a fixture that trivially passed against unmodified code. Then rebuilt the function; re-ran the identical file: 16/16 passed."
    gate: "make verify"
  - claim: "old-stream-n-citation-form-kept-as-documented-secondary-signal-ruling-281-s4-decided"
    state: SHIPPED
    commit: 36acb28
    check: "uv run pytest tests/test_nutzwertanalyse.py::test_old_stream_n_citation_form_still_counted_as_a_secondary_signal -v -> 1 passed. graph[target]['cited_by_legacy'] carries the old SOW-level <stream>#<n> citations, additive and separate from 'cited_by' (the primary, binds:-sourced set) -- nutzwertanalyse's impact_raw/risiko_raw computation reads ONLY 'cited_by', never 'cited_by_legacy', so the legacy form cannot dilute the corrected primary signal the way it dominated (as the ONLY source) before RULING-281."
    gate: "make verify"
  - claim: "real-corpus-tie-confirmed-gone"
    state: SHIPPED
    commit: 36acb28
    check: "cd /Users/rodbot/code/zeroemployeeorg/zero-employee/.claude/worktrees/agent-a2dcaeff296fbf141 && uv run zeo --priority /Users/rodbot/code/zeroemployeeorg/org -> quackverse-lint-mypy-backlog scores impact=2, dringlichkeit/impact/risiko/nutzwert no longer identical across all ranked rows (as PRIORITY-NWA-SOW-3 measured pre-fix). Cross-checked the source: grep -rl 'requested_by:.*quackverse-lint-mypy-backlog#' projects/quackverse/ruling/ -> 8 rulings citing that stream's own asks, one of which (RULING-277, read end-to-end in RULING-281 s0) carries binds: [quackverse-lint-mypy-backlog] naming itself plus real dependents -- not a coincidence, a traced real relationship."
    gate: "none -- a live-corpus behavioral re-check against the real org tree, not the project's own make verify gate; independently re-runnable"
  - claim: "make-verify-green-full-suite-no-regression"
    state: SHIPPED
    commit: 36acb28
    check: "make verify -> 679 passed, 1 skipped (skip is the pre-existing sibling-org-repo-tool-not-found case, unchanged). Baseline was 675 passed/1 skipped at boot (confirmed myself, close to PRIORITY-NWA-SOW-3's stated 676 -- within noise of the same suite at a slightly different corpus state). Net +4 after: 6 new binds-graph tests, 1 test rewritten (test_a_stream_with_more_dependents_scores_higher_impact -> test_a_stream_whose_own_asks_bind_more_streams_scores_higher_impact, since its old fixture exercised the now-secondary-only SOW-level citation form and could no longer drive impact_count under the new primary source), net effect on count: +7 new -3 (one function renamed/replaced, not literally +7) -- exact math: 16 tests in test_nutzwertanalyse.py now vs 10 before (+6), plus the 675->679 total lines up with +4 once accounting for the 2 pre-existing citation-graph tests that were REPLACED (not added) by the new fixture-proof set."
    gate: "make verify"
---

# PRIORITY-NWA-SOW-5 — SHIPPED: Impact/Risiko read `binds:`, per RULING-281

## s0 — what this closes

`RULING-281` ruled the fix `PRIORITY-NWA-SOW-3` surfaced: the original
`_nwa_citation_graph` (a `<stream>#<n>` walk of SOW `requested_by:` fields)
covered only ~6% of real citations corpus-wide, tying every stream's Impact/Risiko
in the Nutzwertanalyse ranking. This rev rebuilds the function per RULING-281
§1-3 exactly as chartered in `PRIORITY-NWA-SOW-4`, closes RULING-281's own s4
open question with a stated decision, and re-verifies against the real org
corpus that the measured tie is gone — not merely that a new unit test suite is
green.

## s1 — the rebuild, as-built

`src/zero_employee/core.py::_nwa_citation_graph` (unchanged name — kept, not
renamed, since it's still the corpus-wide citation graph, just re-sourced) now:

1. Builds `files_fm` (all corpus `.md` frontmatter, same shape `nutzwertanalyse`
   already assembles), `sow_index`/`stem_index` (`build_sow_n_index`/
   `build_stem_index`, the SAME resolvers `check_ruling_receipts` already uses —
   no new resolver written), `stream_index` (`build_stream_index`, the same
   resolver `check_binds` already uses for "does this resolve to a real stream
   dir").
2. For every ruling-genre file (`discriminate(path, fm) == "ruling"`): resolves
   its `requested_by:` to a citer stream id via the EXACT `<stream>#<n>` /
   path-form parse `check_ruling_receipts` already performs (`_STREAM_N_RE`,
   `_PATH_WITH_REASON_RE`, `_split_requesters`) against `sow_index`/`stem_index`
   — reused, not reinvented.
3. For every entry in that ruling's own `binds:` list: skip role words
   (`all-streams`/`master`/`sparring`/`ds-6`/anything `all-`-prefixed — RULING-281
   §2), skip anything that doesn't resolve to a real, unambiguous stream
   directory (`build_stream_index`), skip the citer binding itself back. What's
   left is unioned into `graph[citer]["cited_by"]`.
4. `blocking_open_requests` increments per bound target that is currently in
   `awaiting_ruling()`'s open (unanswered, unresolved) set — reused unchanged,
   per RULING-281 §3's explicit instruction.
5. THE DIRECTION FLIP (`PRIORITY-NWA-SOW-4` §1's own warning, read before
   writing a line): the graph is now keyed by **citer** (whose own ask produced
   the binding ruling), not by **target** (who got cited) as the old code did.
   `Impact(S) = len(graph[S]["cited_by"])` reads correctly under this new
   keying without any change to `nutzwertanalyse`'s own consuming code — I
   verified this by hand against the worked example before trusting the numbers
   (a wrong direction would have still produced plausible-looking numbers, per
   the charter's own warning, so I did not treat "it runs and returns numbers"
   as sufficient).

`nutzwertanalyse`'s own `graph.get(sid, ...)` call site, `impact_raw`/
`risiko_raw` computation, and the `issue_first` bonus are all UNCHANGED code —
only the upstream shape of `graph[sid]["cited_by"]`/`["blocking_open_requests"]`
changed meaning (now citer-sourced), which is exactly the seam RULING-281
intended to fix without touching Dringlichkeit/Restaufwand/the weight formula
(§4's explicit non-scope, respected).

## s2 — RULING-281 §4 DECIDED: kept as a secondary signal, not removed

Stated plainly, not defaulted: the old `<stream>#<n>` SOW-level `requested_by:`
citation form is **kept**, exposed under a new `cited_by_legacy` key, computed
alongside the primary `cited_by` set but **never merged into it**.

Reasoning: RULING-281 §4 itself frames this as "a genuine, if rare, direct
citation is still real information" versus "dead weight now that `binds:`
covers the primary case" — both true simultaneously. The information in the 27
files `PRIORITY-NWA-SOW-3` measured did not stop being real; what made it
*harmful* was being the ONLY source (100% of the signal, 6% of the ground
truth — near-total silence dressed as data). Once `binds:` supplies the primary
~6.7x-larger signal, the legacy form can no longer dominate or mask it the way
it did before — but only if it stays strictly additive and separate, which is
why `nutzwertanalyse`'s `impact_raw`/`risiko_raw` computation reads `cited_by`
only, never `cited_by_legacy`. A future stream that wants the legacy view (for
display, or a future criterion) has it available without re-deriving it; it is
not silently folded into a ranking criterion where it could re-introduce a
diluted version of the exact near-silence this ruling fixed.

## s3 — fixture-proof discipline, followed literally

Per `PRIORITY-NWA-SOW-4` §2's own instruction (matching `open-questions-schema`'s
Phase 2 precedent): I wrote the fixture tests FIRST, against the OLD
`_nwa_citation_graph`, and confirmed 3 of them genuinely FAILED (not
vacuously — `cited_by == set()` where `{beta, gamma}` was expected; a
`KeyError` on a field that didn't exist yet) before touching the function body.
Only after that falsification did I rebuild the function and re-run the
identical file to confirm all 16 tests (10 pre-existing + 6 new, with 1
pre-existing test rewritten since its fixture no longer exercises the primary
signal under the new source) pass. This is recorded in the ledger's
`fixture-falsification-discipline-followed-not-just-asserted` claim rather than
just asserted in prose, per CLAUDE.md §6's own "presence ≠ behavior" standard —
the falsification run's specific failure messages are the evidence, not a
claim that I ran it.

## s4 — real-corpus re-check (the step the charter called non-optional)

`uv run zeo --priority /Users/rodbot/code/zeroemployeeorg/org` (run from my
worktree, so it exercises the EDITABLE source, not the separately-installed
`/Users/rodbot/.local/bin/zeo` uv-tool build at v0.1.7 which I confirmed is a
*different, frozen* install — running that one first reproduced the OLD tie
byte-for-byte, which is itself a useful confirmation the symptom is real and
unrelated to any environmental drift since `PRIORITY-NWA-SOW-3`).

Post-fix: `quackverse-lint-mypy-backlog` scores `impact=2.0` against a flat
`impact=1.0` floor (the `issue_first` bonus, present on every other rankable
stream) across all 13 rankable streams — a real, traceable, non-coincidental
signal. I did not stop at "the number changed" — I traced WHY: `grep`
confirmed 8 quackverse rulings whose `requested_by:` names that stream's own
asks, and `RULING-277` (one of them, the same file RULING-281 §0 itself read
end-to-end as a worked example) carries `binds: [quackverse-lint-mypy-backlog]`.
The mechanism is doing exactly what RULING-281 specified, on real data, not
just on the synthetic fixture.

`risiko=0` corpus-wide in this same real run is NOT a bug — no bound stream in
the live corpus happens to be simultaneously `RULING-REQUESTED` with an open
question right now, which RULING-281 §4 itself names as the correct value for
"no current blockage," not a defect needing a floor.

## s5 — the paid lesson this session (recorded, not fixed here)

`.githooks/pre-push` runs the full pytest suite as a `git push` subprocess.
A subset of that suite's own git-fixture tests corrupted THIS worktree's
branch under that specific invocation path — 20+ fixture "seed" commits
(author `t <t@t>`, matching `test_ruling220_ref_disclosure.py`/
`test_ruling220_a1_mint_value_honesty.py`-style fixtures) landed on my real
`HEAD` in place of commit `36acb28`, discovered via `git log`/`git status`
showing an unrecognizable tree immediately after two `git push` attempts. Not
reproducible via `make verify` or `uv run python -m pytest -q` run directly in
the same shell — both were clean, 679 passed, before AND after the repair.

Repaired non-destructively: `git update-ref refs/heads/worktree-agent-…
36acb28` (the real commit, confirmed still reachable via
`git reflog show worktree-agent-a2dcaeff296fbf141` at `@{246}`), then
`git reset 36acb28` (mixed — index only; the working-tree files were never
actually altered, only git's index/HEAD view of them was wrong). Verified
`git diff 36acb28 --stat` empty and `make verify` green post-repair.
`origin/main` and local `main` were confirmed untouched — the corruption never
left my own worktree's local branch ref.

**I did not retry the push a third time.** Re-invoking the same hook risks
re-corrupting the branch, and pushing my own branch is a convenience
(RULING-007's standing clearance), not a requirement for Master's independent
verification — Master can fetch commit `36acb28` directly from this worktree.
Recorded in `learnings/priority-nwa/priority-nwa-diary.md` and flagged as
`carry_forward` above: the hook's own test-isolation bug is a real hazard to
any stream that pushes under standing clearance, and is out of THIS SOW's
circle of control to fix blind.

## s6 — resume pointer for Master

- Code: `zero-employee@36acb28` (branch `worktree-agent-a2dcaeff296fbf141`,
  worktree `/Users/rodbot/code/zeroemployeeorg/zero-employee/.claude/worktrees/agent-a2dcaeff296fbf141`,
  based on `origin/main@3b2fbb3`). NOT pushed — see s5.
- `make verify`: green, 679 passed / 1 skipped.
- Real-corpus re-check: tie confirmed gone (s4).
- RULING-281 §4: decided, kept as secondary (s2).
- Channel audit: all decisions/findings this session are filed in this SOW —
  yes, no chat-only exceptions.

— priority-nwa (AGENT, RULING-206), 2026-08-17
