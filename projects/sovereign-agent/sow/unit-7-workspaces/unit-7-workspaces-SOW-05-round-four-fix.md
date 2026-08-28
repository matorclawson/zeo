---
sow: unit-7-workspaces
n: 5
rev: a
schema_rev: 17
project: sovereign-agent
incarnation: fc1e726c
created: '2026-08-28'
updated: '2026-08-28'
supersedes: 4
status: SHIPPED
lifecycle: DECISION-RECORD
requested_by: "Master handover, this session's spawn message, citing GitHub PR 29
  review id 5046410468 (Sparring, CHANGES_REQUESTED at head 8d6e10f1df30fcd37c399d22be9862b907bcab8a)
  as the governing report -- Master independently reproduced the review's findings
  using the reviewer's own probe scripts before routing this to this stream, and
  this stream independently reproduced all three cases a second time, from the
  scripts and from the description, before any edit, per this project's standing
  reproduce-first discipline"
done_when: "round four's findings (C1: write-through via a symlinked child inside
  a real .sovereign-out; C2: fabricated acceptance evidence pre-planted in a real
  .sovereign-out; and the provider-raw sibling on the organization's other write
  path) are each reproduced against the real run_assignment before any edit, fixed
  by recreating .sovereign-out (and provider-raw) fresh at allocation time rather
  than adding another shape-specific symlink check, covered by three new falsifiable
  tests, re-falsified by disabling the fix in both files and confirming all three
  tests fail with the unfixed symptom then restoring and confirming green, the full
  gate is green on the branch HEAD with no reduced test count, docs/v1-unit7-workspace-lifecycle.md
  reflects the fix including an explicit resume-scope note, and PR 29 carries a
  finding-status comment"
restaufwand: 0
next_three_acts:
- Master or the operator reviews the pushed fix (commit ae2cc84) on PR 29 and either
  merges, requests further changes (a finding D or later is not ruled out -- the
  reviewer's own method note across three rounds running has said the set is finite
  and shrinking, not necessarily exhausted here either), or asks a clarifying question
- If this review round finds nothing further and the PR is merged, Unit 8 or Unit
  9 can be chartered next against the now-accepted Unit 7 contract, unchanged by
  this rev
- If Master's own re-review or a future round finds another instance of this defect
  class elsewhere in the repo, outside this stream's touched files (organization.py,
  execution.py, the shared test file, the doc), that is a new stream's scope, not
  this chain's -- this chain's scope was the three named findings (C1, C2, provider-raw)
  plus their shared root-cause fix, nothing wider
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zeroemployeeorg/sovereign-agent
work_worktree: /Users/rodbot/code/zeroemployeeorg/sovereign-agent
branch: unit-7/workspace-lifecycle
last_head_sow_repo: 5d050b0f16f8780f06d8deae892c8aaf67ed39c9
last_head_work_repo: ae2cc84d9d0623e759af9692248d6114c805ff57
issue_first: true
ledger:
- claim: round-four-findings-reproduced-before-any-edit
  state: FINDING
  commit: sovereign-agent@8d6e10f1df30fcd37c399d22be9862b907bcab8a
  check: 'Three standalone reproduction scripts (not suite tests, run directly against
    HEAD 8d6e10f1 before any edit), adapted from the reviewer''s own probes as relayed
    in the spawn message. D2/C1 (symlinked child inside a real .sovereign-out): pre-planted
    .sovereign-out as an ordinary real directory containing report.json as a symlink
    to an external hostage file -- run_assignment returned COMPLETED, the hostage
    file''s bytes were overwritten with the provider''s real report JSON, external
    tree hash changed, receipt row present. D1/C2 (fabricated acceptance evidence):
    pre-planted .sovereign-out as a real directory containing a file already named
    as the (overridden) SOW deliverable, never written by the provider -- run_assignment
    returned COMPLETED, and _require_deliverables, called directly with the SOW''s
    deliverables overridden to name the fabricated file, ACCEPTED it (no Refusal raised).
    provider-raw sibling: pre-planted <workspace>/provider-raw as a symlink to an
    external directory -- run_assignment returned COMPLETED, external directory gained
    stdout.txt/stderr.txt/events.jsonl, external tree hash changed. All three match
    the spawn message''s account of the reviewer''s findings exactly.'
  gate: none -- reproduction scripts run directly, not suite tests; recorded here
    so a fresh Claude does not re-derive them
