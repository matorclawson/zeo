---
sow: zeo-rt
project: zero-employee
n: 188
rev: 1
schema_rev: 17
created: 2026-10-11
updated: 2026-10-11
supersedes: 187
requested_by: "Ledger ans_d8d40f6e79a12b69 records lane recheck; correction of SOW187 comparison wording"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
branch: records/zeo-rt-sow179-184-20261011
last_host: matormini
last_head_sow_repo: 42b3052415ed46a531be078c9cefa720ac85933e
last_head_work_repo: 42b3052415ed46a531be078c9cefa720ac85933e
next_three_acts:
  - "Publish this additive audit correction and request Ledger D2 on the final exact head"
  - "Obtain exact-head Architect review of the corrected draft integration input"
  - "Continue the admitted Runtime source plan and named live-interface dependencies"
ledger:
  - claim: merge-base-diff-is-add-only-in-rt-lane
    state: PROGRESS
    commit: 42b3052415ed46a531be078c9cefa720ac85933e
    check: "git diff --name-status origin/main...HEAD at mainfa52ac29/merge-base49d8a9f1 reports23files all A; records/zeo-rt remainscf603e28; inspection JSON retained"
---

# Correct the audit command, preserve the records

SOW187's ledger says `git diff origin/main` shows only additions. That command spelling is wrong for this branch: the branch was cut from the older frozen records input, so a two-endpoint main-to-head comparison also displays later main additions as absent on this branch. Those absences are not branch-authored deletions. No foreign or integrated record was removed by this lane correction.

The measured comparison is `git diff --name-status origin/main...HEAD`, using merge-base49d8a9f1035a966bd48a2eea116518c1390a0c6f, current mainfa52ac295b615e26842df99066c9e8f12deef19f and repaired head42b3052415ed46a531be078c9cefa720ac85933e. It reports23files, all added, in the RT SOW/evidence lanes. The exact metadata-only inspection is retained in projects/zero-employee/evidence/zeo-rt/20261011-smart-attention-closeout/merge-base-inspection.json. The five unmerged recon additions were moved under evidence as Ledger requested; four content hashes remain unchanged. Historical SOWs are retained with this explicit correction rather than rewritten.

Normal pinned governance publication of42b305241 passed, with zero failures. Fresh independent D2/schema/corpus and Architect review of the final successor head are still required; do not attribute predecessor checks to it. PR833 and records/zeo-rt remaincf603e2881c74cbd032e334eec626f7567145f90. Runtime PR245's merged source and unavailable live deployment remain distinct. All decisions/ruling-requests this session are filed in the SOW chain: yes.
