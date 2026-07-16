## CARD

- Package: `@sa/dynamics` · Path: `packages/dynamics`
- Kind: library
- Size: ~5,000 lines (estimate) / ~50 source files under `src/` + 4 demo scripts · Tests: no (only a planning README) · Golden/snapshot fixtures: no (a determinism hash-check exists inside `scripts/demo.ts`, not a checked-in fixture)
- Maturity (one word): mixed
- Purity: mixed — library code in `src/` is pure; the `scripts/*.ts` demo harnesses do filesystem I/O, and `createRng()` has a `Math.random()` fallback when no seed is passed (`src/rng.ts`)
- Defines brand/content facts here? yes — palette/gradient hex colors, palette & gradient names, brand color tokens
- Most load-bearing thing it provides: `composeKandinskyScene` → `materializeShapes` → `shapeToSVGPath`, a deterministic seed→SVG-path shape-composition pipeline
- Top risks / smells:
  - `README.md` is stale and self-contradictory: it states Phase 1 / "zero runtime dependencies" / Circle-only / 4 palettes named `professional`,`additional`,`aipe`,`solar_radiance` / 55 gradients; the code is Phase 2+4 with an `ml-matrix` dependency, 11 shape kinds, 5 palettes (`atomic`,`solar_radiance`,`blueprint`,`midcentury`,`lounge`), 53 gradients. Its quick-start example calls `getRandomGradient({ palette: "aipe" })`, which throws (`"aipe"` is not a registered palette).
  - Dead config fields: `CompositionConfig.organicRatio`/`.attractorProbability` and `KandinskyRules.maxOverlapFactor`/`.focalDecay` are accepted but never read (`src/composition/rules.ts`, `src/composition/kandinsky.ts`).
  - No automated tests: `package.json` `test` is an `echo`; `tests/` holds only an unchecked planning checklist.

## 1. One line

A pure-TypeScript, renderer-agnostic library that deterministically generates 2D visual-composition data — seeded "Kandinsky" shape-placement scenes, a vocabulary of mid-century-styled SVG shape primitives, named brand color gradients, eight strange-attractor/oscillator trajectory generators, Perlin flow fields, and a research-grade Koopman/DMD spectral track — emitting SVG-path strings and placement objects rather than pixels.

## 2. What it is

`@sa/dynamics` is a math/geometry library that produces the *data* for branded generative imagery; consumers turn its output into pixels. Its central artifact is a "Kandinsky scene": given a seed, canvas size, and a color gradient, `composeKandinskyScene` returns an array of `ShapePlacement` records (kind, center, size, rotation, style, color), which `materializeShapes` converts into concrete `Shape` objects and `shapeToSVGPath` converts into SVG `d`-attribute strings. It also ships eight ODE/oscillator "attractor" trajectory generators (Lorenz, Rössler, Chen, Aizawa, Halvorsen, Thomas, Van der Pol, Duffing), a palette registry of named two-stop gradients, a Perlin-style flow-field generator, and a subpath-gated Koopman/DMD module for spectral analysis and trajectory interpolation. Comments throughout describe the work as a port of a Python codebase referred to as `quackimage`.

## 3. Public surface — what it exposes / what it can do

Root barrel `src/index.ts` re-exports `types`, `rng`, and the `attractors`, `composition`, `palettes`, `shapes` modules flat; `materializeShape`/`materializeShapes`; `flowfields` flat; and Koopman as a namespace (`export * as koopman`). `package.json` declares subpath exports `.`, `./attractors`, `./composition`, `./palettes`, `./shapes`, `./koopman`, `./flowfields`.

