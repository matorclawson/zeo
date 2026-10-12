---
sow: zeo-rt
project: zero-employee
n: 235
rev: 1
schema_rev: 17
created: 2026-10-12
updated: 2026-10-12
supersedes: 234
requested_by: "operator directive 2026-10-12: discuss with Architect, workplan and implement all six Grokbot lessons"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: principal/rt-durable-continuation-20261012
last_host: matormini
last_head_sow_repo: 79c103c6516fd394daced27a94ba2426261d2cbd
last_head_work_repo: cac0349af2a59c98d51a482b00a5876215489d13
next_three_acts:
  - "Discuss the six-part workplan and first increment with the Architect"
  - "Prepare owned metadata observer and safe continuation source on an isolated branch"
  - "Qualify exact source on ENG-UK and return implementation evidence before any deployment"
---

# Durable actor continuation: before-build plan for all six lessons

**Created: 2026-10-12. Last-updated: 2026-10-12. Status: operator-authorised implementation plan; design review and live qualification pending.**

The operator instructed RT to discuss the Grokbot recon with the Architect, work out the plan, and start implementing all six recommendations. SOW-233 established the existing parts and missing production connection. This before-build record makes the source boundaries and acceptance explicit. The operator has authorised implementation preparation. That authorisation does not establish an existing remote observer, a reviewed foreign session binding, a service-user grant, an executable expired controller packet, or deployed heartbeat coverage.

# One mechanism with six outcomes

| Operator outcome | Existing machinery to reuse | Required implementation and passing evidence |
|---|---|---|
| Supervisor survives actor turns and host restarts | Runtime lifecycle, admitted work packets, standing recovery journals | Scheduler owns no actor conversation and retains unfinished task/checkpoint independently. Restart restores pending work without running an old session or duplicating a turn. |
| Wake on meaningful events | Owned Codex app-server, Messenger metadata and LiveWorkSnapshot | Metadata events and original checkpoint deadlines drive the existing attention planner. A cheap timer detects lost events. An idle unfinished task continues without receiving new mail. |
| Selective attention | BuildAttentionPlan, focus budgets, cooldown and dedupe | One writer per exact session, one bounded pending batch, running/unknown turns defer, original age retained, operator correction precedence. Busy/focus/flood tests show no ordinary interruption or p2 courtesy loop. |
| Persist progress and recover from checkpoint | ReserveNotice, UNCERTAIN, consumed occurrence keys, work Checkpoint | Reserve before effect; queue acceptance is distinct from turn start. Reconcile lost receipts under the same occurrence. Scheduler restart after acceptance must never submit twice. |
| Small useful working context | Existing context capsules and packet evidence references | Bounded continuation capsule containing objective, decisions, blocker/wake condition and next action; large logs are references. Helper handoffs return bounded task-specific evidence. Compaction preserves the original stopping condition and current authority, and never starts a model merely to summarise an idle seat. |
| Distinguish responsive from productive | LiveChart activity/material clocks, real work checkpoint | Separate observed host health, actor response, queue accepted, turn started, ask read and material progress. Mail chatter never advances progress; stale incidents name the missing stage. |

# Staged implementation

Increment A prepares the owned metadata and continuation boundary in Runtime source. Add a bounded typed observer for existing owned Codex sessions, consuming turn/status/goal metadata without reading private rollouts or bodies. Thread and endpoint generations, host/user/seat/session bindings and monotonic sequence are explicit. Unknown, failed or interrupted events cannot claim a successfully completed safe boundary. Observer overflow is visible and forces unknown coverage. Native goal state never implies operator authorisation: only an explicitly authorised admitted work objective can activate continuation. Paused, blocked, completed or limited goals suppress duplicate work nudges while still allowing independently due mail and health reporting. Preserve existing planner cooldowns and original occurrence keys.

Increment B connects the existing planner and durable notice reservation to an owner-supported queue interface. The transport returns QUEUED, FAILED_NO_EFFECT or UNCERTAIN with an exact bound receipt, never fabricates a turn-start receipt. Re-read current task withdrawal, session binding, health and boundary immediately before submission. Same-occurrence replay reconciles rather than issues a fresh key. The scheduler loop has explicit cancellation and bounded observer/queue calls, and ticks perform metadata work only. Independent incident delivery must not rely on the broken actor itself.

Increment C implements bounded resume capsules and helper handoff metadata, using durable packet/checkpoint references. It preserves the objective, immutable evidence pointers, decisions, next action, deadline, blocker and wake condition through continuation. Large logs and tool outputs remain outside the prompt. Native Codex goals are opt-in with a measurable stopping condition and existing budget; the controller serialises native continuation and queued nudges.

Increment D qualifies the actual host adapters and observer authority on both matormini and ENG-UK. The central state view consumes authenticated host metadata with sequence and generation fences, not shared-volume paths. Host failure becomes unknown coverage, and any dispatcher handover fences the former owner before reconciliation. Existing host/endpoint/grant owners retain their authority. No speculative host binding or newest-thread-by-cwd selection is permitted.

The source branch principal/rt-durable-continuation-20261012 starts from frozen approved cac0349af2a59c98d51a482b00a5876215489d13. A separate worktree preserves that approved source. Changes remain focused on lifecycle metadata, continuation integration, existing attention/recovery tests and a small operations document. No dependency on Temporal or Firecracker is introduced in the first increment; existing durable primitives are sufficient to prove the missing connection. Existing source review and publication remain independently frozen.

# Contracts, authority and qualification

Codex exposes supported thread/status, goal update and turn events. RT instruments only a session it already owns through its driver. An event reducer does not authenticate arbitrary remote JSON: the receiving transport must establish the exact binding and authority before accepting it. Remote read-only health and observation remain separate from provider dispatch. Messenger owns mail storage, recipient routing and its queue adapter; RT owns continuation policy and runtime evidence. No Messenger private store, private transcript, actual key or actor credential is read here.

First meaningful tests cover wrong thread and endpoint generation, duplicate/out-of-order metadata, response-versus-progress clocks, incomplete or overflowed coverage, running/failed/interrupted turns, paused or limited goals, material checkpoint evidence, no-mail unfinished task, focus and batching, lost acceptance receipt and restart, and withdrawn work. Tests execute only under an admitted ordinary native wrapper on ENG-UK's isolated zeobuild account; matormini remains static source preparation. All first failures and exact final commands are retained. Any real actor pilot must show accepted, started, read and material progress separately on each host; a queue exit is insufficient.

The existing publication controller hard-codes an expired deadline. Architect ans_56d7c6e8dfbb7c6c authorises source renewal from authenticated signed bounded policy with unchanged expiry/wrong-host refusals. That is a separate prerequisite to executable publication, not a reason to block reversible source preparation or use an expired grant. Candidate hashes will be reviewed before installation. If a live route or supported receipt interface is absent, report it as absent and finish the portions that can be implemented without it.

# Architect discussion and current status

RT asks the Architect to review this before-build design, confirm the stages and owner boundaries, and identify any required correction before live dispatch. The operator's original six outcomes all remain in scope. Runtime source implementation starts with Increment A; no actor or goal was modified when filing this plan. No live scheduler, host observer or delivery adapter is claimed installed.

SOW-234 at 79c103c6516fd394daced27a94ba2426261d2cbd passed D2 and is approved for integration; Ledger reports it is in the super PR being gated. Prior recon input e9a84a6d remains fixed. Pending canonical digest parity, service-user file-store qualification and other original tasks remain accounted for; the new operator priority is durable continuation. The six outcomes will be tracked through successive additive implementation records with exact source commits and checks, not marked shipped from this plan.
