---
sow: llmals-shared-episode-world-bubble-contract
n: 21
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: DESIGN-MEMO
created: '2026-08-29'
updated: '2026-08-29'
genre: sow
done_when: "Sparring accepts this D5-C packet and explicitly authorizes one bounded D5 source diff; D6 remains held."
restaufwand: 1
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: "ruling/SPARRING-VERDICT-DUCKTYPER-D5B-2026-08-29.md"
depends_on:
  - "ruling: RULING-383"
  - "ruling: RULING-397"
  - "ruling: RULING-398"
  - "ruling/SPARRING-VERDICT-DUCKTYPER-D5B-2026-08-29.md"
supersedes: llmals-shared-episode-world-bubble-contract-SOW-20-d5b-read-only-viewport-containment-design-2026-08-29.md
---

# SOW-21 — D5-C renderer-grounded containment correction

## Binding state and receipts

This is the append-only response to Sparring verdict `d87a4d95679dae1a7d8f382ad7721fdcc91fd307`, delivered through relay message `msg_9ec8937c638c482f` by live instance `sparring-ducktyper-2` and acknowledged by this Master. **Verdict: MODIFY.** D5 source implementation remains unauthorized. This document is D5-C's sole authorized read-only item.

DuckTyper source has not been entered for mutation, rendered, or advanced beyond D5-C: local and live remote `master/ducktyper-production-platform-20260827` are clean and equal at `661cc81937c8692b2d607e2bd1483d2268fcfddb`. Fixture 994 remains REJECTED; RULING-383 remains first; D6, `make verify`, renders, E04 and PR work remain HELD.

## Corrected complete census: 40, including three fixed kinds

`PropKind` at `packages/core/src/sceneEngine.ts:18-59` contains exactly the following 40 kinds. `renderPropInner` at `packages/render-remotion/src/worldProps.tsx:3649-3831` is the effective-field ground. `B` below means the base object it passes: `{x,y,scale,flip,opacity}`. A field listed only on `PlacedProp` but not passed here is deliberately absent.

