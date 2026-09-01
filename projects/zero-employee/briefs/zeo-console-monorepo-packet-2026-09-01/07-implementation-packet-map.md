---
genre: principal-planning-input
project: zero-employee
packet_id: planning_53bae14c-7f05-45a6-bfc0-667b07104b8c
document_id: "07"
created: 2026-09-01
updated: 2026-09-01
status: PRINCIPAL_DRAFT
authority: "Predecessor planning input; non-operative until the grounded Principal disposition and independent Sparring review."
source_body_sha256: 88fee69bd6e64c6a96cf8754d6c5d1cf9f01a7965a9011cf3cb2193ce70b6104
---

# Implementation Packet Map

Status: `PRINCIPAL_DRAFT`

## Sequencing rule

Do not open all packets at once. Each packet requires its own reviewed scope and exact-head evidence. Console and zeocore may advance concurrently in separate repositories; Runtime and Console packets inside the monorepo may overlap only on disjoint ownership keys.

## M0 — Monorepo registry migration

Primary project: `zeo-runtime`  
Class: repository migration  
Concurrency: exclusive

Deliver:

- project/path schemas;
- `zeo-runtime` and `zeo-console` manifests;
- additive directory roots;
- project-aware gates;
- overlap/unknown-project failures;
- unchanged Runtime regression.

Done when both project Sparrings approve and protected main passes post-merge full gates.

## C0 — Console native-shell spike

Primary project: `zeo-console`  
Paths: Console only  
No production authority behavior

Prove:

- Swift app/menu-bar shell;
- bundled React/TypeScript renderer;
- `zeo-api` custom-scheme bridge to a fake bounded UDS service;
- no remote code/network;
- native PDF preview;
- keyboard and VoiceOver basics;
- deterministic build/test.

The spike chooses mechanics. It cannot claim Console A0 or persist organizational state.

## R0 — Console protocol kernel

Primary project: `zeo-runtime`  
Class: contract producer

Deliver schemas and Go behavior for:

- `PresenceProjection`;
- `DecisionPacket` subset;
- `SurfaceSpec v1` subset;
- `SurfaceActionRequest`;
- `OperatorResponseReceipt`;
- artifact metadata/content authorization;
- receipt-log projection;
- stale-state and unknown-action refusal.

Console compatibility fixtures are mandatory.

## C1 — Console A0 honest vertical slice

Primary project: `zeo-console`

Consume R0 and implement:

- real coordinator presence;
- one decision surface;
- one artifact preview;
- deliberate response;
- receipt log;
- fail-closed stale/unknown behavior.

Earns `CONSOLE_KERNEL_ACCEPTED`, never Unit 9 closure.

## Q0 — Quote-domain contracts

Primary project: `zeo-runtime`

Deliver:

- inquiry observation;
- requirement field with observed/inferred/missing provenance;
- quote calculation input/output;
- pricing source reference;
- quote artifact metadata;
- exception proposal;
- send proposal;
- follow-up proposal;
- Lucy and David fixtures.

No provider connection required.

## C2 — Local quote desk

Primary project: `zeo-console`

Implement:

- inquiry import/capture;
- requirements correction;
- missing-information surface;
- quote preview;
- margin/capacity exception;
- print/export;
- history/retrieval.

No external send.

## ZC1 — zeocore custody foundation

Separate public zeocore project/repository.

- `SecretStore` seam;
- real single-tenant persistence;
- migrations;
- canaries and refusal/no-effect;
- no new provider connector coupling.

## ZC2 — Google connection vertical

- enrollment and identity probe;
- Drive/Sheets reads;
- Gmail draft/send business operation;
- health/reconnect/revoke;
- idempotency and ambiguity;
- TypeScript client and conformance.

## R1 — Connection authority adapter

Primary project: `zeo-runtime`

- `ConnectionProjection` consumption;
- exact `EffectAuthorization`;
- zeocore/ZEOconnect endpoint adapter;
- Broker receipt disposition;
- connection/effect refusal and revocation;
- no reusable secrets.

## C3 — Connected quote desk

Primary project: `zeo-console`

- connection cards/repair;
- Google source selection;
- send-approved-quote decision;
- effect/ambiguity rendering;
- follow-up state.

## C4 — Capture

- push-to-talk;
- local audio artifact;
- transcription adapter;
- observed/inferred labels;
- correction and manual confirmation;
- privacy/retention controls.

Meeting/system audio is a later packet.

## D0 — November media dogfood

Class: cross-project product fixture

Use already accepted Runtime, Console and connection capabilities to run:

```text
record → transcribe → edit → render → review → publish → receipts → outcomes
```

No new foundational behavior may be smuggled into the dogfood packet. Deficiencies return to the owning project as bounded findings.

## U11 — Productization

Remains under Unit 11:

- signed/notarized distribution;
- installer and service lifecycle;
- production updates;
- clean-Mac onboarding;
- migration/rollback;
- repair and support;
- Go-primary release decision.

## Parallelism map

Safe initial parallel lanes after M0:

| Lane A | Lane B | Condition |
|---|---|---|
| R0 protocol kernel | C0 shell spike | no shared path mutation; fixtures agreed |
| Q0 quote contracts | C1 visual refinement | C1 does not invent Q0 semantics |
| C2 local quote UI | ZC1 zeocore custody | separate repos |
| R1 connection adapter | ZC2 Google connector | frozen authorization/receipt contract |

Unsafe:

- two Console packets editing renderer components simultaneously;
- repository migration during any implementation packet;
- Console and Runtime both editing `protocol/`;
- dogfood packet fixing component behavior;
- ZEOconnect hosted custody before its own ruling.

