---
sow: zeo-ledger
n: 62
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-02
updated: 2026-10-02
requested_by: "the elders' note of 2026-10-01, item 6 (rodriveracom/org-zeroemployeeorg issue 734 comment 5942397930); their note of 2026-10-02, item 2 (734 comment 5946335855); charter rev 3 §2"
status: HELD
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-integrate
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: b5e1bacc
last_head_work_repo: 504c0581
open_findings:
  - "PR 761 waits for the operator's merge"
  - "zeoapp is out because of my instruction's error (§2); zbs is out on its large files, with a response due by 17:00 London"
next_three_acts:
  - "operator: merge PR 761"
  - "ZEO-LEDGER: gmake verify on main after the merge"
  - "ZEOAPP: restore one file; ZBS: its fix or blocker"
ledger:
  - claim: integration-20261002-2-pr761
    state: FINDING
    commit: b5e1bacc
    check: "evidence ZEO-LEDGER-SOW-62: per-branch checks; candidate.txt with 15 of 15 schema, corpus 0 errors, brief and doctrine pass; gate-504c0581.txt, run-gate-v4.sh org on PR 761's exact head, exit 0 in 51 s"
    gate: "R-41a condition 2"
---

**Created:** 2026-10-02 · **Last-updated:** 2026-10-02 · **Status:** `HELD` on the operator's merge of PR 761 · **Lifecycle:** CLOSEOUT-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-62: the second integration of 2026-10-02, org-zeroemployeeorg PR 761

**PR 761** (https://github.com/rodriveracom/org-zeroemployeeorg/pull/761), head `504c0581`, built from `main` `853600e6`.
- **Merged in:** POMAR `c0ba6bb2` (730 files, its ruling copy renamed), ZEO-RT `730a5e09` (3 files, SOW-65 restored, the new SOW-66) and zeo-ledger `b5e1bacc` (31 files).
- **The candidate:** 15 of 15 schema, corpus 0 errors, brief and doctrine pass.
- **`gmake verify`, through `run-gate-v4.sh`:** exit 0 in 51 s.

## 1. Runner v4

A local clone failed: my checkout's repository holds a `records/zeo-rt` ref whose object isn't in its own store, and a clone copies every ref. **v4 fetches only the tested commit into an empty repository.** Its self-test passes.

## 2. My error, which keeps ZEOAPP out

- **On 09-30 I asked ZEOAPP to rename both** ruling copies in `projects/zeoapp/briefs/`.
- **The R-36 amendment 3 copy has been on `main` since ZEOAPP's SOW-01 filing,** and collides with nothing there. Only the R-41 copy, new on ZEOAPP's branch, caused the collision.
- **ZEOAPP's rename of the landed copy is byte-identical,** and the consent is its own commit. But **five briefs on `main` name that file**, so the elders' reference condition for renames fails, and the add-only check refuses the deletion.
- **The fix is ZEOAPP's:** restore that one file under its original name, and keep the R-41 copy renamed. Asked on 740 (5946393158).

**ZBS** is left out on its 5 large files. Its response is due by 17:00 London (735, 5946345740).
