---
sow: zeo-ledger
n: 35
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-27
updated: 2026-09-27
requested_by: "elders' review r8 (rodriveracom/org-zeroemployeeorg issue 734 comment 5849514642): a second copy of the branch bundle before any further deletion; Q-B1 and Q-B2"
status: HELD
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-integrate
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 8fb8149f
last_head_work_repo: 2c2f5833
open_findings:
  - "the second deletion run is the operator's act, from the iMac"
  - "zeo-rt, zbs and pomar still hold content main lacks; DuckTyper's 11 branches are DuckTyper's (R-9)"
next_three_acts:
  - "operator: run deletion list 2 from the iMac"
  - "ZEO-LEDGER: confirm the remote afterwards and record it"
  - "operator: the 13 files of r7 on issue 734"
ledger:
  - claim: bundle-second-copy
    state: SHIPPED
    commit: 8fb8149f
    check: "evidence ZEO-LEDGER-SOW-35/readback.txt: the operator's readback of the MacBook copy prints sha256 1f67ac93bfce0169fbeecd8a760f69e8dee466d6e2d20cdaf69390a94442244d, equal to the first copy's (ZEO-LEDGER-SOW-33/bundle.txt)"
    gate: "elders' review r8: a verified second copy off matormini, at a place the operator names"
  - claim: deletion-list-2-ready
    state: FINDING
    commit: 8fb8149f
    check: "delete-manifest-2.tsv: 32 branches, each head unchanged since the bundle and present in it; verify-imports-on-main-output.txt: 25 manifests, 753 landed rows on main 2c2f5833 and 201 binary rows in zeo-evidence, 0 problems; ZEO-RT's agreement on ops quoted in readback.txt"
---

**Created:** 2026-09-27 · **Last-updated:** 2026-09-27 · **Status:** `HELD` on the operator's second deletion run · **Lifecycle:** CLOSEOUT-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-35: the bundle has its second copy; deletion list 2 is ready

## 1. The bundle's second copy (r8)

The operator named his **MacBook** (`eng-uk-0006`). He copied the bundle there from the iMac, and his readback prints `1f67ac93…`, equal to the first copy. The two copies are:

- matormini: `/Volumes/ZeoWork/zeo-evidence/zero-employee/zeo-ledger/branches-20260926/uncontained-branches.bundle`;
- MacBook: `/Users/riverar/zeo-backups/uncontained-branches.bundle`.

## 2. org-zeroemployeeorg PR 747 is on `main`

https://github.com/rodriveracom/org-zeroemployeeorg/pull/747 merged at 21:39:06Z. The approval came after the head commit. `main` `2c2f5833` has the tree I built.

It carried the one permitted frontmatter edit (32 files) and the records of three more branches. Every import manifest is now verified against `main`: 753 files in the repo and 201 binaries in `zeo-evidence`, with 0 problems.

## 3. Deletion list 2: 32 branches

- **24 whose records are imported.** Each import is on `main` and verified.
- **7 non-record branches** (Q-B2).
- **`ops`:** all three Q-B1 conditions are met. Its imports are on `main` and byte-equal, the bundle has its second copy, and ZEO-RT agreed on issue 729 (comment 5849742175).

Every head is unchanged since the bundle and present in it. The operator runs `delete-contained-branches-v3.sh` from `/Users/Shared/zeo-ledger-handoff-2/`. It is v2 with two changes: `ops` is allowed when listed, and the count is read from the list.

**After it runs,** the remote will hold `main`, the five `records/*` branches, DuckTyper's 11, and `profrodai-pr7-ruling382`, another org's branch that r8 keeps.
