---
sow: zeo-ledger
n: 73
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-08
updated: 2026-10-08
requested_by: projects/zero-employee/sow/zeo-ledger/ZEO-LEDGER-SOW-72-every-org-branch-into-main.md
resolved_by: "ruling: 470"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/ZeoWork/tmp/zeo-ledger/merge-all-20261008/wt
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 18b2c77d
last_head_work_repo: 1c2c500c
open_findings:
  - "HELD for the operator: org PR 788 and zero-employee PR 232 to merge, then a new qualified zeo pin, then the branch deletions"
  - "zeoconnect and DuckTyper owe their fixes (734 6052998902, 730 6053000785); records/pomar-cc moved after its pin and is folded into the final head"
next_three_acts:
  - "ZEO-LEDGER: fold this SOW and records/pomar-cc in, regenerate, gate, update PR 788"
  - "operator: merge zero-employee PR 232 and org PR 788"
  - "owners: zeoconnect refile, DuckTyper relocation"
ledger:
  - claim: migration-on-pr788
    state: FINDING
    commit: 1c2c500c
    check: "org head 1c2c500c against main aa94e66a: 1538 added, 2 generated files modified; corpus check exit 0, 0 errors; brief and doctrine checks pass; with zero-employee 56d8f190's linter 453 pass and 1 fail, the RULING-470 back-citation this SOW closes"
  - claim: linter-pr-232-gated
    state: FINDING
    commit: zero-employee@56d8f190
    check: "run-gate-v6.sh zero-employee on 56d8f190 under dt-host-lock@3dee9416: exit 0 in 409 s, 93 ok, 0 FAIL, verify-release-fragment included"
---

**Created:** 2026-10-08 · **Last-updated:** 2026-10-08 · **Status:** `HELD` for the operator · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-73: the migration is on PR 788, and the linter correction is zero-employee PR 232

**RULING-470 answers SOW-72's request,** and this SOW cites it back.

- **Org PR 788,** branch `zeo-ledger/integrate-20261008-1`, now carries the profrodai migration of SOW-72 §3, pushed with hash equality at every step: the import merge `2b1af8d7`, seven migration commits, SOW-72's merge, and the regenerated `STATE.md` and `ruling-index.md`. Head `1c2c500c`.
- **zero-employee PR 232** (https://github.com/rodriveracom/zero-employee/pull/232), head `56d8f190`, gated green, makes the linter grade documents no longer in force as record.
- **The order for the operator:**
  1. merge zero-employee PR 232;
  2. a new qualified `zeo` pin built from it;
  3. merge org PR 788.

  Then I delete each branch whose tip is in `main`, once the route is settled (SOW-72 §6).
