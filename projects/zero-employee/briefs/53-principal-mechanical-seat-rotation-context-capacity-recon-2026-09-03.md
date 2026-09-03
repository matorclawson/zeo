---
genre: principal-recon
project: zero-employee
scope: "runtime:mechanical-seat-rotation; lifecycle:context-pressure; continuity:handover-resume; providers:claude-code-codex"
created: 2026-09-03
updated: 2026-09-03
status: SPARRING_REVIEW_REQUESTED
authority: "Principal zep4 hard-byte recon under Operator direction; architecture, consolidation, sequencing, and acceptance criteria only. No provider configuration, session injection, seat release, launch, credential, or implementation effect is authorized by this brief."
correlation_id: corr_mechanical_seat_rotation
org_provider_main: 37ad8d42cc08bbb4568304ddb983aa351b741b1c
work_provider_main: c0732cea5ade754fe7abc07e604cedd185503c1d
related_programs: [Unit-2D-III, Unit-4, Unit-5, Unit-6, Unit-7, Unit-11, watchdog-t0-orgchart-stage-a, COORD-T0, T0-R0]
---

# Principal recon — mechanical seat rotation from context pressure to proven succession

**Created:** 2026-09-03 · **Last-updated:** 2026-09-03 · **Status:** `SPARRING_REVIEW_REQUESTED`

## Outcome

Build one **Seat Rotation Controller** inside the ZEO runtime. It observes provider-reported
context pressure, applies org-committed rotation policy, requests and validates a durable
`SeatHandover`, provisions a fresh provider session, admits a fresh binding, requires a
`ResumeReceipt`, cleans the predecessor's binding-owned activity, and only then completes the
release. The normal path requires no Operator relay, clipboard, `/clear`, context inspection, or
session archaeology.

This is a core ZEO capability, but current project boundaries place its authoritative state
machine in **zeo-runtime**, not in the public `zeocore` connection/capability library. The existing
Unit 2D charter assigns re-seating and continuity objects to zeo-runtime; Unit 5 owns autonomous
policy; Unit 6 owns replaceable intelligence-runtime adapters; Unit 7 owns launch, credentials,
and workspace effects. Zeocore may later expose a capability consumed by a seat, but it must not
become a rival owner of occupancy or rotation authority.

The governing distinction is:

> Context pressure may request rotation. It never proves vacancy, releases a binding, transfers
> authority, or proves that a successor can continue the work.

The org chart remains occupancy truth. Presence remains a diagnostic projection. Context pressure
becomes a third, separately sourced diagnostic projection. A successful transactional cutover is
the only thing that changes the binding.

## 1. The manual routine, decomposed into machine-owned facts

The Operator currently performs seven repeatable acts:

1. inspect each session's context percentage;
2. decide that a threshold has been crossed;
3. inject a request to prepare a SeatHandover;
4. wait for and retrieve the handover;
5. ask for an inline successor boot prompt;
6. clear or replace the provider session and paste the prompt; and
7. infer that the successor is ready and the predecessor may stand down.

Only one possible judgment exists in that sequence: choosing fleet rotation policy. Once policy is
committed, all seven per-rotation acts are deterministic lifecycle work. The inline boot prompt is
not a durable object and should disappear from the authoritative path. It becomes, at most, a
provider-specific projection of a content-addressed `BootCapsule`.

## 2. Hard-byte findings

### 2.1 Doctrine already defines most of the transaction

At org trunk `37ad8d42cc08bbb4568304ddb983aa351b741b1c`:

- `roles/ORG-CHART.md` defines a re-seat as a release of the outgoing handle plus a claim by a
  fresh handle; handles are never reused.
- `roles/RUNBOOK-SESSION-LIVENESS.md` says silence is `OCCUPIED-UNRESPONSIVE`, never `VACANT`, and
  that heartbeat/presence has no release or re-seat verb.
- `projects/zero-employee/briefs/02-unit-2d-iii.md` already specifies content-addressed
  `SeatHandover` and `ResumeReceipt` objects. Its decisive fixture kills a runtime and requires a
  fresh runtime to reconstruct state within ten minutes while the Operator carries no message.
- `projects/zero-employee/briefs/go-unit2-execution-brief.md` distinguishes disposable model
  context, replaceable occupancy, and durable delivery session; it assigns handover/resume/re-seat
  records to Unit 2D and time-driven enforcement to Unit 5.
- `projects/zero-employee/briefs/go-units3-11-execution-briefs.md` expressly permits Unit 5 to
  propose or perform a policy-authorized re-seat without making the Operator an alarm clock.
