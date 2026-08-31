---
brief: zero-employee-go-remaining-program
n: 04
slug: unit-3
project: zero-employee
genre: brief
created: '2026-08-31'
updated: '2026-08-31'
status: ESTATE-PERSUASIVE
prepared_by: 'principal zep1-predecessor (runtime lost 2026-08-31; roles/ORG-CHART.md)'
provenance: 'Operator-stored Principal estate. Body bytes are the original document, unmodified. Frontmatter added by sparring/zes2 for gate conformance only and carries no endorsement: PERSUASIVE until the live Principal re-decides (PRINCIPAL-SEAT-MEMORY-2026-08-31.md).'
---

# Unit 3 — executable mandates, judgments and organizational decisions

Authority: **PROPOSED**, constrained by operative mandate-over-SOW and Operator-control-plane doctrine.

## Outcome

Natural-language purpose becomes a versioned executable mandate whose machine predicates, authority boundaries and acceptance evidence are explicit. Prose explains intent; it never impersonates runtime state.

## Terminology

`Mandate` is the canonical executable object. `SOW` is a human-facing authored projection/import genre. When they disagree, the mandate binds and the SOW is diagnosed as drift.

## Core schema

Mandate: ID, organization, title, purpose, authority source, accountable seat, beneficiaries, scope inclusions/exclusions, artifact classes, dependencies, ownership keys, risk class, resource allowance, decision rights, acceptance predicate references, amendment chain, lifecycle policy and timestamps.

AcceptancePredicate: stable ID, kind, inputs, deterministic evaluator or named judgment authority, required evidence, materiality, timeout and failure disposition.

MandateAmendment: immutable patch against exact mandate version, reason, authority, affected predicates/budget/scope, supersession relation and effective time.

JudgmentReceipt: immutable Operator utterance, exact artifact/context, authority, interpretation proposal carrying utterance ID, hypothesis, revision request, comparison evidence, supersession and market outcome links. No inferred numeric taste score.

DecisionReceipt: question, options, recommendation, evidence, reversible/irreversible classification, deadline, deciding authority, natural-language answer and bound effect allowance.

## Vertical slice

Operator says “this looks cheap.” ZEO preserves the utterance, Mator proposes an interpretation, Master produces one coherent revision under allowance, Sparring compares without invented scoring, and Operator is interrupted again only on divergence, budget exhaustion or brand-level choice.

## Legacy import

Import both `sow/` and `projects/*/sow/`; preserve raw fields verbatim; never use genre as identity; quarantine missing/contaminated enums; resolve repositories through a registry; identify rulings by filename + digest + declared identity, never number alone. Import creates observations and proposals, never retrospective executable truth.

## Acceptance probes

SOW/mandate disagreement; unknown status prose; amendment against stale version; predicate without evidence source; judgment interpretation without utterance; edited utterance; changed mind; two authorities decide; expired decision; unbounded scope; prose claiming completion; acceptance evidence at wrong head; non-code artifact; decision replay; irreversible effect without explicit allowance.

## Kernel slice vs closure

Kernel slice needs one mandate, one amendment, one decision and one judgment receipt. Full closure additionally needs legacy import, all predicate kinds, non-code artifacts, schema/version compatibility and complete operator-control-plane tests.

## Non-goals

No provider execution, messaging transport, budget scheduler, channel rendering or hosted workflow engine.

## Normative state model

Mandate events: `DRAFTED → AUTHORIZED → ACTIVE → AMENDED* → SATISFIED|CANCELLED|EXPIRED`. Authorization and business acceptance are receipts, never mutations of the authored mandate. A mandate cannot become ACTIVE until its authority source, accountable seat, acceptance predicates, risk class and allowance reference resolve. `SATISFIED` requires every required predicate to have a current acceptance receipt; `CANCELLED` preserves delivered artifacts and incurred resources.

Judgment events are independent: `UTTERED → INTERPRETATION_PROPOSED → REVISION_REQUESTED → COMPARED → ACCEPTED|SUPERSEDED|ABANDONED`. A technical delivery can be accepted while a judgment round continues.

## Concrete storage/API contract

Authored canonical objects live as immutable versions under logical URIs `zeo://organizations/<org>/mandates/<id>/versions/<n>` and are journaled. SQLite tables: `mandates`, `mandate_versions`, `predicate_definitions`, `predicate_dependencies`, `amendments`, `judgment_utterances`, `judgment_interpretations`, `decision_requests`, `decision_receipts`.

Minimum commands:

```text
zeo mandate create --spec FILE
zeo mandate authorize --mandate ID --version N --decision RECEIPT
zeo mandate amend --mandate ID --base-version N --patch FILE
zeo mandate evaluate --mandate ID
zeo judgment record --artifact REF --utterance-file FILE
zeo judgment interpret --utterance ID --proposal FILE
zeo decision request --spec FILE
zeo decision consume --request ID --response-file FILE
zeo sow import --source PATH --repository-registry FILE
```

Refusal codes include `MANDATE_AUTHORITY_MISSING`, `MANDATE_VERSION_STALE`, `MANDATE_SCOPE_UNBOUNDED`, `PREDICATE_UNRESOLVED`, `PREDICATE_EVIDENCE_STALE`, `AMENDMENT_BASE_MISMATCH`, `SOW_MANDATE_DRIFT`, `JUDGMENT_UTTERANCE_MISSING`, `JUDGMENT_NUMERIC_INFERENCE_FORBIDDEN`, `DECISION_AUTHORITY_MISMATCH`, `DECISION_EXPIRED`, `DECISION_EFFECT_NOT_ALLOWED`.

## Predicate kinds

- `EXACT_TECHNICAL`: deterministic evaluator at exact artifact/head.
- `INDEPENDENT_VERDICT`: Unit 8 verdict from eligible reviewer.
- `OPERATOR_JUDGMENT`: explicit decision/judgment receipt.
- `OUTCOME_OBSERVED`: evidence after a defined observation window.
- `COMPOSITE_ALL`, `COMPOSITE_ANY`, `NOT_APPLICABLE_BY_DECISION`.

Every predicate specifies evaluator identity, required bindings, freshness, refusal behavior and whether later evidence can supersede it. Prose “done_when” imports as a proposed predicate and remains unresolved until classified.

## Packetization

- **3A kernel**: native mandate/version/authorization and one exact predicate.
- **3B**: amendment and decision-request/receipt.
- **3C**: judgment utterance/interpretation/refinement link.
- **3D**: legacy SOW adapter, dual-root import and quarantine.
- **3E**: non-code artifact predicates and complete compatibility pack.

## Expanded closure evidence

Round-trip canonical schema; stale amendment refusal; decision expiry; mandate/SOW conflict; contaminated legacy enums retained; repository registry resolution across observed naming variants; changed-mind judgment supersession; “looks cheap” with no fabricated score; code and visual artifact predicates; journal replay; Python corpus comparison; and a complete decision packet whose Operator response requires no form.