Composition (the core capability):
- `composeKandinskyScene(opts: ComposeKandinskySceneOptions): ShapePlacement[]` — seed→placement-array generator (`src/composition/kandinsky.ts`).
- `placeShape`, `placeShapeOriginal`, `placeShapeSquared`, `isValidPosition`, `findBestPosition` — placement primitives (`src/composition/placement.ts`, `placement-squared.ts`).
- `goldenFocalPoint(size): Point`, `distance`, `shapeSizeAtDistance` (`src/composition/focal.ts`).
- `DEFAULT_COMPOSITION_CONFIG`, `DEFAULT_KANDINSKY_RULES` (`src/composition/rules.ts`).
- Note: `DEFAULT_SHAPE_KIND_WEIGHTS` and `ShapeKindWeights` are `export`ed in `kandinsky.ts` but NOT re-exported by `composition/index.ts`, so they are absent from the public surface.

Shapes (11 kinds, each a constructor + a `*ToSVGPath` converter):
- `createCircle`, `createPolygon`, `createRegularPolygon`, `createBezierCurve`, `createOrganicLoop`, `createAttractorTrajectory` (legacy kinds), plus brand-native `createBlob`, `createStarburst`, `createAtomicOrbital`, `createBoomerang`, `createSparkle`, `createMolecule`, `createDiamond`.
- `shapeToSVGPath(shape: Shape): string` — exhaustive dispatcher (`src/shapes/index.ts`).
- Types: `Shape` (11-member union), `ShapeStyle` (`"filled"|"outlined"|"concentric"`), `ShapeCategory`, `ShapePlacement`.

Attractors:
- `lorenzTrajectory|rosslerTrajectory|chenTrajectory|aizawaTrajectory|halvorsenTrajectory|thomasTrajectory|vanDerPolTrajectory|duffingTrajectory(opts) => Trajectory3D`, each with `*_DEFAULTS`, `*_INITIAL`, `*Rhs` exports.
- `integrateRK4(rhs, initial, tSpan, numSteps): Trajectory3D` — fixed-step RK4 integrator (`src/attractors/integrate.ts`).
- `project2D(traj, opts): Float64Array`, `toPoints2D`, `toPoints3D`, `trajectoryPointAt`.
- `AttractorKind` (8 members) and `ATTRACTOR_KINDS` const (`src/attractors/index.ts`).

Palettes:
- `getRandomGradient(opts): ResolvedGradient`, `getGradient`, `getPaletteDefaults`, `listGradients`, `listPalettes` (`src/palettes/select.ts`).
- `buildLinearGradient`, `sampleGradient`, `interpolateGradient` (`src/palettes/evaluate.ts`).
- Types `Gradient`, `PaletteName`, `PaletteDefaults`, `ResolvedGradient`. Note: the raw data consts (`PALETTES`, `PALETTE_NAMES`, `PALETTE_DEFAULT`, `PALETTE_DATA`) are `export`ed in `data.ts` but not re-exported by `palettes/index.ts`.

Materialize / RNG / flow fields / Koopman:
- `materializeShape(placement, index, opts): Shape`, `materializeShapes(placements, opts): Shape[]` (`src/materialize.ts`).
- `createRng(seed?): Rng`, `splitSeed(parent, tag)`, `rngRange`, `rngInt`, `rngPick` (`src/rng.ts`).
- `createFlowField(opts): FlowField` with `.sample(x,y) => {vx,vy}` (`src/flowfields/perlin.ts`).
- `koopman.*`: `computeDMD`, `computeHankelDMD`, `unembedModeShape`, `reconstructTrajectory`, `firstBlockReconstruct`, `trajectoryRMSE`, `interpolateTrajectories`, plus matrix helpers and `Complex|DMDMode|DMDResult|Interpolation*` types (`src/koopman/index.ts`).

## 4. Dependencies

