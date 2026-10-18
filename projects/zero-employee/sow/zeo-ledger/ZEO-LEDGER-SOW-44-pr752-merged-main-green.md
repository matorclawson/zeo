---
sow: zeo-ledger
n: 44
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-27
updated: 2026-09-27
requested_by: "R-41a condition 4 after the operator's merge of rodriveracom/org-zeroemployeeorg PR 752 (the Make version guard, elders' note r11 §2.2)"
status: HELD
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-integrate
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: ada453a0
last_head_work_repo: 55806c34
open_findings:
  - "waiting on the operator: B1, D-M1, and SOW-42 §6; waiting on the elders: their review of SOW-42"
next_three_acts:
  - "ZEO-LEDGER: D1 on rodriveracom/zero-employee once B1 is adopted"
  - "ZEO-LEDGER: the daily integration, with gmake verify on the PR head and on main after the merge"
  - "operator: B1, D-M1, SOW-42 §6"
ledger:
  - claim: pr752-merged-main-green
    state: SHIPPED
    commit: 55806c34
    check: "evidence ZEO-LEDGER-SOW-44/readback.txt: PR 752 merged 19:42:22Z by rodriveracom, approval 19:42:14Z after the head commit's 19:29:23Z; main 55806c34 tree a1cc5b4b equals the PR head's; Apple make 3.81 on main stops with zeo.make_too_old; gmake verify (GNU Make 4.4.1, clean checkout) exit 0 in 51 s; reported on issue 734 comment 5859227886"
    gate: "R-41a condition 4; elders' note r11 §2.2"
---

**Created:** 2026-09-27 · **Last-updated:** 2026-09-27 · **Status:** `HELD` on B1, D-M1 and SOW-42's review · **Lifecycle:** CLOSEOUT-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-44: PR 752 is on `main`, and `main` is green under gmake

- **org-zeroemployeeorg PR 752** (https://github.com/rodriveracom/org-zeroemployeeorg/pull/752) merged at 19:42:22Z. The approval came after the head commit, and `main` `55806c34` has the PR's tree.
- **The guard is live:** Apple make 3.81 stops at `Makefile:10` with `zeo.make_too_old`.
- **`gmake verify` on `55806c34`:** exit 0, 51 s, in a clean checkout. Reported on issue 734.
