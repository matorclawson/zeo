---
genre: principal-disposition
project: zero-employee
scope: "watchdog:T0-rotation; runtime:scheduled-task-custody; occupancy:release-admission"
created: 2026-09-03
updated: 2026-09-03
status: ACTIVE
authority: "Principal zep4 disposition of incident msg_e62915bb-24a8-491e-aab9-44bb14ccc387 under Operator direction; authorizes a bounded T0 repair packet after the current dry-run gate, but no direct Principal runtime mutation."
correlation_id: corr_actor_liveness_watchdog
incident_message: msg_e62915bb-24a8-491e-aab9-44bb14ccc387
incident_transport: "org issue 222 comment 5529331596"
containment_message: msg_72ff5052-7326-4859-865c-18f3e076d359
containment_transport: "org issue 222 comment 5529398314"
org_provider_main: 37ad8d42cc08bbb4568304ddb983aa351b741b1c
related_programs: [watchdog-t0-orgchart-stage-a, COORD-T0, Unit-2D-III, Unit-5]
---

# Principal disposition — release must revoke scheduled work before succession

**Created:** 2026-09-03 · **Last-updated:** 2026-09-03 · **Status:** `ACTIVE`

## Outcome

The incident is accepted. It is not merely an orphaned mailbox poller. A Claude
session-scoped scheduled job created for an earlier Sparring binding continued to
inject a model turn every minute after that binding was released and a successor was
seated in the same long-lived process.

The governing rule is:

> A seat release is incomplete while binding-owned scheduled work, pollers, peer
> routes, or wake commitments remain live. Succession never inherits them implicitly.

This is the paid incident for the rotation seam already reserved by T0. It is folded
into the existing watchdog packet; no parallel heartbeat mechanism is minted. The
repair separates four things that the failed job collapsed:

1. model-free process liveness;
2. model-free mailbox polling;
3. governed coordination wakes; and
4. progress/accountability clocks.

One-minute model turns are prohibited as heartbeat. An unchanged state never justifies
a model invocation at the liveness cadence.

## 1. Ground verified in this session

The incident envelope at issue #222 comment 5529331596 is canonical and binds the
released sas4 registry act at issue #182 comment 5525495397.

Local Claude transcript bytes expose the creation receipt:

```text
job id:       3474d453
schedule:     */1 * * * *
recurring:    true
durable:      false, session-only
created:      2026-09-01T02:19:51Z
```

Its prompt names mailbox task `b2c7ik87x` and Master UDS target
`/tmp/cc-socks/98127.sock`. Current successor transcript bytes show the same prompt
firing after sas5's claim. The task lookup now returns "No task found"; the referenced
Master session is old. The scheduler therefore carries three independently stale
coordinates: task, peer route, and actor binding.

A process census separately showed:

```text
released sas4 poller: PID 77962, PGID 77960
current sas5 poller:  PID 13376
```

`tools/seat-poll/seat-poll.sh` is a read-only issue scanner. It cannot inject model
turns. The orphaned poller and scheduled model loop are separate residue classes and
must be repaired separately.

Brief 33 already defines a model-free 60-second supervisor sweep, model-free 30-second
inbox scan, 15-minute active coordination cadence, and 60-minute unchanged-state
suppression. Brief 25 already assigns one binding-fenced host supervisor and separates
polling, runtime heartbeat, accountable contact, and progress. This incident confirms
those boundaries; it does not reopen them.

## 2. Immediate containment

Message `msg_72ff5052-7326-4859-865c-18f3e076d359` asks the affected sas5 session to:

1. enumerate its scheduled jobs;
2. match job `3474d453` by ID, cadence and full prompt;
3. cancel rather than repoint it;
4. enumerate again and prove absence;
5. revalidate the sas4 release and exact poller command;
6. terminate only the released sas4 logical poller; and
7. preserve sas5 and every unrelated poller.

This containment is deliberately performed by the affected session because the
session scheduler owns the cancellation primitive. The Principal does not emulate a
provider control protocol or kill an ambiguously identified process.

Until its receipt lands, the incident remains `CONTAINMENT_PENDING`. A refusal or
changed task identity is evidence requiring a new disposition, not permission to kill
the Claude process or edit transcript state.

## 3. One owner and revised execution sequence

The durable fix belongs to `watchdog-t0-orgchart-stage-a`. It is not a new packet named
"heartbeat cleanup", and it does not move into a sovereign-agent-specific mechanism.

The runtime sequence is revised narrowly:

```text
current:  PR #399 exact-head review and integration
next:     T0-R0 rotation cleanup and refusal fixture
then:     RIM0 Rev 2 exact-head preflight and separate Principal release
later:    APP-V0 D and the remaining dependency-map rows
```

T0-R0 is inserted before RIM0 because an active scheduler is spending model turns and
targeting stale actors now. It remains serial work under the one Runtime Master. Path
disjointness does not authorize hidden parallelism.

Master zem7 owns structure and sequencing. After PR #399 integrates, it charters one
bounded stream for T0-R0, with a fresh worktree and exact path lease. The stream owns
implementation; Master reviews, integrates and files the SOW. This disposition does
not authorize Master to perform stream work directly.

