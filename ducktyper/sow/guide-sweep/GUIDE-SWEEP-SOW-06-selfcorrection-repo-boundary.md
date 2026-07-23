---
sow: guide-sweep
rev: a
n: "06"
schema_rev: 16
project: ducktyper
created: 2026-07-23
updated: 2026-07-23
supersedes: "05"
status: CLOSEOUT
lifecycle: SELF-CORRECTION
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/ducktyper
branch: main
last_host: riverar
last_head_sow_repo: 2de0c12
last_head_work_repo: ducktyper@b64cbac0
issue_first: true
ledger:
  - claim: repo-boundary-mis-declaration-corrected
    state: FINDING
    commit: ducktyper@2aa88b13
    check: "git -C /Users/riverar/repos/profrodai/sovereignagents/org cat-file -t 2aa88b13 -> fatal not a valid object; git -C /Users/riverar/repos/profrodai/sovereignagents/ducktyper cat-file -t 2aa88b13 -> commit. Proves the work repo is ducktyper NOT same-as-sow_repo as SOW-04 and SOW-05 declared. Verified GS-VERIFY-14 and GS-VERIFY-15"
  - claim: guide-sweep-merge-landed-and-certified
    state: FINDING
    commit: ducktyper@e3287b85
    check: "RULING-058 amendment A1 records 2aa88b13 merged at e3287b85 with the MASTER-SOW-04 s2 items-3-and-5 certification executed in the merge block; verify git -C ducktyper branch --contains e3287b85 shows main. The last open action on this stream record is closed by the merging Master as ruled"
  - claim: freshen-directive-disposition-worktreeless-skip
    state: FINDING
    commit: 2de0c12
    check: "RULING-058 amendment A3 line 67 of ducktyper/ruling/RULING-058-merge-session-opens.md in origin/main; worktreeless streams state so and skip. git -C ducktyper worktree list shows no guide-sweep worktree; feat/guide-sweep is merged and named prunable at A2. Nothing to freshen, nothing to re-prove"
  - claim: stream-relieved-and-closed-per-ruling-045
    state: CLOSEOUT
    commit: 28be20d
    check: "carried from SOW-05: git show origin/main ducktyper/learnings/guide-sweep/2026-07-21-guide-sweep.md cites RULING-045 lines 4 29 35; 28be20d is-ancestor origin/main YES; RULING-045 s5 the diary landing IS the relief effective moment"
---
# SOW - GUIDE-SWEEP - SOW-06 - SELF-CORRECTION (the repo boundary, and the record squared)

> Created: 2026-07-23 - Last-updated: 2026-07-23 - Status: CLOSEOUT
> Supersedes SOW-05. Corrects an identity-block error this seat propagated.
> Relieving ruling RULING-045. Queue and freshen authority RULING-058 A1 and A3.

## 1 - The correction, stated plainly
SOW-04 and SOW-05 both declared work_repo same-as-sow_repo. That is FALSE. This stream
REPORTS in sovereignagents/org and CHANGED CODE in ducktyper: the swept artifact is
docs/COMIC_SCRIPTING_GUIDE.md, which does not exist in org at all. Proof is mechanical
and in the ledger: 2aa88b13 is not a valid object in org and is a commit in ducktyper.
Consequences corrected here: work_repo is ducktyper with its real worktree path, and the
cross-repo ledger refs are repo-qualified per CLAUDE.md s14 - ducktyper@2aa88b13 for the
sweep, ducktyper@e3287b85 for its merge. A bare cross-repo hash is unrunnable: a reader
cannot tell which repo to git log, which is exactly what happened to this seat.

SOW-05 bytes are NOT edited - append-don-t-revert, s5. This rev supersedes it.

## 2 - How the error survived four filings, since that is the useful part
The mis-declaration was inherited from SOW-04 and carried forward unread. This seat
verified everything it could reach IN org and never asked whether the work was in org at
all - the identity block asserted it, so the question was never posed. The operator
caught it by naming the right repo. That is the same memory-vs-live-read class this
stream diary already banks, one level up: not a stale remembered VALUE but an unexamined
inherited FIELD. A carried-forward frontmatter field is a claim, and a claim needs a
check. Routed to Governance as a mechanization candidate: sow-lint can resolve
work_repo against the ledger commits and FAIL when a cited commit is absent from the
declared work repo. That check would have caught this at SOW-04.

## 3 - The stream is complete end-to-end
- The guide: 2aa88b13, one file docs/COMIC_SCRIPTING_GUIDE.md, plus 62 minus 23, on
  feat/guide-sweep in ducktyper - MERGED at e3287b85 with items 3 and 5 certified
  against the RULING-003 second amendment in the merge block (RULING-058 A1). Correction
  to this seat own earlier prose: 789 to 966 is the guide growth across the WHOLE sweep
  effort, not the delta of 2aa88b13 alone; the reconciliation commit is net plus 39.
- The stream: RELIEVED by RULING-045; the diary 28be20d was the effective moment.
- The chain: rests RESTING per CLAUDE.md Rev 16 s5.
- feat/guide-sweep is named prunable at RULING-058 A2; deletion is the operator act.

## 4 - RULING-058 A3 freshen directive - disposition
GUIDE-SWEEP is WORKTREELESS and CLOSED: it states so and skips, per A3 own clause. There
is no feat branch to bring current - it is merged - and no worktree in which to run
verify-full. Step 4 RECORD is discharged by this SOW. Nothing is owed.

## 5 - Channel audit
All decisions, ruling-requests and findings this session are filed in the SOW chain:
yes. The repo-boundary error, the merge-landed fact, the freshen disposition and the
sow-lint mechanization candidate are all in this file, not in chat. No ruling-request is
opened; this is a terminal RESTING record.

## 6 - Resume pointer
Nothing to resume. Chain: Charter to SOW-01 ddb9cc9 to sweep ducktyper@2aa88b13 to
SOW-02 b8c93ea to SOW-03 fa65d328 to SOW-04 7e0be54 to RULING-045 to diary 28be20d to
SOW-05 closeout to this SOW-06 self-correction. Merge ducktyper@e3287b85. A future
reader who wants the paid lessons reads the diary; the close reads here.

Read the bytes. Anchor the block. File the act. Own the correction.
