---
sow: unit-7-workspaces
n: 2
schema_rev: 17
project: sovereign-agent
incarnation: b223fad9
status: SHIPPED
lifecycle: DECISION-RECORD
created: '2026-08-27'
updated: '2026-08-27'
genre: sow
supersedes: 1
done_when: the toothless assertion Master found is fixed, re-falsified to confirm it now fails under the
  same mutation that previously let it pass, the full gate is green again on the branch HEAD, the rest
  of tests/test_workspace_lifecycle.py is swept for the same defect shape, and PR 29 carries a comment
  crediting Master's finding
restaufwand: 0
next_three_acts:
- Master or the operator reviews the pushed fix (commit 4bda1cc) on PR 29 and either merges, requests
  further changes, or asks a clarifying question
- If merged, Unit 8 or Unit 9 can be chartered next against the now-accepted Unit 7 contract, unchanged
  by this rev
- If Master's own re-review finds another instance of the same defect class elsewhere in the repo (outside
  this stream's file), that is a new stream's scope, not this chain's — this chain's sweep was scoped
  to tests/test_workspace_lifecycle.py only, per the spawn brief
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/sovereign-agent
requested_by: "operator directive 2026-08-27 (Master's independent-review falsification pass on PR 29,
  routed to this stream to fix), citing the spawn message's own finding in tests/test_workspace_lifecycle.py::test_interrupted_assignment_still_reclaims_its_scratch_space
  as the governing report"
branch: unit-7/workspace-lifecycle
last_head_sow_repo: 3a8d4ee1e8a03aecd52a11d88a99011d9762c26c
last_head_work_repo: 4bda1ccd4d72e06803b39efa8f7bbdf453921000
issue_first: true
ledger:
- claim: masters-finding-reproduced-before-any-edit
  state: FINDING
  commit: sovereign-agent@22e2cc9e4e4b615b984d36d8eaabb3796bb8a8f2
  check: 'Removed the reclaim_workspace(...) call from organization.py::run_assignment (total-removal
    mutation, same as Master used), ran pytest tests/test_workspace_lifecycle.py::test_interrupted_assignment_still_reclaims_its_scratch_space
    alone -> PASSED (should have failed). Restored via `git checkout -- src/sovereign_agent/organization.py`;
    git diff HEAD -- src/sovereign_agent/organization.py -> empty; full suite re-run -> 214 passed, 9
    deselected, confirming clean baseline before any fix was applied.'
  gate: make verify
- claim: toothless-assertion-fixed
  state: SHIPPED
  commit: sovereign-agent@4bda1ccd4d72e06803b39efa8f7bbdf453921000
  check: 'tests/test_workspace_lifecycle.py::test_interrupted_assignment_still_reclaims_its_scratch_space
    fixture now creates workspace/provider-raw/scratch.txt (a disposable scratch file NOT on _PRESERVED_ON_RECLAIM
    or _PRESERVED_DIR_ON_RECLAIM) alongside the existing .sovereign-out dir, and a new assertion checks
    it is gone after the interrupted run raises. Existing assertions (receipt exists, state FAILED, failure_category
    interrupted) kept unchanged, only extended. python -m pytest tests/test_workspace_lifecycle.py::test_interrupted_assignment_still_reclaims_its_scratch_space
    -v -> PASSED against unmodified organization.py.'
  gate: make verify
- claim: fix-re-falsified-now-catches-the-mutation
  state: SHIPPED
  commit: sovereign-agent@4bda1ccd4d72e06803b39efa8f7bbdf453921000
  check: 'Re-applied the identical total-removal mutation (reclaim_workspace(...) call deleted from organization.py)
    against the FIXED test -> FAILED with AssertionError: "reclaim did not run on the interrupted path:
    disposable scratch space survived" — the exact assertion that was previously silent. Restored via
    `git checkout -- src/sovereign_agent/organization.py`; git diff HEAD -- src/sovereign_agent/organization.py
    -> empty; test re-run -> PASSED again.'
  gate: make verify
