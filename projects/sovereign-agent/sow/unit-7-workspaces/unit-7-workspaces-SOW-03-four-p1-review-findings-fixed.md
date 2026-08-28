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
done_when: all four P1 findings from the CHANGES_REQUESTED review are independently reproduced, fixed,
  re-falsified by re-applying the exact mutation that exposed them, the full gate is green on the branch
  HEAD, the P2 is fixed on the same discipline, and PR 29 carries a comment reporting per-finding status
restaufwand: 0
next_three_acts:
- The reviewer or Master/operator reviews the pushed fix (commit 4819654) on PR 29 and either merges,
  requests further changes, or asks a clarifying question
- If merged, Unit 8 or Unit 9 can be chartered next against the now-accepted Unit 7 contract, unchanged
  by this rev beyond the four P1 fixes and the P2
- If a third review round finds another defect, that continues this same chain as a new rev — this rev's
  scope was the four P1s plus the P2 named in the spawn brief, nothing wider
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/sovereign-agent
requested_by: 'operator directive 2026-08-27 (a reviewer filed CHANGES_REQUESTED on PR 29 with four P1
  findings; Master independently reproduced finding 3 -- symlinked workspace root deletes real external
  files via reclaim_workspace -- directly against the library function before routing this to the stream,
  confirming it real rather than misrouted)'
branch: unit-7/workspace-lifecycle
last_head_sow_repo: 15a8a8f9e9ce9513b18a05d44d454f288430c9af
last_head_work_repo: 48196540973058808e1f8b38cee581e99f598e54
issue_first: true
ledger:
- claim: all-four-p1s-and-the-p2-independently-reproduced-before-any-edit
  state: FINDING
  commit: sovereign-agent@4bda1ccd4d72e06803b39efa8f7bbdf453921000
  check: 'Against unmodified 4bda1cc (branch HEAD at spawn): finding 1 -- fault-injected OSError on the
    BEFORE snapshot -> assignment.state == RUNNING, no receipt at all; fault-injected OSError on the AFTER
    snapshot combined with a real KeyboardInterrupt during invoke_actor -> the OSError propagated instead
    of KeyboardInterrupt, masking the interruption, no receipt written. finding 2 -- dispatched an assignment
    with an invalid workspace_policy, spied on invoke_actor with a call counter -> counter reached 1 (provider
    ran), assignment.state == COMPLETED, only then did Refusal fire from reclaim_workspace. finding 3 --
    symlinked workspace root -> external marker file deleted (byte-identical reproduction of Masters own
    independent repro against the library function); symlinked child entry inside a real workspace -> shutil.rmtree
    raised an unguarded OSError, and when combined with a real KeyboardInterrupt via the same call site
    as finding 1, the OSError masked the interruption identically. finding 4 -- snapshotted before/after
    a real write to organization.db -> BoundaryReport(violated=False) despite the real write, because the
    db is excluded from the digested tree by design. P2 -- an absolute path resolving inside root was accepted
    by safe_join despite the function''s own docstring and the existing absolute-path-refused test category.
    All six reproductions run from a scratch script against the real library functions and against the
    real Organization.run_assignment path, not against mocks of the fix.'
  gate: none -- a reproduction pass, not a runnable check; the claim is the reproduction itself, recorded
    so a fresh Claude does not re-do it
- claim: finding-1-fixed-and-re-falsified
  state: SHIPPED
  commit: sovereign-agent@48196540973058808e1f8b38cee581e99f598e54
  check: 'src/sovereign_agent/organization.py::run_assignment -- the before-snapshot moved inside the existing
    try block so a fault there is caught by the same three exception handlers a provider fault already
    uses; the after-snapshot wrapped in its own try/except OSError that never overwrites an already-determined
    failure. Re-falsified with the identical fault-injection scripts: before-snapshot OSError now reaches
    FAILED with a receipt (failure_category internal_error) instead of stranding RUNNING; after-snapshot
    OSError combined with a real KeyboardInterrupt now correctly propagates KeyboardInterrupt (not OSError)
    with receipt failure_category interrupted, and the boundary event records computed:false rather than
    a false violated:false. Two new pytest tests (test_fault_in_before_snapshot_still_reaches_a_terminal_state,
    test_fault_in_after_snapshot_never_masks_a_real_interruption) each independently mutation-tested: reverting
    the fix (removing the try/except guard) reproduces the original AttributeError/masking failure, confirming
    the test actually exercises the fix rather than passing vacuously.'
  gate: make verify
