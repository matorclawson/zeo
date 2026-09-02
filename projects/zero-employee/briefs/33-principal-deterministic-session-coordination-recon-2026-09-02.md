---
genre: principal-disposition
project: zero-employee
scope: "runtime:session-coordination; projects:all-project-qualified-seats"
created: 2026-09-02
updated: 2026-09-02
status: SPARRING_REVIEW_REQUESTED
authority: "Principal zep4 hard-byte recon and proposed sequencing; no implementation lease or work-repository mutation is granted."
org_ground: fa3a9f9106eececbb1dc4fa7d385d0ba5866c503
runtime_ground: 78664a4f6f14753dc237246bc7128bd181199595
external_ground:
  openclaw: abb565ea5f9feacd89a571247adb96a799a0e3ce
  nanoclaw: 5c3082a1c5d15d84a10f96f54f25459266e7037e
  nemoclaw: dcb7b7d2fe89da539df21977ad40d2aa8328e32b
  hermes: 11f932c93554114e1740b0ab1c04625b0894e4bb
---

# Principal recon — deterministic session coordination and bounded standups

## Outcome

ZEO needs one deterministic **Coordination Controller**, not a more talkative
heartbeat and not another actor seat. It joins three separate mechanisms without
collapsing their meanings:

1. **Liveness** remains model-free: 60-second supervisor sweep, runtime heartbeat,
   inbox cursor and presence projection.
2. **Messaging** becomes durable before delivery: canonical organizational message,
   exact recipient, append-only delivery attempt and consumption receipt.
3. **Coordination cadence** injects an idle-safe user turn into the exact occupied
   runtime session when an active seat is due, with a mechanically resolved peer set
   and bounded response schema.

The phrase `update the others` is not sent to a model. For a project-qualified
Principal, Master or Sparring, ZEO expands it before delivery to **exactly the other
two members of that same project's coordination triad**. Operator is not in that
set. A seat in another project is not in that set. Cross-project coordination exists
only through an explicit, authority-bound `CoordinationEdge` naming its endpoints.

Default cadence proposed for review:

- model-free runtime heartbeat: every 60 seconds;
- model-free inbox scan: every 30 seconds;
- active-obligation coordination pulse: due every 15 minutes;
- no-active-obligation accountable check: every 60 minutes, with no model turn when
  the deterministic state is unchanged;
- event-driven wake: immediately eligible for a newly admitted required message,
  expired declared commitment, binding change or delivery reconciliation;
- busy runtime: never interrupted; missed causes coalesce into one turn when idle or
  at the declared deadline.

This is the frequent standup the Operator asked for, without turning a one-minute
heartbeat into a one-minute frontier-model bill or a fleet-wide message storm.

## 1. Hard-byte ground: what ZEO has now

### 1.1 The watchdog decision core exists, but production injection does not

At org head `fa3a9f9106eececbb1dc4fa7d385d0ba5866c503`,
`tools/seat-watchdog/watchdog.py` already separates liveness, accountable contact
and material progress; coalesces due causes; defers while a declared command is
busy; and carries mailbox references rather than untrusted bodies.

The canonical runbook states the production boundary honestly:

- there is no standing LaunchAgent;
- `sweep` and `plist` refuse without `--dry-run`;
- there is no live runtime injection;
- the per-session shell poller remains the only currently running mechanism.

The existing fifty-probe charter already purchased most scheduler invariants:
busy-safe delivery, restart-stable occurrence identity, reconciliation before
redelivery, wrong-epoch refusal, coalescing, quiet hours, no authority through a
heartbeat, and zero model calls on a healthy sweep. Those invariants carry forward;
this packet does not replace them.

### 1.2 The relay can queue and deliver to Codex, but cannot represent the org

At runtime head `78664a4f6f14753dc237246bc7128bd181199595`,
`src/zero_employee/relay.py` durably stores instances and messages, provides
idempotent message IDs, retry counts, dead letters and acknowledgments.
`src/zero_employee/runtimes/codex.py` can deliver a queued message with
`codex exec resume <thread> <text>`.

That is useful substrate, not the required system:

- `SeatKind` contains only `master|sparring|stream`; Principal is absent.
- An instance has no `organization_id`, `project_id`, lease epoch or stable
  `seat_id`.
- Exclusivity is global by bare seat kind, so two project Masters collide while two
  same-project identities cannot be reasoned about correctly.
- The six relay message kinds are not the fleet's nine canonical envelope types.
- Relay bodies are not admitted through the message-envelope schema or linter.
- `mark_delivered` means the adapter command returned zero, not that the target
  session consumed the message.
