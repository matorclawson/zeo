---
sow: llmals-shared-episode-world-bubble-contract
n: 22
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: DESIGN-MEMO
created: '2026-08-29'
updated: '2026-08-29'
genre: sow
done_when: "Sparring accepts this D5-D bounded design and explicitly authorizes D5 implementation; D6 remains held."
restaufwand: 1
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: "ruling/SPARRING-VERDICT-DUCKTYPER-D5C-2026-08-29.md"
depends_on:
  - "ruling: RULING-383"
  - "ruling: RULING-397"
  - "ruling: RULING-398"
  - "ruling/SPARRING-VERDICT-DUCKTYPER-D5C-2026-08-29.md"
supersedes: llmals-shared-episode-world-bubble-contract-SOW-21-d5c-render-grounded-containment-correction-2026-08-29.md
---

# SOW-22 — D5-D bounded renderer-baseline correction

## Binding state

This is the read-only successor to Sparring's D5-C **MODIFY** verdict at org commit `23f687a143e8b42ee2ef7287667aee5c6a0c7fd8`, received as `msg_eed2a9eed5934595`, acknowledged, and integrated before this filing. D5 source remains unauthorized. Fixture 994 is REJECTED; RULING-383 remains first; DuckTyper source, D6, `make verify`, renders, E04, and PR work remain HELD.

DuckTyper ground is unchanged: `/private/tmp/ducktyper-master-production-reseat-20260829` is clean at `661cc81937c8692b2d607e2bd1483d2268fcfddb`, equal to `origin/master/ducktyper-production-platform-20260827`.

## Machine-generated renderer audit receipt

Read-only Node 24 audit command, run against that exact head:

```text
PATH=/Users/rodbot/.nvm/versions/node/v24.19.0/bin:$PATH
node --version
rg -o '<(circle|defs|ellipse|feBlend|feComponentTransfer|feComposite|feFlood|feFuncA|filter|g|line|path|polygon|rect)\\b' packages/render-remotion/src/worldProps.tsx | sort | uniq -c
rg -n 'd=(\\{|"|`)' packages/render-remotion/src/worldProps.tsx
```

Receipt observations: Node is `v24.19.0`; actual SVG element vocabulary is
`circle, defs, ellipse, feBlend, feComponentTransfer, feComposite, feFlood,
feFuncA, filter, g, line, path, polygon, rect`; `polygon` is present in
GoogieTower at `worldProps.tsx:767-771`. All actual drawing path literals
enumerated by the second command use only `M`, `L`, `C`, `Q`, and `Z`; a later
bounds parser therefore explicitly supports that complete observed command set
and refuses any new command rather than guessing.

The corrected sampled bounds are direct renderer arithmetic, not a replacement
for the historical RED:

| component | exact source evidence | conservative ink extrema |
| --- | --- | --- |
| WallPanel | `rect x=-58,y=-90,width=116,height=90,strokeWidth=2.5` at 2964-2972 | `[-59.25,59.25] × [-91.25,1.25]`, plus selected variant primitives |
| HorizonStrip | antenna circle centre `y-175`, radius `3` at 341 | top `y-178`, bottom `y`; line stroke is smaller |
| CeilingTray | 5px rails from x=0 to 1080 at 360-376 | `x=[-2.5,1082.5]`; longest cable extends to `y+102` plus 1.25 stroke radius |
| GoogieTower | polygon at 767-771 | polygon vertex extrema are part of the resolver; omission is a failing baseline comparison |

The historical RULING-397 WallPanel RED continues to use the ruled geometric
half-width `58` and exact result `1094.6857696028421 > 1080`. The new paint
envelope is deliberately separate and uses outer-frame stroke half-width
`59.25`; neither record is silently redefined.

## Narrow authorized D5 cut

The implementation must leave every `worldProps.tsx` component, JSX primitive,
path literal, conditional drawing branch, and render adapter structurally
unchanged. The only proposed source additions/edits are:

1. `packages/core/src/stageSlicePlane.ts` — shared `STAGE_GEOMETRY`-derived
   forward/inverse slice plane and canonical canvas rectangle.
2. `packages/core/src/worldPropViewport.ts` — exhaustive 40-key **bounds
   resolvers**, explicit contain/bleed policy, draw-neutral x correction and
   pure verifier. It duplicates measured bounds data narrowly for this gate;
   it does not own renderer drawing data.
3. `packages/core/src/sceneEngine.ts` — invoke the post-draw correction and
   verifier after RNG completion, preserving y, order and RNG draw count.
4. `packages/core/src/characterBand.ts`,
   `packages/composition-canvas/src/propPlane.ts`, and
   `packages/comic-primitives/src/NarrativeStage.tsx` — consume the one core
   slice plane, removing only duplicate transform arithmetic/`HORIZON_STYLE`
   geometry truth.
5. focused tests and immutable pre-change renderer-baseline fixtures.
6. `packages/render-remotion/package.json` plus the matching existing
   `package-lock.json` workspace entry: add the already-imported `@sa/core: "*"`.
   No external dependency is added.

A descriptor-renderer migration is explicitly OUT OF SCOPE until after
RULING-383 under a new architecture packet.

## Non-circular drift guard

Before any renderer-adjacent source change, a Node-24 test renders each of the
40 effective-field branches at exact `661cc819...` to static SVG/DOM markup and
stores committed fixtures under `packages/core/tests/fixtures/world-prop-svg-baseline/`.
The fixture header records source SHA, component case, effective props and
SHA-256. A separate core-only baseline parser recognizes the audited element and
path-command vocabulary, calculates primitive ink bounds, and writes expected
envelopes. The later resolver test compares resolver output against those
already committed pre-change envelopes. The fixture is made before the resolver
exists and is not regenerated in the same change; changing it requires a new
explicit baseline-review packet. Thus an omitted renderer primitive cannot
disappear from both sides and pass.

## Preserved correction contract

The safe rectangle is exactly `{left:0,right:canvas.width,top:0,bottom:canvas.height}`
from the new core plane. For every `contain` row, correction permits x only;
BC/BL/LC anchors retain y and floor semantics. If both sides overflow or the
painted width exceeds canvas width, return typed `ViewportNoSolution`, never
clamp or redraw. Bleed rows are explicitly accepted as bleed and never moved.

Post-correction validation is intentionally limited to current contracts:

- anchored props retain the `placeAnchored` result from
  `sceneEngine.ts:1029-1100`, including its existing `dispersedXWidthAware`
  spans when that strategy is selected; D5 adds no all-prop overlap rule;
- a suspended foreground prop with a supplied CharacterBand reruns the existing
  `applyPromotionCure` / `stillCollidesAfterRepulsion` path at
  `sceneEngine.ts:1219-1326`, whose input footprint and bounds remain unchanged;
- `bandContainsProp` in `characterBand.ts:89-103` remains the exact rectangle
  predicate; absent CharacterBand remains the current non-collision case; and
- y is byte-identical and anchored floor relation is checked using the existing
  `floorLine`/`anchoredDepthFromScale` calculation, not a new composition rule.

CSS blur is not converted by assumption. Until a separate real browser
measurement at `1x1`, `4x5`, and `9x16` establishes its canvas-to-viewBox
conversion, any contain prop with nonzero CSS blur returns
`ViewportBlurUngrounded` and fails before relocation. Alpha-masked lane tint
does not expand ink.

## Exact historical Fixture candidate

For RULING-397's historical 9x16 lab inputs `x=746.867461464554`,
`scale=.9615145881474019`, `viewBoxH=500`, and stage height `55%`, the core
plane is `scale=2.112`, `originX=-600.48`, `safeRight=795.6818181818181`.
With the conservative WallPanel local right edge `59.25`, projected right is
`1097.2241681155515`. The unique x-only candidate is:

```text
dx = 795.6818181818181 - (746.867461464554 + 59.25*.9615145881474019)
   = -8.15538263046949
candidateX = 738.7120788340845
candidate projected right = 1080
```

It preserves y/anchor exactly. WallPanel is suspended, not anchored, so no
anchored-spacing contract applies. The historical Fixture call supplies no
CharacterBand; the existing `applyPromotionCure` therefore takes its existing
no-band path and `stillCollidesAfterRepulsion` returns false. The future focused
test must assert those exact named checks and values before Sparring can
authorize implementation; a changed source context/CharacterBand is a RED,
not an inferred GREEN.

## Bounded Node 24 evidence order

1. Capture and hash all exact-head baseline fixtures with `export PATH=/Users/rodbot/.nvm/versions/node/v24.19.0/bin:$PATH; node --version; npm test --workspace @sa/render-remotion -- worldPropBaseline`.
2. Test the core plane/resolver and historic RED/candidate math with `export PATH=/Users/rodbot/.nvm/versions/node/v24.19.0/bin:$PATH; node --version; npm test --workspace @sa/core -- stageSlicePlane worldPropViewport`.
3. Test core plane consumers and existing rechecks with `export PATH=/Users/rodbot/.nvm/versions/node/v24.19.0/bin:$PATH; node --version; npm test --workspace @sa/composition-canvas -- propPlane; npm test --workspace @sa/core -- characterBand`.
4. Return focused D5 evidence and exact diff to Sparring, then stop. D6 and `make verify` remain the next held queue item.

## Handoff

D5-D is review material only. It grants no mutation authority. All decisions and findings in this session are filed in this SOW chain: yes.
