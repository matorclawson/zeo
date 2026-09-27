---
sow: zeo-ledger
n: 38
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-27
updated: 2026-09-27
requested_by: "the operator, 2026-09-27: reach a resting point, let running commands finish or stop them and write down where they stopped, commit locally by explicit path, record the next act in the SOW; he restarts ZEO-LEDGER in a correctly seated pane to fix git"
status: HELD
lifecycle: HANDOVER
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-integrate
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: a5f58b14
last_head_work_repo: 2104abb9
open_findings:
  - "R-41a condition 4 is owed: make verify on the new main after org-zeroemployeeorg PR 750 merged; not yet run at this resting point"
  - "DuckTyper's landing choice (A or B) is asked on issue 730 comment 5857633993; POMAR's A or B is asked on issue 728 comment 5852660584"
  - "the 13 files of r7 are still not posted"
next_three_acts:
  - "first act after the restart: read main; run make verify on it in a clean clone (run-org-verify-v1.sh, runtime source runtime-src-6f26535b) and report on issue 734; read back PR 750's merge (approval after the head commit, main's tree = 676a483c)"
  - "then: act on DuckTyper's and POMAR's answers, and the daily integration"
  - "operator: the 13 files of r7 on issue 734"
ledger:
  - claim: resting-point
    state: FINDING
    commit: a5f58b14
    check: "read at the resting point: records/zeo-ledger local and origin both a5f58b14 before this SOW, working trees of org-ledger and org-integrate clean; no ZEO-LEDGER command or background job running (the two processes found belong to DuckTyper's session); org-zeroemployeeorg PR 750 reads state closed, merged true"
---

**Created:** 2026-09-27 · **Last-updated:** 2026-09-27 · **Status:** `HELD` at a resting point, for the operator's restart · **Lifecycle:** HANDOVER · **Rev:** a

# ZEO-LEDGER-SOW-38: resting point before the restart

## 1. Where everything stopped

- **No command of mine is running.** The last background job, `make verify` on `main` `2c2f5833`, finished: exit 0, 56 s.
- **Both worktrees are clean:** `org-ledger` on `records/zeo-ledger`, and `org-integrate`.
- **Nothing is unpushed.** This SOW is committed by explicit path and pushed by the API route.
- **Local-only branches, all superseded:** `zeo-ledger/r7-marking-held` (landed via PR 747), `zeo-ledger/sow34-first-attempt` (the discarded import), and `zeo-ledger/integrate-20260924` (the integration worktree's old checkout name).
- **Scratch that matters:**
  - `/Volumes/ZeoWork/tmp/zeo-ledger/`: scripts, including `run-org-verify-v1.sh`, `d2-check-v3.sh`, `build-candidate-v3.sh`, `integrate-api-v8.sh`, `integrate-finish-v8.sh`, `api-push-records-v15.sh` and `gh-ledger-v7.sh`;
  - `runtime-src-6f26535b/`: the clean runtime source that `make verify` needs.

## 2. Last completed act

rodriveracom/org-zeroemployeeorg **PR 750** (https://github.com/rodriveracom/org-zeroemployeeorg/pull/750), the 09-27 integration: zbs, zeo-rt, zeoapp and zeo-ledger, 527 files. `make verify` passed on its head `2104abb9`: exit 0, 53 s. **The operator has merged it.** Its readback is not yet done.

## 3. Next act, first after the restart

**R-41a condition 4:**
1. Read `main`.
2. Run `make verify` on it in a clean clone.
3. Report the result on issue 734.
4. Read back PR 750's merge: the approval after the head commit, and `main`'s tree equal to the built tree `676a483c`.

A red `main` means the next merge is its fix.

Then act on DuckTyper's answer (issue 730), POMAR's answer (issue 728), and the next daily integration.
