---
genre: principal-recon-amendment
project: zero-employee
scope: "runtime:actor-control; lifecycle:rotation; providers:codex-claude; transport:github-boundary"
created: 2026-09-04
updated: 2026-09-04
status: SPARRING_REVIEW_REQUESTED
authority: "Principal zep4 corrects the observed rotation classification and specifies the provider-control seam under Operator direction. This brief grants no session injection, interruption, termination, occupancy, release, cleanup, merge, credential, successor-launch, or implementation effect."
correlation_id: corr_runtime_injected_actor_lifecycle
amends:
  - projects/zero-employee/briefs/33-principal-deterministic-session-coordination-recon-2026-09-02.md
  - projects/zero-employee/briefs/53-principal-mechanical-seat-rotation-context-capacity-recon-2026-09-03.md
  - projects/zero-employee/briefs/55-principal-ten-minute-status-cycle-and-bounded-triad-fanout-amendment-2026-09-03.md
  - projects/zero-employee/briefs/76-principal-rotation-incident-learnings-and-controller-contract-2026-09-04.md
org_provider_main: 82e3768fa0c06d3f087e7a06bc8601a8130a516b
work_provider_main: df65d83fce9963d8e9d32fb9e6f77a3a569ef74e
---

# Principal correction — actor lifecycle moves only through runtime-injected control

**Created:** 2026-09-04 · **Last-updated:** 2026-09-04 · **Status:** `SPARRING_REVIEW_REQUESTED`

## Outcome

The fleet exercise did **not** mechanically stand down an actor. GitHub comments and committed
briefs made desired state durable, and one predecessor later authored a real handover, but no
ZEO runtime injected a lifecycle command into the exact provider session and no runtime admitted a
consumption receipt from that session. The correct controller state is therefore
`CONTROL_PENDING` or `CONTROL_NOT_INJECTED`, never `STAND_DOWN_COMPLETE`.

The controlling rule is:

> A durable message records what should happen. Only a binding-fenced ZEO runtime control frame,
> injected into the exact live provider session and followed by an admitted consumption receipt,
> can ask that actor to change lifecycle state. Neither a GitHub comment, a provider notification,
> a successful CLI exit, nor silence proves the actor stood down.

GitHub remains a replaceable durable mailbox adapter. It is not the actor-control plane. The
runtime ledger owns lifecycle state; provider adapters own exact-session injection; occupancy
events remain the only authority for release and vacancy.

## 1. Correction to the live exercise

The exercise produced useful bootstrap evidence, but its claims must be separated:

| Observed fact | Admissible meaning | Meaning it cannot carry |
| --- | --- | --- |
| Canonical request posted to an issue | `MESSAGE_ADMITTED` and, when fetched, `TRANSPORT_ACCEPTED` | actor reached, actor awake, actor quiesced |
| Actor-authored handover on a remote branch | independently useful `HANDOVER_READY` evidence when its digest and provenance pass | proof that runtime injection worked |
| Provider comment or PR review | provider-side transport/evidence at an exact subject and head | exact live session consumed a command |
| No reply to an issue request | delivery or control remains unproven | actor ignored it, unresponsive, released, or vacant |
| Occupancy journal still says `ACTIVE` | binding remains occupied | safe to launch a successor over it |

The predecessor handover is not discarded or downgraded. It is retained as valid actor-authored
evidence. It simply does not prove the mechanism the dogfood intended to exercise. The current
fleet activity is a **manual bootstrap simulation of ROT0**, not an executed ROT0 transaction.

No actor is classified as stood down by this brief. No release or vacancy is inferred. The words
“stand down” in Operator conversation map to a requested runtime transition defined below; they do
not themselves perform that transition.

## 2. Hard-byte findings

### 2.1 Go runtime owns identity but has no actor-control seam

At zero-employee `df65d83fce9963d8e9d32fb9e6f77a3a569ef74e`:

- `internal/organization/organization.go` binds a stable seat to `RuntimeID`,
  `ProviderSessionID`, capsule, provider subject and an append-only event.
- `internal/organization/work.go` binds delivery sessions and attempts to a binding event and
  provider session.
- `internal/providers/runtime.go` exposes `Probe`, `Start`, `Resume`, `Cancel` and `Wait`, but its
  capabilities contain no exact-session control injection, consumption acknowledgement, context
  telemetry, quiesce, handover collection or termination contract.
- No production provider implementation supplies those missing capabilities; the live runtime
  implementation remains a deterministic fake.

This is the right authority substrate and an incomplete control substrate. Actor lifecycle belongs
here rather than in an issue poller, shell alias, tmux convention or a second Python state machine.

### 2.2 Installed relay proves transport, not consumption