- `ruling/RULING-372-transactional-master-session-topology-authorized.md` makes the Master session
  a durable reconstruction boundary and requires `resume` to recover from a fresh checkout.
- `ruling/RULING-378-governed-agent-provisioning-bundle-boundary.md` requires launch to verify
  identity, provision safely, persist a secret-free receipt, register only after provisioning, and
  retire on post-registration failure.

Therefore this brief does not invent a handover format, a second occupancy store, a second
watchdog, or an `Integrator`/`Reseater` seat. It closes the missing transition between already
ruled objects.

### 2.2 The just-paid stale-scheduler incident constrains rotation

The active, unmerged Principal disposition on org PR #403 at exact head
`63b7f18faf631c5426a6d2f10537a4a071432d46` records a released Sparring binding whose one-minute
Claude scheduled job continued inside a successor session. It rules that release is incomplete
while binding-owned schedules, pollers, peer routes, or wake commitments remain live, and defines
`RELEASE_PENDING_CLEANUP` plus an empty successor activity set.

Mechanical rotation must consume that lifecycle. Reusing a process and calling `/clear` is not a
fresh binding boundary: scheduled state can survive and target stale tasks, sockets, peers, and
handles. The default cutover is a **fresh provider session**, followed by exact predecessor cleanup.

### 2.3 Context data exists, but the fleet has no admitted observation

Read-only host probes at `2026-09-03T17:36:29Z` found:

| Surface | What the bytes expose | What is missing |
| --- | --- | --- |
| Claude Code 2.1.231 | `claude agents --json --all` listed 12 interactive sessions with PID, cwd, session ID, name, and busy/idle state. `~/.claude/sessions/*.json` additionally records `messagingSocketPath`, configured agent, and update time. | Neither surface exposes context usage. User settings contain no `statusLine` and no hooks, so no fleet telemetry is emitted. |
| Claude transcript | The sampled live Opus 5 transcript's latest response recorded input-token components (`2 + 368 + 478601`) at `2026-09-03T17:31:48Z`. | That record does not carry its effective context-window denominator. Inferring capacity from a model name is not an admitted observation. |
| Claude official status-line contract | The current official documentation says the configured command receives JSON on stdin including session identity, `context_window.context_window_size`, `used_percentage`, `remaining_percentage`, and current usage. It warns those percentages may be null early or immediately after compaction. | No managed collector currently consumes it. |
| Codex CLI 0.153.0 | A sampled rollout `token_count` event carries `last_token_usage.input_tokens=144524` and `model_context_window=258400`, an observed load of about 55.9%. `codex exec resume <session> <prompt>` is a documented noninteractive injection surface; `exec fork` also exists. | Installed relay code can deliver a follow-up, but the Go runtime has no context-observation or rotation contract and no admitted binding from this rollout to an org seat. |