- claim: round-four-findings-fixed
  state: SHIPPED
  commit: sovereign-agent@ae2cc84d9d0623e759af9692248d6114c805ff57
  check: 'src/sovereign_agent/organization.py::run_assignment -- immediately after
    the existing symlinked-.sovereign-out check and after workspace.mkdir(), any
    pre-existing content at .sovereign-out (a real directory is the only shape that
    can remain there, since the check just above already refused a top-level symlink)
    is removed with shutil.rmtree and replaced with a clean, empty, real mkdir, before
    invoke_actor is ever called. shutil.rmtree unlinks a symlinked child entry without
    following it into its target, so a hostage file a symlinked child pointed at survives
    the removal untouched. src/sovereign_agent/execution.py::invoke_actor -- provider-raw
    gets the identical treatment (its own independent allocation, handling both the
    symlink-itself and real-directory-with-content shapes directly, since no upstream
    caller check covers this path). Re-ran all three reproduction scripts against
    the fixed code: D2/C1 -- hostage file bytes unchanged, external tree hash unchanged,
    run still COMPLETED normally. D1/C2 -- fabricated file did not survive the recreate,
    _require_deliverables correctly raised Refusal ("did not produce it") when asked
    to accept the (now-absent) fabricated name. provider-raw sibling -- external tree
    unchanged, provider-raw directory real (not a symlink) after the run.'
  gate: make verify
- claim: three-new-tests-added-and-falsified
  state: SHIPPED
  commit: sovereign-agent@ae2cc84d9d0623e759af9692248d6114c805ff57
  check: 'tests/test_workspace_lifecycle.py gained three tests: test_symlinked_child_inside_a_real_output_directory_cannot_be_written_through
    (C1), test_fabricated_deliverable_preplanted_in_a_real_output_directory_is_not_accepted
    (C2), test_symlinked_provider_raw_cannot_be_written_through (provider-raw sibling,
    using the persistent workspace policy so provider-raw survives reclaim to be
    inspected -- the default temporary_directory policy legitimately reclaims it,
    unrelated to this fix). Falsified: disabled both recreate blocks (organization.py''s
    `if output.exists(): shutil.rmtree(output)` guarded behind `if False and ...`,
    output.mkdir reverted to exist_ok=True; execution.py''s raw-recreate guarded the
    same way, raw.mkdir reverted to exist_ok=True), ran the three new tests alone
    -> all three failed with the exact symptom the unfixed reproduction showed (hostage
    bytes overwritten; fabricated file surviving to be accepted; external provider-raw
    tree changed). Restored from a pre-mutation backup, diff against backup -> identical
    (exit 0) for both files, re-ran the three tests alone -> passed, full workspace_lifecycle
    suite (37 tests) unaffected.'
  gate: make verify
- claim: full-gate-green-after-fix
  state: SHIPPED
  commit: sovereign-agent@ae2cc84d9d0623e759af9692248d6114c805ff57
  check: 'make verify -> ruff format check clean (66 files), ruff check clean, mypy
    clean (24 source files), pytest -q -> 228 passed, 9 deselected (up from 225 at
    the prior head 8d6e10f1 -- three new tests, zero regressions), verify_runtime_dependencies.py
    -> pydantic, verify_source_budget.py -> modules=24/40 nonblank_lines=4236/6000
    root_exports=7/30, CLI --help smoke, doctor all-providers-available, demo store
    -> ACCEPTED. Plus the four checks outside make verify''s own scope: uv lock --check
    -> Resolved 20 packages; verify_runtime_dependencies.py standalone -> pydantic;
    verify_source_budget.py standalone -> same line as above; verify_curriculum.py
    -> curriculum sound, 4 chapters, 4 exercises executed, all links resolve; git
    diff --check -> exit 0. Round three/four''s own regression probes (after-snapshot
    fault with no prior failure, KeyboardInterrupt priority over a later snapshot
    fault, symlinked workspace root/ancestor refusal) re-run explicitly via a targeted
    -k filter: 5 passed.'
  gate: make verify
