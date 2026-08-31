---
brief: zero-employee-go-remaining-program
n: 09
slug: unit-8
project: zero-employee
genre: brief
created: '2026-08-31'
updated: '2026-08-31'
status: ESTATE-PERSUASIVE
prepared_by: 'principal zep1-predecessor (runtime lost 2026-08-31; roles/ORG-CHART.md)'
provenance: 'Operator-stored Principal estate. Body bytes are the original document, unmodified. Frontmatter added by sparring/zes2 for gate conformance only and carries no endorsement: PERSUASIVE until the live Principal re-decides (PRINCIPAL-SEAT-MEMORY-2026-08-31.md).'
---

# Unit 8 — independent assurance, acceptance and value evidence

Authority: **PROPOSED**.

## Outcome

The organization proves that delivered work satisfies executable predicates, remains independently reviewed, and distinguishes technical correctness from qualitative judgment and business value.

## Objects

`EvidenceItem`, `VerificationRun`, `ReviewAssignment`, `VerdictReceipt`, `AcceptanceReceipt`, `ComparisonReceipt`, `OutcomeReceipt`, `AssuranceException`.

Each binds mandate/predicate, delivery head or artifact digest, producer identity, verifier identity, method, environment, time, result and limitations.

## Three contracts

1. **Technical acceptance**: deterministic or expert evidence that predicates hold.
2. **Operator judgment**: purpose, taste, risk and business acceptance.
3. **Provider acknowledgement**: mechanical GitHub/forge approval or merge state.

They may corroborate one another but never collapse into one status. Provider approval cannot substitute for technical acceptance; technical acceptance cannot invent Operator taste.

## Independent review

Reviewer must be a distinct stable seat/binding and must not share the producer’s provider context. Where forge rules matter, numeric subject independence is bound explicitly. Exact-head binding is mandatory. Review verdicts are immutable per receipt; later verdicts do not rewrite earlier ones.

## Value evidence

Accepted delivery, business outcome, risk reduction, learning, market signal and Operator judgment are distinct value-evidence kinds. Resource efficiency is surfaced as a question with context, never a pass/fail score.

## Acceptance probes

Review at stale head; author and reviewer same subject; helper-authored review; approved then changes requested; ambiguous review recency; technical pass but Operator rejects appearance; Operator likes technically unsafe output; outcome claimed before observation window; duplicate acceptance; acceptance predicate amended after evidence; missing limitation; mutation-insensitive test; provider check green on wrong SHA; non-code artifact without digest.

## Closure gate

Code and non-code deliveries traverse the same receipt model. At least one mechanically correct delivery is rejected or refined on qualitative judgment without corrupting its technical verdict. At least one mutation proof demonstrates the assurance suite can fail.

## Non-goals

No universal quality score, automated taste metric, revenue attribution engine or replacement for external market evidence.

## Assurance assignment

ReviewAssignment fields: mandate/predicate, delivery exact ref, required methods, reviewer seat eligibility, prohibited producer bindings/contexts, provider-subject requirement, evidence freshness, deadline and materiality. Assignment occurs before verdict and cannot be retrofitted after the reviewer sees authorship conflicts.

VerdictReceipt fields: assignment, reviewer seat/runtime/provider subject, exact artifact/head, methods executed, environment receipts, predicate-by-predicate dispositions, findings, limitations, dissent and immutable verdict (`ACCEPT`, `REVISE`, `REFUSE`, `INCONCLUSIVE`). A new verdict references but never edits the previous one.

AcceptanceReceipt consumes named verdicts/evidence and records which mandate predicates become satisfied. It refuses if any evidence is stale, at a different head, produced by an ineligible identity or outside its observation window.

## Verification methods

`DETERMINISTIC_TEST`, `STATIC_ANALYSIS`, `MUTATION_PROBE`, `STRUCTURAL_INSPECTION`, `EXACT_HEAD_CI`, `ADVERSARIAL_EXECUTION`, `BLIND_COMPARISON`, `OPERATOR_JUDGMENT`, `MARKET_OBSERVATION`. Each method has a versioned contract and evidence schema. Test names alone are insufficient; return paths/assertion mechanics are inspected or mutation-proven.

## Comparison and qualitative evidence

ComparisonReceipt binds artifacts A/B, blinding policy, comparator identity, qualitative observations, chosen direction and confidence boundary. It never invents a numeric score from “cheap”, “ugly” or “unclear”. Market outcome remains separate and may later contradict preference.

## Commands/codes

```text
zeo assurance assign --spec FILE
zeo assurance evidence add --assignment ID --artifact FILE
zeo assurance verdict --assignment ID --verdict FILE
zeo assurance accept --mandate ID --predicates FILE
zeo compare open|record|reveal
zeo outcome record --mandate ID --spec FILE
```

Codes: `REVIEWER_NOT_INDEPENDENT`, `REVIEW_PROVIDER_SUBJECT_COLLISION`, `REVIEW_EXACT_HEAD_MISMATCH`, `EVIDENCE_STALE`, `EVIDENCE_METHOD_UNPROVEN`, `VERDICT_PREDICATE_MISSING`, `ACCEPTANCE_CONTRACT_COLLAPSED`, `COMPARISON_BLINDING_BROKEN`, `JUDGMENT_FALSE_PRECISION`, `OUTCOME_WINDOW_INCOMPLETE`.

## Packetization

- **8A**: assignments, evidence, exact-head verdicts and identity eligibility.
- **8B**: acceptance receipt consuming multiple contract types.
- **8C**: mutation/adversarial method registry and blind comparison.
- **8D**: outcome/value evidence and code/non-code parity.

## Expanded closure evidence

Stale head; author/reviewer collision at seat and numeric-subject layers; provider child review; APPROVED→CHANGES recency; mutation proving a gate matters; technical accept + visual reject; visual accept + safety refusal; blind comparison leak; non-code digest; delayed market outcome; acceptance replay; SQLite rebuild; and a full decision packet that hides raw technical detail but retains drill-down.
