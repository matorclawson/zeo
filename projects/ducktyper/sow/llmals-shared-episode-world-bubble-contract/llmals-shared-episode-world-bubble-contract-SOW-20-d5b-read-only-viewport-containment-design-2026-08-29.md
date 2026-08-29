---
sow: llmals-shared-episode-world-bubble-contract
n: 20
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: DESIGN-MEMO
created: '2026-08-29'
updated: '2026-08-29'
genre: sow
done_when: "Sparring accepts this D5-B packet and explicitly authorizes one bounded DuckTyper implementation diff."
restaufwand: 1
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: "ruling/SPARRING-VERDICT-DUCKTYPER-D5A-2026-08-29.md"
depends_on:
  - "ruling: RULING-383"
  - "ruling: RULING-397"
  - "ruling: RULING-398"
  - "ruling/SPARRING-VERDICT-DUCKTYPER-D5A-2026-08-29.md"
supersedes: llmals-shared-episode-world-bubble-contract-SOW-19-d4-provenance-correction-2026-08-29.md
---

# SOW-20 — D5-B read-only viewport-containment design

## Reseat and binding state

**AGENT mode.** This is an independent successor filing by
`master-ducktyper-production-20260829-2`, not a rescue of the retired
`-1` Master worktree. The retired worktree was not entered or changed. Before
this filing, the new Master reconciled and cherry-picked only committed SOW-18,
SOW-19, and `SPARRING-VERDICT-DUCKTYPER-D5A-2026-08-29.md`; the integration
diff has exactly those three paths.

Sparring's D5-A disposition is **MODIFY**. D5 implementation is not authorized.
This document is the sole D5-B read-only packet. Fixture 994 remains REJECTED;
RULING-383 remains first; D6, renders, E04, PR #83, release work, and every
DuckTyper source mutation remain HELD.

### Ground receipt

| Receipt | Value |
| --- | --- |
| DuckTyper source head | `661cc81937c8692b2d607e2bd1483d2268fcfddb` |
| source upstream | `origin/master/ducktyper-production-platform-20260827` at that same SHA |
| source worktree | `/private/tmp/ducktyper-master-production-reseat-20260829`, clean before and after read-only recon |
| org base at reseat | `c6416037d98393c09e482ff31ba5283124ccc8ef`, clean and equal to `origin/main` |
| D5-A verdict ground | `8e241d3bb144173182d12a5587b769610cc761ca` |
| historical WallPanel RED | `1094.6857696028421 > 1080`, based on the ruled half-width `58`; it remains historical evidence, not a new ink calculation |

## Chosen contract

`@sa/core` becomes the only owner of a pure **stage slice plane** and of typed,
exhaustive world-prop painted-envelope calculation. The plane is derived from
`STAGE_GEOMETRY` (`packages/core/src/sceneSpec.ts:59-75`), not from a second
renderer truth. It has `scale`, `originX`, `originY`, `viewBoxW`, `viewBoxH`,
and canvas dimensions. Its forward and inverse equations replace the duplicated
arithmetic in `composition-canvas/src/propPlane.ts:18-61` and
`core/src/characterBand.ts:53-81`.

For each generated scene: (1) build the scene and complete every RNG draw; (2)
resolve its geometry from the already-drawn `PlacedProp`; (3) project the
conservative painted envelope through the canonical slice plane; (4) shift only
`contain` props by the minimum viewBox-space translation needed to fit declared
safe canvas bounds; (5) run a separate pure verifier over the corrected props.
The correction has no RNG parameter, never calls RNG, and is forbidden from
selecting on fixture, episode, seed, or a special prop kind. Unknown kind or
missing policy is a typed failure, never a default.

The conservative painted-ink envelope is the union of all renderer SVG
primitives and conditional children, expanded by: half each stroke width;
the full declared filter region (the present lane tint filter is `-20%`/`140%`
of the primitive union); explicit blur radius (including depth blur); contact
shadow; and the axis-aligned envelope of every rotation. `flip` transforms both
left and right extrema before translation, so asymmetric bottom-left/center
anchors cannot be treated as symmetric. This is deliberately conservative: an
over-large envelope may relocate a contain prop but an under-large envelope
would falsely certify clipping.

## Exact 40-member contract census

