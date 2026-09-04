---
genre: principal-recon-amendment
project: zero-employee
scope: "runtime:mechanical-seat-rotation; lifecycle:binding-owned-activity; incident:released-and-duplicate-pollers"
created: 2026-09-03
updated: 2026-09-03
status: SPARRING_REVIEW_REQUESTED
authority: "Principal zep4 amendment under Operator direction and verified live-host evidence; expands Brief 53's activity lifecycle and acceptance floor only. It grants no process termination, seat release, provider mutation, or implementation authority."
correlation_id: corr_mechanical_seat_rotation
amends: projects/zero-employee/briefs/53-principal-mechanical-seat-rotation-context-capacity-recon-2026-09-03.md
org_provider_main: 37ad8d42cc08bbb4568304ddb983aa351b741b1c
brief_53_head: d484b863dc0e5ca1705bca4ba1a02d818258f22a
incident_disposition_head: 63b7f18faf631c5426a6d2f10537a4a071432d46
sparring_verdict_message: msg_e7a47c8b-4038-4a85-8faa-d702bf22a66e
---

# Principal amendment — rotation owns the complete binding-activity lifecycle

**Created:** 2026-09-03 · **Last-updated:** 2026-09-03 · **Status:** `SPARRING_REVIEW_REQUESTED`

## Outcome

Brief 53 is strengthened by a live-host census: mechanical re-seating must not treat cleanup as
only the final step of a handover. It must own a complete **binding-activity lifecycle** from
creation through renewal, deduplication, freeze, cancellation, verification, and retirement.

The new governing rule is:

> No seat-bound background activity exists merely as a shell process. It exists first as a
> durable, uniquely identified lease owned by one binding and epoch; the process is an observed
> realization of that lease. Unregistered activity is `UNMANAGED`, never adopted or killed by
> inference.

This amendment does not change Brief 53's occupancy, late-cutover, provider, or sequencing
decisions. It adds the evidence and contracts needed to stop both orphaning and duplication.

## 1. Evidence verified independently

### 1.1 The three reviewed heads and envelopes

At the time of recon:

| PR | Exact head | Provider state | Filed verdict |
| --- | --- | --- | --- |
| #399 | `b27502acc05adc5f780ad4ad307b3dc590a3b04e` | OPEN, APPROVED, CLEAN, checks successful | issue #399 comment 5529543137 |
| #402 | `a04e43cd5b169c98d873c499c9fa7f3e216d4af7` | OPEN, APPROVED, CLEAN, checks successful | issue #402 comment 5529557697 |
| #403 | `63b7f18faf631c5426a6d2f10537a4a071432d46` | OPEN, APPROVED, CLEAN, checks successful | issue #403 comment 5529579332 |

The #403 envelope is canonical in shape and binds its verdict to the exact head. It reports three
released zero-employee pollers and explicitly refuses to terminate processes outside the
reviewer's own just-released binding. The refusal is correct: discovery provides evidence, not
mutation authority.

### 1.2 Live process census

The Principal re-ran the process census instead of accepting the report. These exact observations
were live:

| Command-carried handle | Registry state | Observed process | Finding |
| --- | --- | ---: | --- |
| `zes2` | RELEASED | parent PID 99151 | orphan corroborated |
| `zes3` | RELEASED | parent PID 43727 | orphan corroborated |
| `zep3` | RELEASED | PID 44071 | orphan corroborated |
| `dtm1` | RELEASED | poller PID 32504, wrapper PGID 32502 | additional cross-project orphan |
| `dts2` | RELEASED | poller PID 29360, wrapper PGID 29358 | additional cross-project orphan |
| `zep4` | ACTIVE | PIDs 57394 and 24260 | duplicate activity under one current handle |
| `sas5` | ACTIVE | PID 13376, PGID 13374 | expected current poller preserved |

The generated registry view independently classified `zes2`, `zes3`, `zep3`, `dtm1`, and `dts2`
as released, and `zep4`/`sas5` as active.

The census supports three different defects:

1. **orphan:** activity survives its binding's release;
2. **duplicate:** more than one activity instance realizes a singleton logical duty for one live
   binding; and
3. **unmanaged:** process command lines name a seat/handle but carry no durable `activity_id`,
   binding ID, lease epoch, ownership token, or verified process-start identity.

The third is why neither the Sparring nor this Principal terminates the listed processes. PID,
command text, handle, cwd, socket, or process name is insufficient positive ownership under Brief
51. The process may be evidence of an orphan while still being an unsafe kill target.

## 2. Amendment to Brief 53's object model

Add `BindingActivityLease` as the authoritative lifecycle record beneath Brief 51's scheduled-
activity fields:

```yaml
schema: zeo.binding-activity-lease/v1
activity_id: activity_<uuid>
activity_kind: inbox-poller|context-collector|heartbeat-supervisor|coordination-wake|provider-task
singleton_key: <organization/project/seat/duty>
organization_id: org_<uuid>
project_id: project_<uuid>
seat_id: seat_<uuid>
handle: zep4
binding_id: binding_<uuid>
lease_epoch: 18
provider: local-process|launchd|claude-code|codex|other
provider_resource_id: <opaque-or-null>
provisioning_receipt_id: receipt_<uuid>
created_at: <RFC3339>
expires_at: <RFC3339>
renewed_at: <RFC3339>
state: PLANNED|STARTING|ACTIVE|FREEZE_REQUESTED|FROZEN|CANCEL_REQUESTED|CANCELLED|CANCEL_FAILED|EXPIRED|UNMANAGED
observation:
  pid: 12345
  process_start_token: <provider-or-os-derived-token>
  launchd_label: <owned-label-or-null>
  observed_at: <RFC3339>
```

Rules:

- the lease is persisted before process/provider creation;
- creation uses `activity_id` as its idempotency key;
- `(singleton_key, ACTIVE)` is exclusive within the current binding unless policy explicitly
  declares multiplicity;
- epoch mismatch refuses renewal, message delivery, or mutation;
- PID and command are observations only; mutation revalidates the full owned tuple immediately at
  the effect boundary;
- an observed process with no matching lease becomes `UNMANAGED` and raises an incident;
- `UNMANAGED` activity cannot be adopted, killed, or used as liveness evidence automatically;
- release freezes new lease creation before handover and cannot complete while an owned lease is
  nonterminal;
- a missing process does not alone prove cancellation; the provider/OS observation plus the
  lifecycle receipt must converge;
- an expired lease does not infer vacancy and does not transfer authority.

## 3. Amendment to the rotation state machine

Insert two model-free stages:

1. `ACTIVITY_INVENTORY` immediately after `ROTATION_REQUESTED`: enumerate registered leases and
   observed provider/OS resources, classify exact-owned, duplicate, foreign, missing, and
   unmanaged activity, and include the result in the handover.
2. `ACTIVITY_RECONCILIATION` before `PREDECESSOR_CLEANUP`: re-enumerate at the effect boundary,
   freeze exact-owned resources, compare against the earlier inventory, and refuse on drift.

The original late commit point remains. A successor can orient while an orphan is being resolved,
but cannot receive the predecessor's work authority or make the predecessor release appear clean.

Current production orphans are evidence, not an indefinite test environment. Once their commands,
registry classifications, process-start observations, and absence of lifecycle receipts are
captured in a durable T0-R0 fixture, the authorized cleanup owner should reconcile them. Behavioral
tests then reproduce the class in isolated processes. Keeping uncontrolled production pollers
alive solely as fixtures would make the acceptance test depend on preserving the defect.

## 4. Amendment to the presence projection

Add diagnostic fields without changing occupancy:

```text
activity_health: HEALTHY|DUPLICATE|ORPHANED|UNMANAGED|UNKNOWN
active_activity_count: <integer|null>
expected_activity_count: <integer|null>
activity_observed_at: <time|null>
activity_incident_ids: [<ids>]
```

An active poller cannot make a released binding active. Conversely, absence of a poller cannot make
an occupied binding vacant. Presence renders the contradiction and routes it; it grants nothing.

## 5. Additional acceptance probes

Append these probes to Brief 53's floor:

29. A released binding with a still-running registered poller is classified `ORPHANED`; presence
    remains released and the process cannot advance liveness.
30. Two pollers started concurrently for one singleton key produce one active lease/process and one
    deterministic refusal; neither race produces two green creation receipts.
31. Two legacy pollers already running for one active handle render `DUPLICATE`; the controller does
    not choose one by PID age, output, or command-string similarity.
32. A process naming a released handle but lacking `activity_id`, binding, epoch, and ownership
    receipt becomes `UNMANAGED`; detection causes zero kill/cancel signals.
33. A stale PID reused by an unrelated process fails the process-start-token check at the mutation
    boundary and remains untouched.
34. A wrapper shell, child poller, and sleep process cannot be independently mistaken for three
    owned duties; cleanup acts on the provisioned resource boundary and verifies descendants.
35. Release with any exact-owned nonterminal activity becomes `RELEASE_PENDING_CLEANUP`; replay
    after cancellation converges once.
36. A reviewer or observer can file the orphan evidence but cannot acquire cleanup authority from
    detection, lineage, or project proximity.
37. The T0-R0 production census is captured durably, then the same orphan and duplicate conditions
    are reproduced with isolated synthetic processes before production residue is removed.
38. A fleet-wide census detects released-binding residue across projects without granting one
    project's seat mutation authority over another project.
39. A current binding with two pollers cannot report `HEALTHY` merely because both are responsive.
40. Activity cleanup is complete only when lease state, provider/OS observation, successor empty-
    activity admission, and cleanup receipt agree.

## 6. Disposition and routing

- Brief 53 remains the proposed governing architecture.
- This file is an additive amendment; it does not edit or supersede Brief 53.
- T0-R0 remains the first implementation owner of binding-owned activity and must consume this
  evidence before RIM0.
- The five observed released-handle pollers and duplicate zep4 activity are `DETECTED`, not
  `AUTHORIZED_FOR_TERMINATION` by this brief.
- Master zem7 should carry one binding-activity row in the consolidated dependency map, not mint a
  new cleanup program.
- Sparring zes7 reviews Briefs 53 and 54 together at the new exact PR head.
- Operator action: none.