- claim: full-gate-green-after-fix
  state: SHIPPED
  commit: sovereign-agent@4bda1ccd4d72e06803b39efa8f7bbdf453921000
  check: 'cd sovereign-agent && make verify -> 214 passed, 9 deselected (unchanged — test-only diff, no
    new test added, one assertion added to an existing test), modules=24/40 nonblank_lines=3916/6000 root_exports=7/30
    (unchanged), doctor and demo store ACCEPTED; uv lock --check -> Resolved 20 packages; python scripts/verify_runtime_dependencies.py
    -> pydantic; python scripts/verify_source_budget.py -> matches make verify''s line; python scripts/verify_curriculum.py
    -> curriculum sound: 4 chapters, 4 exercises executed, all links resolve; git diff --check -> exit
    0 (clean).'
  gate: make verify
- claim: sweep-of-test-file-found-no-other-instance
  state: FINDING
  commit: sovereign-agent@4bda1ccd4d72e06803b39efa8f7bbdf453921000
  check: 'Read all 407 lines of tests/test_workspace_lifecycle.py in full (not sampled) and checked every
    test''s docstring/name claim against its actual fixture precondition and assertions. No second instance
    of the defect class found: every other test either exercises the real provider path producing real
    scratch content its assertions actually check (test_workspace_reclaimed_after_terminal_state, test_persistent_policy_keeps_scratch_space,
    test_temporary_directory_policy_reclaims_scratch_files, the boundary-detection tests at lines 205-304,
    the traversal tests at 311-351, the four-provider parity test at 372-407), or scopes its claim honestly
    to what a construction-only precondition can prove (test_workspace_survives_non_terminal_state, test_a_hard_kill_that_never_returns_leaves_the_workspace_alone
    — the latter''s own docstring states it only proves non-overreach, not reclaim behavior). This is
    a verified observation, not a code change, hence state FINDING.'
  gate: none — a read-and-judge sweep, not a runnable check; the claim is the sweep itself, recorded here
    so a fresh Claude does not re-do it
- claim: pr-29-comment-credits-masters-finding
  state: SHIPPED
  commit: sovereign-agent@4bda1ccd4d72e06803b39efa8f7bbdf453921000
  check: 'gh pr comment 29 --body ... -> https://github.com/zeroemployeeorg/sovereign-agent/pull/29#issuecomment-5440970604,
    crediting "Master''s independent falsification pass" by name (not this stream''s own original review),
    summarizing the gap, the fix, both before/after falsification outputs, and the full gate rerun. PR
    left OPEN, not merged, per standing rule that a stream never merges its own PR.'
  gate: make verify
- claim: branch-pushed-durability
  state: SHIPPED
  commit: sovereign-agent@4bda1ccd4d72e06803b39efa8f7bbdf453921000
  check: 'git push origin unit-7/workspace-lifecycle -> 22e2cc9..4bda1cc unit-7/workspace-lifecycle ->
    unit-7/workspace-lifecycle. git ls-remote origin unit-7/workspace-lifecycle (implicit via the push
    acceptance output) confirms 4bda1cc is now on origin, per RULING-007''s standing durability-push clearance
    (a stream''s own branch, never main).'
  gate: make verify
---

# SOW — Unit 7: fixing the toothless assertion Master's falsification pass found

## What this rev is

Rev 2 of this chain. Rev 1 (`unit-7-workspaces-SOW-01-workspace-lifecycle-implementation.md`,
`SHIPPED`) shipped PR #29's original implementation and reported it clean
against Master's own independent re-gate at the time. This rev is the
**response to a second, later Master review**: Master checked out the branch
fresh, ran the full gate independently (reproduced exactly: 214 passed/9
deselected, budget 24/40 modules, 3916/6000 lines, 7/30 exports), then went
further than a gate re-run — it hand-falsified each of the five properties
by mutation, the same discipline this stream's own Rev 1 used during
development, applied a second time by an independent reader.

Two falsifications immediately caught real regressions (the traversal check,
and removing the `reclaim_workspace` call entirely broke the two tests that
already covered the non-interrupted reclaim path). **One did not, and that
is the real finding this rev fixes**: a test whose docstring makes a
behavioral claim its fixture never sets up the precondition for, so its
assertions cannot distinguish the claimed behavior from its absence.

## The defect, precisely

`tests/test_workspace_lifecycle.py::test_interrupted_assignment_still_reclaims_its_scratch_space`
(added in Rev 1, `22e2cc9`) has a docstring stating: "reclaim must still run
on the interrupted path, not be silently skipped... A workspace is not
'still in use' once the ledger itself says the work is over." A real,
worth-testing property.