- claim: finding-2-fixed-and-re-falsified
  state: SHIPPED
  commit: sovereign-agent@48196540973058808e1f8b38cee581e99f598e54
  check: 'src/sovereign_agent/organization.py::run_assignment -- workspace_policy validated as the methods
    first act, before the SOW/assignment state is touched or the workspace directory created, before invoke_actor
    is ever called. Re-falsified with the identical spy/counter script: invoke_actor call count now stays
    at 0 (was 1), assignment.state stays CREATED (was COMPLETED), no receipt exists at all (was present).
    New test test_unknown_workspace_policy_refuses_before_the_provider_ever_runs asserts the same spy count
    == 0. Mutation-tested: removing the early-validation block reproduces invoked==1 and the test fails
    with the exact original assertion.'
  gate: make verify
- claim: finding-3-fixed-and-re-falsified
  state: SHIPPED
  commit: sovereign-agent@48196540973058808e1f8b38cee581e99f598e54
  check: 'src/sovereign_agent/workspace.py::reclaim_workspace -- a symlinked workspace root (including the
    broken-symlink edge case, separately checked) now raises Refusal(category="symlinked_workspace_root")
    before any removal is attempted; a symlinked child entry inside an otherwise-real workspace is now unlinked
    via Path.unlink() instead of passed to shutil.rmtree. Re-falsified: root case now leaves the external
    marker byte-identical (compared via read_bytes(), not just existence) and raises Refusal instead of
    deleting; child case no longer raises OSError, the link itself is removed, and the external target directory
    and its marker file are confirmed byte-identical and untouched. The finding-1/finding-3 overlap (symlinked
    child + real interruption, both routing through the same unguarded call site) is also re-verified clean:
    KeyboardInterrupt now propagates correctly, receipt exists with failure_category interrupted, external
    marker survives. New tests test_reclaim_refuses_a_symlinked_workspace_root and test_reclaim_unlinks_a_symlinked_child_without_following_it,
    each mutation-tested by reverting the is_symlink guards and confirming the original OSError/deletion
    defect reproduces.'
  gate: make verify
- claim: finding-4-fixed-and-re-falsified
  state: SHIPPED
  commit: sovereign-agent@48196540973058808e1f8b38cee581e99f598e54
  check: 'src/sovereign_agent/workspace.py -- BoundaryReport gains scope: str = BOUNDARY_SCOPE ("organization_root_excluding_workspace_and_ledger"),
    a module constant whose docstring names exactly the two structural exclusions (the workspace itself,
    organization.db*) docs/v1-unit7-workspace-lifecycle.md''s own Property 3 already documented -- read
    first, matched rather than inventing new scope language, per the spawn brief''s explicit instruction.
    organization.py''s assignment.workspace_boundary_checked event gains computed: bool and scope, distinguishing
    "the check ran clean" from "the check itself could not run" (closing a gap finding 1''s own fix opened).
    Re-falsified: the identical db-mutation script still shows the write is (correctly, by design) undetected
    in changed/added/removed, but the report and event both now carry scope=="organization_root_excluding_workspace_and_ledger".
    New test test_boundary_report_does_not_see_a_real_database_write, mutation-tested by removing the scope
    field and confirming an AttributeError reproduces at the exact call site that reads it.'
  gate: make verify
- claim: p2-fixed-and-re-falsified
  state: SHIPPED
  commit: sovereign-agent@48196540973058808e1f8b38cee581e99f598e54
  check: 'src/sovereign_agent/workspace.py::safe_join -- any absolute relative argument is now refused outright
    via Path(relative).is_absolute(), before the resolve-and-compare check runs, matching the function''s
    own docstring and the pre-existing test_absolute_deliverable_path_is_refused test category rather than
    loosening either to fit the looser behaviour. Chose "reject absolute outright" over "allow if resolves
    inside root" because _require_deliverables''s only real caller passes workspace-relative deliverable
    names -- an absolute input is never a legitimate case here. Re-falsified: the previously-accepted absolute-path-that-resolves-inside-root
    case now raises Refusal(category="path_traversal"). Regression-checked: traversal refusal and legitimate
    relative-path acceptance both still pass unchanged. New test test_absolute_deliverable_path_is_refused_even_when_it_resolves_inside_root.'
  gate: make verify
