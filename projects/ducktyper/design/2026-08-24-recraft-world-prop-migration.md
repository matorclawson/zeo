# Recraft world-prop migration

**Created:** 2026-08-24 · **Last-updated:** 2026-08-24 · **Status:** DESIGN

## Contract

Pure React-SVG world props are phased out only after an operator-approved Recraft candidate is
vectorized into a genuine SVG, registered as a prop, and shown in a real scene. Generated art never
contains dynamic text/UI: data-surface copy remains React-rendered, clipped to the registry's
frozen region. Existing JSX stays as rollback until the replacement scene contact sheet passes.

## Inventory and migration queue

`packages/render-remotion/src/worldProps.tsx` currently owns these pure React-SVG scene objects.
They split by intended migration role; this is a queue, not authorization to replace all of them.

| Pure React-SVG family | Current names | Target role / Recraft source | Priority |
|---|---|---|---|
| Natural/sky decor | AtomicTree, BoomerangShrub, OrbitalCloud, RollingHill, HorizonStrip, StarburstOrnament, OrbitalDecoration, KidneyShape, BoomerangShape, AtomicSun | decorative direct-generation families; no display region | later |
| Architecture / street | CeilingTray, GantryBeam, CeilingGrid, RetroHouse, GoogieTower, AutomationWorkshop, DomeLab, RetroKiosk, RoundedBench, PlanterPod, OrbitalSculpture, StreetLamp | decorative world / location props; no display region | later |
| Lab / office equipment | StampingPress, RobotArm, PatchPanel, FumeHood, LabInstrument, FilingCabinet, WaterCooler, OperatorDesk, ComputeStack, AtomicLamp, WallPanel, ModularShelf, DispatchBox, DataPipe | Recraft replacements only after a named in-world use is approved; display-bearing candidates must use data-surface role | later |
| UI-shaped world props | RetroScreen, Signpost, BoomerangBanner, CredentialNode | direct-generation display/wayfinding candidates; code-owned content region where applicable | later |
| New approved Recraft props | THE ARCHIVIST, THE PERISCOPE PLACARD | data-surface; direct-generation pilot raw result -> background removal -> Recraft vectorize -> genuine SVG -> registry -> clipped code content | **tranche 1** |
| Held direct-generation props | THE DEPARTURES BOARD, THE RELAY SATELLITE | board needs operator disposition on seven-vs-six rows; satellite needs antenna treatment decision | held |
| Existing approved zeppelin | existing dedicated Zepp/R375 stream | unchanged; not part of this migration | excluded |

## Tranche 1

1. Copy only approved Archivist and Periscope background-removed raster evidence into `SA_Media/tmp`
   provenance; call Recraft vectorization once per candidate.
2. Mechanical gate each downloaded SVG: at least one real `<path>`, no `<image>`, `foreignObject`,
   or data URI; render alpha proof and difference against input.
3. Place the two true SVGs under `packages/assets/src/assets/props/`, add closed prop ids and
   `PROP_ASSETS` data-surface entries with frozen exact-art SHA and regions copied from the approved
   direct-generation proof.
4. Extend `PropRenderer` with code-rendered `dataContent`, bounded and clipped to `dataRegion`.
   A scene uses the prop through `resolveProp`, never imports the SVG directly.
5. Render an explicit before/after scene fixture: old React-SVG placeholder on one half, registered
   Recraft prop plus dynamic React content on the other. Keep the old component and fixture intact
   as rollback.

## Rollback and stop conditions

Registry ids are additive. A failed no-raster gate, visual mismatch, clipping defect, or scene
contact-sheet rejection removes only the new registry reference/fixture; old React-SVG components
remain untouched. Departures, Relay Satellite, and zeppelin never enter this tranche. A vectorize
failure stops before registry edits; no manual SVG re-tracing substitutes for provider output.

