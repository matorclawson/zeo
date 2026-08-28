---
sow: unit-7-workspaces
n: 4
rev: a
schema_rev: 17
project: sovereign-agent
incarnation: ef254107
created: '2026-08-27'
updated: '2026-08-27'
supersedes: 3
status: SHIPPED
lifecycle: DECISION-RECORD
requested_by: "Master handover unit-7-workspaces-SOW-04-master-handover.md (a
  genre: master-handover document, not this chain's own genre: sow n:4 -- its
  'Immediate next actions' item 4 routes B3 to a zeo-stream agent scoped to
  this finding and its likely siblings), citing GitHub PR 29 review id
  5045822687 (Sparring, CHANGES_REQUESTED at head 92582ff6) as the governing
  report, independently reproduced by Master before routing and reproduced a
  second time by this stream before any edit, per this project's standing
  reproduce-first discipline"
done_when: "finding B3 (a pre-planted symlink at <workspace>/.sovereign-out
  lets the provider write through it and lets _require_deliverables accept
  evidence from outside the workspace boundary) is reproduced against the
  real run_assignment before any edit, fixed at allocation time (before
  invoke_actor is ever called, no terminal success committed), covered by a
  new falsifiable test, re-falsified by disabling the fix and confirming the
  new test fails then restoring and confirming it passes, a sweep of the
  rest of src/sovereign_agent/ finds no sibling instance of the same defect
  class left unaddressed, the full gate is green on the branch HEAD with no
  reduced test count, docs/v1-unit7-workspace-lifecycle.md reflects the fix,
  and PR 29 carries a finding-status comment"
restaufwand: 0
next_three_acts:
- Master or the operator reviews the pushed fix (commit 8d6e10f) on PR 29
  and either merges, requests further changes (a finding B4, the dual of
  B3, is not ruled out -- the reviewer's own method note says the set is
  finite and shrinking, not necessarily exhausted at three), or asks a
  clarifying question
- If a review round four finds nothing further and the PR is merged, Unit 8
  or Unit 9 can be chartered next against the now-accepted Unit 7 contract,
  unchanged by this rev
- If Master's own re-review or a future round finds another instance of
  this defect class elsewhere in the repo, outside this stream's touched
  files (organization.py, its test file, its doc), that is a new stream's
  scope, not this chain's -- this chain's scope was the one named finding
  (B3) plus a bounded sweep for siblings that found none, nothing wider
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zeroemployeeorg/sovereign-agent
work_worktree: /Users/rodbot/code/zeroemployeeorg/sovereign-agent
branch: unit-7/workspace-lifecycle
last_head_sow_repo: 56f7c907e2271363787900db0ac41b3ae93dd9d2
last_head_work_repo: 8d6e10f1df30fcd37c399d22be9862b907bcab8a
issue_first: true
ledger:
- claim: finding-b3-reproduced-before-any-edit
  state: FINDING
  commit: sovereign-agent@8d6e10f1df30fcd37c399d22be9862b907bcab8a
  check: 'Standalone reproduction script (not a suite test, run directly against
    HEAD 92582ff6 before any edit): allocated the workspace LEAF as a real directory
    (so the existing ancestor-walk check from finding B does not fire), pre-planted
    `.sovereign-out` as a symlink to an external tmp directory, called run_assignment
    with invoke_actor spied/counted. Result: run_assignment returned COMPLETED,
    invoked count 1, external tree gained messages/, report.json, artifacts.json
    (hash changed), receipt row present. Second half: safe_join(output, "planted_deliverable.txt")
    against a file planted directly in the external directory (never touched by
    the run) resolved to that external path and reported is_file() True, outside
    the workspace -- confirmed exactly as the reviewer described, both halves
    (write-through and accept-through).'
  gate: none -- a reproduction script run directly, not a test in the suite; recorded
    here so a fresh Claude does not re-derive it