- claim: full-gate-green-after-all-fixes
  state: SHIPPED
  commit: sovereign-agent@48196540973058808e1f8b38cee581e99f598e54
  check: 'cd sovereign-agent && make verify -> ruff format --check clean (66 files, after one auto-format
    fixup), ruff check clean, mypy clean (24 source files), pytest -q -> 221 passed, 9 deselected (was 214;
    +7 net new tests), verify_runtime_dependencies.py -> pydantic, verify_source_budget.py -> modules=24/40
    nonblank_lines=4056/6000 root_exports=7/30, CLI --help smoke, doctor and demo store -> ACCEPTED. Outside
    make verify: uv lock --check -> Resolved 20 packages; verify_runtime_dependencies.py standalone -> pydantic;
    verify_source_budget.py standalone -> same line; verify_curriculum.py -> curriculum sound: 4 chapters,
    4 exercises executed, all links resolve; git diff --check -> exit 0, clean. All reproduced in this session
    on the branch HEAD after every fix landed, none carried forward from a prior claim.'
  gate: make verify
- claim: doc-updated-to-match-doctrine-not-invented-independently
  state: SHIPPED
  commit: sovereign-agent@48196540973058808e1f8b38cee581e99f598e54
  check: 'docs/v1-unit7-workspace-lifecycle.md read in full before writing finding 4''s fix, per the spawn
    brief''s explicit instruction to match its existing framing rather than invent new scope language independently.
    Each of Properties 1-4 gained an inline "Corrected by review round two" paragraph naming the defect,
    the fix, and (for finding 4 specifically) tying BOUNDARY_SCOPE''s wording directly back to Property 3''s
    own pre-existing exclusion language. Budget table and the how-to-check pytest -k selectors both updated
    and re-verified to actually collect and pass the newly-added tests.'
  gate: none -- a documentation-consistency claim, checked by re-reading the doc against the code and by
    running the updated -k selectors (recorded in the ledger check above), not itself a runnable gate command