- Internal (workspace) packages it imports: **None observed.** No `src/` file imports any `@sa/*` package. Comments and `README.md` *reference* `@sa/brand`, `@sa/core`, `@sa/voice`, `@sa/image`, `@sa/animated-comic`, `@sa/hud-sm-shorts`, and `packages/core/src/compositionMath.ts`, but none are imported.
- Notable external packages: `ml-matrix ^6.12.2` (only declared dependency; used for SVD/eigendecomposition/pseudoinverse in `src/koopman/dmd.ts`, `interpolate.ts`, `matrix-utils.ts`). Scripts also use Node built-ins (`node:fs`, `node:path`, `node:url`, `node:crypto`) and `tsx`/`eslint`/`tsc` via npm scripts.
- Declared-but-unused: `ml-matrix` IS used (only by the `koopman` subpath). The `README.md` claim "zero runtime dependencies" and "No `ml-matrix` yet" contradict `package.json`.
(Consumers of this package are not visible from here — see §9.)

## 5. Internal structure

- `src/index.ts` — root barrel; exposes Koopman as a namespace, everything else flat.
- `src/types.ts` — `Point`, `Point3D`, `Color` (string alias), `Size`.
- `src/rng.ts` — mulberry32 `createRng`, FNV-1a `splitSeed`, `rngRange/rngInt/rngPick`.
- `src/materialize.ts` — `ShapePlacement[]` → `Shape[]`; holds `TRAJECTORY_FNS` map of all 8 attractor kinds.
- `src/attractors/` — 8 trajectory generators, `integrate.ts` (RK4), `project.ts` (3D→2D), `types.ts`, `index.ts`. (`duffing.ts` and `vanderpol.ts` inline/declare 2D oscillators with `z=0`.)
- `src/composition/` — `kandinsky.ts` (composer + `DEFAULT_SHAPE_KIND_WEIGHTS`), `placement.ts` ("original"), `placement-squared.ts` ("squared"), `focal.ts`, `rules.ts`, `index.ts`.
- `src/palettes/` — `data.ts` (registry), `select.ts` (selection), `evaluate.ts` (SVG gradient + sampling), `types.ts`, `index.ts`.
- `src/shapes/` — 11 shape modules + `format.ts` (shared SVG number formatter, 4-dp) + `types.ts` (`Shape` union, `ShapePlacement`) + `index.ts` (`shapeToSVGPath`).
- `src/koopman/` — `dmd.ts`, `hankel.ts`, `reconstruct.ts`, `interpolate.ts`, `matrix-utils.ts`, `types.ts`, `index.ts`.
- `src/flowfields/` — `perlin.ts` (value-noise curl field), `index.ts`.
- `scripts/` — `demo.ts`, `koopman-demo.ts`, `palette-showcase.ts`, `shape-showcase.ts` (Node harnesses writing SVG/txt to `scripts/out/`).
- `docs/phase-4-assessment.md` — Koopman go/no-go decision record. `tests/README.md` — planning checklist (no test code).

## 6. State & maturity

