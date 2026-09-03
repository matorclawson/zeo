---
genre: principal-recon-amendment
project: zero-employee
scope: "runtime:session-coordination; lifecycle:principal-status-cycle; routing:project-triad-only"
created: 2026-09-03
updated: 2026-09-03
status: SPARRING_REVIEW_REQUESTED
authority: "Principal zep4 amendment under Operator direction. It fixes the zero-employee dogfood cadence and status-cycle shape; it grants no packet authority, occupancy mutation, provider-session launch, or implementation lease."
correlation_id: corr_principal_status_cycle
amends:
  - projects/zero-employee/briefs/33-principal-deterministic-session-coordination-recon-2026-09-02.md
  - projects/zero-employee/briefs/35-principal-session-coordination-verdict-reconciliation-2026-09-02.md
  - projects/zero-employee/briefs/53-principal-mechanical-seat-rotation-context-capacity-recon-2026-09-03.md
  - projects/zero-employee/briefs/54-principal-mechanical-seat-rotation-live-activity-census-amendment-2026-09-03.md
org_provider_main: 5a6b8c6b2afb3edbec724ded689abb964ecba91b
---

# Principal amendment — ten-minute status cycle and bounded triad fanout

**Created:** 2026-09-03 · **Last-updated:** 2026-09-03 · **Status:** `SPARRING_REVIEW_REQUESTED`

## Outcome

The Operator's repeated routine becomes one deterministic project-scoped cycle:

1. every ten minutes while a project has an active obligation, ZEO queues one status probe to
   that project's exact occupied Principal binding;
2. the Principal returns one structured `ProjectStatusReceipt` grounded in a controller-supplied
   snapshot and names the current critical path, open obligations, blockers, discrepancies, and
   next acts;
3. ZEO re-resolves the same project's coordination set and injects the admitted report into
   exactly its Master and Sparring bindings; and
4. delivery and consumption are recorded separately, so a queued report never masquerades as a
   read report.

This consumes Brief 33's `Coordination Controller`, message admission, provider adapters, busy
fence, occurrence journal, and exact-two-peer rule. It does not create a status daemon, a rival
heartbeat, another mailbox, or a fourth organizational seat.

The governing distinction is:

> A status report is accountable interpretation and navigation. Occupancy, liveness, authority,
> message consumption, and durable progress remain independently derived facts.

## 1. Hard-byte basis and delta from the prior packet

Brief 33 already defines the same-project Principal/Master/Sparring `CoordinationSet`, set
subtraction to exactly two peers, deterministic user-turn injection, busy deferral, missed-tick
coalescing, per-recipient delivery state, and a receipt that grants no authority. Brief 35 adopts
Sparring's finding that the earlier 900-second cadence was only a dogfood hypothesis and requires
context/token overhead measurement before fleet enrollment.

The Operator now supplies the missing policy judgment for the zero-employee dogfood project:

```text
principal_status_interval_seconds = 600
status_source_seat = Principal (same project)
fanout_recipients = Master (same project), Sparring (same project)
missed_tick_rule = COALESCE
max_pending_status_cycles_per_project = 1
```

The 600-second value is therefore not derived from taste by a seat. It is an explicit Operator
policy for dogfood, still subject to Brief 35's measurement gate before fleet-wide defaulting.
This amendment narrows the common case: one Principal synthesis turn and two deterministic
fanouts replace three independent open-ended status prompts.

Briefs 53 and 54 separately define context-pressure rotation and binding-owned activity. A status
cycle is one such singleton `coordination-wake` activity. Its repeated execution is charged to the
Principal's context budget and may trigger the already-defined rotation policy; it cannot evade
rotation by calling itself a heartbeat.

## 2. Normative objects

### 2.1 `PrincipalStatusPolicy`

```yaml
schema: zeo.principal-status-policy/v1
policy_id: principal_status_zero_employee_dogfood_v1
organization_id: org_<uuid>
project_id: project_<uuid>
interval_seconds: 600
source_seat_id: seat_principal_<uuid>
recipient_seat_ids: [seat_master_<uuid>, seat_sparring_<uuid>]
active_when: ACTIVE_PROJECT_OBLIGATION
busy_rule: DEFER_AND_COALESCE
max_pending: 1
authority_ref: <Operator directive record>
```

The recipient set is compiled from the current `CoordinationSet`; it is not free-form policy
text and is never resolved by a model. A project without exactly one chartered Principal, Master,
and Sparring refuses enrollment. A chartered vacant recipient remains visibly vacant and receives
no substitute actor.

