---
brief: zero-employee-go-remaining-program
n: 05
slug: unit-4
project: zero-employee
genre: brief
created: '2026-08-31'
updated: '2026-08-31'
status: ESTATE-PERSUASIVE
prepared_by: 'principal zep1-predecessor (runtime lost 2026-08-31; roles/ORG-CHART.md)'
provenance: 'Operator-stored Principal estate. Body bytes are the original document, unmodified. Frontmatter added by sparring/zes2 for gate conformance only and carries no endorsement: PERSUASIVE until the live Principal re-decides (PRINCIPAL-SEAT-MEMORY-2026-08-31.md).'
---

# Unit 4 — organizational routing, ownership and delivery

Authority: **PROPOSED**, carrying the stable-seat and ownership-key doctrines.

## Outcome

ZEO routes organizational messages and work to registered seat endpoints, admits parallel execution only across disjoint ownership, and proves delivery without the Operator acting as courier.

## Objects

`SeatEndpoint` binds organization, stable seat, runtime binding, provider adapter, capabilities, delivery address and validity window. `OwnershipLease` binds packet, keys, writable scope, holder, fencing token, expiry and release. `RoutePlan` selects eligible endpoints without granting authority. `DeliveryAttempt` records adapter request, result and retry handoff. `MailboxProjection` is derived from 2D-III messages and receipts.

## Laws

- Routes target existing registered seats, never invented role names.
- Runtime replacement preserves seat identity but invalidates the old endpoint.
- Provider-native helpers are attempts under the owning seat; they cannot satisfy independent review.
- Sequential single-owner is default for coupled work.
- Parallel work requires disjoint declared ownership keys.
- A stale fencing token cannot write, merge, acknowledge or renew.
- Delivery completes only when the target authority can consume it.

## Minimum kernel slice

Route one Master packet to Codex, replace the runtime with Claude while retaining the Master seat, deliver a Sparring verdict through a distinct endpoint, and show it to Principal without Operator relay. Include one duplicate and one temporarily unavailable endpoint.

## Acceptance probes

Phantom Integrator; “Successor Master” as new seat; endpoint bound to wrong GitHub subject; two active bindings for one exclusive seat; stale lease write; overlapping path and artifact keys; rename escaping fence; route after seat ENDED; duplicate transport; delivery receipt lost; Principal unable to read verdict; Operator copied as only route; helper submits independent review; endpoint capability drift; lease expiry mid-effect.

## Closure gate

All four canonical seats appear on the project org chart with current bindings and capabilities. A routed message reaches its authority without copying. Conflicting ownership refuses before provider execution. Replacing one provider requires no mandate or seat rewrite.

## Non-goals

No retry economics, provider adapter internals, credentials, Git worktree provisioning, WhatsApp rendering or hosted synchronization.

## Normative state machines

Endpoint: `REGISTERED → AVAILABLE|UNAVAILABLE → REVOKED`; runtime binding expiry automatically makes endpoint unavailable. Lease: `REQUESTED → GRANTED → ACTIVE → RELEASED|EXPIRED|REVOKED`; fencing token increases monotonically per ownership key. Delivery attempt: `PLANNED → DISPATCHED → TRANSPORT_ACCEPTED → CONSUMED|AMBIGUOUS|FAILED`.

An ownership key is a canonical tuple `(organization, repository?, artifact-kind, artifact-id-or-path-pattern, semantic-scope)`. Path disjointness alone does not prove semantic independence; a policy classifier may declare coupled keys such as shared generated manifests, global type surfaces or visual systems.

## Route selection algorithm

1. Resolve addressed stable seat from project org chart.
2. Select current eligible runtime binding; refuse ambiguous exclusive occupancy.
3. Verify endpoint capabilities against message/work requirements.
4. Acquire ownership leases atomically and persist before provider dispatch.
5. Create delivery plan referencing the 2D-III message, never copying authority into transport metadata.
6. Dispatch with message/recipient idempotency key.
7. Record provider observation; require consumption to finish.
8. On binding replacement, invalidate old fence and redeliver pending work without changing seat/message identity.

## Storage and command surface

SQLite projections: `seat_endpoints`, `endpoint_capabilities`, `ownership_keys`, `lease_events`, `route_plans`, `delivery_attempts`, `mailbox_views`. Canonical events remain journals.

```text
zeo orgchart show --project ID
zeo endpoint register|revoke --seat ID --spec FILE
zeo route plan --message ID
zeo route dispatch --plan ID
zeo route reconcile --delivery ID
zeo lease acquire --packet ID --keys FILE
zeo lease renew|release --lease ID --fence TOKEN
```

Codes: `SEAT_UNKNOWN`, `SEAT_OCCUPANCY_AMBIGUOUS`, `ENDPOINT_UNAVAILABLE`, `ENDPOINT_CAPABILITY_MISSING`, `ROUTE_AUTHORITY_MISMATCH`, `OWNERSHIP_KEY_OVERLAP`, `OWNERSHIP_SEMANTIC_COUPLING`, `LEASE_FENCE_STALE`, `DELIVERY_NOT_CONSUMED`, `DELIVERY_RESULT_AMBIGUOUS`.

## Packetization

- **4A kernel**: org chart, endpoint registry, local routing.
- **4B**: ownership-key registry and fencing leases.
- **4C**: durable dispatch/consume reconciliation across runtime replacement.
- **4D**: cross-host synchronization boundary design only; no hosted service.

## Expanded closure evidence

Project org chart lists exactly canonical seats/current bindings; invented-seat refusal; endpoint loss/replacement; stale fence attack; lexical-disjoint but semantic-coupled work refusal; duplicate dispatch; ambiguous transport; authority unable to read; same-context helper review refusal; provider replacement preserving seat; Operator-relay count zero.
