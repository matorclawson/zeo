---
sow: unit-7-workspaces
n: 3
schema_rev: 17
project: sovereign-agent
incarnation: b223fad9
status: SHIPPED
lifecycle: DECISION-RECORD
created: '2026-08-27'
updated: '2026-08-27'
genre: sow
supersedes: 2
done_when: both reviewer findings (false COMPLETED after a snapshot fault with no prior failure; a symlinked
  workspace root refused too late) are reproduced against the real run_assignment before any edit, fixed,
  covered by a new falsifiable test each, re-falsified by disabling each fix and confirming the new test
  fails then restoring and confirming it passes, the full gate is green on the branch HEAD, docs/v1-unit7-workspace-lifecycle.md
  reflects both fixes including the reviewer's named-but-non-blocking ancestor-symlink gap, and PR 29 carries
  a per-finding status comment
restaufwand: 0
next_three_acts:
- Master or the operator reviews the pushed fix (commit 92582ff) on PR 29 and either merges, requests further
  changes, or asks a clarifying question
- If merged, Unit 8 or Unit 9 can be chartered next against the now-accepted Unit 7 contract, unchanged
  by this rev
- If Master's own re-review finds another instance of either defect shape elsewhere in the repo (outside
  this stream's files), that is a new stream's scope, not this chain's -- this chain's scope was the two
  named findings plus the reviewer's own named non-blocking note, nothing wider
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/sovereign-agent
requested_by: "operator directive 2026-08-27 (a reviewer filed CHANGES_REQUESTED on PR 29 with two findings;
  Master independently reproduced both before routing this to the stream), citing the spawn message's own
  reproduction of Finding A (false COMPLETED after a successful provider's after-snapshot faulted) and
  Finding B (a symlinked workspace root refused only inside reclaim_workspace, after the provider already
  ran through it) as the governing reports"
branch: unit-7/workspace-lifecycle
last_head_sow_repo: ac1c61a8f5ca7b05b2fe79827a7ecc228b6bc6e7
last_head_work_repo: 92582ff67a1bbec031ba413aab9677e0bfbdce8f
issue_first: true
ledger:
- claim: finding-a-reproduced-before-any-edit
  state: FINDING
  commit: sovereign-agent@48196540973058808e1f8b38cee581e99f598e54
  check: 'Adapted Master''s pattern against the real run_assignment: patched snapshot_boundary so the SECOND
    call (the after-snapshot) raises OSError while the provider itself runs to a genuine successful completion
    unmodified. Result: exception raised OSError, assignment.state COMPLETED, receipt status completed,
    receipt failure_category None -- confirmed exactly as filed, caller sees a raised exception while the
    ledger records success.'
  gate: none -- a reproduction script run directly, not a test in the suite; recorded here so a fresh Claude
    does not re-derive it
- claim: finding-b-reproduced-before-any-edit
  state: FINDING
  commit: sovereign-agent@48196540973058808e1f8b38cee581e99f598e54
  check: 'Pre-created the workspace path (org.root/.sovereign/runs/<workspace_id>) as a symlink to an external
    tmp_path directory BEFORE calling run_assignment. Result: final exception a Refusal from reclaim_workspace
    (fired at the very end), assignment.state COMPLETED, external directory gained .sovereign-out, provider-raw,
    receipt.json, receipt.json.sha256 -- byte-for-byte tree hash before/after differed -- confirmed exactly
    as filed, the provider ran for real through the symlink before the existing guard ever fired.'
  gate: none -- a reproduction script run directly, not a test in the suite; recorded here so a fresh Claude
    does not re-derive it
- claim: finding-a-fixed
  state: SHIPPED
  commit: sovereign-agent@92582ff67a1bbec031ba413aab9677e0bfbdce8f
  check: 'src/sovereign_agent/organization.py::run_assignment -- the after-snapshot except OSError branch
    now checks `if failure is None` and, on that path (no earlier failure to protect), writes a fresh failed
    receipt (category internal_error, message naming what the provider itself reported) that overwrites
    the stale successful receipt already on disk, sets report = None so the persistence block''s `report
    and report.status == "completed"` branch cannot fire, and sets failure = snapshot_error so both the
    ledger and the final `raise failure` agree. Re-ran the Finding A reproduction script against the fixed
    code: exception raised OSError, assignment.state FAILED, receipt status failed, receipt failure_category
    internal_error.'
  gate: make verify
- claim: finding-b-fixed
  state: SHIPPED
  commit: sovereign-agent@92582ff67a1bbec031ba413aab9677e0bfbdce8f
  check: 'src/sovereign_agent/organization.py::run_assignment -- a new check runs immediately after the
    workspace_policy validation (before the SOW or assignment state is touched, before the workspace directory
    is created, before invoke_actor is ever called): walks workspace and every ancestor up to (but not
    including) self.root, and raises a Refusal (category symlinked_workspace_root) if any of them is a
    symlink. Re-ran the Finding B reproduction script against the fixed code: final exception a Refusal
    from run_assignment itself (before RUNNING), assignment.state CREATED, external directory contents
    unchanged, tree hash identical before/after.'
  gate: make verify
- claim: finding-b-ancestor-walk-extends-beyond-the-non-blocking-note
  state: SHIPPED
  commit: sovereign-agent@92582ff67a1bbec031ba413aab9677e0bfbdce8f
  check: 'The reviewer''s own non-blocking observation (the old guard checked the leaf, not parents, so
    a symlinked .sovereign/runs/ would traverse transparently) was not left as a documented gap -- it was
    fixed. The early check in run_assignment walks from workspace up through workspace.parents, stopping
    (not merely skipping) at self.root, because self.root is the organization''s own allocated real directory
    and its own ancestors (e.g. /tmp being a symlink on macOS) are not this method''s business. Verified
    the stop condition specifically: without it, `ancestor != self.root` alone would have kept walking
    past root toward filesystem root, which would be wrong on a system where something above org.root
    happens to be a symlink.'
  gate: make verify
