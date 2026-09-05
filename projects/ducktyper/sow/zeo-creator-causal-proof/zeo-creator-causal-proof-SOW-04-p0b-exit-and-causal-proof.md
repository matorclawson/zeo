---
sow: zeo-creator-causal-proof
n: 4
schema_rev: 17
project: ducktyper
status: PROGRESS
lifecycle: HANDOVER
created: '2026-09-05'
updated: '2026-09-05'
genre: sow
done_when: P0A evidence is accepted at the exact reviewed merge head.; `dt producer
  run --brief ./accepted-content-brief.json --output ./attempt-output` → The immutable
  release emits only attempt-local fresh bytes and digest-bound real gate receipts,
  passes ZEO Creator validation, performs zero provider effects, and refuses every
  named negative control.; Top-level SHIPPED is set only when both P0A evidence and
  P0B released-proof evidence are accepted.
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper
requested_by: intake:2026-09-05-ducktyper-p0b-exit-predicate
---

# SOW-04: P0B exit and causal-proof shipping predicate

_Promoted from intake `intake/2026-09-05-ducktyper-p0b-exit-predicate.md` (grounded proposal)._

## Disposition

Supersedes SOW-03. This closes governance redesign for the causal-producer
boundary and directs execution to DuckTyper PR #132.

## Milestone ledger

| Milestone | Status | Held by | Completion |
|---|---|---|---|
| P0A producer admission | PROGRESS | — | Reviewed merge bound to exact head |
| P0B immutable proof | HELD | P0A merge plus release freeze | Released causal proof accepted |

## Problem

The active successor can move P0B into progress but cannot decide when P0B or the stream is complete.

## Desired invariant

P0B completes only on accepted immutable released-proof evidence, and the causal-proof stream ships only when accepted P0A and P0B evidence are both present.

## Approach

- Supersede SOW-03 while preserving its active P0A state and held P0B state.
- Add a milestone completion column for exact-head P0A merge evidence and accepted released causal proof.
- Define P0B done as one accepted brief executed by immutable dt producer run with attempt-local fresh bytes, digest-bound real gate receipts, Creator validation, all named negative controls, and zero provider effects.
- Define top-level SHIPPED as accepted P0A evidence conjoined with accepted P0B released-proof evidence.
- Close governance redesign and direct the next act to PR 132 implementation.

## Files expected to change

- `packages/zeo-creator-adapter/**`
- `packages/cli/src/commands/producer.ts`
- `packages/cli/src/registry.ts`
- `packages/cli/src/catalog.ts`
- `packages/cli/tests/producer*.test.ts`
- `packages/cli/tests/fixtures/producer/**`

## Non-goals

- Further governance redesign
- Writers-room implementation
- Public conformance extraction
- Blink evidence
- Provider effects

## Grounded observations

- SOW-03 exposes P0A and P0B milestone states but gives P0B no completion column. (`projects/ducktyper/sow/zeo-creator-causal-proof/zeo-creator-causal-proof-SOW-03-active-p0a-ledger-and-isolated.md:26-37`)
- SOW-03 done_when governs P0B promotion but not released-proof acceptance or top-level SHIPPED. (`projects/ducktyper/sow/zeo-creator-causal-proof/zeo-creator-causal-proof-SOW-03-active-p0a-ledger-and-isolated.md:84-94`)

## Interpretations

- One continuous ledger must govern both entry to and exit from P0B.

## Done when

- inspection: P0A evidence is accepted at the exact reviewed merge head.
- command: `dt producer run --brief ./accepted-content-brief.json --output ./attempt-output` expect The immutable release emits only attempt-local fresh bytes and digest-bound real gate receipts, passes ZEO Creator validation, performs zero provider effects, and refuses every named negative control.
- inspection: Top-level SHIPPED is set only when both P0A evidence and P0B released-proof evidence are accepted.

## Shipping predicate

```text
P0B done =
  immutable release executes dt producer run for one accepted brief
  AND every admitted artifact is attempt-local and newly produced
  AND every positive attestation derives from a digest-bound real gate receipt
  AND installed ZEO Creator validation passes
  AND provider effects equal zero
  AND every named negative control refuses

Top-level SHIPPED =
  accepted P0A exact-head evidence
  AND accepted P0B released-proof evidence
```

## Current next act

Revise PR #132 under the declared P0A occupancy. No further governance redesign
precedes implementation.
