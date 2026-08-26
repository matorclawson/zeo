---
sow: productionrun-lifecycle-design
n: 1
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: DESIGN-MEMO
created: '2026-08-26'
updated: '2026-08-26'
genre: sow
done_when: "A Sparring-reviewed v2 ProductionRun implementation makes episode, HUD, and comic adapters emit one immutable RunSpec plus append-only RunRecord, and proves E04 plus a semantic-only non-004 fixture before any final render claim."
restaufwand: 6
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: "ruling: RULING-382"
depends_on:
  - "ruling: RULING-381"
  - "ruling: RULING-382"
---

# SOW-01: ProductionRun v2 lifecycle and adapter design

**Created:** 2026-08-26 · **Last-updated:** 2026-08-26 · **Status:** HELD

## Scope

This design stream maps the three real production paths and proposes the
smallest shared lifecycle required by RULING-382. The full design is
`projects/ducktyper/design/productionrun-lifecycle-design-v1-2026-08-26.md`.

## Ground

DuckTyper already has an immutable/append-only v1 kernel at
`packages/run-contract/src/types.ts:122-201` and
`packages/run-contract/src/record.ts:17-166`, but its only current CLI emission
is HUD pair planning (`packages/cli/src/commands/hud.ts:58-107`). The production
dispatcher instead executes independent episode, HUD, and comic paths
(`packages/cli/src/commands/render.ts:58-244,844-978`). Existing nested output
manifests record render metadata but not acceptance
(`packages/render-cli/src/paths.mjs:493-542`).

## Proposed implementation order

1. Complete and review RULING-381 first: semantic intent, deterministic plan,
   and canonical obstacle inventory consumed by E04 and a non-004 fixture.
2. Add `RunSpecV2` and append-only `RunRecordV2` alongside v1, with
   source/input hashes, code SHA, resolved brand, formats, seeds, provider plan,
   and terminal rejection/rerender identity.
3. Implement the three thin adapters with one staging/promotion/acceptance
   boundary and backward-compatible legacy command façades.
4. Add v2 contract, adapter-conformance, determinism, and one canonical smoke
   per surface; then route exact-head visual/audio evidence to the operator.

## Must-NOTs

- No E04-specific coordinates, prop IDs, asset IDs, bubble exceptions, or blink
  directives.
- No absolute worktree/media source identity in a RunSpec; no secrets in either
  artifact.
- No `Math.random`/implicit seed in production rendering.
- No generated, green, or timestamp-latest output is distributed without an
  operator-accepted RunRecord.
- No rejected RunRecord is mutated or repurposed for a rerender.

## Resting handover

This is design-only and has no code implementation. The next stream must use
the cited design, request Sparring review on its implementation head, and prove
both E04 and a semantic-only non-004 fixture before any E04 release render.
