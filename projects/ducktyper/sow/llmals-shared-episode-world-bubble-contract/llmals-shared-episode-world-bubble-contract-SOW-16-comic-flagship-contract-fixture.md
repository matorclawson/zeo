---
sow: llmals-shared-episode-world-bubble-contract
n: 16
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: HANDOVER
created: '2026-08-27'
updated: '2026-08-27'
genre: sow
done_when: "A reviewed ComicPlanV1 and ComicDeckIRV1 fixture establishes static 6-8 final-page invariants and real package tests without moving orchestration or claiming flagship readiness."
restaufwand: 12
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: "ruling: RULING-390"
depends_on:
  - "ruling: RULING-381"
  - "ruling: RULING-382"
  - "ruling: RULING-383"
  - "ruling: RULING-384"
  - "ruling: RULING-385"
  - "ruling: RULING-386"
  - "ruling: RULING-387"
  - "ruling: RULING-388"
  - "ruling: RULING-389"
  - "ruling: RULING-390"
supersedes: llmals-shared-episode-world-bubble-contract-SOW-15-ruling-390-comic-flagship-stream-charter-hold.md
---

# SOW-16: Comic flagship contract fixture handover

## Scope and receipt

This stream owns only `@sa/comic-slides` contract namespaces, schema exports,
their focused tests, and the package test command. It follows SOW-15 and
RULING-390 without rewriting either artifact.

The initial fixture establishes `ComicPlanV1` before StoryPackage freeze and
`ComicDeckIRV1` after freeze. Both reject unknown fields. The plan is semantic:
it does not admit geometry, asset identities, timing, frame, audio, transition,
seed, or renderer fields. The IR is static-product data: it declares only the
final PNG pages, PDF, contact sheet, platform caption and per-page alt text.

## Contract invariants

- A plan and IR contain exactly 6-8 final pages, with cover first and CTA last.
  Cover/CTA are not synthetic renderer mutations and cannot appear mid-deck.
- The plan carries editorial mode, thesis, page jobs, information deltas,
  dialogue function, accessibility intent and semantic visual explanation.
- The IR carries resolved compiler/catalog identities, immutable page records,
  deterministic seeds and an exact static artifact declaration.
- `static-comic-deck` is the only product tag. Video, frame, duration,
  composition and audio fields are rejected by strict schemas.
- `npm --workspace @sa/comic-slides test` now runs the actual focused suite,
  including contract tests, rather than an empty success message.

## Explicit non-goals and handoff boundary

This is not an implementation of the shared `VisualExplanationIntentV1` owner;
it defines the comic plan's semantic representation only. It does not alter
`@sa/screenwriter`, StoryPackageV1, @sa/comic-primitives, covers/image/CLI/
Studio ownership, ComicFull retirement, animation/audio harvest, catalog,
asset selection, ProductionRun, RULING-383 evidence, Fixture 994, or E04.

The frozen fixture is the input seam for the editorial-grammar, visual-catalog,
production-owner-migration and evidence streams. Those streams must consume it
after review; no stream may treat its presence as a production or operator
acceptance claim.

## Verification

- `npm --workspace @sa/comic-slides test` — 52 tests pass, including five new
  contract cases.
- `npm run typecheck --workspace @sa/comic-slides` — pass.
- `npm run lint:ci --workspace @sa/comic-slides` — pass.

## Resting status

**HELD for Master integration and the required fresh Sparring review.**
RULING-383 remains the first release gate. This fixture may proceed in its
exclusive write set but does not advance Engine v1, static flagship readiness,
six-output proof, or cadence qualification.