The fixture that was supposed to make that property observable only created
`workspace / ".sovereign-out"` — a directory name that is literally the
value of `workspace._PRESERVED_DIR_ON_RECLAIM` in `src/sovereign_agent/workspace.py:41`,
which `reclaim_workspace` skips unconditionally, on every policy branch that
reaches its removal loop at all. The test's assertions (state `FAILED`,
receipt exists, `failure_category == "interrupted"`) all check facts that
are true regardless of whether `reclaim_workspace` runs — none of them
touch scratch content. The test had no observable difference between "reclaim
ran and correctly preserved the one directory it always preserves" and
"reclaim was never called."

## Reproduction, first (before touching anything)

Per the spawn brief's own instruction, Master's finding was reproduced
independently before any fix was written:

1. Removed the `reclaim_workspace(workspace, worker.workspace_policy)` call
   from `organization.py::run_assignment` (`src/sovereign_agent/organization.py`,
   just above `if failure is not None:`).
2. Ran the target test alone: `PASSED` — confirmed wrongly passing.
3. Restored via `git checkout -- src/sovereign_agent/organization.py`;
   confirmed `git diff HEAD` on that file was empty (byte-identical to
   the committed `22e2cc9` state).
4. Ran the full suite: `214 passed, 9 deselected` — confirmed the baseline
   the fix would be built against was genuinely unmodified.

## The fix

`tests/test_workspace_lifecycle.py` (commit `4bda1cc`): the fixture now also
creates `workspace / "provider-raw" / "scratch.txt"` before the interrupt —
the same disposable-scratch shape `test_workspace_reclaimed_after_terminal_state`
and `test_temporary_directory_policy_reclaims_scratch_files` already use for
the non-interrupted reclaim path, and a name that is neither in
`_PRESERVED_ON_RECLAIM` (`receipt.json`, `receipt.json.sha256`) nor equal to
`_PRESERVED_DIR_ON_RECLAIM` (`.sovereign-out`) — so reclaim, if it runs,
must remove it. A new final assertion, `assert not (workspace /
"provider-raw").exists()`, checks it is gone after `run_assignment` raises.
All four original assertions are kept exactly as they were — this is an
addition, not a replacement, per the spawn brief's own instruction.

## Re-falsification, after the fix

1. Fixed test against unmodified `organization.py`: `PASSED`.
2. Re-applied the identical total-removal mutation (deleted the
   `reclaim_workspace(...)` call again): the fixed test now **FAILED**:
   ```
   AssertionError: reclaim did not run on the interrupted path: disposable scratch space survived
   assert not True
    +  where True = exists()
   ```
   This is the exact assertion that was silent before the fix — the
   mutation Master used to catch the original gap is now caught by the test
   itself, not just by a human reading the fixture by hand.
3. Restored via `git checkout -- src/sovereign_agent/organization.py`;
   `git diff HEAD` on that file empty again; fixed test re-run: `PASSED`.

## Full gate, after the fix, on the branch HEAD

