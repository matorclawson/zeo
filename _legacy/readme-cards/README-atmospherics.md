## CARD

- Package: `@sa/atmospherics` · Path: `packages/atmospherics`
- Kind: library
- Size: ~2,600 lines / 24 source files (.ts/.tsx) · Tests: yes (1 file) · Golden/snapshot fixtures: no (determinism asserted by self-comparison, no stored fixtures)
- Maturity (one word): mixed
- Purity: mixed — one canvas-effectful primitive (`MarbleAtmosphere` `useEffect`) + `console.warn` + Remotion hooks in the remotion adapter; all other primitives pure
- Defines brand/content facts here? yes — palette hexes, default colors, variant names
- Most load-bearing thing it provides: the `time`-prop runtime-agnostic primitive contract (`LivingBackgroundProps`) + variant registry/dispatch
- Top risks / smells:
  - README "Porting status" is STALE — calls 5 primitives "credible stubs" that are in fact fully implemented (`DriftField.tsx`, `OrbitalCluster.tsx`, etc.).
  - `test` script echoes `'no tests'` yet `WeatherField.test.tsx` (vitest) exists; `vitest`/`react-dom` are not declared in `package.json`, so the script never runs it.
  - Manual cross-package sync hazards + loose ends: `PALETTES` duplicated from `@sa/dynamics`; `LIVING_BACKGROUND_VARIANTS` "kept in sync" with `@sa/episode-ir`; dead `makeStaticPrimitive`; `WeatherField` missing from the remotion adapter's wrapped exports.

## 1. One line

A React component library of 10 deterministic "living background" animation primitives that take elapsed seconds as a `time` prop (instead of `useCurrentFrame`) so they render identically under Remotion, static images, or any other React runtime.

## 2. What it is

`@sa/atmospherics` provides reusable animated background components ("primitives") in a mid-century / atomic-optimism visual style. The central design choice (`src/types.ts`) is that every primitive receives `time: number` (seconds since composition start) as an ordinary prop rather than calling a Remotion hook, making it runtime-agnostic. Thin "adapters" (`src/adapters/remotion.tsx`, `src/adapters/static.tsx`) bridge a specific runtime to that contract by supplying `time`/`width`/`height`. A "variant" (a.k.a. `kind`) is one of the named primitives; a "palette" is one of five named color families.

## 3. Public surface — what it exposes / what it can do

Root barrel (`src/index.ts`) re-exports `./types`, `./primitives`, plus `LivingBackground`, `LivingBackgroundStatic`. The Remotion adapter is a separate entry point (`./adapters/remotion`), intentionally not re-exported from the root.

Routers / entry components:
- `LivingBackground: React.FC<LivingBackgroundRouterProps>` — routes on `kind`; unknown kind → `console.warn` + falls back to `Starfield` (`src/LivingBackground.tsx`).
- `LivingBackgroundStatic: React.FC<Omit<RouterProps,"time"> & {time?:number}>` — static-image router; `time` defaults to `2.0` (`src/adapters/static.tsx`).
- `LivingBackgroundRemotion: React.FC<Omit<RouterProps,"time"|"width"|"height">>` — Remotion router; `time`/size injected from `useCurrentFrame`/`useVideoConfig` (`src/adapters/remotion.tsx`).

Remotion adapter functions/exports (`src/adapters/remotion.tsx`):
- `renderLivingBackground(variant, seed, palette, speedSeed=seed, subvariant?): React.ReactNode` — legacy dispatch shim (resolves colors+speed, then renders the wrapped primitive).
- 9 Remotion-wrapped primitive components: `Starfield, OrbitalCluster, DiamondWaveLattice, BoomerangField, GradientAtmosphere, OrbitingSatellites, InfinityDance, DriftField, MarbleAtmosphere` (no `time`/`width`/`height` needed). **`WeatherField` is NOT among them.**
- Re-exports `resolveLivingBgColors, speedFromSeed, isLivingBackground, LIVING_BACKGROUND_VARIANTS` (and type `LivingBgColors`) from `../dispatch`.