### 2.2 `PrincipalStatusCycle`

```yaml
schema: zeo.principal-status-cycle/v1
cycle_id: <digest of policy, project, principal binding epoch, due bucket>
policy_id: <id>
project_id: <id>
due_bucket: <server-derived ten-minute bucket>
principal_target: {seat_id: <id>, binding_id: <id>, epoch: <n>}
ground_snapshot_id: snapshot_<uuid>
probe_message_id: msg_<uuid>
probe_delivery_state: PENDING|LEASED|TRANSPORT_ACCEPTED|CONSUMED|EXPIRED
status_receipt_id: receipt_<uuid>|null
peer_targets:
  - {seat_id: <master>, binding_id: <id>|null, epoch: <n>|null}
  - {seat_id: <sparring>, binding_id: <id>|null, epoch: <n>|null}
fanout:
  - {seat_id: <id>, message_id: <id>|null, state: <delivery state or VACANT>}
state: DUE|PROBE_QUEUED|PRINCIPAL_CONSUMED|RECEIPT_ADMITTED|PEERS_RESOLVED|FANOUT_QUEUED|COMPLETE|HELD
```

The cycle is append-only and idempotent. Restarting the supervisor or observing six missed ticks
cannot create six turns. A Principal reseat fences the old occurrence; the new binding receives a
new cycle only after the current occupancy and endpoint are re-resolved.

### 2.3 `ProjectStatusReceipt`

```yaml
schema: zeo.project-status-receipt/v1
receipt_id: receipt_<uuid>
cycle_id: <id>
principal_binding_id: <id>
principal_epoch: <n>
ground_snapshot_id: <id>
reported_at: <server time>
critical_path: [{correlation_id: <id>, state: <typed state>, evidence_refs: [<ids>]}]
open_obligations: [{owner_seat_id: <id>, next_act: <typed code>, evidence_refs: [<ids>]}]
blockers: [{owner: <seat or external boundary>, evidence_ref: <id>, required_event: <code>}]
next_acts: [{seat_id: <id>, act: <typed code>, authority_ref: <id>|null}]
seat_claims:
  - {seat_id: <id>, claim: VACANT|UNRESPONSIVE|AVAILABLE|OTHER, basis_refs: [<ids>]}
discrepancies: [{claim_ref: <id>, observed_state: <typed state>, routed_incident_id: <id>|null}]
next_status_due_at: <server time>
context_cost: {input_tokens: <n>|unknown, output_tokens: <n>|unknown, context_band: <band>|unknown}
```

The controller supplies the mechanical snapshot before asking for interpretation: current
occupancy journal cutoff, presence clocks, admitted unread messages, active packet clocks,
delivery states, exact repository heads, and known commitments. The Principal may explain or
challenge those facts but may not overwrite them in the receipt.

## 3. Claims about empty, silent, or wrong seats

A recurring status exchange will surface statements such as “the Master seat is empty” or “the
Sparring is not reacting.” Those statements are valuable incident triggers and are not ground.

Before admitting or fanning out such a claim, the controller:

1. resolves the stable seat in the project-qualified org chart;
2. reads claim/release/expiry events at a named journal cutoff;
3. reads the three liveness clocks and current binding-owned activity observations;
4. reads pending admitted messages and their delivery/consumption states; and
5. records agreement or a typed discrepancy beside the original claim.

Only a journal fact can produce `VACANT`. Silence remains `OCCUPIED-UNRESPONSIVE`. A queued but
unconsumed message is not “ignored”; it is `DELIVERY_PENDING` or `TRANSPORT_ACCEPTED`. An expired
endpoint or stale poller cannot make a released binding active. The cycle may route an incident
or governed reseat request, but it has no release, claim, cleanup, or authority-transfer verb.

The report shown to peers contains both layers, for example:

```text
Principal report: Master appears unresponsive.
Mechanical ground at <cutoff>: OCCUPIED-QUIET; last durable act <time>;
message <id> TRANSPORT_ACCEPTED but not CONSUMED; next commitment due <time>.
Disposition: no vacancy or reseat inferred; watchdog continues.
```

This prevents an interpretation from becoming an ornamental org-chart state while preserving the
fact that the Principal raised it.

## 4. Delivery and wake behavior

