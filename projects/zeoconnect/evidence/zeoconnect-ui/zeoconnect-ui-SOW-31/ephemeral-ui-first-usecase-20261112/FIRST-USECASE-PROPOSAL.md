# First real ephemeral UI use case: a HubSpot draft approval in app.zeo.ac

sow: zeoconnect-ui-SOW-31 receiving / zeoconnect-seat-SOW-19 / App34. PROPOSED under Architect msg-architect-architect-zeoconnect-ui-zeoconnect-order-2-20261112, not implementation, activation or provider-write admission.

The operator's own newsletter task requests an already permitted HubSpot draft update. App shows one source-backed ephemeral approval card. Its trusted host Review control opens https://connect.zeo.ac/approvals/{approval_id}; the person signs in and decides against Connect's exact preview. The requesting actor resumes the same Broker idempotency key. App changes the task outcome only after an authenticated, task/draft/request-digest-bound recorded Broker result or refusal is durably received. This is one use case, not a generic card platform or key-entry form.

## Actual source, not a live claim

- Observed Core gold c18519027f7fa17da04ccf5796ed3ccd569f3fca: contracts/zeocore-v1/ui.intervention-card.schema.json and .d.ts; src/zeo_core/contracts/ui/intervention_cards.py Approval (979-1005); widgets.py DataRef/WidgetUpsert/WidgetBoard. The registered Core-profile component is intervention_card, situation approval. It is display only, no action fields, identity or audit. packages/react is private/unpublished @zeocore/react0.1.0; source has renderer and strict byte ingress plus semantic validation. Core owner ans_5db52cf5c0105d9e confirms merged, not released/installed, no live App consumer trace.
- Observed App gold e24013c61b1eb2fc3a5f6a8a62d13e29d1faf8bc: TS Next/React host/Fastify API; api.ts only accepts situation=source_item. An Approval TypeScript type is not renderer/feed support. App-owned facts/pins: /Volumes/ZeoWorkCS/zeo-evidence/zeoapp/ui31-receiving-20261112/. No Broker result bridge or new producer/writer is admitted. /api/agent/operator-feeds belongs to the Architect publisher, not this use case.
- Observed Connect gold532b97c5cd2a5d8a3085aef5fe18522f6b546af3: app/broker/member.py ApprovalRecord supplies approval_id, request_digest, operation_id, preview, status, issued_at, expires_at, decided_at. The digest already has sha256: prefix and statuses match Core. Current WEB PendingItem/ApprovalView lacks request_digest/issued_at/full terminal lifecycle; snapshot_digest is a different binding and must NOT replace request_digest. A bounded authorised projection is needed, not page scraping or an invented mapping.
- Installed: App owner holds only historical Do594/Python7043 receipt and reports no newer TS activation receipt; v11 was a build. That is peer-held history, not a fresh host probe. No integrated or installed ephemeral approval journey is evidenced.

## Ownership and boundaries

Connect owns canonical approval/request digest, preview, timestamps, decision authority/audit and Broker result. It must project only what the bound viewer may read, including org/resource checks; no generic cross-org export. App owns authenticated host provenance, task/draft/request binding, strict ingress/registered renderer, trusted canonical Review mapping and durable task-outcome adapter. Core owns schema/semantic validator/renderer contract and a pinned consumer-artifact agreement; no new Core kind is proposed. Ops owns separate installed-host admission/activation and observation. UI supplies the projection/consumer contract and acceptance vectors; code ownership and qualification slots must be assigned before implementation.

The component grants no authority and emits no approve/reject command. The trusted host derives a fixed Connect URL from a verified server-bound approval id; safeURL/any-HTTPS is insufficient. Never take a destination/credential/command from model text or card data. Current Connect authority is checked on its canonical page/action, independent of App transport acknowledgement. Browser delegation identity alone is not a grant to read an approval or execute an operation. No provider key, bearer, raw idempotency key, human cookie or authority nonce enters a component.

App stores no competing approval decision. An approved or consumed approval is NOT proof of provider success. accepted/read/answered receipts, run-result/v1, a click, return navigation or a model's done claim cannot stand in for the Broker's business outcome. Missing/unknown stays pending. The result adapter needs an agreed owning-service contract; it is not installed today.

## Minimal wire and lifecycle

Use current ui.intervention-card approval, not the older ui.result-card PoC and not a source_item coercion. Bind the Core widget profile before emitting intervention_card; locked four-widget clients must refuse it. Producer emits a DataRef payload and widget.upsert with stable widget id, host-owned request context and monotonic revision. Approval ids/digests are copied exactly from the source. Preserve source-issued/decided times; never substitute collection time. A changed request/context supersedes old updates.