This list is mechanically derived from `PropKind` at
`packages/core/src/sceneEngine.ts:18-59`: **40 members**, not 41. `P(...)`
means the union of the named renderer's SVG primitives and all conditional
branches in `worldProps.tsx`, after the ink expansion above; `S` means supplied
`scale` (and depth-scale when `renderElement` applies it). `BC` is
bottom-center; `BL` bottom-left; `C` center; `LC` left-center. Dimensions shown
are source maxima that the implementation resolver must calculate from the
actual component constants/primitives, not a flat constant rectangle.

| PropKind | renderer / anchor | geometry-changing fields and variants | conservative local painted-bound derivation | policy |
| --- | --- | --- | --- | --- |
| AtomicTree | AtomicTree / BC | `scale`, `flip`, variant small/medium/tall | `P(tree, TREE_SCALE[variant]) * S`; canopy, trunk stroke, shadow | contain |
| OrbitalCloud | OrbitalCloud / BC | `scale`, `flip`, small/wide/layered | `P(cloud, CLOUD_SCALE[variant]) * S`; all ellipses/ring/shadow | bleed |
| BoomerangShrub | BoomerangShrub / BC | `scale`, `flip`, small/cluster | `P(shrub paths, shadow) * S` | contain |
| RollingHill | RollingHill / C | `scale`, `width`, `height`, near/far | path generated from width/height/variant, then scale | bleed |
| HorizonStrip | HorizonStrip / fixed full-stage | `y` | union of every skyline building/window/circle at `y` | bleed |
| RetroHouse | RetroHouse / BL | `scale`, `flip`, home/workshop, `lit` | body/roof/antenna/strokes/conditional lit windows | contain |
| GoogieTower | GoogieTower / BC | `scale`, `flip`, short/medium/tall | `TOWER_H[variant]`, tower path, crown and shadow | contain |
| AutomationWorkshop | AutomationWorkshop / BL | `scale`, `flip`, `active` | complete workshop union; active light only expands locally | contain |
| DomeLab | DomeLab / BL | `scale`, `flip` | base/dome/arch/sign/strokes/shadow union | contain |
| RetroKiosk | RetroKiosk / BL | `scale`, `flip`, info/news/workflow | shell plus variant content/awning/sign union | contain |
| OperatorDesk | OperatorDesk / BC | `scale`, `flip`, `screens` 1/2/3, `active` | desk, all screen-count branches, active indicators, shadow | contain |
| ComputeStack | ComputeStack / BC | `scale`, `flip`, `units`, `active` | stack is resolver union over `units`; include cable/lights/shadow | contain |
| AtomicLamp | AtomicLamp / BC | `scale`, `flip`, `on` | pole stroke, housing, optional glow/filter envelope | contain |
| RetroScreen | RetroScreen / BC | `scale`, `flip`, graph/dashboard/text/blank, `active`, content | frame plus each content branch and active indicator | contain |
| ModularShelf | ModularShelf / BL | `scale`, `flip` | shelf frame plus filled branch (currently renderer default) and items | contain |
| WallPanel | WallPanel / BC | `scale`, `flip`, blueprint/clock/schematic/board | frame `x=-58,width=116`, `2.5` stroke plus variant art; historical RED continues to use half-width 58 | contain |
| DispatchBox | DispatchBox / BC | `scale`, `flip`, `hasMessage` | shell/handle/strokes plus optional message badge | contain |
| DataPipe | DataPipe / LC | `scale`, `flip`, `pipeWidth`, `active` | segment loop and caps from `0..pipeWidth`, `r=15`, active lights | contain |
| StreetLamp | StreetLamp / BC | `scale`, `flip`, `on` | curved stroke, housing, optional glow/filter, base | contain |
| RoundedBench | RoundedBench / BC | `scale`, `flip` | backrest/seat/legs/shadow union | contain |
| PlanterPod | PlanterPod / BC | `scale`, `flip` | pot/rim/plant union; resolver models renderer's plant branch/default | contain |
| Signpost | Signpost / BC | `scale`, `flip`, `signs` 1/2/3 | post/cap and every selected sign board/stroke | contain |
| BoomerangBanner | BoomerangBanner / BC | `scale`, `flip` | banner paths, pole and pendant extrema | contain |
| OrbitalSculpture | OrbitalSculpture / BC | `scale`, `flip` | pedestal/rings/electrons/shadow union | contain |
| StarburstOrnament | StarburstOrnament / C | `scale`, `size`, `color` | rays and center: radial max derived from `size` | bleed |
| OrbitalDecoration | OrbitalDecoration / C | `scale`, `size` | three rotated ellipses and center from `size` | bleed |
| KidneyShape | KidneyShape / C | `scale`, `color` | path extrema from the fixed kidney path | bleed |
| BoomerangShape | BoomerangShape / C | `scale`, `color`, `rotate` | source path envelope rotated by `rotate` about its stated center | bleed |
| AtomicSun | AtomicSun / C | `scale`, `size` | twelve ray endpoints and center circle from `size` | bleed |
| CredentialNode | CredentialNode / C | `scale`, `size` | orbital paths, arrow tail to `size*1.88`, all strokes | bleed |
| CeilingTray | fixed stage / full width | `y` | tray rail, drop-cables and dots across stage | bleed |
| GantryBeam | fixed stage / full width | `y` | truss, braces, lights and strokes across stage | bleed |
| CeilingGrid | fixed stage / full width | `y` | full-width grid columns, rails and lights | bleed |
| StampingPress | StampingPress / BC | `scale`, `flip`, `active` | portal, ram, anvil, active details, shadow | contain |
| RobotArm | RobotArm / BC | `scale`, `flip`, `active` | rotated arm rectangles, joints, gripper strokes, shadow | contain |
| PatchPanel | PatchPanel / BC | `scale`, `flip`, `active` | panel, ports, looping cables/strokes, shadow | contain |
| FumeHood | FumeHood / BC | `scale`, `flip`, `active` | hood/cabinet/glass, active lights, shadow | contain |
| LabInstrument | LabInstrument / BC | `scale`, `flip`, `active` | instrument body, display/knobs, active indicator, shadow | contain |
| FilingCabinet | FilingCabinet / BC | `scale`, `flip`, closed/open | cabinet plus open-drawer branch and shadow | contain |
| WaterCooler | WaterCooler / BC | `scale`, `flip`, `on` | stand/tank/head and conditional indicator/glow | contain |