- The external lifecycle supervisor owns the 600-second schedule and record-before-run occurrence.
- It injects only when the exact Principal endpoint advertises a safe capability and is idle.
- Busy intervals coalesce into one pending cycle. Busy sessions are never interrupted merely to
  produce status; deadline passage degrades presence through the watchdog.
- If the Principal cannot be reached, no synthetic report is generated. The cycle becomes `HELD`,
  presence becomes `OCCUPIED-UNRESPONSIVE` when its clocks require it, and the governed recovery
  path runs.
- After receipt admission, peer bindings and epochs are resolved again. A peer reseated during the
  Principal turn receives the report only at its fresh binding; a released endpoint is never used.
- Each fanout is an admitted canonical message with causation equal to the status receipt and
  correlation equal to the active program. Provider acceptance and session consumption remain
  different states.
- Fanout wakes the peer to consume a real organizational message. It does not authorize the peer
  to exceed its SOW, contact the fleet, merge, clean up, or reseat another actor.
- “Update the others” is never included as unresolved prose. The generated message names the exact
  same-project sender, both stable peer seats, current bindings, and current evidence cutoff.

## 5. Context-cost and anti-chatter rule

Ten-minute status turns can keep a fleet moving and can also consume the very context whose safe
rotation Brief 53 governs. Each cycle therefore records measured input/output overhead and context
band. `NO_MATERIAL_CHANGE` is valid when grounded and still fans out a compact snapshot only if a
peer has an unconsumed relevant message, a commitment changed, presence degraded, or policy
explicitly requires the periodic report. Missed ticks never accumulate.

Zero-employee dogfood may run at 600 seconds under this Operator directive. Any default for other
projects requires a dogfood-day report showing receipt count, median and worst context cost,
coalescing rate, useful-delta rate, false wake count, and rotations attributable to coordination.
The Principal then disposes cadence from evidence. Quiet projects should remain event-driven or
use the longer accountable interval already defined in Brief 33.

## 6. Additional coordination acceptance probes

Append these after Brief 35's probe 35:

36. A due zero-employee cycle addresses exactly the current Principal binding and no other seat.
37. An admitted Principal receipt fans out to exactly the same-project Master and Sparring; a
    second project with identically named seats receives nothing.
38. A Principal claim that a live claimed Master is vacant is preserved as a claim, contradicted
    by the journal snapshot, and causes zero release, claim, or successor launch.
39. A Principal claim of unresponsiveness is classified from all three clocks plus message
    delivery state; quiet-but-within-SLA remains healthy.
40. Failure to consume or answer the Principal probe produces no model-authored substitute report.
41. Six cadence ticks while the Principal is busy yield one pending cycle and at most one later
    injection.
42. Replaying one 600-second due bucket after supervisor restart yields the same cycle ID and no
    duplicate messages.
43. `TRANSPORT_ACCEPTED` fanout without a provider consumption event cannot become `COMPLETE`.
44. A peer binding that changes during Principal synthesis is re-resolved before fanout; the old
    epoch rejects delivery.
45. A Principal binding change mid-cycle fences the old receipt and requires a fresh grounded
    cycle for the successor.
46. Status receipt and fanout confer no packet, merge, cleanup, release, or reseat authority.
47. A peer with an admitted unconsumed relevant message prevents `NO_RELEVANT_DELTA` and names the
    message ID.
48. Context/token overhead is recorded or explicitly `unknown`; `unknown` cannot satisfy the fleet
    cadence rollout gate.
49. A false ACTIVE caused by a released binding's orphan poller is rendered as a discrepancy, not
    accepted as occupancy or liveness.
50. One dogfood day completes all due cycles with zero Operator status prompts, copy-pastes, peer
    resolution decisions, or vacancy adjudications.

Every refusal probe first proves its known-bad control reaches the escaped state.

## 7. Consolidation and routing

- COORD-T0 remains the only live supervisor and injection implementation owner.
- MG-A remains the only message admission, recipient-state, and consumption owner.
- T0-R0 and Brief 54 own binding-activity lifecycle and orphan/duplicate reconciliation.
- Briefs 53 and 54 own context-triggered rotation and safe transactional reseating.
- This amendment contributes one `PrincipalStatusCycle` specialization and probes 36–50 to those
  existing rows; it creates no ninth program on the dependency map.
- Master zem7 carries the delta into the existing consolidated dependency map only after its
  current ruled predecessor gates.
- Sparring zes7 reviews this amendment with Briefs 53 and 54 at the exact PR head.
- Operator action: none.
