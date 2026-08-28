---
sow: unit-7-workspaces
n: 7
rev: a
schema_rev: 17
project: sovereign-agent
incarnation: 8c2e41ab
created: '2026-08-28'
updated: '2026-08-28'
supersedes: 6
status: SHIPPED
lifecycle: DECISION-RECORD
requested_by: "Master handover, this session's spawn message, citing GitHub PR 29
  review id 5046847904 (Sparring/profrod-ai, CHANGES_REQUESTED at head
  ae2cc84d9d0623e759af9692248d6114c805ff57) as the governing report -- this
  stream independently verified the review's authenticity (profrod-ai, write
  access, real GitHub identity, submitted_at newest on record) and its full
  text against the live GitHub API before treating any of its content as
  binding, per the discipline SOW-06 (the immediately prior rev on this
  chain) established after a prior round's spawn message turned out to
  relay unattributed, unauthenticated content"
done_when: "review 5046847904's single finding (E1: organization.py's
  recreate-closing comment claims output.exists() alone is a complete test,
  which is provably false for a plain-file .sovereign-out) is reproduced
  against the real code before any edit, in both places the same defect
  shape occurs (.sovereign-out and provider-raw); fixed per the reviewer's
  own preferred resolution (refuse the shape explicitly, option 1) rather
  than only correcting the comment; covered by two new falsifiable tests;
  falsified by disabling the fix in both files and confirming both tests
  fail with the unfixed NotADirectoryError symptom, then restored and
  reconfirmed green; the full gate is green on the branch HEAD with no
  reduced test count; docs/v1-unit7-workspace-lifecycle.md reflects the fix;
  and PR 29 carries a status comment requesting re-review at the new head"
restaufwand: 0
next_three_acts:
- Master or the operator reviews the pushed fix (commit 774aa2b) on PR 29
  and either co-signs -- the reviewer's own words were that this round
  needed no new probe classes, diff review plus gate plus one
  falsification was enough -- requests further changes, or asks a
  clarifying question
- If review 5046847904 is the last finding in this chain and the PR is
  merged, Unit 8 or Unit 9 can be chartered next against the now-accepted
  Unit 7 contract, unchanged by this rev
- If a future round finds another instance of this same defect class
  (a non-symlink, non-directory shape at some other organization-allocated
  path this stream's two touched files did not cover), that is a new
  stream's scope, not this chain's -- this chain's scope was exactly the
  two named occurrences (.sovereign-out, provider-raw) plus their shared fix
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zeroemployeeorg/sovereign-agent
work_worktree: /Users/rodbot/code/zeroemployeeorg/sovereign-agent
branch: unit-7/workspace-lifecycle
last_head_sow_repo: d6d50a91a83c5b3762509776cd10f0b127592190
last_head_work_repo: 774aa2b0d3fd4d6ff021aae33ada1b82c8cd4c91
issue_first: true
ledger:
- claim: review-5046847904-authenticity-verified-before-any-content-treated-as-binding
  state: FINDING
  commit: sovereign-agent@ae2cc84d9d0623e759af9692248d6114c805ff57
  check: 'Per SOW-06''s standing discipline on this chain (a prior round''s
    spawn message relayed unattributed content that turned out to
    contradict the authenticated record), this rev did not treat the
    spawn message''s own paraphrase as sufficient. Ran `gh api
    repos/zeroemployeeorg/sovereign-agent/pulls/29/reviews/5046847904`
    directly: id 5046847904, user profrod-ai, state CHANGES_REQUESTED,
    commit_id ae2cc84d9d0623e759af9692248d6114c805ff57 (matching the
    branch head this session started at), submitted_at
    2026-08-28T00:40:46Z. Cross-checked profrod-ai''s collaborator
    permission (`gh api repos/.../collaborators/profrod-ai/permission`
    -> "write") and listed every review and every issue comment on PR 29
    sorted by timestamp -- 5046847904 is the newest review on record, and
    no comment newer than it exists. Read the review''s full body via the
    API (not the spawn message''s paraphrase) and confirmed the spawn
    message''s quotes matched the live text verbatim, including the exact
    comment excerpt, both reproduction accounts, and the two-option bar
    for re-approval.'
  gate: none -- a GitHub API read, verified live against the real PR
