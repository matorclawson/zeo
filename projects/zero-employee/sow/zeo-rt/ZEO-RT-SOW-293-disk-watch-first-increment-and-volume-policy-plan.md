---
sow: zeo-rt
project: zero-employee
n: 293
rev: 1
schema_rev: 17
created: 2026-10-12
updated: 2026-10-12
supersedes: 292
requested_by: "operator directive 2026-10-12"
status: DESIGN
lifecycle: DESIGN-MEMO
done_when: "ENG focused disk/CLI race and publication gate -> PASS; real read-only volume sample + restart/dedupe tests -> PASS; exact smallest-source review packet sent Council today"
restaufwand: 4
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/worktrees/rt-ax-discovery-20261012
branch: records/zeo-rt-ax-discovery-20261012
last_host: matormini
last_head_sow_repo: 92339c6279a4b8d9a7aadf12cdf2554fe3cc24fb
last_head_work_repo: b943fef924139a2dab7f9fa48afcbb7292dc8bb2
next_three_acts:
  - "Implement bounded native disk status/watch/help/doctor, ownership/placement diagnostics and full-disk check"
  - "Qualify exact source on ordinary ENG worker with all new run data under explicit ZEO_WORK_ROOT"
  - "Send smallest source Council review today; keep one Runtime PR and sanctioned clean as second increment"
---

# Disk pressure becomes the next Runtime feature

Operator via Architect msg-architect-20261012T160321Z-4e72c2 requires a per-host built-in zeo disk watch, five-minute samples, warn at85percent or under100GiB with p1 ownership requests at most once per6hours, critical at95percent or under20GiB with p0 owner/Architect requests, and full under2GiB refusing new gates/builds with a named reason. Registered paths/worktree metadata attribute top directories; unknown ownership goes to Architect. Report sizes/mtime age/clearance hints, largest first, but never delete through watch. Stable JSON/help/doctor is required and feeds App through the future admitted catalogue door.

Before implementation: reuse the existing clean RT checkout, branch zeo-rt/disk-watch-20261012 on approvedb943fef9, without a full clone. First smallest source increment: native read-only per-volume capacity, bounded owned-directory measurements with explicit incomplete coverage, versioned status/help/doctor JSON, a five-minute watcher with persistent cooldown/notice reservations and idempotent native Messenger sends, placement warnings and a named full-disk check for participating gate entrypoints. No claim a new CLI pauses every foreign DT/App gate: those entrypoints need explicit adopted integration. Missing volume/identity/coverage is unknown, never healthy or zero. Owner attribution is reviewed explicit registration plus existing worktree owner data, never guessed from a shared UID. No file content, private transcript, goal body or key read.

Latest placement directives162536/162541 supersede the earlier no-move wording: AIPEMedia1 contains repositories/branches/worktrees only. ZeoWork contains transitory CI/review/build/deploy/render/cache/log data under /Volumes/ZeoWork/<seat>/. New RT runs use explicit ZEO_WORK_ROOT=/Volumes/ZeoWork/zeo-rt; no symlink. Flag likely misplaced CI-type data on AIPE by bounded names/purpose/non-checkout evidence and suggest the caller's owned work root. No autonomous move. Existing migration waits for Architect cleanup-finished signal; authoritative results go into git/records before transitory cleanup. On ENG, explicit local work root must not assume Mat's mount is shared.

Sanctioned zeo work clean from162725 is the separate second increment: explicit calling-seat root only, no symlink escape, no dirty/unpushed checkout removal, versioned --json/--dry-run and durable audit. Ownership uncertainty refuses. It is never called automatically by watch. This is substantive deletion safety/identity work and should not enlarge the smallest watcher PR before qualified semantics. Preserve reviewed PR247 b943 head as immutable input; one Runtime project PR remains. First reviewable source packet is targeted today2026-10-12 by20:00UTC, subject to actual ordinary worker admission and PR slot. No live watcher/service/gate-wide pause is claimed by a source test.

Urgent cleanup is completed and then stopped per Architect162012. Removed only35 clean own merged publication/review clones (each HEAD checked as ancestor of current gold),2 clean own merged365 worktrees through git worktree remove,4 superseded own source bundles whose committed proof digests matched. Active/uncommitted/golden/shared/media remain. Own clone logical3,477,798,912 bytes plus bundles126,321,372 and two29,600KiB worktrees; shared-volume df available4,252,475,392 ->69,936,107,520, delta65,683,632,128 including concurrent other-seat cleanup, never attributed solely to RT. Original8GiB preservation backup retained: complete remote archive coverage not independently verified. No ZeoWork move under the earlier instruction. A rm-f command style was automatically rejected before execution; exact Git operations and hash/owned-path guarded safer deletion subsequently succeeded, with no pending blocked paths. No more deletion after reading the stop order.

Scratch proof remains isolated and unfulfilled: existing membership permission created private ORG repository1415829643 with admin; no quality/updater rule created. apps/mator-approver actual404 is now owner-confirmed not-created, public once operator Part1step1 completes. Gold proof_gate stays unchanged. Architect final ans_f663a48833019961 allows interim scratch placeholder context council/approve with no App bypass and later actual issuer re-read; this new limited proof must be explicitly labeled and never substitutes for the production approval identity. All prior e0 offline approvals and sourcePR247 approvals remain narrow and frozen.

All priority/cleanup/volume/feature and identity decisions represented here are filed: yes. The original six-part continuation source remains merged, but actual two-host observer/dispatcher/service activation is still unfinished. Disk watch extends resource health, never replaces actor progress or wake-route proof.
