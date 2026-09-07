---
sow: runtime-outage-recovery
n: 2
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: RECON
created: '2026-09-07'
updated: '2026-09-07'
genre: sow
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: same-as-sow_repo
requested_by: operator directive 2026-09-07
supersedes: 1
---

**Created:** 2026-09-07 · **Last-updated:** 2026-09-07 · **Status:** `HELD`

# SOW-02: Local cleanup complete and recovered work awaiting protected-trunk review

## Delta from SOW-01

All original obsolete local execution resources have been retired after preservation checks.
The complete recovery is published in org PR #599 and runtime PR #84. Integration is still held
on the repositories' required approving review. No protection was bypassed and no main merge is
claimed. The Operator's request to reconcile everything remains open only at this review boundary
and at explicitly retained historical dispositions; accepted code is not silently substituted for
rejected history.

## Final local resource state

| Repository | Removed local branches | Removed extant worktrees | Pruned vanished worktree records | Remaining local branches/worktrees |
|---|---:|---:|---:|---|
| org | 168 | 62 | 94 | main; Principal recovery; active DuckTyper dtp3 |
| zero-employee | 13 | 12 | 42 | main; Principal recovery |
| Total | 181 | 74 | 136 | five live worktrees |

The Principal branch in each repository is `principal/zeo-runtime/recovery-20260907`.
Worktrees are under persistent `org-worktrees/principal-zeo-runtime-recovery-20260907` and
`zero-employee-worktrees/principal-zeo-runtime-recovery-20260907`, never temporary storage.
Both main checkouts were fast-forwarded to their already-published remote heads and are clean.
The Principal worktrees are clean at their commits apart from authoring this append-only receipt.

After SOW-01's inventory, another actor created
`principal/dtp3/resume-20260907` at
`/Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-dtp3-resume-20260907`.
The first cleanup preflight detected this unexpected new branch and aborted before any deletion.
A subsequent read observed newly written untracked DuckTyper SOWs, establishing active work beyond
the original snapshot. The Operator was asked asynchronously about this activity; no answer was
needed to choose the safe action of retaining it. This session did not edit, stage, commit,
remove, or claim completion of that actor's files. Thus the original assumption that no other
actor works no longer matches the observed filesystem, and org correctly retains a third tree.

## Preservation and cleanup proof

SOW-01's evidence binds all 220 distinct original branch/worktree heads to live remote refs.
All six org and eight runtime previously unpublished heads retain their exact remote recovery tags.
The original two full Git database archives retain objects, reflogs and indexes. All ignored
artifacts from removed worktrees were archived and their names and file sizes checked before
removal. That check caught two nested vendored llama.cpp repositories reported by Git as ignored
directories: both received a supplementary recursive archive, and every nested path/file size
was verified before removal. Each contains 4,363 descendants and 273,258,867 recorded file bytes.
The earlier flat archive alone would not have covered them; the pre-delete check prevented loss.

The only original unstaged deletion is preserved in the committed patch from SOW-01. Its old
checkout was restored from its own exact HEAD only after the patch matched byte-for-byte, then
removed normally. The operation log records the restoration's line counts. No deletion was
replayed into main. Each removed worktree's HEAD and status matched the original snapshot.
No forced dirty-worktree deletion occurred. Local branches were deleted using their expected
original SHA, after remote preservation; remote branches and tags were not deleted.

Evidence added in this revision:

- `evidence/org-after-cleanup.json` and `evidence/zero-employee-after-cleanup.json`;
- `evidence/org-cleanup-operations-v2.jsonl` and `evidence/zero-employee-cleanup-operations.json`;
- `evidence/nested-repository-inventory.json`.

Full local backup and command logs remain at
`/Users/rodbot/code/zeroemployeeorg/recovery/20260907-runtime-outage/`.
These are recovery backups, not registered worktrees or new active brief locations.
The 136 directories already absent at boot provide no evidence about never-staged lost edits;
this session makes no impossible claim to have recovered those bytes.

## Published candidates and tests

- org recovery includes original merge 01f7f7a0 and inventory receipt 6123acb6, followed by this
  receipt. PR: https://github.com/rodriveracom/org-zeroemployeeorg/pull/599.
- runtime recovery exact head:
  `rodriveracom/zero-employee@6629beba73df999cd35fa23591d50e41c2376dc5`.
  PR: https://github.com/rodriveracom/zero-employee/pull/84.
  All seven TMUX-ID-A commits remain ancestors. Its source is unchanged by integration except
  the clean combination with current main; no replacement implementation was authored.
- org full gate: exit 0; 88 tests plus envelope/mirror self-tests and identity/doctrine/changed
  file gates, using the existing runtime venv Python. This new receipt is also linted before commit.
- runtime full gate: exit 0; 1,156 Python tests passed, one documented skip, isolated distribution
  validation and all Go race-test packages. The explicit test-process umask is 022.
- runtime required CI checks python, go, macos-unit1 and zeo all succeeded at 6629beba;
  the optional deep-governance job was skipped by its existing workflow conditions.

The unchanged launchd unsafe-mode test is sensitive to ambient umask: unchanged main fails under
077, and the recovered combination passes under 022. This remains a recorded fixture portability
limitation; production permissions and the test source were not altered to make the gate green.

A normal exact-head merge attempt on runtime #84 was refused by GitHub with
"the base branch policy prohibits the merge". The PR reports `REVIEW_REQUIRED`.
An auto-merge request was also refused because this repository disables auto-merge. These are
provider policy gates, not missing authorization for the task and not grounds to use admin bypass.
The previously recorded independent QA informs review but does not constitute a GitHub approval
on this newly published merge head. The final org head likewise requires its own green checks and
approval. No author identity was switched to manufacture an independent review.

## Where the next session resumes

1. Reverify exact PR heads/checks/reviews for org #599 and runtime #84. After the required reviews,
   merge through the normal policy-enforced path and fast-forward the main checkouts. User
   authorization for those merges already exists; no repeat permission question is necessary.
2. Read recovered Emdash dogfood SOW-07 and the zep5 handover on the Principal branch or PR.
   Do not redo the hard-byte recon or the seven-commit terminal-adoption slice. The Emdash finding
   identifies useful deterministic session identities, worktree reconciliation, shared Git plans,
   and provider-derived state, while retaining ZEO's seat/actor/outcome authority distinctions.
3. Continue the native meeting-change review/browser-auth/live-effect proof and the already
   chartered terminal credential/activation frontier according to their recovered decisions.
   This cleanup does not turn terminal observation/planning into a working app console.

All decisions and ruling requests this session are filed in the SOW chain: yes.