- claim: e1-reproduced-independently-before-any-edit-both-occurrences
  state: FINDING
  commit: sovereign-agent@ae2cc84d9d0623e759af9692248d6114c805ff57
  check: 'Two standalone reproduction scripts (not suite tests), run
    directly against head ae2cc84d before any edit. Case 1 (.sovereign-out
    as a plain file): pre-planted .sovereign-out as an ordinary file (not
    a symlink, not a directory) before run_assignment. Result: raw
    NotADirectoryError propagated out of run_assignment uncaught (the
    recreate happens at organization.py before the try/except block
    starts, confirmed by reading the line numbers directly -- the guard
    is at roughly line 350-391, the try: is at line 402); assignment
    state stayed CREATED; the SOW row in the DB stayed ASSIGNED (read
    directly via SQL, not inferred); no receipt row was written (row is
    None). Case 2 (provider-raw as a plain file, execution.py): same
    NotADirectoryError, but caught -- invoke_actor''s call site is INSIDE
    run_assignment''s try block (confirmed by reading the line numbers:
    the call to invoke_actor is at line 416, inside try: at 402), so
    except Exception caught it, wrote a failed receipt (status=failed,
    failure_category=internal_error, confirmed by reading the actual
    field name in write_failed_receipt -- the review and spawn message
    both used the informal word "category" but the real Receipt field is
    failure_category), persisted assignment.state=FAILED to the DB, and
    then re-raised the same exception to the caller per run_assignment''s
    own `if failure is not None: raise failure` at its tail (confirmed by
    reading that code path directly, not assumed). Both results matched
    the review''s account exactly.'
  gate: none -- reproduction scripts run directly against real code, not
    suite tests; recorded here so a fresh Claude does not re-derive them
- claim: e1-fixed-option-1-refuse-the-shape-in-both-files
  state: SHIPPED
  commit: sovereign-agent@774aa2b0d3fd4d6ff021aae33ada1b82c8cd4c91
  check: 'Picked the reviewer''s own preferred resolution (option 1) over
    the one-sentence comment-only fix (option 2), reasoning stated in the
    commit message: this tree is explicitly educational material and a
    named Refusal teaches more than a rewritten comment, matching the
    reviewer''s own stated preference. organization.py::run_assignment
    gained a second, independent guard immediately after the existing
    is_symlink() check: `elif output.exists() and not output.is_dir():
    raise Refusal(..., category="non_directory_output_path")`. Given its
    own category rather than folded into symlinked_output_directory,
    reasoned in the code comment: different shape (most likely leftover
    state from a crash, not necessarily adversarial), different fix
    ("remove the file"), so the category should say which applies.
    execution.py::invoke_actor got the identical treatment on
    provider-raw for consistency (`elif raw.exists() and not
    raw.is_dir(): raise Refusal(..., category="non_directory_output_path")`),
    per the review''s explicit request even though that occurrence was
    already honest before the fix -- verified the Refusal there is still
    caught by the same except Exception handler in run_assignment (traced
    the call chain directly), so the assignment still fails exactly as
    before; only the receipt''s failure_category improves from the
    generic internal_error to the specific name (verified by re-running
    the case-2 reproduction script against the fixed code: receipt
    status=failed, failure_category=non_directory_output_path). The
    closing comment above the recreate (organization.py, formerly at
    roughly line 388-393) was corrected to describe what actually makes
    output.exists() a complete test now -- both checks have turned away
    every non-directory shape by the time that line runs -- rather than
    merely re-asserting the old, disproven claim with different words.
    Re-ran both reproduction scripts against the fixed code: case 1 now
    raises a named Refusal (category non_directory_output_path) before
    the provider ever runs, assignment stays CREATED, no receipt; case 2
    now raises the same named Refusal, caught inside run_assignment,
    FAILED, receipt written with the specific category.'
  gate: none -- described above; full suite gate recorded separately below
