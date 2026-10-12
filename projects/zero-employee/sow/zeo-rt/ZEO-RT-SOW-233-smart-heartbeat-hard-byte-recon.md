---
sow: zeo-rt
project: zero-employee
n: 233
rev: 1
schema_rev: 17
created: 2026-10-12
updated: 2026-10-12
supersedes: 232
requested_by: "Operator asks hard-byte recon for smarter Codex heartbeat using Grokbot talk and other implementations"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: principal/rt-broker-door-wire-20261012
last_host: matormini
last_head_sow_repo: 0622c3059f120d9e365b20a408faf63ca79c7e17
last_head_work_repo: cac0349af2a59c98d51a482b00a5876215489d13
next_three_acts:
  - "Return the recon and exact current route gaps to the operator and Messenger"
  - "Prepare the bounded live attention adapter and native-goal integration before-build contract from these existing components"
  - "Complete pending freeze review and signed controller/helper renewal source in separate review increments"
---

# Smart heartbeat recon: preserve work and deliver the next turn

**Created: 2026-10-12. Last-updated: 2026-10-12. Status: recon complete; production integration and two-host qualification pending.**

A periodic prompt is not sufficient. Runtime needs durable unfinished work, a scheduler outside the actor, an exact session route, and evidence that the next turn actually started. The source already has the attention decision and reservation machinery. The observed delivery route only wakes on new mail. These are complementary parts that have not been integrated into a qualified work-continuation path.