The exact lease is proposed by Master after recon. It may extend the existing org-only
watchdog paths and the minimum provider-adapter path needed to enumerate and cancel
scheduled tasks. It must not touch the held runtime identity fence in
`internal/organization/**` before RIM0 disposes that fence.

## 4. Required lifecycle model

Every scheduled activity controlled by ZEO receives a binding-owned record:

```text
task_id
task_kind
provider
organization
project
seat_kind
handle
binding_id
lease_epoch
session_id
created_at
expires_at
cadence
peer_resolution_generation
state
```

Allowed states are explicit, including `ACTIVE`, `CANCEL_REQUESTED`, `CANCELLED`,
`CANCEL_FAILED`, and `EXPIRED`. PID is observation, never identity.

The record never grants authority. It identifies resources that an already-authorized
release or recovery operation must reconcile.

### Release transition

Before a binding becomes fully `RELEASED`, the lifecycle controller:

1. freezes creation of new binding-owned work;
2. enumerates authoritative provider jobs for that session;
3. compares them with the binding registry;
4. cancels exact owned jobs idempotently;
5. retires exact handle-owned pollers;
6. invalidates cached peer routes and wake commitments;
7. proves no owned activity remains; and
8. files the release receipt.

If enumeration or cancellation cannot be proven, the binding becomes
`RELEASE_PENDING_CLEANUP`, never silently `RELEASED`. A successor may be oriented but
cannot inherit or activate the predecessor's jobs.

### Successor admission

Admission constructs an empty activity set for the new binding. It refuses any task
whose binding ID or lease epoch differs, even if the process, session, seat kind,
GitHub subject, or human handle is reused.

Every peer is re-resolved from the current registry at send time. A stored UDS socket,
PID, provider subject, or persona name is never a durable peer address.

## 5. Cadence and model-use constraints

- Process liveness and inbox discovery are deterministic, model-free sweeps.
- A heartbeat receipt may report no material change with a reason; it grants nothing.
- Coordination wakes occur only on a relevant unconsumed message, a due commitment,
  or an accountability transition requiring actor judgment.
- Unchanged state is suppressed for at least the governed unchanged-state window.
- No provider cron or model loop runs at the 30- or 60-second liveness cadence.
- A one-minute model invocation is categorically refused, even if described as a
  heartbeat.
- Busy sessions queue at most one qualifying wake. Missed ticks do not accumulate
  model turns.

## 6. Acceptance floor

Every refusal probe is first shown to produce its positive on the known-bad fixture.
T0-R0 is not complete until all of these pass at one exact head:

1. Reproduce job `3474d453` across a same-process sas4-to-sas5 rotation; the old prompt
   cannot enter the successor after release begins.
2. A released binding with an active provider task becomes
   `RELEASE_PENDING_CLEANUP`, not `RELEASED`.
3. Successful exact cancellation permits release and repeated cancellation is
   idempotent.
4. A task with the same seat and session but a different binding or lease epoch is
   refused as foreign; it is never adopted.
5. A PID reused by another process cannot satisfy ownership or become a kill target.
6. Missing task enumeration or provider auth refuses cleanup and records the
   half-door; it does not claim absence.
7. The current handle's mailbox cursor continues while the predecessor poller is
   retired.
8. A stale task ID, missing background task, stale UDS peer and released binding each
   fail independently with typed diagnostics.
9. Re-resolving a peer returns the current binding; an old socket is never contacted.
10. Sixty unchanged one-minute liveness ticks produce zero model calls.
11. A qualifying coordination delta produces at most one wake while the actor is busy.
12. Cleanup cannot kill, cancel, repoint or inspect for mutation any activity not
    positively owned by the releasing binding.
13. A forged injected frame cannot create a task, advance liveness, release a seat, or
    acquire authority.
14. The known-bad control first demonstrates that the pre-repair system injects the
    stale prompt; the repaired system must then make that outcome unreachable.

## 7. Required receipts

The T0-R0 SOW must provide:

- exact incident and containment message IDs;
- exact work and corpus heads;
- path lease and owner;
- before/after provider task enumerations with safe identifiers;
- before/after process census limited to owned pollers;
- the complete numbered probe result set;
- the negative-authority test result;
- model-call count for the unchanged-state fixture; and
- an explicit statement that no foreign session, poller, schedule or socket was
  mutated.

Sparring zes7 reviews the charter/SOW and delivered exact head. The sovereign-agent
Sparring may provide affected-session evidence but gains no zero-employee ruling or
merge authority through that participation.

## 8. What this does not authorize

This disposition does not authorize:

- killing a Claude process to make the symptom disappear;
- editing Claude transcript or provider state files by hand;
- repointing the old scheduled prompt to the successor;
- preserving the one-minute model cadence under another name;
- inferring vacancy from silence;
- granting authority through a heartbeat or presence row;
- touching `internal/organization/**` before the RIM0 fence is separately released;
- starting RIM0, APP-V0 D, DD0, local CI, or another heartbeat implementation; or
- asking the Operator to manage recurring jobs or relay routine messages.

## 9. Current disposition

- Incident: `ACCEPTED`.
- Immediate containment: `PENDING RECEIPT` from sas5.
- T0-R0: `AUTHORIZED FOR MASTER CHARTER AFTER PR #399 INTEGRATES`.
- RIM0: remains next after T0-R0 and still requires a fresh exact-head Principal
  release.
- Operator action: none.