Dispatch (pure; `src/dispatch.ts`):
- `resolveLivingBgColors(variant, seed, palette): LivingBgColors` — `{color, gradient}` from variant defaults or seeded palette sampling.
- `speedFromSeed(seedValue: number): number` — bounded speed in `[0.8, 1.25)`.
- `isLivingBackground(v: string): v is LivingBackgroundVariant` — type guard.
- `LIVING_BACKGROUND_VARIANTS: readonly LivingBackgroundVariant[]` — runtime array of the 10 variant names (includes `"weather-field"`).

Primitives (`src/primitives/*`), each `React.FC<LivingBackgroundProps>`: `Starfield, OrbitalCluster, DiamondWaveLattice, BoomerangField, GradientAtmosphere, OrbitingSatellites, InfinityDance, DriftField, MarbleAtmosphere, WeatherField`. Also importable directly via the `./primitives/*` subpath export.

Utils (`src/primitives/utils.ts`): `hashString, mulberry32, makeRng, makeLcg, seedInt, paletteStops(palette): readonly string[], sampleColors, TAU, cyclic, sineWave, lerp, clamp, remap`.

Types (`src/types.ts`): `LivingBackgroundVariant`, `AtmosphericPalette`, `LivingBackgroundProps`, `LivingBackgroundRouterProps`, `AtmosphericPrimitive`; plus `LivingBgColors` from dispatch.

Internal (not re-exported from any public entry): `getPrimitive`/`REGISTRY` (`src/registry.ts`), `makeRemotionPrimitive` (`src/adapters/remotion-factory.tsx`), `makeStaticPrimitive` (`src/adapters/static-factory.tsx` — appears unused), `BgLayer` (`src/primitives/layer.tsx`).

## 4. Dependencies

Internal (workspace):
- `@sa/dynamics` — the only declared dependency. Imports observed: `@sa/dynamics/attractors` (`lorenzTrajectory`, `rosslerTrajectory`, `duffingTrajectory`, `vanDerPolTrajectory`, `project2D`, `toPoints2D`), `@sa/dynamics/composition` (`shapeSizeAtDistance`), `@sa/dynamics/flowfields` (`createFlowField`), `@sa/dynamics/palettes` (`getRandomGradient`, `sampleGradient`).

Notable external:
- `react`, `react-dom` — peer dependencies (`*`).
- `remotion` — optional peer dependency (`peerDependenciesMeta.remotion.optional = true`); used by the remotion adapter (`useCurrentFrame`, `useVideoConfig`).

Declared-but-unused: none in `package.json` (only `@sa/dynamics`, which is used). NOTE: `tsconfig.json` maps `@sa/brand` paths, but no `@sa/brand` import exists in the package and it is not in `package.json`. NOTE: `WeatherField.test.tsx` imports `vitest` and `react-dom/server`, neither of which is declared in `package.json`.

(Which packages CONSUME this one is not visible from here — see §9.)

## 5. Internal structure

- `src/types.ts` — the primitive contract: `LivingBackgroundProps`, `LivingBackgroundVariant` (10), `AtmosphericPalette` (5).
- `src/dispatch.ts` — pure color/speed resolution; `VARIANT_DEFAULTS`, `resolveLivingBgColors`, `speedFromSeed`; local `brightness`/`darken` helpers.
- `src/registry.ts` — `REGISTRY` map (10 variants → components) and `getPrimitive(kind)` (falls back to `Starfield`).
- `src/LivingBackground.tsx` — `kind`-routing component (warns + falls back on unknown kind).
- `src/index.ts` — root barrel (pure; excludes the Remotion adapter); carries a historical note (see §6).
- `src/adapters/remotion.tsx` / `remotion-factory.tsx` — Remotion bridge: `time=frame/fps`, `width/height=useVideoConfig`; `renderLivingBackground`, wrapped components, re-exports.
- `src/adapters/static.tsx` / `static-factory.tsx` — static-image bridge (default `time=2.0`); `static-factory.tsx`'s `makeStaticPrimitive` is not imported anywhere.
- `src/adapters/index.ts` — re-exports `./static` only (deliberately omits remotion to avoid bundling `remotion`); not referenced in `package.json` exports.
- `src/primitives/*.tsx` — 10 primitive implementations.
- `src/primitives/utils.ts` — PRNGs (`makeLcg`, `mulberry32`), `PALETTES` table, math helpers (`remap`, `TAU`, …).
- `src/primitives/layer.tsx` — `BgLayer` shared base-fill/gradient/opacity wrapper.
- `src/primitives/WeatherField.test.tsx` — vitest determinism tests.