- claim: sweep-for-sibling-instances-found-none
  state: FINDING
  commit: sovereign-agent@8d6e10f1df30fcd37c399d22be9862b907bcab8a
  check: 'Master''s handover asked this stream to sweep for the same defect class
    (a governed-path join that does not verify no component became a symlink between
    allocation and use) beyond B3 itself. Delegated a read-only research sweep of
    the whole src/sovereign_agent/ tree: only one other call site of safe_join
    exists (_require_deliverables itself, the accept-through half of B3, not an
    independent instance); execution.py''s own path joins (provider-raw, report.json)
    all operate on workspace/output values already verified real by run_assignment''s
    checks before invoke_actor runs; provider adapters (claude/codex/cursor/scripted)
    take workspace/output as opaque values, no independent joining; files.py''s atomic_write
    is called only with server-generated ids (new_id()), never governed-but-freeform
    strings like a deliverable name. No sibling instance found and left unaddressed.'
  gate: none -- research sweep, not a runnable check; the absence of a finding is
    the claim, recorded so a fresh Claude does not re-sweep from scratch
- claim: finding-b3-fixed
  state: SHIPPED
  commit: sovereign-agent@8d6e10f1df30fcd37c399d22be9862b907bcab8a
  check: 'src/sovereign_agent/organization.py::run_assignment -- a new check runs
    immediately after the existing ancestor-walk check (before the SOW or assignment
    state is touched, before the workspace directory is created, before invoke_actor
    is ever called): `output = workspace / ".sovereign-out"`, `if output.is_symlink():
    raise Refusal(..., category="symlinked_output_directory")`. New category, distinct
    from symlinked_workspace_root, because it guards a different path component
    (a child of the workspace, not a root or ancestor) that the ancestor walk cannot
    see -- justified in the code''s own comment. Re-ran the reproduction script
    against the fixed code: Refusal raised (symlinked_output_directory), invoked
    count 0, assignment.state CREATED, no receipt row, external tree byte-for-byte
    unchanged before/after.'
  gate: make verify
- claim: new-test-added-and-falsified
  state: SHIPPED
  commit: sovereign-agent@8d6e10f1df30fcd37c399d22be9862b907bcab8a
  check: 'tests/test_workspace_lifecycle.py::test_symlinked_output_directory_refused_before_the_provider_ever_runs
    added, same spy/counter + byte-for-byte external-tree-hash pattern as the two
    existing finding-B tests, allocating the workspace leaf as a real directory
    (isolating the output-child gap from the already-fixed ancestor-walk case) and
    pre-planting .sovereign-out as the symlink. Falsified: disabled the new check
    (`if False and output.is_symlink()`), ran the new test alone -> failed with
    "DID NOT RAISE Refusal", the same failure shape the unfixed reproduction showed.
    Restored from a pre-mutation backup, `diff` against the backup -> identical
    (exit 0), re-ran the new test alone -> passed, full workspace_lifecycle suite
    unaffected.'
  gate: make verify
- claim: full-gate-green-after-fix
  state: SHIPPED
  commit: sovereign-agent@8d6e10f1df30fcd37c399d22be9862b907bcab8a
  check: 'make verify -> ruff format check clean (66 files), ruff check clean, mypy
    clean (24 source files), pytest -q -> 225 passed, 9 deselected (up from 224
    at the prior head 92582ff6 -- one new test, zero regressions), verify_runtime_dependencies.py
    -> pydantic, verify_source_budget.py -> modules=24/40 nonblank_lines=4168/6000
    root_exports=7/30, CLI --help smoke, doctor all-providers-available, demo store
    -> ACCEPTED. Plus the four checks outside make verify''s own scope: uv lock
    --check -> Resolved 20 packages; verify_runtime_dependencies.py standalone ->
    pydantic; verify_source_budget.py standalone -> same line as above; verify_curriculum.py
    -> curriculum sound, 4 chapters, 4 exercises executed, all links resolve; git
    diff --check -> exit 0.'
  gate: make verify
