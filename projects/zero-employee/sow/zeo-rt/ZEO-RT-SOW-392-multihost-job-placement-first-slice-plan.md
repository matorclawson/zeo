---
sow: zeo-rt
project: zero-employee
n: 392
rev: 1
supersedes: 391
schema_rev: 17
created: 2026-10-13
updated: 2026-10-13
requested_by: "operator directive 2026-10-13"
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
branch: records/zeo-rt-clean-corrected-20261012
last_host: matormini
last_head_sow_repo: 2cdde2dd8fe50a740d2a5da8c85e16239d65b59b
last_head_work_repo: 2cdde2dd8fe50a740d2a5da8c85e16239d65b59b
status: HELD
lifecycle: HANDOVER
done_when: "Reviewed built-in zeo job run places concurrent ENG jobs by atomic capacity and refuses Mat protected-window fallback; actual logs artifacts exit and CPU receipts return -> native gate PASS"
restaufwand: 5
restaufwand_unit: steps
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "First-slice design must agree exact Pomar runner and reservation interface; existing exclusive queue cannot qualify parallel placement"
next_three_acts:
  - "Send design and exact capacity reservation runner questions to Architect council and Pomar"
  - "Implement after owner interface agreement, preserving one open Runtime product PR and admitted source route"
  - "Qualify concurrent placement protected-window host-loss and results accounting on ENG before any first-slice use broadcast"
---

# Runtime owns capacity-based job placement

Created: 2026-10-13. Status: HELD on exact provider interface and design review, source preparation authorized. Architect request msg-architect-20261013T111412Z-c42385 quotes the operator and explicitly supersedes the route request. First slice today: built-in zeo job run, ENG-UK and policy-controlled Mat fallback. Pomar supplies runners and capacity. Future Pomar VM hosts use the same boundary.

Seats submit command argv with SOW and authenticated seat, immutable source and requested resource class. Scheduler chooses host by actual fresh capacity and atomic claims across all admitted callers. Parallel jobs may fit on one host; a host-exclusive lock or load average alone is not this contract. Mat is the operations host, last resort only, never in protected windows. Today's governing conservative window is 12:45 through14:45 UTC from msg-architect-20261013T110637Z-c3eb0d and route ask, which contains the class13:00 through14:30. Unknown policy or capacity refuses placement, never silent local execution. Every job records SOW, seat, host, wall duration and CPU seconds for compute-minute costing, with exit, streamed log and verified returned artifacts.

Live source recon: internal/pomarci/client.go documents a control-socket CI attempt client with pinned signed results, bounded named output.log and a fixed make verify command; this does not already implement general argv multi-host placement. internal/localci/worker_admission.go explicitly states it is an admission gate, not a scheduler, and retains durable worker custody; reuse must not mislabel it. cmd/zeo/capacity.go manages provider model capacity policies, not machine CPU job admission. A new job boundary must be separated from those meanings. Existing installed ENG shared host-lock no-op passed, but operator parallel admission rules forbid turning that legacy exclusive queue into the scheduler backend.

Design will compare central durable placement with atomic Pomar reservations against provider-led placement; recommend Runtime placement journal with provider-owned atomic capacity and exact attempt identity. Unknown-start timeout must reconcile the same key rather than resubmit on another host. Pinned runner results and completed process accounting bound outcomes; lost host becomes unresolved attempt until nonexecution or safe termination is proven. No guessed capacity export, unsigned-success substitute or foreign private-store introspection. Actual CPU unavailable remains explicit, never zero-cost. Protected-window policy checked both before claim and dispatch.

First increment fits behind current single open RuntimePR249. No second product PR, source merge or installed verb promised until design, exact interface, native qualification and ordinary source review route are satisfied. Prepare source independently when exact provider contract permits; no production install implied. Bootstrap359 and schema380 remain paused with exact receipts, not abandoned. All task-switch and provider-contract blockers filed: yes.