## 6. State & maturity

- Purity: mixed.
  - Effectful: `src/primitives/MarbleAtmosphere.tsx` — `useRef`/`useEffect` writing to a `<canvas>` 2D context via `getContext("2d")` + `putImageData` (DOM/canvas mutation, called directly).
  - Effectful: `src/LivingBackground.tsx` — `console.warn(...)` on unknown `kind` (console output, called directly).
  - Effectful (adapter only): `src/adapters/remotion-factory.tsx` and `remotion.tsx` — `useCurrentFrame()`/`useVideoConfig()` read Remotion runtime state directly (imported and called).
  - All other primitives are pure renders (functions of props via `useMemo`); no filesystem, network, or child-process effects observed.
- Determinism: no `Math.random`, no `Date.now`/`new Date`, no network observed. The only time input is the caller-supplied `time` prop; placement randomness is seeded (`makeLcg`/`seedInt` from `seed`, hashing string seeds). Effectively injectable/overridable (caller controls `time`/`seed`). Golden/snapshot: only `WeatherField` is tested (`WeatherField.test.tsx`) — it asserts same `time`+`seed` → identical `renderToStaticMarkup`, render-order independence, different seed/time → different markup, and per-variant shape (`<line>` for rain, `<circle>` for snow). The other 9 primitives have no tests.
- Solid / production-looking: all 10 primitive implementations are complete and substantive (attractor/flow-field/Lissajous geometry); dispatch + registry + adapters compile-coherent.
- Stubbed / placeholder / WIP: `weather-field` default color is flagged a placeholder (`dispatch.ts`: `TODO(brick-two cut-two): tune on stills — cool desaturated grey-blue placeholder`). Comments mark forward-Euler integration in `DriftField`/`WeatherField`/`MarbleAtmosphere` as awaiting a future analytic rewrite (notes, not unfinished code).
- Dead / suspicious / duplicated:
  - `makeStaticPrimitive` (`src/adapters/static-factory.tsx`) is exported but imported nowhere; `static.tsx` uses `LivingBackground` directly.
  - `mulberry32`/`makeRng`/`sampleColors`/`cyclic`/`sineWave`/`lerp` in `utils.ts` are not used by any primitive in this package (primitives use `makeLcg`/`paletteStops`/`remap`/`TAU`/`seedInt`); may be consumed externally — unknown.
  - `PALETTES` (`utils.ts`) is a hand-maintained duplicate of `@sa/dynamics/palettes/data.ts` per the README ("Update this table if you edit …").
  - `WeatherField` is in `REGISTRY`, `LIVING_BACKGROUND_VARIANTS`, and `types.ts`, but is absent from the README primitives table and from the remotion adapter's wrapped-component exports.
  - `package.json` `test` script (`echo '@sa/atmospherics: no tests'`) contradicts the presence of `WeatherField.test.tsx`.
  - `src/index.ts` historical note says `getPrimitive`/`makeStaticPrimitive` "never landed"; `getPrimitive` does in fact exist (`registry.ts`) and is used by both factory adapters — the note is partly stale.
  - `eslint-disable react-hooks/exhaustive-deps` in `WeatherField.tsx` (justified inline); `eslint-disable react-refresh/only-export-components` in `remotion.tsx`.
- Notable TODO/FIXME/HACK comments: `dispatch.ts` — `// TODO(brick-two cut-two): tune on stills — cool desaturated grey-blue placeholder` (the `weather-field` default). No other TODO/FIXME/HACK tags observed.

## 7. Hardcoded facts, versions & contracts

