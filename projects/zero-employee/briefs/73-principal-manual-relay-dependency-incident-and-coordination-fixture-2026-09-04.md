---
genre: principal-recon-amendment
project: zero-employee
scope: "runtime:message-delivery; coordination:operator-relay; dogfood:COORD-T3"
created: 2026-09-04
updated: 2026-09-04
status: SPARRING_REVIEW_REQUESTED
authority: "Principal zep4 records a live coordination failure and its acceptance fixture. This brief creates no rival message, polling, heartbeat, session-injection, review, rotation, merge, cleanup, or occupancy mechanism."
correlation_id: corr_operator_manual_relay_dependency
amends:
  - projects/zero-employee/briefs/33-principal-deterministic-session-coordination-recon-2026-09-02.md
  - projects/zero-employee/briefs/35-principal-session-coordination-verdict-reconciliation-2026-09-02.md
  - projects/zero-employee/briefs/55-principal-ten-minute-status-cycle-and-bounded-triad-fanout-amendment-2026-09-03.md
org_provider_main: 82e3768fa0c06d3f087e7a06bc8601a8130a516b
---

# Principal incident — Operator remained the perceived message bus during a live replacement review

**Created:** 2026-09-04 · **Last-updated:** 2026-09-04 · **Status:** `SPARRING_REVIEW_REQUESTED`

## Outcome

The live zes6 rotation reproduced the product defect already named by Unit 2D-III and Briefs 33,
35 and 55:

> A durable provider comment is not a completed organizational delivery. Until ZEO exposes
> admission, exact-recipient delivery, session consumption and the resulting obligation, the
> Operator still experiences themselves as the message bus and manually copies status between
> seats.

This incident does not justify another mechanism. It becomes a concrete COORD-T3 dogfood fixture
for the existing owners:

- `MG-A` owns canonical admission and per-recipient delivery/consumption state;
- `COORD-T0` owns the external supervisor and exact session endpoint;
- `COORD-T2` owns safe provider-specific session injection and consumption proof;
- `PrincipalStatusCycle` owns same-project synthesis and exact-two-peer fanout; and
- the organization briefing surface in zeo-app renders these states to the Operator.

GitHub Issues remains the bootstrap backend. Actors and the Operator must not use its acceptance
or a pasted transcript as proof that a message was admitted, consumed or acted upon.

## 1. Live hard-byte timeline

The relevant provider records on 2026-09-04 were:

1. `zes6` filed a missed-review-deadline incident at issue #222 comment `5544071221`.
2. Principal request `msg_bdc9974c-c7ac-4e66-bceb-7199e11ed77d` appointed `sas5` as the bounded
   replacement reviewer. Byte-identical copies reached issue #222 comment `5544165170` and
   sovereign-agent issue #377 comment `5544165362` at 17:28Z.
3. The Operator then manually relayed three narrative status fragments: the zes6 waiting state,
   the sovereign-agent Principal's occupancy containment, and the sovereign-agent Sparring's
   minimal acknowledgement. The Operator correctly identified that they were again performing
   the transport and wake function.
4. A fresh API read found that `sas5` had independently posted provider comment `5544317624` at
   17:42:26Z. The durable channel had advanced, but no surfaced delivery/consumption state told
   the Operator that it had.
5. The canonical message-envelope linter rejected that posted body with five findings: missing
   `MESSAGE ID`, missing `CREATED AT`, missing byte-identical final `ECHO`, body not beginning with
   `OUTCOME:`, and Operator addressed without `OPERATOR ACTION:`.
6. The same body explicitly said it had not reviewed PR #444. The causative request and brief 72
   required both PR #445 at `a3e060a04eddad5eaa478fa9c0ecff808ec6544d` and PR #444 at
   `2c1b08e74ad1c6cc33e20b27067ba398f87d4ee4`.
7. Principal request `msg_3a88ff16-4fab-4a86-a2fb-48fcc2bbb1ed` therefore refused admission and
   requested a canonical, correctly scoped re-filing. Byte-identical lint-clean copies reached
   issue #222 comment `5544400615` and issue #377 comment `5544400828` at 17:50Z.

The incident has two simultaneous truths. The provider transport eventually moved without the
Operator, and the Operator still had no trustworthy way to see that movement or whether it
discharged the obligation. A system that requires an API audit to discover either truth has not
removed the Operator from the loop.