- claim: docs-updated-round-four
  state: SHIPPED
  commit: sovereign-agent@ae2cc84d9d0623e759af9692248d6114c805ff57
  check: 'docs/v1-unit7-workspace-lifecycle.md: added a "Corrected by review round
    four" paragraph under Property 2''s symlink section naming C1/C2 and the fix''s
    actual mechanism (recreate fresh, not a third shape-specific check), plus an explicit
    design note stating provider_session_id is never wired through run_assignment''s
    own call to invoke_actor today (confirmed by reading the call site directly),
    so recreating fresh does not break any live resume path -- named as a scope boundary
    for a future unit, not a silent decision either way. Extended the Property 2 pytest
    -k filter to include the three new test names -- re-ran the extended filter directly:
    11 passed, 26 deselected (up from 8 passed at SOW-04), confirming the new tests
    are actually selected by it. Updated the budget table with a new row (24/40,
    4236/6000, 7/30, read from the script''s own printed output, matching make verify''s
    own run) and the headroom-remaining line (1764 nonblank lines remaining, down
    from 1832 -- arithmetic re-verified: 6000-4236=1764).'
  gate: make verify
- claim: pr-29-comment-round-four-status
  state: SHIPPED
  commit: sovereign-agent@ae2cc84d9d0623e759af9692248d6114c805ff57
  check: 'gh pr comment 29 --body-file ... -> https://github.com/zeroemployeeorg/sovereign-agent/pull/29#issuecomment-5446788406,
    structured with the reproduction results for all three cases, the fix mechanism,
    the resume-scope check, the three new test names and falsification result, the
    full gate summary, and the scope (four files touched, no Unit 8/9/12 crossed).
    PR left OPEN, not merged, per standing rule that a stream never merges its own
    PR; reviewDecision re-confirmed CHANGES_REQUESTED at the new head via `gh pr view
    --json`, pending re-review; headRefOid confirmed matching the pushed commit.'
  gate: make verify
- claim: branch-pushed-durability
  state: SHIPPED
  commit: sovereign-agent@ae2cc84d9d0623e759af9692248d6114c805ff57
  check: 'git push origin unit-7/workspace-lifecycle -> 8d6e10f..ae2cc84 unit-7/workspace-lifecycle
    -> unit-7/workspace-lifecycle. The same "This repository moved" redirect notice
    every prior rev on this branch recorded reappeared on this push too, this time
    with the redirect direction stated explicitly (naming zeroemployeeorg/sovereign-agent
    as the destination) -- checked, not merely re-recorded: `gh repo view` on both
    sovereignagents/sovereign-agent and zeroemployeeorg/sovereign-agent resolves to
    the identical owner id (O_kgDODds1mQ), confirming this is the same already-known
    rename/alias every prior rev flagged, not a new or reversed direction -- folded
    into this rev''s open_questions as a confirmation, not left as a fresh unknown.
    Landing confirmed via `git ls-remote origin refs/heads/unit-7/workspace-lifecycle`
    (SHA matches ae2cc84) and `gh pr view 29 --json headRefOid` (matches).'
  gate: make verify
open_questions:
- id: unit-7-workspaces-repo-move-notice-confirmed-alias
  text: "The 'This repository moved' redirect notice every rev on this branch has
    recorded (SOW-03, the Master handover, SOW-04, and now this rev) is confirmed,
    not merely re-observed: `gh repo view sovereignagents/sovereign-agent` and `gh
    repo view zeroemployeeorg/sovereign-agent` both resolve to the same GitHub owner
    id (O_kgDODds1mQ), meaning `sovereignagents` is a transparent alias GitHub redirects
    to the canonical `zeroemployeeorg` org -- the push and the PR both continue to
    work correctly through it, so this is informational, not a blocker. Left open
    (not resolved) because this stream still does not have the authority to decide
    whether `origin` should be repointed to the canonical URL, or whether other tooling
    (CI, other clones) needs the same update -- that is an org-config decision, not
    a code-fix one."
  status: open
