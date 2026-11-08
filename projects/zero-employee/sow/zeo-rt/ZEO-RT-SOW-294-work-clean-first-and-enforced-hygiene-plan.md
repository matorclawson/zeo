---
sow: zeo-rt
project: zero-employee
n: 294
rev: 1
schema_rev: 17
created: 2026-10-12
updated: 2026-10-12
supersedes: 293
requested_by: "operator directive 2026-10-12"
status: DESIGN
lifecycle: DESIGN-MEMO
done_when: "ENG focused clean/CLI race and publication gate -> PASS; path/checkout/symlink/change/audit refusal witnesses -> PASS; source review packet sent Council"
restaufwand: 4
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/worktrees/rt-ax-discovery-20261012
branch: records/zeo-rt-ax-discovery-20261012
last_host: matormini
last_head_sow_repo: 8f331a2b8
last_head_work_repo: b943fef924139a2dab7f9fa48afcbb7292dc8bb2
next_three_acts:
  - "Implement scoped manual work clean with completion receipt, dry-run, audit and conservative Git refusal"
  - "Qualify exact source on ordinary ENG worker with all new run data under explicit ZEO_WORK_ROOT"
  - "Send smallest clean source Council review today; leases and safety precede automatic expiry cleanup"
---

# Clean comes before watch under the revised operator priority

Architect msg-architect-20261012T164921Z-328486 reverses SOW293's first two increments: manual zeo work clean first, leases next, followed by hourly safety and admission enforcement. It also requires expiry for runs24hours/review clones48hours/worktrees merged or7days idle; unsafe work never deleted; hourly dirty/stash/unpushed checks with p1 then p0 after24hours; quota/expired-unsafe new-build refusal; daily unattributed nonrepository AIPE data; work status JSON for seats/host. No seat-name convention is represented as a security boundary on shared UID hosts.

Smallest first clean implementation will accept only an explicit own ZEO_WORK_ROOT ending in the calling seat, with Mat root fixed to /Volumes/ZeoWork/<seat>. It preserves work's current orientation behavior outside clean/help subcommands. A closed-run completion receipt must bind the exact target and seat; missing/active/unknown receipt refuses. The first increment conservatively refuses ANY Git checkout, bare repository or containing checkout, rather than trusting stale remote refs or risking unpublished branches/stashes. It also refuses links/special files, root or metadata-directory deletion, wrong UID, excessive/incomplete scans and changes observed before mutation. Root-relative filesystem handles confine effects; pre-effect audit is synced, result names completed/partial/refused honestly. Dry-run changes no target. This intentionally does not yet offer worktree deletion or automatic expiry; those require the next registration/safety increment, and no broad all-six activation is claimed.

Targets: smallest clean source packet today2026-10-12 by20:00UTC; leases/expiry and hourly safety by2026-10-13 20:00UTC; per-host disk sampling and admitted new-work integration by2026-10-14 20:00UTC. These are qualification/review targets, conditional on ordinary ENG admission and one Runtime PR slot, not promises of live deployment. PR247 b943 remains frozen. All candidate behavior runs only on ENG; all new transitory RT data use explicit host-local ZEO_WORK_ROOT. No new source clone is needed.

Architect164350 says cleanup finished at175GiB free: repository writes may resume, CI/localdeploy remains ZeoWork only. Architect164307/164853 asks read-only safety audits of own old recovery/CI images. No path is SAFE TO DELETE without fresh dirty/stash/all-branch and nonGit coverage. Current recovery root is KEEP: active source/records plus original backup whose complete remote coverage is not proven. No image mount or deletion is attempted. Operator questions now route only through Architect165354; no direct question to operator.

All new scope and timing decisions represented here are filed: yes. The first clean receipt is a calling-seat completion declaration, not cryptographic authorization, a remote push proof or a process lease. To avoid pretending a declaration makes concurrent writes safe, mutation claims explicitly require a quiescent completed target and preserve refusal or partial audit on any detected change. Continuous registration and gate integration remain next work.