- claim: two-new-tests-added-and-falsified
  state: SHIPPED
  commit: sovereign-agent@774aa2b0d3fd4d6ff021aae33ada1b82c8cd4c91
  check: 'tests/test_workspace_lifecycle.py gained two tests,
    in the style of the existing symlink/hostile-content tests in the
    same file: test_non_directory_output_path_is_refused_before_the_provider_ever_runs
    (asserts Refusal with category non_directory_output_path, invoke_actor
    never called via a counting spy, assignment stays CREATED, no receipt
    row, the pre-planted file itself untouched -- same shape of proof as
    test_symlinked_output_directory_refused_before_the_provider_ever_runs
    immediately above it in the file) and
    test_non_directory_provider_raw_is_refused_with_a_named_category
    (uses the persistent workspace policy so provider-raw survives
    reclaim to be inspected, same reasoning as
    test_symlinked_provider_raw_cannot_be_written_through; asserts
    run_assignment raises the Refusal to its own caller -- confirmed this
    is correct, expected behavior, not a test bug, by reading
    run_assignment''s own re-raise logic first -- then checks the
    persisted state is FAILED and the receipt''s failure_category is the
    new specific name, not the old generic internal_error). Falsified:
    backed up both fixed files, removed the new elif branch from each via
    a scripted regex edit (verified the removal actually took effect by
    grepping for the category string before re-running), ran each new
    test alone against its respective falsified file -> both failed with
    the exact NotADirectoryError symptom the unfixed reproduction showed
    (not a generic AssertionError -- the real, unguarded exception
    surfacing, confirmed by reading the failure traceback). Restored both
    files from the saved fixed copies, grepped to confirm the category
    string was back, re-ran both tests alone -> both passed.'
  gate: pytest -q tests/test_workspace_lifecycle.py -k "non_directory"
- claim: full-gate-green-after-fix
  state: SHIPPED
  commit: sovereign-agent@774aa2b0d3fd4d6ff021aae33ada1b82c8cd4c91
  check: 'Full pytest run (.venv/bin/python -m pytest -q), exit code
    confirmed 0 separately (not inferred from the summary line): 230
    passed, 9 deselected -- up from 228 at ae2cc84d, two new tests, zero
    regressions. ruff check on both touched source files: All checks
    passed. mypy on both touched source files: Success, no issues found
    in 2 source files. Beyond the suite itself: uv lock --check ->
    Resolved 20 packages (no drift); verify_source_budget.py ->
    modules=24/40 nonblank_lines=4307/6000 root_exports=7/30 (up from
    4236 at ae2cc84d, well inside the 6000 budget); verify_curriculum.py
    -> curriculum sound, 4 chapters, 4 exercises executed, all links
    resolve; verify_runtime_dependencies.py -> pydantic, exit 0
    (confirmed separately, not assumed from stdout alone); git diff
    --check -> exit 0, no whitespace errors.'
  gate: python -m pytest -q (full suite)
- claim: docs-updated-round-five
  state: SHIPPED
  commit: sovereign-agent@774aa2b0d3fd4d6ff021aae33ada1b82c8cd4c91
  check: 'docs/v1-unit7-workspace-lifecycle.md: added a "Corrected by
    review round five" paragraph immediately after round four''s own
    paragraph and before the Property 2 heading, naming E1, both
    reproduction results, the chosen resolution and why, the fix
    mechanism in both files, and the falsification result -- same
    structure and level of detail as every prior round''s paragraph in
    this doc. Extended the Property 2 pytest -k filter to include both
    new test-name fragments (non_directory_output_path,
    non_directory_provider_raw) and its lead-in comment naming round
    five''s finding. Re-ran the extended filter directly to confirm it
    actually selects the new tests, not merely appended text: 13 passed,
    26 deselected (up from 11 passed at round four''s filter). Updated
    the budget table with a new row (24/40, 4307/6000, 7/30, read from
    the script''s own printed output, matching the full gate''s own
    figures exactly).'
  gate: python -m pytest -q tests/test_workspace_lifecycle.py -k "<extended Property 2 filter>"