| # | kind | renderer-effective inputs | policy / anchor | exact primitive-spec function |
| ---: | --- | --- | --- | --- |
| 1 | AtomicTree | B, `variant` small/medium/tall | contain / BC | `atomicTreeSpec(TREE_SCALE[variant])` |
| 2 | OrbitalCloud | B, `variant` small/wide/layered | bleed / BC | `orbitalCloudSpec(CLOUD_SCALE[variant])` |
| 3 | BoomerangShrub | B only; variant is ignored | contain / BC | `boomerangShrubSpec()` |
| 4 | RollingHill | x,y,scale,opacity, variant near/far, width,height; no flip | bleed / C | `rollingHillSpec(x,y,width,height,variant)` |
| 5 | HorizonStrip | y,opacity only | bleed / fixed-stage | `horizonStripSpec(y)` |
| 6 | RetroHouse | B, variant home/workshop, lit | contain / BL | `retroHouseSpec(variant,lit)` |
| 7 | GoogieTower | B, variant short/medium/tall | contain / BC | `googieTowerSpec(TOWER_H[variant])` |
| 8 | AutomationWorkshop | B, active | contain / BL | `automationWorkshopSpec(active)` |
| 9 | DomeLab | B only | contain / BL | `domeLabSpec()` |
| 10 | RetroKiosk | B, variant info/news/workflow | contain / BL | `retroKioskSpec(variant)` |
| 11 | OperatorDesk | B, screens 1/2/3, active | contain / BC | `operatorDeskSpec(screens,active)` |
| 12 | ComputeStack | B, units, active | contain / BC | `computeStackSpec(units,active)` |
| 13 | AtomicLamp | B, on | contain / BC | `atomicLampSpec(on)` |
| 14 | RetroScreen | B, content graph/dashboard/text/blank, active | contain / BC | `retroScreenSpec(content,active)` |
| 15 | ModularShelf | B only; `filled` is not passed | contain / BL | `modularShelfSpec()` |
| 16 | WallPanel | B, variant blueprint/clock/schematic/board | contain / BC | `wallPanelSpec(variant)` |
| 17 | DispatchBox | B, hasMessage | contain / BC | `dispatchBoxSpec(hasMessage)` |
| 18 | DataPipe | B, pipeWidth, active | contain / LC | `dataPipeSpec(pipeWidth,active)` |
| 19 | StreetLamp | B, on | contain / BC | `streetLampSpec(on)` |
| 20 | RoundedBench | B only | contain / BC | `roundedBenchSpec()` |
| 21 | PlanterPod | B only; `withPlant` is not passed | contain / BC | `planterPodSpec()` |
| 22 | Signpost | B, signs 1/2/3 | contain / BC | `signpostSpec(signs)` |
| 23 | BoomerangBanner | B only; colors are not passed | contain / BC | `boomerangBannerSpec()` |
| 24 | OrbitalSculpture | B only | contain / BC | `orbitalSculptureSpec()` |
| 25 | StarburstOrnament | x,y,scale,opacity,size,color; no flip | bleed / C | `starburstSpec(size,color)` |
| 26 | OrbitalDecoration | x,y,scale,opacity,size; no flip | bleed / C | `orbitalDecorationSpec(size)` |
| 27 | KidneyShape | x,y,scale,opacity,color; no flip | bleed / C | `kidneyShapeSpec(color)` |
| 28 | BoomerangShape | x,y,scale,opacity,color,rotate; no flip | bleed / C | `boomerangShapeSpec(color,rotate)` |
| 29 | AtomicSun | x,y,scale,opacity,size; no flip | bleed / C | `atomicSunSpec(size)` |
| 30 | CredentialNode | x,y,scale,opacity,size; no flip | bleed / C | `credentialNodeSpec(size)` |
| 31 | CeilingTray | opacity only; default y=96 is renderer-effective | bleed / fixed-stage | `ceilingTraySpec(96)` |
| 32 | GantryBeam | opacity only; default y=92 is renderer-effective | bleed / fixed-stage | `gantryBeamSpec(92)` |
| 33 | CeilingGrid | opacity only; default y=70 is renderer-effective | bleed / fixed-stage | `ceilingGridSpec(70)` |
| 34 | StampingPress | B, active | contain / BC | `stampingPressSpec(active)` |
| 35 | RobotArm | B, active | contain / BC | `robotArmSpec(active)` |
| 36 | PatchPanel | B, active | contain / BC | `patchPanelSpec(active)` |
| 37 | FumeHood | B, active | contain / BC | `fumeHoodSpec(active)` |
| 38 | LabInstrument | B, active | contain / BC | `labInstrumentSpec(active)` |
| 39 | FilingCabinet | B, variant closed/open | contain / BC | `filingCabinetSpec(variant)` |
| 40 | WaterCooler | B, on | contain / BC | `waterCoolerSpec(on)` |

There is no additional fixed-kind set. CeilingTray, GantryBeam and CeilingGrid are rows 31–33 of the same exhaustive type and are deliberately `bleed`, never omitted.

## One geometry owner, exact formulas, and render parity

The sole owner is a new pure core module, `packages/core/src/worldPropPrimitives.ts`. It exports an exhaustive `Record<PropKind, (effective: EffectiveProps) => readonly Primitive[]>`, the `ViewportPolicy` record, anchor metadata, and exact formulas. `packages/render-remotion/src/worldProps.tsx` imports these descriptors and paints them through one local `renderPrimitive()` adapter; it may not retain shape constants, paths, or conditional geometry. `packages/core/src/worldPropGeometry.ts` imports the same descriptors and computes bounds. There is no renderer-to-core import cycle: core exports data and math; render-remotion consumes core.