- Purity: mixed. Library `src/` is pure data transformation (no fs/network/clock). Effects live in (a) `scripts/*.ts`, which import `node:fs`/`node:path`/`node:url`/`node:crypto` and call `writeFileSync`/`mkdirSync` directly (e.g. `scripts/demo.ts`, `scripts/koopman-demo.ts`), and `koopman-demo.ts` reads the clock via `performance.now()`; and (b) `src/rng.ts`, where `createRng(seed?)` falls back to `Math.random()` when `seed` is undefined.
- Determinism: the only nondeterministic source in `src/` is the `Math.random()` fallback in `createRng` (`src/rng.ts`); when a seed is supplied, all randomness is seeded and outputs are byte-stable. `performance.now()` appears only in `scripts/koopman-demo.ts` for timing reports. No `Date.now`/`new Date`/network anywhere. Outputs are determinism-checked only by `scripts/demo.ts` (re-runs at the same seed and asserts SHA-256 byte equality, exit-1 on mismatch); there are no golden/snapshot unit tests.
- Solid / production-looking: attractors, RK4 integrator, projection, palettes, all 11 shape constructors + SVG-path converters, the Kandinsky composer, and `materialize.ts` are complete and internally consistent. Koopman algorithms (DMD, Hankel-DMD, reconstruct, POD/linear/spectral interpolation) are implemented end-to-end and exercised by `koopman-demo.ts`.
- Stubbed / placeholder / WIP: `flowfields` is implemented (`perlin.ts`) but its barrel notes it is "currently Perlin-only … open for future additions." `tests/` is a planning checklist only. `README.md` references `IMPLEMENTATION_ROADMAP.md`, `src/koopman/README.md`, and files carrying a `PHASE N STUB` comment — none of these are present in the package as provided (see §9).
- Dead / suspicious / duplicated:
  - Unused config: `CompositionConfig.organicRatio`, `CompositionConfig.attractorProbability` (`rules.ts`) are passed in but never read by `composeKandinskyScene` (which uses `DEFAULT_SHAPE_KIND_WEIGHTS`); `KandinskyRules.maxOverlapFactor` and `KandinskyRules.focalDecay` (`rules.ts`) are referenced nowhere in placement code. `scripts/demo.ts` passes `organicRatio: 0.5`, which is silently ignored.
  - Unreachable attractors via the composition path: `van_der_pol` and `duffing` exist, are exported, and are in `materialize.ts`'s `TRAJECTORY_FNS`, but the composer's local `ATTRACTOR_KINDS` (`kandinsky.ts`, 6 entries) and `ShapePlacement.attractorKind`'s type (`shapes/types.ts`, 6-member union) exclude them, so they can never be selected for a `trajectory` placement.
  - Duplicated `complexPow`: defined and exported in `src/koopman/matrix-utils.ts` and re-implemented as a local function in `src/koopman/interpolate.ts` (with a comment acknowledging the inline copy).
  - Inconsistent rotation handling: `blob`, `boomerang`, `diamond`, `sparkle`, `starburst`, `atomic_orbital`, `molecule` bake `rotation` into emitted path coordinates; `polygon`, `bezier`, `trajectory` store `rotation`/`scale` but emit unrotated coordinates (deferred to a downstream SVG transform per `polygon.ts` comment).
  - Two private `circlePath` helpers exist with different conventions: `circle.ts` uses lowercase relative arcs (`a`, no `Z`), `molecule.ts` uses uppercase arcs with `Z`.
- Notable TODO/FIXME/HACK comments: **None observed** as literal TODO/FIXME/HACK markers. The codebase instead carries many forward-reference notes — e.g. `rules.ts`: organicRatio is "stored for Phase 2 consumption", focalDecay "Unused in the original placement method", maxOverlapFactor "Reserved for Phase 2 placement refinement — currently unused". `tests/README.md` is an all-unchecked `- [ ]` checklist.

## 7. Hardcoded facts, versions & contracts