Installed `zeo` 0.12.0 records `runtime_address`, worktree and conversation metadata. Its Codex
adapter calls `codex exec resume <thread> <text>`. `tick()` then calls `mark_delivered()` when that
subprocess returns zero. The resulting `delivered_at` is process-exit evidence. It is not a
provider turn ID, a model-visible consumption event or an actor receipt. The relay also has no live
Claude Code adapter and its registry does not bind current project-qualified seats and epochs.

That implementation may remain a transition fixture. It must not be promoted as the lifecycle
controller, and its `delivered` state must be translated as `TRANSPORT_ACCEPTED`, never
`CONSUMED`.

### 2.3 Provider surfaces can support managed control

Codex CLI 0.153.0 exposes the local [Codex app server](https://learn.chatgpt.com/docs/app-server),
including thread census and runtime status, `turn/start` for an idle thread, `turn/steer` for an
active turn, `turn/interrupt`, and streamed turn/item notifications. `thread/inject_items` only
adds model-visible history and starts no turn, so it is categorically insufficient for a lifecycle
request. A ZEO-owned app-server connection over a local Unix socket is the preferred Codex
adapter; `codex exec resume` is a compatibility path until the managed connection lands.

Claude Code 2.1.231 exposes exact `--session-id`/`--resume`, background sessions, and a managed
streaming process through `--input-format stream-json`, `--output-format stream-json`,
`--replay-user-messages`, and `--include-hook-events`. ZEO can safely control a Claude session it
launches and continues to own through that stdin/event stream. The current CLI does not prove a
safe arbitrary injection API for an already-running unmanaged interactive session. PID, tmux pane,
socket path and visible terminal text are observations, not control authority.

The provider capability is therefore per endpoint, not per product name:

```text
MANAGED_CONTROL       exact address + owned channel + status stream
COMPAT_RESUME         exact session + subprocess completion, consumption still required
UNMANAGED_INTERACTIVE observation only; injection refused
UNREACHABLE           no current endpoint
```

## 3. Lifecycle command and endpoint contracts

### 3.1 `ActorEndpoint`

```yaml
schema: zeo.actor-endpoint/v1
endpoint_id: endpoint_<uuid>
organization_id: org_<uuid>
project_id: project_<uuid>
seat_id: seat_<uuid>
binding_id: binding_<uuid>
lease_epoch: 18
runtime_id: runtime_<uuid>
provider: codex|claude-code
provider_session_id: <opaque exact id>
controller_id: controller_<uuid>
transport: unix-app-server|owned-stream-json|compat-resume
capabilities:
  inject_idle_turn: SUPPORTED|UNSUPPORTED|UNKNOWN
  steer_active_turn: SUPPORTED|UNSUPPORTED|UNKNOWN
  observe_consumption: SUPPORTED|UNSUPPORTED|UNKNOWN
  observe_context: SUPPORTED|UNSUPPORTED|UNKNOWN
  interrupt_turn: SUPPORTED|UNSUPPORTED|UNKNOWN
  terminate_session: SUPPORTED|UNSUPPORTED|UNKNOWN
worktree: <absolute path>
branch: <exact branch>
registered_at: <server time>
last_event_at: <server time>
ownership_lease_id: lease_<uuid>
generation: 7
```

Admission re-verifies binding, epoch, runtime, provider session, worktree and owning controller.
An endpoint with `UNKNOWN` or a stale ownership lease cannot receive a lifecycle command.

### 3.2 `LifecycleCommand`

```yaml
schema: zeo.lifecycle-command/v1
command_id: lifecycle_<uuidv7>
kind: QUIESCE_AND_PREPARE_HANDOVER|CORRECT_HANDOVER|RESUME_WORK|CUTOVER|TERMINATE
organization_id: org_<uuid>
project_id: project_<uuid>
seat_id: seat_<uuid>
binding_id: binding_<uuid>
lease_epoch: 18
endpoint_id: endpoint_<uuid>
endpoint_generation: 7
authority_ref: <policy or exact decision>
causation_ref: <observation, message or prior command>
rotation_id: rotation_<uuid>|null
work_disposition: CONTINUE_CURRENT_TO_SAFE_BOUNDARY|QUIESCE_NEW_WORK|RESUME
allowed_transitions: [<closed set>]
deadline: <server time>
issued_at: <server time>
expires_at: <server time>
idempotency_key: <digest of command, binding, epoch, endpoint generation>
body_digest: <sha256>
```

The runtime renders a canonical user-role instruction from this object. Free-form issue prose is
never injected as authority. `QUIESCE_AND_PREPARE_HANDOVER` means: start no new governed work,
reach or report a safe boundary, remain reachable, continue heartbeat and inbox consumption, and
produce the handover. It does **not** release the binding, end the session or authorize cleanup.

### 3.3 `LifecycleControlReceipt`

```yaml
schema: zeo.lifecycle-control-receipt/v1
receipt_id: control_receipt_<uuidv7>
command_id: lifecycle_<uuidv7>
binding_id: binding_<uuid>
lease_epoch: 18
endpoint_id: endpoint_<uuid>
endpoint_generation: 7
provider_session_id: <opaque exact id>
provider_turn_id: <opaque exact id>
injected_at: <server time>
provider_accepted_at: <server time>
consumed_at: <server time>|null
actor_result: ACCEPTED|REFUSED|BUSY_DEFERRED|EXPIRED|UNKNOWN
safe_boundary: true|false|unknown
handover_ref: <id>|null
handover_digest: <sha256>|null
owned_activity_snapshot: <id>|null
next_action: <closed code>
```

The actor's first response must echo `command_id`, binding, epoch and endpoint generation. The
runtime, not prose parsing alone, binds that response to the provider turn. A useful response that
omits the identifiers is retained as evidence and fails lifecycle admission.

## 4. Correct state machine

```text
REQUEST_RECORDED
  -> CONTROL_PENDING
  -> CONTROL_INJECTED
  -> CONTROL_CONSUMED
  -> QUIESCE_ACCEPTED
  -> HANDOVER_PREPARING
  -> HANDOVER_READY
  -> HANDOVER_REVIEW_ACCEPTED
  -> SUCCESSOR_PROVISIONING
  -> SUCCESSOR_ORIENTING
  -> RESUME_ACCEPTED
  -> PREDECESSOR_RELEASED
  -> OWNED_CLEANUP_COMPLETE
  -> ROTATION_COMPLETE
```

Each arrow has its own append-only receipt. In particular:

- issue creation may advance only to `REQUEST_RECORDED`;
- provider command acceptance may advance only to `CONTROL_INJECTED`;
- an exact turn/stream event plus actor echo is required for `CONTROL_CONSUMED`;
- an actor remains occupied and reachable throughout handover preparation;
- predecessor release waits for an admitted successor `ResumeReceipt`;
- termination is a separate final effect and is never implied by quiescence or release;
- timeout produces `CONTROL_DELIVERY_FAILED`, `HANDOVER_OVERDUE` or
  `RECONCILIATION_REQUIRED`, never a later success state.

Crashes converge by `command_id` and endpoint generation. Record-before-inject allows replay;
provider-turn reconciliation prevents a crash after injection from producing a second turn.

## 5. Provider adapter behavior

### Codex managed adapter

1. ZEO owns an authenticated app-server process on a local Unix socket.
2. It resolves the exact thread and subscribes to `thread/status/changed` and turn events.
3. If idle, it uses `turn/start` with one canonical user input.
4. If a turn is active, routine lifecycle work defers. `turn/steer` is permitted only when the
   command policy explicitly allows mid-turn steering; it is never inferred from urgency.
5. `turn/interrupt` is an exceptional governed effect, not rotation housekeeping.
6. Turn completion plus the actor's structured echo produces consumption evidence.

### Claude managed adapter

1. ZEO launches a named, exact-UUID streaming session and owns its stdin/stdout for its lifetime.
2. It uses stream JSON input/output, user-message replay and hook events to correlate injection,
   provider acceptance and completion.
3. Exactly one controller writes to the stream; its ownership lease fences stale writers.
4. Busy work defers and coalesces unless an explicit policy permits a bounded interrupt.
5. An existing unmanaged interactive Claude session is reported
   `CONTROL_ENDPOINT_UNMANAGED`. It must complete a manual handover and be replaced by a managed
   session before autonomous rotation can be claimed.

No adapter sends keystrokes into tmux, edits provider session files, guesses a socket protocol or
targets a process by name. Those shortcuts cannot prove endpoint identity, prompt ownership or
consumption.

## 6. Context pressure and recurring status

Briefs 53 and 55 remain correct that context pressure and cadence can propose work. They do not
perform it.

- A threshold crossing creates `ROTATION_PROPOSED` and starts preflight.
- Only after reviewer reservation and an admitted managed endpoint may the controller issue
  `QUIESCE_AND_PREPARE_HANDOVER`.
- Unknown or stale context telemetry holds; it is not treated as zero or as exhausted.
- A ten-minute status cycle uses the same control path: recorded request, exact Principal endpoint,
  injection, consumption, structured receipt, then bounded fanout to the current Master and
  Sparring bindings.
- A GitHub issue adapter may preserve all resulting envelopes, but polling the issue is not the
  wake mechanism and never substitutes for injection.

This gives zeo-app an honest card: `REQUEST RECORDED`, `WAITING FOR SESSION CONTROL`, `ACTOR
CONSUMED`, or `HANDOVER READY`. It must not render a request as “actor standing down.”

## 7. Consolidation and implementation order

This is not a new daemon or a rival program:

- Unit 2D-I remains binding/epoch identity.
- Unit 2D-III and MG-A remain message admission, delivery and consumption truth.
- COORD-T0/T2 owns one external supervisor and endpoint-driven wake.
- ROT0 owns the lifecycle transaction.
- Unit 6 owns provider capability negotiation and adapters.
- Unit 7 owns provider launch, credentials, process and workspace effects.
- T0-R0 owns binding-owned scheduled activity enumeration and cleanup, not session injection.

The first implementation slice after the current RIM0 and 2D-III admission prerequisites is
`LC-A — managed endpoint and injected-control vertical`:

1. add `ActorEndpoint`, `LifecycleCommand` and `LifecycleControlReceipt` schemas to zeo-runtime;
2. register exact binding/epoch/generation endpoints;
3. implement the Codex app-server adapter over a local Unix socket;
4. implement the ZEO-owned Claude stream-json adapter for newly launched sessions;
5. add record-before-inject reconciliation and structured actor acknowledgements;
6. expose deterministic commands:

```text
zeo actor endpoint register
zeo actor control issue
zeo actor control status
zeo actor control reconcile
zeo actor lifecycle inspect
```

7. dogfood one non-destructive `STATUS_PROBE`, then one `QUIESCE_AND_PREPARE_HANDOVER` while the
   predecessor remains occupied;
8. only after those pass, reconnect the broader ROT0 successor launch/release/cleanup sequence.

Until LC-A lands, current interactive actors use the explicitly transitional manual injection
path. That path may yield valid handover evidence, but it cannot be reported as autonomous ZEO
lifecycle control.

## 8. Acceptance probes

1. A canonical GitHub lifecycle request with no provider injection remains `CONTROL_PENDING`.
2. The same request cannot change occupancy, work disposition or actor lifecycle state.
3. Injection to the wrong binding, epoch, provider session or endpoint generation refuses before
   provider effect.
4. A Codex idle-thread command creates exactly one `turn/start` and binds its turn ID.
5. A Codex busy thread defers and coalesces; it is not silently steered or interrupted.
6. `thread/inject_items` cannot satisfy the lifecycle-injection gate.
7. A managed Claude stream replays the exact user message and emits one correlated actor receipt.
8. An unmanaged Claude interactive session refuses with `CONTROL_ENDPOINT_UNMANAGED`.
9. Provider command exit zero without actor echo remains `CONTROL_INJECTED`, not `CONSUMED`.
10. Duplicate delivery of one command ID produces one provider turn and one admitted receipt.
11. Crash after ledger append but before injection safely replays once.
12. Crash after injection but before receipt persistence reconciles the provider turn before retry.
13. A handover produced after manual Operator injection is accepted as handover evidence but does
    not falsify the missing runtime-control receipt.
14. `QUIESCE_ACCEPTED` blocks new work but preserves heartbeat, inbox and correction activity.
15. No predecessor release occurs before successor `ResumeReceipt` admission.
16. No session termination occurs merely because the binding released.
17. Context threshold crossing proposes rotation but causes no direct provider or occupancy effect.
18. A Principal status cycle reaches exactly the current triad endpoints and no other project.
19. The app renders issue-only delivery as pending session control, never as stood down.
20. One complete managed dogfood rotation requires zero Operator copy-paste, context inspection,
    session clearing, status prompting, deadline watching or peer relaying.

Every refusal probe first demonstrates that the corresponding legacy path can reach the escaped
state; a test that never fails is not known to protect anything.

## 9. Immediate disposition

- Correct the fleet record: no actor was mechanically stood down by the issue-based exercise.
- Preserve all actor-authored handovers as evidence; do not infer that their transport proves
  runtime injection.
- Do not provision or release a successor from an issue request alone.
- Do not classify non-response to issue traffic as actor unresponsiveness without the liveness and
  endpoint evidence required by doctrine.
- Keep unrelated projects working; no fleet pause follows from this correction.
- Route LC-A into the consolidated dependency map as the executable seam required before ROT0 can
  claim autonomy.

**RESTING STATE: `CLASSIFICATION_CORRECTED / CONTROL_NOT_INJECTED / ACTORS_NOT_STOOD_DOWN /
HANDOVER_EVIDENCE_PRESERVED / LC-A_PROPOSED / IMPLEMENTATION_NOT_AUTHORIZED`.**