- The live adapter knows Codex only. It has no Claude Code delivery adapter.
- `relay start --live` invents `unbound-master` and `unbound-sparring`; it does not
  discover and fence the occupied project seats from the org chart.

Therefore the current relay cannot answer “who are my other two?” and must not be
wired directly into a recurring coordination prompt.

### 1.3 The adopted estate already names the destination architecture

The persuasive Unit 2D-III brief defines the canonical nine message types,
content-addressed immutable bodies, per-recipient delivery state, causation,
correlation, exact bound objects and `PENDING → LEASED → DELIVERED` semantics.
Unit 4 defines project-org-chart routing, provider endpoints, capability selection,
fencing and `TRANSPORT_ACCEPTED` versus `CONSUMED`.

This recon accepts those shapes as the destination and adds the missing recurring
coordination object. It does not create a rival mailbox or a second delivery ledger.

### 1.4 Provider surfaces measured on this host

Measured 2026-09-02:

- Codex CLI `0.152.1` exposes `codex queue --thread <UUID-or-name> --message <text>`.
  This is a better same-session adapter than the existing `exec resume` fallback:
  it names the active thread and queues rather than starting a competing runner.
- Claude Code `2.1.231` exposes session IDs, `--resume`, background-agent census,
  Remote Control, and streaming JSON input for a ZEO-owned noninteractive process,
  but exposes no CLI command equivalent to `codex queue` for an arbitrary existing
  interactive session.
- The host has many tmux panes whose current command is `claude`; tmux names are
  human conventions, not project-qualified endpoint records. `tmux send-keys` alone
  cannot prove the pane is idle, that the prompt owns the input line, or that the
  intended session consumed the bytes.

Provider adapters must therefore advertise capabilities rather than pretend the two
runtimes have identical controls.

## 2. External recon: what the named systems teach

All observations below were read at the exact external heads recorded in
frontmatter. These projects are precedents, not authority for ZEO.

### 2.1 OpenClaw

OpenClaw makes heartbeat a system-owned automation persisted and driven by its
gateway. It supports targeted event wakes even when recurring cadence is disabled,
defers scheduled wakes while the target session or agent is busy, and separates
same-session heartbeat turns from isolated scheduled work. Its prompt explicitly
says not to infer or repeat old tasks. Its steering queue appends accepted input at
a runtime boundary; already-running tools finish, while later work can be
reconsidered. Wake cooldown and flood guards prevent event loops.

Useful for ZEO: one scheduler owner, per-agent/session routing, busy fences,
event-driven wake, coalescing and flood control. Not adopted: free-form monitor
scratch as authority or owner-DM delivery as organizational routing.

Primary bytes:

- [heartbeat](https://github.com/openclaw/openclaw/blob/abb565ea5f9feacd89a571247adb96a799a0e3ce/docs/gateway/heartbeat.md)
- [queue steering](https://github.com/openclaw/openclaw/blob/abb565ea5f9feacd89a571247adb96a799a0e3ce/docs/concepts/queue-steering.md)
- [wake cooldown](https://github.com/openclaw/openclaw/blob/abb565ea5f9feacd89a571247adb96a799a0e3ce/src/infra/heartbeat-cooldown.ts)
- [busy/session execution fences](https://github.com/openclaw/openclaw/blob/abb565ea5f9feacd89a571247adb96a799a0e3ce/src/infra/heartbeat-runner-execution.ts)

### 2.2 NanoClaw

NanoClaw has a single `requestWake(session, reason)` seam with a closed set of wake
reasons. Its own comment says the seam is intended to become a durable
`wake_signals` record. Its mailbox key is `(agentGroupId, sessionId)`. Crucially,
asynchronous mailbox writes must be durable before they resolve because callers
wake containers on the strength of those writes. Liveness is behind one
replaceable `LivenessSource`; consumers do not reach directly into the heartbeat
file.

Useful for ZEO: persist-before-wake, one wake chokepoint, typed wake reasons,
storage-neutral mailbox interface and replaceable liveness source. Not adopted:
container wake alone as proof of session consumption.

Primary bytes:

- [request-wake seam](https://github.com/qwibitai/nanoclaw/blob/5c3082a1c5d15d84a10f96f54f25459266e7037e/src/request-wake.ts)
- [liveness source](https://github.com/qwibitai/nanoclaw/blob/5c3082a1c5d15d84a10f96f54f25459266e7037e/src/liveness.ts)
- [mailbox contract](https://github.com/qwibitai/nanoclaw/blob/5c3082a1c5d15d84a10f96f54f25459266e7037e/src/mailbox/types.ts)
- [mailbox seam migration](https://github.com/qwibitai/nanoclaw/blob/5c3082a1c5d15d84a10f96f54f25459266e7037e/docs/agent-mailbox-seam-migration.md)

### 2.3 NemoClaw

NemoClaw does not invent another heartbeat engine for its OpenClaw sandbox. It
writes the desired cadence into the managed build and lets OpenClaw own the runtime
turn. More generally, it requires exactly one declared owner of the OpenShell
gateway lifecycle: NemoClaw manages it, or a named external supervisor does. It
validates listener, executable identity, version and recorded checkpoint before
attaching; authority drift fails before effects.

Useful for ZEO: exactly one lifecycle owner per runtime gateway, explicit external
supervisor declarations, and validation before attachment. Not adopted: rebuilding
a sandbox merely to change a project coordination interval.

Primary bytes:

- [managed heartbeat cadence](https://github.com/NVIDIA/NemoClaw/blob/dcb7b7d2fe89da539df21977ad40d2aa8328e32b/docs/configure-agents/configure-agent-heartbeats.mdx)
- [gateway lifecycle authority](https://github.com/NVIDIA/NemoClaw/blob/dcb7b7d2fe89da539df21977ad40d2aa8328e32b/docs/deployment/gateway-lifecycle-authority.mdx)
- [host-owned messaging channels](https://github.com/NVIDIA/NemoClaw/blob/dcb7b7d2fe89da539df21977ad40d2aa8328e32b/docs/manage-sandboxes/messaging-channels.mdx)

### 2.4 Hermes

Hermes draws the cleanest operational boundary. A session heartbeat persists in
SessionDB, injects a normal user-role message into the same conversation only while
idle, lets real user input win, records firing before running, and coalesces missed
ticks. It is session-scoped and requires the owning process. Durable cron is a
separate gateway-owned scheduler using a cross-process tick lock and fresh sessions.
Hermes can also deliver into a profile's canonical Bot Chat as a real inbound turn,
not merely append text to a transcript.

Useful for ZEO: normal-user-message re-entry, idle-only injection, record-before-run,
coalescing, durable scheduler versus session heartbeat separation, and a real
inbound-turn adapter. Not adopted: a fresh cron session for project standup, because
it loses the exact seat session context the Operator wants to keep moving.

Primary bytes:

- [session heartbeat implementation](https://github.com/NousResearch/hermes-agent/blob/11f932c93554114e1740b0ab1c04625b0894e4bb/hermes_cli/heartbeat.py)
- [heartbeat guide](https://github.com/NousResearch/hermes-agent/blob/11f932c93554114e1740b0ab1c04625b0894e4bb/website/docs/user-guide/features/heartbeat.md)
- [cron guide](https://github.com/NousResearch/hermes-agent/blob/11f932c93554114e1740b0ab1c04625b0894e4bb/website/docs/user-guide/features/cron.md)
- [durable scheduler](https://github.com/NousResearch/hermes-agent/blob/11f932c93554114e1740b0ab1c04625b0894e4bb/cron/scheduler.py)

## 3. Proposed normative objects

### 3.1 CoordinationSet

```yaml
schema: zeo.coordination-set/v1
organization_id: org_<uuid>
project_id: project_<uuid>
set_kind: PROJECT_TRIAD
members:
  - {seat_kind: PRINCIPAL, seat_id: seat_<uuid>}
  - {seat_kind: MASTER, seat_id: seat_<uuid>}
  - {seat_kind: SPARRING, seat_id: seat_<uuid>}
source_record_id: rec_<uuid>
source_digest: <sha256>
projection_cutoff: <server time>
```

For sender `S`, `others(S)` is set subtraction over these three stable seat IDs.
The result cardinality is exactly two or the expansion refuses. Occupancy and
endpoint resolution happen afterward. A vacant member remains a named vacant seat;
ZEO does not invent an actor or reroute to a similarly named seat elsewhere.

### 3.2 CoordinationPolicy

```yaml
schema: zeo.coordination-policy/v1
policy_id: coordination_policy_<uuid>
project_id: project_<uuid>
active_interval_seconds: 900
quiet_interval_seconds: 3600
busy_rule: DEFER_UNTIL_IDLE_OR_DECLARED_DEADLINE
missed_tick_rule: COALESCE
peer_scope: PROJECT_TRIAD_ONLY
max_pending_per_binding: 1
authority_ref: <Principal decision or adopted ruling>
```

The interval is desired state, never a plist literal that becomes a second source
of truth. One external supervisor reconciles all enrollments.

### 3.3 CoordinationProbe

```yaml
schema: zeo.coordination-probe/v1
probe_id: probe_<uuidv7>
occurrence_id: <deterministic digest of policy, binding epoch, due bucket, causes>
target: {seat_id: seat_<uuid>, binding_id: binding_<uuid>, epoch: 7}
coordination_set_id: <id>
peer_snapshot:
  - {seat_id: seat_<uuid>, binding_id: binding_<uuid>|null, state: <presence>}
  - {seat_id: seat_<uuid>, binding_id: binding_<uuid>|null, state: <presence>}
causes: [CADENCE|MESSAGE_PENDING|COMMITMENT_DUE|BINDING_CHANGED|RECONCILE]
mailbox_refs: [msg_<uuidv7>]
mailbox_unread_count: 2
created_at: <server time>
deliver_after: <server time>
```

No untrusted issue or mailbox body is copied into the injected turn. The prompt
contains this generated frame and tells the actor to read admitted bodies through
`zeo message inbox`.

### 3.4 CoordinationReceipt

```yaml
schema: zeo.coordination-receipt/v1
receipt_id: receipt_<uuidv7>
probe_id: probe_<uuidv7>
target_binding_id: binding_<uuid>
target_epoch: 7
availability: AVAILABLE|BUSY|BLOCKED
material_progress: [{kind: commit|filing|effect, ref: <exact id>}]
current_obligations: [{correlation_id: <id>, next_act: <typed code>}]
blocker: {owner_seat_id: <id>, evidence_ref: <id>, next_wake_at: <time>}|null
next_update_due_at: <server time>
peer_dispositions:
  - {seat_id: <peer 1>, result: SENT, message_id: msg_<uuidv7>}
  - {seat_id: <peer 2>, result: NO_RELEVANT_DELTA, reason_code: <closed code>}
consumed_message_ids: [msg_<uuidv7>]
```

There are exactly two peer dispositions. `NO_RELEVANT_DELTA` is valid and prevents
ceremonial messages; it still proves that the correct peer was considered. A `SENT`
result must reference a canonical admitted message. A heartbeat or coordination
receipt grants no authority and cannot change packet scope, priority, occupancy or
merge permission.

## 4. Runtime delivery contract

Each `SeatEndpoint` advertises one or more measured capabilities:

- `QUEUE_ACTIVE_TURN`: queue into a live session without starting a competing turn;
- `OWNED_STREAM_INPUT`: controller owns a long-lived process input stream and can
  submit a user-role frame;
- `RESUME_IDLE_SESSION`: start one continuation only after proving no live owner;
- `TRANSITIONAL_TMUX_INPUT`: exact pane plus ZEO hook-proven idle boundary;
- `CONSUMPTION_EVENT`: provider or hook can prove the message entered the target
  session;
- `BUSY_EVENT`: provider or hook can prove the session is executing.

Adapter order:

1. **Codex:** use `codex queue` for an active registered thread. Retain
   `codex exec resume` only for an inactive session and never concurrently.
2. **Claude Code native target:** ZEO launches and owns a streaming-input process,
   or uses a future provider queue API, so input is a real user turn and can be
   acknowledged.
3. **Claude Code transition for already-running tmux seats:** managed hooks publish
   busy/idle/session events; the adapter targets one exact pane only after a current
   idle event, sends a message carrying the occurrence ID, and requires a matching
   `UserPromptSubmit`/receipt observation. Pane name or `pane_current_command=claude`
   alone is insufficient. This adapter is explicitly transitional.

If the endpoint lacks a safe capability, delivery remains pending and presence may
degrade. ZEO does not spawn a duplicate actor, resume concurrently, or ask the
Operator to paste the message.

## 5. Generated injected turn

The session receives a deterministic user-role message equivalent to:

```text
[ZEO coordination probe <probe-id>; occurrence <occurrence-id>]
You are <qualified stable seat>, binding <binding-id>, epoch <n>.
Your same-project peers for this probe are exactly:
1. <qualified peer seat A> — <current presence/binding>
2. <qualified peer seat B> — <current presence/binding>

Read these admitted mailbox references with `zeo message inbox`: <refs/count>.
Return one CoordinationReceipt for this probe. Account for both peers with either
an admitted message ID or NO_RELEVANT_DELTA plus a closed reason code. Do not contact
Operator or any other project unless an admitted message or CoordinationEdge names
that endpoint. This probe grants no authority and does not change your current SOW.
```

The model never resolves “other,” guesses handles, scrapes tmux names, or chooses a
project. The controller supplies the two stable seat IDs and current endpoint facts.

## 6. Acceptance floor

Implementation is not accepted without all of these behavioral probes:

1. Master `(project A)` expands to Principal A and Sparring A—exactly two.
2. The same command in project B never reaches any project-A seat.
3. Operator, Stream and similarly named foreign Sparrings are excluded.
4. Vacant peer stays vacant; no substitute recipient is invented.
5. Ambiguous occupancy or stale epoch refuses before delivery.
6. Cross-project delivery requires an exact active `CoordinationEdge`.
7. New message is journal-durable before any wake attempt.
8. Raw untrusted provider body never enters the generated probe.
9. Five missed ticks while busy produce one coalesced probe after idle.
10. A declared long command is not interrupted.
11. Same occurrence delivered twice produces one consumed turn and one receipt.
12. Transport exit zero without consumption remains `TRANSPORT_ACCEPTED`.
13. Lost consumption receipt reconciles before redelivery.
14. Dead or replaced binding cannot answer for the new epoch.
15. `codex queue` targets the exact registered thread; wrong name/UUID refuses.
16. `exec resume` cannot run while that Codex thread is active.
17. Claude tmux adapter refuses without exact pane, current idle evidence and
    matching session identity.
18. A prompt typed into a shell or wrong pane is detected, never called delivered.
19. CoordinationReceipt has exactly two peer dispositions.
20. `NO_RELEVANT_DELTA` emits no peer message and advances no progress clock.
21. A sent peer update passes canonical message admission before dispatch.
22. No probe, receipt or adapter grants authority, scope, occupancy or merge rights.
23. Supervisor restart retains occurrence IDs, cursors and pending deliveries.
24. Healthy idle fleet with no obligations creates zero model turns and zero
    Operator notifications for a day.
25. Active fleet produces at most one outstanding coordination turn per binding.
26. Provider replacement preserves the stable seat and changes only the endpoint.
27. “Update the others” regression fixture always addresses two same-project peers,
    never the fleet.

## 7. Delivery sequence

Do not bolt this onto the dry-run watchdog or the legacy relay as an unreviewed
feature. Execute in this order:

### COORD-G0 — doctrine and schema decision

Sparring challenges the triad cardinality, cadence, provider capability model,
authority boundary and relationship to Units 2D-III/4. Principal disposes findings.

### COORD-T0 — live supervisor and endpoint facts

Finish the already-chartered standing LaunchAgent and real restart proof. Add
project-qualified endpoint enrollment and Claude/Codex capability probes. Do not yet
inject model turns.

### COORD-T1 — message admission seam

Implement or adopt the Unit 2D-III canonical envelope, durable body and
per-recipient delivery record. The current six-kind relay schema cannot be the
public organizational-message schema. GitHub Issues remains a transport adapter,
not a message authoring path.

### COORD-T2 — same-session adapters

Implement native Codex queue delivery first, then one ZEO-owned Claude streaming
session. Prove `TRANSPORT_ACCEPTED` versus `CONSUMED`, busy deferral, crash recovery
and wrong-session refusal. Transitional tmux support may follow behind the stricter
acceptance floor; it does not define the architecture.

### COORD-T3 — project-triad cadence dogfood

Enable one project only. Run a full working day with 15-minute active cadence,
event-driven messages, exactly two peer dispositions, zero Operator relays, bounded
turn count and no cross-project recipients. Only then enroll the rest of the fleet.

The current GitHub App APP-V0 Section C remains ahead of implementation work already
sequenced by the Runtime Master. This recon does not interrupt or silently expand
that active packet. Master must return with a concrete path lease and dependency
map showing whether COORD-T0 can run in a disjoint stream after C.

## 8. Required review

Sparring is requested to falsify:

- whether the triad is always Principal/Master/Sparring for every project;
- whether 15 minutes is too frequent or too slow under real cost and task duration;
- whether `NO_RELEVANT_DELTA` becomes a hollow compliance escape;
- whether any adapter can report consumption without the actor seeing the prompt;
- whether a coordination turn can accidentally become authority or scope mutation;
- whether the COORD sequence duplicates or violates RIM0, Unit 2D-III, Unit 4 or the
  active APP-V0 packet.

No runtime code, launchd job, session input, occupancy or implementation clock is
authorized by this brief.