- claim: docs-updated-finding-b3
  state: SHIPPED
  commit: sovereign-agent@8d6e10f1df30fcd37c399d22be9862b907bcab8a
  check: 'docs/v1-unit7-workspace-lifecycle.md: added a "Corrected by review round
    three, second finding" (B3) paragraph under Property 2''s symlink-root section,
    naming the reviewer''s own dual-probing framing explicitly. Extended the Property
    2 pytest -k filter to include the new test name -- re-ran the extended filter
    directly: 8 passed, 26 deselected, confirming the new test is actually selected
    by it. Updated the budget table with a new row (24/40, 4168/6000, 7/30, read
    from the script''s own printed output, matching make verify''s own run) and
    the headroom-remaining line (1832 nonblank lines remaining, down from 1866 --
    arithmetic re-verified: 6000-4168=1832).'
  gate: make verify
- claim: pr-29-comment-b3-status
  state: SHIPPED
  commit: sovereign-agent@8d6e10f1df30fcd37c399d22be9862b907bcab8a
  check: 'gh pr comment 29 --body ... -> https://github.com/zeroemployeeorg/sovereign-agent/pull/29#issuecomment-5446117005,
    structured with the reproduction output verbatim, the fix description, the
    after-fix reproduction output, the new test name, the falsification output
    (disabled/failed, restored/passed), the full gate summary, and the sweep-for-siblings
    result. Named the scope explicitly (three files touched, no Unit 8/9/12 crossed).
    PR left OPEN, not merged, per standing rule that a stream never merges its own
    PR; reviewDecision re-confirmed CHANGES_REQUESTED at the new head via `gh pr
    view --json`, pending re-review.'
  gate: make verify
- claim: branch-pushed-durability
  state: SHIPPED
  commit: sovereign-agent@8d6e10f1df30fcd37c399d22be9862b907bcab8a
  check: 'git push origin unit-7/workspace-lifecycle -> 92582ff..8d6e10f unit-7/workspace-lifecycle
    -> unit-7/workspace-lifecycle. The same "This repository moved" redirect notice
    SOW-03 and the Master handover both already recorded reappeared on this push
    too; not acted on here either, for the same reason the handover gave (this stream
    has no authority to confirm an org rename or decide what else needs updating
    on the strength of one redirect notice) -- confirmed the push actually landed
    via `git ls-remote origin refs/heads/unit-7/workspace-lifecycle` (SHA matches)
    and `gh pr view 29 --json headRefOid` (matches), not by trusting the push command''s
    own exit code alone.'
  gate: make verify
open_questions:
- id: unit-7-workspaces-inbox-crash
  text: "`sow-lint --inbox unit-7-workspaces` crashed with a Python traceback
    (FileNotFoundError on /Users/rodbot/code/zeroemployeeorg/org/ruling/RULING-392-engine-control-service-boundary.md)
    before this stream did anything else this session. `--locate` succeeded and
    was used instead to confirm identity/next-n, and the Master handover document
    (read directly since --inbox could not be used) supplied the equivalent context
    an inbox check would have surfaced. This stream does not have the authority
    to fix the tool itself or confirm whether RULING-392 is a real ruling missing
    from disk, a stale reference in some other file's frontmatter, or a corpus-sync
    gap -- named here rather than silently routing around it or guessing at a fix."
  status: open
- id: unit-7-workspaces-repo-move-notice-recurred
  text: "Same open question the prior rev (SOW-03) and the Master handover both
    already named: `git push origin unit-7/workspace-lifecycle` on the work repo
    prints a 'This repository moved' redirect notice (zeroemployeeorg -> sovereignagents)
    every time, and pushed successfully again this rev. Not re-litigated here --
    carrying the same open status forward rather than either re-deciding it or
    silently dropping it, since this stream still has no visibility into whether
    it is a settled, in-progress, or stalled org rename."
  status: open
---

# SOW — Unit 7: fixing the reviewer's third finding (B3) on PR 29

## What this rev is

