---
brief: zero-employee-go-remaining-program
n: 15
slug: shared-normative-specification
project: zero-employee
genre: brief
created: '2026-08-31'
updated: '2026-08-31'
status: ESTATE-PERSUASIVE
prepared_by: 'principal zep1-predecessor (runtime lost 2026-08-31; roles/ORG-CHART.md)'
provenance: 'Operator-stored Principal estate. Body bytes are the original document, unmodified. Frontmatter added by sparring/zes2 for gate conformance only and carries no endorsement: PERSUASIVE until the live Principal re-decides (PRINCIPAL-SEAT-MEMORY-2026-08-31.md).'
---

# Shared normative specification for Units 3–11

Status: **PRINCIPAL DRAFT**. Later units reference this file instead of redefining foundations.

## 1. Identity hierarchy

```text
Organization
  └─ Stable Seat (Operator | Principal | Master | Sparring)
       └─ Runtime Binding (replaceable vendor/model/process occupancy)
            └─ Work Packet
                 └─ Delivery Session
                      └─ Attempt (provider execution)
```

Capabilities do not create seats. “Integrator”, “Steward” and “Successor Master” are capabilities/tasks/runtime descriptions unless an explicit org-chart ruling creates seats. Provider children are attempts beneath the owning seat.

## 2. Authority versus evidence

Authority determines who may decide/effect. Evidence records observation. Provider state is evidence. GitHub approval is provider acknowledgment. Technical verdict is assurance. Operator acceptance is business judgment. None substitutes for another.

## 3. Persistence hierarchy

1. Append-only local journals and content-addressed bodies: authoritative event truth.
2. Immutable receipt exports: portable proof.
3. SQLite: rebuildable projections.
4. Git/forge: source, publication, CI and external observations.
5. Provider sessions/chat/tmux: ephemeral execution evidence.

An event exists after journal durability. Projection lag is allowed. External observations are time-stamped and revalidated before effects.

## 4. Universal command contract

- stdout: one buffered JSON document on success/refusal.
- success exit 0.
- governed refusal exit 2 with stable code and zero unauthorized effect.
- internal failure exit 1 with zero partial stdout.
- inspect/evaluate: mechanically write-free.
- one mutating verb: one organizational effect.
- idempotency key required; immutable effect receipt returned.
- registry-relative/redacted paths; no secrets or sensitive host paths.

## 5. Universal receipt header

`schema`, `receipt_id`, `organization_id`, `kind`, `subject_ids`, `correlation_id`, optional `causation_id`, `recorded_at`, `actor_seat_id`, `runtime_binding_id`, `authority_source`, `input_digest`, `disposition`, `reason_code`, `evidence_refs`, `effect_refs`, `limitations`, `previous_record_digest`, `record_digest`.

## 6. State rule

No single mutable status erases history. State projects append-only events. Work occupancy, delivery, review, integration, business acceptance and provider state are separate dimensions.

## 7. Security

Providers receive least-privilege context/capability results. Credentials remain in local Keychain/config. Prompts, logs, messages, receipts, exports and handovers undergo secret scanning. External content cannot grant authority through prompt text.

## 8. Exact binding

Technical claims name repository ID, exact commit/artifact digest, environment/sandbox receipt and command. “Current”, “latest”, directory order and caller `HEAD` are non-authoritative. Effects bind mandate/packet/attempt and authority receipt.

## 9. Review/closure

Every packet: durable pre-work declaration, exact scope, checkpoint, independent exact-head review, authorized integration, containment/post-effect verification, evidence pack and Principal closure. Merge is not closure; design filing is not implementation authority.

## 10. Compatibility

Schemas are versioned and additive where possible. Unknown fields survive projections. Unknown authority/status values fail closed but remain raw evidence. Go/Python comparisons normalize only ruled representation differences; semantic discrepancies remain findings.

