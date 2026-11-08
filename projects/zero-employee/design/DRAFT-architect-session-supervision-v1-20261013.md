---
design: architect-session-supervision-v1
project: zero-employee
genre: design
created: 2026-10-13
status: OPEN
---

QUESTION: How should Runtime supervise the always-on Architect without restarting live work, duplicating a session or creating a second goal ledger?

APPROACHES:
- name: A resident launchd-supervised wrapper with durable session ownership
  evidence: Architect finding c0fbea44 requests KeepAlive, 30-second heartbeat, lifecycle sentinel, restart-loop guard and ESTOP. Existing docs/architect-supervisor-shutdown-20260917.md at source7de7bbd2 distinguishes OS lock loss on process death from retained durable claims and unresolved effects.
  tradeoff: The wrapper can serialize launch and reconciliation, but needs an admitted exact launch/resume adapter and actual owned-session process evidence. KeepAlive alone cannot prove that a predecessor's work stopped.
- name: An independent monitor over the current externally managed session
  evidence: docs/operations/durable-continuation-v1.md at source7de7bbd2 exports supported Codex scalar events but explicitly has no material-progress timestamp or authenticated remote contract. The Architect finding describes current Claude Code compaction, hooks and improvised loops, not an admitted Claude restart interface.
  tradeoff: A monitor preserves the current session and can alert earlier with fewer moving parts, but heartbeat loss alone cannot authorize restart or durable resume. Monitoring must remain alert-only until ownership and restart are bound.

NOT DECIDING HERE: Live installation, the production launcher and its account/custody grant, Claude hook settings, transcript recall, paid model access, a replacement goal store, or production merges. zeoarchitect owns recall, handoff, recurring jobs and the judge; its reviewer, skills, curator and ledger must be reviewed and ship together later.

## Proposed direction and byte-grounded limits

Prepare a resident wrapper with an explicit alert-only mode until the owner-bound launcher and lifecycle reader are admitted. Keep the supervised wrapper resident during ESTOP or restart-loop hold, rather than exiting repeatedly under KeepAlive. Runtime owns the lifecycle and liveness adapter; zeoarchitect owns deciding when and what to work on. This is a proposal, not installation authority.

The input finding was read in full and independently hashed c0fbea44ac7fe9a45fcf13884ef0d9c34033e1eed799e5ff76cc668e439be510, retained in evidence/zeo-rt/sow411-20261013. Its Hermes source8f81791172 is owner-reported; Runtime has not independently audited that checkout here and adopts no Python code. Port the invariants. No Honcho or outside transcript service, in-process fork, Python RPC kernel, or unreviewed self-writing skill loop.

Existing Runtime source7de7bbd2 has immutable SupervisionPolicy and held supervision events in internal/lifecycle/supervision.go. These coordinate governed endpoints; they are not evidence that the current human Claude terminal is a managed endpoint. docs/operations/durable-continuation-v1.md:9 states that completed turns do not prove material progress; :17–19 treats missing or stale goal observation conservatively and does not create goals; :23 requires one writer per session and retained uncertain dispatch. docs/architect-supervisor-shutdown-20260917.md:36,63 retains unfinished claims after unknown effects or process death. Reuse those principles and the admitted ownership layer; do not make a new launcher bypass it.

Seat-ledger design v7, One writer and atomic focus changes, proposes one internal Runtime store and a seat transition with ref CAS. Its CLI and live service are not adopted merely because the design was reviewed. The supervision journal below contains operational evidence and references, not an independently writable ACTIVE/DONE board.

## Explicit owner binding before effects

The binding must name the immutable authorized SOW reference, seat, actual native UID and host, session/provider identifier, supervisor and child incarnation, signed executable/release, fixed argv, cwd, bounded environment and internal state root. It must identify the current session's owner, exact launch/resume and read-only status adapters, supported safe turn boundary and durable accepted/started/completed receipt semantics. A session title, stale PID, transcript string, elapsed time or same-UID seat name is insufficient.

Runtime asked the Architect for the exact existing launch/resume/lifecycle binding in ans_138467ceac3b24d4. Before it is supplied and validated, status says launcher-binding-missing and allows observations and deduplicated alerts only. No arbitrary shell command is accepted from jobs.json, the SOW text or a remote message.

State, sentinel, ESTOP, attempt journal and alert outbox must be under the admitted native user's private internal home on the system volume, independent of ZeoWork/AIPEMedia1. Validate UID, directory identity, permissions and no symlink traversal; no new account or hardcoded foreign HOME. The supervisor cannot rely on Messenger's external volume as its sole failure alert path. The independent-channel binding remains separately required under Runtime SOW393; an outbox alone is not proof an operator was alerted.

## Liveness, progress and supervision evidence

Emit a supervisor observation every 30 seconds. It binds the current incarnation and monotonically increasing sequence to supported owned-session observations. The observation separates supervisor-alive, process-alive, provider-responsive, turn-boundary and last material-progress reference; missing fields are UNKNOWN. A supervisor writing its own timestamp is not an Architect heartbeat. The actor heartbeat must originate from the admitted actor adapter, which may remain unavailable in alert-only mode.