`Primitive` is a discriminated union: `rect{x,y,width,height,rx,strokeWidth}`, `circle{cx,cy,r,strokeWidth}`, `ellipse{cx,cy,rx,ry,strokeWidth}`, `line{x1,y1,x2,y2,strokeWidth,linecap}`, `path{d,strokeWidth,linecap}`, and `group{transform,children}`. The exact local envelope is `union(primitiveBounds(p))`, where rect/circle/ellipse extrema include `strokeWidth/2`; line extrema include endpoints plus half stroke (and round-cap radius); path extrema are obtained by the pure cubic/quadratic Bézier derivative roots from its descriptor `d`; and group transforms multiply the four rectangle corners. Rotation's axis-aligned envelope is exactly `x' = cos(a)x - sin(a)y`, `y' = sin(a)x + cos(a)y` over those four corners. This is machine-checkable because renderer and verifier read byte-identical primitive descriptors.

Representative dynamic formulas pin the formerly ambiguous branches:

- `rollingHillSpec`: `d = M(x,y) Q(x+.25w,y-1.1h,x+.5w,y-.85h) Q(x+.75w,y-.65h,x+w,y-.9h) L(x+w,y) Z`; bounds use Bézier derivative roots, then its rendered CSS scale.
- `horizonStripSpec(y)`: x extrema `[0,1080]`, y extrema `[y-175,y]` (circle center `y-175`, r=3); its passed y is effective.
- `ceilingTraySpec(96)`: x `[0,1080]`; y `[96-2.5, 96+102+1.25]`, including rail half-stroke and the longest drop cable; `gantryBeamSpec(92)` is x `[0-2.5,1080+2.5]`, y `[92-2.5,92+77]`; `ceilingGridSpec(70)` is x `[0-1,1080+1]`, y `[70-1,162+1]`. These y inputs are defaults because dispatch passes opacity only.
- `computeStackSpec(units,active)`: module `i` rectangle `[-36,36] × [-46i-40,-46i-4]`; union over `i=0..units-1`, plus cable's stroked Bézier and shadow. `dataPipeSpec(w,active)` is `[-15,w+15] × [-15,15]`, plus active circles; no inferred width constant.
- `signpostSpec(signs)` unions the fixed pole/cap/base/right sign and conditional left/right boards exactly; `boomerangShapeSpec(color,rotate)` applies the stated rotation to each path-bound corner.
- `wallPanelSpec(variant)` retains both records: its historic regression fixture uses geometric frame half-width `58`, while the new verifier uses the descriptor's `rect(-58,-92,116,92,strokeWidth=2.5)` and variant primitives. The historical number is never rewritten.

Every other row uses the same explicit descriptor format with the component's current literals moved verbatim from `worldProps.tsx`; an implementation test serializes the descriptor tree for every default and every listed branch, then compares the renderer's emitted SVG primitives and transforms to that serialization. A descriptor absent from any of the 40 keys is a TypeScript exhaustiveness error; a renderer primitive absent from the descriptor is a parity-test failure.

## GeometryContext and painted-ink semantics

Bounds are `resolvePaintedEnvelope(prop, context)`, not a function of `PlacedProp` alone. `GeometryContext` is `{ plane, depth: {enabled, svgH} | null, blurPx, grounded, laneTint }`. For a grounded prop only when depth is enabled, `effectiveScale = prop.scale * depthTransform(propDepthFromY(prop.y,svgH)).scale`, CSS blur is `(prop.blur ?? 0) + 1.5*d`, and the contact-shadow ellipse is included with `rx=40*effectiveScale`, `ry=.18*rx` at `(x,y)`. Otherwise scale is prop scale and CSS blur is `prop.blur ?? 0`; no contact shadow exists. CSS blur expands each axis by `ceil(3*blurPx)` in viewBox units under the renderer's filter coordinate system. Stroke and round cap expansion are included at primitive level.

Lane tint does **not** enlarge bounds: `laneTintFilter` masks flood to `SourceGraphic` alpha, so its 140% filter region contains transparent pixels, not painted ink. It remains represented in render parity but contributes zero extent. Flip applies `scale(-effectiveScale,effectiveScale)` about the declared anchor before translation, so the full descriptor extrema—not a symmetric half-width—are reflected.

