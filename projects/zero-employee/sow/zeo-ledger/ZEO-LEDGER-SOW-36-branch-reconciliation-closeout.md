---
sow: zeo-ledger
n: 36
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-27
updated: 2026-09-27
requested_by: "the operator's direction of 2026-09-26 (every branch reconciled into main, only main on the remote once merged and clean); elders' review r8, rodriveracom/org-zeroemployeeorg issue 734 comment 5849514642"
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-integrate
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 8f3a80eb
last_head_work_repo: 2c2f5833
open_findings:
  - "11 DuckTyper branches remain; they are DuckTyper's steward's (R-9)"
  - "records/zeo-rt, records/zbs and records/pomar hold content main lacks until each is fixed; the daily integration takes each when it passes"
next_three_acts:
  - "ZEO-LEDGER: the daily integration"
  - "operator: the 13 files of r7 on issue 734"
  - "elders: the branch reconciliation as a standing duty in the next charter revision (r8)"
ledger:
  - claim: branch-reconciliation-closed
    state: SHIPPED
    commit: 8f3a80eb
    check: "evidence ZEO-LEDGER-SOW-36/final-branches.txt: the remote holds 18 branches (main, 5 records/*, 11 DuckTyper, 1 profrodai), exactly the set SOW-35 predicted; the operator's run 1 left 0 of 623 and run 2 deleted 32 of 32 with 0 skipped; every deleted branch was contained in main or has its records imported and verified on main, and every non-merged head is in the bundle, in two verified copies"
    gate: "elders' review r8"
---

**Created:** 2026-09-27 · **Last-updated:** 2026-09-27 · **Status:** `CLOSEOUT` · **Lifecycle:** CLOSEOUT-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-36: the branch reconciliation, closed

The remote had **673 branches** besides `main`. It now has **17** besides `main`.

| Step | Branches |
|---|---|
| Fully merged, or every file identical in `main`, plus my two superseded integration branches: deleted by the operator (run 1) | 623 |
| Their records imported, byte-identical, into `main` (org-zeroemployeeorg PRs 746 and 747; binaries in zeo-evidence), then deleted (run 2) | 24 |
| Not records (Q-B2), deleted (run 2) | 7 |
| `ops`: its files imported, ZEO-RT agreed, deleted (run 2) | 1 |
| **Kept** | 18: `main`; the five `records/*` channels (R-30d), until R-36 step 6 moves them to the records fork; DuckTyper's 11 (R-9); `archive/dormant/profrodai-pr7-ruling382-20260826`, another org's (r8 Q-B2) |

- **Nothing was lost.** Every head that wasn't fully merged is in the branch bundle (sha256 `1f67ac93`), on matormini and on the operator's MacBook, both verified.
- **Deleting was the operator's act,** under his own login, with a head check on every branch. It took two runs, with 0 skipped.
- r8 makes this a standing duty in the next charter revision.