- id: unit-7-workspaces-inbox-crash
  text: "Carried forward from SOW-04 (still filed there as open): `sow-lint --inbox
    unit-7-workspaces` crashed with a Python traceback on a prior session, before
    that stream did anything else. This session's own `--inbox` call, run from inside
    the corpus per the tool's own error message when run elsewhere, completed successfully
    with no crash -- so the underlying defect, if still present, is not reproduced
    this rev. Not re-litigated or closed here since this stream cannot confirm what
    fixed it (a corpus-side change, a stale reference resolving itself, or something
    else) -- named rather than silently dropped."
  status: open
---

# SOW — Unit 7: fixing the reviewer's fourth round of findings (C1, C2, provider-raw)

## What this rev is

Round four of review on PR #29, at head `8d6e10f1` (round three's B3 fix). The
reviewer's own method note across three rounds running: probe the dual of every
fix. Round three's B3 fix refused `.sovereign-out` *being* a symlink; round four's
review found the dual — `.sovereign-out` pre-planted as an ordinary *real*
directory with a hostile interior, two shapes (C1: a symlinked child that lets
the provider write through it for real; C2: a fabricated file already sitting at
the deliverable's name, accepted as evidence never actually produced) — plus the
identical defect class, independently, on the organization's other write path
(`execution.py`'s `provider-raw`).

This rev reproduces all three cases independently before any edit, fixes the root
cause (an allocation that was never actually an allocation — the method only ever
checked what was already there) rather than adding a third shape-specific symlink
check, adds three falsifiable tests, falsifies the fix by disabling and restoring
it, checks the resume-path claim by reading the code directly rather than trusting
the review's account, runs the full gate, updates the doc, and pushes to the
existing PR branch with a status comment. The PR is **not** merged.

## The defect, confirmed by independent reproduction

Read `src/sovereign_agent/organization.py::run_assignment` and
`src/sovereign_agent/execution.py::invoke_actor` before touching either. Round
three's fix added `if output.is_symlink(): raise Refusal(...)` immediately before
the provider is invoked — correct as far as it goes, but it only refuses one
hostile shape. `run_assignment` never allocates `.sovereign-out` itself as a real
directory; it only ever checks whether a pre-existing path there is a symlink,
then leaves the directory to be created by the provider's own
`mkdir(parents=True, exist_ok=True)` (`providers/scripted.py`), which never
disturbs pre-existing content. The same shape exists independently in
`execution.py`'s own `raw.mkdir(parents=True, exist_ok=True)` for `provider-raw`.

Reproduced with three standalone scripts (not suite tests), run directly against
head `8d6e10f1` before any edit, adapted from the scripts relayed in this
session's spawn message:

- **C1 (write-through via a symlinked child)**: pre-planted `.sovereign-out` as an
  ordinary real directory (passes the existing symlink check) containing
  `report.json` as a symlink to an external hostage file. `run_assignment`
  returned `COMPLETED`; the hostage file's bytes were overwritten with the real
  provider report JSON; the external tree's hash changed; a receipt row was
  present.
- **C2 (fabricated acceptance evidence)**: pre-planted `.sovereign-out` as a real
  directory containing a file already named as the (overridden) SOW deliverable,
  never written by the provider. `run_assignment` returned `COMPLETED`;
  `_require_deliverables`, called directly with the SOW's deliverables list
  overridden to name the fabricated file, **accepted** it — no `Refusal` raised.
- **`provider-raw` sibling**: pre-planted `<workspace>/provider-raw` as a symlink
  to an external directory. `run_assignment` returned `COMPLETED`; the external
  directory gained `stdout.txt`, `stderr.txt`, `events.jsonl`; the external tree's
  hash changed.

All three matched the spawn message's account exactly.

## The fix

Not a third `is_symlink()` refusal — the actual allocation the existing code
comment already claimed but never performed. `src/sovereign_agent/
organization.py::run_assignment`, immediately after the existing symlink check
and after `workspace.mkdir()` (the output child lives inside the workspace root,
so the root must exist first):

```python
if output.exists():
    shutil.rmtree(output)
output.mkdir(parents=True, exist_ok=False)
```

Because the symlink check just above already refused a top-level symlink at
`.sovereign-out`, only "real directory" or "nothing" can remain by this point —
`output.exists()` alone is a complete test. `shutil.rmtree` unlinks a symlinked
*child* entry without following it into its target, so a hostage file a symlinked
child pointed at is never touched by the removal itself. The `mkdir` that follows
creates a fresh, empty, real directory with no pre-existing content of any kind —
closing C1 and C2 in one move, regardless of which hostile interior shape was
planted, rather than growing a list of shape-specific refusals.

`src/sovereign_agent/execution.py::invoke_actor` gets the identical treatment for
`provider-raw`, its own independent allocation that no caller-side check covers:

```python
if raw.is_symlink():
    raw.unlink()
elif raw.exists():
    shutil.rmtree(raw)
