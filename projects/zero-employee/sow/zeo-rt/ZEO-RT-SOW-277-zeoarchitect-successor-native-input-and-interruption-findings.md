---
sow: zeo-rt
project: zero-employee
n: 277
rev: 1
schema_rev: 17
created: 2026-10-12
updated: 2026-10-12
supersedes: 276
requested_by: "operator directive 2026-10-12"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
branch: records/zeo-rt-peer-review-20261012
last_host: matormini
last_head_sow_repo: e165c637f57397b5d28818df89e6c0613ea01e62
last_head_work_repo: e165c637f57397b5d28818df89e6c0613ea01e62
next_three_acts:
  - "Finish Part2 against actual signature/config/native receipts without expanding App grants"
  - "Review zeoarchitect PR7 aaec678f and then PR8 current fb2a0d12"
  - "Continue the merged Runtime's observation integration and two-host wake pilot from adopted contracts"
---

# Exact successor still blocks inputs and loses interrupted rollback target

RT reviewed a631f54110935f1ec74f46227c7a8e0b44aab566 and independently read GitHub PR8 as merged/closed at that exact head during return preparation. Findings therefore request a corrective successor PR, not a pre-merge gate or retrospective approval. PR7 was already merged. No live Runtime session, installed release, production job or native signing operation was exercised.

One original ordinary ENG-UK wrapper completed normally, holder90774, five seconds held. Native host ENG-UK-0006/UID504, pinned Go1.27/Git/wrapper, source bundle digest and original head are bound in verify.sh. Original release/runtimehome package race tests both passed. Three diagnostic witnesses failed with their expected observed behavior. Expected diagnostic exit1 is not a green product gate. Full make verify and the owner's46 mutations were not independently repeated. These tests use owned temporary data and fake signature fixtures; they do not prove actual release signatures or credential access.

MEDIUM R1: release.Check at internal/release/release.go:93 and runtimehome.ReadInstructions at internal/runtimehome/runtimehome.go:77 open supplied paths using os.ReadFile. Each FIFO blocks before a refusal, reproduced independently after300ms. The witnesses explicitly open a writer and finish the blocked read before failing, leaving no reader or host holder. This recreates a wedged installation/session preflight. Require a nonblocking descriptor open followed by same-descriptor regular-file validation and bounded contents; preserve explicit admitted symlink policy. Apply the same policy to release metadata/checksum/copy paths, not only this first FIFO. Return a named refusal with a next action rather than waiting for another process to open the FIFO. Regular files on a parked filesystem may need a separate bounded worker/deadline; a file-type check alone is not proof of bounded remote-volume I/O.

MEDIUM R2: release.flip at internal/release/release.go:316 commits previous before current. The owner's new synchronous-error recovery handles a returned rename error, but cannot run when the process stops between these commits. The diagnostic uses the existing rename injection point to abruptly unwind just before current rename, then reads the on-disk links. Both are releases/rt-v2; original rollback target rt-v1 has been lost from previous. No kill signal or foreign process is used. Use a durable flip intent and restart reconciliation or one atomic active-pair representation. Restart must restore/finish the intended flip and retain the original target; retrying with two identical pointers is not rollback. The test's panic is a modeled abrupt-stop boundary, not a real power-loss measurement or fsync durability proof.

The version/head binding, inherited session lock, current-release restriction and synchronous flip-error repair in this successor are acknowledged; older deficiencies corrected by this source are not repeated. The two FIFO witnesses remain identical to the historical fb2 tests. The new rollback witness is an independent recovery requirement with exact observed links. Evidence under projects/zero-employee/evidence/zeo-rt/sow277-20261012 contains original race output, three witnesses, admission, complete queue/release log, run script and checksums. Return both findings to zeoarchitect and Council for a small corrective PR and exact-source requalification.