- Brand/content facts:
  - Palette names (DEFINED HERE — `types.ts` `AtmosphericPalette`, `utils.ts` `PALETTES`): `atomic`, `solar_radiance`, `blueprint`, `midcentury`, `lounge`.
  - Palette hex stops (DEFINED HERE — `utils.ts` `PALETTES`, mirrored from `@sa/dynamics`): `atomic` = `#E85D24,#F2A623,#FCDE5A,#2A6F97,#1B1F3A`; `solar_radiance` = `#FBC740,#F08F3D,#D85A30,#A8324A,#3F2A56`; `blueprint` = `#0B3C5D,#328CC1,#D9B310,#1D2731,#F3F3F3`; `midcentury` = `#C9402E,#EFB547,#3F8E7C,#2F3E46,#EFE6D4`; `lounge` = `#8B3A3A,#D4A857,#3E5C4E,#1E2A32,#E8DCC0`.
  - `VARIANT_DEFAULTS` color/gradient hexes (DEFINED HERE — `dispatch.ts`): e.g. `starfield {color:"#FAF7F0", gradient:["#0a0f1a","#2c1654"]}`, `orbital-cluster {"#D4A017", ["#2A3557","#1a1f3a"]}`, `diamond-wave-lattice {"#E8621A", ["#3D9990","#2d7975"]}`, `boomerang-field {"#3D9990", ["#FAF7F0","#F5F1E8"]}`, `gradient-atmosphere {"#E8621A"}`, `orbiting-satellites {"#3D9990", ["#f0e9d8","#e8dfc8"]}`, `infinity-dance {"#E8621A", ["#2A2520","#1a1614"]}`, `drift-field {"#5E9470", ["#FAF7F0","#F5F1E8"]}`, `marble-atmosphere {"#E8621A"}`, `weather-field {"#AEB9C4", ["#8B97A5","#C4CDD6"]}`.
  - Per-primitive fallback "origin" motif colors (DEFINED HERE, used when no palette/color): `#3D9990` (`BoomerangField`, `OrbitingSatellites`), `#E8621A` (`DiamondWaveLattice`, `InfinityDance`), `#5E9470` (`DriftField`), `#D4A017` (`OrbitalCluster`), `#ffffff` (`Starfield`), `#AEB9C4` (`WeatherField`).
  - Variant/`kind` names (DEFINED HERE — `types.ts`/`dispatch.ts`/`registry.ts`): `starfield, orbital-cluster, diamond-wave-lattice, boomerang-field, gradient-atmosphere, orbiting-satellites, infinity-dance, drift-field, marble-atmosphere, weather-field`.
  - Weather sub-variants (DEFINED HERE — `WeatherField.tsx` `WEATHER_PRESETS`): `rain`, `snow`, `sleet`.
  - "Pillar default" + "Vibe" labels (DEFINED HERE — `README.md` table only, not in code): pillars `metrics, stack-tools, architecture, business-case, community, operator-diary, lounge`.
  - Visual magic numbers (DEFINED HERE, per primitive): golden angle `2.39996`; `GradientAtmosphere` `BLUR_PX=110`, `BLOB_COUNT=4`, `MOTION_PERIOD_SEC=45`; `Starfield` `STAR_COUNT=150`, `TWINKLE_PERIOD_SEC=3.2`, `DRIFT_PERIOD_SEC=30`; `BoomerangField` `BOOMERANG_COUNT=14`, `FLIGHT_PERIOD_SEC=45`, `BASE_SIZE=56`; `OrbitalCluster` `SHAPE_COUNT=36`, `ORBIT_PERIOD_SEC=60`, `TWINKLE_PERIOD_SEC=4.2`; `OrbitingSatellites` `SATELLITE_COUNT=20`, `MU=1.0`, `ORBIT_PERIOD_SEC=30`; `InfinityDance` `DANCER_COUNT=14`, `DANCE_PERIOD_SEC=40`; `DiamondWaveLattice` `DENSITY=10`, `ORBIT_PERIOD_SEC=20`; `DriftField` `PARTICLE_COUNT=80`, `DRIFT_SPEED=25`; `MarbleAtmosphere` `RESOLUTION=48`, `NOISE_SCALE=260`, `EVOLVE_PERIOD_SEC=60`, warp sub-seeds `^0xa5a5a5`/`^0x5a5a5a`; `WeatherField` `PARTICLE_COUNT=220` and `WEATHER_PRESETS` (e.g. rain `gravity:620, wind:90`).