Claude source: [official status-line documentation](https://code.claude.com/docs/en/statusline),
read on 2026-09-03. It states that `used_percentage` is input-token based and that the callback
receives live data from the most recent API response. This matters because the locally installed
Claude changelog records a prior bug where status-line counts were cumulative session totals rather
than current context usage. Cumulative transcript totals are therefore categorically inadmissible
as capacity.

The local Claude session registry and sockets are observations, not a supported mutation API.
Current `claude agents --help` exposes listing but no noninteractive send, replace, or terminate
verb. The controller must not reverse-engineer the Unix socket or edit provider session files.
Claude rotation remains unsupported until a provider adapter proves a documented injection and
fresh-session lifecycle surface, or ZEO owns the session from launch through a supported SDK/CLI.

### 2.4 Existing runtime code is a half-door

At work trunk `c0732cea5ade754fe7abc07e604cedd185503c1d`:

- `internal/providers/runtime.go` defines `Probe`, `Start`, `Resume`, `Cancel`, and `Wait`, but its
  capability schema has no context telemetry, message injection, handover collection, session
  termination, or child/schedule inventory.
- The only live implementation under `internal/providers/` is a deterministic fake.

Installed Python `zeo` 0.12.0 has more bootstrap mechanics but still not the transaction:

- `zero_employee.schemas.relay.SeatInstance` stores a runtime address and heartbeat, but no
  binding ID, lease epoch, context observation, or rotation state.
- `zero_employee.relay` can register, queue, deliver, acknowledge, fault, and retire instances.
- `zero_employee.runtimes.codex.LiveCodexRuntime` injects by `codex exec resume`; it explicitly
  does not ingest session directories and cannot start a real top-level thread by itself.
- `SandcastleEvidenceAdapter` imports evidence only and explicitly does not invoke a runtime.
- `ExecutorCapabilities` describes capture/resume/fork, but a declaration without a verification
  receipt is not enforcement.

The current pieces prove feasibility and expose the seam. They do not prove unattended rotation.

## 3. One architecture, not another daemon

Extend the standing supervisor and the existing Unit 2D/4/5/6/7 boundaries:

```text
provider-native observation
  Claude status-line callback / Codex token event / future adapter event
                         |
                         v
ContextObservation admission (model-free, binding-fenced, append-only)
                         |
                         v
standing ZEO supervisor evaluates org-committed RotationPolicy
                         |
                         v
SeatRotation transaction in zeo-runtime
  REQUESTED -> HANDOVER_REQUESTED -> HANDOVER_READY
  -> SUCCESSOR_PROVISIONING -> SUCCESSOR_ORIENTING
  -> CUTOVER_READY -> PREDECESSOR_CLEANUP -> COMPLETED
                         |
                         +--> provider adapter: observe / send / start / cancel / terminate
                         +--> Unit 4: durable message delivery and consumption
                         +--> Unit 7: identity, credentials, workspace and process effects
                         +--> org chart: release + fresh claim only at the commit point
```

The 60-second modelless T0 sweep may evaluate new observations. A 30-minute audit may detect a
missing or stale observation, but it is not the primary sampler: a busy session can cross 50% in
minutes. Provider events write observations when context changes; the supervisor evaluates them
without calling a model.

Do not schedule “what is your context?” model turns. Asking the model to report its own capacity
spends context, cannot observe provider compaction correctly, and recreates the one-minute-loop
incident in slower form.

## 4. Durable objects

### 4.1 `ContextObservation`

```yaml
schema: zeo.context-observation/v1
observation_id: ctxobs_<uuid>
organization_id: org_<uuid>
project_id: project_<uuid>
seat_id: seat_<uuid>
binding_id: binding_<uuid>
lease_epoch: 17
provider: claude-code|codex|other
provider_session_id: <opaque>
observed_at: <RFC3339>
received_at: <RFC3339>
used_tokens: 144524|null
context_window_tokens: 258400|null
used_basis: provider_percentage|provider_current_input|unknown
used_percentage: 55.93|null
compaction_generation: <opaque-or-null>
source: status_line|event_stream|provider_api
source_version: <provider-version>
fresh_until: <RFC3339>
admission: ACCEPTED|STALE|UNBOUND|MALFORMED|UNSUPPORTED
```

Rules:

- provider session, binding, and lease epoch must agree at admission;
- timestamps are observations, not authority, and receipt time prevents backdating;
- percentage and token/window pairs must agree within a declared tolerance when both exist;
- null after session start/compaction is `UNKNOWN`, never zero;
- a stale observation cannot authorize a new rotation or cancel an existing one;
- a newer low percentage never erases a previously committed rotation request;
- raw prompts, transcript bodies, reasoning, secrets, user content, socket paths, and account
  identity are excluded from this record.

Context percentage is operational telemetry. It is local by default, retained only long enough for
rotation/reconciliation, and exported to the org presence board as a coarse band plus observation
time—not as transcript contents or provider account data.

### 4.2 `RotationPolicy`

Policy is org-committed and versioned:

```yaml
schema: zeo.rotation-policy/v1
policy_id: rotation_default_v1
prepare_at_percent: 50
observation_max_age: 5m
handover_deadline: 10m
successor_orientation_deadline: 10m
max_parallel_rotations_per_host: 1
busy_behavior: request_after_current_turn
unknown_behavior: hold_and_diagnose
cutover_requires:
  - handover_digest_verified
  - exact_binding_and_epoch
  - remote_checkpoint_or_explicit_quarantine
  - successor_resume_receipt_accepted
  - predecessor_activity_cleanup_proven
```

`50%` is adopted as the initial preparation threshold because it is the Operator's current rule,
not because a model inferred an optimal number. Changes to it are policy changes, not local toggles.
No second “hard-stop” percentage is invented here. Dogfood records recovery cost, context remaining
at handover completion, and false/late triggers; Principal may later revise policy from evidence.

### 4.3 `SeatRotation`

The transaction binds:

- rotation ID, policy ID/digest, trigger observation, seat/project/org;
- predecessor handle, binding, epoch, provider session, delivery session, active packet and clock;
- handover request message/delivery/consumption IDs;
- `SeatHandover` ID, digest, cutoff and remote durability evidence;
- successor provision request/receipt, fresh provider session and fresh binding/epoch;
- `BootCapsule` digest, `ResumeReceipt` ID/digest and discrepancy disposition;
- predecessor cleanup plan/receipt, occupancy claim/release events; and
- terminal state, refusal code, attempt budget and incident reference.

It is append-only. Retries use the same rotation ID and idempotency keys.

## 5. State machine and commit point

| State | Entry evidence | Permitted next action | Forbidden shortcut |
| --- | --- | --- | --- |
| `OBSERVED` | fresh admitted context observation | evaluate committed policy | treating telemetry as authority |
| `ROTATION_REQUESTED` | policy threshold crossed once | freeze new predecessor work and deliver typed request | waiting for Operator paste |
| `HANDOVER_REQUESTED` | request durably admitted and addressed to exact binding | wait/collect; one bounded retry | provider “sent” treated as consumed |
| `HANDOVER_READY` | schema, digest, refs, remote checkpoint/quarantine all valid | build deterministic BootCapsule | free-form inline boot prose as truth |
| `SUCCESSOR_PROVISIONING` | guarded launch plan accepted | create fresh runtime and provisioning receipt | `/clear` or same-session inheritance by default |
| `SUCCESSOR_ORIENTING` | fresh binding provisionally admitted, no inherited tasks | deliver BootCapsule and await ResumeReceipt | releasing predecessor first |
| `CUTOVER_READY` | ResumeReceipt accepted and contradictions disposed | freeze predecessor; begin owned cleanup | two active writers on same lease |
| `PREDECESSOR_CLEANUP` | exact activity inventory and cleanup plan | cancel schedules/pollers/routes, retire workspace when safe | PID/name/glob-based cleanup |
| `COMPLETED` | cleanup proven, outgoing release and incoming claim committed, projection rebuilt | normal supervision resumes | inferred vacancy or silent adoption |

Failure states are explicit: `HELD_OBSERVATION_UNKNOWN`, `HANDOVER_OVERDUE`,
`PROVISIONING_FAILED`, `RESUME_REFUSED`, `RELEASE_PENDING_CLEANUP`, and
`RECONCILIATION_REQUIRED`. None becomes `COMPLETED` through timeout.

The commit point is intentionally late. The predecessor remains the occupied authority while the
successor is only provisionally oriented. After an accepted ResumeReceipt, the controller fences
the predecessor against new work, proves cleanup, appends release and fresh claim as one logical
transaction, then rebuilds projections. If the substrate cannot make those journal events atomic,
replay must converge by the rotation ID without producing two ACTIVE exclusive leases.

## 6. Handover and boot contract

The existing `SeatHandover` schema remains canonical. The controller derives all fields it can
from journals, receipts, Git, provider state, and workspace records. It asks the actor only for the
irreducibly cognitive delta: unresolved reasoning, falsified premises, limitations, and the next
bounded action. The actor cannot omit or rewrite mechanically known open packets, exact heads,
clocks, dirty work, pending messages, or binding identity.

`BootCapsule` is deterministic and content-addressed:

```yaml
schema: zeo.boot-capsule/v1
rotation_id: rotation_<uuid>
handover_id: handover_<uuid>
handover_sha256: <64-hex>
incoming_seat_id: seat_<uuid>
incoming_binding_id: binding_<uuid>
incoming_lease_epoch: 18
corpus_source_commit: <40-hex integrated commit>
work_repository_observations: [<exact refs>]
peer_bindings: [<resolved-at-issue references>]
required_first_actions:
  - verify_handover_digest
  - re_fetch_every_observation
  - reconcile_discrepancies
  - emit_resume_receipt
must_not_restart: [<already-consumed acts>]
```

The provider message may render this capsule into prose. The prose grants nothing. A successor
must independently re-fetch ground and file the existing `ResumeReceipt`; “the model answered” is
not resumption.

## 7. Provider adapter contract

Extend the Unit 6 capability negotiation with separately provable capabilities:

```text
observe_context
address_live_session
deliver_control_message
collect_structured_result
start_fresh_session
cancel_turn
enumerate_binding_activity
cancel_binding_activity
terminate_session
```

Every capability is `SUPPORTED`, `UNSUPPORTED`, or `UNKNOWN`, with provider/version and a
verification receipt. `UNKNOWN` is never coerced to support.

### Claude Code

Preferred observation is the documented status-line JSON contract, collected by a managed,
local-only script that atomically writes the allowlisted `ContextObservation` input. It must
preserve any existing user status line through explicit composition; it may not silently replace
one. A future managed-policy packet owns installation and drift checks.

Session enumeration via `claude agents --json --all` is supported today. Context observation is
available only after the collector is installed and behaviorally probed. External message
delivery/start/termination is **not proven** by the current CLI help. The Unix socket path is not a
license to speak an undocumented protocol. Until a supported surface is proven, the controller
may request rotation and render `PROVIDER_CONTROL_UNSUPPORTED`; it may not fake unattended
cutover.

### Codex

The rollout event supplies a usable token/window observation, and `codex exec resume` supplies a
documented injection surface. Existing installed relay code already uses that command. A live
conformance fixture must still prove exact-thread delivery, concurrent-session behavior,
structured handover collection, fresh-session start, cancellation, and cleanup before Codex is
marked rotation-capable. Session JSONL is provider-local evidence; ZEO admits only the allowlisted
observation, never edits or treats the transcript as authority.

### Provider replacement

The successor provider may differ from the predecessor. It receives the same BootCapsule and
creates a fresh binding. Provider-native resume/fork is an optimization only when policy allows it
and capture evidence exists; it never preserves the predecessor's lease, handle, schedules, or
authority implicitly.

## 8. Presence and org-chart projection

Do not put mutable context percentages into the claim/release journal. Extend the disposable
presence detail with:

```text
context_state: FRESH|STALE|UNKNOWN|UNSUPPORTED
context_band: BELOW_PREPARE|ROTATION_DUE|ROTATING|NOT_AVAILABLE
context_observed_at: <time|null>
rotation_id: <id|null>
rotation_state: <state|null>
```

The compact fleet view may say “Master (zero-employee): occupied, active, rotation due (56%,
observed 2m ago).” It may never say `VACANT` because telemetry is stale, or `RELEASED` because a
rotation was requested. Exact percentages remain diagnostic; occupancy remains journal-derived.

## 9. Authority and safety invariants

1. Rotation policy is reviewed org law. A host-local threshold cannot override it.
2. Context telemetry grants no organizational authority and cannot create/release occupancy.
3. A stable seat persists. Every successor receives a fresh handle, binding, lease epoch, provider
   session, and binding-owned activity set.
4. The controller acts only under conditional re-seat authority declared for the project and seat.
   If such authority is absent, it prepares the transaction and routes one Principal decision—not
   an Operator clipboard routine.
5. A Principal, Master, Sparring, or provider cannot self-approve its own ResumeReceipt where
   independence is required.
6. No transcript body, hidden reasoning, prompt, secret, credential, account identity, or raw UDS
   address enters a committed artifact or fleet board.
7. No same-process `/clear` is the default successor mechanism.
8. No task, poller, process, branch, worktree, socket, or schedule is canceled without positive
   binding ownership and an exact cleanup receipt.
9. Rotation freezes admission of new work to the predecessor; already-running irreversible effects
   reconcile before cutover and are never blindly retried.
10. A context metric that disappears after compaction cannot regress a committed rotation.
11. A provider outage cannot turn `UNKNOWN` into “below threshold.”
12. No model call occurs merely to sample context or to keep the rotation controller alive.

## 10. Acceptance floor

Every refusal probe must first produce its positive on a known-bad control. The program is not
accepted until one exact head proves:

1. A provider observation below 50% does not request rotation.
2. A fresh, bound observation at exactly 50% requests rotation once.
3. Repeated observations above threshold deduplicate to the same rotation ID.
4. A stale, null, malformed, wrong-session, wrong-binding, or wrong-epoch observation refuses and
   cannot release or claim a seat.
5. Cumulative token totals cannot enter `used_percentage` as current context.
6. A compaction-era null is `UNKNOWN`; it does not reset or cancel an existing request.
7. A session can cross the threshold between 30-minute audits because provider-event observation,
   not the audit cadence, drives evaluation.
8. Sixty supervisor sweeps with unchanged context produce zero model calls.
9. Handover request is delivered to the exact live binding and provider acceptance without
   consumption does not advance `HANDOVER_READY`.
10. The controller recovers a complete handover from durable journals when the predecessor dies
    before replying, with uncertainty stated rather than invented.
11. A handover omitting dirty/unpushed work, an active packet, an unconsumed review, or a binding-
    owned task is refused or mechanically supplemented; omission cannot launder it.
12. BootCapsule bytes are deterministic and its digest mismatch refuses orientation.
13. The successor re-fetches exact refs, reports discrepancies, and cannot resume under the wrong
    seat, binding, or epoch.
14. The predecessor remains authoritative until the ResumeReceipt and cleanup gates both pass.
15. Two concurrent controllers racing one seat produce one winning rotation and one fenced loser.
16. A failed successor launch leaves the predecessor occupied and working unless explicitly
    blocked for safety.
17. A successful successor with failed predecessor cleanup renders
    `RELEASE_PENDING_CLEANUP`; it never renders a clean release.
18. Same process plus `/clear` reproduces the stale scheduled-job control; fresh-session cutover
    makes inheritance unreachable.
19. A reused PID, socket, session name, GitHub subject, or provider persona cannot prove ownership.
20. Every predecessor peer route is re-resolved; an old socket is never contacted.
21. An irreversible effect in flight is reconciled, never duplicated through handover.
22. Context telemetry appears only in the diagnostic presence projection and grants no authority.
23. Secret/prompt canaries never appear in observations, journals, receipts, logs, briefs, or
    board output.
24. Provider capability marked `UNKNOWN` or `UNSUPPORTED` refuses before injection or launch.
25. Claude collector composition preserves an existing status line and refuses an unowned config
    overwrite.
26. Codex injection is proven at an exact thread; a wrong-thread canary receives nothing.
27. A full real dogfood rotates one noncritical seat at 50%, accepts the ResumeReceipt within ten
    minutes, preserves its delivery session and open obligations, cleans predecessor activity,
    and records zero Operator relays or clipboard acts.
28. Kill the controller at every state boundary; replay converges without duplicate messages,
    sessions, claims, releases, cleanup, or work.

## 11. Consolidation and implementation sequence

This work is named `ROT0`; it is a vertical acceptance fixture across existing units, not a new
independent program or actor seat.

```text
T0-R0       close stale scheduled-work ownership and cleanup first
RIM0/2D-II  land the binding, packet, attempt, session and occupancy substrate
2D-III      land canonical messages, SeatHandover and ResumeReceipt
Unit 4      durable delivery/consumption to exact bindings
Unit 5      rotation policy, supervisor evaluation and transaction reconciliation
Unit 6      Claude/Codex context and session-control adapters
Unit 7      guarded fresh-session provisioning, credential/workspace/process effects
ROT0        real 50%-threshold end-to-end dogfood
Unit 11     unattended fleet acceptance
```

This sequence does not reorder the Runtime Master's already released T0-R0 then RIM0 path. Master
zem7 should add ROT0 as one row in the consolidated dependency map after Sparring disposition; it
must not mint a new watchdog, scheduler, message gateway, occupancy registry, or provisioning
engine under a rotation-specific name.

The first implementation slice after its prerequisites is deliberately small and model-free:

- schemas and admission for `ContextObservation` and `RotationPolicy`;
- a fake provider and state-machine replay harness;
- presence projection fields; and
- all refusal probes that require no live provider.

Live provider configuration, injection, launch, and termination remain separately gated effects.

## 12. Questions for Sparring

Attack these load-bearing claims at exact bytes:

1. Is `50%` properly encoded as initial Operator policy, or does existing doctrine require a
   different authority/disposition form before it can trigger an automatic transaction?
2. Does late commit—ResumeReceipt then cleanup then release/claim—preserve occupancy law without
   creating an ungoverned interval with two capable writers?
3. Does ROT0 consolidate correctly across T0-R0 and Units 2D/4/5/6/7, or is any responsibility
   duplicated?
4. Is the status-line collector an admissible observation boundary, including null-after-compaction
   behavior and existing-status-line composition?
5. Is a fresh provider session the correct default, with provider resume/fork treated only as a
   separately proven optimization?
6. Which existing ruling, if any, reserves per-seat re-seat approval to the Operator in a way that
   requires an explicit fleet-level amendment before conditional automation?
7. Are the privacy exclusions sufficient for local context telemetry and fleet presence?
8. Which acceptance probe would have caught a failure the current set still permits?

## 13. Disposition

- Architecture: `PROPOSED`.
- Implementation: `NOT AUTHORIZED` by this brief.
- Existing T0-R0 and RIM0 sequence: unchanged.
- Immediate Operator action: none.
- Next act: Sparring zes7 reviews this brief at its exact pushed head. After disposition, Master
  zem7 incorporates the accepted row into the consolidated dependency map; implementation waits
  for its named prerequisite gates and a separate exact-head release.