raw.mkdir(parents=True, exist_ok=False)
```

`provider-raw` has no upstream symlink check of its own (unlike `.sovereign-out`,
which `run_assignment` already refuses as a top-level symlink before this
function ever runs), so this recreate block handles the symlink-itself shape
directly rather than relying on a caller's guard.

Re-ran all three reproduction scripts against the fixed code: C1 — hostage bytes
unchanged, external hash unchanged, run still `COMPLETED` normally (this fix must
not turn ordinary success into a refusal, and it does not). C2 — the fabricated
file did not survive the recreate, so asking `_require_deliverables` to accept it
correctly raised `Refusal` ("did not produce it") — an honest failure, not a
crash, and not a false accept. `provider-raw` sibling — external tree unchanged,
`provider-raw` is a real directory (not a symlink) after the run.

## Design note on resume (checked, not assumed)

The spawn message's account said `run_assignment` never currently wires
`provider_session_id` through to `invoke_actor`. Verified directly by reading the
call site (`organization.py`, the one call to `invoke_actor` inside
`run_assignment`): `invoke_actor(worker, sow, workspace, output,
assignment_id=assignment.id)` — no fifth positional or keyword argument, so
`provider_session_id` defaults to `None` on every call this method ever makes.
Confirmed the account was accurate rather than building on it unchecked.
Recreating `.sovereign-out` fresh on every call therefore does not break any live
resume path today, because there is not one. Documented explicitly in
`docs/v1-unit7-workspace-lifecycle.md` as a scope boundary for whichever future
unit wires a real resume contract through `run_assignment` — this fix does not
attempt to guess at an unbuilt contract's shape.

## Falsification

Backed up both changed source files before mutating. Disabled the recreate in
`organization.py` (`if False and output.exists(): shutil.rmtree(output)`,
`output.mkdir(..., exist_ok=True)` restored) and in `execution.py` (same `if
False and ...` guard on both branches, `raw.mkdir(..., exist_ok=True)` restored).
Ran the three new tests alone: all three failed, each with the exact symptom the
unfixed reproduction showed (hostage bytes overwritten; the fabricated file
surviving and being accepted; the external `provider-raw` tree changing).
Restored both files from the pre-mutation backups, confirmed byte-identical via
`diff` (exit 0 on both), re-ran the three tests alone: passed. Full
`workspace_lifecycle` suite (37 tests) and the whole project's `make verify` gate
both re-run clean after restoration (see ledger).

## Discipline held from prior revs, carried forward here

- Reproduced against real code before any edit — same discipline every prior rev
  on this branch held.
- Checked the spawn message's factual claims against the code directly rather
  than trusting them (the `provider_session_id` wiring claim; the redirect-notice
  direction) — one came back confirmed accurate on direct inspection, the other
  came back confirmed as the same known alias rather than a new discrepancy;
  neither required stopping and reporting a mistaken premise.
- Falsified the fix in both changed files (disable, confirm the three new tests
  fail with the same failure shape the unfixed reproduction showed; restore,
  diff-confirm identical, confirm passing) rather than trusting a passing test
  after the edit proves the edit did anything.
- A count stated as a number is backed by a shown command's actual output
  (`228 passed, 9 deselected`, `modules=24/40 nonblank_lines=4236/6000
  root_exports=7/30`, `11 passed, 26 deselected` for the extended filter — all
  copy-pasted from real runs, not estimated).
- Did not merge PR #29. Did not touch `origin/main` on either repo. This SOW
  lives on its own corpus branch (`unit-7-workspaces/sow-05-round-four-fix`),
  opened as a PR against the corpus repo's `main` for Master to merge — direct
  push to corpus `main` is denied, same as SOW-04's own precedent (corpus PR #74).

## Resume pointer

If PR #29 comes back with a further finding, the next stream session should
start by reading this SOW's `ledger` and the PR's own review log (`gh api
repos/zeroemployeeorg/sovereign-agent/pulls/29/reviews`) directly — not by
trusting a pasted summary — the same way this rev started by reading SOW-04, the
review body (id `5046410468`), and the actual code before writing anything.

## Channel audit

All decisions this session are filed in this SOW; none were made only in chat. No
`status: RULING-REQUESTED` was needed — the reviewer's bar (relayed accurately in
the spawn message and independently verified against the review body and the
code) left only implementation choices to this stream's judgment (fixing
`provider-raw` rather than labeling it out of scope; the exact recreate
mechanism), recorded and justified above and in the code comments themselves, not
escalated.