## Total draw-neutral correction and verification

`safeRect(context) = {left:0, right:canvas.width, top:0, bottom:canvas.height}`; canvas dimensions live beside the core plane as one exported `CANVAS_DIMENSIONS` record for `1x1`, `4x5`, and `9x16`. It is the canonical numerical input, not a renderer-local margin. Bleed rows are verified as explicitly classified and never translated.

Contain anchors BC, BL and LC permit **x only**: their y/ground/floor relation is invariant. C has no contain row today; its future contain policy must explicitly declare permitted axes before compiling. Project the complete painted envelope, solve `dx = safe.left-left` if left escapes, `dx = safe.right-right` if right escapes, `0` if contained, and fail `ViewportNoSolution` if both escape or width exceeds safe width. No clamp, seed exception, or retry exists.

Correction runs in original scene order after all RNG draws. For each contain prop, calculate one candidate x, then re-run the pure verifier over the full corrected list. The verifier fails on: viewport escape; any contain-to-contain envelope overlap; `bandContainsProp` collision after projecting its actual envelope footprint; altered y/anchor semantics; anchored prop whose corrected base no longer intersects its floor relation; unknown kind/policy; or any oversize/no-solution. A candidate that trades clipping for a new collision is RED, not a second relocation search. The operation consumes zero random draws and is deterministic under repeated invocation.

## Exact dependency action and bounded implementation order

`@sa/render-remotion` already imports `@sa/core` yet does not declare it. If implementation is authorized, the exact in-scope dependency action is: add `"@sa/core": "*"` to `packages/render-remotion/package.json` dependencies and update the existing `package-lock.json` workspace package entry only; it introduces no external package. The expected D5 source diff is `core/worldPropPrimitives.ts`, `core/worldPropGeometry.ts`, `core/stageSlicePlane.ts`, core exports/tests, `sceneEngine.ts`, `characterBand.ts`, `composition-canvas/propPlane.ts`, `comic-primitives/NarrativeStage.tsx`, `render-remotion/worldProps.tsx`, `render-remotion/package.json`, and lockfile. NarrativeStage consumes `STAGE_GEOMETRY`/core plane values, removing `HORIZON_STYLE` as an independent geometry truth.

Each command defines Node 24 for the **whole** compound command; none invokes D6 or `make verify`:

1. `export PATH=/Users/rodbot/.nvm/versions/node/v24.19.0/bin:$PATH; node --version; npm test --workspace @sa/core -- stageSlicePlane worldPropPrimitives` → `v24.19.0`, primitive/plane parity green.
2. `export PATH=/Users/rodbot/.nvm/versions/node/v24.19.0/bin:$PATH; node --version; npm test --workspace @sa/core -- worldPropGeometry sceneEngine.viewport` → historic WallPanel RED fixture and corrected generic GREEN, no RNG delta.
3. `export PATH=/Users/rodbot/.nvm/versions/node/v24.19.0/bin:$PATH; node --version; npm test --workspace @sa/composition-canvas -- propPlane; npm test --workspace @sa/core -- characterBand` → renderer-plane and inverse parity, all commands Node 24.
4. `export PATH=/Users/rodbot/.nvm/versions/node/v24.19.0/bin:$PATH; node --version; npm test --workspace @sa/render-remotion -- worldProps; npm run typecheck --workspace @sa/render-remotion` → descriptor-to-SVG parity and declared workspace dependency evidence.
5. Return the D5 evidence, clean diff receipt and exact remote head to Sparring. **Stop.** D6 is the separately held next item; `make verify` is not a D5 command.

## D5-C handoff

This packet requires Sparring review before any implementation. It is a correction of D5-B's architecture, not authorization to mutate DuckTyper. All decisions and findings in this session are filed in this SOW chain: yes.