- Brand/content facts (all DEFINED HERE; comments say they mirror `@sa/brand` tokens, but nothing is imported):
  - Core brand hexes (`src/palettes/data.ts` header, `scripts/shape-showcase.ts`, `scripts/palette-showcase.ts`): Atomic Orange `#E8621A`, Retro Teal `#3D9990`, Golden Brass `#D4A017`, Terracotta `#CC5C30`, Navy `#2A3557`, Sage `#5E9470`, Warm Gray `#7A726A`. Plus showcase tokens Warm Cream `#FAF7F0`, Warm Near-Black `#2A2520`. Warm-tint family used in gradients: `#F5B97C`, `#FF9E1E`, `#FFA552`, `#FFCC5C`, `#FFDAA2`, `#FFB477`.
  - Palette names (`src/palettes/data.ts` `PALETTE_NAMES`): `atomic`, `solar_radiance`, `blueprint`, `midcentury`, `lounge`. Default = palette `"atomic"`, gradient `"atomic_sunset"`, angle `45.0` (`PALETTE_DEFAULT`).
  - 53 named two-stop gradients total (10 `atomic` + 12 `solar_radiance` + 10 `blueprint` + 11 `midcentury` + 10 `lounge`). (README's "55 gradients across 4 named palettes" is inaccurate on both count and palette set.)
  - Shape vocabulary names (`src/shapes/types.ts`): `circle`, `polygon`, `bezier`, `trajectory`, `blob`, `starburst`, `atomic_orbital`, `boomerang`, `sparkle`, `molecule`, `diamond`.
  - Magic numbers: `GOLDEN_RATIO = 1.618033988749895` (`focal.ts`); shape-size anchors `diag·0.02`/`diag·0.08` (`focal.ts`); `DEFAULT_COMPOSITION_CONFIG` minShapes 12 / maxShapes 18 / minShapeSize 100 / maxShapeSize 400 / focalPointInfluence 0.4 / organicRatio 0.4 / attractorProbability 0.6 (`rules.ts`); `DEFAULT_KANDINSKY_RULES` minDistanceFactor 0.25 / maxOverlapFactor 0.15 / focalDecay 0.12 / sizeDecay 0.15 / concentricProbability 0.2 (`rules.ts`); placement 50 retries, 1% diagonal padding, baseDistance `diag·0.25`, jitter `±diag·0.02`, 20×20 grid fallback; SVG rounding 4-dp (`shapes/format.ts`) vs 2-dp (`palettes/evaluate.ts`).
  - Attractor default params (DEFINED HERE, comments say they match `quackimage`): Lorenz σ=10/ρ=28/β=8/3; Rössler a=0.2/b=0.2/c=5.7; Chen a=35/b=3/c=28; Aizawa a=0.95/b=0.7/c=0.6/d=3.5/e=0.25/f=0.1; Halvorsen a=1.4; Thomas b=0.208186 (initial perturbed to `{1.01,1,0.99}` to break symmetry); Van der Pol μ=1.0; Duffing α=-1/β=1/δ=0.2/γ=0.3/ω=1.0. RNG constants: mulberry32 `0x6d2b79f5`; FNV-1a `2166136261`/`16777619`. Perlin: 256-entry permutation, EPSILON 0.01, default scale 200, strength 1.0.
- User-facing copy/strings: **None** in the library (it emits geometry/colors). Strings present are SVG titles/labels inside demo scripts (e.g. `"@sa/dynamics palette showcase — Sovereign Agents brand v4.2"`, `"Original Lorenz"`, `"DMD-reconstructed"`) and error messages thrown by validators.
- Versions: package version `0.0.0` (`package.json`, `private: true`, `type: module`); brand version string `"v4.2"` (`src/palettes/data.ts`, `scripts/palette-showcase.ts`); dependency `ml-matrix ^6.12.2`. No `SCHEMA_VERSION` or spec identifier is defined here. Comments reference an external `SOW` at `§3.1`, `§5`, `§9 Milestone 4`, `§11 open-question 7` (document not in package).
- Path/filename contracts:
  - Demo scripts emit to `packages/dynamics/scripts/out/`: `demo.svg`, `demo-rerun.svg`, `attractors.svg` (`demo.ts`); `koopman-dmd-report.txt`, `koopman-reconstruction.svg`, `koopman-interpolation.svg` (`koopman-demo.ts`); `palette-showcase.svg`; `shape-showcase.svg`. (README's Validation section lists `lorenz.svg`/"AIPE palette" instead of `attractors.svg`/`solar_radiance` — stale.)
  - Consumer-side wiring (instructional, in `README.md`): tsconfig `paths` `@sa/dynamics` → `../../packages/dynamics/src/index.ts`, `@sa/dynamics/*` → `../../packages/dynamics/src/*`; matching `remotion.config.ts` webpack aliases "same pattern already used for `@sa/brand`, `@sa/core`, `@sa/voice`."
  - The library itself emits no file paths or URLs at runtime — it returns strings and objects (zero I/O in `src/`).

## 8. Local glossary

- quackimage — the Python codebase repeatedly cited as the "oracle" from which formulas, parameters, and palette ideas were ported (e.g. `attractors/lorenz.ts`, `composition/*`, README invariant 4). Not present here.
- Kandinsky scene / composer — the shape-placement generator (`composeKandinskyScene`), described as a port of `quackimage`'s `KandinskyStyleManager`.
- Trajectory3D — a trajectory in 3D phase space: `{ data: Float64Array (interleaved x,y,z), numPoints }` (`attractors/types.ts`).
- attractor / RHS / RK4 — an ODE system; `OdeRhs` writes derivatives in place; `integrateRK4` is the fixed-step integrator.
- focal point / golden focal point — composition anchor at `(w/φ, h/φ)` (`focal.ts`).
- placement method "original" vs "squared" — two shape-dispersion algorithms picked 50/50 per shape (`placement.ts`, `placement-squared.ts`).
- ShapePlacement vs Shape — a placement record carrying no pixel/geometry data vs a materialized geometry object with a `*ToSVGPath` converter (`shapes/types.ts`).
- materialize — convert `ShapePlacement` → concrete `Shape` (`materialize.ts`).
- gradient / palette / ResolvedGradient — a named two-stop gradient; a named group of gradients; a `{palette, gradient}` pair (`palettes/types.ts`).
- DMD / Koopman / Hankel-DMD / POD / spectral interpolation — the research-track spectral methods in `koopman/` (DMD = Dynamic Mode Decomposition; Hankel-DMD = time-delay-embedded DMD; POD = principal-component basis interpolation).
- flow field — a steady, spatially-queryable 2D vector field (value-noise curl) distinct from attractors (`flowfields/perlin.ts`).
- Jetsons-era / mid-century / atomic-age / Googie / Eames/Noguchi — aesthetic descriptors used to motivate the brand-native shapes (`shapes/blob.ts`, `boomerang.ts`, etc.).
- Living Backgrounds — an ambient-motion consumer feature referenced in README and `docs/phase-4-assessment.md`; no implementation is in this package.
- Named individuals/characters in comments: `Rod` (visual-direction sign-off, `phase-4-assessment.md`), `Quackster`/`Mator` (brand characters referenced in palette descriptions/gradient names), `AIPE` (referenced in the `lounge` palette description and as a stale README palette name).
- SOW — "Statement of Work"; an external spec referenced by section number throughout but not included.

## 9. Unknowns / not visible from here

- Which packages consume `@sa/dynamics`: README asserts `@sa/image`, `@sa/animated-comic`, `@sa/hud-sm-shorts`, and a "video" surface, but no consumer is visible from inside this package.
- Shapes/behaviour of referenced external packages: `@sa/brand` (and its `tokens.ts` / `primitives/RetroShapes`), `@sa/core` (and `compositionMath.ts`), `@sa/voice` — referenced only in comments/README, not imported.
- Referenced-but-absent files: `IMPLEMENTATION_ROADMAP.md`, `src/koopman/README.md`, any file with a `PHASE N STUB` comment, the `SOW` document, the `quackimage` source, the brand guide (`§9`), the "April 2026 shape audit" reference plates (Image 1–4), and `remotion.config.ts` — none are present in the provided package.
- Whether the planned `vitest` tests in `tests/README.md` were ever written: no test files are present; coverage is unknown.
- Whether Phase 3 "Living Backgrounds" primitives or the deferred flow-field consumers exist elsewhere: not determinable here.
- The exact reason the `README.md` Phase-status/palette/dependency claims diverge from the code (whether the README predates the Phase 2/4 work or describes a different milestone) is not determinable from the package; only that they conflict.
- Total exact line count is an estimate; lines were not counted file-by-file beyond the figures `docs/phase-4-assessment.md` records for the `koopman/` files.
