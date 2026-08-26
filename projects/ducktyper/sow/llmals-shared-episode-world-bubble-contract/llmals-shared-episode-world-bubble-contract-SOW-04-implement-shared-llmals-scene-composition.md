---
sow: llmals-shared-episode-world-bubble-contract
n: 4
schema_rev: 17
project: ducktyper
status: PROGRESS
lifecycle: DESIGN-MEMO
created: '2026-08-26'
updated: '2026-08-26'
genre: sow
done_when: Semantic-only LLMaLS intent compiles to deterministic plans and shared
  obstacle verification proves E04 plus a non-004 fixture.
restaufwand: 8
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: 'ruling: RULING-381'
---

# SOW-04: Implement shared LLMaLS scene composition obstacle contract

## Problem

Episode authoring and rendering currently expose several independent composition
authorities: literal prop IDs and grid positions, world-prop pins with x/y
coordinates, and renderer-local bubble obstacles. Episode 004 could be repaired
with another private override, but that would leave the next episode exposed to
the same collisions and incoherent world composition.

## Desired invariant

LLMaLS may author semantic scene intent only. A deterministic compiler owns the
frozen composition plan and its hash; renderers consume that plan without
replacement randomness or per-episode exceptions. A shared typed obstacle
inventory is the only collision input for baked speech bubbles, props, display
surfaces, cast silhouettes, captions, and safe margins. Blink remains an
internal default/silent-only cast policy.

## Approach

- Define separate semantic-intent and compiled-plan schemas, with negative
  validation coverage for coordinates, asset IDs, seeds, bubble exceptions, and
  blink directives.
- Resolve semantic environment, furniture, prop family, stable seed, geometry,
  and asset selection through one pure plan compiler with a content hash.
- Promote render obstacles into a typed plan-owned inventory and verify every
  baked bubble body and tail against it after placement.
- Add a semantic-only non-004 fixture alongside E04 contract coverage, then
  produce deterministic-plan diagnostics and render/contact-sheet packets.

## Done when

The RULING-381 evidence set is green: negative schema tests, byte-identical
two-run plan identity, edge fixtures, E04 plus a semantic-only non-004 fixture,
the full repository gate, and operator-reviewed render/contact-sheet packets.