- claim: pr-29-comment-reports-per-finding-status
  state: SHIPPED
  commit: sovereign-agent@48196540973058808e1f8b38cee581e99f598e54
  check: 'gh pr comment 29 -> https://github.com/zeroemployeeorg/sovereign-agent/pull/29#issuecomment-5441584938,
    reporting reproduction/fix/re-falsification for each of the four P1s and the P2 individually, plus the
    full gate output. A follow-up comment (https://github.com/zeroemployeeorg/sovereign-agent/pull/29#issuecomment-5441587764)
    corrected a miscounted test-delta figure in the first comment''s parenthetical (said "+7... actually
    8" with an awkward wrap; corrected to the accurate 214->221, 7 net new tests, with the tests named).
    PR left OPEN, not merged, per standing rule that a stream never merges its own PR.'
  gate: make verify
- claim: branch-pushed-durability
  state: SHIPPED
  commit: sovereign-agent@48196540973058808e1f8b38cee581e99f598e54
  check: 'git push origin unit-7/workspace-lifecycle -> 4bda1cc..4819654 unit-7/workspace-lifecycle -> unit-7/workspace-lifecycle.
    git ls-remote origin unit-7/workspace-lifecycle confirms 4819654 is now on origin, per RULING-007''s
    standing durability-push clearance (a stream''s own branch, never main). Remote reported a repository-moved
    notice (github.com/sovereignagents/sovereign-agent.git -> zeroemployeeorg/sovereign-agent.git) but the
    push itself succeeded against the configured origin and the SHA is confirmed present.'
  gate: make verify
---

# SOW — Unit 7: fixing the four P1s a reviewer's CHANGES_REQUESTED round found

## What this rev is

Rev 3 of this chain. Rev 1 shipped PR #29's original implementation. Rev 2
fixed a toothless test assertion Master's own independent falsification pass
found. This rev responds to a **second, independent reviewer's**
`CHANGES_REQUESTED` on the same PR: four P1 findings plus one P2, all in the
spawn brief. Master had already independently reproduced the sharpest of the
four (finding 3, symlinked-root deletion) directly against the library
function, outside any fixture, before routing this to the stream — so this
rev's own reproduction of finding 3 was a second, independent confirmation
of an already-confirmed defect, not the first check of an unverified claim.

## Discipline: reproduce every finding before writing a single fix

Per the spawn brief's explicit, repeated instruction ("do not fix based on
the review text alone; each fix must be driven by a reproduction you ran"),
all four P1s, both of finding 3's named sub-cases, and the P2 were
reproduced against the unmodified branch HEAD (`4bda1cc`) in a scratch
script before any source file was touched. Each reproduction drove the real
library function or the real `Organization.run_assignment` path — not a
mock or a simulation of what the fix would need to catch.

**Finding 1** (two sub-cases): fault-injecting `OSError` on the
boundary-snapshot taken *before* the provider runs left the assignment
recorded `RUNNING` with **no receipt at all** — matching the finding's own
description exactly. Fault-injecting `OSError` on the *after* snapshot,
stacked on top of a genuine `KeyboardInterrupt` during the provider
invocation, caused the `OSError` to **replace** the interruption at the
method's final `raise failure` — the caller saw the wrong exception, even
though the interruption's own receipt had already been correctly written a
few lines earlier.

**Finding 2**: dispatching an assignment for an actor with an invalid
`workspace_policy`, with a call-counting spy on `invoke_actor`, showed the
counter reach 1 (the provider ran for real) and the ledger record
`COMPLETED` — only then did `reclaim_workspace` raise `Refusal`.

**Finding 3** (two sub-cases): a symlinked workspace root reproduced
byte-for-byte what Master's own independent repro against the library
function found — the external marker file was deleted. The review's own
named "also check" sub-case, a symlinked *child* entry inside an otherwise
real workspace, reproduced `shutil.rmtree` raising an unguarded `OSError`
("Cannot call rmtree on a symbolic link") — and when combined with a real
interruption via the exact same unguarded call site finding 1 uses, this
`OSError` masked the interruption identically to finding 1's own after-
snapshot case. This overlap is real, not incidental: both findings converge
on the same structural gap (an unguarded statement between the receipt
being written and the method returning).

**Finding 4**: snapshotting before and after a real write to
`organization.db` produced `BoundaryReport(violated=False)` despite the real
write — confirmed as a design-scoped exclusion, not a bug, by reading
`docs/v1-unit7-workspace-lifecycle.md`'s own Property 3 first, which already
documents excluding the DB and explains why (written by this same process's
own transaction, not the subprocess under test).

**P2**: an absolute path that happened to resolve inside `root` was accepted
by `safe_join`, contradicting the function's own docstring and the
pre-existing `test_absolute_deliverable_path_is_refused` test category.

## The fixes

**Finding 1** (`src/sovereign_agent/organization.py::run_assignment`): the
before-snapshot moved inside the existing `try` block, so a fault there is
now caught by the same three exception handlers (`Refusal`, `Exception`,
`BaseException`) a provider fault already uses. The after-snapshot is
wrapped in its own `try`/`except OSError` that sets `boundary_report = None`
and only assigns `failure = snapshot_error` **if `failure` is still `None`**
— an already-determined failure (a real interruption, a real provider
exception) is never overwritten. The persistence block and the
`assignment.workspace_boundary_checked` event both now handle
`boundary_report is None` honestly, via a new `computed: bool` field on the
event, rather than crashing on `boundary_report.violated`.

**Finding 2** (`organization.py::run_assignment`): `worker.workspace_policy`
is now validated against `WORKSPACE_POLICIES` as the method's literal first
act after resolving `worker` — before the SOW is fetched, before any state
transitions, before the workspace directory is created, before
`invoke_actor` is ever called.

**Finding 3** (`src/sovereign_agent/workspace.py::reclaim_workspace`): a
symlinked workspace root (checked via `is_symlink()`, which also correctly
catches the broken-symlink edge case where `.exists()` alone would return
`False`) now raises `Refusal(category="symlinked_workspace_root")` before
any iteration or removal is attempted. A symlinked child entry inside the
iteration loop is now unlinked via `Path.unlink()` — removing the link
itself, never following it into its target — instead of falling into the
`shutil.rmtree` branch.

**Finding 4** (`workspace.py`): `BoundaryReport` gains `scope: str =
BOUNDARY_SCOPE`, a new module constant
(`"organization_root_excluding_workspace_and_ledger"`) whose docstring
names exactly the two exclusions Property 3 already documented in prose.
`organization.py`'s boundary-checked event gains `scope` and `computed`
fields. Chosen over widening coverage to include the DB, per the finding's
own framing ("a coverage-honesty problem, not necessarily a 'must detect DB
writes' problem") and per matching the existing doc's intent rather than
inventing new scope language.

**P2** (`workspace.py::safe_join`): a new `Path(relative).is_absolute()`
check raises `Refusal` before the resolve-and-compare logic runs, for any
absolute input regardless of where it would resolve.

## Re-falsification, after each fix

Every fix was re-verified two ways: (1) re-running the original
reproduction script against the fixed code, confirming the defect no longer
reproduces, and (2) mutation-testing the new pytest test by reverting just
that fix and confirming the test fails with the original defect's own
symptom (a masked exception, a stranded `RUNNING` state, a deleted external
file, a wrongly-accepted absolute path, or an `AttributeError` on a removed
field) — not merely that the test exists, but that it actually exercises
the fix.

## Full gate, after all fixes, on the branch HEAD

`make verify`: `ruff format --check` (one file needed a re-format after the
first fix pass, applied and reverified clean), `ruff check` clean, `mypy`
clean across 24 source files, `pytest -q` → **221 passed, 9 deselected**
(was 214 on `4bda1cc`; 7 net new tests), `verify_runtime_dependencies.py` →
`pydantic`, `verify_source_budget.py` →
`modules=24/40 nonblank_lines=4056/6000 root_exports=7/30`, CLI `--help`
smoke, `doctor`, `demo store` → `ACCEPTED`. Outside `make verify`:
`uv lock --check` → `Resolved 20 packages`; both verify scripts standalone
→ identical output; `verify_curriculum.py` → `curriculum sound: 4 chapters,
4 exercises executed, all links resolve`; `git diff --check` → exit 0,
clean.

## Documentation kept honest, not invented independently

Per finding 4's explicit instruction, `docs/v1-unit7-workspace-lifecycle.md`
was read in full before writing that fix. Each of Properties 1 through 4
gained an inline "Corrected by review round two" paragraph. `BOUNDARY_SCOPE`'s
wording was written to restate Property 3's own pre-existing exclusion
language as a value, not to introduce a new framing of what the check
covers. The budget table and the "how to check" section's `pytest -k`
selectors were both updated and re-run to confirm they actually collect and
pass the new tests — two of the four property selectors needed new terms
added (the old substring matches did not happen to catch the fault-injection
or symlink test names).

## What this rev did NOT do

- Did not touch Unit 8 (fencing/supervisor), Unit 9 (Pulse), or Unit 12
  (credentialed smokes) — confirmed by `git diff --stat` showing only
  `workspace.py`, `organization.py`, `tests/test_workspace_lifecycle.py`,
  and the Unit 7 doc.
- Did not widen `BoundaryReport`'s actual coverage to include the database —
  finding 4's own framing named this a coverage-honesty fix, not a
  coverage-widening one, and the doc's existing Property 3 language already
  explains why the DB is excluded by design.
- Did not merge PR #29. Left `OPEN` for the reviewer/Master/operator, per
  the standing rule restated in every prior rev of this chain.
- Did not push to `main` or any branch other than this stream's own
  `unit-7/workspace-lifecycle`.

## Resume pointer for a fresh Claude / for Master

Commit `4819654` is pushed to `origin/unit-7/workspace-lifecycle`. PR #29
carries a comment
(https://github.com/zeroemployeeorg/sovereign-agent/pull/29#issuecomment-5441584938)
reporting per-finding reproduction/fix/re-falsification and the full gate,
plus a short follow-up correcting a miscounted test-delta figure
(https://github.com/zeroemployeeorg/sovereign-agent/pull/29#issuecomment-5441587764).
Nothing in this stream is blocked; `restaufwand: 0` reflects that this rev's
scope (the four named P1s, the two named sub-cases, the P2, re-falsify,
re-gate, keep the doc honest) is complete pending the next review round.

**Channel audit:** all decisions this session are filed in this SOW chain:
yes. No ruling was requested — the spawn brief's instructions and priority
order (P1s over P2, reproduce-before-fix, never mask a prior fact) were
unambiguous and sufficient to resolve every fork encountered, including the
finding-1/finding-3 overlap, which this rev treats as one structural gap
with two symptoms rather than two unrelated defects.