The final six visible fixed scenic renderers (`CeilingTray`, `GantryBeam`, and
`CeilingGrid`) are intentionally named in addition to the 40-member type
census because the existing renderer dispatch can paint them but the current
`PropKind` type does not. Their classification is explicit `bleed`; implementation
must either model them in a typed scenic union or reject an unclassified fixed
renderer at construction. They may not disappear from verification by omission.

## Exact ownership and dependency cut

Proposed source files, only after explicit Sparring authorization:

1. `packages/core/src/stageSlicePlane.ts` — new pure `StageSlicePlane`, forward
   projection, inverse projection, safe-rect and rectangle rotation helpers.
2. `packages/core/src/worldPropGeometry.ts` — new exhaustive
   `Record<PropKind, GeometryResolver>` and `Record<PropKind, ViewportPolicy>`;
   no fallback/default branch; resolver returns local ink envelope plus policy.
3. `packages/core/src/sceneEngine.ts` — call draw-neutral containment only
   after the existing build draws; export verifier input, without changing the
   RNG sequence.
4. `packages/core/src/sceneSpec.ts` — re-export the plane inputs rooted in
   `STAGE_GEOMETRY`.
5. `packages/core/src/characterBand.ts` — consume `stageSlicePlane(...).canvasToViewBox`
   rather than its duplicate inverse arithmetic.
6. `packages/composition-canvas/src/propPlane.ts` — consume/re-export core's
   plane rather than own a parallel implementation.
7. `packages/comic-primitives/src/NarrativeStage.tsx` — consume the same core
   geometry/viewBox values; delete `HORIZON_STYLE` as an independent projection
   truth while retaining renderer-specific CSS application.
8. `packages/render-remotion/src/worldProps.tsx` — export or co-locate pure
   primitive specifications only if needed to prevent geometry drift; renderer
   must remain behaviorally identical aside from authorized containment.
9. focused tests in `packages/core/tests/` and parity test updates in the
   existing composition-canvas/comic-primitives test homes.