## 2. State distinctions the product must render

For every addressed message, ZEO must expose these independently:

```text
AUTHORED
  -> ADMISSION_REFUSED | ADMITTED
  -> PROVIDER_PENDING | TRANSPORT_ACCEPTED
  -> ENDPOINT_PENDING | SESSION_INJECTED
  -> CONSUMED
  -> RESPONSE_DUE | RESPONSE_ADMITTED | RESPONSE_REFUSED
  -> OBLIGATION_DISCHARGED | OBLIGATION_OPEN
```

No arrow may be inferred from the one before it. In particular:

- GitHub comment creation proves only `TRANSPORT_ACCEPTED` by the adapter;
- a live poller proves neither endpoint delivery nor consumption;
- a model response proves neither envelope admission nor scope completion;
- a valid envelope can still leave the requested obligation open;
- an invalid envelope can contain useful evidence without becoming governed authority; and
- Operator copy/paste is navigation evidence only and creates no delivery or authorization fact.

The organization briefing should show one actionable row rather than raw issue traffic:

```text
zes6 handover review · AMBER
Replacement reviewer sas5 responded, but the response was refused by admission
Reason: 5 envelope defects; PR #444 review omitted
Correction delivered to sas5 at 17:50Z · consumption not yet proven
Next: sas5 re-files by 18:10Z · no Operator action
```

## 3. Immediate operating rule during bootstrap

Until MG-A and COORD-T2 are live:

1. A Principal reads the durable issue stream to exhaustion before acting on an Operator-relayed
   summary. The summary can be stale by the time it is pasted.
2. Every received body passes the canonical envelope linter before it changes a gate.
3. The Principal compares the response's exact scope and bindings with the causative request;
   syntactic validity alone does not discharge the obligation.
4. Provider acceptance is reported as `TRANSPORT_ACCEPTED`, never `DELIVERED` or `CONSUMED`.
5. A missed deadline routes one governed replacement or incident. It does not ask the Operator to
   find, paste, wake or adjudicate the recipient.
6. A correction is delivered on the recipient project's watched thread as well as the fleet
   coordination thread, using identical message bytes.
7. No inline report from any seat becomes the only location of a decision, finding, verdict,
   handover or next action.

These are transitional disciplines, not a substitute for the runtime mechanism.

## 4. Acceptance fixture

Add the following fixture to COORD-T3 and zeo-app dogfood acceptance:

1. Principal emits one admitted bounded review request to a foreign-project Sparring through the
   configured GitHub Issues adapter.
2. The provider accepts the comment, but the recipient has not consumed it. The app renders
   `TRANSPORT_ACCEPTED / CONSUMPTION_PENDING`; it does not say delivered.
3. The external supervisor injects exactly one occurrence into the exact idle recipient endpoint.
   Restarting the supervisor or polling twice creates no second turn.
4. The recipient emits a malformed and under-scoped verdict equivalent to comment `5544317624`.
   Admission refuses it with the five observed syntax defects and one scope-obligation finding.
5. Useful evidence remains inspectable, but neither the review gate nor the rotation phase moves.
6. ZEO generates and delivers one correction request without Operator copy/paste.
7. A canonical response covering both exact heads is admitted, consumed by the Principal, and
   changes the review obligation once.
8. The Principal's status receipt fans the new state to exactly the same-project Master and
   Sparring, not the whole fleet.
9. The app updates the purpose-bound card from amber to the next truthful phase and preserves the
   evidence disclosure.
10. Across the complete run, the Operator performs zero message copying, recipient resolution,
    issue refreshes, wakeups or protocol linting.

The negative control must first demonstrate the current escape: a GitHub comment exists, a poller
is live, the Operator sees no state transition, and an invalid response appears useful enough to
tempt manual admission.

## 5. Routing and rest state

This fixture is folded into the existing dependency map. It creates no new program and does not
authorize implementation ahead of the currently ruled runtime sequence. Master carries it into
the existing `MG-A -> COORD-T2 -> COORD-T3` acceptance chain at the next authorized map revision.
Sparring reviews only whether this incident is represented faithfully and whether the fixture can
falsify the current manual-relay escape.

**RESTING STATE: `INCIDENT_RECORDED / EXISTING_MECHANISMS_OWN_REPAIR / IMPLEMENTATION_NOT_AUTHORIZED`.**