`make verify` (format, lint, mypy, `pytest -q` → `214 passed, 9 deselected`,
`verify_runtime_dependencies.py` → `pydantic`, `verify_source_budget.py` →
`modules=24/40 nonblank_lines=3916/6000 root_exports=7/30`, CLI `--help`
smoke, `doctor`, `demo store` → `ACCEPTED`), plus the four checks the spawn
brief named outside `make verify`'s own scope: `uv lock --check` → `Resolved
20 packages`; `verify_runtime_dependencies.py` standalone → `pydantic`;
`verify_source_budget.py` standalone → same line as above;
`verify_curriculum.py` → `curriculum sound: 4 chapters, 4 exercises
executed, all links resolve`; `git diff --check` → exit 0, no output (no
trailing-whitespace or conflict-marker defects). All green, all reproduced
in this session, none carried forward from a prior claim.

Test count and budget numbers are **identical** to Rev 1's report — this
rev adds one assertion and eight lines of fixture/comment to an existing
test, no new test, no source-file change, so the count and budget being
unchanged is the expected, correct outcome, not a discrepancy to explain.

## Sweep of the rest of the file (step 5, spawn brief's own scope limit)

Read all 407 lines of `tests/test_workspace_lifecycle.py` in full — not
sampled, not grepped for a pattern, every test's docstring and body read
together — checking for the same shape: a claim the docstring makes that
the fixture's actual precondition cannot support.

**No second instance found.** Specifically checked and cleared:
- `test_workspace_reclaimed_after_terminal_state` (line 66) and
  `test_persistent_policy_keeps_scratch_space` /
  `test_temporary_directory_policy_reclaims_scratch_files` (lines 157, 165):
  all three run the *real* scripted provider through `run_assignment`,
  which genuinely writes `provider-raw/` scratch content, and assert on its
  presence/absence directly — Master's own falsification already confirmed
  two of these three catch the mutation.
- `test_workspace_survives_non_terminal_state` (line 85) and
  `test_a_hard_kill_that_never_returns_leaves_the_workspace_alone` (line
  135): both assert a fact that is true by construction (nothing ran, so
  nothing should be touched) — but both dosctrings honestly scope the claim
  to exactly that ("this test only proves Unit 7 does not overreach into
  [Unit 8's territory]," stated explicitly in the second one's own
  docstring). Not the same defect: the claim and the fixture agree.
- The four boundary-detection tests (lines 205–304): each creates the exact
  real filesystem event it claims to detect (a real outside-write, a real
  inside-write, a real added file, a real provider-injected escape via
  `run_assignment`) and asserts on the real `diff_boundary` output computed
  from it.
- The four traversal tests (lines 311–351): each calls `safe_join` or
  `_require_deliverables` directly with the exact traversal shape (`../`,
  an absolute path, an empty string, a nested legitimate path) the test
  name claims to check.
- `test_reclaim_and_boundary_check_apply_identically_across_providers`
  (line 372): runs the real (or fake-CLI) provider for all four providers
  and asserts on the receipt, the output report, and the boundary-check
  event's `provider` field — all facts the run genuinely produces. Its own
  inline comment explains, correctly, why it does *not* assert on the fake
  CLI's scratch content (out of scope for this test, not a hidden gap).

This sweep is scoped to this one file, per the spawn brief's own
instruction not to silently expand scope — nothing outside
`tests/test_workspace_lifecycle.py` was read for this claim.

## Discipline ledger — what I checked myself, beyond the falsification loop

- **Restore was verified byte-exact, not assumed.** Both times
  `organization.py` was mutated for falsification, the restore step ran
  `git diff HEAD -- src/sovereign_agent/organization.py` and confirmed empty
  output before proceeding — not just re-running the test suite and trusting
  a green result as proof the file was back to normal.
- **The fix does not touch `_PRESERVED_ON_RECLAIM` /
  `_PRESERVED_DIR_ON_RECLAIM` or any production code.** This is a
  test-only fix; `src/sovereign_agent/workspace.py` and
  `src/sovereign_agent/organization.py` are unchanged from `22e2cc9`,
  confirmed by `git diff --stat` showing only `tests/test_workspace_lifecycle.py`
  in this rev's commit.
- **Credit is stated accurately, per the spawn brief's explicit
  instruction.** Both the PR comment and this SOW name the finding as
  Master's independent falsification pass, not this stream's own original
  Rev 1 review — Rev 1's own falsification loop covered properties 1, 3,
  and 4 but did not catch this specific fixture gap in property 1's
  interrupted-path test.

## What this rev did NOT do

- Did not touch any test outside `tests/test_workspace_lifecycle.py`.
- Did not fix or flag anything else as a defect in the sweep — none was
  found meeting the same bar.
- Did not merge PR #29. Left `OPEN` for Master/operator review, per the
  standing rule restated in Rev 1 and unchanged here.
- Did not push to `main` or any branch other than this stream's own
  `unit-7/workspace-lifecycle`, per RULING-007's scope (a stream's own
  branch, never trunk).

## Resume pointer for a fresh Claude / for Master

Commit `4bda1cc` is pushed to `origin/unit-7/workspace-lifecycle`. PR #29
carries a new comment
(https://github.com/zeroemployeeorg/sovereign-agent/pull/29#issuecomment-5440970604)
crediting Master's finding and summarizing the fix, the before/after
falsification, and the gate rerun. Nothing in this stream is blocked;
`restaufwand: 0` reflects that this rev's scope (fix the one named gap,
re-falsify, re-gate, sweep the one file, credit accurately) is complete
pending the next review round.

**Channel audit:** all decisions this session are filed in this SOW chain:
yes. No ruling was requested — the spawn brief's instructions were
unambiguous and no fork requiring escalation was encountered; the sweep's
"no other instance found" result is reported here as a `FINDING`, not
silently assumed clean.