Propose stale after 90 seconds without a valid current-incarnation actor heartbeat, checked independently of the model loop. Use local monotonic elapsed time for one running observer. After restart, wall-clock regression, a boot change or unknown coverage, return freshness-unknown and reconcile; a cached timestamp cannot become fresh merely because it was read. Accept only increasing event sequences for the current binding; a replay or foreign incarnation never refreshes liveness. No raw transcript or model text enters health output.

Last real progress is a committed delivery/checkpoint or other owner-verifiable evidence reference matched to the SOW. Keep its original timestamp across polling, compaction, heartbeat writes and accepted turns. A long tool run may be healthy and progress-stale simultaneously. Progress-stale may request one safe-boundary status/judge observation; it does not trigger a process kill or a duplicate command. Preserve focus and wait-barrier semantics.

Before any spawn, persist a starting intent and append a lifecycle sentinel containing the binding, attempt id and predecessor state. A clean stop must be reconciled against exact owned-process and turn receipts; a missing clean marker is unclean-exit/UNKNOWN, not idle. Reconcile a starting intent after a crash instead of repeating spawn. If the child outlives the wrapper, new supervision attaches only to its same proven ownership or holds; a lost OS lock never clears durable custody. Signal only an exactly verified owned process through the admitted adapter. A time budget never certifies descendants or external effects as terminated.

## ESTOP and bounded restart guard

Any valid operator ESTOP file for the admitted binding prevents new starts, scheduled dispatch and ordinary continuation. Recheck immediately before each effect under the same supervisor admission fence. Read/ownership errors are a hold, not permission to proceed. Existing work is not force-killed, forgotten or marked done; observe and checkpoint at its supported safe boundary. Explicit emergency termination would require a separately admitted policy. Removing ESTOP allows reconciliation, not blind replay of pending work.

Propose a maximum of three launch attempts in a rolling 15-minute window, persisted before each effect, with bounded 30/60/120-second delays. Ambiguous start attempts count and retain their original identity. Wall-clock rollback, corrupt guard state or uncertain predecessor custody fails closed. Exhaustion enters restart-loop-held with one durable incident; KeepAlive must not reset the attempt history. Stable operation requires an explicit owner-approved reset or proven expiry under a reliable clock, without clearing uncertain work. These thresholds are review proposals, not deployed defaults.

## Goal judge and recurring jobs boundary

Goals carry an immutable SOW reference, owner, outcome, verification, stop_when, current expected seat revision and checkpoint. zeoarchitect returns DONE, BLOCKED, CONTINUE or WAIT plus evidence/next safe action. DONE requires matching delivery verification; BLOCKED names the external condition; WAIT names the barrier or next due time; CONTINUE requires unfinished authorized work and an admissible boundary. Invalid/missing judge input yields wait/reconciliation, never invented success or a new goal. Runtime records a transition only through the admitted single writer and exact revision, not by editing a local summary. Native Codex goal observation remains separate from ledger authority.

zeoarchitect's jobs.json owns the five recurring jobs and tick lock. It advances/reserves each scheduled occurrence durably before dispatch. A crash between reservation and dispatch may omit an occurrence; at-most-once does not guarantee completion. Accepted/started/unknown receipts preserve the occurrence identity and prevent duplicate dispatch. Scheduler392's trusted SSH development gate is not a model-session scheduler. Reuse resource placement only where its actual job/platform/ownership contract matches; no automatic migration of Claude to ENG or fallback into production.

Incident identity includes binding/incarnation, failure class and first occurrence; repeated ticks update observation, not repeated mail threads. [SILENT] suppresses routine success notifications only; uncertainty, outages, budget alarms and ESTOP remain visible. Per-day budget alarms need authenticated usage, time zone/day boundary, units and priced revision. Unknown usage or price is reported unavailable, never zero; no spend cap or permission to spend is invented.

## Implementation and qualification sequence

1. Confirm the launcher/lifecycle binding and independent alert route; compare with zeoarchitect's design and have Council review this supervision contract.
2. Implement deterministic decision/state transitions first, then the internal durable journal and read-only status adapter. Develop on the sequenced Runtime branch; do not open a second product PR while249 is open.
3. Add owned-child native fixtures on admitted ENG: replayed/foreign/stale heartbeats, clock rollback, busy versus stalled, safe-boundary nudge, ESTOP read failure/removal, three-attempt exhaustion across restart, crash before/after spawn and orphaned original child, alert retry and judge revision conflict. Fixtures exercise only owned temporary resources; retain unknown states and never weaken host safety checks.
4. Qualify exact source with required native gates and source review. Prepare one concrete reviewable operator install/undo packet only after actual signed release/account/path/adapter inputs exist. Verify the installed wrapper, original session and independent alert delivery; record actual start/stop/reboot outcomes separately. Unit or child fixtures do not establish live Claude continuity.

Acceptance requires the operator to leave the session unattended through a real idle period, a safely bounded owned failure and recovery, and ESTOP pause/resume, with one session, no duplicate work and evidence of resumed SOW-bound progress. Unknown live effects retain custody. No live settings or launchd change was executed for this draft.