- claim: pr-29-comment-round-five-status
  state: SHIPPED
  commit: sovereign-agent@774aa2b0d3fd4d6ff021aae33ada1b82c8cd4c91
  check: 'gh pr comment 29 --body-file ... ->
    https://github.com/zeroemployeeorg/sovereign-agent/pull/29#issuecomment-5447000779,
    structured with the reproduction results for both cases, the chosen
    resolution and reasoning, the two new test names and falsification
    result, the full gate summary, and an explicit reference to review
    5046847904 by id and a request for re-review at the new head. PR left
    OPEN, not merged, per standing rule that a stream never merges its
    own PR -- reviewDecision re-confirmed CHANGES_REQUESTED at the new
    head via `gh pr view --json` after the push; headRefOid confirmed
    matching the pushed commit (774aa2b0d3fd4d6ff021aae33ada1b82c8cd4c91).'
  gate: none -- gh pr view --json headRefOid,reviewDecision confirms the live state
- claim: branch-pushed-durability
  state: SHIPPED
  commit: sovereign-agent@774aa2b0d3fd4d6ff021aae33ada1b82c8cd4c91
  check: 'git push origin unit-7/workspace-lifecycle -> ae2cc84..774aa2b
    unit-7/workspace-lifecycle -> unit-7/workspace-lifecycle. The same
    "This repository moved" redirect notice every prior rev on this
    branch recorded (confirmed as a known, benign alias as of SOW-05, not
    re-litigated here) reappeared again on this push, same direction as
    before. Landing confirmed via `gh pr view 29 --json headRefOid` ->
    matches the pushed SHA exactly.'
  gate: none -- gh pr view --json headRefOid confirms the live remote state
open_questions: []
---

# SOW — Unit 7: fixing the reviewer's fifth round of findings (E1)

## What this rev is

Round five of review on PR #29, at head `ae2cc84d` (round four's C1/C2/provider-raw
fix, already SHIPPED per SOW-05). The smallest round in the chain: exactly one
finding, and it is a documentation/comment-correctness defect, not a behavioral
one. The reviewer's own words: "for the first time in this chain, no probe
produced an external write, a fabricated acceptance, or a state lie. The
remaining finding is a single sentence. That is what the end of convergence
looks like."

Before treating any of the spawn message's content as binding, this rev repeated
the authenticity check SOW-06 (the immediately prior rev on this same chain)
established as standing discipline after a previous round's spawn message turned
out to relay unattributed, unauthenticated content that contradicted the real
GitHub record. Verified independently via the GitHub API: review 5046847904 is
real, authored by `profrod-ai` (confirmed write-access collaborator, the same
identity RULING-362 names as Sparring's authenticated GitHub identity), submitted
at `ae2cc84d` (matching the branch head this session started at), and is the
newest review or comment on record — nothing supersedes it. The spawn message's
paraphrase and direct quotes matched the review's live text verbatim. No
discrepancy found; the spawn message's account was accurate and this rev
proceeded on it.

## The finding, confirmed by independent reproduction

`src/sovereign_agent/organization.py`, the comment block closing the
`.sovereign-out` recreate (formerly around line 388-393), claimed: "by
construction only a real directory -- or nothing at all -- can remain here;
`output.exists()` alone is therefore a complete test, not an approximation."
False. The symlink check just above only refuses `.sovereign-out` *being* a
symlink; it says nothing about the path existing as some *other* non-directory
shape — most simply, an ordinary plain file.

Reproduced with two standalone scripts (not suite tests), run directly against
head `ae2cc84d` before any edit:

- **`.sovereign-out` as a plain file**: not a symlink (passes the existing
  check), not a directory (`exists()` is `True`) — `shutil.rmtree` reached a
  `scandir` call on a file and raised a raw `NotADirectoryError`. This happens
  *before* `run_assignment`'s own `try`/`except` block starts (confirmed by
  reading the line numbers directly: the recreate is at roughly line 350-391,
  the `try:` begins at line 402), so the exception propagated completely
  uncaught. Assignment state stayed `CREATED`. The SOW row in the database
  stayed `ASSIGNED` (read directly via SQL) — the in-memory advance to
  `RUNNING` was made but `_save_assignment` (which persists it) is never
  reached, since the crash happens before that call. No receipt row was
  written. The external world was untouched. The failure is retryable once the
  offending file is removed.