```text
STAGE_GEOMETRY (@sa/core)
  -> stageSlicePlane (@sa/core)
     -> worldPropGeometry / verifier (@sa/core)
     -> characterBand inverse (@sa/core)
     -> composition-canvas propPlane re-export
     -> NarrativeStage SVG viewBox/style inputs
     -> render-remotion projected-envelope test inputs
```

`render-remotion/src/worldProps.tsx:21-28` already imports `@sa/core`, but
`packages/render-remotion/package.json` does not currently declare `@sa/core`.
That is a dependency-graph finding, not authority to install or alter package
metadata in D5-B. Any later mutation packet must first decide the declared
dependency correction under normal package-dependency review.

## Deterministic evidence design

1. Preserve an old-head test fixture at `2f2de9e4` that asserts the historical
   projection value exactly: right edge `1094.6857696028421 > 1080`; use the
   ruled half-width 58 input, separately from the new conservative ink rule.
2. At corrected head, build exact `lab`, seed `4040168956`, `9x16`; assert the
   WallPanel is relocated by a nonzero deterministic x delta and the pure
   verifier returns GREEN. Assert no fixture/seed/episode branch occurs.
3. Cross-check `stageSlicePlane(lab,9x16)` with the actual `NarrativeStage`
   SVG `viewBox`, `bottom`, `height`, and `xMidYMax slice` inputs. The test
   fails if either core geometry or renderer input changes independently.
4. Mutation test A removes one `PropKind` resolver and must fail type/exhaustive
   contract construction. Mutation test B removes one policy and must fail
   closed before projection.
5. Table cases cover an asymmetric flipped prop, a rotated `BoomerangShape`,
   dynamic `ComputeStack.units`/`DataPipe.pipeWidth`/`Signpost.signs`, and each
   deliberate scenic `bleed` case; bleed is asserted as classified and skipped
   only by policy, never as an unknown.
6. Instrument the existing deterministic build with an RNG-call counter/snapshot:
   `buildScene` before and after containment has identical draw count and all
   non-corrected fields byte-identical; repeat gives identical corrected props.

## Proposed implementation sequence after authorization

| Step | bounded change | focused Node 24 command | expected evidence |
| --- | --- | --- | --- |
| 1 | introduce core slice-plane and parity tests | `PATH=/Users/rodbot/.nvm/versions/node/v24.19.0/bin:$PATH npm test --workspace @sa/core -- stageSlicePlane` | core plane and inverse agree with 9x16 lab renderer inputs |
| 2 | add 40 resolver/policy contract and mutation tests | `PATH=/Users/rodbot/.nvm/versions/node/v24.19.0/bin:$PATH npm test --workspace @sa/core -- worldPropGeometry` | exhaustive 40/40, missing resolver/policy red |
| 3 | apply post-draw correction plus pure verifier | `PATH=/Users/rodbot/.nvm/versions/node/v24.19.0/bin:$PATH npm test --workspace @sa/core -- sceneEngine.viewport` | historical RED, fixture relocation GREEN, zero extra RNG draws |
| 4 | migrate canvas, characterBand, NarrativeStage to core plane | `PATH=/Users/rodbot/.nvm/versions/node/v24.19.0/bin:$PATH npm test --workspace @sa/composition-canvas -- propPlane && npm test --workspace @sa/core -- characterBand` | no duplicate projection truth; inverse and canvas overlay parity |
| 5 | validate renderer dependency declaration before using new core exports | `PATH=/Users/rodbot/.nvm/versions/node/v24.19.0/bin:$PATH npm run typecheck --workspace @sa/render-remotion` | explicit dependency finding resolved or a lawful blocker recorded |
| 6 | qualification only after focused tests | `PATH=/Users/rodbot/.nvm/versions/node/v24.19.0/bin:$PATH make verify` | full gate, failure enumeration, then separately governed render work |

## Hold and handoff

No source command in this session mutates DuckTyper, renders, advances D6, or
reconstructs Fixture 994. This packet is to be sent to the registered Sparring
instance when one is available, with its SHA-256 and the ground receipts above.
Implementation begins only with Sparring's explicit bounded authorization.

All decisions and findings from this session are filed in this SOW chain: yes.
