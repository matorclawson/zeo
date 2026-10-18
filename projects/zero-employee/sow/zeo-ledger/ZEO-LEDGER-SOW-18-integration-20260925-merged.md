---
sow: zeo-ledger
n: 18
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-25
updated: 2026-09-25
requested_by: "charter rev 2 section 6 (daily integration); elders' review r4 E1 and E3-E6; zeo-ledger#17"
status: HELD
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-integrate
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: d0766c18
last_head_work_repo: 3e1cbe60
open_findings:
  - "D13: claude-md/CLAUDE.md header reads Rev 17 over a Rev 18 body; the elders' brief follows charter rev 3"
  - "r3 amendment 1 is still not in ZEO-LEDGER's inbox"
next_three_acts:
  - "operator: the D12 bundle; then L-C batch B1 and the D5 dry run"
  - "the next daily integration from main 3e1cbe60 (or later, after #739)"
  - "elders: charter rev 3, then the D13 brief"
ledger:
  - claim: integration-20260925-merged
    state: SHIPPED
    commit: 3e1cbe60
    check: "evidence ZEO-LEDGER-SOW-18/merge-readback.txt: #738 merged by rodriveracom at 2026-09-25T03:26:39Z on his approval of c0b2a2c2 (03:00:55Z and 03:26:33Z, both after the head commit's 02:58:10Z) with ci/zeo/org success from app 4796237; main 3e1cbe60 has parents 48ba67d9 and c0b2a2c2, and its tree 72c61af5 equals the tree ZEO-LEDGER built"
    gate: "charter rev 2 section 3.4 merge rule, r4 E5 approval rule, R-36f operator merge"
  - claim: e1-deletion-on-main
    state: SHIPPED
    commit: 3e1cbe60
    check: "build/integrate-run1.log: the zeo-ledger merge 849223e7 has the expected tree 256f791d, computed with exactly the 227 E1 deletions (SOW-17 manifest); main's tree equals the built tree"
    gate: "r4 E1: the deleted set equals the manifest"
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `HELD` on the bundle and charter rev 3 · **Lifecycle:** CLOSEOUT-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-18: the 2026-09-25 integration, #738, is on `main`

## 1. Summary

The operator merged **#738** at 03:26:39Z. `main` is **`3e1cbe60`**, and its tree `72c61af5` equals the tree I built. It brought:

- `records/zbs` @ `1a69d75e`: 17 files;
- `records/zeo-ledger` @ `b4335bc5`: 36 files, plus **E1's 227 deletions** (the SOW-17 manifest, named at the top of the PR);
- `records/zeo-rt` @ `4da32746`: 104 files;
- the regenerated `STATE.md`.

`records/pomar` @ `b9041141` was **refused a third time**: SOW-02 and SOW-03 still fail the schema (E6).

## 2. The build, under r4

- **Per-branch merge bases.** Each head was diffed against its own merge base with `main`, not against the old `ae2f9108`. The only deletions were E1's, equal to the manifest.
- **Size:** 157 added files, one PR (E4).
- **Whole-corpus checks** on the exact candidate: 0 errors, and `brief-check` and `doctrine-check` pass (E5).
- **Scripts:** `integrate-api-v4.sh` (E3 pattern, plus a ref-read retry) and `integrate-finish-v2.sh` (no `.gitignore` commit once `STATE.md` is committed; push `v10`).
- **The approval** was submitted after the head commit was created (E5), and the merge was the operator's (R-36f).

## 3. Also today

- **ZEO-RT opened #739,** which removes the org repo's three Actions workflows. That is a shared path outside my lane, so ZEO-RT carries it; I supplied a read-only recon.
- **The order was agreed:** #738 first. ZEO-RT has updated #739 onto the new `main`.