- User-facing copy/strings: minimal — backgrounds are `aria-hidden="true"`. The only literal strings are the dev `console.warn` `"[@sa/atmospherics] Unknown variant: ${kind}, falling back to starfield"` (`LivingBackground.tsx`) and the `echo` script messages (`package.json`).
- Versions: package version `0.0.0` (DEFINED HERE, `package.json`, `private:true`). No `SCHEMA_VERSION`/spec id. Determinism-calibration constants (not schema versions): `DRIFT_FPS_REF=30` (`DriftField.tsx`), `WEATHER_FPS_REF=30` (`WeatherField.tsx`). Comment tag `T10-bg-expression` referenced in `dispatch.ts`/`remotion.tsx`.
- Path/filename contracts: `package.json` `exports` subpaths (DEFINED HERE): `"."`→`./src/index.ts`, `"./adapters/remotion"`→`./src/adapters/remotion.tsx`, `"./adapters/static"`→`./src/adapters/static.tsx`, `"./primitives/*"`→`./src/primitives/*.tsx`. No data/asset file-path or URL templates read or emitted.

## 8. Local glossary

- living background — an animated, behind-content visual layer rendered by a primitive.
- primitive — one self-contained background component implementing `LivingBackgroundProps`.
- variant / `kind` — the string identifier selecting a primitive (e.g. `"boomerang-field"`).
- `time` contract — the design rule that primitives take elapsed seconds as a prop instead of `useCurrentFrame()`.
- adapter — a runtime bridge supplying `time`/`width`/`height` (`remotion`, `static`).
- dispatch — pure resolution of `{color, gradient}` and speed from `(variant, seed, palette)` (`dispatch.ts`).
- motif color — the resolved foreground color for a primitive's shapes (`color` prop or palette stop or origin fallback).
- palette / palette stop — a named 5-color family and one of its hex entries (`paletteStops`).
- origin / port — the legacy `render-remotion/livingBackgrounds/*` source a primitive was "ported" from (referenced in comments; not present here).
- fps-bake (forward-Euler) — calibrating step-count integration at a fixed reference fps (`*_FPS_REF=30`) so positions are a pure function of `time` (`DriftField`, `WeatherField`).
- `BgLayer` — the shared base layer painting opacity + optional gradient (`layer.tsx`).
- pillar — a content category mapped to a default primitive in the README ("Pillar default"); its product meaning is not defined in code.
- brick (brick two/three) — work-phase labels in `WeatherField`/`dispatch` comments; scope not defined here.

## 9. Unknowns / not visible from here

- Shapes/APIs of `@sa/dynamics` submodules (`attractors`, `composition`, `flowfields`, `palettes`) — imported, not visible.
- The canonical `LIVING_BACKGROUND_VARIANTS` in `@sa/episode-ir` that `dispatch.ts` says it is "kept in sync" with — referenced, not present.
- `@sa/brand` — mapped in `tsconfig.json` but never imported and not in `package.json`; intent unknown.
- The `render-remotion/livingBackgrounds/*` "origin"/"port" sources referenced throughout — not present.
- Which packages consume `@sa/atmospherics`. Comments mention `NarrativeStage`, `ComicCover`, and a "render-remotion back-compat shim" as consumers, but these cannot be confirmed from inside this package.
- Whether `WeatherField`'s absence from the README table and from the remotion adapter's wrapped exports is intentional.
- Whether `makeStaticPrimitive`, `mulberry32`/`makeRng`/`sampleColors`, and `src/adapters/index.ts` are consumed externally (they are unused internally).
- Product meaning of "pillar", "scene-director", and "brick two/three" referenced in comments/README.
- Whether `vitest`/`react-dom` for the test are provided by a root/workspace config (not visible from this package's `package.json`).