Round three of review on PR #29 filed two things at head `92582ff6`: confirmation
that the round-two findings (A and B) held under the reviewer's own re-probe, and
one new finding, B3, found by the reviewer's stated method — "probe the dual of
every fix: same mechanism, opposite position." Finding B (round three's first
finding, already fixed at `92582ff6`) guarded the workspace root and its ancestors
against a pre-planted symlink. B3 is the dual: `.sovereign-out`, the
organization-allocated *output child* living one level *inside* the workspace,
was never checked at all.

This rev reproduces B3 independently before any edit, fixes it at allocation time
in `run_assignment` (the same fail-closed shape and placement as the existing
ancestor-walk check just above it), adds a falsifiable test, falsifies the fix
by disabling and restoring it, sweeps the rest of the package for sibling
instances of the same defect class (Master's handover explicitly asked for this,
not just the one named finding), updates the docs, runs the full gate, and pushes
to the existing PR branch with a status comment. The PR is **not** merged — that
decision belongs to whichever seats re-review at the new head, not to this stream.

## The defect, confirmed by independent reproduction

`run_assignment`'s existing ancestor-walk check (added for finding B, ~line
296–316) walks from `workspace` up through its ancestors, refusing if any is a
symlink. It stops (correctly) at `self.root`. But it never looks *down* — at
`.sovereign-out`, the child directory the method itself allocates as `output =
workspace / ".sovereign-out"` a few lines later and hands straight to
`invoke_actor`.

Reproduction (standalone script, not a suite test, matching this project's own
pattern of a scratch reproduction recorded in the ledger rather than committed):
allocated `workspace` itself as an ordinary real directory (so the ancestor walk
does not fire), pre-planted `.sovereign-out` as a symlink to an external
directory, called `run_assignment` with `invoke_actor` spied and counted.

Result against the unfixed code (`92582ff6`): `run_assignment` returned
`COMPLETED`, `invoke_actor` was called once, and the provider's real report and
artifact files (`messages/`, `report.json`, `artifacts.json`) landed in the
external directory — a byte-for-byte tree hash before/after confirmed real
writes, not just new top-level names. Separately: `_require_deliverables`
reconstructs the identical `.sovereign-out` path independently (it does not
reuse the `output` value from `run_assignment`) and joins onto it with
`safe_join`, which resolves both root and candidate via `Path.resolve()` —
following the symlink transparently. Planting a file directly in the external
directory (never touched by the run at all) and calling `safe_join(output,
"planted_deliverable.txt")` resolved to that external path and reported
`is_file() == True`, outside the workspace boundary entirely — a deliverable the
run never produced, accepted as proof it did.

Both halves — write-through (the provider writing real files through the link)
and accept-through (`_require_deliverables` trusting evidence from outside the
boundary) — reproduced exactly as the reviewer's review body (GitHub review id
5045822687) described.

## The fix

`src/sovereign_agent/organization.py::run_assignment`, immediately after the
existing ancestor-walk `Refusal` block (before the SOW or assignment state is
touched, before `workspace.mkdir()` runs, before `invoke_actor` is ever called):

```python
output = workspace / ".sovereign-out"
if output.is_symlink():
    raise Refusal(
        f"Workspace output path {str(output)!r} is a symlink.",
        ...,
        category="symlinked_output_directory",
    )
```

A new `Refusal` category (`symlinked_output_directory`), not a reuse of
`symlinked_workspace_root` — the code comment justifies this: it is a distinct
path component (a child of the workspace, not the root or an ancestor of it)
that the ancestor walk structurally cannot see, and a caller inspecting the
category may want to distinguish which boundary shape was violated. The
reviewer's stated bar left this choice to the fix, asking only that it be
justified — it is, in the comment directly above the new check.