- **`provider-raw` as a plain file** (`execution.py::invoke_actor`): the
  identical fault, but this allocation happens *inside* `invoke_actor`, which
  *is* called from within `run_assignment`'s `try` block. `except Exception`
  caught it, wrote a failed receipt (`status=failed`,
  `failure_category=internal_error` — the real Pydantic field name, confirmed
  by reading `write_failed_receipt`'s signature directly; the review and
  spawn message both used the informal word "category"), persisted
  `assignment.state=FAILED` to the database, and then re-raised the same
  exception to the caller, per `run_assignment`'s own tail-end `if failure is
  not None: raise failure` (confirmed by reading that code path directly, not
  assumed from the review's account).

Both results matched the review's account exactly. Both paths were already
fail-closed with a truthful ledger — nobody was harmed by the bug. The defect
was a proven-false completeness *claim*, not a behavioral hole: this codebase's
standing pattern, already on the record twice in this PR's review history
(review rounds two and four), is that a claim broader than the check it
describes is exactly the shape that precedes a paid failure, even when, as here,
the underlying behavior is safe.

## The fix

Picked the reviewer's own explicitly preferred resolution — **option 1, refuse
the shape** — over the one-sentence comment-only correction (option 2, which the
reviewer also said would fully satisfy the bar). Reasoning, stated in the commit
message: this tree is explicitly educational material, and a named `Refusal`
with a clear message teaches more than a rewritten comment does, matching the
reviewer's own stated preference for the "better teaching artifact."

`organization.py::run_assignment` gained a second, independent guard
immediately after the existing `is_symlink()` check:

```python
elif output.exists() and not output.is_dir():
    raise Refusal(
        f"Workspace output path {str(output)!r} exists and is not a directory.",
        ...,
        category="non_directory_output_path",
    )