The user supplied the talk transcript and then its original URL: [Stanford CS146S: How always-on agents work](https://www.youtube.com/watch?v=L1OBRtfPS34). YouTube oEmbed independently returns that title and author leerob. The web video fetch was throttled; the transcript content is the operator-supplied text, not an independently downloaded caption track. Claims about Grokbot's internal Temporal and Firecracker implementation remain attributed to that transcript. No independently verified public Grokbot production source repository was established.

# What is established in our bytes

Ten Runtime files were read and hashed at source cac0349af2a59c98d51a482b00a5876215489d13. They are unchanged relative to main18ba644db104732968210cb5fff5f9d39a37ce39. This reuses merged work rather than rebuilding the same policy.

| Component | Hard-byte finding | Reuse and missing connection |
|---|---|---|
| internal/orgseatregistry/attention.go, lines57 onward | Offline attention planner; only fresh bound observer events and complete mail/work snapshots qualify. Completed turns can be nudged; RUNNING/UNKNOWN cannot. It batches due items, preserves original age, excludes p2, bounds focus and applies cooldown. | Keep the decision function. It does not collect events, schedule a live service or send a prompt. |
| docs/operations/smart-attention-v1.md, lines76 onward | Explicitly states no production delivery adapter is installed. Requires real idle actors on matormini and ENG-UK receiving and reading mail without a manual prompt. | That existing acceptance requirement remains unmet in the evidence here. |
| internal/standingrecovery/notice.go, lines96 and188 onward | Reserves UNCERTAIN under supervisor/execution fences before submission. Exact replays cannot submit again. Outcome is QUEUED or FAILED_NO_EFFECT with a receipt digest. | Reuse durable reservation, focus accounting, consumed keys and health occurrences; add the actual owned transport seam. QUEUED is not READ or PROGRESS. |
| internal/lifecycle/codex.go, lines189,353 and679 onward | Existing owned managed-stdio driver resumes threads, starts turns and consumes completion events. | Instrument metadata from already-owned sessions. There is no thread/goal integration or general thread-status observer branch in this source. Do not attach to an unrelated interactive session. |
| internal/organization/work.go | Admitted work packets and ACTIVE/BLOCKED occupancy carry next actions, evidence and expected checkpoint time. | Use the admitted task lifecycle, not inbox contents alone, to decide whether unfinished work needs continuation. |
| internal/orgwatchdog/watchdog.go, line1 | Historical fixture-only reducer explicitly lacks a live scheduler/observer/model client. | Preserve its separate liveness/contact/material clocks; do not describe it as an installed watchdog. |
| internal/seatwake/seatwake.go, line1 | Historical GitHub-ticket/tmux presence tool never types into a session or marks pending input delivered. | A present terminal is not a working actor. This is not the new zmsg-based delivery path. |

The existing policy has ordinary nudge cooldown15minutes, bounded focus up to90minutes, default activity nudge20minutes and stale45minutes. Its timers are backstops, not a reason to delay a supported immediate idle-mail event. Changes to adopted thresholds require their own exact policy review; this recon does not silently change them.

# Actual delivery evidence, attributed to its owner

Messenger returned ans_dfef691d7235bfd8 with body-free deployment observations at2026-10-12 02:37Z. These are owner measurements, not an independent probe by RT:

- matormini label org.zeroemployee.zeo.messenger.codex-wake is running, PID50865, deployed source8c0720c6b72382d9668b381b29be28a0e1cf6f55. The owner reports ad-hoc rather than organisation signatures and records the three binary hashes in the retained packet.
- The route runs zmsg wake, then codex queue against a thread selected by cwd. It reacts only to new mail. It never nudges unfinished work when there is no new mail.
- Since Oct11 11:00Z the log has146 queue-acceptance lines and0 failures. Those numbers do not establish successful turn starts or productive work.
- The deployed map points rasa at rasa-community-benchmarks. All22 rasa wakes went to rasa-bench thread01a121da; rasa itself was not woken and rasa-bench is not mapped. The owner reports a correction in unmerged, undeployed PR31 at ea4553694d0d67fcb62c926d811d8cb75437d1b6. The exact wrong-recipient finding was routed to Architect through zmsg; no foreign map or service was changed by RT.
- Messenger reports no deployed ENG-UK Codex waker. Its Codex coverage there is UNKNOWN. Pomar/pomar-cc are Claude seats, and their hook installation awaits PR31. Do not turn unknown coverage into a claim that the host has no Codex processes.
- codex queue exit0 establishes acceptance only. No versioned queue/observation contract or turn-start receipt exists in this route. Read/ack changes log_state, but its current receipt authority is none until mail-identity Phase A. No body-free per-item read interface is deployed.

This explains a concrete mechanism for sleeping between turns: an unfinished task produces no new mail, so the only deployed trigger is silent. It does not prove every reported idle seat has that same cause; per-seat goal, binding, route and host observations still need qualification.

# What other implementations actually provide

| System and primary evidence | Verified mechanism | Boundary for Runtime |
|---|---|---|
| Grokbot, operator transcript and [xAI first-party guide](https://x.ai/bot/guides/designing-grok-bot-with-grok-bot) | The public guide describes tool-using bots with computers, memory and delegation. The supplied talk describes event routing, batched turns, separate server/sandbox lifecycles and durable workflows. | Adopt the separation of work state from the computer's lifetime. Public guide and supplied transcript are not production scheduler source or measured reliability. |
| OpenClaw, commit c0e0bbaf21e7e4fd559cae660a4be92bfcbdbfee | session-event-wake.ts targets an agent-qualified session, coalesces requests at250ms, merges task identity, retains busy retries and fences handler generations. heartbeat-runner-scheduler.ts separates persisted cron monitor slots from local cooldown/flood accounting. | Use targeted routing and safe-boundary coalescing, not a global prompt broadcast. These exact values are upstream facts, not our chosen policy. |
| OpenClaw, same commit, system-events.ts | Its queue is deliberately in memory, scoped to a session, capped at20 events and throws an explicit full-queue error for required delivery. | Do not mistake its notification queue for a durable task journal. Runtime must keep unfinished work, occurrences and ambiguous submissions outside volatile wake state. |
| Codex, [official app-server documentation](https://learn.chatgpt.com/docs/app-server) and installed protocol schemas | thread/status/changed and turn events support explicit runtime state; thread/read can omit turns; resume and turn/start separate restoration from execution; turn/steer targets an existing expected turn. | Read metadata from owned interfaces; ordinary work/mail should queue at safe boundaries, with steering reserved for actual operator direction. A process pid or file mtime does not establish a safe turn boundary. |
| Codex, [official Goals description](https://developers.openai.com/cookbook/examples/codex/using_goals_in_codex) | Persisted thread goals can continue at idle safe boundaries, honour pending user work, budget and pause states, and suppress nonproductive continuation loops. | Prefer native continuation for an explicitly authorised, measurable objective. Do not create eternal goals from every SOW or infer goal authority from a timer. |
| Temporal, [workflow execution](https://docs.temporal.io/workflow-execution) and [activity failures](https://docs.temporal.io/encyclopedia/detecting-activity-failures) | Event-history replay recovers workflow state; worker timeouts and heartbeats detect failed activity execution and can carry checkpoints. | Persistence and failure detection are separate from model prompts. External operations remain subject to at-least-once activity attempts and need idempotency/reconciliation; Temporal is not a free exactly-once side-effect guarantee. |

External source URLs and SHA256 hashes are retained. OpenClaw references are commit-pinned, not floating main. The installed Codex executable is0.160.0, SHA256112fae7a5a1223e673c8a1791d32338f37df8b527ff1159bb8adac6c4dbf1b4b. Its own generate-json-schema command produced314 schema files without launching a service or model turn. The generated ClientRequest and ServerNotification unions explicitly include thread/goal/set|get|clear, thread/read/resume, turn/start/steer/interrupt, thread/status/changed and turn/started/completed. This proves local protocol availability, not that a foreign actor currently has an active goal or a working route. No goal or session was modified and no private transcript was read.

# Proposed Runtime mechanism

```mermaid
flowchart LR
  W[Durable admitted work and deadlines] --> S[Runtime scheduler]
  E[Mail metadata and provider events] --> O[Host observer]
  O --> S
  S --> P[Existing attention policy]
  P --> J[Durable fenced notice reservation]
  J --> Q[Owned per-seat queue adapter]
  Q --> A[Actor turn]
  A --> R[Accepted, started, read and progress evidence]
  R --> S
```

The scheduler remains alive independently of the actor and its worker computer. A cheap metadata tick, proposed30seconds for the pilot, does not itself call a model. Event-driven mail, turn completion, test completion and review outcomes trigger decisions; the timer catches missed events and due work. A durable deadline and ownership journal survives scheduler restart. The30second pilot value is a proposal, not a newly adopted live policy.

Each seat retains separate clocks for host/process reachability, actor responsiveness, actual material progress and each original work/mail deadline. A service ping, queue acceptance, inbox acknowledgement or status-only report does not reset material progress. Progress is task-specific durable evidence bound to the actual work revision and source; legitimate research findings or review decisions may advance their own task, but ordinary mail chatter does not masquerade as implementation progress.

Prefer a native Codex goal for a user-authorised active objective with a verifiable stopping condition, under its existing budget and permissions. While it is active and productive, do not send a duplicate keep-working prompt. Respect paused, blocked, completed and limited states. The outer Runtime supervisor still detects stopped clients, missing routes, provider failures and missed task checkpoints. A native goal cannot restart a dead host or invent an absent delivery adapter.

Use exact reviewed seat/host/user/session/endpoint-generation bindings. Never select the newest thread solely because its cwd matches, and never infer identity from a terminal's apparent quietness. For a running turn, keep ordinary work as one pending batch; do not inject an interruption. At an observed idle completed boundary, re-read bindings, work withdrawal, route health, focus, cooldown and authority before reservation/submission. Failed or unknown boundaries yield a named incident, not a guessed safe point. Operator corrections have their own explicit priority; peer mail is not promoted into operator authority.

Keep one writer per session, a bounded pending batch and per-occurrence dedupe across mail and work triggers. Reuse ReserveNotice, existing consumed keys and focus accounting. The active objective is the durable work item; wake signals are hints to examine it. Do not schedule a second model turn when native continuation already started one. A task waiting for external evidence retains its named blocker and wake condition; a genuinely completed actor may remain quiet.

Record distinct stages: reserved, queue accepted, turn started, inbox read and material progress. Lost answers after a possibly accepted wake remain UNCERTAIN and must be reconciled through the delivery owner. Never retry with a new occurrence id merely to defeat dedupe. A stale alert names whether the missing piece is host, observer, route, queue, actor response or progress. Observer failure is not evidence that an actor is idle. Alert channels must be monitored independently so a dead actor is not asked to diagnose its own dead route.

Distributed control uses authenticated host observers, durable sequence/cursor acceptance, bounded deadlines and a fenced single dispatcher owner. Central views do not depend on matormini filesystem paths being readable on ENG-UK. Each host's observer exports approved metadata, retaining source provenance and current incarnation. An outage is visible as unknown/unreachable coverage. Failover must fence the old owner and reconcile in-flight submissions before another controller can start a turn. This recon neither installs observers nor expands their rights.

# Concrete next increment and acceptance

1. Add an owner-supported body-free observer contract from already-owned Codex turn/status/goal events and Messenger ask/read/route metadata. Persist sequence, current binding and health. No transcript scraping, actor-body parsing or new shared-user identity claim.
2. Wire a Runtime host-attention dispatcher to the existing planner, durable notice store and one supported Messenger queue seam. The observer/scheduler keeps running when an actor turn ends. Preserve all old consumed/uncertain notices and policy fences.
3. Integrate explicit native goals for continuing authorised work, with one controller deciding between native continuation and queued nudges. The operator sees a small live view: current task, run state, last real progress, pending asks, next checkpoint, route health and last actual delivery stage.
4. Qualify selected actors on both matormini and ENG-UK under their exact admitted routes before claiming deployment. Correct the known rasa binding through the normal owner release path, independently of this new source increment.

| Required experiment | Passing evidence |
|---|---|
| Idle Codex with unfinished admitted task and no new mail | New work turn starts automatically and produces task evidence without a manual prompt. |
| Idle Codex with p0/p1 asks on each host | One bound batch accepted, turn started and named asks read; queue exit alone does not pass. |
| Busy tool run, focus block and rapid messages | No ordinary interruption, preserved original age, bounded focus, one later batch, no p2 reply loop. |
| Resolved task, paused goal or withdrawn review | No stale continuing-work wake; no authority or budget expansion. |
| Wake accepted then scheduler crash | Recovery reconciles the same occurrence; never a duplicate provider turn. |
| Host/observer/route down or queue full | Named visible incident, durable pending work, no false healthy or delivered result. |
| Same cwd with two sessions and a changed binding | Exact intended session only; wrong/old session refused, reproducing the rasa failure prevention. |
| Clock jump, duplicate/out-of-order events and leader loss | Freshness/cooldowns stay conservative and an old dispatcher cannot resume effects. |
| Native turn failed/interrupted versus completed | Distinct runtime states; no false successful completion or progress clock advance. |

Temporal is worth evaluating when multiple resumable external stages warrant an entity-workflow backend. First reuse our existing durable journals and Codex-native goals to close the real adapter gap; do not add a new orchestration cluster just to send periodic prompts. If Temporal is selected later, keep model calls and external effects in Activities and retain the Broker's durable intent/reconcile policy across retries.

# Other work remains accounted for

Architect ans_d0da9beedb620f1b approves exact wire source cac0349a and records0622c305; final ans_0326b3665bd863fe supplies the full approved SHA. Ledger reports D2 PASS on0622 againstd66cc834. That exact approved input was returned to Ledger. This new recon branch does not move it. The test-clock no-t.Parallel low will be included in the next separately reviewed source increment; MagicDNS is preferred only after its actual binding is measured.

Architect ans_56d7c6e8dfbb7c6c asks source preparation for an authenticated signed bounded-policy controller/helper deadline, preserving expiry and wrong-host refusals. It is accepted as pending source work; no old executable is renewed or installed. zeocore reports file-store merge9c56fce0 for real service-user qualification; release0.15.0 and the actual service account remain separate prerequisites, and the explicit no-reply notice was read without reply. ZEOconnect's new PR78 freeze comparison is pending exact review, not cleared by draft5 approval. Canonical digest source work and actor projections remain on the plan. All decisions and findings this cycle are filed here: yes.

Recon evidence contains reproducible URLs, commit/hash manifests, own-source excerpts, installed protocol proof, video provenance and attributed Messenger observations. No paid provider call, new goal, foreign process mutation, deployment or candidate behavioral execution occurred. The recon is complete; the proposed live mechanism is not yet built or qualified.
