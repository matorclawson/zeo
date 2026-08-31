---
brief: zero-employee-go-remaining-program
n: 06
slug: unit-5
project: zero-employee
genre: brief
created: '2026-08-31'
updated: '2026-08-31'
status: ESTATE-PERSUASIVE
prepared_by: 'principal zep1-predecessor (runtime lost 2026-08-31; roles/ORG-CHART.md)'
provenance: 'Operator-stored Principal estate. Body bytes are the original document, unmodified. Frontmatter added by sparring/zes2 for gate conformance only and carries no endorsement: PERSUASIVE until the live Principal re-decides (PRINCIPAL-SEAT-MEMORY-2026-08-31.md).'
---

# Unit 5 — budgets, retry, attention and Loopie Louie

Authority: **PROPOSED**, carrying accepted two-ledger and refinement doctrines pending durable ruling.

## Outcome

ZEO continues useful work within standing policy, retries recoverable failures, stops pathological loops, accounts honestly for resources and wakes the Operator only for material judgment.

## Objects

`Allowance`: tokens, money, elapsed time, attempts, refinement rounds, writable scope and expiry. `AttemptUsage`: provider-grounded usage or explicitly labeled estimate. `VarianceReceipt`: planned/actual difference and one controlled reason. `RetryDecision`: failure class, evidence, next attempt/provider and budget. `RefinementRound`: triggering judgment/evidence, coherent gap hypothesis, owner, allowance, resulting delivery and comparison verdict. `AttentionItem`: materiality, urgency, authority, coalescing key and deadline.

## Two ledgers

Resource ledger measures tokens, provider charges, fixed context tax, elapsed/idle time and recovery effort. Value ledger records accepted deliveries, outcomes, risk reduction, learning, market evidence and Operator judgments. Their ratio is a question for review, never an automatic score or refusal threshold.

Variance codes: `SCOPE_CHANGED`, `ESTIMATE_WRONG`, `BLOCKED_EXTERNAL`, `DISCOVERED_WORK`, `AS_PLANNED`, `REWORK`, `RECOVERY_REPLAY`, `IDLE_STALL`, `FIXED_CONTEXT_TAX`, `QUALITY_BAR_ESCALATION`.

## Loopie Louie policy

Refine the largest coherent revision one owner can hold—not mechanically the largest numeric gap. Continue by judgment under budget: marginal expected value versus cost, opportunity and risk. The reason is recorded; fake arithmetic is forbidden. Blind comparison is used where feasible. Operator wakes on divergence, exhausted allowance, terminal uncertainty or brand-level judgment.

## Minimum kernel slice

One provider attempt fails; ZEO classifies it, retries with another adapter, charges both attempts, preserves the packet, coalesces nonmaterial notices and delivers one decision packet only if the standing allowance cannot resolve the exception.

## Acceptance probes

Retry after effect/receipt gap; duplicate retry; provider timeout; malformed output; budget exhaustion; estimated usage presented as count; resource ledger treated as value; missing variance reason; two coupled refinement owners; unchanged approach across two rounds; blind comparator sees labels; attention storm; expired decision; Operator absent; recovery replay charged twice; Wirtschaftlichkeit threshold used as automatic refusal.

## Closure gate

A seven-day simulation produces no unbounded retry, silent failure or notification storm. Every consumed resource links to an attempt receipt. Every wake-up states why standing policy could not decide.

## Deferred

Deckungsbeitrag, target costing, price/model-mix/volume variances and full process costing wait for real revenue and provider-mix objects.

## Failure and continuation taxonomy

`TRANSIENT_PROVIDER`, `RATE_LIMIT`, `INVALID_OUTPUT`, `CAPABILITY_REFUSED`, `EXTERNAL_BLOCK`, `POLICY_REFUSAL`, `QUALITY_DIVERGENCE`, `EFFECT_AMBIGUOUS`, `RECOVERY_REQUIRED`, `BUDGET_EXHAUSTED`, `TERMINAL_UNSAFE`. Each class defines retry eligibility, required re-observation, whether provider replacement is useful, backoff ceiling, attention severity and whether a new Operator decision is mandatory.

Retries are new attempts under the same packet and cause chain. They never overwrite failed attempts. An ambiguous effect must reconcile its idempotency key before any retry. A policy refusal cannot be retried unchanged.

## Budget schema

```yaml
allowance_id: allowance_<uuid>
subject: {kind: mandate|packet|refinement, id: <id>}
limits:
  attempts: <int>
  input_tokens: <int|null>
  output_tokens: <int|null>
  provider_cost_minor: <int|null>
  elapsed_ms: <int|null>
  refinement_rounds: <int|null>
  operator_interruptions: <int|null>
reserve: <same dimensions>
valid_until: <time|null>
authority_source: <receipt>
```

Usage is provider-grounded when available. Estimated values contain `measurement: ESTIMATE`, estimator/calibration version and confidence boundary. Missing usage is `UNDECLARED`, never zero.

## Scheduler and attention policy

The scheduler ranks eligible next acts by mandate priority, material deadline, unblock value, opportunity cost and ownership availability; it does not reduce these to one fake utility number. Reasons are recorded. Attention items coalesce by `(authority, decision-kind, affected mandate, deadline window)` and must preserve dissent/urgency. Routine status never wakes Operator.

## Commands and codes

```text
zeo allowance grant|inspect|revoke
zeo attempt classify --attempt ID
zeo retry plan|execute --attempt ID
zeo refinement open|continue|close
zeo attention project --authority SEAT
zeo controlling soll-ist --mandate ID
```

Codes: `ALLOWANCE_MISSING`, `ALLOWANCE_EXHAUSTED`, `RETRY_POLICY_REFUSED`, `RETRY_EFFECT_AMBIGUOUS`, `RETRY_UNCHANGED_POLICY_FAILURE`, `USAGE_UNDECLARED`, `VALUE_EVIDENCE_MISSING`, `REFINEMENT_DIVERGED`, `ATTENTION_MATERIALITY_UNMET`.

## Packetization and closure

- **5A kernel**: allowance, usage receipt, classified retry and attention projection.
- **5B**: effect-ambiguity reconciliation, backoff and provider replacement policy.
- **5C**: two ledgers, variance receipts and trend reporting.
- **5D**: Loopie Louie rounds, blind comparison integration and seven-day scheduler test.

Closure evidence must include retry-after-effect crash, exhausted allowance, provider replacement, two-round divergence, notification storm coalescing, fixed-context tax, `UNDECLARED` honesty, absence of any Wirtschaftlichkeit refusal threshold, and a seven-day trace with bounded Operator interruptions.