A pending payload omits decided_at; nonpending requires the actual source time. Expired is not a new approval status: source expiry/authority failure produces unavailable/disabled host navigation, not fabricated refused/decided data. Reject malformed ids, unsupported text, unknown keys, duplicate JSON and overbounds without repairing/truncating the exact preview. Approval preview is bounded by Core's2000characters/4096UTF8bytes. Invalid or ambiguous input yields an independent unavailable fallback; no partial sensitive preview. Request_digest is the approved-request binding, not snapshot_digest.

```mermaid
flowchart LR
  J[Own newsletter task] --> B[Broker invocation]
  B --> C[Connect approval record]
  C --> P[Authorised bounded projection]
  P --> A[App registered read-only card]
  A --> H[Human opens canonical Connect review]
  H --> C
  C --> B
  B --> R[Recorded result or refusal]
  R --> O[App durable outcome binding]
  O --> A
```

## Missing pieces before it can run

| Piece | Receiving owner | Exact release condition |
|---|---|---|
| Approval projection/reader authority | Connect | Agreed bounded source contract with exact digest/times and viewer/org/resource checks, including terminal states; no authority inferred from identity-only delegation |
| Frontend artifact/profile adoption | Core and App | Owner-approved pinned renderer/validator artifact from c185 or agreed successor, matching semantics/strict byte ingress; unpublished does not mean installed |
| App host and source slot | App | Dedicated authorised producer/consumer path and fixed Connect review mapping; no reuse of Architect publisher credentials or source_item coercion |
| Broker outcome bridge | Connect and App | Authenticated task/draft/digest-bound result mapped to durable App outcome; replay must not duplicate the effect |
| Qualified source and live consumer | Owning maintainers/Runtime/Ops | Design/coverage, admitted exact-source full gates and both readers, Architect signature/zeomerger, actual TS host activation/admission and a separate attended own-product trace |

Existing App PR168 auth/session and163 reporter are not the bridge. Existing UI31 H1/native refusal holds stay intact; no old slot, unsafe f26 or alternative identity is reused. A fixture/fake qualifies source only; it does not prove installed acceptance. Actual account/operation grants and any live provider write require their existing operator authority; no allowlist/pin/control is widened by this proposal.

## Acceptance cases to freeze before code (not executed)

1. One authenticated own draft request renders exact id/digest/preview/times and opens only its canonical Connect review. No component effect.
2. Human approved/refused decision is reflected from the owning record; click/return/transport ack never completes a task.
3. Only a correlated recorded Broker result/refusal completes the appropriate task state. approved/consumed without result stays unresolved.
4. Foreign org/person/draft, revoked membership, changed digest, missing timestamps and expired authority fail closed without private preview or a usable host action.
5. Duplicate/reordered/superseded events cannot overwrite a newer context or cause a second effect; retries preserve the original idempotency key server-side.
6. Unsupported profile, duplicate JSON, explicit optional null, invalid pending/decided combination, markup/control/overbound preview and malformed digest refuse/unavailable, never a repaired card.
7. No key/secret, arbitrary URL fetch, generated HTML/JS or extra action can be smuggled through the payload or host navigation.

## Dates: proposal versus source versus live

UI delivers this checked proposal for12Nov23:00Z and can freeze its draft mapping/negative-case packet to both readers by13Nov12:00Z. That is a design deliverable, not source approval. Connect must date its projection/result part once this use case is named. App has explicitly admitted no implementation/gate/consumer date. Therefore a source-PR or installed-E2E date is not committed: it needs owner contract agreement, actual qualification and host activation. Do not relabel the14Nov wheel, a schema/type export or a build as consumer acceptance. Next dated planning checkpoint:13Nov12:00Z; report the exact remaining owner/slot then, not a fictional live date.

**Pilot admission condition.** Connect gold 532b97c5 app/broker/member.py lines1598–1689 supports an exact pending approval when the operation is not approval-free and no standing reservation admits it. HubSpot update_draft is distinct from approval-free create_draft. Use only a genuine Broker approval_required response for a permitted update that requires exact approval; do not revoke or change standing grants to manufacture a card. Maintainer confirmation of a usable pilot organisation/connection/request route is still missing. If a request is already admitted under standing authority, show its truthful outcome through the agreed outcome path; never label it pending approval. No live request was made for this proposal.