The reviewer's bar also allowed (but did not require) hardening `safe_join`
itself as defense in depth. This rev did not add that hardening: the
allocation-time refusal in `run_assignment` means `_require_deliverables` never
runs against a symlinked `.sovereign-out` on the real `run_assignment` path at
all (the assignment never reaches a state where deliverables would be checked),
so the primary fix alone satisfies the reviewer's own stated bar
("Extend the allocation-time verification... If the fix instead chooses to make
`safe_join` refuse a symlinked root, that is defense in depth, not a substitute
for refusing at allocation" — the substitute was not chosen; the required fix
was). Leaving `safe_join` unchanged also matches the existing pattern:
`reclaim_workspace`'s own symlink guard was left in place unchanged as defense
in depth after finding B's fix, for exactly the same reason (some other, direct
caller might still reach it).

## Sweep for sibling instances (Master's handover, "Immediate next actions" item 4)

Master's handover did not scope this stream narrowly to B3 alone — it explicitly
asked for a sweep: "any other governed-path join that doesn't verify no path
component became a symlink between allocation and use." Delegated a read-only
research pass over the whole `src/sovereign_agent/` tree. Findings: `safe_join`
has exactly one call site (`_require_deliverables`, the accept-through half of
B3 itself, not an independent instance); `execution.py`'s own path
constructions (`provider-raw`, `report.json`) all operate on `workspace`/
`output` values that are, by the time `invoke_actor` runs, already verified
real by the two checks in `run_assignment`; the four provider adapters treat
`workspace`/`output` as opaque values with no independent joining; `files.py`'s
`atomic_write` is only ever called with server-generated ids (`new_id()`), never
a governed-but-freeform string shaped like a deliverable name. No sibling
instance was found and left unaddressed. This does not foreclose a finding B4 —
the reviewer's own method note says the set is finite and shrinking, not
necessarily exhausted at three — but this rev's own bounded sweep found nothing
further within its own scope.

## Falsification

Disabled the new check by forcing its condition to `False`, ran the new test
alone: failed with `DID NOT RAISE Refusal`, the identical failure shape the
pre-fix standalone reproduction showed. Restored the file from a pre-mutation
backup, confirmed byte-identical via `diff` (exit 0), re-ran the test alone:
passed. Full `workspace_lifecycle` suite and the whole project's `make verify`
gate both re-run clean after restoration (see ledger).

## Discipline held from prior revs, carried forward here

- Reproduced against real code before any edit (not from reading the review
  body and trusting it) — same discipline SOW-02 and SOW-03 both held.
- Falsified the fix (disable, confirm the specific new test fails with the same
  failure shape the unfixed reproduction showed; restore, diff-confirm
  identical, confirm it passes) rather than trusting that a passing test after
  the edit proves the edit did anything.
- A count stated as a number is backed by a shown command's actual output
  (`225 passed, 9 deselected`, `modules=24/40 nonblank_lines=4168/6000
  root_exports=7/30`, both copy-pasted from `make verify`'s real run, not
  estimated) — the Master handover's own stated lesson from this project's
  two prior miscounts.
- Did not merge PR #29. Did not touch `origin/main` on either repo. The corpus
  repo's `main` push question (raised in the Master handover) is outside this
  stream's scope entirely — this SOW lives on the corpus repo's own working
  tree exactly as SOW-03 and SOW-04 (the master-handover) did, and this
  stream neither attempted nor was asked to land it.

## Resume pointer

If PR #29 comes back with a further finding (B4 or otherwise), the next stream
session should start by reading this SOW's `ledger` and the PR's own review log
(`gh api repos/zeroemployeeorg/sovereign-agent/pulls/29/reviews`) directly —
not by trusting a pasted summary — the same way this rev started by reading
SOW-03, the Master handover, and the actual GitHub review body before writing
any code.

## Channel audit

All decisions and any ruling-requests this session are filed in this SOW; none
were made only in chat. No `status: RULING-REQUESTED` was needed this rev — the
reviewer's bar was unambiguous and left only an implementation choice
(the new `Refusal` category name) to this stream's judgment, which is recorded
and justified above and in the code comment itself, not escalated.
