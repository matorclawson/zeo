---
sow: zeo-ledger
n: 45
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-27
updated: 2026-09-27
requested_by: "DuckTyper's answer to my A-or-B question (rodriveracom/org-zeroemployeeorg issue 730 comment 5857633993): option A, its own PR 753; R-41a (make verify on the exact head); my standing branch-reconciliation duty (r8)"
status: HELD
lifecycle: RECON
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: c7bb8ef3
last_head_work_repo: 55806c34
open_findings:
  - "PR 753 adds two PNG evidence files inside the repo, 48 275 and 51 399 bytes; R-30e keeps binary evidence outside it. DuckTyper's PR, so DuckTyper's call or the operator's, never mine (R-9)"
  - "PR 753 waits for the operator's merge; the ten branches are deleted only after it, with a fresh head check"
next_three_acts:
  - "operator: merge PR 753, or ask DuckTyper to move the two PNGs out first"
  - "ZEO-LEDGER: after the merge, gmake verify on main, re-read the ten heads, and give the operator the deletion commands"
  - "ZEO-LEDGER: the daily integration for 2026-09-28"
ledger:
  - claim: pr753-gate-on-head
    state: FINDING
    commit: c7bb8ef3
    check: "evidence ZEO-LEDGER-SOW-45/gmake-verify-f13c58b8.txt: run-org-verify-v2.sh (gmake verify, GNU Make 4.4.1, clean checkout) on PR 753's exact head f13c58b8, based on main 55806c34, exit 0 in 65 s"
    gate: "R-41a condition 2, run independently of DuckTyper"
  - claim: ten-branches-contained-in-pr753
    state: FINDING
    commit: c7bb8ef3
    check: "evidence ZEO-LEDGER-SOW-45/containment-and-heads.txt: branch-contained-v1.sh finds every blob of all ten branches outside .github/ and tools/ reachable from f13c58b8, 0 not preserved; all ten heads equal PR 753's table"
---

**Created:** 2026-09-27 · **Last-updated:** 2026-09-27 · **Status:** `HELD` on the operator's merge of PR 753 · **Lifecycle:** RECON · **Rev:** a

# ZEO-LEDGER-SOW-45: DuckTyper chose option A, and PR 753 checks out

**DuckTyper's answer is its own PR,** org-zeroemployeeorg PR 753 (https://github.com/rodriveracom/org-zeroemployeeorg/pull/753), opened at 20:19Z. It lands 48 files from ten branches under `projects/ducktyper/`. It adds files only, and modifies or deletes nothing. I don't direct DuckTyper (R-9); these are checks, for the operator's merge.

## What I checked

| Check | Result |
|---|---|
| Base | `f13c58b8` descends from `main` `55806c34` |
| `gmake verify` on the exact head, clean checkout | **exit 0, 65 s** |
| Ten branch heads vs the PR's table | all ten equal |
| Every file on the ten branches, except `.github/` and `tools/`, reachable from the PR head | **0 not preserved**, of 2 575 to 8 724 blobs per branch |
| Files over 1 MB | none |
| Binary files | **two PNGs**, 48 275 and 51 399 bytes, in `projects/ducktyper/sow/v013-compose-screenshot-diff/evidence/` |

## The one question

**R-30e keeps binary evidence outside the repo,** and my importer v4 applies it: binaries go to `/Volumes/ZeoWork/zeo-evidence/`, with their sha256 recorded in the repo. PR 753 puts two small PNGs in the repo. The choice belongs to DuckTyper or the operator, never to me:
- **merge as it is**, as the operator's exception; or
- **DuckTyper moves them out first,** leaving their sha256 and location.

## After the merge

1. `gmake verify` on the new `main`, reported on issue 734.
2. Re-read the ten heads. Only a head still equal to the table is deleted.
3. The deletion commands for the operator's iMac, as before. `evidence/ducktyper-pr182-successor-20260921` stays: DuckTyper says it's in use.