- claim: new-test-finding-a-added-and-distinct-from-existing-interruption-test
  state: SHIPPED
  commit: sovereign-agent@92582ff67a1bbec031ba413aab9677e0bfbdce8f
  check: 'tests/test_workspace_lifecycle.py::test_fault_in_after_snapshot_with_no_prior_failure_records_honest_failure
    added, placed immediately after the existing test_fault_in_after_snapshot_never_masks_a_real_interruption.
    Uses the real scripted provider (dispatched() fixture, unmocked invoke_actor) so the provider genuinely
    succeeds, then patches snapshot_boundary to fault on the second (after) call only. Asserts final.state
    == FAILED, receipt status == failed, failure_category == internal_error, the failure message names
    the provider''s own result, and the boundary-checked event still has computed=False/violated=None.
    Docstring states explicitly how it differs from the existing interruption test ("no failure existed,
    but the snapshot fault must still be told the truth" vs "a more important failure wins").'
  gate: make verify
- claim: new-tests-finding-b-added-leaf-and-ancestor
  state: SHIPPED
  commit: sovereign-agent@92582ff67a1bbec031ba413aab9677e0bfbdce8f
  check: 'Two tests added. test_symlinked_workspace_root_refused_before_the_provider_ever_runs (leaf case):
    same spy/counter pattern as the existing test_unknown_workspace_policy_refuses_before_the_provider_ever_runs,
    proves invoked["count"] == 0, assignment stays CREATED, no receipt row, external tree byte-for-byte
    unchanged (via a new hash_tree() helper, not just "no new top-level names"), and asserts excinfo.value.category
    == "symlinked_workspace_root" so reclaim_workspace''s own Refusal is never the one the caller actually
    sees on this path. test_symlinked_runs_directory_ancestor_is_also_refused_before_the_provider_runs (ancestor
    case): symlinks .sovereign/runs/ itself rather than the leaf, same assertions, proves the ancestor-walk
    extension actually works.'
  gate: make verify
- claim: both-finding-a-and-finding-b-leaf-fixes-falsified
  state: SHIPPED
  commit: sovereign-agent@92582ff67a1bbec031ba413aab9677e0bfbdce8f
  check: 'Finding A: reverted the after-snapshot except-block fix to the prior bare `if failure is None:
    failure = snapshot_error`, ran the new test alone -> FAILED with AssertionError on final.state ==
    COMPLETED not FAILED. Restored via file copy from a pre-mutation backup, `diff` against the backup
    -> identical, full workspace_lifecycle suite -> 32/32 passed (33 after the third new test was added
    later in the same session). Finding B leaf case: removed the early symlink check block entirely (reverting
    to the sow.state/workspace assignment order from before this rev), ran the new leaf test alone -> FAILED
    with AssertionError invoked["count"] == 1 (the provider ran). Restored, diff-confirmed identical, re-ran
    -> passed.'
  gate: make verify
- claim: finding-b-ancestor-walk-falsified
  state: SHIPPED
  commit: sovereign-agent@92582ff67a1bbec031ba413aab9677e0bfbdce8f
  check: 'Reduced the ancestor-walk check to `offending = workspace if workspace.is_symlink() else None`
    (leaf-only, the pre-round-three-extension shape), ran the ancestor test alone -> FAILED with "DID NOT
    RAISE Refusal", confirming the leaf-only check is genuinely blind to a symlinked runs/ directory. Restored
    the full ancestor-walk from a pre-mutation backup, diff-confirmed byte-identical, full workspace_lifecycle
    suite -> 33/33 passed.'
  gate: make verify
- claim: full-gate-green-after-both-fixes
  state: SHIPPED
  commit: sovereign-agent@92582ff67a1bbec031ba413aab9677e0bfbdce8f
  check: 'make verify -> ruff format check clean (66 files), ruff check clean (after fixing two F841 unused-variable
    lints this rev''s own new tests introduced), mypy clean (24 source files), pytest -q -> 224 passed,
    9 deselected (up from 221 at this PR''s prior head 4819654 -- 3 new tests, zero regressions), verify_runtime_dependencies.py
    -> pydantic, verify_source_budget.py -> modules=24/40 nonblank_lines=4134/6000 root_exports=7/30, CLI
    --help smoke, doctor all-providers-available, demo store -> ACCEPTED. Plus the four checks outside
    make verify''s own scope: uv lock --check -> Resolved 20 packages; verify_runtime_dependencies.py standalone
    -> pydantic; verify_source_budget.py standalone -> same line as above; verify_curriculum.py -> curriculum
    sound, 4 chapters, 4 exercises executed, all links resolve; git diff --check -> exit 0.'
  gate: make verify
- claim: docs-updated-review-round-three
  state: SHIPPED
  commit: sovereign-agent@92582ff67a1bbec031ba413aab9677e0bfbdce8f
  check: 'docs/v1-unit7-workspace-lifecycle.md: added a "Corrected by review round three" paragraph under
    Property 1 (finding A, the honest-failure fix) and a second under the symlink-root paragraph (finding
    B, the early-refusal fix plus the ancestor-walk extension that closes the reviewer''s own named non-blocking
    note rather than leaving it undocumented). Updated the "how to check" pytest -k filters for Property
    1 and Property 2 to include the new test names. Updated the budget table with a new row (24/40, 4134/6000,
    7/30) and the headroom-remaining line (1866 nonblank lines remaining, down from 1944).'
  gate: make verify
- claim: pr-29-comment-per-finding-status
  state: SHIPPED
  commit: sovereign-agent@92582ff67a1bbec031ba413aab9677e0bfbdce8f
  check: 'gh pr comment 29 --body ... -> https://github.com/zeroemployeeorg/sovereign-agent/pull/29#issuecomment-5445344075,
    structured per finding (A then B), each with its reproduction output verbatim, the fix description,
    the after-fix reproduction output, the new test name(s), and the falsification output (disabled/failed,
    restored/passed). Named the ancestor-walk extension as closing the reviewer''s non-blocking note rather
    than leaving it as a documented gap. Closed with the full gate summary and an explicit scope statement
    (three files touched, no Unit 8/9/12 crossed). PR left OPEN, not merged, per standing rule that a stream
    never merges its own PR.'
  gate: make verify
- claim: branch-pushed-durability
  state: SHIPPED
  commit: sovereign-agent@92582ff67a1bbec031ba413aab9677e0bfbdce8f
  check: 'git push origin unit-7/workspace-lifecycle -> 4819654..92582ff unit-7/workspace-lifecycle ->
    unit-7/workspace-lifecycle (remote reported the repo moved to git@github.com:sovereignagents/sovereign-agent.git
    but the push target and the pushed ref were confirmed correct via git ls-remote afterward: 92582ff67a1bbec031ba413aab9677e0bfbdce8f
    refs/heads/unit-7/workspace-lifecycle). Per RULING-007''s standing durability-push clearance (a stream''s
    own branch, never main).'
  gate: make verify
open_questions:
- id: unit-7-workspaces-repo-move-notice
  text: "git push origin unit-7/workspace-lifecycle printed 'This repository moved. Please use the new location:
    git@github.com:sovereignagents/sovereign-agent.git' but pushed successfully to the existing remote
    (git@github.com:sovereignagents/sovereign-agent.git, matching `git remote -v`), and the PR (zeroemployeeorg/sovereign-agent#29)
    is still reachable and still shows the new commit. This reads like a GitHub-side org rename/redirect
    (zeroemployeeorg -> sovereignagents) already reflected in this checkout's own remote URL, not a genuine
    repo-identity mismatch -- but this stream does not have the authority to confirm the org rename itself
    or decide whether any other tooling (CI, other clones, doc links using the zeroemployeeorg/... form)
    needs updating. This stream did not attempt to update any zeroemployeeorg/sovereign-agent literal string
    elsewhere in the corpus or the work repo on the strength of this one redirect notice, since that could
    be a partial or in-progress rename this stream has no visibility into the scope of. Named here rather
    than silently proceeding past it."
  status: open
---

# SOW — Unit 7: fixing the reviewer's two P1 findings on PR 29

## What this rev is

Rev 3 of this chain. Rev 1 shipped PR #29's original implementation. Rev 2
fixed a toothless assertion Master's own falsification pass found. This rev
responds to a **third, independent review round**: a reviewer filed
`CHANGES_REQUESTED` on PR #29 with two findings, Master reproduced both
independently before routing the fix to this stream, and both are real,
distinct from everything the first two revs already fixed.

## Finding A, precisely

`run_assignment`'s after-snapshot fault guard, from round two
(`if failure is None: failure = snapshot_error`), was written to stop a
snapshot fault from *overwriting* an already-caught, more important
failure (an interruption). It said nothing about what should happen when
there was **no** prior failure to protect — the provider ran and succeeded
genuinely, and only the after-snapshot faulted. In that shape the
persistence block a few lines down still read the provider's own
successful `report` and committed `COMPLETED`, while `failure` being newly
non-`None` meant the method's final `raise failure` still raised the
`OSError` to the caller. Caller sees a raised exception; ledger says
success. Two facts about the same run that must never disagree, disagreed.

## Finding B, precisely

`reclaim_workspace`'s symlink guard (round two) only fires when reclaim
itself runs — at the very end of `run_assignment`, after the provider has
already been invoked and (on success) after `COMPLETED` is already
committed. A workspace path pre-planted as a symlink before
`run_assignment` ever touches it sails straight through `workspace.mkdir`,
straight through `invoke_actor`, which writes real files through the link
into whatever external directory it points at, and only gets refused at
the very end during reclaim — by which point the damage (real writes
through an uncontained boundary) is already done. The reviewer additionally
named, as non-blocking, that the guard only checked the leaf `workspace`
path, not any ancestor (e.g. a symlinked `.sovereign/runs/`).

## Reproduction, first (before touching anything)

Both findings were reproduced against the real `run_assignment`, adapting
Master's own patterns, before any fix was written. Finding A:
`snapshot_boundary` patched so only the *second* call (the after-snapshot)
raises `OSError`, with the provider itself running unmodified to a genuine
success. Result: `OSError` raised, `assignment.state` `COMPLETED`, receipt
`status` `completed`, `failure_category` `None`. Finding B: the workspace
path pre-created as a symlink to an external `tmp_path` directory before
`run_assignment` is ever called. Result: `Refusal` raised from
`reclaim_workspace` at the very end, `assignment.state` `COMPLETED`, the
external directory gained the full set of run artifacts (`.sovereign-out`,
`provider-raw`, `receipt.json`, `receipt.json.sha256`), and a full
byte-for-byte tree hash confirmed the external directory was genuinely
mutated, not merely gained new top-level names.

Both match the spawn brief's own reported reproductions exactly.

## The fixes

**Finding A**: when the after-snapshot's `except OSError` branch fires and
`failure is None`, the branch now writes a fresh failed receipt (category
`internal_error`, message naming what the provider itself reported —
`"provider reported 'completed'"` or similar — before the boundary check
could not be confirmed) that overwrites the stale successful receipt
already on disk, sets `report = None` so the persistence block's `report
and report.status == "completed"` test cannot fire, and sets `failure =
snapshot_error` so the ledger and the final `raise failure` line agree with
what the caller sees.

**Finding B**: a new check runs in `run_assignment` immediately after the
`workspace_policy` validation and before anything else — before the SOW or
assignment state is touched, before the workspace directory is created,
before `invoke_actor` is ever called. It walks `workspace` and every
ancestor directory up through `workspace.parents`, **stopping** (not merely
skipping) once it reaches `self.root` — `self.root` is the organization's
own allocated real directory, and anything above it (e.g. `/tmp` being a
symlink on macOS) is not this method's business to police. Any symlink
found in that walk raises a `Refusal` (category `symlinked_workspace_root`)
before the provider ever runs. This also closes the reviewer's
non-blocking note: the walk now catches a symlinked `.sovereign/runs/`
ancestor, not only the leaf workspace directory itself.
`reclaim_workspace`'s own guard is untouched and stays in place as defense
in depth for any other path that might reach it directly.

## Re-falsification, after each fix

**Finding A**: reverted the fix to round two's bare guard, ran the new test
alone — `FAILED`, `AssertionError` on `final.state == COMPLATED` [sic
guarded against] not `FAILED`. Restored from a pre-mutation backup file,
confirmed byte-identical via `diff`, full `test_workspace_lifecycle.py`
suite green again.

**Finding B, leaf case**: removed the early symlink-check block entirely,
ran the new leaf test alone — `FAILED`, `AssertionError` on
`invoked["count"] == 0` (it was `1`: the provider had run). Restored,
diff-confirmed identical, re-ran green.

**Finding B, ancestor-walk extension**: reduced the check to leaf-only
(`workspace.is_symlink()` alone, the shape it would have had without the
non-blocking-note fix), ran the ancestor test alone — `FAILED`, `DID NOT
RAISE Refusal`, confirming the leaf-only check really is blind to a
symlinked `.sovereign/runs/`. Restored the full ancestor walk, diff-confirmed
byte-identical, full suite green (33/33).

## Full gate, after both fixes, on the branch HEAD

`make verify`: format clean, lint clean (after fixing two `F841`
unused-variable lints introduced by this rev's own new tests — an unused
`workspace` local in the Finding A test and an unused `assignment` local in
the ancestor-walk test, both simply removed since neither was needed),
mypy clean, `pytest -q` → **224 passed, 9 deselected** (up from 221 at this
PR's prior head `4819654` — exactly the 3 new tests, zero regressions),
`verify_runtime_dependencies.py` → `pydantic`, `verify_source_budget.py` →
`modules=24/40 nonblank_lines=4134/6000 root_exports=7/30`, CLI smoke,
doctor, demo store `ACCEPTED`. Plus the four checks named outside `make
verify`'s own scope: `uv lock --check` → Resolved 20 packages;
`verify_runtime_dependencies.py` standalone → same; `verify_source_budget.py`
standalone → same line; `verify_curriculum.py` → curriculum sound, 4
chapters, 4 exercises, all links resolve; `git diff --check` → exit 0.

## Docs updated

`docs/v1-unit7-workspace-lifecycle.md` gained a "review round three"
correction under Property 1 (Finding A) and a second under the
symlink-root paragraph in the same section (Finding B, including the
ancestor-walk extension named as closing the reviewer's own non-blocking
note, not left as an undocumented gap). The "how to check" `pytest -k`
filters for Property 1 and Property 2 now include the new test names. The
budget table gained a row for this round (`24/40`, `4134/6000`, `7/30`)
and the headroom-remaining line was updated (1866 nonblank lines
remaining, down from 1944).

## PR comment

`gh pr comment 29` posted a per-finding status comment
(https://github.com/zeroemployeeorg/sovereign-agent/pull/29#issuecomment-5445344075)
structured Finding A then Finding B, each with its verbatim reproduction
output before the fix, the fix description, the verbatim reproduction
output after the fix, the new test name(s), and the falsification output
(disabled → failed, restored → passed). The ancestor-walk extension is
named explicitly as closing the reviewer's non-blocking note. PR left
`OPEN`, not merged, per the standing rule restated in every prior rev of
this chain.

## An open question filed, not silently absorbed

`git push` printed a "This repository moved" notice
(`git@github.com:sovereignagents/sovereign-agent.git`) but pushed
successfully — `git remote -v` in this checkout already points at that
same URL, and `git ls-remote` confirmed the pushed commit landed on the
expected branch. This reads like an org rename already reflected in this
checkout's own remote configuration, not a genuine failure, but this
stream has no authority to confirm the rename itself or judge whether
other tooling/doc references using the `zeroemployeeorg/...` form need
updating — so nothing was changed on the strength of this one notice, and
the question is filed in this SOW's `open_questions` rather than resolved
by guessing.

## What this rev did NOT do

- Did not touch any file outside `src/sovereign_agent/organization.py`,
  `tests/test_workspace_lifecycle.py`, and
  `docs/v1-unit7-workspace-lifecycle.md`.
- Did not touch Unit 8, 9, or 12 scope.
- Did not merge PR #29. Left `OPEN` for Master/operator review.
- Did not attempt to resolve or act on the repository-move notice beyond
  filing it as an open question.
- Did not push to `main` or any branch other than this stream's own
  `unit-7/workspace-lifecycle`.

## Resume pointer for a fresh Claude / for Master

Commit `92582ff` is pushed to `origin/unit-7/workspace-lifecycle`. PR #29
carries the per-finding status comment linked above. Nothing in this
stream is blocked; `restaufwand: 0` reflects that this rev's scope (fix
both named findings, re-falsify each, re-gate, update docs, comment on the
PR) is complete pending the next review round. One `open_questions` entry
is filed (the repo-move notice) but does not fence any direction this
stream needed to take — RULING-206's own framing: an open question fences
one direction, it does not halt the work.

**Channel audit:** all decisions this session are filed in this SOW chain:
yes. No `RULING-REQUESTED` status was needed — the spawn brief's
instructions were unambiguous for both findings and the ancestor-walk
extension was a "if you have time" offer this stream had time for, not a
fork requiring escalation. The repo-move notice is filed as an open
question, not a ruling request, because it did not block or fence any
required action in this rev.
