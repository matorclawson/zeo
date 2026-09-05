---
sow: zeo-creator-causal-proof
n: 2
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: HANDOVER
created: '2026-09-05'
updated: '2026-09-05'
genre: sow
done_when: 'P0A done: corrected producer implementation is reviewed and merged without
  claiming immutable causal production proof.; P0B done: a later immutable release
  executes one causal attempt, emits only fresh bytes and real gate receipts, passes
  Creator validation, and refuses every named negative control.'
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper
requested_by: intake:2026-09-05-ducktyper-pr132-p0a-authorization
---

# SOW-02: PR 132 P0A authorization and P0B split

_Promoted from intake `intake/2026-09-05-ducktyper-pr132-p0a-authorization.md` (grounded proposal)._

## Disposition

This SOW supersedes SOW-01's mixed file occupancy and combined completion
predicate. Principal brief 02 is accepted after external review. Its review
hold is discharged. The reviewer's claim that the brief-02 identity does not
exist is corrected by the merged frontmatter itself: the durable decision is
`ducktyper-principal-zeo-creator-causal-producer-proof`, `n: 02`.

P0A is authorized against DuckTyper PR #132. This authorization admits only a
corrected producer-boundary implementation; it does not attest P0B, authorize
a release, admit blink evidence, or authorize any provider effect.

## Problem

The initial promoted SOW mixed an independent writers-room packet into its file occupancy and compressed code admission plus immutable proof into one done_when.

## Desired invariant

PR 132 may merge only as reviewed P0A producer code admission; P0 completes only after a later immutable release executes P0B, and neither stage contains writers-room changes or provider effects.

## Approach

- Preserve Principal brief 02 as the reviewed authority and record that its review hold is discharged.
- Limit P0A occupancy to packages/zeo-creator-adapter, packages/cli/src/commands/producer.ts, and packages/cli/src/catalog.ts.
- Require unsafe artifact discovery and fabricated attestation paths to be absent before merge.
- Record P0A and P0B as independent lifecycle predicates in the successor ledger.
- Keep P0B, Runtime work, writers-room work, blink work, and provider effects outside the PR 132 diff.

## Files expected to change

- `packages/zeo-creator-adapter/**`
- `packages/cli/src/commands/producer.ts`
- `packages/cli/src/catalog.ts`

## Non-goals

- Writers-room Python changes
- Blink animation or its render evidence
- Claiming P0 complete at PR merge
- Runtime or connector implementation
- Provider effects

## Grounded observations

- The merged decision record is Principal brief 02, so SOW-01's brief-02 hold names an existing document. (`projects/ducktyper/briefs/ducktyper-principal-zeo-creator-causal-producer-proof-2026-09-05.md:1-25`)
- The decision already separates writers-room defects into an independent Python packet. (`projects/ducktyper/briefs/ducktyper-principal-zeo-creator-causal-producer-proof-2026-09-05.md:302-329`)
- P0A admits a dev-engine causal implementation but explicitly cannot satisfy ProductionBatchReady or P0B. (`projects/ducktyper/briefs/ducktyper-principal-zeo-creator-causal-producer-proof-2026-09-05.md:331-372`)
- P0B can execute only after P0A lands because the immutable release must contain the merged producer. (`projects/ducktyper/briefs/ducktyper-principal-zeo-creator-causal-producer-proof-2026-09-05.md:374-396`)

## Interpretations

- The review discharges the design hold without changing the valid brief identity.
- The producer SOW must exclude Python writers-room paths and expose distinct P0A and P0B completion transitions.

## Done when

- inspection: P0A done: corrected producer implementation is reviewed and merged without claiming immutable causal production proof.
- inspection: P0B done: a later immutable release executes one causal attempt, emits only fresh bytes and real gate receipts, passes Creator validation, and refuses every named negative control.

## Hold

HELD for implementation on DuckTyper PR #132. P0B remains mechanically held
until P0A is reviewed, merged to `origin/main`, and included in a new immutable
engine release.
