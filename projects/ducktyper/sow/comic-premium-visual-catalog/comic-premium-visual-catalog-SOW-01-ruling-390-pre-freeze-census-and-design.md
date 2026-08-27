---
sow: comic-premium-visual-catalog
n: 1
schema_rev: 17
project: ducktyper
status: FINDING
lifecycle: RECON
created: '2026-08-27'
updated: '2026-08-27'
genre: sow
done_when: "The RULING-390 visual-catalog pre-freeze census and art-bible proposal are filed with explicit owners, approval gates, and a failure-corpus plan; no live production surface is changed."
restaufwand: 1
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-comic-premium-visual-catalog-20260827
work_repo: zeroemployeeorg/ducktyper
work_worktree: /private/tmp/ducktyper-comic-premium-visual-catalog-20260827
branch: stream/comic-premium-visual-catalog-20260827
last_host: rodbot
last_head_work_repo: 5233dfd40ef01a356fdbb8092967098b18714e6c
requested_by: "ruling: RULING-390"
depends_on:
  - "ruling: RULING-390"
  - "sow: llmals-shared-episode-world-bubble-contract-SOW-15"
supersedes: null
---

# SOW-01 — RULING-390 pre-freeze visual catalog census and design

## Receipt and boundary

This is the append-only pre-freeze recon required by RULING-390 stream 4.
It is intentionally design-only. It does not alter the CLI, ProductionRun,
StoryPackage schemas, comic contracts, renderer, or live assets. It neither
claims a production deck nor authorizes a render, PR, push, or merge.

## Grounded census

- `packages/comic-slides` currently exposes the legacy four-step
  `hook|intro|explainer|cta` slide vocabulary and six panel-grid layouts in
  `src/schemas/index.ts`; these are not an editorial archetype catalog.
- The present real compositor routes through `ComicSlideCore.tsx` and
  `PanelCore.tsx`, while the pre-existing solver archetype mechanism is a
  placement preference only. RULING-312 records six historical layout
  descriptors, not the RULING-390 visual grammar.
- The DuckTyper asset registry contains substantial cast/prop supply:
  canonical, blink and mouth cels for ProfRod, Mator and Quackster; named
  display props including the Archivist, Periscope Placard, Robot Arm Display
  and Departures Board. Presence is inventory only, not an approved style
  family or a production authorization.
- `packages/comic-slides/package.json` advertises a no-op test script, while
  focused helper tests exist separately. Therefore a future visual catalog must
  supply its own deterministic golden and failure-corpus gate rather than treat
  the package script as evidence.
- The currently named comic fixtures are 972, 973, 974 and 975. They are
  useful regression inputs, not an operator-accepted RULING-390 flagship
  reference set.

## Decision record

The proposed catalog/art-bible is filed at
`projects/ducktyper/design/comic-premium-visual-catalog-2026-08-27.md`.
It is a frozen-contract input, not an implementation request. The next stream
must wait for the RULING-390 contract freeze and must preserve this separation:

1. editorial grammar owns semantic choice;
2. this stream owns visual candidate families, approved goldens and failures;
3. contract owner owns ComicPlanV1/ComicDeckIRV1;
4. production migration owns orchestration/CLI/raster delivery;
5. flagship evidence owns real briefs and operator review.

## Resting state

FINDING. This SOW's bounded recon is complete. Implementation stays held until
the shared semantic composition contract is frozen and the named owner accepts
the design as a source of candidate data rather than a schema side channel.