```

Given its own category rather than folded into `symlinked_output_directory`: a
different shape (most likely leftover state from a prior crash, not necessarily
adversarial), with a different fix ("remove the file"), so the category should
say which one applies rather than making the operator re-diagnose it from the
message alone.

`execution.py::invoke_actor` got the identical treatment on `provider-raw`, per
the review's explicit request for consistency, even though that occurrence was
already honest before the fix. Verified by tracing the call chain directly: the
`Refusal` raised there is still caught by the same `except Exception` handler in
`run_assignment`, so the assignment still fails exactly as before — only the
receipt's `failure_category` improves, from the generic `internal_error` to the
specific `non_directory_output_path` name (confirmed by re-running the case-2
reproduction script against the fixed code).

The closing comment above the recreate was corrected to describe what actually
makes `output.exists()` a complete test now: both the symlink check and the new
non-directory check have turned away every non-directory shape by the time that
line runs — a true claim for the first time, not merely a re-asserted false one.

Re-ran both reproduction scripts against the fixed code: case 1 now raises a
named `Refusal` (category `non_directory_output_path`) before the provider ever
runs, assignment stays `CREATED`, no receipt. Case 2 now raises the same named
`Refusal`, caught inside `run_assignment`, `FAILED`, receipt written with the
specific category.

## Tests and falsification

Two new tests added to `tests/test_workspace_lifecycle.py`, in the style of the
existing symlink/hostile-content tests already in that file:

- `test_non_directory_output_path_is_refused_before_the_provider_ever_runs` —
  same shape of proof as `test_symlinked_output_directory_refused_before_the_provider_ever_runs`
  immediately above it: a counting spy on `invoke_actor` proves the provider is
  never invoked, the assignment stays `CREATED`, no receipt row exists, and the
  pre-planted file itself is asserted untouched (still a file, same content).
- `test_non_directory_provider_raw_is_refused_with_a_named_category` — uses the
  `persistent` workspace policy so `provider-raw` survives reclaim to be
  inspected, same reasoning as `test_symlinked_provider_raw_cannot_be_written_through`.
  Asserts `run_assignment` re-raises the `Refusal` to its own caller (verified
  this is correct, expected behavior — not a test bug — by reading
  `run_assignment`'s own re-raise logic first, the same discipline as the
  reproduction above), then checks the persisted state is `FAILED` and the
  receipt's `failure_category` is the new specific name, not the old generic
  `internal_error`.

Falsified: backed up both fixed files, removed the new `elif` branch from each
via a scripted regex edit, verified the removal actually took effect by grepping
for the category string before re-running. Ran each new test alone against its
respective falsified file: both failed with the exact `NotADirectoryError`
symptom the unfixed reproduction showed — the real, unguarded exception
surfacing (confirmed by reading the failure traceback), not a generic
`AssertionError`. Restored both files from the saved fixed copies, grepped to
confirm the category string was back, re-ran both tests alone: both passed.

## Full gate

`.venv/bin/python -m pytest -q`: 230 passed, 9 deselected (up from 228 at
`ae2cc84d` — two new tests, zero regressions), exit code 0 confirmed separately.
`ruff check` on both touched source files: all checks passed. `mypy` on both
touched source files: success, no issues found. `uv lock --check`: resolved 20
packages, no drift. `verify_source_budget.py`: `modules=24/40
nonblank_lines=4307/6000 root_exports=7/30` (up from 4236, well inside budget).
`verify_curriculum.py`: curriculum sound, 4 chapters, 4 exercises executed, all
links resolve. `verify_runtime_dependencies.py`: `pydantic`, exit 0. `git diff
--check`: exit 0, no whitespace errors.

## Discipline held from prior revs, carried forward here

- Verified the review's authenticity and full text against the live GitHub API
  before treating any of its content as binding — the exact discipline SOW-06
  established on this chain after a prior round's relayed content turned out to
  contradict the authenticated record. This round's content checked out clean.
- Reproduced both occurrences of the defect against real code before any edit,
  including tracing the exact line numbers of the try/except boundary rather
  than trusting the review's account of which path gets caught and which
  doesn't.
- Chose between the reviewer's two explicitly-acceptable resolutions and stated
  the reasoning for the choice in the commit message, rather than defaulting
  silently to either one.
- Falsified the fix in both changed files (disable, confirm both new tests fail
  with the same failure shape the unfixed reproduction showed; restore,
  reconfirm passing) rather than trusting a passing test after the edit proves
  the edit did anything.
- Every count stated as a number is backed by a shown command's actual output
  (`230 passed, 9 deselected`; `modules=24/40 nonblank_lines=4307/6000
  root_exports=7/30`; `13 passed, 26 deselected` for the extended filter — all
  copy-pasted from real runs, not estimated).
- Did not merge PR #29. Did not touch `origin/main` on either repo. This SOW
  lives on its own corpus branch (`unit-7-workspaces/sow-07-round-five-fix`),
  created from `origin/main` inside a dedicated git worktree rather than the
  main corpus checkout — the main checkout had unrelated uncommitted changes
  belonging to a different session (`ruling/RULING-324...`,
  `ruling/RULING-393...`), confirmed unstaged and unrelated before this rev
  touched anything, and left completely untouched. Opened as a PR against the
  corpus repo's `main` for Master to merge — direct push to corpus `main` is
  denied, same as every prior rev's own precedent.

## Resume pointer

If PR #29 comes back with a further finding, the next stream session should
start by reading this SOW's `ledger` and the PR's own review log (`gh api
repos/zeroemployeeorg/sovereign-agent/pulls/29/reviews`) directly — not by
trusting a pasted summary — the same way this rev started by verifying review
5046847904's authenticity and full text against the live API before writing
anything, and the same way SOW-06 immediately before it caught a round where
that check actually mattered.

## Channel audit

All decisions this session are filed in this SOW; none were made only in chat.
No `status: RULING-REQUESTED` was needed — the reviewer's bar (verified directly
against the review body, not merely the spawn message's paraphrase) left only
one implementation choice to this stream's judgment: which of the two
explicitly-acceptable resolutions to implement. Recorded and justified above and
in the code comments themselves, not escalated.
