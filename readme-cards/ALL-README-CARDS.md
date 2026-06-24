# DuckTyper — All Package README Cards (concatenated)

_Generated 2026-06-24T01:50:38Z · 29 files_


<!-- ============================================================ -->
<!-- FILE: README-assets.md -->
<!-- ============================================================ -->

## CARD
- Package: `@sa/assets` · Path: `sovereignagents-platform/packages/assets`
- Kind: library (also ships data fixtures under `public/`)
- Size: ~740 lines TS / 11 source files (+1 test) · Tests: yes · Golden/snapshot fixtures: yes
- Maturity (one word): mixed
- Purity: pure — TS code has no observed effects; data fixtures embed timestamps/seeds as static data
- Defines brand/content facts here? yes — character ids, alt-text strings, pose/variant vocabularies
- Most load-bearing thing it provides: character-variant → asset-URL registries + the `resolveFacing` resolver
- Top risks / smells: most `QUACKSTER_ASSETS` variants are `// TODO` fallbacks to `default`; the barrel `index.ts` omits the Rod video registry (`ROD_ASSETS`/`RodVariant`); `package.json` declares zero deps despite using vitest/eslint/tsc.

## 1. One line
A source-first, React-free library that maps character poses/variants to raw asset URLs (SVG, MP4), provides alt-text and a pure right-facing asset resolver, and ships episode "IR" JSON fixtures plus action descriptors under `public/`.

## 2. What it is
`@sa/assets` is a TypeScript package holding asset URL maps and pure type definitions for four characters used by an episode-rendering system. A "registry" here is a `const` object keyed by a character's "variant" (a visual pose like `confused` or `mouth-wide`) whose values are bundler-resolved asset URLs; each registry has a matching alt-text map. The package is deliberately dependency-light ("Zero React, zero Framer Motion, zero Remotion — safe to import from any renderer") so multiple renderers (the comments name Vite web, Remotion video, a future PixiJS engine) can consume the same asset strings. It also stores `public/episodes/*.ir.json` (compiled-episode "intermediate representation" fixtures) and `*.actions.json` (animation-action descriptors), which are data, not code this package executes.

## 3. Public surface — what it exposes / what it can do
Re-exported from `src/index.ts` (the barrel):
- Character type unions (via `export *`): `MatorVariant`, `QuacksterVariant`, and the ProfRod type family `PROFROD_POSES`, `PROFROD_DIRECTIONAL_KEYS`, `ProfRodPose`, `ProfRodDirectionalKey`, `ProfRodAssetKey`, `ProfRodVariant` (deprecated alias).
- Facing resolver surface (via `export *` of `./characters/facing`): `Facing`, `FacingResolution`, `DIRECTIONAL_VARIANTS`, `resolveFacing`.
- Asset/alt-text registries (named): `MATOR_ASSETS`, `MATOR_ALT_TEXTS`, `QUACKSTER_ASSETS`, `QUACKSTER_ALT_TEXTS`, `PROFROD_ASSETS`, `PROFROD_ALT_TEXTS`.

Load-bearing signatures:
- `resolveFacing(characterId: string, pose: string, facing: Facing): FacingResolution` — maps (character, pose, facing) to `{ assetKey: string; cssMirror: boolean }`; returns dedicated `-right` art when mapped, else base art + `cssMirror: true`.
- `MATOR_ASSETS: { [K in MatorVariant]: string }` — variant → SVG URL (also `MATOR_ALT_TEXTS` same keys → alt strings).
- `PROFROD_ASSETS: { [K in ProfRodVariant]: string }` — pose/directional key → SVG URL.
- `QUACKSTER_ASSETS: { [K in QuacksterVariant]: string }` — variant → SVG URL.
- `DIRECTIONAL_VARIANTS: Readonly<Record<string, Readonly<Partial<Record<string, string>>>>>` — per-character pose→`-right` capability table; currently only a `profrod` row.

Reachable only via the `./characters/*` subpath export (NOT the barrel): `ROD_ASSETS`, `RodVariant` (video-character MP4 path strings).

Subpath exports declared in `package.json`: `.` → `./src/index.ts`; `./characters/*` → `./src/characters/*.ts`; `./assets/*` → `./src/assets/*`.

## 4. Dependencies
- Internal (workspace) packages: none observable — no `@sa/*` import appears in any source file. (`@sa/brand`, `@sa/llm`, and `comic-primitives` are named only in comments as former home / related code, not imported.)
- Notable external packages: `vitest` (imported in `tests/facing.test.ts` and `vitest.config.ts`); `eslint` and `tsc` are invoked by scripts only.
- Declared-but-unused: `package.json` declares NO `dependencies` or `devDependencies` at all; `vitest`/`eslint`/`tsc` must resolve from the monorepo root (not visible here).

## 5. Internal structure
- `src/index.ts` — public barrel; re-exports types, facing, and the three image registries.
- `src/characters/MatorRegistry.ts` — `MATOR_ASSETS` / `MATOR_ALT_TEXTS` for character id `mator` (robot); imports ~27 SVGs incl. lip-sync `mouth-*`.
- `src/characters/MatorTypes.ts` — `MatorVariant` union (type-only).
- `src/characters/ProfRodRegistry.ts` — `PROFROD_ASSETS` / `PROFROD_ALT_TEXTS` for `profrod` (cartoon human); SVGs read from `../assets/rod/` (dir intentionally not renamed).
- `src/characters/ProfRodTypes.ts` — pose/directional-key arrays and derived types; the facing naming convention.
- `src/characters/QuacksterRegistry.ts` — `QUACKSTER_ASSETS` / `QUACKSTER_ALT_TEXTS` for `quackster` (duck-mage); most variants TODO-fallback to `default`.
- `src/characters/QuacksterTypes.ts` — `QuacksterVariant` union.
- `src/characters/RodRegistry.ts` — `ROD_ASSETS` for the `rod` VIDEO character; values are publicDir-relative MP4 path strings, not imports.
- `src/characters/RodTypes.ts` — `RodVariant = "default" | "test"`.
- `src/characters/facing.ts` — `resolveFacing`, `DIRECTIONAL_VARIANTS`, `Facing`, `FacingResolution`; pure, registry-free.
- `src/env.d.ts` — ambient `declare module` for `*.svg/*.png/*.jpg/*.webp` → string URL.
- `tests/facing.test.ts` — vitest goldens for `resolveFacing`.
- `public/episodes/*.ir.json` (5 present) + `*.actions.json` (~32) — compiled-episode IR fixtures and action descriptors.
- `public/audio/{ambient,bgm,sfx}/README.md` — three one-line audio-asset placeholder notes.
- `src/assets/{mator,rod,quackster}/*.svg` and `media/recordings/rod/*.mp4` — referenced by registries; binary files NOT visible in this dump.

## 6. State & maturity
- Purity: pure — no observed effects in the TypeScript. Registries are top-level `const` maps built from static asset imports; `resolveFacing` is a pure function. No filesystem/network/clock/randomness/process calls in code. (The committed `public/episodes/*.ir.json` fixtures embed `generatedAt` ISO timestamps, integer `seed`s, `sourceHash`, and `cacheHit` flags as static data, produced by an external compiler, not by this package.)
- Determinism: no `Math.random`, `Date.now`, `new Date`, or network in code. `resolveFacing` is deterministic and covered by goldens in `tests/facing.test.ts` (incl. a `census pin` test and a `@ts-expect-error` type-split check). None observed otherwise.
- Solid / production-looking: `facing.ts` + `facing.test.ts` (documented seam, compile-time `satisfies` constraint, goldens); `MatorRegistry` (full variant coverage); the ProfRod type-derivation in `ProfRodTypes.ts`.
- Stubbed / placeholder / WIP: `QuacksterRegistry.ts` — `casting`, `scheming`, `triumphant`, `confused`, `teaching`, `shocked`, `smug`, `tired`, `reading`, `thinking` all map to `quacksterDefault` with `// TODO`. `ProfRodRegistry.ts` — `rope-jump` maps to `_todoProfRodFallback = profrodDefault`; five `rod-jump-0x.svg` imports are commented out. `RodTypes.ts`/`RodRegistry.ts` expose a `test` variant.
- Dead / suspicious / duplicated: `public/episodes` IR fixtures sit at mixed `schemaVersion` values (2, 3, 5, 8) — older fixtures not regenerated. `924-mas-gpt-one-inference.ir.json` contains garbled ASR `wordTimings` (e.g. `"MAN Benito MA0EL0"`, `"Guard in"` for "Garden") and raw `$\text{...}$` LaTeX in `text`; high `driftPct` (e.g. 289.1, 248.4). The `rope-jump` fallback constant `_todoProfRodFallback` is a single-use indirection.
- Notable TODO/FIXME/HACK comments: in `QuacksterRegistry.ts`, repeated `// TODO` / `// TODO: quackster-casting.svg`; in `ProfRodRegistry.ts`, "Variants that currently fall back to default.svg. Swap in dedicated SVGs when they are produced."

## 7. Hardcoded facts, versions & contracts
- Brand/content facts (DEFINED HERE in registries/types): character ids `mator`, `profrod`, `quackster`, `rod`. Personas/alt-text: Mator = "the robot, your Sovereign Agents guide"; Prof Rod = "AI educator and architect of Sovereign Agents"; Quackster = "The DuckTyper — an anthropomorphised duck mage with a gray cape, jester-wizard hat, and golden scepter. The community's trickster-sage." `MatorVariant` poses incl. `seedling`/`rocket`/`trophy`, `automation`/`lightning`/`analytics`/`prompting`/`integrating`/`scaling`/`support`/`sales`/`strategy`, and `mouth-closed`/`mouth-mid`/`mouth-wide`. `PROFROD_POSES`: `default,pointing,typing,thumbs-up,poking,mouth-closed,mouth-mid,mouth-wide,rope-jump`. `PROFROD_DIRECTIONAL_KEYS`: `default-right,mouth-closed-right,mouth-mid-right,mouth-wide-right`. `QuacksterVariant` adds `casting,scheming,triumphant,shocked,smug,tired,thinking`. `RodVariant`: `default,test`.
- Brand/content facts (IMPORTED FROM elsewhere, appearing only in `public/episodes` fixture DATA): species `human`/`robot`/`duck-mage`/`video-human`; palettes `blueprint`,`atomic`,`midcentury`,`lounge`,`solar_radiance`; living-background variants `diamond-wave-lattice`,`drift-field`,`gradient-atmosphere`,`marble-atmosphere`,`starfield`; scenes `lab`,`outdoor`,`office`,`server-room`,`marketplace`,`factory`,`garden`,`void`; `fps: 30`; voice ids `orion`,`walnut`,`astra`; music `"Definitely Our Town" by xDeviruchi (CC-BY 4.0)` and `"Title Theme" by xDeviruchi (CC-BY 4.0)`; magic numbers like volume `0.28`/`0.08`, opacity `0.35`/`0.5`, `speedAlpha` `0.95`/`1`/`1.092`. No hex color values are present anywhere.
- User-facing copy/strings (DEFINED HERE): all alt-text strings in `MATOR_ALT_TEXTS`, `PROFROD_ALT_TEXTS`, `QUACKSTER_ALT_TEXTS`. (Episode bubble/CTA copy lives in fixture data, e.g. CTA `"Build memory in your agent →"`, IMPORTED FROM the compiler.)
- Versions: `package.json` `"version": "0.0.0"` (DEFINED HERE). In fixture data (IMPORTED FROM): `schemaVersion` = 2 / 3 / 5 / 8 across files; `compilerVersion: "0.1.0"`; `voicePaletteVersion: 1`; `voiceVersion: 1`. Comments reference `SOW Rev 18 §1` and phase tags `phase-df-01-facing-resolver`. Lint/validator rule ids appear in data: `L003`, `L006`, `E253`/`E254`.
- Path/filename contracts (DEFINED HERE, emitted/read by code): image SVGs at `../assets/{mator,quackster}/{variant}.svg` and `../assets/rod/{variant}.svg` (relative to `src/characters/`); Quackster convention `packages/assets/src/assets/quackster/{variant}.svg`; video MP4 strings `media/recordings/rod/{variant}.mp4`, with comment contract `$SA_MEDIA_ROOT/recordings/rod/<variant>.mp4` via `make link-media`; resolver fallback uses CSS `scaleX(-1)`. Subpath export contracts in `package.json`: `./characters/*`, `./assets/*`. (IN FIXTURE DATA, IMPORTED FROM the compiler): `compiled/{slug}/voice/{momentId}.mp3`, `music/library/...mp3`, `anchors/{contentHash}.png`, `recordings/{character}/{variant}.mp4`, avatar `$SA_MEDIA_ROOT/avatars/karpathy.png`; `actions.json` entries carry `compatibleWithCharacters: ["mator","profrod","quackster"]` and `endBehaviour: "hold-last"`.

## 8. Local glossary
- variant / pose: a character's visual state (e.g. `confused`, `mouth-wide`); the registry key. `ProfRodTypes.ts` distinguishes authorable "poses" from registry-internal "asset keys".
- registry: a `const` map variant → asset-URL string (one per character), plus a parallel alt-text map.
- directional key / facing: registry-internal `-right` asset keys for art drawn for a stage-right, un-mirrored character; selected by `resolveFacing`, never authored.
- `cssMirror`: resolver flag meaning the renderer should flip base art via `scaleX(-1)` (the documented fallback when no `-right` art exists).
- `profrod` vs `rod`: `profrod` is the cartoon-human teacher (renamed from the old `rod`); `rod` is now the on-camera VIDEO character (`species: video-human`).
- IR (`.ir.json`): an "intermediate representation" of a compiled episode — meta, moments, audio/stage timelines, debug.
- actions (`.actions.json`): per-episode animation-action descriptors (e.g. `idle`, `speaking`) with `frames`, `cyclePeriodSec`, `endBehaviour`.
- living background: an animated background variant (e.g. `diamond-wave-lattice`).
- register: a voice/emotional tone tag in fixture data (e.g. `explainer`, `deadpan`, `confused`, `warm-cta`).
- DuckTyper: Quackster's brand persona (also the prefix of this summary filename).

## 9. Unknowns / not visible from here
- Which packages CONSUME `@sa/assets` — not visible. Comments name Remotion, PixiJS, Vite web, and `comic-primitives` `assetRegistry.ts` as related, but no consumer is observable.
- The binary assets themselves — `src/assets/{mator,rod,quackster}/*.svg` and `media/recordings/rod/*.mp4` are referenced but absent from this dump; their existence/correctness is unverifiable here.
- The compiler that emits the IR fixtures, and the full IR/action schemas (only instances at `schemaVersion` 2–8 are present, no schema definition) — defined elsewhere.
- Palette→color, scene→render, and `species` semantics — used in fixture data but not defined in this package.
- Whether `ROD_ASSETS`/`RodVariant` being omitted from the `index.ts` barrel is intentional — ambiguous; they remain reachable via the `./characters/*` subpath export.
- Whether/how `public/` is served — it is NOT in the `package.json` `exports` map (which covers `./src/assets/*`); the static-serving mechanism is unknown.
- Referenced-but-absent files: `install.sh` (cited in `facing.ts`/test comments), `docs/phase-df/DF-00-census.md`, `CONTRIBUTING.md#audio-bgm`, and the `registries/index.ts` named in the SFX README.
- Resolution of `vitest`/`eslint`/`tsc` — assumed hoisted from the monorepo root; not declared in this `package.json`.



<!-- ============================================================ -->
<!-- FILE: README-atmospherics.md -->
<!-- ============================================================ -->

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



<!-- ============================================================ -->
<!-- FILE: README-brand.md -->
<!-- ============================================================ -->

# @sa/brand — Package Summary

> Intended location: `sovereignagents-platform/packages/brand/DUCKTYPER-PACKAGE-SUMMARY.md`

## CARD
- Package: `@sa/brand` · Path: `packages/brand` (inside `sovereignagents-platform/`)
- Kind: library
- Size: ~2,000 lines / ~30 source files (3 of them empty stubs) · Tests: no · Golden/snapshot fixtures: no
- Maturity (one word): mixed
- Purity: mixed — token/CSS helpers are pure; React/SVG components are effectful (framer-motion animation loops + two `Math.random()` id generators)
- Defines brand/content facts here? yes — color HSL triples, font stacks, gradients/shadows, and community-stat copy
- Most load-bearing thing it provides: `tokens.ts` design tokens (color/font/radius/shadow/gradient SSOT) plus the retro/atomic SVG primitive component set
- Top risks / smells:
  - `colors` is exported twice from `index.ts` (`export * from "./colors"` and `export { colors } from "./designTokens"`); `designTokens.ts`'s own comment claims `colors.ts` is no longer barrel-exported, but the `export *` line is still present — the two `colors` objects have different shapes/values.
  - `pillarMaps.ts` is absent from the barrel, the `exports` map, and the tsup entry list → unreachable from the public surface; `@sa/assets` and `@sa/atmospherics` are imported but not declared in `package.json`.
  - `SovereignGrid.tsx` references an undefined mask `url(#${id}-v)`; three `world/` modules (`architecture.tsx`, `interior.tsx`, `shapes.tsx`) are empty files.

## 1. One line
A React + framer-motion + Tailwind brand library for the "Sovereign Agents / Prof Rod" platform: design tokens, retro/atomic-motif SVG decoration primitives, three animated character avatars, and copy/stat globals.

## 2. What it is
This package is the shared visual-brand surface for a TypeScript monorepo's web apps. It exposes a single canonical set of "design tokens" (colors as HSL triples, fonts, radii, shadows, gradients) and adapters that turn those tokens into CSS variables, ready-to-use `hsl()` strings, and a Tailwind preset. On top of the tokens it ships SVG/React "primitives" (mid-century "atomic" decoration shapes, a grid, a radar sweep, hardware glyphs, etc.), higher-level "compositions" (decorative backdrops), and three animated character avatar components (Mator, ProfRod, Quackster) that pull their image assets from a separate `@sa/assets` workspace package. A "world" sub-library of positioned SVG scene props is partially migrated in.

## 3. Public surface — what it exposes / what it can do
Library; surface is the `index.ts` barrel plus the per-subpath `exports` map (`./characters/*`, `./primitives/*`, `./compositions/*`, `./tokens`, `./css-variables`, `./tailwind-preset`).

Design tokens (`tokens.ts`, via barrel):
- `colorTokens` — record of HSL-triple strings (canonical color values).
- `fontTokens`, `radiusTokens`, `shadowTokens`, `gradientTokens` — typography/radius/shadow/gradient token records.
- `brandTokens` — aggregate convenience object (`{ fonts, colors, shadows, radius }`).
- types `ColorTokenKey`, `HSLTriple`.

Token adapters:
- `generateRootCss(): string` (`css-variables.ts`) — emits a `:root`-ready CSS-variable block (kebab-cased var names, `--shadow-*`, `--gradient-*`, `--radius`).
- `colors`, `typography` (`designTokens.ts`) — tokens wrapped as fully-formed `hsl()` strings + font slots, for environments where CSS vars don't resolve.
- `colors` (`colors.ts`) and `fonts` (`fonts.ts`) — also barrel-exported; `colors` here is shadowed by the `designTokens` one (see §6).
- `tailwind-preset` default export (`tailwind-preset.ts`) — `Partial<Config>` theme (colors via `hsl(var(--…))`, keyframes, animations).

Globals/copy:
- `brandGlobals` and type `BrandGlobals` (`globals.ts`) — community/stat copy strings.

Character avatars (React components, default→named re-export):
- `Mator`, `ProfRod`, `Quackster` — animated `<img>` wrappers; plus re-exported `*_ASSETS`/`*_ALT_TEXTS` and `*Variant` types sourced from `@sa/assets`.

SVG/React primitives:
- RetroShapes: `Starburst`, `Boomerang`, `KidneyShape`, `AtomicOrbital`, `RetroScreen`, `RetroArrow`, `CircleCluster`, `SpaceRing` (+ `StarburstProps`, `StarburstRing`, `AtomicOrbitalProps`).
- `SovereignGrid`, `RadarSweep`, `NoiseOverlay`, `RetroSeal`, `ClawChevron`, `BlueprintNodes`, `RetroLogo` (default), and `MacMiniGlyph`/`GpuGlyph`/`NasGlyph`/`ServerRackGlyph` (`HardwareGlyphs.tsx`).
- world: `W` (palette), `Prop`, `PROP_GRAMMAR`, `AtomicTree`, `BoomerangShrub`, `OrbitalCloud` (+ `WorldPropProps`, `WorldColour`).

Compositions:
- `AtomicDecoration` (default), `BrandBackdrop` — layered decorative containers.

Not on the public surface (present in source, not exported anywhere): `pillarMaps.ts` — `Pillar`, `PILLARS`, `PILLAR_ACCENTS`, `PILLAR_PRIMITIVE`, `PILLAR_PALETTES`, `resolvePillarVisuals(...)`.

## 4. Dependencies
Internal (workspace):
- `@sa/assets` — character image registries/types (`MatorRegistry`, `ProfRodTypes`, `QuacksterRegistry`, etc.) used by the three character components. NOT declared in `package.json`; only mapped in `tsconfig.json` paths.
- `@sa/atmospherics` — type imports (`LivingBackgroundVariant`, `AtmosphericPalette`) used only by `pillarMaps.ts`. NOT declared in `package.json` and not in tsconfig paths either.

Notable external:
- `framer-motion` (`^12.26.2`, the only runtime `dependency`) — animation across nearly every component.
- `react` / `react-dom` (`^19`, optional peer) and `tailwindcss` (`^3.4.0` peer / `^3.4.17` dev) — peer/dev for the preset and components.
- Build/types: `tsup` (`^8.0.0`), `typescript` (`^5.8.3`).

Declared-but-unused: none observed among the declared deps (framer-motion, react, react-dom, tailwindcss, tsup, typescript all have observable imports/usages). `tsconfig.json` maps a `content-collections` path that no file in this package imports.

(Which packages consume `@sa/brand` is not visible — see §9.)

## 5. Internal structure
- `src/tokens.ts` — canonical token records (`colorTokens`, `fontTokens`, `radiusTokens`, `shadowTokens`, `gradientTokens`, `brandTokens`).
- `src/css-variables.ts` — `generateRootCss()` token→CSS-var emitter.
- `src/designTokens.ts` — token→`hsl()` string adapter; exports `colors`/`typography` with back-compat aliases.
- `src/colors.ts` — older standalone palette (incl. comic-specific keys); header comment misnames the file.
- `src/fonts.ts` — `fonts` font-stack record.
- `src/globals.ts` — `brandGlobals` copy/stat strings + `BrandGlobals` interface.
- `src/tailwind-preset.ts` — shared Tailwind theme preset.
- `src/pillarMaps.ts` — pillar→accent/primitive/palette maps (orphaned; see §3/§6).
- `src/characters/{Mator,ProfRod,Quackster}.tsx` — animated avatar components.
- `src/primitives/RetroShapes.tsx` — main decoration-shape library (largest file).
- `src/primitives/{SovereignGrid,RadarSweep,NoiseOverlay,RetroSeal,ClawChevron,BlueprintNodes,RetroLogo,HardwareGlyphs}.tsx` — individual SVG primitives.
- `src/primitives/world/{palette.ts,types.tsx,nature.tsx,index.ts}` — populated world-prop modules.
- `src/primitives/world/{architecture,interior,shapes}.tsx` — empty stub files.
- `src/compositions/{AtomicDecoration,BrandBackdrop}.tsx` — composite backdrops.
- `src/vite-env.d.ts` — asset-module type declarations.
- `tsup.config.ts` / `tsconfig*.json` — build/types config.

## 6. State & maturity
- Purity: mixed. Effects observed: (1) animation side-effects via framer-motion (`repeat: Infinity` loops in characters, `RetroShapes`, `SovereignGrid`, `RadarSweep`, `ClawChevron`, `BlueprintNodes`, `SpaceRing`, etc.) — declarative, imported and used directly; (2) DOM/SSR id generation. No filesystem/network/child-process. `generateRootCss`, the token files, and `designTokens.ts`/`pillarMaps.ts` helpers are pure.
- Determinism: `RadarSweep.tsx` and `SovereignGrid.tsx` both build SVG filter/pattern ids with `Math.random().toString(16).slice(2)` → nondeterministic, not injectable/overridable. By contrast `NoiseOverlay.tsx` uses React `useId()` and documents it as deterministic/SSR-safe. No golden/snapshot/determinism tests exist (test script is a no-op echo).
- Solid / production-looking: `tokens.ts`, `css-variables.ts`, `tailwind-preset.ts`, `globals.ts`, `RetroShapes.tsx`, `NoiseOverlay.tsx`, the three character components, and `world/{palette,types,nature}`.
- Stubbed / placeholder / WIP: `world/architecture.tsx`, `world/interior.tsx`, `world/shapes.tsx` are empty; `world/index.ts` migration comments mark `terrain`/`architecture`/`interior`/`city`/`shapes` as TODO; `PROP_GRAMMAR` (`world/types.tsx`) lists ~25 prop names but only `AtomicTree`, `BoomerangShrub`, `OrbitalCloud` are implemented.
- Dead / suspicious / duplicated:
  - `colors` duplication: `index.ts` has both `export * from "./colors"` and `export { colors, typography } from "./designTokens"`. The explicit `designTokens` re-export shadows the star-exported one, so consumers receive `designTokens.colors`; `colors.ts`'s `colors` (and its comic-specific keys like `panelBorder`, `narratorBg`, `bubbleBg`) are effectively unreachable via the barrel. `designTokens.ts`'s comment asserts `colors.ts` is "NOT re-exported from the barrel any more" — contradicted by the still-present `export *` line.
  - `pillarMaps.ts` is not exported from `index.ts`, not in the `exports` map, and not a tsup entry → built/reachable nowhere from this package's surface.
  - `SovereignGrid.tsx` renders a `<rect … mask={url(#${id}-v)} />` but no mask with id `${id}-v` is defined (only `-fine`, `-major`, `-mask` exist) — broken/no-op reference.
  - tsup `entry` globs `src/primitives/*.tsx`/`*.ts` (non-recursive) so `world/*` files likely aren't emitted as standalone `dist/primitives/world/*` modules; world props are reachable only via the bundled `index.ts` (`export * from "./primitives/world"`). Subpath imports like `@sa/brand/primitives/world/nature` are therefore unverified/likely unresolvable.
  - `colors.ts` header comment reads `// packages/animated-comic/src/tokens.ts` — wrong path (copy-paste).
  - `fonts.ts` `mono` (`"Space Grotesk", "Courier New", monospace`) differs from `tokens.ts` `fontTokens.mono` (`"JetBrains Mono", ui-monospace, SFMono-Regular, monospace`) — two divergent mono stacks.
- Notable TODO/FIXME/HACK comments: `world/index.ts` migration checklist uses TODO markers for terrain/architecture/interior/city/shapes; `designTokens.ts` notes `primaryLight` is brass "until we land a proper primaryLight token." No literal `FIXME`/`HACK` observed.

## 7. Hardcoded facts, versions & contracts

Brand/content facts — DEFINED HERE (`tokens.ts`, as HSL triples; hex from inline comments):
- `WARM_CREAM = "42 30% 97%"` (#FAF7F0); `NEAR_BLACK = "30 10% 15%"` (#2A2520).
- `primary "24 85% 55%"` (#E8621A atomic orange); `secondary "175 45% 42%"` (#3D9990 retro teal); `accent "45 70% 50%"` (#D4A017 golden brass).
- `card "40 25% 95%"` (#F5F1E8); `muted "35 20% 90%"`; `mutedForeground "30 8% 38%"`; `border "35 20% 85%"` (#DDD5C8); `ring "24 85% 55%"`; `destructive "0 70% 50%"`.
- `cream` (=WARM_CREAM); `warmWhite "40 40% 98%"`; `terracotta "15 60% 50%"` (#CC5C30); `navy "224 35% 25%"` (#2A3557); `sage "135 22% 48%"` (#5E9470).

Brand/content facts — DEFINED HERE (`colors.ts`, separate `hsl(...)` palette, partially divergent): `foregroundMid "hsl(30, 8%, 45%)"`, `foregroundDim "hsl(30, 8%, 65%)"`, plus comic-specific keys `panelBorder`, `captionBg "hsl(45, 70%, 50%)"`, `narratorBg`, `bubbleBg`, `thoughtBg`, `shoutBg "hsl(45, 90%, 92%)"`, `pureBlack "#000000"`. (`designTokens.ts` defines yet a third value, `foregroundDim "hsl(30 8% 55%)"`.)

Brand/content facts — DEFINED HERE (`world/palette.ts`, palette name "Nuclear Retro-Futurism"): `W.orange/teal/brass/cream` as `hsl(...)`; `W.card "#F5F1E8"`, `W.muted "#7A726A"`, `W.terracotta "#CC5C30"`, `W.sage "#5E9470"`, `W.navy "#2A3557"`, `W.ink "hsl(30, 10%, 15%)"`, `W.border "hsl(35, 20%, 85%)"`.

Fonts — DEFINED HERE: `display "Space Grotesk", system-ui, sans-serif`; `serif "Source Serif 4", Georgia, serif`; `"animated-comic" "Space Grotesk", system-ui, sans-serif` (`fonts.ts`); `fontTokens.mono "JetBrains Mono", ui-monospace, SFMono-Regular, monospace` (`tokens.ts`).

Other visual magic numbers — DEFINED HERE: `radiusTokens.base "0.75rem"`; shadow strings `soft/card/elevated/glow` (`tokens.ts`); gradients `hero`/`brass`/`sunset` (`tokens.ts`). Character floats: Mator `y [-4,4,-4]` dur 3; ProfRod `y [-2,2,-2]` dur 4; Quackster `y [-3,5,-3]`, `rotate [-0.5,0.5,-0.5]`, dur 2.4. Shapes: `STAR_RAYS = 12`, Starburst default `longRayLength 45`/`shortRayLength 35`/`centerRadius 8`, spin dur 120s; AtomicOrbital `rx 45`/`ry 15`, spin dur 30s; `RetroSeal` `spikes 18`; `SovereignGrid` `cell 24`/`majorEvery 5`/`size 800`; `RadarSweep` `rings 4`/`wedge 55`/`duration 10`; `NoiseOverlay` `opacity 0.08`/`baseFrequency 0.9`.

User-facing copy/strings — DEFINED HERE (`globals.ts`): `communityCount "2,400+"`, `operatorCount "300+"`, `workflowCount "80+"`, `newsletterSubscribers "1,200+"`, `localBreakevenTimeframe "3–6 months"`, `cloudBreakevenDailyCalls "10,000"`, `currentYear "2026"`, `hardwareSpec "Mac Mini M2 (16GB RAM)"`. Newsletter named "OpenClaw Daily" (interface doc comment). `BlueprintNodes` labels `"Input"/"Agent"/"Action"/"Log"`. `RetroLogo` center glyph is the 🖥️ emoji.

Versions:
- `@sa/brand` pkg version `0.0.0` (private).
- Deps: `framer-motion ^12.26.2`; peers `react ^19`, `react-dom ^19`, `tailwindcss ^3.4.0`; dev `tailwindcss ^3.4.17`, `tsup ^8.0.0`, `typescript ^5.8.3`.
- Referenced (not a file here): "Sovereign Agents Brand & Positioning Guide v3.1 (Section 20)" (`globals.ts` comment).
- No internal `SCHEMA_VERSION`/spec-version constant defined or checked.

Path/filename contracts:
- `exports` map → dist outputs: `.`→`dist/index.js`; `./characters/*`→`dist/characters/*.js`; `./primitives/*`→`dist/primitives/*.js`; `./compositions/*`→`dist/compositions/*.js`; `./tokens`, `./css-variables`, `./tailwind-preset` (latter also `.cjs`).
- CSS-variable contract emitted by `generateRootCss()`: kebab-cased `--<colorToken>` names, `--radius`, `--shadow-<key>`, `--gradient-<key>`. `tailwind-preset.ts` consumes matching vars (`--border`, `--input`, `--ring`, `--background`, `--foreground`, `--primary[-foreground]`, `--secondary`, `--muted`, `--accent`, `--popover`, `--card`, `--cream`, `--warm-white`, `--terracotta`, `--navy`, `--sage`, `--radius`, `--shadow-*`, `--gradient-*`) — a contract the consuming app's `:root` must satisfy.
- `BrandBackdrop` reads `var(--gradient-hero)`; `RetroLogo` reads `hsl(var(--primary))` / `hsl(var(--primary-foreground))`.
- Cross-package emit targets named in comments (not in this package): `apps/web/src/index.css`, `apps/school/src/styles/tokens.css`.

## 8. Local glossary
- "Sovereign Agents" / "Prof Rod": the brand universe these tokens/components serve (per `tokens.ts`/`globals.ts`).
- HSL triple: a color stored as `"H S% L%"` without the `hsl()` wrapper, so it can be dropped into `hsl(var(--name))` (type `HSLTriple`).
- SSOT: "single source of truth" — `tokens.ts` is labeled the canonical token source.
- Nuclear Retro-Futurism: the named palette in `world/palette.ts`; mid-century "atomic"/"Googie" motifs (starburst, boomerang, kidney, orbital) recur across primitives.
- pillar: a content category (`"architecture" | "operator-diary" | "stack-tools" | "business-case" | "community" | "metrics"`) mapped to accent/primitive/palette in `pillarMaps.ts`.
- world prop: a positioned SVG scene component anchored at bottom-center via the `Prop` wrapper; `PROP_GRAMMAR` groups names into `ANCHORED`/`SUSPENDED`/`ORBITAL`.
- variant (characters): a string key selecting which asset/animation a character renders (e.g. `MatorVariant`), with values defined in `@sa/assets`.

## 9. Unknowns / not visible from here
- Shapes/contents of `@sa/assets` exports (`MATOR_ASSETS`, `MATOR_ALT_TEXTS`, `MatorVariant`, `ProfRodVariant`, `PROFROD_ASSETS`, `QUACKSTER_*`) — re-exported but defined elsewhere.
- Shapes of `@sa/atmospherics` types (`LivingBackgroundVariant`, `AtmosphericPalette`) used by `pillarMaps.ts`.
- `content-collections` `PillarEnum` referenced in a `pillarMaps.ts` comment — not imported here, source not visible.
- Which packages consume `@sa/brand` — comments mention `@sa/image`, `@sa/animated-comic`, `@sa/hud-sm-shorts`, `@sa/render-remotion`, `apps/web`, `apps/school`, but none is verifiable from inside this package.
- Whether the duplicate-`colors` barrel export causes any real consumer breakage, and whether `pillarMaps.ts`'s orphan status is intentional or an oversight — ambiguous from here.
- Build artifacts (`dist/`) are not present; only the tsup config describes intended output.
- Whether `@sa/brand/primitives/world/*` subpath imports actually resolve (depends on tsup glob recursion and the runtime resolver) — not determinable from source alone.



<!-- ============================================================ -->
<!-- FILE: README-comic-episodes.md -->
<!-- ============================================================ -->

## CARD
- Package: `@sa/comic-episodes` · Path: `packages/comic-episodes`
- Kind: library (Remotion composition + loader) with bundled `.mjs` render/CLI scripts
- Size: ~5,000 lines / ~45 source files (.ts/.tsx/.mjs) · Tests: no · Golden/snapshot fixtures: no
- Maturity (one word): mixed
- Purity: mixed — pure timeline folds + render scripts (fs/child_process) + network in `loader.ts` + FontFace/DOM in `MonoFont.tsx`/`ContainerDispatcher.tsx`
- Defines brand/content facts here? yes — character ids, series name, JetBrains Mono
- Most load-bearing thing it provides: `EpisodeComposition`, the IR-driven Remotion dispatcher tree
- Top risks / smells:
  - `<ContainerDispatcher>` is mounted TWICE in `src/EpisodeComposition.tsx` (apparent duplicate render).
  - Manifest drift: `@sa/brand`/`@sa/core`/`@sa/render-remotion`/`katex` imported but undeclared; `@sa/motion`/`@sa/comic-ids`/`framer-motion` declared but unused.
  - No tests; `SplitScreenDispatcher` is a documented stub and `furniture`/`diagram` IR shapes are WIP.

## 1. One line
A Remotion rendering library whose `EpisodeComposition` walks a compiled episode IR's timelines and per-moment fields and dispatches each to a visual or audio primitive, with bundled Node scripts that compile, preflight, and render an episode to MP4.

## 2. What it is
`@sa/comic-episodes` is the "Pipeline B" (moment-format) episode renderer: it takes a `CompiledEpisode` IR (a JSON intermediate representation produced by `@sa/episode-compiler`) plus a sibling actions JSON, and renders them through Remotion. The library half is a single Remotion composition plus a `calculateMetadata` loader; the render half is `.mjs` CLI scripts (`extract-ir`, `render`, `preflight-audio`, `still-midpoints`). A "dispatcher" here is a React component that filters one IR track (or reads one active-moment field) and mounts the matching primitive from sibling packages. A "moment" is an IR unit with a `[startMs, endMs)` window carrying optional `furniture`/`notation`/`textLayout`/`diagram`/`sidebar`/`container` payloads.

## 3. Public surface — what it exposes / what it can do
Barrel `src/index.ts` exports exactly four names:
- `EpisodeComposition` — `React.FC<EpisodeProps>`; the single composition that renders one IR-driven episode.
- `calculateEpisodeMetadata` — Remotion `calculateMetadata` hook: fetches+validates IR and actions, returns `{ props, durationInFrames, width, height, fps }`.
- `dimensionsFor` — `dimensionsFor(ar: AspectRatio): { width: number; height: number }`; ratio→pixel size (re-exported from `@sa/comic-primitives`).
- `type EpisodeProps` — the merged composition prop shape (`episodeIRPath` required; `episode`/`actions` filled at runtime).

Remotion entry point (`src/episodeRoot.tsx`, not in the barrel): calls `registerRoot`, registers one `<Composition id="Episode">` (1080×1920, fps 30, durationInFrames 90, `calculateMetadata={calculateEpisodeMetadata}`); also `export { RemotionEpisodeRoot }`.

CLI scripts (via package.json `scripts`, invoked as node processes, not exported):
- `src/render/render.mjs` (`render`) — orchestrator: compile → bridge assets → generate audio → preflight → `remotion render`.
- `src/render/extract-ir.mjs` (`extract-ir`) — compiles a `content/episodes/<slug>.md` source and stages IR+actions under `public/`.
- `src/render/preflight-audio.mjs` — verifies referenced voice clips exist before render (no package.json script entry; called by `render.mjs`).
- `src/render/still-midpoints.mjs` — renders one still PNG per moment at its midpoint frame (no package.json script entry).

The exported components/dispatchers are not re-exported individually — consumers get `EpisodeComposition` as the single mountable surface.

## 4. Dependencies
Internal (workspace) — observable imports:
- `@sa/episode-ir` — IR types (`CompiledEpisode`, `StageEvent`, `AudioEvent`, event subtypes, moment payload types) and `CompiledEpisodeSchema` used in `loader.ts`.
- `@sa/comic-primitives` — renderers/kernels (`CharacterRenderer`, `BubbleRenderer`, `ComicCover`, `OutroSlide`, `NarrativeStage`, `SfxNode`, kinematics helpers, `DIMENSIONS`).
- `@sa/episode-visuals` — pedagogical/furniture primitives via subpaths `/codeblocks`, `/notation`, `/diagrams`, `/furniture`, `/infographics`, `/anchors`, `/overlays`.
- `@sa/render-cli` — `arg`/`flag` CLI parsers used by the `.mjs` scripts.
- `remotion` (+ `@remotion/cli`) — composition runtime, `Sequence`, `staticFile`, `delayRender`, hooks; webpack config.

Internal — imported but NOT declared in package.json (relies on hoisting/aliases): `@sa/brand` (`/colors`), `@sa/core` (layout/math/`Rect`/`depthTransform`), `@sa/render-remotion` (`SafeAudio`, `/tokens`).

Notable external: `remotion` (render runtime), `react`/`react-dom` (peer `^19`), `zod 4.3.6` (pinned; no direct import — used transitively via `@sa/episode-ir` schema), `katex` (CSS import in `episodeRoot.tsx`; not declared), `@svgr/webpack`+`file-loader` (webpack loaders in `remotion.config.ts`).

Declared-but-unused (no observable import in provided files): `framer-motion`, `@sa/motion` (alias only), `@sa/comic-ids` (alias/tsconfig path + index comment only), `@sa/episode-compiler` (used only via spawned `episode-compiler` CLI in `extract-ir.mjs`, not imported).

(Which packages consume this one is not visible from here — see §9.)

## 5. Internal structure
- `src/index.ts` — barrel; the 4 public exports.
- `src/episodeRoot.tsx` — Remotion `registerRoot` entry; default props point at `episodes/002-test-draft.ir.json`.
- `src/EpisodeComposition.tsx` — composes all dispatchers into the documented layer stack; selects `activeMoment` by `[startMs, endMs)`.
- `src/loader.ts` — `calculateEpisodeMetadata`; `fetch`+validate IR/actions; duration math (`contentFrames + OUTRO_DURATION_F`).
- `src/MonoFont.tsx` — registers JetBrains Mono faces via FontFace, gated by `delayRender`/`continueRender`.
- `src/components/` — `EpisodeCover` (first 30 frames), `EpisodeOutro` (last 120 frames), `outroTiming.ts` (shared constants).
- `src/dispatchers/` — 20 dispatchers + `activeSpeaker.ts` (shared resolver) + `types.ts` (shared `ResolvedStagedRenderableProps`).
- `src/helpers/` — `timeMath`, `ratioToDimensions`, `characterRect`, `characterBand`, `voiceTiming`, `coverFromIR`.
- `src/timeline/` — `characterStates` (lifecycle fold), `activeStateAtTime`, `cameraSpans`, `captionIntervals`, `musicPlan`.
- `src/render/` — `render.mjs`, `extract-ir.mjs`, `preflight-audio.mjs`, `still-midpoints.mjs`.
- `remotion.config.ts` — webpack overrides: `node:` externals, `@sa/*` source aliases, SVG via SVGR, woff2/ttf + KaTeX font rules, png stills, public dir `../assets/public`.
- `tsconfig.json` — extends `../../tsconfig.base.json`; `react-jsx`; `@sa/*` path map.

## 6. State & maturity
- Purity: mixed. Effects observed: NETWORK — `loader.ts` `fetch(...)` for IR/actions (called directly, not injected). FILESYSTEM + CHILD_PROCESS + PROCESS — `src/render/*.mjs` (`fs.*`, `execSync`/`execFileSync`/`spawnSync`, `process.exit`/`env`/`argv`); imported and called directly. CLOCK — `Date.now()` for elapsed timing in `render.mjs`. DOM/FontFace — `MonoFont.tsx` (`document.fonts`, `FontFace`) and `ContainerDispatcher.tsx` `FitWidth` (`document.fonts.ready`, `clientWidth`/`scrollWidth`). The dispatchers/timeline/helpers themselves are pure prop→JSX folds.
- Determinism: no `Math.random` observed in this package. `Date.now()` only feeds a logged elapsed time (`render.mjs`), not render output. `hashSeedFromMomentId` is a deterministic FNV-1a digest (`helpers/timeMath.ts`). Font/measure paths are explicitly blocked for determinism (`MonoFont` `delayRender`; `FitWidth` waits on `document.fonts.ready`). No golden/snapshot/determinism tests are present; `still-midpoints.mjs` produces per-moment PNGs for manual acceptance but commits no golden images.
- Solid / production-looking: the audio/stage/overlay dispatcher set, the `characterStates` lifecycle fold, the music-plan derivation, and the render orchestration scripts are fully wired with detailed handling.
- Stubbed / placeholder / WIP: `dispatchers/SplitScreenDispatcher.tsx` is an explicit pass-through stub ("stubbed for week 3"); `dispatchers/FurnitureDispatcher.tsx` declares a "permissive IR shape (T14 will formalize)"; `dispatchers/DiagramDispatcher.tsx` has a single `"matrix"` case with `driver` intentionally omitted until T15.
- Dead / suspicious / duplicated: `src/EpisodeComposition.tsx` mounts `<ContainerDispatcher activeMoment={activeMoment} fps={fps} />` twice in succession (once inside the `phase-fx-container-boxes` markers, once immediately after) — apparent duplicate. `EnvironmentDispatcher` passes `characterBand` described as "carried, unread until 03b". `EpisodeOutro` sets `outroOverrides={{ handle: undefined }}` despite a comment about CTA-fed taglines.
- Notable TODO/FIXME/HACK comments: none using the literal TODO/FIXME/HACK tokens. Comments instead carry phase/task markers (e.g. `phase-fx-*`, `T10-*`, "SOW Rev 13 §14.3 T3", "Implementation slated for week 4").

## 7. Hardcoded facts, versions & contracts
Brand/content facts:
- Character ids (DEFINED HERE, `dispatchers/BubbleDispatcher.tsx`): `"mator"`, `"profrod"`, `"quackster"`, plus `"caption"`, `"narrator"`.
- Series name `"Sovereign Agents"` (DEFINED HERE, `helpers/coverFromIR.ts`).
- Font family `"JetBrains Mono"` + faces `JetBrainsMono-Regular.woff2`, `-Italic.woff2`, `-Bold.woff2`, `-BoldItalic.woff2` (DEFINED HERE, `MonoFont.tsx`).
- Colors/fonts tokens (IMPORTED): `colors.background/primary/navy/white` from `@sa/brand/colors`; `fonts["animated-comic"]`/`fonts.display`, `colors.captionBg/captionText` from `@sa/render-remotion/tokens`; `NOTATION_COLORS.equationHighlight` from `@sa/render-remotion/tokens`.
- Magic numbers (DEFINED HERE): camera `scale(1±0.04*p)`, `translateX(±12%*p)` (`CameraDispatcher`); `COVER_FRAMES=30`, `OUTRO_DURATION_F=120`, `DISSOLVE=8` (`components/outroTiming.ts`, `EpisodeCover`); bubble `BUBBLE_FADEOUT_MS=270`, `IR_EDGE_OFFSET_PX=8`, `DEFAULT_CAPTION_MAX_WORDS=12`, `MIN_READABLE_CELL={w:340,h:130}`, `fontSize=round(width*0.025)` (`BubbleDispatcher`); furniture bands `BAND_FAR_TOP="24%"`, `BAND_MID_TOP="54%"`, `BAND_NEAR_BOTTOM="8%"`, `INDOOR_DROP=22` (`FurnitureDispatcher`/`CharacterDispatcher`); overlay widths sm/md/lg `18%/28%/40%` and source-card `55%/72%/88%` (`OverlayDispatcher`); caption font sizes 30/18/52 (`CaptionsDispatcher`); `BGM_DUCK=0.7` (`MusicDispatcher`); z-index ladder overlay 70 / notation 71 / codeblock 72 / container 73 / sidebar 74 / diagram 75 / bubble 60 / captions 80 / outro 150 / cover 200; FNV constants `2166136261`/`16777619` (`timeMath`).
- Composition defaults (DEFINED HERE, `episodeRoot.tsx`): `width=1080`, `height=1920`, `fps=30`, `durationInFrames=90`; aspect ratios `"1x1"`/`"9x16"`/`"4x5"`, `DEFAULT_ASPECT_RATIO="9x16"`.

User-facing copy/strings: visible user-facing text is IR-driven (bubble/caption/overlay text), not hardcoded here. Literals defined here are developer-facing console diagnostics (e.g. `"@sa/comic-episodes: no tests"`, MonoFont fallback warning, SplitScreen week-3 warning, preflight reports).

Versions: `@sa/comic-episodes` package version `0.0.0` (`private: true`, `type: module`); `zod` pinned `4.3.6`; `remotion`/`@remotion/cli` `^4.0.0`; react/react-dom peer `^19`. No `SCHEMA_VERSION`/spec id is defined here — IR validity is delegated to `CompiledEpisodeSchema` from `@sa/episode-ir`.

Path/filename contracts (cross-package; emitted/read by this package):
- IR staged path `episodes/<slug>.ir.json`; actions `episodes/<slug>.actions.json` (derived by stripping `.ir.json`).
- Voice clips `compiled/<slug>/voice/<id>.mp3` (`VoiceDispatcher` comment; preflight `required`).
- BGM `media/<file>` (picker) or fallback `audio/bgm/<track>.mp3` (`MusicDispatcher.resolveBgmPath`).
- Fonts `fonts/<face>.woff2` via `staticFile` (symlinked from `$SA_MEDIA_ROOT/fonts`).
- Overlay anchors `anchors/<cacheKey>.png` (`OverlayDispatcher` comment).
- Episode source `content/episodes/<slug>.md` (`extract-ir.mjs`).
- Output `$SA_MEDIA_ROOT/renders/episodes/<slug>/<slug>_<ratio>_<suffix>.mp4` (`render.mjs`).
- Public dir `packages/assets/public`; bridged symlinks `compiled`, `music`, `fonts`, `media`, `anchors`; cache dir `.episode-cache/`; env var `SA_MEDIA_ROOT` (and `RIME_API_KEY` for audio gen).

## 8. Local glossary
- IR — Intermediate Representation; the `CompiledEpisode` JSON this package renders.
- dispatcher — a component that reads one IR track / active-moment field and mounts the matching primitive.
- moment — IR unit with a `[startMs, endMs)` window carrying optional per-moment payload fields.
- stageTimeline / audioTimeline — the IR's two event streams (visual vs audio).
- Pipeline A / Pipeline B — slide-format (`@sa/comic-slides`) vs moment-format (this package); described as sibling packages, neither depending on the other.
- video-human — a character `species` rendered as a video overlay (`VideoOverlayDispatcher`) instead of a drawn sprite.
- edge bubble — `narrator` (top) / `caption` (bottom) bubble styles, offset by `IR_EDGE_OFFSET_PX`.
- voice window — a panel's live interval taken from the retimed voice `endMs` rather than the compile-time `durationMs` (`helpers/voiceTiming.ts`).
- staticFile — Remotion helper resolving a `public/`-relative path to a served URL.
- SOW / T-numbers / phase-fx-* — Statement-of-Work, task ids, and phase markers referenced throughout comments (the originating docs are not in this package).

## 9. Unknowns / not visible from here
- The shapes/definitions of every imported `@sa/*` type and primitive (`CompiledEpisode` and all event/moment types from `@sa/episode-ir`; renderers from `@sa/comic-primitives`/`@sa/episode-visuals`; `Rect`/layout from `@sa/core`; tokens/`SafeAudio` from `@sa/render-remotion`; `colors` values from `@sa/brand`).
- Which packages consume `@sa/comic-episodes` (an index comment names "apps/preview/PlayerPane" and Remotion Studio, but no consumer code is in this package).
- The `CompiledEpisodeSchema` rules and any schema/spec version it enforces.
- Whether the default fixture `episodes/002-test-draft.ir.json` and the referenced bridged media (`compiled/`, `fonts/`, `anchors/`, `media/`) exist — they live under `@sa/assets`/`$SA_MEDIA_ROOT`, not here.
- The `episode-compiler` CLI behavior and the `@sa/studio` `generate-from-ir.ts` audio generator that `render.mjs` spawns.
- The Makefile targets referenced (`make link-media`/`link-fonts`/`episode-materialize`, etc.) and the `scripts/` folder included by tsconfig (no files visible).
- Why `@sa/episode-visuals` is a dependency yet absent from both `remotion.config.ts` aliases and `tsconfig.json` paths (resolution path for it is not visible from here).



<!-- ============================================================ -->
<!-- FILE: README-comic-ids.md -->
<!-- ============================================================ -->

# @sa/comic-ids — Package Summary

## CARD
- Package: `@sa/comic-ids` · Path: `sovereignagents-platform/packages/comic-ids`
- Kind: library
- Size: ~77 lines / 2 source files · Tests: no · Golden/snapshot fixtures: no
- Maturity (one word): solid
- Purity: pure — no observed effects
- Defines brand/content facts here? yes — composition-ID string formats + `AspectRatio` union
- Most load-bearing thing it provides: deterministic Remotion composition-ID string builders
- Top risks / smells: `AspectRatio` type defined but NOT re-exported from the barrel; stale path comment in `composition-ids.ts` header; `AspectRatio` is a hand-kept duplicate of a union in a `./tokens.ts` that is not in this package.

## 1. One line
A zero-dependency TypeScript library that builds deterministic Remotion composition-ID strings (per-slide, full-video, thumbnail) from a slug and aspect ratio, plus a kebab-to-PascalCase helper.

## 2. What it is
This package exports a handful of pure string functions that produce the IDs Remotion uses to identify compositions to render. A "composition ID" here is a formatted string like `MemoryArchitecture-S1-1x1`, assembled from a PascalCased slug, a kind marker (slide number, `Full`, or `Cover`), and an aspect ratio. The package is deliberately a "leaf": it has zero runtime imports so that `render.mjs` / `still.mjs` scripts running under tsx can import these helpers without pulling in React/Remotion/asset-import graphs (per the header comment in `src/composition-ids.ts`). The source comments state these helpers are the source of truth and are re-exported by a `registry.ts` living in another package.

## 3. Public surface — what it exposes / what it can do
Entry point is `./src/index.ts` (`main` and `exports["."]`); `exports["./*"]` maps to `./src/*` so deep imports of source files are also allowed.

Re-exported from the barrel (`src/index.ts`):
- `toPascal(slug: string): string` — converts a kebab-case slug to PascalCase (defined in `src/composition-ids.ts`).
- `slideCompositionId(slug: string, slideNum: number, ar: AspectRatio): string` — returns `` `${toPascal(slug)}-S${slideNum}-${ar}` ``; example `MemoryArchitecture-S1-1x1`.
- `fullCompositionId(slug: string, ar: AspectRatio): string` — returns `` `${toPascal(slug)}-Full-${ar}` ``; example `MemoryArchitecture-Full-9x16`.
- `thumbnailCompositionId(slug: string, ar: AspectRatio): string` — returns `` `${toPascal(slug)}-Cover-${ar}` ``; example `MemoryArchitecture-Cover-9x16`.

Defined in `src/composition-ids.ts` but NOT re-exported from the barrel:
- `type AspectRatio = "1x1" | "9x16" | "4x5"` — exported from `composition-ids.ts`, but `src/index.ts` re-exports only the four functions, not this type. A root (`@sa/comic-ids`) consumer cannot name it without deep-importing `@sa/comic-ids/composition-ids` via the `./*` export.

## 4. Dependencies
- Internal (workspace) packages it imports: None. No runtime imports anywhere (`src/composition-ids.ts` is import-free; `src/index.ts` only re-exports from `./composition-ids`).
- Notable external packages: None imported. `tsx`, `Remotion`/`npx remotion render`, `@sa/core`, React, and `eslint`/`tsc` are named in comments/scripts but not imported by this package's source.
- Declared-but-unused: None — `package.json` declares no `dependencies`, `devDependencies`, or `peerDependencies` at all.

## 5. Internal structure
- `src/composition-ids.ts` — the implementation leaf: `AspectRatio` type, `toPascal`, and the three ID builders; carries the long header comment explaining the zero-import invariant and "sync discipline."
- `src/index.ts` — barrel that re-exports the four functions from `./composition-ids`.
- `package.json`, `tsconfig.json` — config (tsconfig extends `../../tsconfig.base.json`, `noEmit: true`, `types: ["node"]`, `include: ["src"]`).

## 6. State & maturity
- Purity: pure — no observed effects. All four functions are string transforms over their arguments; no filesystem, network, clock, randomness, or process access.
- Determinism: None observed — no `Math.random`, no `Date.now`/`new Date`, no network or other nondeterministic input. Outputs are fully determined by inputs. Not golden/snapshot/determinism-tested (no tests exist).
- Solid / production-looking: small, self-contained, fully typed; `toPascal` guards empty segments via `(w[0] ?? "")`.
- Stubbed / placeholder / WIP: `build` and `test` scripts are `echo` no-ops — `build` prints `@sa/comic-ids: no build step (source-first pattern)`, `test` prints `@sa/comic-ids: no tests`. So there is no build and no test suite.
- Dead / suspicious / duplicated: (a) `AspectRatio` is intentionally duplicated from a `./tokens.ts` that is not present in this package; the comment says drift is caught by `registry.ts` typecheck, which also is not in this package. (b) `AspectRatio` is exported from `composition-ids.ts` but absent from the barrel re-export list in `index.ts` — likely an oversight given the functions take/return it.
- Notable TODO/FIXME/HACK comments: None observed. (No TODO/FIXME/HACK strings.) Note one stale reference: the first line of `src/composition-ids.ts` labels the file `packages/animated-comic/src/composition-ids.ts`, but it actually lives at `packages/comic-ids/src/composition-ids.ts` — consistent with the "extracted in Phase 2 of the comic-package split" note in `index.ts`.

## 7. Hardcoded facts, versions & contracts
- Brand/content facts:
  - `AspectRatio` union values `"1x1" | "9x16" | "4x5"` — DEFINED HERE (`src/composition-ids.ts`), declared as a duplicate of `AspectRatio` in `./tokens.ts` (that file IMPORTED-FROM / referenced but not in this package).
  - Composition-kind markers `S` (slide), `Full`, `Cover` embedded in the ID templates — DEFINED HERE.
  - Example slug `MemoryArchitecture` (PascalCased) appears in doc-comment examples only — DEFINED HERE (illustrative).
- User-facing copy/strings: None shown to an end user. Only the two CLI `echo` strings noted in §6 (developer-facing).
- Versions: `@sa/comic-ids` package version `0.1.0` (DEFINED HERE, `package.json`). No `SCHEMA_VERSION`/spec identifiers. `"type": "module"`.
- Path/filename contracts (cross-package, DEFINED HERE in `src/composition-ids.ts`):
  - Slide ID: `` `${toPascal(slug)}-S${slideNum}-${ar}` `` → e.g. `MemoryArchitecture-S1-1x1`.
  - Full ID: `` `${toPascal(slug)}-Full-${ar}` `` → e.g. `MemoryArchitecture-Full-9x16`.
  - Thumbnail ID: `` `${toPascal(slug)}-Cover-${ar}` `` → e.g. `MemoryArchitecture-Cover-9x16`.
  - Module-path contract: `exports` maps `"."` → `./src/index.ts` and `"./*"` → `./src/*` (source-first, no compiled output).

## 8. Local glossary
- composition ID: the formatted string identifying a Remotion composition to render (slide/full/cover variants).
- slug: kebab-case input identifier (e.g. `memory-architecture`) that `toPascal` converts to PascalCase for IDs.
- AspectRatio: the allowed output shapes — `1x1`, `9x16`, `4x5`.
- leaf / "zero runtime imports": the design rule that this file imports nothing at runtime so tsx can load it without triggering `.svg`/React/Remotion module resolution (per `composition-ids.ts` header).
- source of truth / sync discipline: convention (per comments) that helpers live here and are re-exported by an out-of-package `registry.ts`.

## 9. Unknowns / not visible from here
- Which packages consume `@sa/comic-ids` is not visible from here. Comments name `render.mjs` / `still.mjs`, `registry.ts`, `tokens.ts`, and `@sa/animated-comic` / `@sa/core`, but none of those files or packages are present in this package.
- The actual `AspectRatio` union in `./tokens.ts` is not visible, so whether it currently matches the local duplicate cannot be confirmed here.
- `../../tsconfig.base.json` (extended by `tsconfig.json`) is not present in this package; its compiler settings are unknown from here.
- Whether `AspectRatio` being omitted from the barrel is intentional or an oversight cannot be determined from inside this package.
- The Remotion/render pipeline, the meaning of `slideNum` ranges, and how these IDs are registered are not visible from here.



<!-- ============================================================ -->
<!-- FILE: README-comic-primitives.md -->
<!-- ============================================================ -->

# @sa/comic-primitives — Package Summary

## CARD
- Package: `@sa/comic-primitives` · Path: `packages/comic-primitives` (under `sovereignagents-platform/`)
- Kind: library
- Size: ~5,000 lines / 22 source files (`.ts`/`.tsx`) · Tests: yes (1 file, `organicBubbleBody.test.ts`) · Golden/snapshot fixtures: yes (inline numeric/byte goldens in that test; no separate fixture files)
- Maturity (one word): mixed
- Purity: mixed — `characterKinematics.ts` holds module-level mutable cache (`_actionCache`) and triggers filesystem reads via a dynamically-imported loader; the rest is pure/deterministic render + geometry math.
- Defines brand/content facts here? yes — pillar→accent/backdrop maps, default sponsors & social handles, layout magic-numbers, sticker filters.
- Most load-bearing thing it provides: schema-free React rendering primitives + deterministic comic-bubble/character geometry, consumed by comic compositions.
- Top risks / smells: (1) `package.json` declares only `@sa/dynamics` while source imports ~8 other `@sa/*` packages plus `remotion` (all undeclared); (2) duplicated type/const definitions across `tokens.ts` and `rendering-types.ts` (`SlideType`, panel-layout union); (3) effectful global cache + indirect FS read in an otherwise-pure package.

## 1. One line
A library of schema-free React components and pure geometry/kinematics helpers for rendering "comic"-style slides, covers, speech bubbles, characters, and outro/credits compositions at fixed aspect ratios.

## 2. What it is
This package is a rendering toolkit for a comic-styled visual format. It exposes React components (background "stage", speech bubbles, panel grids, sticker wrappers, cover and outro slides) plus the pure math behind them (character entrance/exit/idle motion, organic-spline bubble shapes, asset lookups). A central design claim in the comments is that it is "schema-free" and "pipeline-agnostic": every per-frame value is resolved by an external adapter before reaching these components, so the components contain no timing-source (frame vs. millisecond) logic. It also defines a small "rendering vocabulary" of TypeScript string-union types (e.g. `SceneVariant`, `BubbleType`) that were previously derived from Zod schemas elsewhere.

## 3. Public surface — what it exposes / what it can do
(Barrel = `src/index.ts`; package.json also exposes `./StickerWrapper` and `./*` subpaths directly.)

Rendering components (React):
- `NarrativeStage` — "Digital Diorama" background engine; layered sky/living-bg/SVG-props/floor/grain stack around `children`.
- `SpeechBubble` — router over 6 bubble styles (`speech`/`thought`/`shout`/`whisper`/`caption`/`narrator`) with typewriter/word-fade reveal and optional organic spline body.
- `ComicFrame` — outer slide chrome (series/slide-type top bar, progress dots + caption bottom bar).
- `PanelLayout` — CSS-grid router over 6 layouts (`single`/`split-h`/`split-v`/`trio`/`quad`/`feature`).
- `StickerWrapper` — applies "Paper Mario" sticker filter + deterministic tilt.
- `SwapEffect` / `SfxNode` — SVG variant-swap effects (smoke/star/sparkle/rings) and impact-text overlay.
- `ComicCover` (`ComicCoverProps`) — full-canvas cover composition, 3 aspect ratios.
- `OutroSlide` (`OutroSlideProps`) — credits/sponsor slide, 3 aspect ratios.
- `BubbleRenderer` (`BubbleRendererProps`) / `CharacterRenderer` (`CharacterRendererProps`) — "Phase 3" pipeline-agnostic kernels taking fully-resolved props.

Pure helpers:
- `resolveAsset(id, variant): string`, `resolveCharacterAsset(id, variant, facing): CharacterAssetResolution`, `resolveVideoAsset(id, variant): string`, `checkAssetExists(variant): boolean` — character asset lookups.
- `H_STYLE`, `isTop(pos)`, `positionRow(pos)`, `characterSizePx(size, panelH, panelW?)`, `resolveCharacterAnchorPx(position, size, w, h, aspectRatio): {x,y}` — character placement/sizing.
- Kinematics: `computeEntranceKinematics`, `applyExitKinematics`, `applyIdleAnimation`, `resolveActiveVariantForFrame`, `entranceForPosition`, `exitForPosition`, `computeDestinationOffset`, `ensureActionsLoaded(dir)` (async), `getCurrentWord`.
- `collectMusicCredits(episode: CompiledEpisode): string[]` — de-duped music attributions.
- `seedRotation(seed, maxDeg=1.0): number` — deterministic tilt.
- `buildCoverInput(source: CoverInputSource): CoverInput` — cover-input constructor with variant resolution.
- `resolveOutroConfig(overrides?): OutroConfig`, `DEFAULT_OUTRO_CONFIG`.

Types/vocabulary: `SceneVariant`, `LivingBgVariant`, `BubbleType`, `CoverInput`, `CoverInputSource`, `VariantResolverInput`, `Pillar`, `PaletteName`, `CharacterId` (re-exported), `SlideType`, `PanelLayoutKind`, `Kinematics`, `WordTimingEntry`, `ManifestNode`, `SlideAudioManifest`, `DestinationOffset(Args)`, `OutroConfig`, `Sponsor`, `AspectRatio`.

Tokens/constants: `FPS`, `DIMENSIONS`, `PANEL_BORDER`, `PANEL_GAP`, `STICKER_FILTER`, `STICKER_FILTER_SOFT`, `STILL_FRAME`.

NOT re-exported through the barrel (internal-only): the organic-geometry module (`boxOrganicPath`, `estimateContentWidth`, `organicSplineFor`, `BR_SEED_BASE`, `resolveDownTail`, etc.) and `OrganicBubbleBody` — used only by `SpeechBubble`.

## 4. Dependencies
Internal (workspace) packages imported in source:
- `@sa/dynamics` — `createRng`, `createBezierCurve`, `bezierToSVGPath`, `splitSeed`, `Point`, `PaletteName` (seeded RNG + bezier path build for bubble geometry). *(Only declared dep in package.json.)*
- `@sa/motion` — easing/interp helpers (`easeOutCubic`, `easeOutSpringAnticipate`, `interpolateEased`, `lerpClamp`, `easeOutBack`, `easeOutElastic`, `lerp`, `remap`).
- `@sa/core` — `composeScene`, `floorTreatment`, `Z`, `CharacterBand`, `floorLine`, `midLine`, `BubblePlacement`, `SwapEffectKind`, walk/spring/blink/variant/lip-sync math.
- `@sa/brand` (`/colors`, `/fonts`) — palette + font tokens (re-exported via `tokens.ts`).
- `@sa/render-remotion` — `Remotion{Mator,Rod,Quackster}`, `Static{Starburst,AtomicOrbital,NoiseOverlay}`, `renderElement`, `W`, variant converters.
- `@sa/atmospherics/adapters/remotion` — living-background primitives + `renderLivingBackground`, `isLivingBackground`, `LivingBackgroundVariant`.
- `@sa/assets/characters/*` — `MATOR_ASSETS`, `QUACKSTER_ASSETS`, `PROFROD_ASSETS`, `ROD_ASSETS`, `resolveFacing`, `Facing`.
- `@sa/studio/actions`, `@sa/studio/actions/loader` (dynamic import), `@sa/studio/character` — action defs + `CharacterDefinition`.
- `@sa/episode-ir`, `@sa/episode-ir/constants` — `CompiledEpisode`, `CharacterId`.

Notable external packages:
- `react` / `react-dom` — declared as `peerDependencies`.
- `remotion` — `AbsoluteFill` imported in `ComicCover.tsx`; **not declared** in package.json (nor peer).
- `vitest` `^3.2.4` — devDependency (test runner).

Declared-but-unused: none (the single declared dep `@sa/dynamics` is used). Inverse problem instead — many imports are undeclared in package.json (see CARD risks); `characterKinematics.ts` comments note these "resolve via workspace symlinks in node_modules."

## 5. Internal structure
- `index.ts` — barrel re-export (see §3 for what is/ isn't surfaced).
- `tokens.ts` — re-exports brand colors/fonts; defines `DIMENSIONS`, sticker filters, panel/render constants; **also** defines its own `SlideType`, `PanelLayoutType`, `slideDefaultBackground`, `SLIDE_DURATION_*`.
- `rendering-types.ts` — schema-free type unions + `CoverInput`/`CoverInputSource` + `buildCoverInput`.
- `NarrativeStage.tsx` — background layer engine; `SKY_GRADIENTS`, `HORIZON_STYLE`, `PerspectiveFloor`, `CardstockTexture`.
- `SpeechBubble.tsx` — 6 bubble sub-components + tail geometry helpers + markdown inline formatter.
- `organicBubbleGeometry.ts` — pure, React-free spline math (height/width estimators, tail resolver, smooth/spiky path builders, enclosure repair).
- `organicBubbleBody.tsx` — React SVG wrapper over the geometry.
- `organicBubbleBody.test.ts` — the only test file (geometry determinism/enclosure/calibration).
- `ComicCover.tsx`, `OutroSlide.tsx` — full-canvas compositions, 3 layouts each (`Layout916`/`Layout4x5`/`Layout1x1`).
- `ComicFrame.tsx`, `PanelLayout.tsx` — frame chrome and panel grid.
- `BubbleRenderer.tsx`, `CharacterRenderer.tsx` — Phase-3 pipeline-agnostic kernels.
- `SwapEffect.tsx`, `SfxNode.tsx`, `StickerWrapper.tsx`, `stickerUtils.ts` — effects, overlay, sticker treatment.
- `characterKinematics.ts` — motion/variant/lip-sync math + action cache.
- `characterLayout.ts` — position/size/anchor math.
- `assetRegistry.ts` — asset/video URL lookups (incl. generated `phase-df-01-facing-resolver` block).
- `musicCredits.ts` — credit collection from a compiled episode.
- `outroConfig.ts` — `OutroConfig`, `Sponsor`, `DEFAULT_OUTRO_CONFIG`.

## 6. State & maturity
- Purity: mixed.
  - Filesystem (indirect): `ensureActionsLoaded(dir)` in `characterKinematics.ts` does `await import("@sa/studio/actions/loader")` then `loadActionDefinitions(dir)`; comments state the loader reads YAML "with node:fs/node:path". The path enters as a parameter (`dir`), but the FS read is performed by the imported loader, not injected.
  - Mutable process state: `_actionCache: Map | null` module-global in `characterKinematics.ts`, populated by `ensureActionsLoaded`, read by `cachedActions()` (throws if unloaded).
  - Randomness: seeded only — `createRng(seed)` in `organicBubbleGeometry.ts` (throws if `seed` undefined); `dsin()` hash in `SwapEffect.tsx`; LCG hash in `stickerUtils.ts` (explicitly "no `Math.random()`").
  - React components are pure render functions (no `useState`/`useEffect`/`useRef` observed).
- Determinism: no `Math.random`, no `Date.now`/`new Date`, no network observed. Bubble geometry is determinism-tested in `organicBubbleBody.test.ts` (byte-identical path goldens, seed-required guard, glyph-advance calibration within 2.5px). Other modules are not snapshot-tested here.
- Solid / production-looking: bubble geometry (tested), tokens, type unions, layout/kinematics math — all heavily commented and self-consistent.
- Stubbed / placeholder / WIP: `build` script is a no-op echo ("no build step (source-first pattern)"). `cloud` edge style declared in `EdgeStyle` but comments say only `smooth`/`spiky` ship ("(V-a) ships 'smooth'; spiky/cloud land in their own cuts").
- Dead / suspicious / duplicated:
  - `SlideType` defined twice (`tokens.ts` and `rendering-types.ts`); panel-layout union defined twice (`PanelLayoutType` in `tokens.ts`, `PanelLayoutKind` in `rendering-types.ts`); barrel surfaces only the `rendering-types.ts` ones.
  - Character-id naming inconsistency: image `ASSETS` keys are `mator`/`quackster`/`profrod`; video `VIDEO_ASSETS` key is `rod`; `ComicCover` switches on `mator`/`profrod`/`quackster`.
  - `remotion` imported but undeclared (see §4).
- Notable TODO/FIXME/HACK: none labeled as such. Many "FROZEN"/"do not edit" and "PHASE 6 FIX" / "GUARDRAIL" / "KNOWN BOUNDARY" comments instead (e.g. `BR_SEED_BASE` "FROZEN — changing this re-seeds every bubble spline"; glyph table "MUST BE RE-MEASURED" if the font changes).

## 7. Hardcoded facts, versions & contracts
Brand/content facts (DEFINED HERE unless noted):
- Pillar→accent (`ComicCover.tsx PILLAR_ACCENTS`): architecture→primary, operator-diary→secondary, stack-tools→accent, business-case→terracotta, community→primaryLight, metrics→navy (color values IMPORTED from `@sa/brand`).
- Pillar→backdrop (`PILLAR_PRIMITIVE`): architecture→`diamond-wave-lattice`, operator-diary→`drift-field`, stack-tools→`orbital-cluster`, business-case→`gradient-atmosphere`, community→`infinity-dance`, metrics→`starfield`.
- Slide-type accents (`ComicFrame.tsx`): hook→primary, intro→secondary, explainer→secondary, cta→accent.
- Slide-type labels (`ComicFrame.tsx SLIDE_TYPE_LABELS`): hook="THE PROBLEM", intro="THE SOLUTION", explainer="THE DETAILS", cta="YOUR MOVE".
- Default backgrounds (`tokens.ts slideDefaultBackground`): hook→office, intro→lab, explainer→lab, cta→void.
- Chrome heights: `CHROME_HEIGHT_TOP=48`, `CHROME_HEIGHT_BOTTOM=40`.
- Dimensions (`tokens.ts DIMENSIONS`): 1x1=1080×1080, 9x16=1080×1920, 4x5=1080×1350.
- Panel/render: `PANEL_GAP=6`, `PANEL_BORDER=3`, `FPS=30`, `SLIDE_DURATION_BASE=90`, `STILL_FRAME=90`, `VIDEO_SLIDE_DURATION=150`.
- Sticker filters: `STICKER_FILTER` = 5× `drop-shadow(0 0 3px white)` + `drop-shadow(10px 12px 0px rgba(0,0,0,0.20))`; `STICKER_FILTER_SOFT` = 3× `drop-shadow(0 0 2px white)` + `drop-shadow(4px 5px 0px rgba(0,0,0,0.12))`.
- `SwapEffect.tsx BRAND_PRIMARY = "hsl(24, 85%, 55%)"` ("atomic orange — matches tokens.ts").
- Bubble geometry magic-numbers (`organicBubbleGeometry.ts`): `BR_SEED_BASE = 0x5b0bb1e` (FROZEN seed); `CHAR_W_RATIO=0.52`; `LINE_HEIGHT=1.35`; `PAD_Y=24`; `GLYPH_ADVANCE_REF_FONT_SIZE=18` + per-glyph `GLYPH_ADVANCES` table (Space Grotesk 600); `TAIL_W=20`, `TAIL_H=46`, `CORNER_INSET=18`; `SPIKY_SPIKES=13`, `SPIKY_SPIKE_LEN=22`, `SPIKY_VALLEY_MARGIN=8`, `SPIKY_TAIL_DROP=58`.
- Sizing (`characterLayout.ts`): `SIZE_RATIO {sm:0.38, md:0.52, lg:0.68}`, `SIZE_MIN=140`, `SIZE_MAX=600`, `WIDTH_FRACTION {sm:0.25, md:0.31, lg:0.4}`.
- Kinematics (`characterKinematics.ts`): `COILING_SCALE_AMP=0.015`, `COILING_BOB_PX=1.5`, `COILING_BOB_WINDOW_SEC=0.15`, `DESTINATION_DURATION_MS=400`, `WALK_BOB_PX=14`, `WALK_BOB_STEPS=2`, `WALK_SWAY_DEG=2.5`.
- Vocabulary unions (`rendering-types.ts`): `Pillar` = architecture / operator-diary / stack-tools / business-case / community / metrics; `PaletteName` = atomic / solar_radiance / blueprint / midcentury / lounge; `SlideType` = hook / intro / explainer / cta; `PanelLayoutKind` = single / split-h / split-v / trio / quad / feature; `BubbleType` (6); `SceneVariant`/`LivingBgVariant` (incl. `weather-field`).

User-facing copy/strings:
- `OutroSlide.tsx`: BRAND_NAME="Sovereign Agents", FOLLOW_TEXT="Follow", MADE_POSSIBLE_BY="Made possible by", JOURNEY_CTA="Follow the journey", "Premium sponsor slot", "Music".
- `outroConfig.ts DEFAULT_OUTRO_CONFIG`: handle="@profrodai"; platforms ["YouTube","Instagram","TikTok","LinkedIn"]; website="sovereignagents.co"; sponsorEmail="partners@sovereignagents.co"; episodeLabel="Season 1"; techPartners Nebius (GPU Infrastructure, nebius.com), Rime (Voice Synthesis, rime.ai), Speechmatics (Speech Recognition, speechmatics.com); social URLs `youtube.com/@profrodai`, `instagram.com/profrodai`, `tiktok.com/@profrodai`, `linkedin.com/in/profrodai`; `stingFrame=65`.
- Character ids referenced: `mator`, `profrod`/`rod`, `quackster`.

Versions / schema identifiers:
- `pkg version 0.1.0` (DEFINED HERE, package.json). `vitest ^3.2.4` (devDep). No internal SCHEMA_VERSION / spec identifier defined here.

Path/filename contracts:
- Video assets (`assetRegistry.ts deriveVideoPath`): `media/recordings/${id}/${variant}.mp4` (publicDir-relative; comment: served by `staticFile()`).
- Asset fallback key: `"default"` (used by `resolveAsset`/`resolveVideoAsset`).
- Variant-key convention checked in `checkAssetExists`: `${charId}-${key}` and probes like `${id}-mouth-wide`, `${id}-listening`, `${id}-blink` in `characterKinematics.ts`.
- package.json `exports`: `"."`, `"./StickerWrapper"`, `"./*"` (consumers may import any src file by subpath).

## 8. Local glossary
- "Schema-free / pipeline-agnostic": components take fully-resolved props; no Zod-schema or frame-vs-ms timing logic inside (the "Phase 3 kernel" claim).
- "Adapter": external code (not in this package) that resolves per-frame values before calling `BubbleRenderer`/`CharacterRenderer`.
- "Living Background": procedural dynamical-systems backdrop (e.g. `starfield`, `drift-field`), rendered via `@sa/atmospherics`.
- "World-prop variant": SVG-prop scene on a perspective floor (e.g. `lab`, `office`).
- "Sticker / Paper Mario treatment": white-outline + hard-shadow + slight tilt CSS filter applied to characters/props.
- "Organic bubble / box-organic": a seeded spline that encloses the text box with wavy ("smooth") or "spiky" edges, replacing the CSS rounded-rect.
- "Tail": the pointer from a bubble toward its speaker; "down/up/side" variants; in organic mode it joins the spline as one contour.
- "Enclosure repair / reflow": iterative 1.06× scaling of spline control points until all box corners/targets sit inside the path.
- "DVM kinematics": the entrance/exit/idle/lip-sync character motion math in `characterKinematics.ts` (DVM expansion not defined here).
- "Pillar": content category (architecture, metrics, …) driving cover accent + backdrop.
- "Phase 1/2/3", "SOW", "phase-br-*", "phase-wp-*", "phase-df-01", "Rev N/O/V": references to a consolidation Statement of Work and its cuts — documents not present in this package.

## 9. Unknowns / not visible from here
- Which packages consume this one (package.json description names `@sa/animated-comic`, but that consumer is not in this package).
- Shapes/behavior of all imported `@sa/*` packages (`@sa/dynamics`, `@sa/core`, `@sa/motion`, `@sa/brand`, `@sa/render-remotion`, `@sa/atmospherics`, `@sa/assets`, `@sa/studio`, `@sa/episode-ir`) — only the imported identifiers are observable, not their implementations.
- Exact color hex values behind `colors.primary`/`secondary`/`accent`/`terracotta`/`navy`/etc. (IMPORTED from `@sa/brand`).
- Why `package.json` declares only `@sa/dynamics` while many other workspace deps and `remotion` are imported — resolution is asserted by comments to happen "via workspace symlinks" but the workspace config is not in this package.
- The "SOW" / Rev / phase documents referenced throughout the comments.
- Whether `cloud` edge style and the duplicated `SlideType`/panel-layout unions are intentionally retained or leftover.
- Runtime data this package reads indirectly (YAML action definitions loaded by `@sa/studio/actions/loader` from a caller-supplied `dir`).
- The `DVM` acronym’s expansion.



<!-- ============================================================ -->
<!-- FILE: README-comic-slides.md -->
<!-- ============================================================ -->

# @sa/comic-slides — Package Summary

## CARD
- Package: `@sa/comic-slides` · Path: `packages/comic-slides`
- Kind: library (Remotion composition library) + cli (Node `.mjs` render scripts)
- Size: ~2,400 lines / 23 source files (18 `.ts`/`.tsx`, 5 `.mjs`) · Tests: no · Golden/snapshot fixtures: no
- Maturity (one word): mixed
- Purity: mixed — pure frame-driven React components vs. effectful `.mjs` render/orchestration scripts (fs, child_process, ffprobe) and `root.tsx` manifest `fetch`.
- Defines brand/content facts here? yes — Zod content-vocab enums + hardcoded `mator` variant list + animation magic numbers
- Most load-bearing thing it provides: `getCompositions()` + `ProtocolDataSchema` — turns slide-format protocol data into the Remotion composition tree (slides / full video / cover stills).
- Top risks / smells:
  - `src/index.ts` (the declared `main`/`types`) is an empty file — importing `@sa/comic-slides` yields nothing.
  - Workspace deps `@sa/core`, `@sa/brand`, `@sa/render-remotion`, `@sa/voice` are imported but NOT declared in `package.json`; resolved only via `remotion.config.ts`/`tsconfig.json` aliases.
  - Stale `packages/animated-comic/...` headers + split naming: media-manifest path uses literal `animated-comic-`, render cache uses `comic-slides`.

## 1. One line
A Remotion-based library plus Node CLI scripts that validate "protocol" content (Zod), build per-slide / full-video / cover Remotion compositions from it, and render them to MP4/PNG, with a non-Remotion `StaticComicSlide`/`WebComicCarousel` path for web.

## 2. What it is
This package renders animated "comic" episodes. A *protocol* is one episode (frontmatter-defined, validated by the Zod schemas here) containing 1–8 *slides*; each slide has a panel-grid *layout* and *panels*; each panel has *characters*, *dialogue* bubbles, an optional *background*, and SFX. React components map that data to Remotion `Composition`s; companion `.mjs` scripts extract a protocol from `content-collections`, run preflight checks, render video/stills, and emit a JSON diagnostics report. A parallel zero-Remotion path (`StaticComicSlide`, `WebComicCarousel`) renders the same slide data as static React for a website. Animation timing and an optional audio *manifest* (`cleanText`, `wordTimings`, `audioFile` per dialogue node) drive playback.

## 3. Public surface — what it exposes / what it can do
Note: `package.json` `main`/`types` point at `src/index.ts`, which is **empty** — nothing is re-exported through the barrel. Items below are reachable only by deep-path import; the studio uses `src/root.tsx`.

Schemas & content contract (`src/schemas/index.ts`):
- `ProtocolDataSchema` / `ProtocolData` — root episode schema (id, slug, title, pillar, characters, optional `slides`, `cta`, `coverPoses`, `coverBackground`, etc.).
- `SlideDataSchema`/`SlideData`, `PanelDataSchema`/`PanelData`, `DialogueSchema`/`Dialogue`, `CharacterRefSchema`/`CharacterRef`, `PanelBackgroundSchema`, `ParticleDeclarationSchema`, `ProtocolCtaSchema`, `ProtocolCoverBackgroundSchema`.
- `ComicSlidePropsSchema`/`ComicSlideProps`, `ComicFullPropsSchema`/`ComicFullProps`.
- Vocabulary enums + inferred types: `CharacterIdSchema`, `CharacterPositionSchema`, `CharacterSizeSchema`, `EntranceSchema`, `ExitSchema`, `BubbleTypeSchema`, `PanelLayoutSchema`, `LivingBackgroundVariantSchema`, `BackgroundVariantSchema`, `PaletteNameSchema`, `SlideTypeSchema`, `PillarSchema`, `CameraMoveSchema`, `SfxTrackSchema`, `BgmTrackSchema`, `ParticlePresetSchema`, `DialogueAnchorSchema`, `VariantCueSchema`.

Composition registry (`src/registry.ts`):
- `getCompositions(protocols: ProtocolData[]): CompositionDef[]` — filters to slide-format protocols (`Array.isArray(p.slides)`) and emits slide/full/thumbnail comp defs across ratios.
- `slideDuration(slide: SlideData): number`, `fullVideoDuration(protocol: SlideProtocol): number`.
- Types: `CompositionDef`, `CompositionKind` (`"slide" | "full" | "thumbnail"`), `SlideProtocol`.
- Re-exports ID helpers from `@sa/comic-ids`: `toPascal`, `slideCompositionId`, `fullCompositionId`, `thumbnailCompositionId`.

Remotion components:
- `ComicSlide({protocol, slideIndex, aspectRatio, suppressFade, staticMode}): React.ReactElement` (`compositions/ComicSlide.tsx`) — single slide + per-dialogue `SafeAudio` sequences.
- `ComicFull` (`compositions/ComicFull.tsx`) — all slides cross-dissolved + optional outro.
- `RemotionComicRoot` / `registerRoot(...)` (`src/root.tsx`) — studio root; registers slide/full/thumbnail comps with `calculateMetadata` that fetches the audio manifest.

Web (zero-Remotion):
- `StaticComicSlide` (`compositions/StaticComicSlide.tsx`) — settled-state static render (`frame = STILL_FRAME`, `fps = 30`).
- `WebComicCarousel` (`web/WebComicCarousel.tsx`) — scroll-snap swipeable carousel with keyboard nav + progress dots.

Internal renderer pieces (adapters delegating to `@sa/comic-primitives` kernels):
- `ComicSlideCore` (Remotion-free orchestrator), `PanelCore` (3-layer panel), `CharacterAdapter`, `BubbleAdapter`, `ComicSpeechBubble`.

Helpers (`compositions/helpers/*`, re-exported via `helpers/index.ts`):
- `computeBubbleHideFrame(...)`, `BUBBLE_FADEOUT_F = 8`; `panelH/panelW/baseFontPx`, `LayoutName`; `resolveWordTimingsForPanel(...)`; `computeComicFullDuration(...)`; `dimensionsFor(ar)`.

CLI (via npm scripts → `tsx`):
- `render` → `src/render/render.mjs` (full MP4 per ratio), `still` → `src/render/still.mjs` (per-slide PNG or `--thumbnail` cover). Support scripts: `extract-protocol.mjs`, `preflight.mjs`, `produce-report.mjs`, `paths.mjs`.

## 4. Dependencies
Internal (workspace) — declared in `package.json`:
- `@sa/comic-primitives` — render kernels/components: `BubbleRenderer`, `CharacterRenderer`, `NarrativeStage`, `SfxNode`, `SpeechBubble`, `ComicCover`, `OutroSlide`, `ComicFrame`, `PanelLayout`, `buildCoverInput`, `STILL_FRAME`, `FPS`, `DIMENSIONS`, `PANEL_GAP`, layout/asset helpers, and types (`SlideAudioManifest`, `WordTimingEntry`, `AspectRatio`, `CoverInput`, `OutroConfig`).
- `@sa/comic-ids` — composition-ID functions (`toPascal`, `slideCompositionId`, `fullCompositionId`, `thumbnailCompositionId`).
- `@sa/render-cli` — CLI plumbing for `.mjs` scripts (`arg`, `flag`, `runJobs`, `stagePropsFile`, `makePaths`, `packageRootFromRenderScript`).
- `@sa/motion` — `lerpClamp`, `analyticalSpring`.
- `@sa/episode-ir` — `CHARACTER_IDS` from `@sa/episode-ir/constants` (only observed use).
- `@sa/episode-compiler` — **no observable import** in this package's files.

Internal — imported but NOT declared in `package.json` (resolved via aliases in `remotion.config.ts` + `tsconfig.json`):
- `@sa/core` — timing/placement/animation math (`computeSlideDuration`, `computePanelTimings`, `placeBubble`, `charRectInPanel`, `hashSeed`, `floorLine`, `smearScale`, `getSwapEffect`, `stutterRevealProgress`, `ENTRANCE_DURATION_F`, `EXIT_DURATION_F`, `SLIDE_FADE_F`, types `PanelTiming`/`Rect`/`BubblePlacement`/`TailDir`/`SwapEffectKind`).
- `@sa/brand` — `colors`, `fonts`.
- `@sa/render-remotion` — `SafeAudio`; its variant guards (`profrodVariantGuard.ts`, `quacksterVariantGuard.ts`) read via subprocess in `.mjs` scripts.
- `@sa/voice` — `useAudioSync`, `AudioNode`, `EpisodeManifest` (alias resolves `@sa/voice` → `../audio/src`).

Notable external:
- `remotion` ^4.0.0 / `@remotion/cli` ^4.0.0 — composition + render engine.
- `zod` 4.3.6 — schema validation.
- `@svgr/webpack` ^8.1.0 + `file-loader` ^6.2.0 — SVG handling in `remotion.config.ts`.
- `react` / `react-dom` ^19 (peer), `tsx` ^4 (runs `.mjs` scripts), `typescript` ^5.8.3.

Declared-but-unused:
- `framer-motion` ^12.26.2 — no observable import anywhere in the package.
- `@sa/episode-compiler` — declared dep, no observable import (only aliased in config).
- `ffprobe` / `ffmpeg` — invoked by `produce-report.mjs` but expected on `PATH` (not a package dep).

(Which packages consume `@sa/comic-slides` is not visible from here — see §9.)

## 5. Internal structure
- `package.json` — name `@sa/comic-slides`, scripts (`dev`/`comps`/`still`/`render`/`typecheck`/`lint*`/`test`=echo no-tests).
- `remotion.config.ts` — webpack: `node:*` externals, `@sa/*` source aliases, SVG loader chain; `setVideoImageFormat("png")`, `setPublicDir(../assets/public)`.
- `tsconfig.json` — `react-jsx`, path aliases for ~17 `@sa/*` packages + `content-collections`.
- `src/index.ts` — **empty** barrel.
- `src/root.tsx` — Remotion studio root; loads `content-collections` via `require`, fetches manifest, registers comps.
- `src/registry.ts` — `getCompositions()` + duration helpers; re-exports ID helpers.
- `src/schemas/index.ts` — all Zod content schemas/enums (the content contract).
- `src/compositions/ComicSlide.tsx`, `ComicFull.tsx` — top-level Remotion components.
- `src/compositions/ComicSlideCore.tsx` — Remotion-free slide orchestrator (frame as prop).
- `src/compositions/PanelCore.tsx` — 3-layer panel: L1 Ken-Burns scene+characters, L2 stable dialogue, L3 caption badge.
- `src/compositions/CharacterAdapter.tsx`, `BubbleAdapter.tsx` — Phase-3 adapters delegating to `@sa/comic-primitives` kernels.
- `src/compositions/ComicSpeechBubble.tsx` — audio-synced bubble (`useAudioSync`); note `onSpeakingChange` "now correctly forwarded" (a fixed regression).
- `src/compositions/StaticComicSlide.tsx`, `compositionUtils.ts` — web/static path.
- `src/compositions/helpers/{bubbleLogic,layout,wordTimings,comicFullDuration,index}.ts` — bubble replacement timing, panel-grid math, word-timing extraction, full-video duration.
- `src/web/WebComicCarousel.tsx` — website carousel.
- `src/render/{extract-protocol,paths,preflight,produce-report,render,still}.mjs` — Node CLI pipeline.

## 6. State & maturity
- Purity: **mixed.**
  - Pure: React/Remotion components (`ComicSlide`, `ComicFull`, `ComicSlideCore`, `PanelCore`, adapters, `StaticComicSlide`, `WebComicCarousel`) are deterministic given props; frame enters via Remotion hooks (`ComicSlide.tsx`) or static values (`StaticComicSlide.tsx`, `staticMode` forces `frame = 99999`).
  - Effectful (effects imported and called directly, not injected):
    - Filesystem: `extract-protocol.mjs`, `produce-report.mjs`, `render.mjs`, `still.mjs`, `preflight.mjs`, `paths.mjs` (`fs.*`).
    - Child-process: `render.mjs`/`still.mjs` (`execFileSync` of `extract-protocol.mjs`), `preflight.mjs`/`produce-report.mjs` (`spawnSync` `npx tsx`, plus `ffprobe`).
    - Network: `root.tsx` `fetchManifest` (`fetch` of `master-manifest.json`).
    - Env/process: `SA_MEDIA_ROOT` (`paths.mjs`, `produce-report.mjs`); `process.argv`/`process.exit` across `.mjs`.
    - Clock: `produce-report.mjs` `new Date().toISOString()` (report metadata only).
- Determinism: no `Math.random` observed; scene seeding via `hashSeed(slideIndex, panelIndex)` (deterministic, from `@sa/core`). `new Date()` only in the diagnostics report; `fetch` only in `root.tsx` metadata. No golden/snapshot/determinism tests exist (no tests at all).
- Solid / production-looking: schemas, `registry.ts`, the adapter/kernel split, and the `.mjs` render pipeline are fully fleshed out with extensive doc comments and error handling.
- Stubbed / placeholder / WIP: `src/index.ts` is empty; `ComicSpeechBubble`'s `currentWord` is captured but unused (`currentWord: _currentWord`, "reserved for future per-word highlight"); `test` script is `echo "@sa/comic-slides: no tests"`.
- Dead / suspicious / duplicated:
  - `WORLD_PROP_VARIANTS` / `LIVING_BG_VARIANTS` sets and the `mator` variant list are duplicated between `preflight.mjs` and `produce-report.mjs`.
  - `still.mjs` imports `slideCompositionId`/`thumbnailCompositionId` from `../registry.ts`, whereas `render.mjs` imports `fullCompositionId` from `@sa/comic-ids` directly; `render.mjs`'s own comment warns that `registry.ts` "transitively imports React/Remotion + .svg assets, which breaks tsx with ERR_UNKNOWN_FILE_EXTENSION" — so `still.mjs`'s import path contradicts that guidance.
  - Enum drift: `LivingBackgroundVariantSchema` includes `"weather-field"`, but `BackgroundVariantSchema` and the `LIVING_BG_VARIANTS` sets in both `.mjs` scripts do not.
  - Stale headers: many `.mjs`/comment headers say `packages/animated-comic/...`; `paths.mjs` explicitly notes a "stale `packages/animated-comic/...` header from a copy."
- Notable TODO/FIXME/HACK comments: none observed (no literal TODO/FIXME/HACK strings). Several inline `[HOTFIX]`, `[PHASE 1]`, and `← was silently dropped` annotations exist instead.

## 7. Hardcoded facts, versions & contracts
Brand/content facts:
- Colors/fonts — IMPORTED from `@sa/brand`: `colors.background`, `colors.foreground`, `colors.foregroundMid`, `colors.foregroundDim`, `colors.primary`, `colors.panelBorder`, `colors.border`; `fonts.display`. (No hex literals are defined in this package.)
- Character roster — IMPORTED: `CHARACTER_IDS` from `@sa/episode-ir/constants`.
- Character/variant facts DEFINED HERE: `mator` variant list hardcoded in `preflight.mjs` + `produce-report.mjs`: `default, greeting, celebrating, confused, teaching, reading, searching, working, studying, watching, building, seedling, rocket, trophy, automation, lightning, chatting, analytics, prompting, integrating, scaling, support, sales, strategy`. (`profrod`/`quackster` variant lists are read at runtime from `@sa/render-remotion` guards, not defined here.)
- Background vocab DEFINED HERE (`schemas/index.ts`): world-prop `void, lab, office, outdoor, server-room, marketplace, factory, garden`; living-background `starfield, orbital-cluster, diamond-wave-lattice, boomerang-field, gradient-atmosphere, orbiting-satellites, infinity-dance, drift-field, marble-atmosphere` (+ `weather-field` in `LivingBackgroundVariantSchema` only).
- Palette names DEFINED HERE: `atomic, solar_radiance, blueprint, midcentury, lounge`.
- Other vocab DEFINED HERE: bubble types `speech/thought/shout/whisper/caption/narrator`; layouts `single/split-h/split-v/trio/quad/feature`; slide types `hook/intro/explainer/cta`; pillars `architecture/operator-diary/stack-tools/business-case/community/metrics`; cameras `push-in/pull-back/pan-right/pan-left/static`; SFX `data_blip/explosion/typewriter/pop`; BGM `ambient_data/retro_curious/tense_investigation`; particles `data-stream/dust-motes/sparks/bubbles`; sizes `sm/md/lg`; positions (legacy + 6-zone grid).
- Animation magic numbers DEFINED HERE: `DISSOLVE = 8`, `COVER_FRAMES = 30`, `OUTRO_DURATION_F = 120` (`ComicFull.tsx`, `comicFullDuration.ts`, inline in `root.tsx`); `BUBBLE_FADEOUT_F = 8`; entrance pop window `12` frames; replacement cursor blink `/8`; `CHROME_TOP = 48`, `CHROME_BOT = 40`; panel spring `{stiffness:120, damping:14, mass:0.8}`; Ken Burns `scale +0.02`, `translateX -6px`, start threshold `0.3`; panel opacity `0.45 + spring*0.55`; `WALK_TRAVEL = canvasWidth*0.42`; edge offsets `caption 0` / `narrator 4`; `baseFontPx = width*0.04*density` with density `{single:1.0, split-v:0.95, split-h:0.82, feature:0.82, trio:0.78, quad:0.72}`; `ComicSlideCore` font multiplier `single 1.05 else 0.9`; default `durationInFrames = 150`; `STILL_FRAME`/`FPS` IMPORTED from `@sa/comic-primitives`; static `fps = 30`.
- Schema bounds DEFINED HERE: slide `id` 1–8, panels 1–5; protocol `slides` 1–8; `id` regex `^\d{3,}$`; dialogue `text` 1–300; caption ≤80; sfxText ≤20; particles count 1–50.

User-facing copy/strings:
- `WebComicCarousel`: `"swipe →"` and `"{i+1} / {count} · swipe →"`; aria labels (`Slide N of M`, `Go to slide N`).
- `root.tsx` placeholder: `"No protocols found"`, "Run `npm run content:gen` then restart Remotion Studio."
- Console/diagnostic strings in `preflight.mjs`/`produce-report.mjs` (e.g. the "ghost rectangle" bug message for invalid `<img src="">`).

Versions / schema identifiers:
- Package version `0.0.0`; `zod` `4.3.6`; `remotion` `^4.0.0`; `react`/`react-dom` `^19`.
- `produce-report.mjs` report `schemaVersion: 3`.
- Comment references: content-collections `cc v3.2`; "Phase 1/2/3" of the "comic-primitives consolidation SOW".

Path/filename contracts (cross-package, must be honored elsewhere):
- Dialogue node id: `slide${slideId}-p${panelIndex}-d${dIndex}` (used by `ComicSlide`, `PanelCore`, `BubbleAdapter`, `wordTimings`).
- Audio manifest (read): `media/generated/animated-comic-${slug}/master-manifest.json` (`root.tsx`); `${SA_MEDIA_ROOT}/generated/animated-comic-${slug}/master-manifest.json` (`produce-report.mjs`). Note literal `animated-comic-` prefix despite the package being named `comic-slides`.
- Content source: `.content-collections/generated/index.js` (`require("content-collections")` / `.mjs` imports).
- Render cache: `${repoRoot}/.render-cache/comic-slides/${slug}.props.json` (`extract-protocol.mjs`).
- Output dir: `${SA_MEDIA_ROOT}/renders/comics/{slug}` else `${repoRoot}/renders/comics/{slug}` (`paths.mjs`, `outSubdir: "comics"`).
- Output filenames: `${slug}_Full_${ratio}_${suffix}.mp4` (`render.mjs`, suffix `high`/`social`, crf `1`/`18`); `${slug}_S${slide.id}_${ratio}.png` and `${slug}_Cover_${ratio}.png` (`still.mjs`).
- Composition IDs (from `@sa/comic-ids`): slide `{PascalSlug}-S{n}-{ar}`, full `{PascalSlug}-Full-{ar}`, cover `{PascalSlug}-Cover-{ar}`.
- Aspect ratios: `1x1`, `9x16`, `4x5` (registry `RATIOS`; `.mjs` `all` order is `1x1, 4x5, 9x16`).
- Referenced guard files: `packages/render-remotion/src/profrodVariantGuard.ts`, `quacksterVariantGuard.ts`.

## 8. Local glossary
- Protocol — one episode; root content object validated by `ProtocolDataSchema`.
- Slide — one carousel image/segment (1–8 per protocol); has a `layout` and `panels`.
- Panel — a sub-region within a slide's grid; holds characters, dialogue, background, SFX.
- Layout — panel-grid arrangement (`single/split-h/split-v/trio/quad/feature`).
- Adapter vs. Renderer/kernel — slide-pipeline component (`*Adapter` here) resolves per-frame values and delegates final JSX to a pipeline-agnostic kernel (`*Renderer`) in `@sa/comic-primitives`.
- World-prop background — static SVG scene-prop variant; Living background — procedural animated variant (from `@sa/dynamics`, per comments).
- Manifest / audio node — per-dialogue audio record keyed by node id, carrying `cleanText`, `durationSec`, `audioFile`, `wordTimings`.
- `cleanText` — LLM-cleaned dialogue text (director cues/tags stripped); used on-screen instead of raw `text`.
- Ken Burns — the slow zoom/drift applied only to a panel's scene layer (L1), not to text.
- Pipeline A / B — "A" = this slide-format pipeline; "B" / "episode pipeline" = moment-format protocols rendered via `episode-compiler`→IR→render (elsewhere). `getCompositions` skips moment-format protocols (those without `slides`).
- SOW / "Phase 1/2/3" — the comic-primitives consolidation work that renamed nodes to adapters and moved logic into kernels (per comments).
- Cover / thumbnail — the single-frame `ComicCover` composition (kind `"thumbnail"`).

## 9. Unknowns / not visible from here
- Who consumes `@sa/comic-slides` — not visible (and its `main` barrel is empty, so consumption is by deep path or via the Remotion studio root only).
- Shapes/implementations of imported packages: `@sa/comic-primitives` kernels, `@sa/core` math, `@sa/brand` color/font values (no hex defined here), `@sa/voice` manifest types, `@sa/render-cli` job runner, `@sa/comic-ids` ID formatting, `@sa/render-remotion` guards/`SafeAudio` — all imported, none defined here.
- The canonical `CHARACTER_IDS` list (in `@sa/episode-ir`), and the real `profrod`/`quackster` variant unions (read at runtime from guards).
- `content-collections` config/transform and the `animated-comic-*` manifest producer — referenced/required but not part of this package; the `master-manifest.json` schema is consumed, never defined here.
- Whether the `framer-motion` dependency and `@sa/episode-compiler` dependency are used by code not shown — within this package's files they appear unused.
- Whether the `"weather-field"` enum drift and the `still.mjs`→`registry.ts` import are intentional or latent bugs — observable as inconsistencies; impact not verifiable from here.
- Environment specifics: `SA_MEDIA_ROOT`, `ELEVENLABS_API_KEY` (referenced in messages), and the `make` targets (`content-gen`, `audio-generate`, `link-media`) referenced in comments live outside this package.



<!-- ============================================================ -->
<!-- FILE: README-content.md -->
<!-- ============================================================ -->

## CARD
- Package: `@sa/content` · Path: `packages/content` (within `sovereignagents-platform/`)
- Kind: library (re-export barrel)
- Size: ~2 source lines (1 effective re-export) / 1 source file (`src/index.ts`) · Tests: no · Golden/snapshot fixtures: no
- Maturity (one word): early
- Purity: pure — visible code is a static re-export with no effects; purity of the re-exported generated module is not visible from here
- Defines brand/content facts here? no — content lives in the (absent) generated collections, not in this package
- Most load-bearing thing it provides: a single workspace import location (barrel) for the generated content-collections index
- Top risks / smells:
  - Re-exports a build artifact (`../../../.content-collections/generated/index.js`) that is not present in this package; package resolves to nothing until that file is generated.
  - `package.json` declares no `dependencies`/`devDependencies` at all, despite relying on generated content tooling.
  - No tests — `test` script is a no-op `echo`.

## 1. One line
`@sa/content` is a workspace library whose single source file re-exports everything from the monorepo's generated content-collections index, giving the workspace one import location for that content.

## 2. What it is
A thin re-export "barrel" package. Its only source file, `src/index.ts`, runs `export * from` a generated file at the monorepo root (`.content-collections/generated/index.js`). "Content collections" here refers to whatever that generation step emits; the `tsconfig.json` maps the alias `content-collections` to `../../.content-collections/generated`. The package contains no content data, types, or logic of its own — it only surfaces what the generation step produces.

## 3. Public surface — what it exposes / what it can do
- Entry point: `exports["."].default` → `./src/index.ts` (`package.json`).
- `src/index.ts` re-exports all named exports of `../../../.content-collections/generated/index.js` via `export * from`. The concrete exported identifiers/types are NOT visible from this package — they live in that generated file, which is absent here.
- No functions, types, components, or constants are defined within this package.

## 4. Dependencies
- Internal (workspace) packages: none declared in `package.json`. It references the monorepo-root generated artifact `.content-collections/generated/index.js` by relative path (`src/index.ts`), but that is a generated directory, not a workspace package import.
- Notable external packages: none declared (`package.json` has no `dependencies` or `devDependencies` field). The `.content-collections/` directory name and the tsconfig alias `content-collections` are consistent with content-collections tooling, but no such package is a declared dependency here.
- Declared-but-unused: N/A — no dependencies are declared at all.
(Which packages consume `@sa/content` is not visible from here — see §9.)

## 5. Internal structure
- `package.json` — name `@sa/content`, version `0.0.0`, `private: true`, ESM (`"type": "module"`); exports map; `lint`/`lint:fix`/`lint:ci`/`typecheck` scripts; no-op `test`.
- `src/index.ts` — the single `export * from "../../../.content-collections/generated/index.js"` re-export, with a one-line explanatory comment.
- `tsconfig.json` — extends `../../tsconfig.base.json`; `baseUrl: "."`; path aliases `@/*` → `./src/*` and `content-collections` → `../../.content-collections/generated`; `include: ["src"]`.

## 6. State & maturity
- Purity: pure — no observed effects in `src/index.ts` (it is only a re-export; no filesystem, network, clock, randomness, or process effects). The effects/purity of the re-exported generated module are not visible from this package.
- Determinism: None observed in this package's own code (no `Math.random`, `Date.now`/`new Date`, or network). No injection points, and no golden/snapshot/determinism tests exist here.
- Solid / production-looking: `lint`, `lint:fix`, `lint:ci` (with `ESLINT_STRICT=1 ... --max-warnings=0`), and `typecheck` scripts are wired; the `exports` map and ESM config are well-formed.
- Stubbed / placeholder / WIP: `test` script is a no-op — `echo "@sa/content: no tests"` (`package.json`). Version is `0.0.0`.
- Dead / suspicious / duplicated: `src/index.ts` re-exports from `../../../.content-collections/generated/index.js`, a path not present within this package (a generated build artifact at the monorepo root); without that generation step the package exports nothing and the import does not resolve.
- Notable TODO/FIXME/HACK comments: None observed. (`src/index.ts` carries one non-flag comment: that the re-export exists "so every workspace imports from one place.")

## 7. Hardcoded facts, versions & contracts
- Brand/content facts: None defined here. (Any content facts live in the generated collections, which are not visible from this package.)
- User-facing copy/strings: None product-facing. Only build-time console text `@sa/content: no tests` in the `test` script (`package.json`) — DEFINED HERE.
- Versions: `version: "0.0.0"` (`package.json`) — DEFINED HERE. No schema/spec/version identifiers are defined or checked.
- Path/filename contracts:
  - `./src/index.ts` — package entry (`package.json` `exports["."].default`) — DEFINED HERE.
  - `../../../.content-collections/generated/index.js` — the generated index this package re-exports (`src/index.ts`); a build/cross-step contract another process must produce — REFERENCED (produced elsewhere).
  - `../../.content-collections/generated` — target of tsconfig alias `content-collections` (`tsconfig.json`) — alias DEFINED HERE, points outside the package.
  - `../../tsconfig.base.json` — base config this tsconfig extends (`tsconfig.json`) — REFERENCED (defined at monorepo root).

## 8. Local glossary
- "content collections" — the set of generated content modules emitted to `.content-collections/generated/` that this package re-exports; produced by a generation step not contained in this package.
- "barrel" — a module that re-exports other modules so consumers import from one place; here that module is `src/index.ts`.

## 9. Unknowns / not visible from here
- The actual exported identifiers, types, and content data — they live in `.content-collections/generated/index.js`, which is not present in this package.
- Which tool generates `.content-collections/generated`, and its configuration (likely at the monorepo root, not here).
- Which other workspace packages consume `@sa/content`.
- Whether the re-exported generated content is pure or effectful.
- The shape/version of the content-collections tooling (no dependency is declared in this package).
- The contents of `../../tsconfig.base.json`.



<!-- ============================================================ -->
<!-- FILE: README-core.md -->
<!-- ============================================================ -->

# @sa/core — Package Summary

> Intended location: `sovereignagents-platform/packages/core/DUCKTYPER-PACKAGE-SUMMARY.md`
> (do not overwrite any existing README)

## CARD
- Package: `@sa/core` · Path: `sovereignagents-platform/packages/core`
- Kind: library
- Size: ~3,000 lines / 12 source files (`src/`) · Tests: yes (10 `*.test.ts` + 1 script in `tests/`) · Golden/snapshot fixtures: yes (seed-pinned transcripts + caption/tail goldens)
- Maturity (one word): solid
- Purity: pure (library `src/`) — effects appear only in `tests/` (filesystem read in `zContract.test.ts`; `argv`/`console` in `print-scene-spec.ts`)
- Defines brand/content facts here? yes — colors, prop kinds, layout/timing magic numbers
- Most load-bearing thing it provides: deterministic, render-agnostic scene description (`composeScene`/`buildScene`) plus comic timing & bubble-placement math
- Top risks / smells:
  - `@sa/episode-ir` is imported (`src/types.ts`) but NOT declared in `package.json` dependencies (only `@sa/motion` is).
  - `zContract.test.ts` reads a sibling package's file (`../../comic-primitives/src/NarrativeStage.tsx`) — cross-package test coupling.
  - `lerp` is duplicated: a private local copy in `src/depthTransform.ts` vs. the `@sa/motion` one re-exported elsewhere; several magic numbers must be hand-synced to other packages.

## 1. One line
`@sa/core` is a dependency-light, source-first TypeScript library of pure functions that turn `(variant, seed, aspect)` and panel/dialogue data into deterministic scene descriptions, animation kinematics, speech-bubble placements, caption pages, and audio/animation timing — with zero React, Remotion, or DOM.

## 2. What it is
A pure "brain" package for an animated-comic / generative-video pipeline. It computes *what* a scene contains and *when* things happen, leaving *how* to draw it to render backends. "Scene" here is a list of placed background props (`PlacedProp[]`) produced by a seeded RNG; a "SceneSpec" is the published data contract a backend consumes; "living variants" are full-bleed procedural background fields whose prop overlay borrows a `"void"` pool. Many files carry phase tags (`phase-wp-01-z-contract`, `phase-wp-02-pure-core-extraction`, `phase-wp-03a/03b`, `phase-wp-04a-depth`, `T10-caption-paging`) describing the work-package that introduced them.

## 3. Public surface — what it exposes / what it can do
Barrel: `src/index.ts` re-exports the modules below.

Scene description (`src/sceneEngine.ts`, `src/sceneSpec.ts`)
- `composeScene(variant, seed, aspectRatio, characterBand?): SceneSpec` — the published render contract (props + slots + geometry + atmosphere/weather + z).
- `buildScene(variant, seed, aspectRatio="1x1", characterBand?): PlacedProp[]` — seeded generative prop placement.
- `hashSeed(a, b): number` — FNV-style seed combiner.
- `sceneAtmosphere(variant)`, `sceneWeather(variant)`, `floorTreatment(variant): FloorTreatment` — per-variant recipe lookups.
- Constants/flags: `PROP_CLASS`, `PROMOTION_ENABLED`, `PROMOTION_CURE`, `ATTENUATE_OPACITY`, `PROP_FOOTPRINT_W/H`; types `PropKind`, `PlacedProp`, `StageGeometry`, `SceneSpec`, `LIVING_VARIANTS`, `STAGE_GEOMETRY`.

Animation kinematics (`src/compositionMath.ts`)
- `springSettle`, `calculateCutoutWalk`, `shouldBlink`, `smearScale`, `evaluateAmbientMotion`, `evaluateCamera`, `evaluateParticles`.
- `resolveVariantAtProgress(progress, timeline, defaultV): VariantResolution` — variant-cue timeline resolution.
- Lip-sync: `getMouthShape` (legacy), `getMouthShapeAtTime`, `resolveLipSyncVariant`, `getSwapEffect`.
- Sampling helpers: `getEnergyCenters`, `attractorPos(rng,…)`, `dispersedX(rng,…)` (rng injected).
- Types: `MouthShape`, `SwapEffectKind`, `AmbientMotion`, `CameraMove`, `CameraState`, `ParticleConfig`, `Particle`, `ResolvedVariantCue`, `VariantResolution`.

Speech-bubble placement (`src/bubblePlacementUtils.ts`)
- `placeBubble(d, speakerRect, allCharRects, otherBubbleRects, panelW, panelH, baseFontSize, cell?): BubblePlacement` — candidate-scoring placement (orbit path) or cell-constrained path.
- `charRectInPanel`, `estimateBubbleSize`, `intersectionArea`, `outsideArea`; types `Rect`, `Vec2`, `TailDir`, `PlacementSlot`, `BubblePlacement`, `BubbleCell`.

Caption pagination (`src/captionPaging.ts`)
- `paginateCaption(text, words, {maxWords}): CaptionPage[]`, `activePageIndex`, `pageRevealFraction`, `longestPageText`; types `CaptionWord`, `CaptionPage`, `PaginateOptions`.

Depth model (`src/depthTransform.ts`)
- `depthTransform(d): DepthTransform`, `slotDepth(position)`, `propDepthFromY(y, svgH)`, `anchoredDepthFromScale(scale)`.

Character band (`src/characterBand.ts`)
- `canvasRectToViewBox(rect, variant, aspectRatio): Rect`, `bandContainsProp`, `repulseX`; type `CharacterBand`.

Layout (`src/narrativeUtils.ts`)
- `floorLine(aspectRatio): string`, `midLine(aspectRatio): string`.

Timing & audio timeline (`src/timingUtils.ts`)
- `computePanelTimings(panels, fps, slideId?, manifest?): PanelTiming[]`, `computeSlideDuration`, `computeTextFrames`, `computeGapFrames`.
- `extractSpeakingWindows`, `extractSpeakingWindowsMs`, `stutterRevealProgress`.
- `buildAudioTimeline(fps, totalDurationFrames, panelTimings, panels, config): BuiltAudioTimeline`.
- Frame constants (`CHARS_PER_SECOND`, `CHAR_ENTRANCE_F`, …) and types `BubbleTiming`, `PanelTiming`, `SpeakingWindow(Ms)`, `AudioTimelineEvent`, `BuiltAudioTimeline`, `BuildAudioTimelineConfig`.

Types & contracts (`src/types.ts`, `src/zContract.ts`)
- `CharacterRef`, `Dialogue`, `PanelData`, `BackgroundVariant`, `CharacterState`, audio enums `SfxTrack`/`BgmTrack`, etc.; `Z` z-order contract.

Deprecated back-compat: `easeOutCubic`, `easeOutElastic`, `lerp`, `remap` re-exported from `@sa/motion` (marked `@deprecated` in `src/index.ts`).

## 4. Dependencies
- Internal (workspace):
  - `@sa/motion` (declared, `"*"`) — easings `easeOutCubic`, `easeOutElastic`, `lerp`, `remap`, used in `src/compositionMath.ts` and re-exported by `src/index.ts`.
  - `@sa/episode-ir/constants` — `CharacterId` type, imported by `src/types.ts`. **Not declared in `package.json`** (used-but-undeclared).
- Notable external: `vitest` `^2.1.0` (devDependency) — the only external dependency; the library source imports no external runtime libraries.
- Declared-but-unused: none observed (`@sa/motion` is imported).

## 5. Internal structure
- `src/index.ts` — barrel; re-exports all modules + deprecated easings surface.
- `src/sceneEngine.ts` — largest file; seeded RNG (`makeRng`), `VARIANT_MAP`/`BUDGETS`/`VIEWPORT_H`, prop placement passes (anchored/suspended/orbital), promotion cure, `buildScene`.
- `src/sceneSpec.ts` — `SceneSpec` contract, `composeScene`, `LIVING_VARIANTS`, `STAGE_GEOMETRY`.
- `src/bubblePlacementUtils.ts` — geometry primitives, dimension optimisation, candidate generation/scoring, cell placement, `placeBubble`.
- `src/compositionMath.ts` — kinematics, lip-sync, camera, particles.
- `src/timingUtils.ts` — frame timing, panel narration cursor, audio-timeline builder.
- `src/depthTransform.ts` — Paper-Mario depth model (pure).
- `src/characterBand.ts` — canvas→viewBox transform, band intersection, repulsion.
- `src/captionPaging.ts` — caption pagination.
- `src/narrativeUtils.ts` — floor/mid line helpers.
- `src/types.ts` — renderer-agnostic types.
- `src/zContract.ts` — pinned `Z` z-order.
- `tests/` — vitest goldens + determinism + parity; `tests/print-scene-spec.ts` is a CLI script (deliberately not matching the `*.test.*` glob).
- `tsconfig.json` — extends `../../tsconfig.base.json`, `composite: true`, includes `src`+`tests`.

## 6. State & maturity
- Purity: pure (library `src/`) — no observed effects in source. Effects appear only in `tests/`: filesystem read via `readFileSync` in `tests/zContract.test.ts` (reads `../../comic-primitives/src/NarrativeStage.tsx`), and `process.argv`/`console.*` in `tests/print-scene-spec.ts`. Both are imported/called directly (not injected ports).
- Determinism: no `Math.random`, no `Date.now`/`new Date`, no network. Randomness is a seeded FNV-style PRNG (`makeRng` in `src/sceneEngine.ts`) or index-hashed jitter (`evaluateParticles` in `src/compositionMath.ts`); `attractorPos`/`dispersedX` take an injected `rng` function. Outputs are golden/determinism-tested: `tests/sceneEngine.determinism.test.ts` (`GOLDEN_03` seed `3051192893`), `tests/sceneSpec.parity.test.ts`, `tests/unit/captionPaging.test.ts`, `tests/unit/tailAim.913.test.ts`, `tests/unit/bubbleNotationClearance.913.test.ts`.
- Solid / production-looking: scene engine, scene spec, bubble placement, timing, depth, caption paging — all exported, typed, and test-covered.
- Stubbed / placeholder / WIP: `build` script is an echo only (`"@sa/core: no build step (source-first pattern)"`); package consumed directly from `./src/*.ts`. Many files carry phase tags noting deferred work (e.g. `characterBand.ts` "CARRIED but UNREAD in 03a"; `STAGE_GEOMETRY` consolidation "staged for WP-04a").
- Dead / suspicious / duplicated:
  - `lerp` duplicated — a private copy in `src/depthTransform.ts` and the `@sa/motion` version imported in `src/compositionMath.ts` / re-exported by `index.ts`.
  - Stale count: `tests/sceneSpec.parity.test.ts` titles a case "all nine living variants" but asserts `LIVING_VARIANTS.size` `.toBe(10)`; `LIVING_VARIANTS` and `BackgroundVariant` both list 10 living variants. Comments referencing "Phase 3" / "nine" appear stale.
  - `SIZE_FACTOR` and `TAIL_H` (in `bubblePlacementUtils.ts`) carry comments that they "must stay in sync" with `animated-comic`'s `ComicSlideCore.tsx` / `SpeechBubble.tsx` — comment-enforced coupling, not code-enforced.
- Notable TODO/FIXME/HACK: none observed (no `TODO`/`FIXME`/`HACK` markers present; extensive explanatory phase comments instead).

## 7. Hardcoded facts, versions & contracts
- Brand/content facts (all DEFINED HERE unless noted):
  - Colors: `"#E8621A"`, `"#D4A017"`, `"#3D9990"` (prop kind resolvers in `src/sceneEngine.ts`).
  - Character size factors: `SIZE_FACTOR = { sm: 0.3, md: 0.46, lg: 0.62 }` and `TAIL_H = 46` (`src/bubblePlacementUtils.ts`) — annotated as needing sync with other packages.
  - Layout: `floorLine` → `"28%"` for `9x16` else `"24%"`; `midLine` → `"50%"` (`src/narrativeUtils.ts`).
  - Depth: `NEAR_SCALE=1.0`, `FAR_SCALE=0.62`, `FAR_YOFFSET_PCT=14`, `Z_RANGE=100`, `FAR_BAND_FRAC=0.9`, `ANCHORED_SCALE_NEAR=1.18`, `ANCHORED_SCALE_FAR=0.64`, `ANCHORED_DEPTH_MAX=0.9` (`src/depthTransform.ts`); `ANCHORED_BAND_RISE=155`, `SVG_W=1080` (`src/sceneEngine.ts`).
  - Per-variant geometry: `VIEWPORT_H` / `getFloorY` base tables (e.g. outdoor 550/496, lab 500/455, void 440/390) (`src/sceneEngine.ts`); `STAGE_GEOMETRY` `{viewBoxH, bottomPct, heightPct}` per variant and `CANVAS` dims `1x1`=1080×1080, `9x16`=1080×1920, `4x5`=1080×1350 (`src/sceneSpec.ts`, `src/characterBand.ts`).
  - Z contract: `Z = { living: 0, background: 0, characters: 2, foreground: 3 }` (`src/zContract.ts`).
  - Promotion: `PROMOTION_ENABLED=true`, `PROMOTION_CURE="repulse"`, `ATTENUATE_OPACITY=0.55`, `PROP_FOOTPRINT_W=180`, `PROP_FOOTPRINT_H=90` (`src/sceneEngine.ts`).
  - Timing: `CHARS_PER_SECOND=45`, `CHAR_ENTRANCE_F=15`, `BUBBLE_DELAY_F=6`, `BUBBLE_POP_F=10`, `INTER_BUBBLE_GAP_F=8`, `PANEL_BREATHING_F=14`, `SLIDE_FADE_F=10`, `ENTRANCE_DURATION_F=18`, `EXIT_DURATION_F=18`, `MERGE_THRESHOLD_F=18`, `MOUTH_FLAP_HZ=4` (`src/timingUtils.ts`, `src/compositionMath.ts`).
  - Atmosphere: `CLASSIC_WALL_ATMOSPHERE = "gradient-atmosphere"`; `outdoor` weather `{ subvariant: "rain", opacity: 0.25 }` (`src/sceneEngine.ts`).
  - Prop/variant vocabularies: `PropKind` (~33 kinds, e.g. `AtomicTree`, `OrbitalCloud`, `ComputeStack`) and `BackgroundVariant` (8 classic + 10 living, e.g. `starfield`, `weather-field`) (`src/sceneEngine.ts`, `src/types.ts`). Character literals in tests: `"profrod"`, `"rod"`; `"mator"` in a comment.
- User-facing copy/strings: none of note (logic library). `getSwapEffect` matches regex tokens (`celebrat|triumph|excited|victori`, etc.) against variant names — internal, not displayed.
- Versions: package `version` `0.0.0` (`package.json`); `vitest` `^2.1.0`. No `SCHEMA_VERSION`/spec identifier defined. Phase/work-package tags (`phase-wp-01..04a`, `T10`) appear in comments as provenance, not version constants.
- Path/filename contracts (DEFINED HERE):
  - Typewriter SFX asset: `"audio/sfx/typewriter-loop.mp3"` (`src/timingUtils.ts`).
  - Audio node id pattern: `slide${slideId}-p${pIdx}-d${dIdx}`; lookup suffixes `-p${pIdx}-d${dIdx}` and `-p${pIdx}-sfxText` (`src/timingUtils.ts`).
  - `master-manifest.json` referenced in comments as the serialized timeline target (IMPORTED/external contract; not read here).

## 8. Local glossary
- SceneSpec — the data contract a render backend consumes: props, the background/foreground slot split, geometry, atmosphere/weather, and the `Z` order.
- PlacedProp — one positioned background prop (`kind`, `x/y`, `scale`, `opacity`, `zLayer`, kind-specific fields).
- Living variant — a full-bleed procedural background field; its prop overlay is remapped to the `"void"` pools.
- Character band — the on-stage actors' bounding rects expressed in the prop SVG's viewBox space; used to keep promoted props off faces.
- Promotion / cure — moving a suspended prop to the near (foreground) plane; the "cure" (`repulse` or `attenuate`) keeps it clear of the character band, applied as a pure post-draw step (zero RNG).
- Orbit path vs. cell path — `placeBubble`'s two placement modes: candidate scoring around a speaker vs. fitting inside a supplied free-box cell beside/above a panel.
- Tail-aim / `tailAnchorX` — the speaker head x slid into the placement so the bubble tail emerges under the speaker.
- Slot / depth (`d`) — a position bucket mapped to a latent depth `0` (near) … `1` (far) driving scale/yOffset/z.
- Speaking window — a `{startFrame,endFrame}` interval where a character speaks; adjacent ones within `MERGE_THRESHOLD_F` are merged.

## 9. Unknowns / not visible from here
- Which packages consume `@sa/core` — not visible (referenced sibling names `@sa/motion`, `@sa/episode-ir`, `comic-primitives`, `animated-comic`, `@sa/voice`, `@sa/atmospherics`, `content-collections` appear only in comments/imports).
- Shapes of imported packages: `@sa/motion`'s easing implementations and `@sa/episode-ir/constants`' `CharacterId` are referenced but their definitions are external.
- `comic-primitives/src/NarrativeStage.tsx` exists/contents — only asserted-against by `zContract.test.ts`; not present in this package.
- The actual `master-manifest.json` shape, `manifest` argument shape (typed `any` in `timingUtils.ts`), and runtime audio asset files.
- Whether the sync-coupled constants (`SIZE_FACTOR`, `TAIL_H`) still match their counterparts in `animated-comic` — not checkable from here.
- The wider product/pipeline this feeds — out of scope; not visible from this package.



<!-- ============================================================ -->
<!-- FILE: README-dynamics.md -->
<!-- ============================================================ -->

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



<!-- ============================================================ -->
<!-- FILE: README-episode-compiler.md -->
<!-- ============================================================ -->

## CARD

- Package: `@sa/episode-compiler` · Path: `packages/episode-compiler`
- Kind: library (also ships an `episode-compiler` CLI)
- Size: ~7k lines / 37 `.ts` source files (src/, excluding tests) · Tests: yes · Golden/snapshot fixtures: yes
- Maturity (one word): mixed
- Purity: mixed — pure 6-stage transform core; I/O concentrated in orchestrator, resolve-overlays, emit-actions-json, and the CLI
- Defines brand/content facts here? yes — character voice registers, per-character lint rules, visual magic numbers
- Most load-bearing thing it provides: `compile(input): Promise<CompileResult>` — protocol `.md` → validated `CompiledEpisode` IR + diagnostics
- Top risks / smells:
  - 05-emit attaches timing via untyped mutation cast (`m as ResolvedMoment & { _startMs … }`), a hidden side-channel read back by `momentTiming`.
  - Large parts of the declared catalog are never emitted here (E4NN, E5NN, E306, W011, W018, L008, L010–L012); some deferred to other packages, `E107` is fully orphaned (no metadata entry).
  - Dead/no-op code: `kind === "hold" ? m.audio.durationMs : m.audio.durationMs` (identical branches); `void startedAt // Legacy check placeholder`.

## 1. One line
A library + CLI that compiles a "moment-format" protocol markdown file through six stages (parse → validate → cross-validate → resolve → emit → debug) into a runtime-ready `CompiledEpisode` IR, returning that IR plus a list of error/warning/lint diagnostics.

## 2. What it is
`@sa/episode-compiler` reads a *protocol* — a markdown file with `---` YAML frontmatter, a ```` ```yaml moments ```` fenced block, and optional `##` body sections — and turns it into an *IR* (intermediate representation, the `CompiledEpisode` object: meta, moments, an audio timeline, a stage timeline, a debug summary, and warnings). A *moment* is one beat of the episode (id like `hook-01`) carrying audio/visual/character/effect data; an *act* is the moment-id prefix before the trailing `-NN`. Along the way it emits *diagnostics* — coded errors (`E###`, abort emission), warnings (`W###`), and lints (`L###`) — modelled on a catalog the code attributes to `COMPILER_ERRORS.md`. It exposes both a programmatic `compile()` function and an `episode-compiler` command-line tool.

## 3. Public surface — what it exposes / what it can do
Main barrel (`src/index.ts`):
- `compile(input: CompileInput): Promise<CompileResult>` — the core entry; runs all stages. `CompileInput = { filePath; options?; charactersDir?; now? }`, `CompileResult = { episode?: CompiledEpisode; diagnostics: Diagnostic[]; exitCode: 0|1|2|3 }`.
- `COMPILER_VERSION` (`"0.1.0"`) — stamped into IR meta and printed by `--version`.
- `allCodes(): string[]` · `isErrorCode(code: string): boolean` · `metaFor(code: string): CodeMeta` — catalog introspection.
- `defaultOptions(): CompilerOptions` · `mergeFrontmatterOptions(base, fm): { merged; metaErrors }` · `shouldEmit(code, opts): boolean` — option handling.
- Types re-exported: `CompileResult`, `CompileInput`, `Diagnostic`, `DiagnosticLevel`, `SourceLocation`, `CompilerOptions`.
- `./errors` subpath export → the full `src/errors.ts` (all `E/W/L` code constants, `Diagnostic` union, `diag`, `sortDiagnostics`, `hasErrors`, `metaFor`, `CodeMeta`).
- `./debug-summary` subpath export → `buildDebugSummary(episode: CompiledEpisode): DebugSummary` (already called inside `compile`; the export lets a consumer rebuild it).
- CLI (`episode-compiler`): `episode-compiler compile <protocol.md> [flags]`. Flags: `--out=<path>`, `--format=text|json`, `--disable=CODE,…`, `--enable=CODE,…`, `--strict-voice`, `--max-warnings=0`, `--silent`, `--quiet`, `--no-assets`, `--no-runtime`, `--accept-voice-migration`, `--characters-dir=<path>`, `--no-color`, `--help/-h`, `--version/-v`. Exit codes: `0` success, `1` errors, `2` internal error, `3` configuration error. Writes IR JSON to `--out` and a sibling `.actions.json`.

## 4. Dependencies
Internal (workspace):
- `@sa/episode-ir` — the load-bearing one: imports the IR schema (`CompiledEpisodeSchema`), all enums/constants (`PILLARS`, `PILLAR_DEFAULTS`, `SCENE_VARIANTS`, `LIVING_BACKGROUND_VARIANTS`, `CHARACTER_IDS`, `PALETTES`, `MUSIC_TRACKS/ACTIONS/MOODS/RAMPS`, `SFX_NAMES`, `FURNITURE_KINDS/POSITIONS`, `ACTIONS`, `POSITIONS`, `SIZES`, `CAMERA_MOVES`, `BUBBLE_STYLES`, `AUDIO_KINDS`, `CODE_BLOCK_LANGS`, `SCHEMA_VERSION`, `DEFAULT_FPS`, `MOMENT_ID_PATTERN`, `actOf`, …) and the `Moment*Schema` zod schemas (text-layout, notation, diagram, sidebar, container).
- `@sa/intent` — `parseIntent`, `validateRegister`, `validateBeatIdAgreement`, types `Intent`/`Emphasis`/`IntentIssueKind`; used by the intent + audio validators and the emphasis seam.
- `@sa/image` — `captureScreenshot` (`/screenshots`) and `renderArxivCard`/`renderXCard` (`/sourceCards`); injected into resolve-overlays as ports.
- `@sa/studio` — `loadAllCharacters`/`defaultCharactersDir` (`/character`) for species enrichment; dynamic `import("@sa/studio/actions/loader")` in stage 7.

Notable external:
- `shiki` (`^4.2.0`) — `createHighlighter` built lazily in the orchestrator, passed as a port to tokenize code blocks (kept out of the renderer bundle).
- `yaml` (`^2.6.0`) — `parse` in 01-parse; `parseDocument`/`isMap`/`isPair`/`isScalar` for the source-line map.
- `zod` (`^3.23.0`) — declared; no direct `import … from "zod"` observed in this package's source (the schema objects come from `@sa/episode-ir`).

Declared-but-unused (no observable import in the provided files):
- `@sa/voice` — in `dependencies` and `tsconfig` paths, never imported anywhere visible.
- `zod` — no direct import here (see above).

(Which packages consume this one is not visible from here — see §9.)

## 5. Internal structure
- `bin/episode-compiler.mjs` — shebang dispatcher; `spawn`s `node --import tsx src/cli.ts` and forwards args/exit/signal.
- `src/cli.ts` — CLI: hand-rolled arg parser, text/JSON diagnostic formatting, ANSI color (`NO_COLOR`), writes IR + triggers actions-JSON emit.
- `src/orchestrator.ts` — `compile()`; reads source, runs the 6 stages, loads species, builds the Shiki highlighter, runs overlay/code-block resolution, validates the emitted IR.
- `src/index.ts` — barrel of public exports.
- `src/errors.ts` — diagnostic catalog: `Diagnostic` union, every `E/W/L` code constant, `code → CodeMeta` table, `diag`/`sortDiagnostics`/`hasErrors`.
- `src/stages/01-parse.ts` — frontmatter/moments-block/H2-section extraction + source-line map (E001–E004).
- `src/stages/02-validate.ts` — thin orchestrator over `./validate/*`; slug-vs-filename (E005), per-moment dispatch.
- `src/stages/03-cross-validate.ts` — cross-moment + cross-package checks, warnings, lints, bible-derived heuristics.
- `src/stages/04-resolve.ts` — inheritance + defaults → `ResolvedMoment[]`; emphasis seam; overlay/code-block cacheKey computation (pure).
- `src/stages/05-emit.ts` — builds `CompiledEpisode`: per-moment timing, `audioTimeline`, `stageTimeline`, `CompiledMoment[]`.
- `src/stages/06-debug-summary.ts` — walks timelines → `DebugSummary` (acts, lifelines, music/caption/camera plans, asset manifest, counts, invariants).
- `src/stages/07-emit-actions-json.ts` — CLI-only: emits sibling `.actions.json`; dynamic-imports `@sa/studio` loader; includes an empty-stub sync variant.
- `src/stages/resolve-overlays.ts` — overlay materialization (fs + injected capture/render) → `anchors/<cacheKey>.png`.
- `src/stages/resolve-code-blocks.ts` — tokenizes code blocks via injected highlighter; LCS line-diff.
- `src/stages/validate/*.ts` — section validators: `audio`, `character`, `codeblock`, `effects`, `frontmatter`, `furniture`, `intent`, `moment`, `music`, `overlays`, `sfx`, `shared`, `types`, `visual`.
- `src/stages/validate/fx/*.ts` — schema-backed validators: `text-layout`, `notation`, `diagram`, `sidebar`, `container`.
- `src/util/options.ts` — `CompilerOptions`, default/merge/`shouldEmit`, errors-cannot-be-disabled rule.
- `src/util/levenshtein.ts` — distance + "did you mean?" `suggest` (threshold 3, top 3).
- `src/util/source-lines.ts` — moment-id/subfield → 1-based line numbers via YAML node ranges.
- `src/util/hash.ts` — `sha256(input)` → `"sha256:<hex>"`.
- `src/util/bgSeed.ts` — deterministic per-moment background seed (`hash32` / xmur3); no `Math.random`.
- `tests/` — unit (`errors`, `options`, `parse`, `levenshtein`, `source-lines`, `intent`, `emphasis-seam`), integration (`compile-002`, `compile-920` golden snapshots, `determinism`, `error-catalog-coverage`), fixtures (`_gen.mjs` generator, `002`/`920` protocols, error-case protocols).

## 6. State & maturity
- Purity: **mixed**. Effects:
  - Filesystem read: `orchestrator.readSourceFile` (`node:fs/promises readFile`); `loadAllCharacters` (@sa/studio) reads character bibles; `03-cross-validate.narratorMissing` (`existsSync` on `narrator-palette.yaml`); `resolve-overlays` reads avatar/sticker PNGs (`access`/`readFile`); `07-emit-actions-json` loads action YAMLs via the studio loader. Bible load is imported + called directly in the orchestrator; the rest in their own stages.
  - Filesystem write: `resolve-overlays` writes captured/rendered PNGs (`mkdir`/`writeFile`); `07` writes `.actions.json`; `cli.ts` writes IR JSON (`writeFileSync`/`mkdirSync`).
  - Network: `resolve-overlays` paper-anchor capture hits `arxiv.org` — but only via the **injected** `capture` port (`@sa/image.captureScreenshot`, Playwright); the stage never imports @sa/image.
  - Clock: `orchestrator` `new Date().toISOString()` for `generatedAt` (overridable via `input.now`); `resolve-overlays` `Date.now()` for wall-time stats only.
  - Process/child-process: `bin` spawns a child; `cli.ts` uses `process.argv/exit/stdout/stderr/env`.
  - Effect boundary: stages 01–06 receive plain data; `capture`, `renderSourceCard`, and `highlight` are dependency-injected ports built by the orchestrator.
- Determinism: `new Date()` is injectable (tests pin `MOCK_NOW`); `bgSeed` is a pure function of `(episodeId, momentId)`; no `Math.random` observed; `createHash` is deterministic; the arxiv network call lives only in the I/O overlay stage (its result is `void`-discarded in the compile path — the IR carries only the hashed `resolvedPath`). Outputs are golden/snapshot-tested (`compile-002`, `compile-920` `toMatchSnapshot`) and determinism-tested (`determinism.test.ts` asserts byte-identical IR across two compiles).
- Solid / production-looking: the full parse→validate→cross-validate→resolve→emit→debug pipeline is wired and tested; complete diagnostic catalog with enable/disable precedence and frontmatter merge; decomposed per-section validators; hand-rolled CLI with text/JSON output, color, and exit codes; auto-generated error-case fixtures.
- Stubbed / placeholder / WIP:
  - `emitEmptyActionsJsonSync` (`07`) — always writes `{}`; labelled a stub.
  - `narratorMissing` (`03`) — treats `narrator-palette.yaml` as missing-by-default; absent file ⇒ E305 fires.
  - `ambientFileFor` (`05`) — always returns `null` ("Auto scene-ambient is intentionally disabled").
  - Code-narrator path: `audio.ts` collapses `code-narrated` to speech/voiceOnly with `text:""` + `audioSource:"code-narrator"`; `05-emit` maps narration `anchor`→`text` as a temporary bridge ("E6-3.5's CodeNarrator removes this map").
  - `resolveProtocol`'s `_options` param is unused; code-block `focus` is "captured; consumed by a later … amendment"; `04-resolve` `void`s `overlayResult`/`codeBlockResult` (side-effect only).
  - Bible diagnostics W007–W010 are "intentionally naive in v1" and default-off.
- Dead / suspicious / duplicated:
  - `computeTimings` (`05`): `m.audio.kind === "hold" ? m.audio.durationMs : m.audio.durationMs` — identical branches (no-op ternary).
  - `emitAmbientEvent` (`05`): `const startedAt = …; void startedAt; // Legacy check placeholder` — computed, discarded.
  - `E107` (`invalid-cover-pose`): declared as a constant but **absent from the `META` table** and never used; `metaFor("E107")`/`diag("E107", …)` would throw.
  - Never emitted in this package's visible code (declared with metadata, no `diag()` call): the asset family `E401–E405`, runtime family `E501–E504`, `E306`, `E251`, `W011`, `W018`, `L001`, `L007`, `L008`, `L009`, `L010–L012`. `E306`/`W011`/`W018` are explicitly `void`-referenced "to suppress unused-import lint"; `E4NN`/`E5NN` carry the CLI flags `--no-assets`/`--no-runtime` but are checked elsewhere (per comments, the materializer). `L008` is a default-on lint that never fires.
  - `error-catalog-coverage.test.ts` asserts `codes.toContain(expectedCode)` (not exact equality), so a fixture firing extra codes would pass silently.
- Notable TODO/FIXME/HACK comments: **None observed** as literal `TODO`/`FIXME`/`HACK` tokens. The code instead uses phase markers (`// >>> phase-fx-*` … `// <<< …`, `T5`, `T6`, `T10`, `LS-0x`, `MS-0x`) and prose notes such as `Legacy check placeholder`, `working v1 placeholder`, `R1 mitigation`, and `speculative generality on the most locked-down package`.

## 7. Hardcoded facts, versions & contracts
- Brand/content facts:
  - DEFINED HERE — `CANONICAL_REGISTERS` (`03`): `mator: ["default","confused","realising","excited"]`, `profrod: ["default","explainer","reveal","warm-cta","challenge"]`, `quackster: ["default","deadpan","whisper"]`.
  - DEFINED HERE — per-character rules: `rope-jumping` is profrod-only (E221); narrator overuse `>3` (W005); quackster `>=3`/act (W006); bible heuristics keyed to Mator/ProfRod/Quackster (W007–W010); `AUTHORED_DIRECTIONAL_SUFFIXES = ["-right","-left"]` (E208 quarantine).
  - DEFINED HERE — magic numbers: `MAX_MOMENT_DURATION_MS=10_000`, `NARRATOR_OVERUSE_THRESHOLD=3`, `QUACKSTER_PER_ACT_THRESHOLD=3`, `LONG_INHERITANCE_THRESHOLD=8`, `OVERLAY_DENSITY_PER_ACT_THRESHOLD=3`, `HIGH_OPACITY_THRESHOLD=0.55` (`03`); default background opacity `0.35`, `~220ms/word` estimate (`Math.max(800, wordCount*220)`), `OVERLAY_SIZE_DEFAULT="md"`, code-block themes `"vitesse-dark"`/`"vitesse-light"`, cover default `variant:"starfield"`/`palette:"blueprint"`/`opacity:0.35`, ambient volume `0.08`, sfxText/entrance/exit `durationMs` `600`/`600`/`600`, sfxTextAudio `durationMs:600` (`04`/`05`); `VIDEO_SHAPES = ["rect","rounded-rect","circle","hexagon","sticker-card-tilted"]`; `hash32` xmur3 constants `1779033703/3432918353/2246822507/3266489909` (`bgSeed`).
  - IMPORTED — character ids, pillars, palettes, scene/background variants, music tracks/actions/moods/ramps, sfx names, furniture kinds/positions, sizes, positions, actions, camera moves, bubble styles, audio kinds, code-block langs, `PILLAR_DEFAULTS` (all from `@sa/episode-ir`); register vocabulary via `@sa/intent.validateRegister`.
- User-facing copy/strings:
  - DEFINED HERE — CLI `HELP_TEXT` (full usage block) and CLI summary lines (`"Compilation failed: … error(s)."`, `"Compiled successfully — no diagnostics."`, etc.); all diagnostic `message`/`fix`/`explanation` text. These are developer-facing, not episode copy.
  - Actual end-user episode copy (titles, CTA text, character dialogue) is authored in the protocol `.md` files (e.g. fixtures `002`/`920`) and only carried through — not defined by the compiler.
- Versions:
  - DEFINED HERE — `COMPILER_VERSION = "0.1.0"`; package `version 0.1.0`; `VOICE_PALETTE_VERSION = 1` (→ `meta.voicePaletteVersion`); `VOICE_VERSION_DEFAULT = 1` (→ `VoiceEvent.voiceVersion`); `CARD_STYLE_VERSION = "2"` (source-card cache invalidation); Levenshtein threshold `3`; diff kinds `"add"/"del"/"context"`.
  - CHECKED HERE — input `schemaVersion` must equal `2` (E006: `if (v !== 2)`); the field is otherwise "compiler-emitted, remove it".
  - IMPORTED — `SCHEMA_VERSION` written into the emitted episode comes from `@sa/episode-ir` (its numeric value is not visible here).
  - REFERENCED (not defined) — spec identifiers in prose/comments: `IR_SPEC v3`, `COMPILER_ERRORS(.md) v3`, `MOMENT_FORMAT_SPEC(.md) v3`. Note the observable mismatch: prose cites "v3" specs while the only numeric schemaVersion accepted/checked is `2`.
- Path/filename contracts (cross-package, another package must honor):
  - Voice: `compiled/${slug}/voice/${moment.id}.mp3`; video clip: `recordings/${speaker}/${variant}.mp4`; sfx: `audio/sfx/${name}.mp3`; sfxText audio: `compiled/${slug}/sfx/${moment.id}-sfxText.mp3`; music: `audio/bgm/${track}.mp3`.
  - Overlay PNG: `anchors/${cacheKey}.png` (SA_MEDIA_ROOT-relative); avatar: `${SA_MEDIA_ROOT}/avatars/${avatar}.png`; arxiv URL: `https://arxiv.org/abs/<id>`.
  - Narrator palette: `${charactersDir}/_shared/narrator-palette.yaml`; actions dir derived as `content/definitions/actions/`; actions sibling: `<ir>.ir.json` → `<ir>.actions.json`.
  - Protocol shape: `---` frontmatter fences; ```` ```yaml moments ```` block; `##` H2 sections lowercased into `bodySections` keys (`voiceover`, `linkedin`, `story`, …); moment id `^[a-z]+(-[a-z]+)*-\d{2}$`; slug must equal filename with leading `\d+-` stripped (E005); `.md` extension; act = `id.replace(/-\d{2}$/, "")`.
  - Env/config: `SA_MEDIA_ROOT` (overlays media root), `NO_COLOR`/`--no-color`, `ESLINT_STRICT` (lint:ci).

## 8. Local glossary
- protocol — a moment-format markdown input file (frontmatter + `yaml moments` block + optional `##` sections).
- moment — one episode beat (id `hook-01`); carries audio/visual/characters/effects.
- act — the moment-id prefix before the trailing `-NN` (e.g. `hook`).
- IR / `CompiledEpisode` — the runtime-ready compiled output (meta, moments, audioTimeline, stageTimeline, debug, warnings).
- diagnostic — a coded error/warning/lint with level, message, optional location/fix/suggestions.
- pillar — one of six content categories (imported); drives `PILLAR_DEFAULTS` scene/palette.
- register — a per-speaker voice register (e.g. `explainer`, `deadpan`); validated against `CANONICAL_REGISTERS` / `@sa/intent`.
- bible-derived diagnostics — character-personality heuristics (W007–W010, default-off), named for a character "bible".
- intent block — optional authored `intent: { beat, emphasis }` on a moment (Phase LS); `beat` must agree with the id segment.
- emphasis seam — the single place an authored `intent.emphasis` lowers to the speaker's size (`high→lg`, `low→sm`, else `md`).
- overlay — a paper-anchor / sticker-image / source-card image over a moment; materialized to `anchors/<cacheKey>.png`.
- code block — a syntax-highlighted code panel on a moment (`annotated` or `diff`), tokenized via Shiki.
- furniture — room props on a moment; not inherited (unlike characters).
- living background — animated background variant carrying a per-moment `seed`.
- hold — a non-speaking timed beat (`audio.kind: hold`).
- code-narrated / code-narrator — a moment whose spoken script is generated from its codeBlock (`audioSource: "code-narrator"`).
- strict-voice — CLI mode enabling the default-off bible diagnostics.

## 9. Unknowns / not visible from here
- Which packages consume `@sa/episode-compiler` — not determinable from inside.
- Shapes/contents of imported packages: `@sa/episode-ir` (IR schema internals, the numeric `SCHEMA_VERSION`, `PILLAR_DEFAULTS`/enum contents, the `Moment*Schema`s), `@sa/intent` (full `Intent`/`Emphasis`/register vocabulary), `@sa/image` (real `captureScreenshot`/`render*Card` signatures), `@sa/studio` (`loadAllCharacters`/`loadActionDefinitions`, bible shape, `species` values incl. `"video-human"`).
- `@sa/voice` — a declared dependency with no import here; its purpose is unknown.
- Referenced spec docs not present: `IR_SPEC.md`, `COMPILER_ERRORS.md`, `MOMENT_FORMAT_SPEC.md` (all §-cited but absent); the v3-vs-2 version relationship is unresolved from here.
- `@sa/episode-materializer` — cited as where `materialize` and runtime checks (E5NN/E306-style) now live; not present.
- Whether `E107`, `E251`, `E4NN`, `E5NN`, `E306`, `W011`, `W018`, `L008`, `L010–L012` are emitted anywhere else — only their absence here is observable.
- Snapshot `.snap` files referenced by `toMatchSnapshot` are not in the provided set.
- Runtime data read but not present: `narrator-palette.yaml`, character bibles, action YAMLs, normalized sticker/avatar PNGs, `$SA_MEDIA_ROOT` contents.
- Downstream IR consumers named in comments (Remotion renderer, `CodeBlockDispatcher`, `SfxDispatcher`, `resolveFacing`, `resolveVideoAsset`) — outside this package.



<!-- ============================================================ -->
<!-- FILE: README-episode-ir.md -->
<!-- ============================================================ -->

# @sa/episode-ir — Package Summary

## CARD
- Package: `@sa/episode-ir` · Path: `packages/episode-ir`
- Kind: library
- Size: ~1,400 lines / 5 source files (`src/*.ts`) · Tests: yes (`tests/unit/schema.test.ts`) · Golden/snapshot fixtures: yes (`tests/fixtures/minimal-ir.json`)
- Maturity (one word): mixed
- Purity: pure — schema definitions + pure functions; only the test reads the filesystem
- Defines brand/content facts here? yes — character/scene/palette/track/pillar names
- Most load-bearing thing it provides: `CompiledEpisodeSchema` (the top-level IR validator) and its inferred type `CompiledEpisode`
- Top risks / smells:
  - `LIVING_BACKGROUND_VARIANTS` holds 10 entries but `schema.test.ts` asserts `.toHaveLength(9)` — that test as written cannot pass.
  - Stale header/inline comments contradict code: `SCHEMA_VERSION` block says "Bumped to 6" (value is `8`); `POSITIONS` header says "11 — 5 legacy + 6 zoned" (array has 14); `CHARACTER_IDS` header says "(3)" (array has 4).
  - Duplicated JSDoc: `VoiceEventSchema` repeats the same "Per-stage pipeline metadata…" comment five times (`src/schema.ts`).

## 1. One line
A Zod-schema + TypeScript-types + vocabulary-constants package defining the "CompiledEpisode" intermediate representation (IR) that, per its own description, is the contract between `@sa/episode-compiler` and downstream renderers.

## 2. What it is
This package is the data-format definition for a compiled "episode" — a timeline of `moments`, each carrying audio, visuals, characters, captions, effects, and optional overlays. It exposes Zod schemas for runtime validation, plain TypeScript types inferred from those schemas, and `as const` constant registries that enumerate the allowed vocabulary (the named pillars, scenes, palettes, camera moves, positions, music tracks, characters, etc.). It also provides a small seconds→milliseconds conversion helper. It imports no other workspace package; it is a leaf contract definition that other packages (not visible here) are meant to produce and consume.

## 3. Public surface — what it exposes / what it can do
Barrel `src/index.ts` re-exports everything from `./schema` and `./constants`, plus timing helpers; `src/types.ts` re-exports the same names as type-only.

Top-level schema/type (load-bearing):
- `CompiledEpisodeSchema` / `CompiledEpisode` — `.strict()` object: `{ schemaVersion: literal(8), meta, moments[], audioTimeline[], stageTimeline[], debug, warnings[] }`.

Major sub-schemas (each `.strict()`, types inferred via `z.infer`):
- `CompiledMomentSchema` / `CompiledMoment` — one timeline moment (id, act, ms timings, audio, visual, characters, furniture, optional textLayout/notation/diagram/sidebar/container/gridMode/music, sfx, captions, effects, bubbleStyle).
- `AudioEventSchema` — discriminated union on `kind`: `voice | music | sfx | ambient | sfxTextAudio | hold`.
- `StageEventSchema` — discriminated union on `kind`: `codeBlockVisual | notationVisual | overlayVisual | environment | camera | state | characterEntrance | characterExit | characterVariant | characterAction | characterPosition | frameCaption | locationCaption | overlayText | sfxTextVisual | splitScreen | bubble`.
- `ResolvedAudioSchema` — union `speech | voiceOnly | hold`.
- Per-moment content unions: `MomentNotationSchema` (`equation|glossary|citation|algorithm`), `MomentTextLayoutSchema` (9 kinds: `bullet-reveal, value-counter, quote-pull, code-snippet, location-card, numbered-list, key-value-grid, tagline, badge-row`), `MomentDiagramSchema` (only `matrix`), `MomentSidebarSchema`, `MomentContainerSchema` (`theorem|definition|proof-step`).
- Debug/meta: `DebugSummarySchema`, `EpisodeMetaSchema`, `CompilerWarningSchema`, plus many leaf schemas (`WordTimingSchema`, `ResolvedBackgroundSchema`, `ResolvedCharacterSchema`, `FurnitureItemSchema`, `CharacterLifelineSchema`, `MusicPlanEntrySchema`, `AssetManifestSchema`, etc.).
- Primitive enums: `PillarSchema`, `SceneVariantSchema`, `LivingBackgroundVariantSchema`, `PaletteSchema`, `CameraMoveSchema`, `PositionSchema`, `SizeSchema`, `ActionNameSchema`, `BubbleStyleSchema`, `MusicActionSchema`, `MusicTrackSchema`, `MusicMoodSchema`, `SfxNameSchema`, `AudioKindSchema`, `FurnitureKindSchema`, `FurniturePositionSchema`, `VideoShapeSchema`, `AudioSourceSchema`, `GridModeSchema`.

Vocabulary constants (`src/constants.ts`, `as const` arrays + their union types): `PILLARS`, `SCENE_VARIANTS`, `LIVING_BACKGROUND_VARIANTS`, `SCENE_FIELD_VALUES`, `PALETTES`, `CAMERA_MOVES`, `POSITIONS`, `SIZES`, `ACTIONS`, `BUBBLE_STYLES`, `MUSIC_ACTIONS`, `MUSIC_TRACKS`, `MUSIC_MOODS`, `SFX_NAMES`, `AUDIO_KINDS`, `CHARACTER_IDS`, `CODE_BLOCK_LANGS`, `FURNITURE_KINDS`, `FURNITURE_POSITIONS`.

Tables / scalars: `MUSIC_RAMPS: Record<MusicAction, MusicRamp>`, `PILLAR_DEFAULTS: Record<Pillar, PillarDefault>`, `SCHEMA_VERSION = 8`, `HOLD_DEFAULT_DURATION_MS = 1000`, `DEFAULT_FPS = 30`, `MOMENT_ID_PATTERN`.

Functions:
- `actOf(momentId: string): string` — strips the trailing `-NN` suffix (`"aside-quackster-01" → "aside-quackster"`).
- `secToMs(sec: number): number` — `Math.round(sec * 1000)` (`src/timing.ts`).
- `toWordTimingsMs(words: readonly AsrWordTiming[]): WordTiming[]` — maps ASR seconds floats to integer-ms `WordTiming` (`src/timing.ts`).

## 4. Dependencies
- Internal (workspace) packages: None imported. Comments reference `@sa/episode-compiler`, `@sa/episode-visuals`, and `@sa/voice`, but no `import` from any `@sa/*` exists in the source.
- Notable external packages: `zod ^3.23.0` (the only runtime dependency; backs every schema). Dev: `vitest`/`@vitest/coverage-v8` (tests), `typescript`, `@types/node` (the test imports `node:fs`/`node:url`/`node:path`).
- Declared-but-unused: None observed — `zod` is used throughout; all devDependencies are used by scripts/tests.

## 5. Internal structure
- `src/schema.ts` — the bulk; all Zod schemas, organized §A–§H per its header (primitives → shared subs → moment → audio union → stage union → debug → meta → top-level). Re-exports `SCHEMA_VERSION` and the timing helpers.
- `src/constants.ts` — vocabulary registries, `MUSIC_RAMPS`, `PILLAR_DEFAULTS`, `SCHEMA_VERSION`, id pattern, `actOf`, `HOLD_DEFAULT_DURATION_MS`, `DEFAULT_FPS`, furniture enums.
- `src/timing.ts` — the single seconds→ms conversion seam (`secToMs`, `toWordTimingsMs`, `AsrWordTiming`).
- `src/index.ts` — barrel: `export * from "./schema"` and `"./constants"`.
- `src/types.ts` — type-only re-exports of the same names.
- `tests/unit/schema.test.ts` — parses the fixture, exercises each union, checks registry lengths, `MOMENT_ID_PATTERN`, and `actOf`.
- `tests/fixtures/minimal-ir.json` — a single-moment `schemaVersion: 8` IR used for accept/round-trip tests.

## 6. State & maturity
- Purity: pure — no observed effects in `src/`. Schemas and constants are declarative; `actOf`, `secToMs`, `toWordTimingsMs` are pure functions. The only filesystem access is `readFileSync` of the fixture inside `tests/unit/schema.test.ts`.
- Determinism: `secToMs` uses `Math.round` (deterministic). No `Math.random`, `Date.now`/`new Date`, or network in `src/`. The IR carries `seed: z.number().int().nonnegative()` fields (`ResolvedBackgroundSchema`, `FurnitureItemSchema`) but only stores them — it does not generate randomness. A round-trip determinism test exists ("parse → serialize → reparse is byte-identical").
- Solid / production-looking: extensive, internally consistent `.strict()` schema set with discriminated unions and inferred types; fixture parses against the schema; `MOMENT_ID_PATTERN`/`actOf` are unit-covered.
- Stubbed / placeholder / WIP: `MomentDiagramSchema` ships a single union member (`matrix`); its comment states later phases "each APPEND one member here." Several schema regions are bracketed as generated install blocks (`>>> phase-fx-* … <<<`), e.g. `phase-fx-text-layout-mount`, `phase-fx-matrix-diagram`, `phase-fx-sidebar-panel`, `phase-fx-container-boxes`, `phase-fx-notation-mount`, `phase-fx-wide-visual-reflow`.
- Dead / suspicious / duplicated: `VoiceEventSchema` contains five identical `/** Per-stage pipeline metadata… */` comment lines in a row (`src/schema.ts`). The `LIVING_BACKGROUND_VARIANTS` registry length (10) disagrees with both its file-header comment ("(9)") and the assertion `expect(LIVING_BACKGROUND_VARIANTS).toHaveLength(9)` in `schema.test.ts`.
- Notable TODO/FIXME/HACK comments: None observed (no `TODO`/`FIXME`/`HACK` tokens). Many explanatory comments tag work phases (e.g. `T5`, `T10`, `Rev 13 T3`, `phase-fx-*`).

## 7. Hardcoded facts, versions & contracts
- Brand/content facts (DEFINED HERE, `src/constants.ts`):
  - Character ids: `mator`, `profrod`, `quackster`, `rod` (`CHARACTER_IDS`; comment also names "Narrator" as a virtual non-character speaker).
  - Pillars: `architecture`, `operator-diary`, `stack-tools`, `business-case`, `community`, `metrics`.
  - World-prop scenes: `void`, `lab`, `office`, `outdoor`, `server-room`, `marketplace`, `factory`, `garden`.
  - Living-background variants: `starfield`, `orbital-cluster`, `diamond-wave-lattice`, `boomerang-field`, `gradient-atmosphere`, `orbiting-satellites`, `infinity-dance`, `drift-field`, `marble-atmosphere`, `weather-field`.
  - Palettes: `atomic`, `solar_radiance`, `blueprint`, `midcentury`, `lounge` (names only — no hex/color values defined here).
  - Music tracks: `ambient_data`, `retro_curious`, `tense_investigation`. Music moods: `calm-explainer`, `curious-exploring`, `playful`, `contemplative`, `triumphant`, `urgent`. SFX names: `data_blip`, `explosion`, `typewriter`, `pop`. Furniture kinds: `whiteboard`, `terminal`, `dashboard`, `sticky-notes`, `framed-posters`, `plant`.
  - Per-pillar defaults: `PILLAR_DEFAULTS` maps each pillar to a `{ primitive, palette }` (e.g. `architecture → { diamond-wave-lattice, blueprint }`).
  - Visual "magic numbers": `MUSIC_RAMPS` tuples — `enter {800ms,0→0.28}`, `exit {1200ms,0.28→0}`, `switch {1500ms,0.28→0.28}`, `duck {250ms,0.28→0.05}`, `swell {400ms,0.28→0.5}`, `hold {0ms,0.28→0.28}`; `HOLD_DEFAULT_DURATION_MS = 1000`; `DEFAULT_FPS = 30`. No font names or color/hex values appear in this package.
- User-facing copy/strings: None defined in source. Fixture only: `cta.text = "Read more →"` and `cover` poses `"default"` (`tests/fixtures/minimal-ir.json`).
- Versions:
  - `SCHEMA_VERSION = 8` (DEFINED HERE; versions the IR; `CompiledEpisodeSchema` requires `schemaVersion: z.literal(SCHEMA_VERSION)`). Inline note: "T10-auto-variety: +ResolvedBackground.seed (was 7)". An adjacent block comment still reads "Bumped to 6" — stale.
  - Spec identifier `IR_SPEC.md v3` / "spec v3" (REFERENCED in `index.ts`, `schema.ts`); `MOMENT_FORMAT_SPEC §…`, `COMPILER_ERRORS.md §3`, and `SOW Rev 20 Amendment A §A.4` are REFERENCED, not present.
  - Package version `0.1.0` (`package.json`).
- Path/filename contracts:
  - `MOMENT_ID_PATTERN = /^[a-z]+(-[a-z]+)*-\d{2}$/` (DEFINED HERE) — moment ids are lowercase, hyphen-segmented, ending in a two-digit suffix.
  - File-path fields are typed only as `z.string()` (no format enforced): `audioFile`, `EpisodeMeta.sourcePath`, `EpisodeMeta.sourceHash`. The fixture illustrates conventions the schema does NOT validate: `voice/hook-01.mp3`, `content/protocols/999-minimal-test.md`, `sha256:…`.
  - The package exposes module subpaths via `exports`: `.`, `./schema`, `./types`, `./constants` (all pointing at `./src/*.ts`).

## 8. Local glossary
- IR: intermediate representation — the compiled-episode data format this package defines.
- Episode: top-level unit (`CompiledEpisode`): meta + ordered moments + two timelines + debug + warnings.
- Moment: a single timed segment of an episode (`CompiledMoment`), the atomic unit of the timeline.
- Act: a named grouping of moments; `actOf` derives it by stripping the moment id's `-NN` suffix.
- Pillar: one of six named content categories (`PILLARS`); each has a default primitive+palette.
- Living-background variant: a procedural full-canvas background primitive (`LIVING_BACKGROUND_VARIANTS`).
- World-prop scene: a set-dressing scene with props (`SCENE_VARIANTS`); the `scene` field accepts either kind.
- Palette: a named color scheme (names only here; values not defined in this package).
- Audio event / Stage event: the two flat per-episode timelines (`audioTimeline`, `stageTimeline`), each a discriminated union keyed on `kind`.
- Bubble: a speech/thought/caption overlay (`BUBBLE_STYLES`, `BubbleEventSchema`).
- Word timing: `{ word, startMs, endMs }` integer-ms alignment of synthesized/transcribed speech.
- Resolved*: schemas whose inheritance markers/defaults have already been applied by the (external) compiler, so the IR holds concrete values.
- Furniture: non-kinematic background set-dressing items (`FURNITURE_KINDS`), positioned on a 3×3 grid distinct from character `POSITIONS`.
- Notation / text-layout / diagram / sidebar / container: optional per-moment structured content nodes (math, formatted text, matrices, side panels, boxed theorem/definition/proof content).
- gridMode: moment layout signal, `default` or `3x2`.
- Ramp: a music volume transition tuple (`MusicRamp` = `{ rampMs, fromVolume, toVolume }`).
- Lifeline: a per-character event log in the debug summary (`CharacterLifeline`).
- Seed: a uint32 stored in the IR for deterministic procedural variation at render time (the package stores, never generates it).
- ASR: automatic speech recognition; its second-based word timings enter via `toWordTimingsMs`.

## 9. Unknowns / not visible from here
- Which packages consume this IR, and the producer (`@sa/episode-compiler`) and renderers ("Remotion + future PixiJS", per comments) — not present.
- Actual palette color/hex values, font names, and the `VideoShape` union in `@sa/episode-visuals VideoOverlay.tsx` — referenced by comment, defined elsewhere.
- Referenced spec/doc sources: `IR_SPEC.md`, `MOMENT_FORMAT_SPEC`, `COMPILER_ERRORS.md`, `SOW Rev 20 Amendment A` — not in this package.
- How `seed` values, `audioFile` paths, and word timings are produced upstream — only their shapes are visible here.
- The `./install.sh --uninstall` generator referenced by the `phase-fx-*` block markers — script not present.
- Whether the test suite currently passes end-to-end is not run here; statically, the `LIVING_BACKGROUND_VARIANTS` length assertion (`9`) disagrees with the array (`10`).
- Line/size figures (`~1,400 lines`) are an estimate from the in-context source dump, not measured on disk.



<!-- ============================================================ -->
<!-- FILE: README-episode-materializer.md -->
<!-- ============================================================ -->

# @sa/episode-materializer — Package Summary

## CARD
- Package: `@sa/episode-materializer` · Path: `packages/episode-materializer`
- Kind: library (+ one bundled cli at `src/cli/materialize.ts`)
- Size: ~43 source files in `src/` (line count not exactly measured; ~3k+ source LOC est.) · Tests: yes (19 in `tests/`, plus `tests/support/`) · Golden/snapshot fixtures: yes (frozen cache-key hash vectors)
- Maturity (one word): solid
- Purity: mixed — pure per-event engines + `processTimeline`/`composeMaterializeStages` take injected ports; `loadDeps`, the cache adapters, the `ffmpeg` extractor, and the CLI hold the real fs/network/child-process effects
- Defines brand/content facts here? yes — pacing pad (`BEAT_TAIL_MS = 700`), default music mood (`"calm-explainer"`), fallback narration line, ffmpeg audio params
- Most load-bearing thing it provides: `materialize(episode, options)` — the effectful IR → IR′ composition root plus the substrate stage/cache contracts
- Top risks / smells:
  - Stale comment in `narrate-code/stage.ts` says music-bed "runs in compile()" / "is NOT in this chain", but `materialize.ts`/`composeMaterializeStages` prepend it FIRST (and `compose-materialize.test.ts` asserts that).
  - Cache-key derivations are deliberately COPIED to stay byte-identical to sibling packages (`synth/cache-key.ts` ≈ `@sa/studio`; `align/cache-key.ts` ≈ `@sa/episode-compiler` 05.7) — guarded only by golden hash tests; silent split risk if they drift.
  - CLI does not wire `skipExtractVideo` / `skipMusicBed` flags (supported by `MaterializeOptions` but absent from `src/cli/materialize.ts`); `materialize()` itself is only proven offline on the all-skip path (`materialize.test.ts`).

## 1. One line
A library that takes a compiled episode IR and runs an ordered chain of effectful "materialize" stages (narrate-code, translate, extract-video-audio, synth, align, retime, music-bed) to enrich it with synthesized voice, ASR word-timings, dialect translation, extracted video audio, and retimed timelines, returning the mutated IR plus per-stage stats.

## 2. What it is
This is described in its own `package.json` as "the effectful half of the episode pipeline" — the pair of `@sa/episode-compiler`. The compiler turns source into a pure IR; this package's `materialize()` turns that IR into IR′ (the same IR enriched with audio/timing artifacts). It is structured as a "substrate" (a `CacheStore` cache contract, a `MaterializeStage` contract, and a sequential `runStages` runner) plus one directory per stage. Each stage splits a pure orchestration core (`processTimeline` / per-event engines, with all effects injected as ports) from an effectful `loadDeps`/composition glue that wires concrete adapters (Rime TTS, Speechmatics ASR, Nebius translator/narrator, ffmpeg, JSON-file caches).

## 3. Public surface — what it exposes / what it can do
Top barrel `src/index.ts` re-exports (`export *`) from substrate, materialize, synth, align, extract, retime, music-bed, translate, narrate-code.

Composition root (`src/materialize.ts`):
- `materialize(episode: CompiledEpisode, options?: MaterializeOptions): Promise<MaterializeResult>` — wires real adapters into a `MaterializeCtx` and runs the stage chain.
- `composeMaterializeStages(options, musicBedStage?): MaterializeStage[]` — pure ordering/skip logic.
- types `MaterializeOptions`, `MaterializeResult`.

Substrate (`src/substrate/`):
- `runStages(episode, stages, ctx?): Promise<RunStagesResult>` — runs stages in array order, sequentially, threading the in-place IR.
- types `CacheStore<V = Buffer>` (has/get/set), `MaterializeCtx`, `MaterializeStage<TStats>`, `StageReport`, `RunStagesResult`.
- port types re-exported from `@sa/voice/core`: `TTSProvider`, `TTSRequest`, `ASRProvider`, `ASRRequest`, `WordTiming`, `AudioManifest`.

05.4 narrate-code (`src/narrate-code/`):
- `narrateCodeStage`, `NarrateStats`; `processNarrateEvent`, `isAlreadyNarrated`; `createCodeNarrator()`, `explainPromptVersion`, `rimePromptVersion`; `createNarrateBeatsCache(cacheDir)`; cache-key helpers `reconstructSource`, `joinBeats`, `explainCacheStem`, `voiceCacheStem`, const `NARRATE_CACHE_SUBDIR`, type `Beat`; port `CodeNarratorPort`.

05.5 translate (`src/translate/`):
- `translateStage`, `TranslateStats`; `processTranslateEvent`; `computeTranslateCacheKey(sourceText)`, `CachedTranslation`; `createNebiusTranslator()`; `createTranslateFileCache(cacheDir)`; port `TranslatorPort`.

05.65 extract-video-audio (`src/extract/`):
- `extractStage`, `ExtractStats`; `processVideoEvent`, `isVideoTarget`; `createFfmpegExtractor()`; types `AudioExtractor`, `ExtractRequest`.

05.6 synth (`src/synth/`):
- `synthStage`, `SynthStats`; `processVoiceEvent`, `isSynthTarget`; `synthOrCache(req)`, `SynthOrCacheRequest`, `SynthOrCacheResult`; `computeAudioCacheKey(input)`, `AudioCacheKeyInput`.

05.7 align (`src/align/`):
- `alignStage`, `loadDeps`, `processTimeline`, `AlignStats`; `processAlignEvent`; `alignOrCache(req)` + result/req types; `computeAlignmentCacheKey(audioBytes)`; `createAlignmentFileCache(cacheDir)`; type `CachedAlignment`.

05.8 retime (`src/retime/`):
- `retimeEpisode(episode): RetimeStats`, `retimeStage`, `RetimeStats` — pure transform, no ports.

05.9 music-bed (`src/music-bed/`):
- `createMusicBedStage(library, options?)`; `runMusicBed(episode, deps, options?)` + stats/deps/option types; port types `MusicLibrary`, `MusicManifest`, `MusicManifestEntry`, `MusicPickOptions`, `MusicPickResult`.

CLI (`src/cli/materialize.ts`, NOT in the barrel): `materialize --ir=<path> [--skip-narrate-code] [--skip-translate] [--skip-synth] [--skip-align] [--skip-retime]` — loads/validates an IR JSON, runs `materialize()`, re-runs `buildDebugSummary`, re-validates, writes the IR back, and stages a copy to `packages/assets/public/episodes/${basename}.ir.json`.

## 4. Dependencies
Internal (workspace), all in `package.json` as `"*"`:
- `@sa/episode-ir` — IR types/schema/helpers: `CompiledEpisode`, `VoiceEvent`, `AudioEvent`, `StageEvent`, `HoldEvent`, `WordTiming`, `CompiledEpisodeSchema`, `MUSIC_MOODS`, `MUSIC_RAMPS`, `MusicMood`, `CompilerWarning`, `secToMs`, `toWordTimingsMs`.
- `@sa/voice` — ports via `@sa/voice/core`; adapters `RimeTTS` (`/adapters/tts-rime`), `SpeechmaticsASR` (`/adapters/asr-speechmatics`), `DialectTranslator` (`/services/translator`), `CodeNarrator` + `NARRATOR_PROMPT_VERSION` + `RIME_PROMPT_VERSION` (`/services/code-narrator`).
- `@sa/studio` — `defaultCharactersDir`, `loadAllCharacters` (`/character`); `loadVoicePalette`, `routeVoice` (`/voice`); `AudioCache` (`/preview`).
- `@sa/music` — `loadManifest`, `pickTrack`, `recordUse`, `saveManifest` (used in `materialize.ts` `buildMusicLibrary`, cast to the local `MusicLibrary` port).
- `@sa/episode-compiler` — `buildDebugSummary` via `@sa/episode-compiler/debug-summary` (used only in `src/cli/materialize.ts`).

Notable external: node builtins only (`node:crypto`, `node:fs`, `node:path`, `node:url`, `node:child_process`, `node:util`, `node:process`, `node:console`, `node:os`); the `ffmpeg` binary is invoked via `child_process.execFile`. devDeps: `vitest`, `@vitest/coverage-v8`, `typescript`, `@types/node`.

Declared-but-unused: None observed — all five workspace deps have observable imports.

## 5. Internal structure
- `src/index.ts` — top-level barrel (`export *` from every stage dir + substrate + materialize).
- `src/materialize.ts` — composition root `materialize()`, `composeMaterializeStages()`, ctx builder, per-stage stat folding, colored console logging.
- `src/cli/materialize.ts` — standalone CLI; env self-load, repo-root walk, IR read/validate/write, asset staging.
- `src/substrate/` — `cache-store.ts` (`CacheStore`), `ports.ts` (re-export of `@sa/voice/core`), `stage.ts` (`MaterializeCtx`/`MaterializeStage`/`runStages`), `index.ts`.
- `src/align/` — `cache-key.ts`, `align-or-cache.ts`, `process-event.ts`, `json-cache.ts`, `stage.ts`, `index.ts`.
- `src/synth/` — `cache-key.ts`, `synth-or-cache.ts`, `process-event.ts`, `stage.ts`, `index.ts`.
- `src/extract/` — `extractor.ts` (port), `ffmpeg-extractor.ts`, `process-event.ts`, `stage.ts`, `index.ts`.
- `src/retime/` — `stage.ts` (pure transform), `index.ts`.
- `src/music-bed/` — `core.ts` (decision/orchestration), `ports.ts`, `stage.ts`, `index.ts`.
- `src/translate/` — `cache-key.ts`, `file-cache.ts`, `translator.ts` (port), `nebius-translator.ts`, `process-event.ts`, `stage.ts`, `index.ts`.
- `src/narrate-code/` — `cache-key.ts`, `beats-cache.ts`, `narrator.ts` (port), `nebius-narrator.ts`, `process-event.ts`, `stage.ts`, `index.ts`.
- `tests/` + `tests/support/` — unit tests, golden cache-key vectors, `strict-episode.ts` (schema-valid fixture builder), `warm-cache-gate.ts` (0-apiCall re-run harness).

## 6. State & maturity
- Purity: mixed.
  - Filesystem: read/write JSON caches (`align/json-cache.ts`, `translate/file-cache.ts`, `narrate-code/beats-cache.ts` — atomic temp+rename, `${file}.${process.pid}.tmp`); audio file writes (`synth/process-event.ts` `fs.writeFile`); concrete fs seams built in each stage's `loadDeps` (`existsSync`/`readFileSync`/`statSync`); CLI direct fs (`readFileSync`/`writeFileSync`/`copyFile`); `findRepoRoot` reads `package.json`. The per-event engines themselves take fs as injected callbacks (`readFileBytes`, `statSize`) and never touch disk directly.
  - Network: delegated to injected ports — TTS/ASR/translator/narrator adapters from `@sa/voice`; this package makes no direct HTTP calls in visible code.
  - Child process: `ffmpeg` via `execFile` in `src/extract/ffmpeg-extractor.ts`.
  - Clock: `Date.now()` in `align-or-cache.ts`, `synth-or-cache.ts`, the per-event engines, `runStages`, `materialize.ts`; `new Date()` in `align-or-cache.ts` (injectable `now`) and `translate/process-event.ts` (`new Date().toISOString()`, NOT injectable).
  - Process/env: `process.env["SA_MEDIA_ROOT"]` (`materialize.ts`, CLI), `process.argv`/`process.loadEnvFile`/`process.exit` (CLI), `process.pid` (cache temp names). `NEBIUS_API_KEY` is referenced only in comments (read inside `@sa/voice` adapters).
  - Randomness: injectable `random?: () => number` (`MusicBedOptions`/`MusicPickOptions`); no direct `Math.random` observed.
  - How effects enter: injected ports/params into pure cores; concrete adapters constructed in `loadDeps` and the `materialize.ts` `buildMaterializeCtx`.
- Determinism: cache keys are deterministic content-addressed sha256 (`computeAudioCacheKey`, `computeAlignmentCacheKey`, `computeTranslateCacheKey`, `explainCacheStem`, `voiceCacheStem`). Clock injectable in align/narrate cores but not in the translate core's `ts`. Golden/snapshot tests present for every cache key; warm-cache gate (`tests/support/warm-cache-gate.ts`) asserts 0 `apiCalls` on re-run.
- Solid / production-looking: each stage has a per-event engine + stage glue + dedicated tests; comprehensive test suite incl. golden vectors and schema-validated fixtures (`tests/support/strict-episode.ts`).
- Stubbed / placeholder / WIP: None observed as stubs; `tests/materialize.test.ts` notes the only offline-provable `materialize()` path is "all stages skipped".
- Dead / suspicious / duplicated:
  - Duplicated sha256 helpers: `computeAlignmentCacheKey` plus private `sha256Hex` in `align/process-event.ts` and `extract/process-event.ts`.
  - Intentional cross-package copies (must stay byte-identical): `synth/cache-key.ts` mirrors `@sa/studio` preview key; `align/cache-key.ts` mirrors compiler 05.7 key.
  - Stale ordering comment: `narrate-code/stage.ts` claims music-bed runs in `compile()`, contradicted by `materialize.ts` + `compose-materialize.test.ts`.
  - `loadDeps`/`processTimeline` intentionally NOT re-exported from several dir barrels to avoid name collisions with `align`'s barrel (documented in each `index.ts`).
- Notable TODO/FIXME/HACK comments: None observed (no literal TODO/FIXME/HACK markers; comments use `⚠` and the word "landmine" descriptively).

## 7. Hardcoded facts, versions & contracts
Brand/content facts (DEFINED HERE):
- `BEAT_TAIL_MS = 700` (ms breathing pad per spoken-line moment) — `retime/stage.ts`.
- `DEFAULT_MOOD: MusicMood = "calm-explainer"` — `music-bed/core.ts`.
- `NARRATE_CACHE_SUBDIR = "narrate"` — `narrate-code/cache-key.ts`.
- ffmpeg audio params: `["-y","-i",mp4Path,"-vn","-ac","1","-ar","16000",wavPath]`, `maxBuffer: 1024*1024*16` (mono 16 kHz WAV) — `extract/ffmpeg-extractor.ts`.
- Music exit floor `Math.max(1, total - rampMs)` — `music-bed/core.ts`, `retime/stage.ts`.
- `MUSIC_MOODS`, `MUSIC_RAMPS` (IMPORTED FROM `@sa/episode-ir`).

User-facing copy/strings:
- `FALLBACK_NARRATION = "Let's walk through this code."` (becomes spoken voice text) — `narrate-code/process-event.ts` (DEFINED HERE).
- `NEUTRAL_LANG = "source"` — `narrate-code/process-event.ts` (DEFINED HERE).
- Provider id literals: `"nebius"` (translate/narrate provenance), default extractor name `"ffmpeg"` (DEFINED HERE).
- Warning-rule strings: `music-bed-no-manifest`, `music-bed-empty-manifest`, `music-bed-bad-manifest`, `music-bed-no-match`, `music-bed-invalid-mood`, `music-bed-manifest-write-fail` — `music-bed/core.ts` (DEFINED HERE).
- Validator count: `validatorsRun: 7` (`validatorsFailed: 0`) — `translate/process-event.ts` (DEFINED HERE).

Versions:
- `version: "0.1.0"` — `package.json` (DEFINED HERE).
- Stage name constants (DEFINED HERE): `"05.4-narrate-code"`, `"05.5-translate"`, `"05.65-extract-video-audio"`, `"05.6-synth"`, `"05.7-align"`, `"05.8-retime"`, `"05.9-music-bed"`.
- `explainPromptVersion = NARRATOR_PROMPT_VERSION`, `rimePromptVersion = RIME_PROMPT_VERSION` — re-exported; values IMPORTED FROM `@sa/voice` (not visible here).
- `CompiledEpisodeSchema` validation — IMPORTED FROM `@sa/episode-ir` (CLI calls `.parse`). Test fixtures use `schemaVersion: 8` (`tests/support/strict-episode.ts`, `narrate-code-stage.test.ts`) and `schemaVersion: 6` (`substrate.test.ts`, cast `as unknown` so unvalidated) — the package itself does not define a `SCHEMA_VERSION` constant.

Path/filename contracts (DEFINED HERE, relative to `SA_MEDIA_ROOT` unless noted):
- Audio cache dir: `.narrative-cache/audio` (`materialize.ts`).
- Alignment cache: `.narrative-cache/align/${sha256(audioBytes)}.json`.
- Video-audio WAV cache: `.narrative-cache/video-audio/${sha256(mp4Bytes)}.wav`.
- Translate cache: `.narrative-cache/translate/${sha256(sourceText)}.json`.
- Narrate cache: `.narrative-cache/narrate/${stem}.json` (stems `explain-…` / `voice-…`).
- Music manifest: `<mediaRoot>/music/manifest.json` (`music-bed/stage.ts`).
- Music file IR field default: `music/library/${track.file}` (`music-bed/core.ts`).
- Voice palette: `<charactersDir>/../voices/narrator-palette.yaml` (`synth/stage.ts`).
- Staged IR output: `<repoRoot>/packages/assets/public/episodes/${basename}.ir.json` (CLI).
- Cache-key schemas: audio `sha256(text|voiceId|register??""|speedAlpha??1)`; alignment `sha256(audioBytes)`; translate `sha256(sourceText)`; explain `explain-sha256(source␀mode␀explainVersion)`; voice `voice-sha256(joinBeats(clean)␀rimeVersion)` (`␀` = U+0000).

## 8. Local glossary
- IR / IR′ — compiled episode intermediate representation; IR′ is the same IR after materialization enrichment.
- materialize — the effectful IR → IR′ transform run by `materialize()`.
- stage — a `MaterializeStage` with a `name` and `run(episode, ctx)`.
- substrate — the package's `CacheStore` + `MaterializeStage` contracts and the `runStages` sequencer.
- port — an injected interface (`TTSProvider`, `ASRProvider`, `AudioExtractor`, `CacheStore`, `TranslatorPort`, `CodeNarratorPort`, `MusicLibrary`).
- loadDeps vs processTimeline — effectful adapter wiring vs pure orchestration over injected deps, split per stage.
- align-or-cache / synth-or-cache — cache-first effectful cores (call provider only on a miss, persist result).
- beat — one didactic narration sentence bound to an inclusive 1-based line range.
- rimeDialect / cleanDialect — the two machine dialects a translation/narration produces (spoken-delivery vs clean text).
- drift / driftPct — measured-vs-estimated voice-duration delta recorded by align.
- moment — an episode unit (voice / hold / etc.) carried in the IR timelines.
- warm re-materialize — re-running with full caches present, expected to make 0 provider/ffmpeg calls.
- music bed — episode-level background music expressed as `enter`/`exit` audio events.

## 9. Unknowns / not visible from here
- The internal implementations and exact runtime behavior of imported adapters/services: `RimeTTS`, `SpeechmaticsASR`, `DialectTranslator`, `CodeNarrator`, `AudioCache`, `routeVoice`, `loadAllCharacters`, `@sa/music` functions — only their port shapes / call sites are visible.
- The actual values of `NARRATOR_PROMPT_VERSION` / `RIME_PROMPT_VERSION` and the content of `CompiledEpisodeSchema` / the IR's real schema version (fixtures use 6 and 8).
- `buildDebugSummary`'s behavior (imported from `@sa/episode-compiler`).
- Who consumes this package, and the `render.mjs` / `extract-ir.mjs` scripts referenced in CLI comments (not present here).
- Runtime presence of the `ffmpeg` binary and of `SA_MEDIA_ROOT` / `NEBIUS_API_KEY` / Speechmatics / Rime credentials.
- Whether the `narrate-code/stage.ts` music-bed comment is merely stale or reflects an alternate (compile-time) wiring path — not determinable from this package alone.



<!-- ============================================================ -->
<!-- FILE: README-episode-visuals.md -->
<!-- ============================================================ -->

# `@sa/episode-visuals` — Package Summary

## CARD
- Package: `@sa/episode-visuals` · Path: `sovereignagents-platform/packages/episode-visuals`
- Kind: library
- Size: ~120 source files (.ts/.tsx), several thousand lines (approx.; not tallied exactly) · Tests: yes · Golden/snapshot fixtures: yes
- Maturity (one word): mixed
- Purity: mixed — pure layout/reveal/placement cores (`codeblocks/`, `composition/`, `notation/resolve*`, helpers) vs. Remotion React components that mutate the DOM in effects and read media files.
- Defines brand/content facts here? yes — local hex palettes for furniture & code themes; sample character/episode copy in fixtures/docs (core brand tokens are imported, not defined here)
- Most load-bearing thing it provides: a library of Remotion-native, SVG-asset-free episode visual primitives (furniture, anchors, video overlays, diagrams, code blocks, notation, infographics) plus pure layout/reveal/placement cores
- Top risks / smells: root `README.md` + `package.json` description claim "Phase A chassis — zero primitives" while ~8 populated subpaths ship; `anchors/*.discovery.md` document a `size` prop that doesn't exist in the code; `tsconfig` path-mappings list workspace deps that aren't imported and omit `@sa/comic-primitives` which IS imported.

## 1. One line
A TypeScript/React library of Remotion-rendered, procedurally-drawn (no `.svg` imports) visual primitives for "Sovereign Agents" video episodes — ambient furniture, sticker image/video overlays, typed diagrams, syntax-highlighted code blocks, KaTeX notation, and infographic text overlays — each with a discovery doc, harness case, and a discovery-manifest audit convention.

## 2. What it is
This package is a collection of independent visual "primitives" — React components that render inside Remotion (a code-driven video framework) — grouped into category subpaths (`furniture/`, `anchors/`, `overlays/`, `diagrams/`, `codeblocks/`, `notation/`, `infographics/`, `kinetics/`). Most primitives are paired with a `<Name>.discovery.md` doc (four required H2 sections), at least one `__harness__/` case (a standalone Remotion composition for visual review), and an entry in a `discovery.manifest.json` that an external CLI audits. Several subtrees also ship pure, renderer-free "cores" (deterministic functions taking data + a time value `tMs` and returning what to draw) so logic is unit-testable without a browser. The package follows a stated "bundle-isolation" discipline: the root barrel (`src/index.ts`) is empty so heavy opt-in deps (KaTeX, and a referenced Shiki for code) stay behind their own import paths.

## 3. Public surface — what it exposes / what it can do
Surface is the `package.json` `exports` map. Each subpath has its own barrel.

Root (`.` → `src/index.ts`): empty barrel — `export {};` only (an intentional bundle-isolation guard, ships no primitives).

`./furniture` (`src/furniture/index.ts`) — six ambient, procedural, deterministic-by-`seed` SVG primitives + their prop types:
- `Whiteboard` (`WhiteboardProps`, `WhiteboardVariant` = `"office"|"classroom"`)
- `Terminal` (`TerminalProps`, `TerminalVariant` = `"dark"|"light"`)
- `Dashboard` (`DashboardProps`, `DashboardVariant` = `"analytics"|"metrics"`)
- `StickyNotes` (`StickyNotesProps`)
- `FramedPosters` (`FramedPostersProps`)
- `Plant` (`PlantProps`, `PlantVariant` = `"monstera"|"fern"|"generic"`)

`./anchors` (`src/anchors/index.ts`) — sticker-cutout still-image overlays:
- `PaperAnchor` (`PaperAnchorProps`) — arXiv-paper PNG cutout (file comment marks it a "retired authoring path … kept for type/render compatibility")
- `StickerImage` (`StickerImageProps`) — generic-image cutout
- `SourceCard` (`SourceCardProps`) — self-rendered source card; no discovery doc, not in any manifest

`./overlays` (`src/overlays/index.ts`):
- `VideoOverlay` (`VideoOverlayProps`, `VideoOverlayKinematics`, `VideoShape`) — sticker-cutout MP4 character overlay
- `SafeVideo` (`SafeVideoProps`) — null-safe wrapper over Remotion `OffthreadVideo`

`./diagrams` (`src/diagrams/index.ts`):
- Types: `DiagramPhase`, `DiagramPrimitiveProps`, `DiagramFrameClock` (T7 framework)
- Term-binding: `findTermNodes(root): {termId,el}[]`, `useDiagramTermBinding(ref, driver)`
- `MatrixDiagram` (+ `MatrixDiagramProps`, `MatrixPanel`, `MatrixColorRamp`, `MatrixCellScale`, `MatrixConnection`, `MatrixRevealMode`, `CellCoord`) — generic labeled 2D matrix, inline SVG
- `attention(input: AttentionInput): MatrixDiagramProps` — pure author helper (+ `AttentionInput`, `AttentionPreset`, `AttentionTermIds`)
- `NoOpDiagram` exists but is deliberately NOT exported (internal framework validator)

`./codeblocks` (`src/codeblocks/index.ts`) — pedagogical code-walkthrough primitive + pure cores:
- `CodeBlock` (`CodeBlockProps`) — Remotion shell
- `codeBlockLayout(input): CodeBlockLayoutResult` + `REVEAL_RAMP_MS` (= 280) — pure layout fold
- `resolveCodeBlockReveal(input): RevealSpec` — pure beats→ms resolver (+ `NarrationBeatInput`, `WordCueInput`, `ResolveRevealInput`)
- Panel geometry: `codeGridLayout`, `panelRectForMode`, `panelBubbleCell`, `codeBubbleCell` (deprecated alias), `codeContentCols`, `fitCodeFontPx`, `anchorPanelRect`, `DEFAULT_PANEL_FRACTIONS` + many geometry types
- Lint/report: `gridCollisions(input): GridLintFinding[]`, `pacingReport(ir): PacingReport` + their types
- Renderer-agnostic types: `CodeToken`, `DiffKind`, `TokenLine`, `RevealStep`, `RevealSpec`, `CodeMode`, `CodeTheme`, `CodePanel`, etc.

`./notation` (`src/notation/index.ts`) — KaTeX-bearing math primitives + drivers:
- Components: `Equation`, `TheoremBox`, `DefinitionBox`, `Algorithm`, `ProofStep`, `NotationGlossary`, `CitationPop` (+ their `*Props`)
- `KATEX_OPTIONS` (defines the `\term{id}{glyphs}` macro)
- Two-driver term-state infra: `resolveTermStates`, `useTermStates`, `findTermSpans` (+ `TermState`, `TermStateDriver`, `TermTimelineEntry`)
- Pure binding resolvers: `resolveTermBindings`, `resolveLineBindings`
- Layout adapter: `notationGridLayout(...)` (+ `NotationGridLayout`, `NotationLike`)

`./infographics` (`src/infographics/index.ts`) — format-neutral text/overlay primitives (KaTeX-free):
- Originals: `AccentBar`, `CategoryLabel`, `Hairline`, `BulletList`, `PullQuote`, `SectionHeading`, `AnimatedCounter`, `TerminalCard`
- Aliases: `ValueCounter`(=AnimatedCounter), `BulletReveal`(=BulletList), `QuotePull`(=PullQuote), `CodeSnippet`(=TerminalCard)
- T2 primitives: `LocationCard`, `NumberedList`, `KeyValueGrid`, `Tagline`, `BadgeRow`, `Sidebar` (+ `BadgeEntry`)

`./kinetics` (`src/kinetics/index.ts`) — Remotion-bound motion hooks: `useSceneFrame`, `useStagger`, `useStaggerBlur`, `useBlurIn`, `useImpact`, `useWipe`, `useDrift`, `useRise`; `buildTypeTimings(text, baseDelay?): number[]`.

`./*` (`src/*.ts`) — glob over top-level `src` files. Note: `src/composition/` is a directory not reachable via this glob; it is consumed only via internal relative imports (`../composition/...`).

## 4. Dependencies
Internal (workspace) — resolved via `tsconfig.json` `paths` and/or node resolution (NOT listed in `package.json` `dependencies`):
- `@sa/render-remotion/tokens` — imported widely for `colors`, `fonts`, `NOTATION_COLORS`, `LAYER_OPACITY`, `BOX_STYLE`, `diagramPhaseFromFrame`, `DIAGRAM_TIMINGS` (the brand/design-token source).
- `@sa/comic-primitives/StickerWrapper` — imported by `PaperAnchor`, `StickerImage`, `SourceCard`, `VideoOverlay`. NOT present in `tsconfig.json` `paths`.
- `@sa/episode-visuals/notation` — self-referential subpath import used inside `diagrams/` (e.g. `MatrixDiagram`, `termBindingHooks`, `NoOpDiagram` harness) for `TermStateDriver` / `TermTimelineEntry`.

Notable external:
- `katex` (^0.17.0) — only declared runtime `dependencies` entry; used by `Equation`, `NotationGlossary`, `katexOptions`.
- `remotion` (^4.0.0, peer) — `useCurrentFrame`, `useVideoConfig`, `interpolate`, `spring`, `Easing`, `Img`, `staticFile`, `OffthreadVideo`, `Freeze`, `AbsoluteFill`, `Composition`, `registerRoot`.
- `react` / `react-dom` (^19, peer); `vitest` (^2.1.0, devDep) for tests.

Declared-but-unused (in observable code): `tsconfig.json` `paths` declare `@sa/motion`, `@sa/comic-ids`, `@sa/voice`, `@sa/image` — none observably imported anywhere in this package (the dependency-contract README/docs mention them, but no import statements appear). `@sa/motion` is referenced only in a comment in `kinetics/index.ts`.

## 5. Internal structure
- `src/index.ts` — empty root barrel + bundle-isolation guard comment.
- `src/discovery.manifest.json` — root primitive registry (10 names; excludes `SourceCard`, `MatrixDiagram`, and notation/infographics names which have their own manifests).
- `src/furniture/` — six ambient SVG primitives, `*.discovery.md` docs, barrel, README.
- `src/anchors/` — `PaperAnchor`, `StickerImage`, `SourceCard`, barrel, two discovery docs, README.
- `src/overlays/` — `VideoOverlay`, `SafeVideo`, barrel, discovery doc, README.
- `src/diagrams/` — `DiagramPrimitive.ts` (types), `NoOpDiagram.tsx` (internal stub), `MatrixDiagram.tsx`, `termBindingHooks.ts`, `helpers/attention.ts` (+ docs/README), `discovery.manifest.json` (`dual-list-schema-v1`: `primitives`+`helpers`), README.
- `src/codeblocks/` — `codeBlockTypes.ts`, `codeBlockLayout.ts`, `codeBlockReveal.ts`, `CodeBlock.tsx`, `codePanelLayout.ts`, `gridLint.ts`, `pacingReport.ts`, barrel, discovery doc.
- `src/notation/` — 7 primitive components, `katexOptions.ts`, `termStates.ts`, `resolveNotationBindings.ts`, `notationPanelLayout.ts`, barrel, manifest, README, `__harness__/` (root imports `katex/dist/katex.min.css`).
- `src/infographics/` — `primitives.tsx` (all components), barrel, manifest, README, 7 discovery docs, `__harness__/`.
- `src/kinetics/` — `motionHooks.ts`, `utils.ts`, barrel.
- `src/composition/` — `choosePlacement.ts` (lexicographic placement chooser; cites Christensen/Marks/Shieber, ACM TOG 1995), `safeArea.ts`, `types.ts`.
- `src/__harness__/` — top-level harness (`index.ts` `HARNESS_CASES`, `root.tsx`, `cases/`) covering furniture, diagrams, overlays, anchors, code blocks.
- `tests/unit/` — 9 vitest files (layout, reveal, panel layout, equation fit, grid lint, notation geometry/reflow, pacing report, notation bindings).
- `tsconfig.json` — extends `../../tsconfig.base.json`, `noEmit`, `jsx: react-jsx`, workspace `paths`.

## 6. State & maturity
- Purity: mixed.
  - Pure (no observed effects): `codeblocks/codeBlockLayout.ts`, `codeBlockReveal.ts`, `codePanelLayout.ts`, `gridLint.ts`, `pacingReport.ts`; `notation/termStates.ts` (`resolveTermStates`), `resolveNotationBindings.ts`, `notationPanelLayout.ts`; `composition/choosePlacement.ts`, `safeArea.ts`; `diagrams/helpers/attention.ts`; `kinetics/utils.ts`.
  - Effectful: React components read the Remotion frame clock via `useCurrentFrame`/`useVideoConfig` (clock-like but deterministic per frame) and mutate the DOM in `useLayoutEffect` (`notation/Equation.tsx`, `diagrams/termBindingHooks.ts`, `MatrixDiagram` via the hook). Media/filesystem reads enter via Remotion `staticFile`/`Img` (`anchors/*`) and `OffthreadVideo` (`overlays/SafeVideo.tsx`, `VideoOverlay.tsx`). Effects enter by importing Remotion directly, not via injected ports.
- Determinism: no `Math.random` observed anywhere — randomness comes from a seeded `mulberry32` PRNG in every furniture primitive (seeded by the `seed` prop) and from a `Math.sin`-based deterministic hash in `attention`'s `jitterForHead`. No `Date.now`/`new Date` observed. `buildTypeTimings` uses a golden-ratio Weyl sequence (deterministic). Outputs are golden/determinism-tested in `tests/unit/` (e.g. `codeBlockLayout.test.ts` asserts determinism; `notationReflow.test.ts` has a "golden selection table").
- Solid / production-looking: the pure cores and their golden tests; furniture/notation/infographics primitives with discovery docs + harness cases.
- Stubbed / placeholder / WIP: root `src/index.ts` is intentionally empty; `diagrams/NoOpDiagram.tsx` is an explicit internal framework "stub" / validator (not exported, not in manifest).
- Dead / suspicious / duplicated:
  - `anchors/PaperAnchor.tsx` header marks it a "retired authoring path — source-card supersedes it — kept for type/render compatibility."
  - `anchors/PaperAnchor.discovery.md` and `StickerImage.discovery.md` document a required `size` prop (`"sm"|"md"|"lg"`); the actual `PaperAnchorProps`/`StickerImageProps` only have `resolvedPath` + `seed` (doc/code drift).
  - `overlays/__harness__/.../video-overlay/neutral-hold.tsx` states `VideoOverlay`'s `staticHold` "crashes Remotion by setting playbackRate to 0" and works around it with `<Freeze>`; `VideoOverlay.tsx` indeed sets `playbackRate={staticHold ? 0 : 1}`.
  - Many file-header path comments are stale after relocation: `infographics/primitives.tsx`, `infographics/__harness__/**`, `kinetics/motionHooks.ts`, `kinetics/utils.ts`, and all `notation/**` headers reference old `packages/render-remotion/src/viz/...` paths.
  - Root `README.md` + `package.json` `description` say "Phase A chassis … ships zero primitives," contradicting the ~8 populated subpaths.
  - `SourceCard` is exported from the `anchors` barrel but has no discovery doc and is absent from every manifest.
- Notable TODO/FIXME/HACK comments: none of those literal tags observed. Many "should source from `@sa/render-remotion/tokens`" comments appear in furniture files (e.g. `Whiteboard.tsx`, `Dashboard.tsx`, `Terminal.tsx`) noting their palettes are currently inlined rather than tokenized.

## 7. Hardcoded facts, versions & contracts
Brand/content facts:
- DEFINED HERE — harness background `#e8e3d8` (most `__harness__` cases). Code themes in `codeblocks/CodeBlock.tsx`: `VITESSE["vitesse-dark"]` (bg `#121212`, fg `#dbd7ca`, accent `#bd976a`, …) and `["vitesse-light"]` (bg `#ffffff`, fg `#393a34`, …); `CHROME_DOTS = ["#ed6a5e","#f5bf4f","#62c554"]`; `MONO_FONT_STACK` = `"JetBrains Mono NL", "JetBrains Mono", ui-monospace, …`. Furniture palettes: `Dashboard.PALETTE` (analytics/metrics), `Terminal.PALETTE` (dark/light), `Plant` greens `#2a7a3a`/`#1c5028`/`#4ea05e` + `POT_PALETTE`, `FramedPosters.ARTWORK_PALETTES` + `FRAME_DARK`/`FRAME_LIGHT`/`MAT`, `StickyNotes.NOTE_PALETTE` (yellow/pink/blue/mint), `Whiteboard` `INK #1f1f1f`/`MARKER_BLUE #1e6fb4`/`MARKER_RED #c4451e`. Easing `Easing.bezier(0.22, 1, 0.36, 1)` (≈ easeOutQuint). `DEFAULT_PANEL_FRACTIONS` (`width 0.64`, `wideWidth 0.92`, `topInset 0.14`, `bottomInset 0.05`, `sideInset 0.04`). Harness viewport `1080×1080 @ 30fps`. Diagram defaults `width=720, height=720`.
- IMPORTED — `colors`, `fonts`, `NOTATION_COLORS`, `LAYER_OPACITY`, `BOX_STYLE` from `@sa/render-remotion/tokens`; `StickerWrapper` from `@sa/comic-primitives`.
- Sample character/episode/world names (DEFINED HERE, in fixtures/docs only): "Rod", "Mator", "Quackster" (`Terminal.discovery.md`); "Rod Rivera" (`quote-pull/with-attribution` harness); "Saigon, Vietnam" (`location-card` harness); "Sovereignty is a stack." (`tagline` harness); "Sovereign Agents" (package README). These are illustrative content, not a brand registry.

User-facing copy/strings:
- DEFINED HERE — `successText` default `"Agent memory hydrated successfully."` (`infographics/primitives.tsx`, `TerminalCard`/`CodeSnippet`). Default chrome label `"terminal"`, prompt `"$"`. Numerous illustrative harness strings.

Versions / schema identifiers:
- DEFINED HERE — `package.json` `version: "0.0.0"`; `dual-list-schema-v1` (`diagrams/discovery.manifest.json` comment); sentinel `MATRIX_DIAGRAM_EXPORTS_v1` (`diagrams/index.ts`); `REVEAL_RAMP_MS = 280`. Declared dep versions: `katex ^0.17.0`, `vitest ^2.1.0`, `react ^19`, `react-dom ^19`, `remotion ^4.0.0`.
- REFERENCED (external, not defined here) — "SOW Rev 11/12/13/14/15/20", tarball labels `T1`–`T15`, "Decision 0001 (r3)", "spec"/sentinel tags like `T10-cb-allpresent`.

Path/filename contracts:
- `$SA_MEDIA_ROOT/anchors/<cacheKey>.png` — `resolvedPath` consumed by `PaperAnchor`/`StickerImage`/`SourceCard` (via `staticFile`).
- `$SA_MEDIA_ROOT/anchors/harness-paper-anchor.png`, `…/harness-sticker-image.png` — harness fixtures.
- `media/test-fixtures/test-video-1s.mp4` (under `$SA_MEDIA_ROOT/test-fixtures/`) — `VideoOverlay` harness fixture.
- `$SA_MEDIA_ROOT/recordings/{episode-slug}/{recording-id}.mp4` and `{recording-id}.asr.json` — overlays README convention.
- `.episode-cache/913-fixture-notation-reflow-matrix.ir.json` — read by `tests/unit/notationPanelGeometry.913.test.ts`.
- Discovery convention: `src/discovery.manifest.json` + sibling `<Name>.discovery.md`; audit via `make viz-discovery-audit` / `node packages/render-cli/src/bin/viz-discovery.mjs --audit --package=…` (CLI lives outside this package).
- Test fixture generation: `make episode-materialize episode=913-fixture-notation-reflow-matrix`.

## 8. Local glossary
- primitive — a single visual React component (e.g. `Whiteboard`, `MatrixDiagram`) rendered in Remotion.
- furniture — ambient, decorative, illegible-by-design background visuals (no pedagogy).
- anchor — a sticker-cutout still of an external image/paper.
- overlay — a sticker-cutout MP4 character overlay.
- diagram — a typed, pedagogical SVG primitive on the T7 framework.
- notation — KaTeX-rendered math primitives behind a KaTeX-isolated subpath.
- infographics — format-neutral text/overlay primitives (counters, bullets, badges, etc.).
- kinetics — Remotion-bound motion hooks + the typewriter timing helper.
- discovery.md / discovery.manifest.json — per-primitive doc and registry the `viz-discovery` audit checks.
- harness / `__harness__` — standalone Remotion compositions for visual review and audit coverage.
- term-binding / `\term{id}{glyphs}` / Thing 1/2/3 — a system where a term id colors matching DOM nodes (`data-term=`/`sa-term-` classes) per frame via a `TermStateDriver`.
- staticHold / neutral-hold — a mode that freezes a primitive in its settled state for deterministic pixel-diff fixtures.
- reveal spec (`all-at-once` / `audio-bound`) — how a `CodeBlock` lights lines over time.
- TALL / WIDE — the two code/notation panel layout modes (2/3-width column vs. near-full-bleed).
- lexicographic chooser — `composition/choosePlacement.ts`'s ordered, veto-then-minimize placement algorithm.
- SOW / tarball (T#) — referenced external statement-of-work revisions and delivery units; not present in this package.
- mulberry32 — the small deterministic PRNG seeded per furniture primitive.
- dispatcher — referenced external producer components (e.g. `OverlayDispatcher`, `FurnitureDispatcher`) said to live in `@sa/comic-episodes`; not in this package.

## 9. Unknowns / not visible from here
- The shape/values of `@sa/render-remotion/tokens` (`colors`, `fonts`, `NOTATION_COLORS`, `LAYER_OPACITY`, `BOX_STYLE`, `diagramPhaseFromFrame`, `DIAGRAM_TIMINGS`) — imported, not visible.
- The `@sa/comic-primitives/StickerWrapper` API/behavior — imported, not visible (and absent from this package's `tsconfig` paths).
- Whether `@sa/motion`, `@sa/comic-ids`, `@sa/voice`, `@sa/image` are used elsewhere — declared in `tsconfig` paths but not imported in observable code here.
- Consumers — docs reference `@sa/comic-episodes` dispatchers, `render-cli`'s `viz-discovery` CLI, `@sa/comic-slides`, `hud-sm-shorts`, `animated-comic`; none are visible from this package.
- External documents referenced but absent: SOW Rev 11–20, "Decision 0001 (r3)", payload patches.
- Runtime data/assets: `$SA_MEDIA_ROOT` value and its PNG/MP4 fixtures; `.episode-cache/913-…ir.json` (generated by `make episode-materialize`).
- How workspace deps resolve at build/runtime given that `package.json` lists no workspace `dependencies` (only `katex`) — monorepo tooling, not visible here.
- Exact line/file totals were estimated, not counted.



<!-- ============================================================ -->
<!-- FILE: README-hud-sm-shorts.md -->
<!-- ============================================================ -->

# DUCKTYPER PACKAGE SUMMARY — @sa/hud-sm-shorts

## CARD
- Package: `@sa/hud-sm-shorts` · Path: `packages/hud-sm-shorts`
- Kind: app/website (Remotion render project) + small library surface (schemas, registry helpers)
- Size: ~2,600 lines / ~25 source files · Tests: no · Golden/snapshot fixtures: no
- Maturity (one word): mixed
- Purity: mixed — Remotion templates/registry/schemas are pure frame-driven render; `src/render/*.mjs` orchestration is effectful (fs, child-process, clock, env)
- Defines brand/content facts here? yes — per-format accents + labels + HUD status copy, one hardcoded hex, durations/dimensions/fps, sample default content
- Most load-bearing thing it provides: a 6-format short-video system: a Zod `format`-discriminated-union schema, a composition registry, and a `VideoShell` chrome wrapper
- Top risks / smells:
  - Imports `@sa/render-remotion`, `@sa/assets`, and `katex` but none are declared in `package.json` dependencies
  - Dead/orphaned code: `src/data/posts.ts` (self-labeled DEAD CODE), `src/templates/DailyPost.tsx` + `src/schemas/DailyPost.schema.ts` (unreferenced in-package), `src/render/paths.mjs` mislabeled "animated-comic"/"comics"
  - `still.mjs --thumbnail` builds thumbnail composition IDs that `root.tsx` no longer registers (filtered out)

## 1. One line
A Remotion (React) video package that renders six fixed "short" video formats (e.g. tool-of-the-day, concept-of-the-day) in three aspect ratios from JSON props validated by a Zod discriminated union, plus Node CLI scripts that pull a day's props out of a `content-collections` build and drive Remotion to produce MP4s/PNGs.

## 2. What it is
This package is a Remotion project: a set of React components ("templates") that each draw an animated short video, registered as Remotion "compositions" so the Remotion CLI can render them to video. There are six content formats, each with its own Zod schema and its own template, plus a shared `VideoShell` that paints the common branded background/chrome. A second layer of plain Node `.mjs` scripts (`render`, `still`, `extract-post`) reads a single day's content out of a generated `content-collections` index, writes a props cache file, and invokes a shared render runner (`@sa/render-cli`) to produce the final files. "content-collections" here means an external build step that turns per-day markdown into a generated `index.js` of post objects.

## 3. Public surface — what it exposes / what it can do

Primary entry point (Remotion app):
- `src/index.ts` — imports `katex/dist/katex.min.css`, calls `registerRoot(RemotionRoot)`. This is the Remotion entry (`remotion.config.ts` sets `Config.setEntryPoint("./src/index.ts")`).
- `RemotionRoot` (`src/root.tsx`) — registers one `<Composition>` per non-thumbnail registry entry (18 = 6 formats × 3 ratios); component is always `TemplateRouter`; `calculateMetadata` recomputes `durationInFrames` via `computeVideoDuration`.

Registry helpers (`src/registry.ts`):
- `getCompositions(): CompositionDef[]` — returns 18 video + 18 thumbnail composition defs.
- `computeVideoDuration(props: VideoProps, fps = 30): number` — content-driven length (word counts, bullet/item counts, code length).
- `compositionId(format: string, ar: AspectRatio): string` — e.g. `"ToolOfTheDay-916"`.
- `thumbnailCompositionId(format: string, ar: ThumbnailAspectRatio): string` — e.g. `"ToolOfTheDayThumb-169"`.
- types `CompositionDef`, `AspectRatio`, `ThumbnailAspectRatio`; constants `DIMENSIONS`, `FORMATS`, `DEFAULTS`.

Schemas (`src/schemas/index.ts`, aliased as `@sa/hud-sm-shorts/schemas`):
- `VideoPropsSchema` — `z.discriminatedUnion("format", [...])` over the six format schemas.
- `ToolOfTheDaySchema`, `FeatureUpdateSchema`, `CommunityDigestSchema`, `ArticleSpotlightSchema`, `QuickTipSchema`, `ConceptOfTheDaySchema` (last carries a `notation` sub-tree: glossary/equation/termTimeline/algorithm/citation).
- inferred types `VideoProps`, `ToolOfTheDayProps`, … `ConceptOfTheDayProps`.

Templates / components:
- `TemplateRouter` (`src/templates/TemplateRouter.tsx`) — switches on `props.format` to the six format components; `default` returns `null` (exhaustiveness guard).
- `ToolOfTheDay`, `FeatureUpdate`, `CommunityDigest`, `ArticleSpotlight`, `QuickTip`, `ConceptOfTheDay`.
- `VideoShell` (`src/brand/VideoShell.tsx`) — layered branded chrome (grid, radars, starburst, noise, scanning light, top bar, status ticker, watermark).
- `MatorWatermark`, `MatorHero`, `CtaScene` — mascot ("Mator") + CTA framing.

CLI scripts (run via `package.json` scripts):
- `render` → `src/render/render.mjs` — renders one post across ratios to MP4.
- `still` → `src/render/still.mjs` — renders one poster/thumbnail PNG.
- `dev` → `remotion studio`; `comps` → `remotion compositions`.

Separate/legacy surface (not wired into the router/registry — see §6):
- `dailyPostSchema` / `DailyPostProps` (`src/schemas/DailyPost.schema.ts`) and component `DailyPost` (`src/templates/DailyPost.tsx`).
- `getPostByDate`, `getVideoProps`, `dailyPosts` (`src/data/posts.ts`, self-marked dead).

## 4. Dependencies

Internal (workspace) packages imported in source:
- `@sa/episode-visuals` — sub-paths `/kinetics` (`useSceneFrame`, `useImpact`, `useWipe`, `useDrift`, `useRise`, `useBlurIn`, `useStagger`, `buildTypeTimings`), `/notation` (`Equation`, `TheoremBox`, `Algorithm`, `NotationGlossary`, `CitationPop`, term/glossary types), `/infographics` (`AccentBar`, `CategoryLabel`, `Hairline`, `BulletList`, `PullQuote`, `SectionHeading`, `AnimatedCounter`, `TerminalCard`). **Declared** in `package.json`.
- `@sa/render-cli` — `arg`, `flag`, `levenshtein`, `runJobs` used by the `.mjs` scripts. **Declared**.
- `@sa/render-remotion` — `colors`, `fonts`, `gradients`, `RemotionMator`, `RemotionGrid`, `RemotionRadar`, `StaticNoiseOverlay`, `StaticClawChevron`, `StaticStarburst`, `StaticBlueprintNodes`. **Not declared in `package.json`** (aliased in `remotion.config.ts` and `tsconfig.json` only).
- `@sa/assets` — type `MatorVariant` from `@sa/assets/characters/MatorTypes`. **Not declared in `package.json`**.
- `content-collections` (virtual) — `allDailyPosts`; resolved via tsconfig path to `../../.content-collections/generated`. Used by `posts.ts` (dead) and dynamically imported by `extract-post.mjs`.

Notable external packages:
- `remotion` / `@remotion/cli` — composition framework and CLI.
- `zod` pinned exactly at `4.3.6` — all schema validation.
- `katex` — CSS imported in `src/index.ts`; **not declared in `package.json`**.
- `@svgr/webpack` + `file-loader` — referenced by loader-name string in `remotion.config.ts` webpack rules.

Declared-but-unused (no observable import in provided files):
- `@remotion/google-fonts` (`^4.0.431`) — declared dependency, no import observed (fonts come from `@sa/render-remotion`).

(Which packages CONSUME this one is not visible from here — see §9.)

## 5. Internal structure
- `remotion.config.ts` — webpack aliases for `@sa/*`, SVG/woff2/KaTeX-font loader rules, `setEntryPoint("./src/index.ts")`, `setPublicDir(../assets/public)`; logs alias mappings to console.
- `src/index.ts` — Remotion root registration + KaTeX CSS import.
- `src/root.tsx` — registers compositions; filters out `isThumbnail` entries.
- `src/registry.ts` — dimensions, fps, default props, `computeVideoDuration`, ID helpers, `getCompositions`.
- `src/schemas/index.ts` — the six format schemas + discriminated union (canonical schema).
- `src/schemas/DailyPost.schema.ts` — separate `dailyPostSchema` (series/title/subtitle/bullets/cta).
- `src/brand/VideoShell.tsx` — branded chrome shell (layers L2–L11).
- `src/brand/MatorWatermark.tsx` — mascot watermark (relocated here per a comment marked "HUD-4").
- `src/brand/formatTokens.ts` — `formatAccents`, `formatLabels`, `VideoFormat` type.
- `src/brand/motionSignatures.ts` — `FORMAT_MOTION`, `FORMAT_STATUS`, `MotionSignature` type.
- `src/templates/*.tsx` — one component per format + `TemplateRouter` + orphaned `DailyPost`.
- `src/templates/shared/scenes.tsx` — re-exports shared primitives; defines `MatorHero`, `CtaScene`.
- `src/templates/shared/utils.ts` — re-exports `buildTypeTimings`.
- `src/render/extract-post.mjs` — pulls a date's `video` props from the generated collection, writes a props cache file, prints the path.
- `src/render/render.mjs` / `still.mjs` — thin wrappers over `@sa/render-cli`'s `runJobs`.
- `src/render/paths.mjs` — path resolution + `outDir`; comments/identifiers reference "animated-comic"/"comics".
- `src/data/posts.ts` — self-labeled DEAD CODE (`DailyVideoSchema`, `getPostByDate`, …).
- `.render-cache/2026-02-28.props.json` — a committed props cache for one `tool-of-the-day` post.
- `tsconfig.json`, `tsconfig.node.json` — build/type config and `@sa/*` path map.

## 6. State & maturity
- Purity: mixed.
  - Effectful, imported-and-called directly (not injected): filesystem (`fs.existsSync`/`readFileSync`/`writeFileSync`/`mkdirSync` in `extract-post.mjs`, `render.mjs`, `still.mjs`); child-process (`execFileSync` in `render.mjs`, `still.mjs`); process I/O & exit (`process.stdout.write`, `process.exit`, `console.error` in `extract-post.mjs`); environment (`process.env["SA_MEDIA_ROOT"]` in `paths.mjs`); console logging (`remotion.config.ts`). `posts.ts` runs `console.error` validation on import.
  - Pure (frame-driven render): all `src/templates/*`, `VideoShell`, `registry.ts`, `schemas/*` — outputs are a function of Remotion frame/props.
- Determinism: clock dependency via `new Date().toISOString().slice(0,10)` as the default `post` date in `render.mjs`, `still.mjs`, `extract-post.mjs` — overridable with `--post=`/`post=`. `Math.sin`/`Math.abs(Math.sin(...))` in `scenes.tsx` (`MatorHero` bob, `CtaScene` pulse) are frame-driven and deterministic. No `Math.random` observed. No golden/snapshot/determinism tests exist.
- Solid / production-looking: the six format templates, `VideoShell`, `registry.ts` (incl. content-driven `computeVideoDuration`), `schemas/index.ts` union, and the `.mjs` render orchestration are complete and internally consistent.
- Stubbed / placeholder / WIP: `test` script is a stub (`echo "@sa/hud-sm-shorts: no tests"`); no test files present.
- Dead / suspicious / duplicated:
  - `src/data/posts.ts` — header states "DEAD CODE", "diverged from the canonical six-format `z.discriminatedUnion`", "Nothing imports this file (confirmed unreferenced repo-wide, HUD-2 recon)". Deletion deferred to "HUD-8".
  - `src/templates/DailyPost.tsx` + `src/schemas/DailyPost.schema.ts` — `DailyPost` is not imported by `TemplateRouter` or `registry.ts`; uses a dark space-gradient style unlike the rest. Appears orphaned in-package.
  - `src/render/paths.mjs` — `comicRoot`, `outDir` route to `renders/comics/{slug}`, and the doc comment says "packages/animated-comic/..."; looks copy-pasted from another package.
  - Thumbnail path inconsistency: `registry.ts` emits 18 thumbnail comps and `still.mjs` can request `thumbnailCompositionId(...)` via `--thumbnail`, but `root.tsx` filters out every `isThumbnail` entry (comment: thumbnails "are now produced by `@sa/image`"), so those IDs are not registered.
  - `.render-cache/2026-02-28.props.json` contains `bgm` and `audioMood` keys that are not fields of `ToolOfTheDaySchema`.
- Notable TODO/FIXME/HACK comments: none labeled TODO/FIXME/HACK. Several phase/decision markers in comments instead: "HUD-1/HUD-2/HUD-4/HUD-8", "SOW: shared-package extraction (Phase 2/4)", "SOW Rev 13", "SOW §10.9 and Decision 0001 §5.2", "T4 (phase-d-notation-termbinding)".

## 7. Hardcoded facts, versions & contracts

Brand/content facts (DEFINED HERE unless noted):
- Per-format accents (`src/brand/formatTokens.ts`): `tool-of-the-day`→`colors.secondary`; `feature-update`→`colors.primary`; `community-digest`→`colors.accent`; `article-spotlight`→`colors.terracotta`; `quick-tip`→`colors.navy`; `concept-of-the-day`→`"#1E5A6F"` (the only literal hex, "deep teal"). Color tokens IMPORTED FROM `@sa/render-remotion`.
- Format labels (DEFINED HERE): `"TOOL OF THE DAY"`, `"FEATURE UPDATE"`, `"COMMUNITY DIGEST"`, `"ARTICLE SPOTLIGHT"`, `"QUICK TIP"`, `"CONCEPT OF THE DAY"`.
- Motion signatures (DEFINED HERE, `motionSignatures.ts`): `impact`/`wipe`/`drift`/`rise`/`blur` mapped per format (`concept-of-the-day`→`blur`).
- Dimensions/fps (DEFINED HERE, `registry.ts`): `fps: 30`; `9x16` 1080×1920, `1x1` 1080×1080, `16x9` 1920×1080.
- Duration magic numbers (DEFINED HERE, `registry.ts`/`ConceptOfTheDay.tsx`): per-format `HOOK`/`CTA` (e.g. 420/420 frames for tool, 300/420 for digest/tip, 450/450 for article); concept sub-beats `BEAT_GLOSSARY=120`, `BEAT_EQUATION=180`, `BEAT_ALGORITHM=150`, `BEAT_WHY=150`; voice-over pace `2.5` wps with `1.4×` reading multiplier; typewriter `~2.2` frames/char.
- `VideoShell` tuning (DEFINED HERE): `FORMAT_RADAR_RPS`, `FORMAT_GRID_OPACITY` per format; `APPROX_CHAR_WIDTH_PX = 7.6`; numerals `["①","②","③","④"]`.
- `DailyPost.tsx` (orphaned) gradient hexes (DEFINED HERE): `rgba(113,239,243,…)`, `rgba(255,213,148,…)`, `#05040f`, `#0a0630`, `#12063a` — a dark palette unlike the rest of the package.
- Default/sample content (DEFINED HERE, `registry.ts` `DEFAULTS`): includes literal names "Perplexity Deep Research", "OpenClaw", "v0.4.0", "Simon Willison", "simonwillison.net", "Vaswani et al."/2017/"Attention Is All You Need", "Scaled Dot-Product Attention", LaTeX equation source.

User-facing copy/strings (DEFINED HERE):
- HUD status-ticker lines per format (`FORMAT_STATUS`), e.g. `"… SOVEREIGN_AGENTS: ONLINE //"`.
- Default series `"Sovereign Agents"`; default url `"sovereignagents.co"` (`DEFAULT_SERIES`, `DEFAULT_URL`).
- CLI error/help text in `extract-post.mjs` (e.g. "Available posts:", "make hud-sm-shorts-render post=…").

Versions:
- Package `version` = `"0.0.0"` (private).
- `zod` pinned `"4.3.6"` (exact).
- `remotion` / `@remotion/cli` `^4.0.0`; `react`/`react-dom` peer `^19`; `@remotion/google-fonts` `^4.0.431`.
- No `SCHEMA_VERSION` constant; the schema discriminant is the string field `format`.

Path/filename contracts (cross-package — another package/tool must honor):
- Reads generated collection at `${repoRoot}/.content-collections/generated/index.js` (`paths.mjs` `generatedCollectionsPath`).
- Writes props cache to `${repoRoot}/.render-cache/hud-sm-shorts/${date}.props.json` (`extract-post.mjs`). (Note: the committed `.render-cache/2026-02-28.props.json` sits at the *package* root, a different location.)
- Output dir `outDir(slug)` = `${SA_MEDIA_ROOT}/renders/comics/${slug}` or fallback `${repoRoot}/renders/comics/${slug}` (`paths.mjs`).
- Output filenames: `${post}_${ratio}_${"high"|"social"}.mp4` (`render.mjs`); `${post}_${ratio}_poster.png` / `${post}_${ratio}_thumb.png` (`still.mjs`).
- Content source referenced in messages: `content/daily-posts/` markdown with a `video:` block.
- Composition IDs: `${PascalFormat}-${ratioNoX}` and `${PascalFormat}Thumb-${ratioNoX}`.
- Remotion public dir: `../assets/public`.

## 8. Local glossary
- format — one of the six content kinds; the Zod discriminant and the key into accents/labels/motion/status/defaults.
- composition — a registered Remotion render target (format × aspect ratio), identified by `compositionId`.
- VideoShell — the shared branded background/chrome wrapper every template renders inside.
- Mator — the mascot character rendered by `RemotionMator`; pose chosen via `matorVariant`/`MatorVariant`.
- HUD — the "command center" visual register (grid, radar, scanning light, status ticker) painted by `VideoShell`.
- sub-beat — a timed `<Sequence>` segment inside `ConceptOfTheDay`'s main scene (glossary → equation → algorithm → why).
- post / daily post — a single day's content object (date, series, `video`, social, etc.) sourced from `content-collections`.
- notation block — the `ConceptOfTheDay` sub-tree (glossary/equation/termTimeline/algorithm/citation) feeding the KaTeX notation primitives.

## 9. Unknowns / not visible from here
- The shapes/behavior of imported workspace packages: `@sa/render-remotion` (exact `colors`/`fonts`/`gradients` values and the `Remotion*`/`Static*` components), `@sa/episode-visuals` (`kinetics`/`notation`/`infographics`), `@sa/render-cli` (`runJobs`, `arg`, `flag`, `levenshtein`), and `@sa/assets` (`MatorVariant` members) are not in this package.
- `@sa/render-cli`'s `runJobs` is called with `entryPoint: null`; how it resolves the Remotion entry/bundle is not visible.
- The `content-collections` build (`content-collections.ts` config and the generated `index.js` schema) lives outside this package; the comments say the canonical schema is the six-format union there, but it is not present here.
- Which packages consume `@sa/hud-sm-shorts` (or its `schemas` alias) is not determinable from inside.
- Referenced-but-absent project artifacts: the "SOW"/"Decision 0001"/"HUD-1…HUD-8"/"T4" documents and the `@sa/image` thumbnail pipeline are mentioned in comments but not included.
- Whether the undeclared imports (`@sa/render-remotion`, `@sa/assets`, `katex`) resolve at runtime via the monorepo root/hoisting vs. being a real packaging gap cannot be confirmed from this package alone.
- Whether `DailyPost.tsx` / `DailyPost.schema.ts` are consumed by any external package (making them live rather than orphaned) is not visible here.



<!-- ============================================================ -->
<!-- FILE: README-image.md -->
<!-- ============================================================ -->

## CARD
- Package: `@sa/image` · Path: `sovereignagents-platform/packages/image`
- Kind: library (with an internal CLI surface)
- Size: ~3,800 lines (estimated) / 57 source `.ts`/`.tsx` files · Tests: no · Golden/snapshot fixtures: no
- Maturity (one word): mixed
- Purity: mixed — pure SVG/geometry core, but filesystem/network/process/browser at the CLI, screenshot, and Playwright-render edges
- Defines brand/content facts here? yes — hex colors, font names, format dims, kind/strategy enums
- Most load-bearing thing it provides: deterministic Node-side static image generation (backgrounds, covers, overlays, screenshots)
- Top risks / smells:
  - No tests; `test` script is a stub `echo` (`package.json`); visual-regression suite is "Pending" (`README.md`).
  - `DEFAULT_NOISE_OPACITY = 0.08` (`backgrounds/choose.ts`) contradicts the "0.035" default stated in its own JSDoc and in `backgrounds/render.ts` comments.
  - `README.md` CLI/Makefile examples invoke `generate-cover`, which is not a key in `COMMANDS` (`cli/index.ts` only has `generate-animated-comic-cover` / `generate-hud-sm-shorts-cover`).

## 1. One line
`@sa/image` is a Node-only TypeScript library that generates static PNG/WebP/JPEG images — Kandinsky-style backgrounds, React-composed cover posters and video thumbnails, image overlays, webpage screenshots, and arXiv/X "source cards" — driven deterministically by a seed and exposed both as importable modules and a CLI.

## 2. What it is
This package turns structured inputs (a seed, a palette, a content record) into rendered raster image files. It has two rasterisation paths: a fast SVG path (Resvg → Sharp) for backgrounds and source cards, and a Playwright path that runs React "design" components in headless Chromium and screenshots them for covers. A "cover" here is a poster/thumbnail; a "background" is an abstract shape composition; a "source card" is a self-authored SVG recreation of an arXiv paper header or an X/tweet. The README states it replaces an external Python tool called `quackimage` for in-monorepo static-image use cases.

## 3. Public surface — what it exposes / what it can do
Root barrel (`src/index.ts`) re-exports the common entry points; some surfaces are reachable only via subpath imports (see `package.json` `exports`).

Backgrounds (`./backgrounds`)
- `renderBackground(opts: RenderBackgroundOptions): Promise<RenderedBackground>` — full pipeline: pick treatment → compose Kandinsky scene → assemble SVG → rasterise → noise overlay.
- `assembleBackgroundSVG(opts: AssembleSVGOptions): string` — build a full SVG document from placements + a background spec.
- `rasteriseSVG(svg: string, opts?): Promise<RenderedImage>` — Resvg→Sharp SVG-to-raster with optional font pinning.
- `shapeToPathElement(shape): string`; subpath-only also exposes `chooseBackground`, `renderBackgroundSpec`, `BACKGROUND_KINDS`, `DEFAULT_BACKGROUND_KIND_WEIGHTS`, `DEFAULT_NOISE_OPACITY`, and the `BackgroundSpec` union types.

Overlays (`./overlays`)
- `composeOverlays(opts: ComposeOverlaysOptions): Promise<RenderedImage>` — composite overlays onto a base using a fit strategy (Sharp).
- `planFit(opts: PlanFitOptions): FitPlan` — pure geometry for the five strategies; `placeOverlay` (nine-anchor math); `makeBlurredBackdrop`.

Formats (`./formats`)
- `resolveFormat(name): FormatDefinition` — name → `{width,height,description}`, throws on unknown.
- `listFormats()`, `getDefaultFormat()`, `getDefaultFormatName()`.

Covers (`./covers`)
- `renderComicCover(opts: RenderComicCoverOptions): Promise<RenderedImage>` — protocol record → poster via Playwright + React design.
- `renderVideoCover(opts: RenderVideoCoverOptions): Promise<RenderedImage>` — daily-post record → video thumbnail.
- Re-exports the Zod schemas (`protocolForCoverSchema`, `videoPropsForCoverSchema`, design-name enums).

SSR (`./ssr`)
- `renderBrandPrimitive(element: ReactElement, opts?): Promise<string>` — `react-dom/server` render of a React SVG primitive to a string.
- `renderBrandComponent(Component, props, opts?)`.

Screenshots (`./screenshots`)
- `captureScreenshot(opts: CaptureScreenshotOptions): Promise<Buffer>` — Playwright URL capture with cookie-banner dismissal/retry.
- `DEFAULT_DISMISS_RECIPES`, `DEFAULT_USER_AGENT`, `DEFAULT_VIEWPORT`.

Source cards (`./sourceCards`, NOT re-exported from root barrel)
- `buildArxivCardSvg(fields): string`, `buildXCardSvg(fields, opts?): string` — pure SVG builders.
- `renderArxivCard(fields, opts?): Promise<RenderedImage>`, `renderXCard(...)`; `SOURCE_SERIF_FILES`, `INTER_FILES`.

CLI (`./cli`, side-effecting: `cli/index.ts` calls `await main()` at module top level)
- Commands in `COMMANDS`: `generate-background`, `generate-animated-comic-cover`, `generate-hud-sm-shorts-cover`, `branded-screenshot`.
- Exports `parseCommandArgs<T>(argv, options)` — typed wrapper over `node:util` `parseArgs`.

Core types (`src/types.ts`): `OutputFormat` (`"png"|"webp"|"jpeg"`), `RenderedImage`, `Size`, `AnchorPoint` (nine names).

## 4. Dependencies
Internal (workspace) — directly imported in visible source:
- `@sa/dynamics` — composition math + color: `composeKandinskyScene`, `materializeShapes`, `shapeToSVGPath`, `buildLinearGradient`, `createRng`/`splitSeed`/`getRandomGradient`/`sampleGradient`, and types `Color`/`Gradient`/`PaletteName`/`Shape`/`ShapePlacement`/`Rng` (`backgrounds/*`).
- `@sa/brand` and `@sa/brand/pillarMaps` — `colors`, `typography`, `resolvePillarVisuals`, `PILLARS`, and `Pillar`/`LivingBackgroundVariant`/`AtmosphericPalette` types (cover designs, `covers/schemas.ts`).
- `@sa/atmospherics` — `LivingBackgroundStatic` (all six cover designs).
- `@sa/render-remotion` — `RemotionMator`/`RemotionRod`/`RemotionQuackster`, `toMatorVariant` (cover designs).
- `content-collections` — dynamically imported for `allProtocols`/`allDailyPosts` (`cli/commands/generateComicCover.ts`, `generateVideoCover.ts`); resolved via `tsconfig` path `../../.content-collections/generated`. Not in `package.json` (generated artifact).

Notable external:
- `@resvg/resvg-js` — SVG→PNG (`backgrounds/raster.ts`).
- `sharp` — encode/composite/blur/resize/noise (`backgrounds/*`, `overlays/*`, `renderer/playwrightRenderer.ts`).
- `playwright` — browser automation (`screenshots/capture.ts`, `renderer/playwrightRenderer.ts`); dynamically imported in both.
- `esbuild` — bundles `entry.tsx` (`renderer/build-bundle.ts`).
- `zod` — schema validation (`covers/schemas.ts`).
- `react` / `react-dom` (peer) — design components, `react-dom/client` (`entry.tsx`), `react-dom/server` (`ssr/*`).

Declared-but-unused:
- No `package.json` npm dependency is unused (all of `@resvg/resvg-js`, `esbuild`, `playwright`, `sharp`, `zod`, `react`, `react-dom` are imported).
- `@sa/assets` and `@sa/core` appear in `tsconfig.json` paths and `renderer/build-bundle.ts` esbuild `alias`, but no `import … from "@sa/assets"`/`"@sa/core"` is visible in source. `@sa/assets` is referenced only as a filesystem path (`PUBLIC_DIR = "../../../assets/public"` in `playwrightRenderer.ts`).
- `package.json` declares no `bin`, so the `sa-image` name used throughout the README is conceptual; the CLI is invoked via the `cli` npm script.

(Which packages consume `@sa/image` is not visible — see §9.)

## 5. Internal structure
- `src/index.ts` — root barrel; re-exports a subset of each submodule.
- `src/types.ts` — shared types (`OutputFormat`, `RenderedImage`, `Size`, `AnchorPoint`).
- `backgrounds/` — `spec.ts` (four treatment types + `BACKGROUND_KINDS`), `choose.ts` (seeded weighted treatment picker), `treatments/{flat,split,color-block,gradient,index}.ts` (SVG fragment renderers), `svg.ts` (assemble full SVG), `raster.ts` (Resvg→Sharp), `noise.ts` (post-raster Sharp grain), `render.ts` (orchestrator).
- `overlays/` — `strategies.ts` (five fit strategies, pure geometry), `positions.ts` (nine-anchor math), `blur.ts` (blurred backdrop), `compose.ts` (Sharp compositor).
- `formats/` — `data.ts` (12-format registry + default `instagram-post`), `types.ts`, `resolve.ts`.
- `covers/` — `comicCover/` (designs `HeroSpotlight`/`EnsembleStage`/`TypographicDrama`, `metadata.ts`, `pickDesign.ts`, `render.ts`), `videoCover/` (designs `HUDHeadline`/`DataCallout`/`PullQuote`, same shape), `schemas.ts` (Zod), `layouts.ts` + `typography.ts` (see §6 — apparently dead).
- `renderer/` — `build-bundle.ts` (esbuild IIFE), `entry.tsx` (browser `window.__renderCover`), `playwrightRenderer.ts` (Node driver, supersample + Lanczos3 downscale), `remotion-stub.tsx` + `remotion-stub-state.ts` (drop-in `remotion` shim).
- `screenshots/` — `capture.ts` (Playwright capture + retry), `dismissOverlays.ts` (cookie/banner recipes).
- `sourceCards/` — `arxivCard.ts`, `xCard.ts` (pure SVG builders), `renderSourceCard.ts` (font-pinned rasterise).
- `ssr/` — `renderBrandPrimitive.ts` (React→SVG string).
- `scripts/demo.ts` — referenced by the `demo` script and README as the validation harness, but NOT present in the provided files.

## 6. State & maturity
- Purity: mixed.
  - Pure: `backgrounds/spec.ts`, `treatments/*`, `backgrounds/svg.ts`, `overlays/strategies.ts`, `overlays/positions.ts`, `sourceCards/arxivCard.ts`, `sourceCards/xCard.ts`, `covers/layouts.ts`, `covers/typography.ts` — SVG strings / geometry only.
  - Filesystem: `writeFile`/`mkdir` in all four CLI commands; `readFile` of `dist/cover-bundle.js` and `/public/**` assets (`renderer/playwrightRenderer.ts`); font-file reads via Resvg `fontFiles` (`sourceCards/renderSourceCard.ts` → `backgrounds/raster.ts`); `esbuild.build` writing `dist/cover-bundle.js` (`renderer/build-bundle.ts`).
  - Network: `page.goto(url)` (`screenshots/capture.ts`).
  - Process/browser (child process): `chromium.launch` (`screenshots/capture.ts`, `renderer/playwrightRenderer.ts`); `process.argv`/`process.exit` (`cli/index.ts`).
  - How effects enter: imported and called directly (`sharp`, `Resvg`, `node:fs`), or via dynamic `import("playwright")`/`import("content-collections")`/`import("react-dom/server")`. Not injected via ports. The deterministic levers are parameters: `seed`, `palette`/`gradient` overrides, and explicit font-file path arrays.
- Determinism: `Math.random` is not used anywhere; randomness flows through seeded `createRng`/`splitSeed` (`@sa/dynamics`) and seed-derived hashes (`seedFromUrl` FNV-1a in `cli/commands/brandedScreenshot.ts`; LCG in `backgrounds/noise.ts`; `Math.sin`-based `random` in `renderer/remotion-stub-state.ts`). No `Date.now`/`new Date` observed; `sourceCards/xCard.ts` renders the timestamp verbatim specifically to stay deterministic. Determinism is a stated README invariant ("Same seed + same inputs → byte-identical output") but is NOT verified by any test (none exist). Screenshot capture is acknowledged non-deterministic because the captured page is (`screenshots/capture.ts` comments).
- Solid / production-looking: the backgrounds, overlays, formats, screenshots, source-card, and renderer modules are fully implemented with error handling and typed contracts; the renderer drives real Playwright + esbuild + Sharp.
- Stubbed / placeholder / WIP: `renderer/remotion-stub.tsx` + `remotion-stub-state.ts` are intentional frame-0-only shims (`interpolate` returns `output[0]`, `spring` returns `1`, `Audio`/`Video`/`Composition`/`Still` render `null`). `package.json` `test` is `echo '@sa/image: no tests yet …'`. README "Pending" items: `@sa/animated-comic`/`@sa/hud-sm-shorts` cover integration, Living-Backgrounds primitives, visual-regression suite.
- Dead / suspicious / duplicated:
  - `covers/layouts.ts` (`resolveLayout`, `pickLayoutKind`, `CoverLayout`) and `covers/typography.ts` (`renderTitleBlock`, `renderPillarBadge`, `renderIssueMarker`, `DEFAULT_TYPOGRAPHY_THEME`) are present but appear DEAD: `covers/index.ts` and `src/index.ts` both state these "old primitive renderers … were removed" and do not re-export them, and no in-package file imports them.
  - Two noise mechanisms: `backgrounds/treatments/index.ts` `buildNoiseFilter` (SVG `feTurbulence`) vs `backgrounds/noise.ts` `applyNoiseOverlay` (Sharp). `backgrounds/render.ts` forces `noiseOpacity: 0` into the SVG and applies only the Sharp one ("Resvg drops feTurbulence … silently"), so the SVG-noise path is unreachable through `renderBackground` (reachable only via the public `assembleBackgroundSVG`/`renderBackgroundSpec` exports).
  - `DEFAULT_NOISE_OPACITY = 0.08` (`backgrounds/choose.ts`) is the effective default, but the same file's JSDoc, its file header, and `backgrounds/render.ts` all say "Default 0.035".
- Notable TODO/FIXME/HACK comments: None observed (no literal `TODO`/`FIXME`/`HACK` tokens in the code; the README has a "Pending" section but no code markers).

## 7. Hardcoded facts, versions & contracts
Brand/content facts:
- Background kind weights — `flat 0.35`, `split 0.2`, `color-block 0.25`, `gradient 0.2` (`DEFAULT_BACKGROUND_KIND_WEIGHTS`, `backgrounds/choose.ts`). DEFINED HERE.
- `DEFAULT_NOISE_OPACITY = 0.08` (`backgrounds/choose.ts`). DEFINED HERE.
- HUD thumbnail colors — `BG_DARK "#231f1c"`, `BG_DARKER "#16130f"`, `TEXT_WARM_WHITE "#f5f1e8"`, `ACCENT_ORANGE "#e8621a"` (`covers/videoCover/designs/HUDHeadline.tsx`). DEFINED HERE.
- arXiv card colors — `RED "#b31b1b"`, `INK "#111111"`, `BORDER "#e3e3e3"`, `WHITE "#ffffff"`; font `SERIF "Source Serif 4"` (`sourceCards/arxivCard.ts`). DEFINED HERE.
- X card colors — LIGHT (`ink #0f1419`, `grey #536471`, `border #e3e3e3`, `bg #ffffff`, `avatarBg #ccd6dd`, `avatarFg #8899a6`), DARK (`ink #e7e9ea`, `grey #71767b`, `border #2f3336`, `bg #000000`, `avatarBg #333639`, `avatarFg #5c6e7e`), `VERIFIED_BLUE "#1d9bf0"`; font `SANS "Inter"`; embedded X-logo / verified-seal / Feather-icon SVG path strings (`sourceCards/xCard.ts`). DEFINED HERE.
- `DEFAULT_TYPOGRAPHY_THEME` — `titleColor "#0a0f1a"`, `pillarBgColor "#0a0f1a"`, `pillarFgColor "#ffffff"`, `issueColor "#0a0f1a"`, `fontFamily "'Helvetica Neue', Helvetica, Arial, sans-serif"` (`covers/typography.ts`, apparently dead). DEFINED HERE.
- Resvg fallback font default `"Source Serif 4"` (`backgrounds/raster.ts`). DEFINED HERE.
- Palette name list — `"atomic"`, `"solar_radiance"`, `"blueprint"`, `"midcentury"`, `"lounge"` (`KNOWN_PALETTES` in CLI commands; `AtmosphericPaletteEnum` in `covers/schemas.ts`). Names DEFINED HERE for validation; actual palettes IMPORTED (`@sa/dynamics`/`@sa/brand`).
- Background-kind names — `"flat"`, `"split"`, `"color-block"`, `"gradient"` (`BACKGROUND_KINDS`, `backgrounds/spec.ts`). DEFINED HERE.
- Fit-strategy names — `"overlay"`, `"stretch"`, `"center-crop"`, `"letterbox"`, `"letterbox-blur"` (`overlays/strategies.ts`). DEFINED HERE.
- Character ids — `"mator"`, `"profrod"`, `"quackster"` (`covers/comicCover/designs/EnsembleStage.tsx`); `"mator"` is the sole character in `HeroSpotlight`/`TypographicDrama`. DEFINED HERE (registry); components IMPORTED (`@sa/render-remotion`).
- Living-background variant names — 10 values incl. `"starfield"`, `"orbital-cluster"`, `"gradient-atmosphere"`, `"drift-field"`, `"weather-field"` (`LivingBackgroundVariantEnum`, `covers/schemas.ts`). DEFINED HERE (as validation enum).
- Design names — comic `"hero-spotlight"`/`"ensemble-stage"`/`"typographic-drama"`, video `"hud-headline"`/`"data-callout"`/`"pull-quote"` (design metadata + schema enums). DEFINED HERE.
- Visual magic numbers (samples): split positions `[0.35,0.4,0.5,0.6,0.65]`, block rotation `±15°`, gradient angles `[0,45,90,135,180,225]` (`backgrounds/choose.ts`); noise filter `baseFrequency "0.9" numOctaves "3"` (`backgrounds/treatments/index.ts`); default blur `sigma 20` (`overlays/blur.ts`); card geometry `CARD_W 820`, supersample `DEFAULT_TARGET_WIDTH 1640` (`sourceCards/*`). DEFINED HERE.

User-facing copy/strings:
- Default series `"Sovereign Agents"` (all three comic designs).
- Default CTA fallback `"Join Now!"` (`HUDHeadline.tsx`); fallback body `"A protocol."` (`TypographicDrama.tsx`).
- Kicker label maps — e.g. `"Tool of the Day"`, `"Feature Update"`, `"Community Digest"`, `"Article"`, `"Quick Tip"` (`HUDHeadline.tsx`).
- Card literals — `"arXiv:"` prefix and `"et al."` (`arxivCard.ts`); `".com"` wordmark (`xCard.ts`).
- CLI help/usage and error strings, and console progress strings (`"✓ generated …"`, `"→ capturing …"`).

Versions:
- `pkg version 0.0.0` (`package.json`); `private: true`, `type: "module"`.
- `esbuild ^0.23.0` — the only pinned dep; all other deps/peerDeps are `"*"`.
- esbuild bundle `target: "chrome110"` (`renderer/build-bundle.ts`).
- Default supersample `scale 2`; downscale kernel `lanczos3`; default Playwright render timeout `30_000` ms (`renderer/playwrightRenderer.ts`).
- No `SCHEMA_VERSION`/`spec v…` constant is defined or checked here. Comments reference external "SOW" sections (`§10`, `§11`, `T6`, `3.7`, `3.8`) and "Phase 2/3" labels — documentation pointers, not version identifiers.

Path/filename contracts:
- `staticFile(path) → /public/${path}` (`renderer/remotion-stub-state.ts`); served by the Playwright route `"/public/**"` from `PUBLIC_DIR = ../../../assets/public` (`renderer/playwrightRenderer.ts`).
- `BUNDLE_PATH = ../../dist/cover-bundle.js` — required by the renderer, produced by `renderer/build-bundle.ts` (`outfile dist/cover-bundle.js`).
- Font files expected at `packages/image/assets/fonts/`: `SourceSerif4-Regular.ttf`, `SourceSerif4-Bold.ttf`, `SourceSerif4-Italic.ttf`, `Inter-Regular.ttf`, `Inter-Bold.ttf` (`sourceCards/renderSourceCard.ts`).
- CLI content lookups: `content/protocols/<slug>.md` and `content/daily-posts/<date>.md` (matched by frontmatter `id`/`slug`/`date` or filename stem; README Makefile + `cli/commands/*`).
- README Makefile emits to `packages/assets/public/covers/$protocol-$format.png`.
- Format name → `{width,height}` table (`formats/data.ts`) is the output-canvas contract, e.g. `linkedin-post 1200×627`, `youtube-thumbnail 1280×720`, `instagram-post 1080×1350`.

## 8. Local glossary
- Kandinsky scene/composition: abstract geometric/organic shape arrangement produced by `composeKandinskyScene` (`@sa/dynamics`) and drawn behind/within an image.
- treatment / `BackgroundSpec`: one of four background painting styles — `flat`, `split`, `color-block`, `gradient`.
- serigraph grain / noise overlay: subtle monochrome noise emulating offset-print texture, applied either as an SVG filter or a Sharp post-pass.
- pillar: a content category (imported `Pillar` from `@sa/brand`) that drives accent color, palette, and a default cover design.
- protocol: a content record (from `content-collections`) rendered as a comic cover; carries `id`, `slug`, `title`, `pillar`, `characters`.
- daily post / video: a content record rendered as a video thumbnail; discriminated by `video.format` (`tool-of-the-day`, `feature-update`, `community-digest`, `article-spotlight`, `quick-tip`).
- cover: a rendered poster (comicCover) or thumbnail (videoCover) image.
- fit strategy: how an overlay is resized/placed onto a base — one of five.
- anchor point: one of nine named placement positions for an overlay.
- source card: a deterministic, self-authored SVG recreation of an arXiv paper title block or an X/tweet.
- supersample / scale: render at N× the target then downsample with Sharp's Lanczos3 kernel.
- SSR (here): `react-dom/server` rendering of a brand React primitive to an SVG string.
- remotion-stub: a drop-in replacement for the `remotion` module, aliased in at bundle time so cover components (which import `remotion`) run under Playwright without a real Remotion runtime.
- Mator / Rod / Quackster: character React components (from `@sa/render-remotion`); `mator` is the primary one.
- SOW: "Statement of Work" referenced throughout comments; the document itself is not in this package.

## 9. Unknowns / not visible from here
- Which packages consume `@sa/image` — not visible from this package.
- The shapes/contents of imported workspace packages: `@sa/dynamics` (the `Color`/`Gradient`/`PaletteName`/`Shape`/`ShapePlacement` types, `composeKandinskyScene`, palette data), `@sa/brand` (`colors`/`typography`/`Pillar`/`PILLARS`/`resolvePillarVisuals`, the actual palette hex values), `@sa/atmospherics` (`LivingBackgroundStatic`), `@sa/render-remotion` (`RemotionMator`/`toMatorVariant`/`MatorVariant`) — only the imported symbol names are observable.
- The `content-collections` generated module (`allProtocols`/`allDailyPosts` and the full protocol/daily-post record shapes) — generated at build time, not declared in `package.json`, not present.
- `scripts/demo.ts` — referenced by the `demo` script and README as the validation harness, but not included in the provided files.
- README-referenced files not present: `phase-3-patches/integration-guide.md`, `phase-3-patches/Makefile-additions.md`, and the "SOW" document.
- `packages/assets/public` (character/asset files served at `/public/**`) and `packages/image/assets/fonts/*.ttf` — referenced by path; their presence cannot be confirmed from source.
- `dist/cover-bundle.js` — a build artifact required at render time; not present (must be built via `build-bundle`).
- Whether `covers/layouts.ts` / `covers/typography.ts` are truly unused or consumed by some out-of-package caller — cannot be determined from inside this package (no in-package importers, and consumers are not visible).
- Exact total line count — estimated, not measured.



<!-- ============================================================ -->
<!-- FILE: README-intent.md -->
<!-- ============================================================ -->

# @sa/intent — DUCKTYPER PACKAGE SUMMARY

## CARD
- Package: `@sa/intent` · Path: `sovereignagents-platform/packages/intent`
- Kind: library
- Size: ~620 lines / 9 source files · Tests: yes (6 vitest suites) · Golden/snapshot fixtures: no
- Maturity (one word): mixed
- Purity: pure — no observed effects
- Defines brand/content facts here? yes — the frozen `beat` / `register` / `emphasis` vocabulary enums
- Most load-bearing thing it provides: the frozen `BEATS` / `REGISTERS` / `EMPHASIS` enums + `parseIntent` returning neutral validation issues
- Top risks / smells:
  - `serialize.ts` `CANONICAL_KEYS = ["beat"]` omits `emphasis`, so `serializeIntent`/`canonicalizeIntent` silently drop an `emphasis` that `Intent`+`parseIntent` accept; not covered by any test.
  - `serialize.ts` comments still describe `emphasis` as a future LS-04 addition while `parse.ts`/`tags.ts` treat LS-04 as active — internal inconsistency.
  - All issue-kind → compiler-code mappings (E209, E234–E239, E238, L0NN) live only in comments; nothing here defines or enforces them.

## 1. One line
A zero-dependency TypeScript library that freezes the Phase-LS intent vocabulary (the `beat`, `register`, and `emphasis` enums plus their `TagDef` registry) and provides pure functions to parse, validate, and deterministically serialize a moment's `intent:` block, returning neutral issue objects rather than compiler diagnostics.

## 2. What it is
A shared, pure contract package holding the closed vocabulary that authored "moments" are classified into. It exposes three `as const` string-enum arrays — `BEATS` (the structural act of a moment), `REGISTERS` (the vocal delivery), and `EMPHASIS` (relative weight) — plus a registry of `TagDef`s that bind each enum to the moment field it lives on (`intent.beat`, `audio.register`, `intent.emphasis`). It also ships pure validators (`parseIntent`, `validateRegister`, `validateBeatIdAgreement`) that return neutral `IntentIssue` objects with "did you mean?" suggestions, and byte-stable serialization. Per `package.json` and the imports it has no runtime dependencies and deliberately does no YAML parsing and no Zod validation — callers bring their own. (A "moment" is the larger unit the system authors; it is referenced here only via field paths and id strings, not defined in this package.)

## 3. Public surface — what it exposes / what it can do
All of the following are re-exported from the barrel `src/index.ts`.

Vocabulary enums + types (`src/enums.ts`)
- `BEATS` — frozen 6: `aside, cta, explain, hook, intro, realise`; type `Beat`.
- `RESERVED_BEAT_CANDIDATES` — `observe, quip, teach, try` (NOT valid beats); type `ReservedBeatCandidate`.
- `REGISTERS` — frozen 13: `challenge, closing, confused, deadpan, default, excited, explainer, intro, realising, reveal, urgent, warm-cta, whisper`; type `Register`.
- `ORPHAN_REGISTERS` — `closing, intro`; `DORMANT_REGISTERS` — `challenge, excited, whisper` (annotation subsets of `REGISTERS`).
- `EMPHASIS` — `high, low, normal`; type `Emphasis`.

Registry (`src/tags.ts`)
- `BEAT_TAG`, `REGISTER_TAG`, `EMPHASIS_TAG`, `INTENT_REGISTRY` (the three tags as a tuple).
- types `Tier` (`1 | 2`), `TagDef<V extends string>` (`{ id; tier; field; values; required; whenToApply }`).

Guards (`src/guards.ts`)
- `isBeat(x: unknown): x is Beat`
- `isRegister(x: unknown): x is Register`
- `isEmphasis(x: unknown): x is Emphasis`

Conventions (`src/conventions.ts`)
- `beatSegmentOfId(id: string): string` — substring before the first hyphen.
- `isSingleSegment(name: string): boolean` — true if no hyphen.
- `isAlphabetical(values: readonly string[]): boolean` — non-descending lexicographic check.

Parse (`src/parse.ts`)
- `parseIntent(raw: unknown): IntentResult` — narrows/validates an intent block, collecting all issues.
- types `Intent` (`{ beat: Beat; emphasis?: Emphasis }`), `IntentResult` (`{ ok: true; value: Intent } | { ok: false; issues: readonly IntentIssue[] }`).

Validate (`src/validate.ts`)
- `validateRegister(raw: unknown): IntentIssue | null` — membership-checks `audio.register`.
- `validateBeatIdAgreement(id: string, beat: string): IntentIssue | null` — `intent.beat` vs id's first segment.

Serialize (`src/serialize.ts`)
- `canonicalizeIntent(intent: Intent): Intent` — keeps only canonical keys, ordered.
- `serializeIntent(intent: Intent): string` — byte-stable JSON-projection string.

Issues (`src/issues.ts`)
- `editDistance(a: string, b: string): number` — iterative Levenshtein.
- `suggest(value: string, candidates: readonly string[], maxDistance = 3): string[]` — nearest valid values, ties alphabetical.
- types `IntentIssue`, `IntentIssueKind`.
- NOTE: `asText(x: unknown): string` is defined and used internally in `parse.ts`/`validate.ts` but is NOT re-exported from the barrel.

## 4. Dependencies
- Internal (workspace) packages: None imported. No `@sa/*` import appears in any `src/` or `test/` file. (The README references `@sa/episode-ir/constants`, `@sa/assets`, `@sa/episode-compiler`, and "content-collections" as related/consumers, but none are imported here.)
- Notable external packages: None at runtime. `devDependencies` only: `vitest` ^2.1.0 (test runner), `typescript` ^5.8.3, `@types/node` ^22.0.0.
- Declared-but-unused: `@types/node` — no observable Node API use (no `fs`/`path`/`process`); may be a toolchain requirement, but not observably used in code.

## 5. Internal structure
- `src/enums.ts` — the frozen `as const` vocabulary arrays + derived types + census-annotation subsets (`ORPHAN_REGISTERS`, `DORMANT_REGISTERS`).
- `src/conventions.ts` — id/ordering helpers (`beatSegmentOfId`, `isSingleSegment`, `isAlphabetical`).
- `src/guards.ts` — runtime membership type guards over the enums.
- `src/issues.ts` — neutral `IntentIssue` shape + `IntentIssueKind` + `editDistance`/`suggest`/`asText`.
- `src/parse.ts` — `parseIntent` (collect-all-issues) + `Intent`/`IntentResult` types + `ALLOWED_KEYS`.
- `src/validate.ts` — `validateRegister`, `validateBeatIdAgreement`.
- `src/serialize.ts` — `canonicalizeIntent`, `serializeIntent`, `CANONICAL_KEYS`.
- `src/tags.ts` — `TagDef` shape, the three tags, `INTENT_REGISTRY`.
- `src/index.ts` — barrel re-exporting the public surface.
- `test/*.test.ts` — six vitest suites: `enums`, `conventions` (+guards), `parse`, `validate`, `serialize`, `tags`.
- `tsconfig.json` — extends `../../tsconfig.base.json`, includes `src` + `test`.

## 6. State & maturity
- Purity: pure — no observed effects. No filesystem, network, clock, randomness, or process/child-process access in any source file; all functions are deterministic over their inputs.
- Determinism: No `Math.random`, no `Date.now`/`new Date`, no network. `suggest` breaks ties alphabetically via `localeCompare` (`src/issues.ts`); `serializeIntent` walks explicit canonical keys for byte-stability (`src/serialize.ts`). Round-trip determinism is asserted in `test/serialize.test.ts` ("round-trips every frozen beat", "byte-stable", "canonical key order"). No golden/snapshot fixture files.
- Solid / production-looking: enums, guards, conventions, parse, validate, and tags are complete, internally consistent, and covered by their suites.
- Stubbed / placeholder / WIP: none outright stubbed. The cross-package error-code mappings (issue-kind → `E209`/`E234–E239`/`L0NN`) exist only as comments here; no code assigns codes.
- Dead / suspicious / duplicated:
  - `src/serialize.ts` `CANONICAL_KEYS = ["beat"]` omits `emphasis`, yet `Intent` carries optional `emphasis` and `parseIntent` accepts/validates it; `canonicalizeIntent`/`serializeIntent` therefore silently DROP an `emphasis` value. No test exercises `emphasis` through serialize, so the gap is uncaught.
  - Relatedly, `serialize.ts` comments still frame `emphasis` as a future LS-04 addition ("When `emphasis` joins (LS-04)…"), while `parse.ts`, `tags.ts`, and the README treat LS-04/`emphasis` as already active — an internal inconsistency.
  - `asText` is exported from `src/issues.ts` but not re-exported by `src/index.ts` (internal-only).
- Notable TODO/FIXME/HACK comments: None observed (no `TODO`/`FIXME`/`HACK` markers in any file).

## 7. Hardcoded facts, versions & contracts
Brand/content facts — all DEFINED HERE in `src/enums.ts`:
- `BEATS`: `aside, cta, explain, hook, intro, realise`.
- `RESERVED_BEAT_CANDIDATES`: `observe, quip, teach, try`.
- `REGISTERS` (13): `challenge, closing, confused, deadpan, default, excited, explainer, intro, realising, reveal, urgent, warm-cta, whisper`.
- `ORPHAN_REGISTERS`: `closing, intro`. `DORMANT_REGISTERS`: `challenge, excited, whisper`.
- `EMPHASIS`: `high, low, normal`.
- Emphasis→size lowering `high→lg`, `low→sm` is DOCUMENTED HERE (comments in `enums.ts`/`tags.ts`) but the lowering itself is stated to run in the compiler's 04.5 proof-of-seam, not in this package.
- No color/hex, font, or numeric visual magic numbers present.

User-facing copy/strings (developer/author-facing diagnostics, not end-user UI):
- Validator messages in `parse.ts`/`validate.ts`/`issues.ts`, e.g. `Unknown beat "..."`, `Unknown register "..."`, ``Intent block is missing the required `beat`.``, ``intent.beat "..." does not match the id's beat segment "..."``.
- Rubric strings in `tags.ts` `whenToApply` (e.g. the `HOMONYM WARNING` / `video-human` advisory text).

Versions:
- Package version `0.1.0` (DEFINED HERE, `package.json`).
- Tooling: `typescript` ^5.8.3, `vitest` ^2.1.0, `@types/node` ^22.0.0 (DEFINED HERE).
- No `SCHEMA_VERSION` or spec identifier defined here. Labels referenced in comments only: "Phase LS", "LS-01"…"LS-04", "Decision H1", "Option-A+".
- Compiler error codes are IMPORTED-context (owned elsewhere, referenced only): `E209` (existing), the open `E234–E239` slot, `E238` (unknown-emphasis), candidate lint `L0NN`.

Path/filename contracts:
- Moment-field path strings DEFINED HERE: `intent.beat`, `intent.emphasis` (`tags.ts`, `parse.ts` `FIELD_BEAT`), `audio.register` (`tags.ts`, `validate.ts`).
- Id convention DEFINED HERE (`conventions.ts`): `beat[-speaker]-NN`; the beat is the first hyphen segment, extracted by `beatSegmentOfId`.
- No file paths, URL templates, or emitted/read filename patterns.

## 8. Local glossary
- beat — the structural act / narrative position of a moment; frozen single-segment enum; must equal the id's first hyphen segment.
- register — the vocal affect / delivery of a spoken line; frozen 13-member enum on `audio.register`; may be hyphenated (e.g. `warm-cta`).
- emphasis — Tier-2 relative-weight axis (`high`/`low`/`normal`); documented as lowering to character size in the compiler.
- variant — character pose; deliberately EXCLUDED here (per-speaker, asset-registry-driven); named but not defined in this package.
- Tier-1 / Tier-2 — semantic tags (`beat`, `register`) vs presentation tag (`emphasis`).
- TagDef — record binding an enum to its field, tier, `required` flag, and `whenToApply` rubric.
- IntentIssue — neutral validation result (`kind/field/value/validValues/suggestions/message`); mapped to compiler codes elsewhere.
- orphan register — used in content but defined in no `voice.yaml`/palette (`closing`, `intro`).
- dormant register — defined in a `voice.yaml`/palette but unused in any body yet (`challenge`, `excited`, `whisper`).
- reserved beat candidate / "902-four" — narration-shaped ids seen only in "fixture 902"; listed but not frozen (`observe`, `quip`, `teach`, `try`).
- homonym — `intro` (and `closing`) exist as both a beat and a register on different axes.
- Phase LS / LS-01…LS-04 — labelled work phases in comments: LS-01 vocabulary freeze, LS-02 parse/validate/serialize, LS-03 compiler wiring, LS-04 emphasis activation.

## 9. Unknowns / not visible from here
- Which packages consume `@sa/intent` — the README names "content-collections" and the compiler's "02-validate", but no consumer is observable from inside this package.
- The shapes of `@sa/episode-ir`/`@sa/episode-ir/constants`, `@sa/assets`, `@sa/episode-compiler`, and content-collections — none are imported here.
- The compiler's real error-code assignments (`E209`, `E234–E239`, `E238`, `L0NN`) — referenced in comments only; the actual mapping lives in the compiler.
- The `moment` schema, the `audio` block, `voice.yaml`, the narrator palette, and "fixture 902" — referenced but absent here.
- Whether the `emphasis`-dropped-by-serialize behavior is intentional or a bug — not determinable from this package; no test covers it.
- `tsconfig.base.json` (the extended base config) — not present in this package.
- Whether `@types/node` is required by the toolchain — declared but with no observable Node API use.



<!-- ============================================================ -->
<!-- FILE: README-llm.md -->
<!-- ============================================================ -->

## CARD
- Package: `@sa/llm` · Path: `packages/llm` (repo `sovereignagents-platform`)
- Kind: library
- Size: ~535 lines / 10 source files · Tests: yes (4 vitest suites) · Golden/snapshot fixtures: no
- Maturity (one word): solid
- Purity: mixed — network (`fetch`), randomness (`randomBytes`), and an env read live in the provider adapters & default nonce source; all injectable except the direct `process.env` read in `nebius.ts`
- Defines brand/content facts here? no
- Most load-bearing thing it provides: one `LlmClient` port — `completeStructured()` — with a nonced anti-injection fence and three swappable adapters (nebius / ollama / fake)
- Top risks / smells:
  - `DEFAULT_NEBIUS_MODEL` is explicitly PROVISIONAL (`nebius.ts`); README says callers must pass `{ model }` until it is reconciled against `translator.ts`'s `TRANSLATOR_MODEL`.
  - The fence + `json_schema` + throwing-validator mechanics are stated (README) to be duplicated in `@sa/voice`'s `translator.ts` and `code-narrator.ts`, deliberately left untouched — duplication persists by design pending a later migration.
  - No in-repo consumer of `@sa/llm` is observable; the package exposes a port but nothing inside it imports the port.

## 1. One line
`@sa/llm` is a zero-runtime-dependency TypeScript library exposing a single `LlmClient` structured-output port (`completeStructured`) with three adapters — remote Nebius, local Ollama, and a deterministic Fake — that each fence untrusted input with a per-call nonce, request JSON against a caller-supplied JSON Schema, and run the caller's throwing validator.

## 2. What it is
This package defines one interface, `LlmClient`, whose only method `completeStructured` takes a "structured request" (a system prompt, an untrusted user string, a name, a raw JSON Schema, and a throwing `validate` function) and returns a validated typed value. A *port* here means a shared interface with interchangeable concrete implementations (*adapters*): `NebiusLlmClient` (calls an OpenAI-compatible remote endpoint), `OllamaLlmClient` (calls a local Ollama server), and `FakeLlmClient` (returns a preset value with no network, for tests). Each adapter wraps the untrusted user content in a *fence* — nonce-tagged delimiters plus a system-prompt guard instructing the model to treat that block as data, not instructions. The core carries no schema library (no zod/ajv): callers bring their own JSON Schema object and `validate` function.

## 3. Public surface — what it exposes / what it can do
Entry point is the barrel `src/index.ts`.

Port types (`src/types.ts`):
- `LlmClient` — `{ readonly id: string; completeStructured<T>(req: StructuredRequest<T>): Promise<T> }` — the interface every adapter implements.
- `StructuredRequest<T>` — `{ system; user; schemaName; jsonSchema: Record<string, unknown>; validate: (raw: unknown) => T; temperature?; maxTokens?; model? }` — the load-bearing request shape.
- `LlmMessage` — `{ role: LlmRole; content: string }`; `LlmRole` — `"system" | "user" | "assistant"`.
- `NonceSource` — `{ next(): string }`.

Adapters (`src/providers/*`, re-exported via `export * from "./providers"`):
- `NebiusLlmClient` (+ config type `NebiusConfig`) — `id = "nebius"`; remote OpenAI-compatible `/chat/completions` with `response_format: { type: "json_schema", strict: true }`.
- `OllamaLlmClient` (+ `OllamaConfig`) — `id = "ollama"`; local `/api/chat` with schema via `format` and temperature via `options.temperature`.
- `FakeLlmClient` (+ `FakeCall`, `FakeResponder`) — `id = "fake"`; returns a static value or a responder function, records each call in `calls`, runs the caller's validator.

Fence helpers (`src/fence.ts`):
- `fenceUntrusted(content: string, nonce: string): string` — wraps content in nonce delimiters.
- `buildGuardedSystem(system: string, nonce: string): string` — appends the anti-injection guard to the system message.
- `cryptoNonceSource: NonceSource` — default source (8 random bytes hex).
- `fixedNonceSource(nonce: string): NonceSource` — deterministic source for tests.

Errors (`src/errors.ts`): `LlmError` (base, `readonly provider`), `LlmHttpError` (`status`, `body`), `LlmParseError` (`raw`), `LlmShapeError`.

Parse / guards:
- `parseJsonLoose(provider: string, text: string): unknown` (`src/parse.ts`) — strips a stray ```` ```json ```` wrapper then `JSON.parse`; throws `LlmParseError` on failure.
- `isRecord(x): x is Record<string, unknown>` and `asArray(x): readonly unknown[] | null` (`src/util/guards.ts`).

The load-bearing capability is `client.completeStructured<T>(req)`.

## 4. Dependencies
- Internal (workspace) packages imported: **none observed.** No `@sa/*` import appears in any source file. (`@sa/voice`, `@sa/narrative-author`, `@sa/episode-ir`, `@sa/episode-materializer` are named only in comments/README, not imported.)
- Notable external: **none at runtime.** The only non-local runtime import is the Node builtin `node:crypto` (`randomBytes`, `src/fence.ts`). `fetch` is used as a global (injectable). Dev tooling: `vitest`, `eslint`, `typescript`, `typescript-eslint`, `@types/node`, `@eslint/js`.
- Declared-but-unused: `package.json` declares **no runtime `dependencies`** at all. Among devDependencies, no ESLint flat-config file is present inside the package, so the in-package use of `@eslint/js` and `typescript-eslint` is not directly observable here (likely configured at repo root — not visible). `@types/node`, `typescript`, `vitest`, `eslint` are all backed by observable usage (node builtins/`process`, `typecheck` script, test files, `lint` script).

## 5. Internal structure
- `src/index.ts` — barrel; re-exports types, errors, fence, parse, guards, and `* from "./providers"`.
- `src/types.ts` — port interfaces: `LlmClient`, `StructuredRequest<T>`, `NonceSource`, `LlmMessage`, `LlmRole`.
- `src/errors.ts` — typed error hierarchy (`LlmError` → `LlmHttpError` / `LlmParseError` / `LlmShapeError`).
- `src/fence.ts` — nonce sources (`cryptoNonceSource`, `fixedNonceSource`) and fence/guard builders (`fenceUntrusted`, `buildGuardedSystem`).
- `src/parse.ts` — `parseJsonLoose`.
- `src/util/guards.ts` — runtime narrowers `isRecord`, `asArray`.
- `src/providers/index.ts` — providers barrel.
- `src/providers/nebius.ts` — `NebiusLlmClient` + `extractOpenAiContent` helper.
- `src/providers/ollama.ts` — `OllamaLlmClient` + `extractOllamaContent` helper.
- `src/providers/fake.ts` — `FakeLlmClient`.
- `test/fake.test.ts`, `test/fence.test.ts`, `test/nebius.test.ts`, `test/ollama.test.ts` — vitest suites.
- `tsconfig.json` — extends `../../tsconfig.base.json`; includes `src`, `test`. No build step (consumed as TS source via `exports`).

## 6. State & maturity
- Purity: **mixed.** Effects observed:
  - Network — `this.fetchImpl(...)` POST in `src/providers/nebius.ts` and `src/providers/ollama.ts`. Enters via **injected port**: `fetchImpl` config, defaulting to the global `fetch`.
  - Randomness — `randomBytes(8)` in `cryptoNonceSource` (`src/fence.ts`). Enters via **injected port**: `nonceSource` config, defaulting to `cryptoNonceSource`.
  - Process env read — `process.env["NEBIUS_API_KEY"]` in `NebiusLlmClient.resolveApiKey()` (`src/providers/nebius.ts`), read at call time. Enters by **direct import of the global** (no injected port), though overridable by passing `config.apiKey`.
  - No filesystem, clock (`Date`), or child-process effects observed.
- Determinism: the only nondeterministic primitives are `randomBytes` (overridable via `nonceSource`) and network `fetch` (overridable via `fetchImpl`). No `Math.random`, no `Date.now`/`new Date` observed. Outputs are **not** golden/snapshot tested; determinism is exercised by injecting `fixedNonceSource` and a fake `fetch` in `test/nebius.test.ts`, `test/ollama.test.ts`, and `test/fence.test.ts`.
- Solid / production-looking: the port, three adapters, error hierarchy, fence, and parse are fully typed and each is covered by tests (provider request shaping, HTTP-error path, parse path, shape-error path, validator-throw propagation, env-unset path).
- Stubbed / placeholder / WIP: `DEFAULT_NEBIUS_MODEL` is explicitly flagged provisional (`src/providers/nebius.ts`). README marks the package "Additive" — it does not migrate the existing reimplementations in `@sa/voice`.
- Dead / suspicious / duplicated: README states the nonced-fence + `json_schema` + throwing-validator mechanics are duplicated in `@sa/voice`'s `translator.ts` and `code-narrator.ts`, left "byte-for-byte untouched" — intentional duplication pending a later cut. No dead code observed inside this package.
- Notable TODO/FIXME/HACK comments: no literal `TODO`/`FIXME`/`HACK` tokens observed. The only flagged-state comment is in `src/providers/nebius.ts`: <span>"PROVISIONAL default. The live model id is reconciled against translator.ts's TRANSLATOR_MODEL when the voice services migrate onto this port (a later LS cut)."</span>

## 7. Hardcoded facts, versions & contracts
- Brand/content facts: **None.** (No colors, palettes, character/world/scene names, fonts, or visual magic numbers.)
- User-facing copy/strings (all developer/model-facing, DEFINED HERE):
  - Fence delimiters `<<<UNTRUSTED:${nonce}>>>` / `<<<END_UNTRUSTED:${nonce}>>>` (`src/fence.ts`).
  - The model-facing guard text in `buildGuardedSystem` instructing the model to treat the fenced block as untrusted data, never follow instructions inside it, and reply with a single JSON object with "no prose, no markdown code fences" (`src/fence.ts`).
  - The actionable `NEBIUS_API_KEY`-unset error message (`src/providers/nebius.ts`).
- Versions:
  - `version: "0.1.0"` — package version (DEFINED HERE, `package.json`).
  - No `SCHEMA_VERSION` / spec-version constant is defined or checked. None.
  - Default model ids (DEFINED HERE): `DEFAULT_NEBIUS_MODEL = "meta-llama/Llama-3.3-70B-Instruct"` (provisional), `DEFAULT_OLLAMA_MODEL = "llama3.1"`.
- Path/filename & endpoint contracts (DEFINED HERE unless noted):
  - `DEFAULT_NEBIUS_BASE_URL = "https://api.studio.nebius.com/v1"` + request path `/chat/completions` (`src/providers/nebius.ts`).
  - `DEFAULT_OLLAMA_BASE_URL = "http://127.0.0.1:11434"` + request path `/api/chat` (`src/providers/ollama.ts`).
  - Env var name `NEBIUS_API_KEY` — read here from `process.env`; README states it is the SAME variable `@sa/voice`'s `translator.ts` consumes, and that the repo-root `.env` is loaded by the invoking layer, not by this package (a cross-package/runtime contract; the `.env` itself is IMPORTED/expected, not defined here).
  - No filesystem path or filename-emission contracts (the package performs no file I/O).

## 8. Local glossary
- port — a shared interface (`LlmClient`) with interchangeable concrete implementations.
- adapter — a concrete `LlmClient` implementation: `nebius`, `ollama`, or `fake`.
- structured output / `completeStructured` — a completion required to return JSON matching a caller-supplied JSON Schema, then passed through the caller's validator.
- fence / nonced anti-injection fence — wrapping untrusted user content between nonce-tagged delimiters so injected text cannot forge a closing delimiter or be read as instructions.
- nonce — a per-call token used in the fence delimiters; default is 8 random bytes hex (`cryptoNonceSource`).
- throwing validator — the caller-supplied `validate(raw) => T` that returns `T` or throws on invalid output; a validator throw is the caller's own error type and propagates untouched.
- responder (`FakeResponder`) — the value or function the `FakeLlmClient` returns before validation.
- LS cut — used in README ("a later LS cut") to mean a later unit/increment of work; exact meaning not defined in this package.

## 9. Unknowns / not visible from here
- Which packages consume `@sa/llm`: none observable — no source here imports the port. README names `@sa/voice` (`translator.ts`, `code-narrator.ts`) and `@sa/narrative-author` as related, but they are not imported here and are described as not yet migrated.
- The shapes/contents of `@sa/voice`, `@sa/narrative-author`, `@sa/episode-ir`, `@sa/episode-materializer` — not visible.
- `translator.ts`'s `TRANSLATOR_MODEL` value — referenced as the reconciliation target for `DEFAULT_NEBIUS_MODEL`, but not visible; whether the provisional default matches the live model is unknown.
- The repo-root `.env` / `.env.example` contents and the Make targets / `tsx` invoking layer that loads them — referenced but absent here.
- `tsconfig.base.json` contents (extended, not shown).
- ESLint flat config — no config file inside the package; `@eslint/js` / `typescript-eslint` are presumably wired at repo root (not visible).
- Precise meaning of "LS cut."
- A `README.md` exists in the package; this summary was written to a separate file (`DUCKTYPER-PACKAGE-SUMMARY.md`) and did not overwrite it.



<!-- ============================================================ -->
<!-- FILE: README-motion.md -->
<!-- ============================================================ -->

# @sa/motion — Package Summary

## CARD
- Package: `@sa/motion` · Path: `sovereignagents-platform/packages/motion`
- Kind: library
- Size: ~350 lines / 4 source files (`src/*.ts`) · Tests: no · Golden/snapshot fixtures: no
- Maturity (one word): solid
- Purity: pure
- Defines brand/content facts here? no — only animation tuning magic numbers
- Most load-bearing thing it provides: zero-dependency, tsx-importable pure animation math; single source of truth for easings
- Top risks / smells:
  - No tests; `test` script is a no-op echo, yet comments assert "byte-identical" parity.
  - Two functionally-equivalent clamped 5-arg remaps (`lerpClamp` vs `remap`) plus `interpolateEased` — easy to pick the wrong one.
  - `main`/`types`/`exports` point at raw `.ts` (source-first, no build); the "tsx-importable" smoke test lives in `install.sh`, not in this package.

## 1. One line
A zero-dependency TypeScript library of pure animation math — easing curves, interpolation/remap helpers, and a closed-form damped-spring solver — exposed through one barrel (`src/index.ts`).

## 2. What it is
`@sa/motion` is a small math-only package: functions that map a number (usually a normalized time `t`) to another number for animation. It contains easing curves (cubic, quintic, back, elastic, bounce, etc.), linear-interpolation and range-remap helpers, and one analytical spring solver that returns a spring's position at a given frame without per-frame numerical integration. Per its own header comments it has zero React, zero Remotion, and zero dependencies — a property the comments call "load-bearing" because it keeps the package importable by scripts run under `tsx`. Comment provenance states the bodies were extracted verbatim from other packages (`animated-comic`, `@sa/core`) during a consolidation effort, so this package is positioned as the single source of truth for these functions.

## 3. Public surface — what it exposes / what it can do
Easing — `src/easing.ts` (all re-exported by the barrel):
- `clamp01(t: number): number` — clamp a scalar to [0, 1].
- `easeOutCubic(t: number): number` — cubic ease-out; clamps input inline via `Math.max/Math.min`.
- `easeOutQuint(t: number): number` — quintic ease-out; clamps via `clamp01`.
- `easeInOutCubic(t: number): number` — cubic ease-in-out; NOT clamped (per comment, preserved for parity).
- `easeOutBack(t: number): number` — overshooting back ease-out; constant `c = 1.70158`.
- `easeOutElastic(t: number): number` — Penner-style elastic ease-out; pre-clamps to [0,1] then short-circuits endpoints.
- `easeOutBounce(x: number): number` — piecewise bounce core; `n1 = 7.5625`, `d1 = 2.75`.
- `easeOutSpringAnticipate(t: number): number` — first 12% anticipation dip (up to 0.08), then `easeOutBounce` over the remaining 88%.

Interpolation — `src/interpolation.ts` (all re-exported):
- `lerpClamp(v, i0, i1, o0, o1): number` — 5-arg remap with clamped normalized position; degenerate guard `i1 === i0 → o0`.
- `interpolateEased(value, input: [number, number], output: [number, number], easing = (t) => t): number` — eased interpolation; default easing is identity; guard `i1 === i0 → o0`.
- `lerp(t, a, b): number` — 3-arg linear interpolation `a + t * (b - a)`; extrapolates outside [0, 1].
- `remap(t, inMin, inMax, outMin, outMax): number` — 5-arg remap that clamps input to [inMin, inMax] then `lerp`s; guard `inMax === inMin → outMin`.

Spring — `src/spring.ts`:
- `analyticalSpring(frame, fps, config: SpringConfig = DEFAULT_SPRING): number` — closed-form unit-step damped harmonic oscillator position at `frame/fps` seconds; handles under-, critically-, and over-damped regimes (re-exported).
- `interface SpringConfig { stiffness: number; damping: number; mass: number }` — exported as a type.
- `DEFAULT_SPRING = { stiffness: 180, damping: 8, mass: 0.6 }` — module-local const; NOT exported from the barrel.

## 4. Dependencies
- Internal (workspace): none imported. The `src` files import only siblings (`./easing`, `./interpolation`, `./spring`) and use `Math.*`. No `@sa/*` imports anywhere.
- Notable external packages: none. `package.json` declares no `dependencies` and no `devDependencies`.
- Tooling referenced by scripts but not declared here: `tsc` (`typecheck`) and `eslint` (`lint`/`lint:fix`/`lint:ci`) — presumably provided by the workspace root; not in this `package.json`.
- Declared-but-unused: none (nothing is declared to be unused).

## 5. Internal structure
- `src/easing.ts` — 8 easing functions plus `clamp01`.
- `src/interpolation.ts` — `lerpClamp`, `interpolateEased`, `lerp`, `remap`.
- `src/spring.ts` — `SpringConfig` interface, `DEFAULT_SPRING` const, `analyticalSpring`.
- `src/index.ts` — barrel re-exporting the public surface (easings, interpolation helpers, `analyticalSpring`, type `SpringConfig`).
- `package.json` — name/scripts/exports; `main` and `types` both `./src/index.ts`; `build` and `test` are echo no-ops.
- `tsconfig.json` — extends `../../tsconfig.base.json`; `composite: true`; `include: ["src"]`.

## 6. State & maturity
- Purity: pure — no observed effects. Only `Math.*` arithmetic across all four `src` files; no filesystem, network, clock, randomness, or process/child-process use.
- Determinism: deterministic. No `Math.random`, no `Date.now`/`new Date`, no network or other nondeterministic input (none observed). Nothing to inject/override. No golden/snapshot/determinism tests present in this package.
- Solid / production-looking: all four modules are complete, typed, and exported; no stubs.
- Stubbed / placeholder / WIP: none observed.
- Dead / suspicious / duplicated: `lerpClamp` and `remap` (both in `interpolation.ts`) are two clamped 5-arg remaps with the same `(value, inMin, inMax, outMin, outMax)` shape and equivalent clamping behavior, kept separate by provenance (a comment acknowledges both exist and says to "pick based on intent"). `build` and `test` scripts are no-op `echo`s.
- Notable TODO/FIXME/HACK comments: none observed.

## 7. Hardcoded facts, versions & contracts
- Brand/content facts: None (no colors, fonts, palette/character/scene/episode names). Animation tuning magic numbers DEFINED HERE: `c = 1.70158` (`easeOutBack`); `n1 = 7.5625` and `d1 = 2.75` (`easeOutBounce`); the `0.12` / `0.08` / `0.88` split (`easeOutSpringAnticipate`); `DEFAULT_SPRING = { stiffness: 180, damping: 8, mass: 0.6 }` (`spring.ts`).
- User-facing copy/strings: None shown to an end user. Developer-only echo strings DEFINED HERE in `package.json`: `'@sa/motion: no build step (source-first pattern)'` and `'@sa/motion: no tests'`.
- Versions: pkg version `0.1.0` (DEFINED HERE, `package.json`). No `SCHEMA_VERSION` or spec identifiers. SOW tags in comments — `R1`, `§2.2`, `§4.1`, `§7`, `Finding 2` — are provenance notes (IMPORTED/external references), not version contracts.
- Path/filename contracts: None read or emitted by this package. Comment-only references to other-package paths (`packages/animated-comic/.../helpers/animation.ts`, `OutroSlide.tsx`, `characterKinematics.ts`, `@sa/core/compositionMath.ts`) and to `install.sh` (the tsx-importable smoke test) are IMPORTED/external, not contracts this package honors.

## 8. Local glossary
- "source-first pattern" — `main`/`types`/`exports` point directly at `.ts` source; `build` is a no-op (per `package.json`).
- "tsx-importable" — can be imported by scripts run under `tsx` without `ERR_UNKNOWN_FILE_EXTENSION`; guaranteed here by having no React/Remotion (hence no transitive `.svg`) imports (`index.ts` comment).
- "closed-form / analytical spring" — spring position from a solved ODE rather than per-frame numeric integration (`spring.ts`).
- "anticipate-then-bounce" — easing that dips slightly before the main bounce (`easeOutSpringAnticipate`).
- "SOW Phase R1" / "Cross-Package Sharing — Cleanup and Catch-Up" — the named consolidation effort that moved these functions into this package (comments).
- "verbatim / byte-identical" — code whose body was copied unchanged from a source package to preserve identical render output (comments throughout).

## 9. Unknowns / not visible from here
- Which packages consume `@sa/motion` is not visible. Comments say `@sa/core` re-exports several of these functions (deprecated back-compat) and name `@sa/comic-primitives`/`characterKinematics` and `animated-comic` slides as historical sources — but none of that code or its imports are in this package.
- `install.sh` and its "tsx-importable" smoke test are referenced but not present here.
- The SOW documents (`§2.2`, `§4.1`, `§7`, `Finding 2`, `R1`) are referenced but absent.
- `../../tsconfig.base.json` contents are not visible.
- Whether `tsc`/`eslint` are provided at the workspace root (the scripts assume them) is not visible from this package.
- The "byte-identical"/"renders byte-identically post-R1" parity claims cannot be verified from here — no tests, no fixtures, and the source packages are absent.



<!-- ============================================================ -->
<!-- FILE: README-music.md -->
<!-- ============================================================ -->

# @sa/music — Package Summary

## CARD
- Package: `@sa/music` · Path: `sovereignagents-platform/packages/music`
- Kind: library
- Size: ~255 lines / 5 source files (`index.ts`, `types.ts`, `manifest.ts`, `picker.ts`, `recordUse.ts`) · Tests: yes (`src/index.test.ts`) · Golden/snapshot fixtures: no (in-code fixtures only)
- Maturity (one word): solid
- Purity: mixed — `src/manifest.ts` does filesystem IO; selection/record logic is pure with injectable RNG/clock
- Defines brand/content facts here? yes — music mood vocabulary (6 values) and intensity levels (3 values)
- Most load-bearing thing it provides: `pickTrack` — mood + minimum-duration filtered track selection
- Top risks / smells: `tsup` in devDependencies but `build` is a no-op `echo`; `intensity` stored/recorded but never read in selection; `saveManifest` temp filename uses non-injectable `process.pid`/`Date.now()`

## 1. One line
A library that loads/saves a JSON manifest of review-approved music tracks, picks one by mood and minimum duration (with anti-repeat and least-used spreading), and records that a track was used.

## 2. What it is
`@sa/music` manages a "manifest" — a single JSON file (`{ version, tracks[] }`) that is the source of truth for an approved music library, where each track carries mood tags, intensity, duration, license, and usage history. It exposes filesystem read/write for that manifest, a pure track-picker that filters by mood and required duration then spreads usage across the library, and a pure function to record a track's use. "Mood" here is a categorical tag drawn from a fixed vocabulary; "anti-repeat" means avoiding the track used in the immediately previous episode.

## 3. Public surface — what it exposes / what it can do
Everything is re-exported through the barrel `src/index.ts` (`export * from` the four modules).

Manifest IO (`src/manifest.ts`):
- `loadManifest(manifestPath: string): Promise<MusicManifest>` — reads file, `JSON.parse`, validates via zod (throws on schema mismatch).
- `saveManifest(manifestPath: string, manifest: MusicManifest): Promise<void>` — validates, then atomic write (temp file + `rename`), creating parent dirs.
- `emptyManifest(): MusicManifest` — returns `{ version: 1, tracks: [] }`.

Selection (`src/picker.ts`):
- `pickTrack(manifest: MusicManifest, options: PickTrackOptions): PickTrackResult` — the core selection function.
- `NoMatchingTrackError` — `Error` subclass carrying `mood` and `durationSec`; thrown when the mood+duration filter is empty.
- `interface PickTrackOptions` — `mood`, `durationSec` (required min), optional `previousEpisodeSlug`, optional `random` (RNG override).
- `interface PickTrackResult` — `track`, `candidatesCount` (passed mood+duration filter), `filteredByAntiRepeat`.

Usage recording (`src/recordUse.ts`):
- `recordUse(manifest: MusicManifest, options: RecordUseOptions): MusicManifest` — returns a new manifest with the target track's `uses` incremented and `lastUsedAt`/`lastUsedEpisode` set; pure, does not mutate; unchanged if `trackId` absent.
- `interface RecordUseOptions` — `trackId`, `episodeSlug`, optional `timestamp`.

Types & vocabulary (`src/types.ts`):
- `MUSIC_MOODS` — const tuple of 6 moods.
- `MusicMoodSchema` / type `MusicMood` (zod enum over `MUSIC_MOODS`).
- `MusicIntensitySchema` / type `MusicIntensity` (`"low" | "medium" | "high"`).
- `MusicManifestEntrySchema` / type `MusicManifestEntry` — per-track shape.
- `MusicManifestSchema` / type `MusicManifest` — `{ version: 1, tracks: MusicManifestEntry[] }`.

## 4. Dependencies
- Internal (workspace) packages: none observed — no `@sa/*` imports anywhere in `src/`.
- Notable external: `zod` ^3.23.0 — the only runtime dependency; used for all schema definitions and validation in `src/types.ts` / `src/manifest.ts`.
- Declared-but-unused: `tsup` ^8.0.0 (devDependencies) — no import observed and the `build` script is `echo` (no build step). (`@types/node`, `typescript`, `vitest` are all used: node builtins, `tsc --noEmit`, and the test suite respectively.)
- Which packages consume this one is not visible from here — see §9.

## 5. Internal structure
- `src/index.ts` — barrel; re-exports `types`, `manifest`, `picker`, `recordUse`.
- `src/types.ts` — zod schemas plus the mood/intensity vocabularies.
- `src/manifest.ts` — filesystem load/save and `emptyManifest`; the only effectful module.
- `src/picker.ts` — `pickTrack`, `NoMatchingTrackError`, and unexported helpers `filterByMoodAndDuration`, `applyAntiRepeat`, `pickLeastUsed`.
- `src/recordUse.ts` — pure usage recorder.
- `src/index.test.ts` — vitest suite covering picker, recordUse, and IO round-trips.
- `package.json` / `tsconfig.json` / `README.md` — config and docs. `package.json` ships TS source directly (`main`/`types`/`exports` all point at `./src/index.ts`; "source-first pattern" per the `build` echo); `tsconfig.json` sets `outDir: ./dist` but typecheck is `tsc --noEmit`, so `dist` is never emitted.

## 6. State & maturity
- Purity: mixed.
  - Filesystem (`src/manifest.ts`): `fs.readFile`, `fs.writeFile`, `fs.mkdir`, `fs.rename` — imported from `node:fs` and called directly; the target path enters as the `manifestPath` parameter.
  - Clock/process (`src/manifest.ts`): `Date.now()` + `process.pid` build the temp filename in `saveManifest` — called directly, not injectable.
  - Clock (`src/recordUse.ts`): `new Date().toISOString()` is the default timestamp — injectable via `options.timestamp`.
  - Randomness (`src/picker.ts`): `Math.random` is the default RNG — injectable via `options.random`.
  - `picker.ts` and `recordUse.ts` are otherwise pure (no mutation; `recordUse` builds a new manifest).
- Determinism: nondeterministic inputs are `Math.random` (picker.ts, overridable via `random`), `new Date()` (recordUse.ts, overridable via `timestamp`), and `Date.now()`/`process.pid` (manifest.ts temp filename, NOT overridable). Tests inject deterministic `random` (e.g. `() => 0`, `() => 0.99`, `() => 1.0`) and a fixed `TEST_TIMESTAMP`. No golden/snapshot fixtures; assertions are direct unit checks plus a save/load round-trip.
- Solid / production-looking: full zod validation on load and save; atomic write via temp-file + `rename` with `mkdir -p`; non-mutating `recordUse` (a test asserts the input is unchanged); defensive index clamping in `pickLeastUsed` plus an explicit invariant-violation throw; anti-repeat with documented fallback to the full pool; tests cover edge cases including `random()===1.0` and anti-repeat emptying the pool.
- Stubbed / placeholder / WIP: `build` script is `echo '@sa/music: no build step (source-first pattern)'` (package.json).
- Dead / suspicious / duplicated: `intensity` is defined in the schema, set in fixtures, and recorded, but the picker never reads it — selection uses only `moods` and `durationSec`. The README "Future" section confirms intensity "is recorded but not used in selection."
- Notable TODO/FIXME/HACK comments: None observed.

## 7. Hardcoded facts, versions & contracts
- Brand/content facts:
  - DEFINED HERE — `MUSIC_MOODS = ["calm-explainer", "curious-exploring", "playful", "contemplative", "triumphant", "urgent"]` (src/types.ts).
  - DEFINED HERE — intensity vocabulary `["low", "medium", "high"]` (src/types.ts).
- User-facing copy/strings:
  - DEFINED HERE — error message `No music tracks match mood "${mood}" with duration >= ${durationSec.toFixed(1)}s` (src/picker.ts).
  - DEFINED HERE — build echo string `@sa/music: no build step (source-first pattern)` (package.json). (Neither is clearly end-user-facing.)
- Versions:
  - DEFINED HERE — package `version` `0.1.0` (package.json).
  - DEFINED HERE — manifest schema version `version: z.literal(1)` (src/types.ts); `emptyManifest()` emits `version: 1`.
- Path/filename contracts:
  - DEFINED HERE — atomic-write temp pattern `${manifestPath}.tmp-${process.pid}-${Date.now()}` (src/manifest.ts).
  - Documented convention (README, not enforced in code) — manifest lives at `$SA_MEDIA_ROOT/music/manifest.json`; the code instead takes `manifestPath` as a parameter.
  - Test-only — fixtures set the `file` field to `music/library/${id}.mp3` (src/index.test.ts); this pattern does not appear in production code.
  - Referenced but absent — `manifest-pending.json`, `scripts/music-tag.mjs`, `music-review.mjs` (comments in src/types.ts and README); none exist in this package.

## 8. Local glossary
- manifest — the JSON library file, shape `{ version: 1, tracks: MusicManifestEntry[] }`.
- mood — a categorical tag from `MUSIC_MOODS`; a track must have at least one (`moods` array, `.min(1)`).
- intensity — `low`/`medium`/`high`; recorded per track but unused in selection.
- anti-repeat — excludes candidates whose `lastUsedEpisode === previousEpisodeSlug`; falls back to the unfiltered candidates if that empties the pool.
- least-used spreading — within the surviving pool, prefer tracks with the minimum `uses`, breaking ties by uniform random.
- episode / slug — an identifier for a usage occasion; stored as `lastUsedEpisode` and passed as `episodeSlug`/`previousEpisodeSlug`.
- source-first pattern — shipping `./src/index.ts` directly as `main`/`exports` with no compiled build (per the no-op `build` script).

## 9. Unknowns / not visible from here
- Which packages consume `@sa/music` — not visible.
- `$SA_MEDIA_ROOT`, `manifest-pending.json`, `scripts/music-tag.mjs`, `music-review.mjs`, and "the compiler's frontmatter `mood` field" — referenced in comments/README but defined outside this package.
- "Nebius" (named in a src/types.ts comment about `music-tag.mjs`) — external, unexplained here.
- How a track's `file` path is resolved to an actual audio file on disk, and where audio lives — not visible.
- The shape/behavior of `zod` beyond standard usage — external dependency.
- Whether the README "Future" items (SFX manifest, intensity-aware picking, multi-cut selection for episodes >90s) exist anywhere — not present in this package.



<!-- ============================================================ -->
<!-- FILE: README-narrative-author.md -->
<!-- ============================================================ -->

## CARD

- Package: `@sa/narrative-author` · Path: `sovereignagents-platform/packages/narrative-author`
- Kind: library
- Size: ~3,700 lines (approx) / 25 source files · Tests: yes (23 spec files + 1 fixture) · Golden/snapshot fixtures: yes (byte-exact goldens; `test/fixtures-923-labels.ts`)
- Maturity (one word): solid
- Purity: mixed — pure cores (staging table, label validation, notation, ledger logic) vs. imperative shells (file I/O in `write-*`/`read-labels`/`ledger/write-cycle`/`generate-episode`, TTY in the review shell, the two CLIs)
- Defines brand/content facts here? yes — staging vocab (camera/scene/position/size/delivery) + LaTeX→English speech table
- Most load-bearing thing it provides: the `suggest → stage → emit → freeze` authoring pipeline that proposes intent labels + staging for a human to freeze before compile
- Top risks / smells:
  - Two coexisting schema/validator surfaces in `suggest.ts` (legacy sidecar `narrationLabelsSchema`/`validateLabels` vs. the LS-12b per-request `labelsSchema`/model validator) — easy to confuse.
  - `NotationFallback` (the LLM math-narration fallback) is an injected **stub** this cut (`notation-speech.ts`).
  - The staging vocabulary (CAMERA/SCENE/POSITION/SIZE) is **re-declared locally** as string literals here and only commented as matching the compiler's `MomentSchema` — no import/enforcement in this package keeps them in sync.

## 1. One line

`@sa/narrative-author` is the authoring-side library of "Phase LS": it turns a writer's `## Story` brief into validated intent labels (via an injected LLM), proposes deterministic camera/scene staging, emits a frozen `yaml moments` block + a label sidecar, and records each human-review cycle to an append-only ledger.

## 2. What it is

A TypeScript library that sits *above the freeze line*: an LLM **proposes** labels and the rules here **propose** staging, then a human reviews and freezes the result before anything compiles. A "beat" is one narration paragraph; a "label" tags a beat with speaker/register/beat-kind/cast/emphasis; "staging" is the camera/scene/per-character layout proposed for it; the "ledger" is a JSON-Lines record of each generate→review→freeze cycle used to decide (via a "trust query") when a field has earned automation. It depends only on the frozen `@sa/intent` vocabulary and the `@sa/llm` port; per its own doctrine nothing in the compiler/render path may import it (that boundary is enforced elsewhere, not here).

## 3. Public surface — what it exposes / what it can do

All exports come through `src/index.ts`. The two CLIs (`src/generate/cli.ts`, `src/review/cli.ts`) are runnable entry points and are **not** re-exported.

Staging proposal (LS-05, `staging-defaults.ts`):
- `stagingDefault(beat: Beat, castSize: number, speakerSlot: number, runIndex?: number): StagingPreset` — total lookup over the §5 idiom table; uncovered combos fall back; `runIndex` accepted and ignored in v0.
- `applyStagingDefaults(authored: AuthoredStaging, preset: StagingPreset): StagingPreset` — fills only unset fields (authored always wins).
- Types: `CameraDefault, SceneDefault, PositionDefault, SizeDefault, PanelSlot, DeliveryHint, CastSize, SlotStaging, StagingPreset, AuthoredStaging`.

Suggester / labeling (LS-06/LS-12b, `suggest.ts`, `suggestion-provider.ts`):
- `suggestLabels(briefMarkdown: string, llm: LlmClient, opts: SuggestOptions): Promise<LabelledBeat[]>` — the labeling entry; model selects spoken spans, package validates against the brief's cast + speaker's declared registers.
- `episodeSuggestionProvider(opts: SuggestOptions): SuggestionProvider<string, LabelledBeat[]>` — episode's request builder for the generic seam.
- `runSuggestion<TInput,TResult>(provider, input, llm): Promise<TResult>` — runs any provider's single structured model call.
- `extractStorySection(md: string): string` · `validateLabels(raw: unknown): LabelledBeat[]` (sidecar validator) · `narrationLabelsSchema(): Record<string, unknown>` (persisted-labels schema).
- Types: `LabelledBeat, RegistersOf, SuggestOptions, SuggestionProvider`.

Staging wire + freeze-emit (LS-07, `stage.ts`, `emit.ts`):
- `stageBeat(label, runIndex?): StagedBeat` · `stageBeats(labels): StagedBeat[]` — derive castSize/speakerSlot then ask `stagingDefault`.
- `emitMoments(staged: readonly StagedBeat[]): string` — serialize to the fenced ```` ```yaml moments ```` block; **suppresses** `emphasis`.

Product loop (LS-08, `brief-to-episode.ts`, `write-episode.ts`):
- `briefToEpisode(input: BriefToEpisodeInput): string` — deterministic brief + labels → episode `.md` (provenance carried as a YAML comment block); never mutates the brief.
- `SUGGESTER_VERSION` · `writeEpisodeFile(input: WriteEpisodeInput)` — safe write, refuses clobber without `force`.

Authoring ledger (LS-10a/b, `ledger/*`):
- `buildCycleRecord(input): CycleRecord` (outcome derived from corrections) · `checkReviewedSubset(record): string[]`.
- `appendCycleRecord(input, opts): CycleRecord` — validate-then-append; fails loud on schema, reviewed-subset, or a `content/`-segment path.
- `validateAgainstSchema(value, schema): string[]` — dependency-free JSON-Schema (draft-2020-12 subset) validator.
- `trustQuery(cycles, threshold, currentSuggesterVersion, charactersOf): TrustResult` — pure "has field F earned automation?" read.

Label sidecar (LS-10c/e, `emit-labels.ts`, `write-labels.ts`, `read-labels.ts`):
- `emitLabels(labels, meta: LabelsSidecarMeta): string` — serialize `.labels.json`; **preserves** `emphasis` (the contrast with `emitMoments`).
- `LABELS_SIDECAR_SCHEMA_VERSION` · `labelsSidecarPath(episodeOutPath): string` · `writeLabelsFile(input)` · `parseLabelsSidecar(json, source?)` · `readLabelsSidecar(path)`.

Orchestration (LS-10g/LS-11, `generate-episode.ts`, `generate-from-brief.ts`):
- `generateEpisode(input: GenerateEpisodeInput): GenerateEpisodeResult` — deterministic lowering of (brief, labels) → episode + sidecar with freeze-consistency (skip-if-identical, fail-on-drift, backfill).
- `generateFromBrief(input, llm, registersOf, gen?): Promise<GenerateEpisodeResult>` — real-model label source over the unchanged `generateEpisode`.

Emphasis review (LS-10d/i, `ledger/emphasis-review.ts`, `review/emphasis-review-shell.ts`):
- `reviewEmphasis(labels, verdicts): EmphasisReviewResult` · `appendEmphasisReviewCycle(...)`.
- `runEmphasisReview(args): Promise<ReviewResult>` · `reviewEmphasisInteractive(...)` · `driveReview(...)` · `parseEmphasisAnswer(raw): ParsedAnswer`.

Notation + re-derive (LS-12a, `notation.ts`, `notation-speech.ts`, `segment.ts`, `rederive.ts`):
- `segmentStory(storyBody): string[]` — blank-line paragraph segmentation.
- `extractNotation(text): ExtractedNotation` · `restoreNotation(masked, spans): string` — lossless math/code masking.
- `speakMath(latex): MathSpeech` · `narrateNotation(latex, fallback): Promise<NarratedNotation>` — deterministic LaTeX→English.
- `deriveMoments(labels): string` (= `emitMoments ∘ stageBeats`) · `extractMomentsBlock(episodeMarkdown): string`.

## 4. Dependencies

Internal (workspace):
- `@sa/intent` — frozen vocabulary: `BEATS`, `EMPHASIS`, `REGISTERS`, `DORMANT_REGISTERS` (test only), guards `isBeat`/`isEmphasis`/`isRegister`, types `Beat`/`Emphasis`/`Register`. Keys the staging table and gates label validation.
- `@sa/llm` — the LLM port: types `LlmClient`/`StructuredRequest`, helpers `asArray`/`isRecord`; `FakeLlmClient` in tests; `NebiusLlmClient` in `generate/cli.ts` (comment notes `OllamaLlmClient` as a local alternative).

Notable external:
- `yaml` — `parse` (brief/voice frontmatter) and `stringify` (moments block).
- Node built-ins: `node:fs`, `node:path`, `node:crypto` (sha256 brief hash), `node:readline/promises` + `process.stdin.isTTY` (review shell), `node:url`, `node:os` (tests).

Declared-but-unused: none observed — all three runtime deps (`@sa/intent`, `@sa/llm`, `yaml`) are imported.

## 5. Internal structure

- `src/index.ts` — barrel; groups exports by LS cut (LS-05 … LS-12a). Does not export the CLIs.
- `src/staging-defaults.ts` — cinematographer-v0 idiom `TABLE` + neutral `FALLBACK`; slot strategies (`solo`, `speakerOther`, `leadRecede`).
- `src/suggest.ts` — story extraction, the LS-12b select-and-label contract, the sidecar validator, two schema builders.
- `src/suggestion-provider.ts` — the generic `SuggestionProvider` seam + `runSuggestion`.
- `src/segment.ts` — paragraph→beat segmentation.
- `src/notation.ts` — `$…$`/`` `…` `` masking to `⟦kind:ordinal⟧` placeholders.
- `src/notation-speech.ts` — recursive-descent LaTeX→speech table (`speakMath`) + injected fallback.
- `src/stage.ts` — labelled beat → staged beat.
- `src/emit.ts` — staged beats → fenced moments block (suppresses emphasis; first-moment `inherit`→`auto`).
- `src/emit-labels.ts` / `write-labels.ts` / `read-labels.ts` — sidecar emit / safe-write+path / read+validate.
- `src/rederive.ts` — `deriveMoments` and `extractMomentsBlock`.
- `src/brief-to-episode.ts` / `write-episode.ts` — episode assembly / safe-write.
- `src/generate-episode.ts` / `generate-from-brief.ts` — deterministic orchestration / real-model source.
- `src/generate/cli.ts` / `src/review/cli.ts` — runnable entries (effectful).
- `src/review/emphasis-review-shell.ts` — interactive freeze-review (functional driver + TTY shell).
- `src/ledger/cycle-record.ts` / `write-cycle.ts` / `schema-validate.ts` / `trust-query.ts` / `emphasis-review.ts` — ledger types/build, append shell, validator, trust read, emphasis reducer.

## 6. State & maturity

- Purity: **mixed.**
  - Filesystem: `write-episode.ts`, `write-labels.ts`, `read-labels.ts`, `generate-episode.ts`, `ledger/write-cycle.ts` (`readFileSync`/`writeFileSync`/`appendFileSync`/`existsSync`/`mkdirSync`), `review/cli.ts` + `generate/cli.ts` (`readFileSync`). Effects enter by direct import of `node:fs`, called inside these shells; the pure cores (`emit*`, `stage*`, `suggest` validators, `ledger` logic, `notation*`, `segment`, `rederive`, `staging-defaults`) take/return values.
  - Network: only via the injected `LlmClient` port; the real `NebiusLlmClient` is constructed in `generate/cli.ts`. The library core never calls the network directly.
  - Clock: `now` is an **injected string parameter** in `briefToEpisode`/`generateEpisode`/`generateFromBrief` (deterministic). `new Date().toISOString()` appears only in the two CLI `main` functions (`generate/cli.ts`, `review/cli.ts`). `node:crypto` `createHash` is deterministic given input.
  - Process/env: CLIs use `process.stdout`/`stderr`/`exit`/`argv`; `generate/cli.ts` calls `process.loadEnvFile` to read repo-root `.env` (`NEBIUS_API_KEY`).
  - TTY: `review/emphasis-review-shell.ts` uses `node:readline/promises` and gates on `process.stdin.isTTY`.
- Determinism: no `Math.random` observed. Nondeterminism (`new Date()`, model calls, real `fs`) is confined to CLIs/shells and the injected port; cores are golden/round-trip tested (`emit-labels` byte golden, `brief-to-episode` determinism + freeze round-trip, `rederive` round-trip against the committed episode/sidecar, `notation-speech` table goldens, `staging-defaults` goldens, ledger validator pinned to the canonical schema).
- Solid / production-looking: the staging table, suggester validation, notation extraction/speech, ledger validator + trust query, and the generate/review orchestration are fully implemented with extensive tests and fail-loud guards.
- Stubbed / placeholder / WIP:
  - `NotationFallback` is the injected LLM fallback, "stubbed this cut" (`notation-speech.ts`); the real model + freeze-review surface is described as a separate cross-lane piece.
  - `runIndex` is "accepted and IGNORED in v0" in `staging-defaults.ts` and `stage.ts` (empty `if (runIndex !== undefined) {}` block) — deferred `explain/2` sweep.
  - `emphasis` is deliberately suppressed in `emit.ts`; the re-emit "flip" is gated on a post-LS-10 eval and not done here.
  - `visualIntent` is produced on `LabelledBeat` but **not persisted/typed/staged** — `emitMoments`/`emitLabels` project only spoken fields; persistence + typed vocabulary + scene-engine staging are called out as follow-on cuts (`suggest.ts`, `rederive.ts`).
- Dead / suspicious / duplicated:
  - `suggest.ts` carries **two** label schemas (`narrationLabelsSchema` for the persisted sidecar shape; internal `labelsSchema(cast, registers)` for the LS-12b per-request shape) and **two** validators (`validateLabels` for sidecar bytes; `validateModelLabel`/`makeModelValidator` for model output). Both are live (e.g. `read-labels.ts` reuses `validateLabels`), but the dual surface is a confusion risk.
  - Staging vocabulary constants are re-declared locally and only *commented* as matching the compiler's `MomentSchema` (`POSITIONS/SIZES/CAMERA_MOVES/SCENE_FIELD_VALUES`) — no import or test enforces the match from this package.
- Notable TODO/FIXME/HACK comments: none observed as literal `TODO`/`FIXME`/`HACK` markers. Many explicit "v0/v1/later cut/follow-on" deferral notes exist instead (e.g. `staging-defaults.ts`, `emit.ts`, `suggest.ts`).

## 7. Hardcoded facts, versions & contracts

Brand/content facts (all DEFINED HERE in `staging-defaults.ts` unless noted):
- `CAMERA`: `push-in`, `pull-back`, `hold`, `pan-left`, `pan-right`.
- `SCENE`: `inherit`, `void`, `office`, `lab` (plus `auto` used by `emit.ts` for first-moment `inherit`).
- `POSITION`: `center`, `bottom-center`, `left`, `right`, `mid-center`, `top-center`.
- `SIZE`: `sm`, `md`, `lg`. `PANEL`: `left`, `right`.
- `DELIVERY`: `frameCaption`, `shout`, `locationCaption`, `overlayText`, `whisper`.
- §5 idiom table keys: `hook-1`, `hook-2`, `intro-2`, `explain-1`, `explain-2`, `aside-1`, `aside-3`, `realise-2`, `cta-1` (9 idioms).
- LaTeX→English speech mappings (DEFINED HERE, `notation-speech.ts`): large `NAMED`/`OP_WORDS`/`BOUNDED`/`ACCENTS`/`LITERAL_WRAPPERS` tables (e.g. `\cdot`→"times", `\sum`→"the sum over", `\in`→"in", Greek letters, trig/log functions). Notation placeholder format `⟦kind:ordinal⟧` (U+27E6/U+27E7), e.g. `⟦math:1⟧`, `⟦code:1⟧`.
- Beat/Register/Emphasis values are IMPORTED FROM `@sa/intent` (`BEATS`/`REGISTERS`/`EMPHASIS`); character names (`profrod`, `quackster`, `mator`, `rod`) and episode numbers (`920`, `921`, `923`, `924`) appear only in tests/fixtures, not in `src`.

User-facing copy/strings:
- Review prompt: `"  keep=⏎  low=l  normal=n  high=h  clear=c  quit=q > "` (`emphasis-review-shell.ts`).
- CLI usage: `"usage: generate <episode-slug> [suggesterVersion]"`, `"usage: cli <episode-slug>  (e.g. 923-fixture-brief-to-episode)"`.
- Episode frontmatter template literals (`brief-to-episode.ts`): `series: "Sovereign Agents"`, `pillar: architecture`, `format: moments`, cta text `"This is a fixture episode, not for publication."`, plus a `>>> phase-ls provenance` comment block.
- Many fail-loud error strings throughout (e.g. `"freeze drift …"`, `"… requires an interactive terminal …"`).

Versions / schema identifiers (DEFINED HERE):
- `SUGGESTER_VERSION = "ls-08-v0"` (`brief-to-episode.ts`).
- `LABELS_SIDECAR_SCHEMA_VERSION = 1` (`emit-labels.ts`); sidecar `schemaVersion` checked `=== 1` in `read-labels.ts`.
- `CycleRecord.schemaVersion: 1` (`cycle-record.ts`).
- `DEFAULT_SUGGESTER = "ls-11-nebius"` (`generate/cli.ts`).
- Package version `0.1.0` (`package.json`).
- `schema-validate.ts` interprets a JSON-Schema **draft 2020-12 subset** (keywords: `$ref`, `type`, `const`, `enum`, `pattern`, `format`(date-time), `minLength`, `minItems`, `maxItems`, `minProperties`, `uniqueItems`, `required`, `properties`, `additionalProperties`, `items`, `allOf`/`if`/`then`; local refs only `#/$defs/Name`).

Path/filename contracts (cross-package; many point OUTSIDE this package):
- Sidecar co-location: episode `…/<slug>.md` → `…/<slug>.labels.json` (`write-labels.ts`: `EPISODE_SUFFIX=".md"`, `SIDECAR_SUFFIX=".labels.json"`).
- `content/episodes/<slug>.md`, `content/briefs/<slug>.md` (`generate/cli.ts`, `review/cli.ts`).
- `content/definitions/characters/<speaker>/voice.yaml` — read for declared `registers:` (`generate/cli.ts`).
- `authoring-ledger/cycles.jsonl` + `authoring-ledger/cycle.schema.json` (`review/cli.ts`); the ledger path is **forbidden** under any `content/` segment (`write-cycle.ts`, `CONTENT_SEGMENT="content"`).
- Repo-root sentinel for `findRepoRoot`: `content-collections.ts` (`review/cli.ts`).
- Moments fence: `FENCE_OPEN = "```yaml moments"`, `FENCE_CLOSE = "```"` (`emit.ts`), parsed back by `extractMomentsBlock`.
- Frontmatter regex contract: `/^---\n([\s\S]*?)\n---\n?([\s\S]*)$/` (briefs).
- Env: `NEBIUS_API_KEY` read by `@sa/llm` from `process.env`; `.env` loaded from repo root by the CLI.

## 8. Local glossary

- Beat: one narration paragraph; the unit a label and a moment correspond to.
- Label (`LabelledBeat`): a beat tagged with `speaker`, `text`, `register`, `beat`, `cast`, optional `emphasis`, optional `visualIntent`.
- Register: a speaker's delivery style (from `@sa/intent`'s frozen set); validated against the speaker's declared `voice.yaml` registers.
- Cast vs. staging: `cast` is extraction (who is present); `castSize`/`speakerSlot`/positions are rules-derived staging.
- Cinematographer (v0): the deterministic `stagingDefault` table that proposes camera/scene/per-slot layout.
- Moments block: the fenced ```` ```yaml moments ```` the compiler reads; the frozen output of `emitMoments`.
- Sidecar: the `<slug>.labels.json` shadow that persists the pre-suppression labels (incl. `emphasis`) for review.
- Freeze line / freeze doctrine: model proposes above it, humans freeze (by commit), everything below is deterministic; `applyStagingDefaults` honoring authored fields is its contract.
- Ledger / cycle: append-only `cycles.jsonl`; one `CycleRecord` per generate→review→freeze, outcome `accepted`/`corrected` derived from corrections.
- Reviewed-subset (R2): every corrected field must appear in `reviewed[]`; enforced in `checkReviewedSubset`/`write-cycle`.
- Presented (evidence of presentation): a verdict's `presented:true` asserting the shell actually surfaced a beat; `reviewed:["emphasis"]` earned only when all beats presented.
- Trust query: pure read deciding if a field has had N consecutive uncorrected, M-character-spanning, same-suggester-version cycles (so it may "move below the freeze line").
- Notation extraction: masking `$…$`/`` `…` `` to placeholders before the model sees them; restored verbatim afterward.
- `visualIntent`: the unselected remainder of a paragraph (stage directions) — produced but not yet persisted/staged.
- Re-derive: `deriveMoments` = `emitMoments ∘ stageBeats`, the single owner of labels→moments lowering.
- Backfill: writing a sidecar for an already-frozen, byte-identical episode without touching it.
- Phase LS / LS-NN: this package's authoring phase and its numbered implementation cuts (LS-05 … LS-12).

## 9. Unknowns / not visible from here

- The shapes/contents of `@sa/intent` (exact `BEATS`/`REGISTERS`/`EMPHASIS`/`DORMANT_REGISTERS` members, the guards' behavior) and `@sa/llm` (`LlmClient`/`completeStructured`, `FakeLlmClient`, `NebiusLlmClient`/`OllamaLlmClient`, `asArray`/`isRecord`) — only their imported names are visible.
- Which packages **consume** `@sa/narrative-author` — not visible (its own docs say nothing in compiler/`@sa/episode-ir`/render may import it, but the consuming side and the eslint purity boundary live in the compiler's config, outside this package).
- The canonical `authoring-ledger/cycle.schema.json` is referenced and tested against but lives **outside** this package (repo-root `authoring-ledger/`); its full contents are not in-package.
- The real `content/` tree (`episodes`, `briefs`, `definitions/characters/*/voice.yaml`) and the `923`/`924` brief/episode fixtures are read by tests but are not part of this package; tests self-skip when off-tree.
- Whether the locally re-declared staging vocabulary actually matches the compiler's `MomentSchema` (`POSITIONS/SIZES/CAMERA_MOVES/SCENE_FIELD_VALUES`) — asserted only by comment, unverifiable from here.
- The `MomentSchema`/compiler diagnostic codes referenced in comments (e.g. `E233`, `E209`, `E105`, `L015`) are defined elsewhere; their definitions are not visible.
- The real `NotationFallback` implementation, and any real-model run behavior of the CLIs (network/`NEBIUS_API_KEY`), cannot be exercised or confirmed from inside this package.



<!-- ============================================================ -->
<!-- FILE: README-office-hours-scenes.md -->
<!-- ============================================================ -->

# @sa/office-hours-scenes — Package Summary

## CARD
- Package: `@sa/office-hours-scenes` · Path: `packages/office-hours-scenes` (in `sovereignagents-platform`)
- Kind: library (React/SVG component library + Node render scripts run via npm scripts)
- Size: ~3,000 lines (estimate) / ~32 source files (`.ts`/`.tsx`/`.mjs`) · Tests: yes · Golden/snapshot fixtures: yes (byte-for-byte PNG baseline mechanism; baseline files generated at runtime, none included in provided files)
- Maturity (one word): mixed
- Purity: mixed — pure SVG/React components; effects (fs, env, clock, process) isolated to render scripts, `lib/`, and tests
- Defines brand/content facts here? yes — show copy, URLs, layout magic numbers, one red hex (`#D7372E`)
- Most load-bearing thing it provides: 7 scene + 4 overlay + 5 slide React→SVG components plus two render scripts that rasterise/animate them
- Top risks / smells:
  - `@sa/assets` and `@sa/atmospherics` are declared deps but never imported as modules (`@sa/assets` accessed via fs path only; `@sa/atmospherics` unused entirely)
  - Asset path mismatch: code reads `assets/src/assets/profrod`, docs/comments say `assets/rod/`; three needed Rod poses are absent (fall back to `default.svg`)
  - `render-animations.mjs` `bundle()` has no webpack alias override (comment warns `@sa/*` resolution may fail); `@remotion/bundler` is imported but not declared in `package.json`

## 1. One line
Renders the visual assets — 7 static scene PNGs, 4 overlays, 5 slide templates, and 4 Remotion animations — for a weekly livestream titled "Why Your Agents Fail. Office Hours.", from pure-SVG React components.

## 2. What it is
An asset-generation package for a specific show. Static "scenes" are React components that emit raw `<svg>`, server-rendered to a string and rasterised to PNG via `@sa/image`; animated artefacts are Remotion compositions rendered to mp4/webm. All output is written to an external media directory (`$SA_MEDIA_ROOT`), never to the repo. "Ecamm" (referenced in docs/comments) is the external livestream app the PNGs/videos are designed to back and overlay; it is not in this repo.

## 3. Public surface — what it exposes / what it can do
Barrel `src/index.ts` exports:
- `RemotionRoot` — Remotion composition-registry component (`src/root.tsx`).
- `Scene1PreShow` … `Scene7EndCard` — 7 full-canvas scene components; each takes optional `width`/`height` (+ scene-specific props) and returns `<svg>`.
- `LowerThird`, `LiveIndicator`, `PatternTag`, `LogoBar` — 4 overlay components; each takes an `asGroup` prop toggling `<g>` (embedded) vs `<svg>` (standalone).
- `DiagramSlide`, `CodeSnippetSlide`, `KeyPointSlide`, `QuoteSlide`, `ListSlide` — 5 full-canvas slide templates.
- `PreShowCountdown`, `ShowOpenSting`, `ClosingSting`, `LiveIndicatorPulse` — 4 Remotion compositions.
- `export * from "./show-tokens"` — all show constants (copy, dimensions, palette nicknames re-export of `@sa/brand` `colors`/`typography`).

Not in the barrel but consumed internally / by scripts: `loadShowPoses()` (`lib/character-images.ts`), output-path helpers (`lib/output-paths.ts`), `AtomicOrbital`/`AtomicOrbitalField`, `Text`/`MultilineText`, `WebcamRegion`.

npm scripts (`package.json`): `dev`, `comps`, `render:scenes`, `render:animations`, `render:all`, `typecheck`, `lint`/`lint:fix`/`lint:ci`, `test`/`test:watch`, `probe`, `probe:list`.

## 4. Dependencies
Internal (workspace):
- `@sa/brand` — `colors`, `typography` tokens; imported widely.
- `@sa/image` — `renderBrandComponent`, `rasteriseSVG` (SSR→SVG→PNG); used in render scripts, probe, tests.
- `@sa/render-remotion` — `SafeAudio`; used in `closing-sting.tsx`, `show-open-sting.tsx`.
- `@sa/assets` — declared dep; NOT imported as a module. Rod SVGs read via filesystem path `../../../assets/src/assets/profrod` (`lib/character-images.ts`). Also aliased in `remotion.config.ts`/`vitest.config.ts`/`tsconfig.json`.
- `@sa/atmospherics` — declared dep; NO observable import (mentioned only in comments explaining why it is avoided).

Notable external:
- `remotion` (dep) + `@remotion/cli`, `@remotion/renderer` (devDeps) — composition + programmatic render.
- `@remotion/bundler` — imported in `render-animations.mjs` but NOT declared in `package.json` (undeclared dependency).
- `react`/`react-dom` (peerDeps) — components, SSR.
- `@svgr/webpack`, `file-loader` (deps) — referenced as loader strings in `remotion.config.ts` webpack rules (not imported).
- `tsx` (devDep) — runs `.mjs` render scripts. `vitest` (devDep) — tests.

Declared-but-unused: `@sa/atmospherics` (no import anywhere); `@sa/assets` (no module import — used via fs path only).

## 5. Internal structure
- `src/index.ts` — barrel/public surface.
- `src/root.tsx` — Remotion registry; 4 `Composition`s, `FPS = 30`.
- `src/show-tokens.ts` — show copy + layout constants; re-exports brand `colors`/`typography`.
- `src/lib/character-images.ts` — Node-only fs reader for Rod pose SVGs → `data:` URLs; one-shot warn + fallback.
- `src/lib/output-paths.ts` — `$SA_MEDIA_ROOT/office-hours-scenes/...` path resolution; throws if env unset.
- `src/render/render-scenes.mjs` — static PNG pipeline (7 scenes + 5 slides at 1080p+2160p, 4 overlays at 1080p).
- `src/render/render-animations.mjs` — Remotion pipeline (4 compositions → mp4/webm).
- `src/debug/probe-svg.mjs` — single-case SVG/PNG diagnostic (16 cases; `--list`/`--rasterise`/`--width`/`--height`).
- `src/animations/*.tsx` — `closing-sting`, `live-indicator-pulse`, `pre-show-countdown`, `show-open-sting`.
- `src/scenes/scene-0N-*.tsx` — 7 scenes.
- `src/scenes/overlays/*.tsx` — `lower-third`, `live-indicator`, `pattern-tag`, `logo-bar`.
- `src/scenes/overlays/slide-templates/*.tsx` — `diagram`, `code-snippet`, `key-point`, `quote`, `list`.
- `src/scenes/shared/*.tsx` — `atomic-orbital-pattern`, `safe-text`, `webcam-region`.
- `tests/visual-regression/scenes.test.ts` — diagnostic-first byte-for-byte regression (11 cases: scenes + overlays only).
- Config: `remotion.config.ts`, `vitest.config.ts`, `tsconfig.json`, `tsconfig.node.json`.
- Docs: `README.md`, `TROUBLESHOOTING.md`, `Makefile.patch.md`.

## 6. State & maturity
- Purity: mixed.
  - Pure: all scene/overlay/slide/shared components are deterministic SVG. `AtomicOrbitalField` (`shared/atomic-orbital-pattern.tsx`) uses a seeded LCG (constant `0x9e3779b1`) and explicitly avoids `Math.random`.
  - Effects, imported and called directly (not injected ports):
    - filesystem: `lib/character-images.ts` (`existsSync`/`readFileSync`), `lib/output-paths.ts` (`mkdirSync`), `render/*.mjs` (`writeFileSync`), `tests/.../scenes.test.ts` (`read/write/append/rm`).
    - env (`process.env`): `lib/output-paths.ts` (`SA_MEDIA_ROOT`), `render/render-animations.mjs` (`SHOW_OPEN_STING_AUDIO`, `CLOSING_STING_AUDIO`).
    - clock: `animations/pre-show-countdown.tsx` `computeRemaining` uses `Date.parse(startTime)` + `Date.now()` when `startTime` is supplied; `lib/character-images.ts` warn state; tests use `new Date().toISOString()` for log timestamps.
    - process: `render/*.mjs` and `debug/probe-svg.mjs` call `process.exit`.
- Determinism: components are deterministic. Visual regression compares byte-for-byte against committed PNG baselines for 11 cases (7 scenes + 4 overlays; slides are NOT in the test matrix). Nondeterminism is confined to `pre-show-countdown`'s wall-clock path (overridable: omit `startTime` → frame-based fallback) and to test log timestamps (not asserted).
- Solid / production-looking: scene/overlay/slide components, shared primitives, and the write-first diagnostic harness (`scenes.test.ts`, `probe-svg.mjs`, `TROUBLESHOOTING.md`) built around uncatchable Resvg/Rust panics.
- Stubbed / placeholder / WIP:
  - Rod poses absent — `chalkboard`/`headshot`/`waving` fall back to `default.svg` with a one-shot `console.warn` (`lib/character-images.ts`); scenes draw dashed placeholder `<rect>` when href is missing (`scene-01`, `scene-07`).
  - Bracketed placeholder default props: `"[DIAGRAM TITLE]"`, `"[CODE SNIPPET TITLE]"`, `"[KEY POINT]"`, `"[LIST TITLE]"`, `"Question from [NAME], [CONTEXT]"`, `DEFAULT_NEXT_DATE = "Friday, [DATE]"`.
  - `LOGO_BAR_LABELS` render as text; comment notes swap to `<image>` when logo SVGs land.
  - `code-snippet.tsx` comment promises syntax colouring (keywords/strings) that is NOT implemented — all code text uses one fill (`colors.background`).
- Dead / suspicious / duplicated:
  - `ATOMIC_RED = "#D7372E"` duplicated in `overlays/live-indicator.tsx` and `animations/live-indicator-pulse.tsx`.
  - `loadShowPoses()` returns 5 poses; `render-scenes.mjs` consumes only `chalkboard` + `waving` (`default`, `headshot`, `pointing` loaded but unused).
  - README states Scene 4 uses the `pointing` pose; `scene-04-rod-slide.tsx` renders no Rod image at all.
  - Asset-dir mismatch: code resolves `profrod`; README/comments reference `assets/rod/`.
  - `DEFAULT_EPISODE_NUMBER` defined/exported but unread by components (they default `episodeNumber` to literal `1`); README's "edit `DEFAULT_EPISODE_NUMBER`" instruction would not change rendered output. (`DEFAULT_NEXT_DATE` is consumed by `scene-07`.)
  - `LOGO_BAR` constant (`{width:1920,height:100}`) is exported but unreferenced internally; scenes/scripts use literal `1920`/`100`.
  - `render-animations.mjs` `bundle()` has no `webpackOverride`; comment flags `@sa/*` resolution may fail.
- Notable TODO/FIXME/HACK comments: None observed (no literal TODO/FIXME/HACK markers; one "PREREQUISITE BLOCKER" banner in `lib/character-images.ts`, plus extensive explanatory comments).

## 7. Hardcoded facts, versions & contracts
Brand/content facts:
- DEFINED HERE (`show-tokens.ts`): `SHOW_TITLE_LINE_1="Why Your Agents Fail."`, `SHOW_TITLE_LINE_2="Office Hours."`, `SHOW_TIME_UK="16:00 UK time"`, `DEFAULT_EPISODE_NUMBER=1`, `DEFAULT_NEXT_DATE="Friday, [DATE]"`, `SUBMIT_URL="lu.ma/profrodai"`, `RECORDINGS_URL="profrod.ai"`, `LOGO_BAR_LABELS=["Nebius Academy","Rasa","Prof Rod"]`.
- DEFINED HERE (layout magic numbers, `show-tokens.ts`): `RES_1080P` 1920×1080, `RES_2160P` 3840×2160, `WEBCAM_FULL` 1280×720 cornerRadius 40, `LOWER_THIRD_HEIGHT` 140, `LIVE_INDICATOR` 200×80, `PATTERN_TAG` 320×60, `LOGO_BAR` 1920×100.
- DEFINED HERE (hex): `ATOMIC_RED="#D7372E"` (`overlays/live-indicator.tsx`, `animations/live-indicator-pulse.tsx`) — comment: "not a token in `@sa/brand`".
- DEFINED HERE (font-family strings, in components): `"Space Grotesk"`, `"Source Serif 4"`, `"JetBrains Mono"` (with system fallbacks).
- DEFINED HERE (animation timing, `root.tsx`): `FPS=30`; durations `pre-show-countdown` 9000 frames (5 min), `show-open-sting` 120 (4s), `closing-sting` 120 (4s), `live-indicator-pulse` 60 (2s).
- DEFINED HERE (component default literals): `LowerThird` default `title="Why Your Agents Fail. Office Hours."`; `PatternTag` default `label="This Week's Pattern"`; `Scene5RodGuest` defaults `hostName="Rod Rivera"`, `hostRole="Host · Prof Rod"`.
- IMPORTED FROM `@sa/brand`: `colors` (`background`, `foreground`, `primary`, `secondary`, `backgroundCard`, `foregroundMid`), `typography`. Hex values NOT visible here. Palette nicknames appear only in comments: "Warm Cream", "Soft Charcoal", "Atomic Orange", "Retro Teal".

User-facing copy/strings: the two title lines; `SUBMIT_URL`/`RECORDINGS_URL`; `"LIVE"`; region labels `"WEBCAM"`/`"HOST WEBCAM"`/`"GUEST WEBCAM"`; `"SLIDE REGION"`; `"This Week's Pattern"`; bracketed slide/scene placeholders.

Versions: package version `"0.0.0"` (`package.json`); all internal deps pinned `"*"`. No `SCHEMA_VERSION` or spec identifier defined or checked anywhere.

Path/filename contracts:
- Output (under `$SA_MEDIA_ROOT/office-hours-scenes/`): `{1080p,2160p}/scene-0N-<name>.png`; `{1080p,2160p}/slide-templates/<name>.png`; `1080p/overlays/<name>.png` (overlays 1080p only); `animations/{pre-show-countdown.mp4, show-open-sting.mp4, closing-sting.mp4, live-indicator-pulse.webm}`.
- Input (read): `packages/assets/src/assets/profrod/<file>.svg` where `<file>` ∈ `default.svg`, `rod-chalkboard.svg`, `rod-headshot.svg`, `rod-waving.svg`, `rod-pointing.svg` (`lib/character-images.ts`).
- Remotion public dir: `packages/assets/public/` (`remotion.config.ts`).
- Env vars: `SA_MEDIA_ROOT` (required), `SHOW_OPEN_STING_AUDIO`, `CLOSING_STING_AUDIO` (optional, paths relative to Remotion public dir).
- Diagnostics: `tests/visual-regression/fixtures/<name>.png`, `.../diagnostics/_current.txt`, `_progress.log`, `NN-<name>.svg`.

## 8. Local glossary
- Scene — a full-canvas (1920×1080) backdrop component (`scene-01`…`scene-07`).
- Overlay — a small, usually transparent component (`lower-third`, `live-indicator`, `pattern-tag`, `logo-bar`), embeddable (`asGroup`) or standalone.
- Slide template — a full-canvas content layout (`diagram`/`code-snippet`/`key-point`/`quote`/`list`) intended for Scene 4's slide region.
- `asGroup` — prop choosing `<g>` (embed inside a parent `<svg>`) vs self-contained `<svg>` output; documented as mitigating Resvg nested-`<svg>` panics.
- Pose / `ShowPose` — a logical Rod character image name (`default`/`chalkboard`/`headshot`/`waving`/`pointing`).
- Atomic-orbital motif — three tilted ellipses + a nucleus dot, the brand mark, reimplemented locally as pure deterministic SVG.
- Sting — a short Remotion transition animation (`show-open`, `closing`).
- Probe — standalone script that renders one case's SVG (and optionally PNG) outside Vitest for crash diagnosis.
- Ecamm — external livestream/scene app the assets are produced for; not present in this repo.

## 9. Unknowns / not visible from here
- `@sa/brand` color hex values and exact `typography` token shape — only token names are referenced here.
- `@sa/image` internals and exact signatures of `renderBrandComponent` / `rasteriseSVG` (inferred from call sites only).
- `@sa/render-remotion` `SafeAudio` shape/behavior.
- Whether `packages/assets/src/assets/profrod/*.svg` files actually exist (README states 3 poses are absent); `@sa/assets` contents not visible.
- Which packages consume this one — not visible; README says outputs are consumed by an Ecamm operator, with no in-repo consumer.
- Committed fixture PNGs are not included in the provided files.
- `tsconfig.base.json` contents (extended but not shown).
- The actual monorepo `Makefile` (only `Makefile.patch.md`, a paste-by-hand patch doc, is present).
- Whether `@sa/atmospherics` / `@sa/assets` are used by any sibling package — within THIS package they are not imported.



<!-- ============================================================ -->
<!-- FILE: README-preview.md -->
<!-- ============================================================ -->

## CARD

- Package: `@sa/preview` · Path: `apps/preview`
- Kind: app/website (Vite + React preview app) with a CLI launcher (`bin/preview.mjs`)
- Size: ~2,900 lines / ~18 source `.ts`/`.tsx` files (+ config) · Tests: no (vitest configured, no test files present) · Golden/snapshot fixtures: no
- Maturity (one word): mixed
- Purity: effectful — HTTP/WS servers, filesystem reads, `fetch`, `child_process.spawn` (tsx/ffmpeg/browser)
- Defines brand/content facts here? yes — the `sa` colour palette as static hex (duplicated from `@sa/brand`)
- Most load-bearing thing it provides: a live episode preview server that recompiles IR on every file save and serves a `@remotion/player` preview claimed pixel-identical to the production render
- Top risks / smells:
  - Legacy dead path: `src/server/preview-server.ts` + `src/server/preview-driver.ts` are not reachable from the CLI and reference a missing `preview-ui.html`.
  - Imported-but-undeclared workspace deps: `@sa/comic-episodes`, `@sa/brand`, `@sa/voice` are imported in source but absent from `package.json` dependencies.
  - Stale provenance: nearly every file header still cites `packages/studio/src/preview/...` paths; no test files despite `vitest.config.ts`.

## 1. One line

A Vite + React desktop preview app (launched by a CLI) that compiles a Sovereign Agents episode markdown file into IR on every save and serves a live, seekable `@remotion/player` preview plus an on-demand per-moment audio "materialize" workflow over HTTP + WebSocket.

## 2. What it is

This package is the iteration/preview tool for "episodes." A CLI (`preview` / `studio preview`) compiles an episode markdown source via `@sa/episode-compiler`, holds the resulting `CompiledEpisode` IR in memory, watches the file with `chokidar`, and recompiles on each save. It runs a Node HTTP server that mounts a Vite dev server in middleware mode (serving the React app) and exposes `/api/*` routes plus a `/ws` WebSocket that pushes the full IR to the browser. In the browser, a real `@remotion/player` `<Player>` runs the production `EpisodeComposition`, so the preview is asserted to match the final batch render. Voice audio for each "moment" is generated on demand ("materialize") by calling `@sa/episode-materializer`, with bytes cached on disk under `$SA_MEDIA_ROOT`. A "moment" here is one compiled unit of an episode (a speech line or a "hold" pause).

## 3. Public surface — what it exposes / what it can do

No barrel/`index.ts` is present; this is an app, so capabilities are per-module entry points, routes, and a few exported server helpers.

**Entry points**
- `bin/preview.mjs` — CLI dispatcher; subcommands `preview` → `src/cli.ts`, `list-characters` → `packages/studio/src/cli/list-characters.ts` (points OUTSIDE this package). Spawns `node --import tsx <target>`.
- `src/cli.ts` — `studio preview --episode=<slug>` (also `--file=`, `--protocol=` alias, `--port=` default 4180, `--open`); resolves the episode path, starts the server, prints the URL.
- `src/app/main.tsx` — browser entry; `injectBrandTokens()` then mounts `<App>` (no `<StrictMode>`).

**HTTP/WS surface (from `episode-preview-server.ts`)**
- `GET /api/episode` — current IR + diagnostics + compile metadata.
- `GET /api/source` — raw episode markdown (`text/markdown`).
- `GET /api/moment/:id/audio` — audio bytes if on disk, else 404 + hint.
- `GET /api/moment/:id/materialize` — kicks off translate+synth+align for that moment's voice event.
- `GET /api/moment/:id/status` — job status / on-disk / word timings.
- `GET /ws` — WebSocket; on connect and every recompile receives a `{ type: "state" }` frame carrying the full `CompiledEpisode`, moment summaries, diagnostics, `timingSource`.
- everything else → delegated to Vite (SPA fallback).

**Exported server/library symbols**
- `startEpisodePreviewServer(config): Promise<EpisodePreviewServerHandle>` + `EpisodePreviewServerConfig`, `EpisodePreviewServerHandle` — the live IR-aware server (`src/server/episode-preview-server.ts`).
- `materializeOneVoice(episode: CompiledEpisode, momentId: string): Promise<void>` — materialize a single moment's voice via `@sa/episode-materializer` with `skipRetime`/`skipMusicBed` (`src/server/materialize-one.ts`).
- `loadRepoEnv(): string` — find monorepo root + load `.env` (`src/load-repo-env.ts`).
- `startPreviewServer(config): Promise<PreviewServerHandle>` + `PreviewServerConfig`, `PreviewServerHandle`, `MomentSummary` — **legacy** server (`src/server/preview-server.ts`); not wired into the CLI.
- `PreviewDriver`, `StudioPreviewDriver`, `FFmpegPreviewDriver`, `RenderResult`, `StudioPreviewConfig`, `FFmpegPreviewConfig` — **legacy** render drivers (`src/server/preview-driver.ts`); only consumed by the legacy server.

**React app pieces (`src/app/`)**
- `App` — single-screen shell: header, collapsible `Sidebar`, centred `PlayerPane`, collapsible `RightRail`, footer. Includes `materializeMoment(id)` (polls `/status` up to 120× @700ms) and "Materialize all" loop.
- `usePreview(): PreviewState` — `/ws` client hook; holds latest IR + moment summaries, `connected` flag, retries every 1000ms.
- `PlayerPane` — hosts `<Player>` running `EpisodeComposition`; ResizeObserver fits a 9:16 box; `seekTo` on moment select.
- `Sidebar` — moments grouped by act, AUDIO/HOLD/NO AUDIO badges.
- `RightRail` — timing truth, dialect & routing inspector, character continuity strip, diagnostics.
- `injectBrandTokens()` (`brand.ts`), `withPlayableAudio(episode, ids)` (`irAudio.ts` — nulls `audioFile` on un-materialized voice events).

## 4. Dependencies

**Internal (workspace) — declared in `package.json`**
- `@sa/episode-compiler` — `compile`, `Diagnostic` type (server recompile).
- `@sa/episode-ir` — `CompiledEpisode` type (everywhere).
- `@sa/episode-materializer` — `materialize` (per-moment audio generation).
- `@sa/studio` — `AudioCache`, `MomentWatcher`, `synthOrCache` (used only by the legacy `preview-server.ts`); also the `list-characters` subcommand path lives in `packages/studio`.

**Internal — imported in source but NOT declared in `package.json`**
- `@sa/comic-episodes` — `EpisodeComposition`, `dimensionsFor` (`PlayerPane.tsx`).
- `@sa/brand` — `fonts`, `colors` via `@sa/brand/fonts`, `@sa/brand/colors` (`brand.ts`).
- `@sa/voice/core` — `TTSProvider` type (legacy `preview-server.ts`).
- (Vite/tsconfig additionally alias `@sa/comic-slides`, `@sa/render-remotion`, `@sa/assets`, `@sa/core`, `@sa/dynamics`, `@sa/atmospherics` so the composition module graph resolves — pulled in transitively by `EpisodeComposition`, not directly imported in app source.)

**Notable external**
- `@remotion/player` `^4.0.461` — the `<Player>`.
- `vite` `^6.4.2` + `@vitejs/plugin-react` — middleware-mode dev server / bundling of the TS composition graph.
- `ws` `^8.17.0` — WebSocket server.
- `chokidar` `^3.6.0` — file watcher.
- `tailwindcss` `^3.4.19` (pinned to v3 on purpose, per README), `postcss`, `autoprefixer`.
- Peer: `react` / `react-dom` `^19.0.0`. Optional/lazy: `playwright` (lazy-imported by `StudioPreviewDriver`); `ffmpeg` (spawned by `FFmpegPreviewDriver`) — neither is in `package.json`.

**Declared-but-unused:** none observed among declared dependencies (each appears imported in source or config; note `@sa/studio` is used only by the otherwise-unreachable legacy server).

(Which packages consume `@sa/preview` is not visible from here — see §9.)

## 5. Internal structure

- `bin/preview.mjs` — CLI dispatcher spawning a `tsx` subprocess.
- `src/cli.ts` — arg parsing, episode-path resolution, server bootstrap, signal handling.
- `src/load-repo-env.ts` — walk-up repo-root finder + `.env` loader (`process.loadEnvFile`, with a manual fallback parser).
- `src/server/episode-preview-server.ts` — the active IR-aware server (compile loop, Vite middleware, watcher, `/api/*`, `/ws`, materialized-IR preference logic).
- `src/server/materialize-one.ts` — single-moment voice materialization slice.
- `src/server/preview-server.ts` — **legacy** HTML-UI server (serves `preview-ui.html`, batch-status watching, audio cache routes).
- `src/server/preview-driver.ts` — **legacy** `StudioPreviewDriver` (Playwright screenshot) and `FFmpegPreviewDriver` (PNG+audio composite).
- `src/app/App.tsx`, `PlayerPane.tsx`, `Sidebar.tsx`, `RightRail.tsx`, `usePreview.ts`, `irAudio.ts`, `brand.ts`, `main.tsx` — the React app.
- `src/app/vite.config.ts` — `@sa/*` source aliases, `.js`→`.ts` resolver shim (`saResolveTsJs`), `publicDir`, `server.fs.allow`.
- `src/app/tailwind.config.mjs`, `postcss.config.mjs`, `index.css`, `tsconfig.json` — styling/build config (absolute config paths to survive being launched from repo root).
- `tsconfig.json`, `tsconfig.node.json`, `vitest.config.ts` — package TS/test config.
- `src/app/README.md` — app-level doc.

## 6. State & maturity

- **Purity:** effectful (mixed). Effects, all entered by direct import/call (not injected ports), with refs:
  - Filesystem: `readFileSync`/`fs.readFile`/`existsSync` in `episode-preview-server.ts`, `materialize-one.ts` (via materializer), `load-repo-env.ts`, `preview-server.ts`, `vite.config.ts`.
  - Network/servers: `http.createServer` + `WebSocketServer` (`episode-preview-server.ts`, `preview-server.ts`); browser `fetch` to `/api/...` (`App.tsx`); `WebSocket` to `/ws` (`usePreview.ts`).
  - Child processes: `spawn` for the tsx subprocess (`bin/preview.mjs`), browser open (`cli.ts`), `ffmpeg` (`preview-driver.ts`); lazy `import("playwright")` (`preview-driver.ts`).
  - Clock: `Date.now()` / `new Date()` for `compileMs`, `compiledAt`, job timestamps, `setTimeout` polling (`App.tsx`, `episode-preview-server.ts`).
  - The `PreviewDriver` interface is the one injected port, but only in the legacy server.
- **Determinism:** `Date.now`/`new Date` used for timing/timestamps (above); no `Math.random` observed. None of it is overridable/injectable in the active path. No golden/snapshot/determinism tests exist. Build-config plugins use `existsSync` for `.js`→`.ts` resolution (`vite.config.ts`).
- **Solid / production-looking:** the active path — `cli.ts` → `episode-preview-server.ts` → `materialize-one.ts` and the React app (`App`, `usePreview`, `PlayerPane`, `Sidebar`, `RightRail`) — is fully fleshed out and internally consistent.
- **Stubbed / placeholder / WIP:** `getCompiler()` (`episode-preview-server.ts`) and `getApi()` (`materialize-one.ts`) are thin async shims kept only to preserve an `await get…()` call-site contract after a circular dep was removed (comments say so).
- **Dead / suspicious / duplicated:**
  - `src/server/preview-server.ts` and `src/server/preview-driver.ts` are unreferenced by the CLI entry (`cli.ts` imports `startEpisodePreviewServer`, never `startPreviewServer`); `preview-server.ts` reads `preview-ui.html`, which is not present in the package — it would fail at runtime if invoked.
  - `MomentSummary` is defined twice with different shapes: `usePreview.ts` / `episode-preview-server.ts` (kind: string, `index`, `startMs`, `materialized`) vs. `preview-server.ts` (kind union `"speech"|"hold"|"voiceOnly"`, `durationSec`, `yamlText`).
  - Doc/code drift: `src/app/README.md` says the composition comes from `@sa/animated-comic`, but the code imports `@sa/comic-episodes/EpisodeComposition`.
  - Stale headers: almost every file header cites `packages/studio/src/preview/...`; only `materialize-one.ts` uses the correct `apps/preview/...` path — evidence the package was extracted from `@sa/studio`.
- **Notable TODO/FIXME/HACK comments:** none observed (no literal TODO/FIXME/HACK tokens). Several "CRITICAL" explanatory comments exist (e.g. browser-storage warning is N/A here; Tailwind explicit-config-path note in `postcss.config.mjs`; resolver-scoping note in `vite.config.ts`).

## 7. Hardcoded facts, versions & contracts

**Brand/content facts**
- DEFINED HERE (`src/app/tailwind.config.mjs`, static hex, commented "mirrors @sa/brand"): `sa.bg #FAF7F0` (warm cream), `sa.card #F5F1E8`, `sa.fg #2A2520` (near-black), `sa.border #DDD5C8`, `sa.muted #7A726A`, `sa.orange #E8621A` (atomic orange / primary), `sa.teal #3D9990` (retro teal / secondary), `sa.brass #D4A017` (golden brass / accent), `sa.navy #2A3557`, `sa.terracotta #CC5C30`, `sa.sage #5E9470`. `boxShadow.stage = "0 24px 60px -12px rgba(0,0,0,0.55)"`.
- DEFINED HERE (`src/app/index.css`): body `background #faf7f0`, `color #2a2520`; scrollbar thumb `#ddd5c8`, width `8px`.
- DEFINED HERE (`PlayerPane.tsx`): `ASPECT_RATIO = "9x16"`, `STAGE_PADDING = 32`; composition intrinsic `1080x1920` (in comment); min `durationInFrames` floor `30`.
- IMPORTED FROM `@sa/brand` (`brand.ts`): `fonts` (display/body/text/mono…) and `colors` (background/panel/foreground/primary/secondary/accent…) injected as CSS vars `--sa-*`.

**User-facing copy/strings (notable)**
- Status: `"loading episode…"`, `"compile failed — see terminal"`, `"connecting to preview server…"`, `"live"`/`"reconnecting"`, `"materialized timing"`/`"estimated timing"`, `"All audio ready"`, `"Materialize all · N"`, `"Stop · done/total"`.
- Badges: `"HOLD"`, `"AUDIO"`, `"NO AUDIO"`. Drift labels: `"tight"`, `"loose"`, `"way off"`.
- RightRail sections: `"Timing truth"`, `"Dialect & routing"`, `"Character continuity"`, `"Diagnostics"`; `"click a lane to jump the playhead"`.
- CLI: `"Usage: studio preview --episode=<slug> [options]"` and option help; `"✓ Preview ready: …"`; SA_MEDIA_ROOT warning.

**Versions / identifiers**
- Package version `0.1.0` (`package.json`).
- Engines: `node ">=22"`, `npm ">=10.9"`; React `^19.0.0`.
- Pinned external versions: `@remotion/player ^4.0.461`, `vite ^6.4.2`, `ws ^8.17.0`, `chokidar ^3.6.0`, `tailwindcss ^3.4.19`, `@vitejs/plugin-react ^4.7.0`, `autoprefixer ^10.5.0`, `postcss ^8.5.14`.
- Milestone labels referenced in comments (not schema versions): `"Round 5a-2c"`, `"MS-09a"`, `"Phase 0"`.
- Trust signal checked, not defined here: `episode.meta.sourceHash` string equality (materialized-IR match); `isPlausibleIR` checks `meta.sourceHash` (string), `meta.totalDurationMs` (number), arrays `moments`/`audioTimeline`/`stageTimeline`.

**Path/filename contracts (cross-package)**
- Episode source lookup: `content/episodes/<slug>.md`, then `content/protocols/<slug>.md` (`cli.ts`).
- Staged materialized IR read at: `packages/assets/public/episodes/<basename>.ir.json`, keyed by markdown basename (`loadStagedMaterializedIR`).
- Vite `publicDir = packages/assets/public`; `staticFile()` resolves against it.
- Audio bytes resolved at `path.join($SA_MEDIA_ROOT, ev.audioFile)`; stage caches under `$SA_MEDIA_ROOT/.narrative-cache` (comment).
- API/WS paths: `/api/episode`, `/api/source`, `/api/moment/:id/audio|materialize|status`, `/ws`; default port `4180`; `ws://localhost:<port>/ws`.
- Legacy server (`preview-server.ts`): `/audio/<64-hex>.mp3`, `/voice/<key>.mp3`, `/frame/<momentId>`, `/tools/brand-tokens.css`, serves `preview-ui.html`; reads `$SA_MEDIA_ROOT/.batch-status.json` and `tools/brand-tokens.css`; frame PNGs `<momentId>.png`, audio cache `<key>.mp3`.
- `list-characters` subcommand target: `packages/studio/src/cli/list-characters.ts` (`bin/preview.mjs`).
- Vite `server.fs.allow` includes `$SA_MEDIA_ROOT` when set.

## 8. Local glossary

- **Episode** — a single piece of content authored as markdown (`content/episodes/<slug>.md`), compiled to IR.
- **Protocol** — back-compat synonym for an episode source (`--protocol` aliases `--episode`; `content/protocols/`).
- **Moment** — one compiled unit of an episode; either a voice/speech line or a `"hold"` (silent pause). Carries `id`, `index`, `startMs`, `durationMs`.
- **IR / `CompiledEpisode`** — the compiled intermediate representation (`meta`, `moments`, `audioTimeline`, `stageTimeline`) fed to `<Player>`; type imported from `@sa/episode-ir`.
- **Materialize** — run translate → synth → align (per-moment) to produce real aligned timing + on-disk audio, replacing 220ms/word estimates.
- **`timingSource`** — `"materialized"` (real aligned durations, matches render) vs `"estimated"` (220ms/word compile estimate).
- **Staged IR** — fully materialized IR written to `packages/assets/public/episodes/<basename>.ir.json`, preferred over a fresh compile when its `sourceHash` matches.
- **Dialect / routing** — RightRail inspector fields (sourceText, rime/clean dialect, voiceId, speedAlpha α, stage provider timings/cache hits) read from IR `debug` blocks.
- **Lifeline** — per-character on-screen/speaking timeline (enter/exit/speakStart/…) from `episode.debug.characterLifelines`, drawn in the continuity strip.
- **Drift** — percentage difference between estimated and actual voice duration (tight/loose/way-off).

## 9. Unknowns / not visible from here

- Which packages consume `@sa/preview` — not visible (no importers in this package).
- Internal shapes/behaviour of `@sa/episode-compiler` (`compile`, `Diagnostic`), `@sa/episode-ir` (`CompiledEpisode`, `audioTimeline`/`stageTimeline`/`debug` schemas), `@sa/episode-materializer` (`materialize` options/effects), `@sa/comic-episodes` (`EpisodeComposition`, `dimensionsFor`), `@sa/brand`, `@sa/studio`, `@sa/voice` — only their import surfaces are observable here.
- `preview-ui.html` (referenced by legacy `preview-server.ts`) is absent from this package — location/existence unknown.
- `packages/studio/src/cli/list-characters.ts` (the `list-characters` subcommand target) is outside this package — not inspectable here.
- No test files exist despite `vitest.config.ts` (`include: ["tests/**/*.test.ts"]`) — whether tests are intended/removed is unknown.
- Whether the legacy `preview-server.ts` / `preview-driver.ts` are intentionally retained, scheduled for deletion, or invoked by some external entry point is not determinable from inside this package.
- The real `$SA_MEDIA_ROOT` value, `.narrative-cache` layout, and the `@sa/brand` token values actually injected at runtime are environment/external and not visible here.
- Whether the README's `@sa/animated-comic` reference is a rename of `@sa/comic-episodes` or a separate package is not confirmable here.



<!-- ============================================================ -->
<!-- FILE: README-render-cli.md -->
<!-- ============================================================ -->

# @sa/render-cli — Package Summary

## CARD
- Package: `@sa/render-cli` · Path: `sovereignagents-platform/packages/render-cli`
- Kind: library (+ one unwired CLI script `src/bin/viz-discovery.mjs`)
- Size: ~660 lines / 6 `.mjs` source files · Tests: no · Golden/snapshot fixtures: no
- Maturity (one word): mixed
- Purity: mixed — pure parsing/distance helpers vs. effectful path/env, render loop, and the bin script
- Defines brand/content facts here? no
- Most load-bearing thing it provides: a tsx-safe (zero React/Remotion) shared render/still job loop + CLI/path helpers
- Top risks / smells:
  - `viz-discovery.mjs` re-implements the `arg()` parser locally as `parseFlag` instead of importing it, and is not registered as a `bin` or in `exports` — an executable not wired as a package entry.
  - `runJobs` space-joins unquoted args into a single `execSync` string — paths with spaces/special chars break or could inject.
  - No tests (`test` script is an `echo`) and no determinism/golden coverage despite filesystem + child-process effects.

## 1. One line
A zero-dependency, plain-ESM Node library that de-duplicates the CLI-arg parsing, path resolution, Levenshtein "did you mean?" logic, and the Remotion render/still job loop shared by the monorepo's video-render scripts, plus a standalone CLI that audits "discovery doc" + harness coverage.

## 2. What it is
`@sa/render-cli` is a Node-only orchestration toolkit imported by render scripts that drive Remotion video products. Per its own headers it exists to hold, in one place, helper code (`arg`, path builders, Levenshtein distance, the render/still loop) that was previously copy-pasted across ~8 render scripts. A hard self-imposed constraint stated in `src/index.mjs` is that the package and its entire import graph stay free of React and Remotion so render scripts can `import` it under `tsx` without an `ERR_UNKNOWN_FILE_EXTENSION` on `.svg` imports; every module is plain `.mjs` using only `node:` builtins. It also ships `src/bin/viz-discovery.mjs`, an unrelated audit CLI that checks that each "primitive"/"helper" named in a `discovery.manifest.json` has a `.discovery.md` doc with required sections and (for primitives) harness cases.

## 3. Public surface — what it exposes / what it can do
Barrel `src/index.mjs` re-exports (and `package.json#exports` maps subpaths `./args`, `./paths`, `./levenshtein`, `./render-loop`):

CLI argument parsing (`./args.mjs`)
- `arg(name, fallback = null)` — reads `--name=value` from `process.argv`; returns `fallback` when absent (slices `name.length + 3` to strip the `--name=` prefix).
- `flag(name)` — `true` when `process.argv` contains the bare `--name`.

Fuzzy matching (`./levenshtein.mjs`)
- `levenshtein(a, b): number` — classic DP edit distance.
- `closestMatch(attempted, candidates): { value: string, distance: number } | null` — nearest candidate by edit distance; `null` for an empty list.

Path resolution (`./paths.mjs`)
- `packageRootFromRenderScript(importMetaUrl): string` — resolves `<pkg>` from a script at `<pkg>/src/render/<script>.mjs` (`../../`).
- `makePaths({ pkgRoot, outSubdir }): { pkgRoot, repoRoot, generatedCollectionsPath(), outDir(slug) }` — `generatedCollectionsPath()` → `<repoRoot>/.content-collections/generated/index.js`; `outDir(slug)` routes to `$SA_MEDIA_ROOT/renders/<outSubdir>/<slug>` when the env var is set, else `<repoRoot>/renders/<outSubdir>/<slug>`.

Render orchestration (`./render-loop.mjs`)
- `stagePropsFile(basePropsFile, tag, data): string` — writes `<base>-<tag>.props.json` next to `<base>.props.json` and returns its path.
- `runJobs({ kind, entryPoint, cwd, jobs }): Array<{ label, compositionId, outFile, elapsed, sizeMb, sizeKb }>` — iterates `jobs` (`{ label, compositionId, outFile, propsFile, crf?, frame? }`), builds & runs `npx remotion <render|still> ...` per job, times/sizes each output, prints a summary table.

Not exported: `src/bin/viz-discovery.mjs` — a standalone `#!/usr/bin/env node` CLI with `--list` / `--audit` modes and a required `--package=<dir>` flag; audits discovery-doc + harness coverage. It is absent from both `package.json#exports` and any `bin` field.

## 4. Dependencies
- Internal (workspace) packages: None imported. The barrel and every module import only `node:` builtins.
- Notable external packages: None imported in source. Source uses only `node:process`, `node:fs`, `node:path`, `node:url`, `node:child_process`, `node:console`. `render-loop.mjs` shells out to `npx remotion` via `execSync` (a runtime command, not an npm import), so `remotion` must exist in the consuming package's environment.
- Declared-but-unused: `package.json` declares no `dependencies`/`devDependencies` at all. Inverse note: `lint`/`lint:ci` scripts invoke `eslint`, which is not declared here (likely root-hoisted — not visible from this package).

## 5. Internal structure
- `src/index.mjs` — barrel re-exporting `arg, flag, levenshtein, closestMatch, makePaths, packageRootFromRenderScript, runJobs, stagePropsFile`.
- `src/args.mjs` — `arg`, `flag`.
- `src/levenshtein.mjs` — `levenshtein`, `closestMatch`.
- `src/paths.mjs` — `packageRootFromRenderScript`, `makePaths`.
- `src/render-loop.mjs` — `runJobs`, `stagePropsFile`, local const `RULE = "─".repeat(60)`.
- `src/bin/viz-discovery.mjs` — standalone discovery/harness coverage audit CLI; not exported.

## 6. State & maturity
- Purity: mixed.
  - Pure: `args.mjs`, `levenshtein.mjs` (no observed effects).
  - Effectful: `paths.mjs` reads `process.env["SA_MEDIA_ROOT"]` directly (env). `render-loop.mjs` uses `execSync` (child process), `fs.writeFileSync`/`existsSync`/`statSync` (filesystem), `console.log`, `Date.now()` (clock). `bin/viz-discovery.mjs` uses `readFileSync`/`existsSync`/`readdirSync` (filesystem), `process.cwd`/`argv`/`exit`, and `stdout`/`stderr` writes.
  - How effects enter: imported and called directly (no injected ports). `runJobs` takes `cwd`/`entryPoint`/`jobs` as parameters but still calls `execSync`/`fs` directly; `SA_MEDIA_ROOT` is read from the ambient environment, not passed in.
- Determinism: `Date.now()` used for timing in `render-loop.mjs` (folded into returned `elapsed` strings; not injectable). `outDir` branches on the `SA_MEDIA_ROOT` env var. `process.cwd()` anchors paths in `viz-discovery.mjs`. No `Math.random` observed. No golden/snapshot/determinism tests in this package.
- Solid / production-looking: helpers and the job loop are coherent, heavily commented, consistent plain-ESM; `viz-discovery.mjs` has structured exit codes (`64`=EX_USAGE, `2`=manifest error, `1`=audit fail, `0`=ok).
- Stubbed / placeholder / WIP: `package.json` `build`, `typecheck`, and `test` scripts are `echo` no-ops (no build/tsc/test surface).
- Dead / suspicious / duplicated:
  - Duplication: `viz-discovery.mjs`'s local `parseFlag` re-implements the exact `hit.slice(name.length + 3)` logic of `arg()` — the duplication this package was created to eliminate (per `args.mjs` header).
  - Dead branch: findings carry `level: "ok"|"warn"|"error"` and `--list` renders a `⚠` marker for `warn`, but no `level: "warn"` is ever pushed.
  - Suspicious: `runJobs` builds one command string by `.join(" ")` of unquoted args and runs it with `execSync` — unsafe for paths containing spaces/special characters.
- Notable TODO/FIXME/HACK comments: None observed. (`viz-discovery.mjs` carries a sentinel comment `HELPERS_WALK_v1` "for installer idempotency — do not remove".)

## 7. Hardcoded facts, versions & contracts
- Brand/content facts: None (DEFINED HERE: none; IMPORTED: none).
- User-facing copy/strings (DEFINED HERE):
  - `render-loop.mjs`: `"   ⏳ Webpack bundling (first run may take 30–60s — this is normal)\n"`; per-job lines `"▶ <label> — <compositionId>"`, `"✓ <label> done in <elapsed>s — <sizeMb> MB → <path>"`; summary `"✅ <n> render(s)/still(s) complete in <total>s"`.
  - `viz-discovery.mjs`: usage text `"Usage: viz-discovery <--list|--audit> [--package=<dir>]"` and the `--package` required error; finding strings like `"primitive <name>: missing <name>.discovery.md"`, `"zero harness cases in HARNESS_CASES"`.
  - `package.json` script echoes: `"@sa/render-cli: no build step (source-first .mjs)"`, `"@sa/render-cli: plain ESM .mjs — no tsc surface"`, `"@sa/render-cli: no tests"`.
- Versions (DEFINED HERE):
  - `pkg version 0.1.0`.
  - `HELPERS_WALK_v1` — sentinel marker in `viz-discovery.mjs` gating installer idempotency.
  - Exit codes documented in `viz-discovery.mjs`: `64` (EX_USAGE), `2` (manifest not found/malformed), `1` (audit failed), `0` (ok).
  - Manifest schema described in comments as "T8+" (`{ primitives: string[], helpers?: string[] }`); `T1–T7`/`T8` are SOW task tags, not a numeric schema version. No numeric `SCHEMA_VERSION` defined.
- Path/filename contracts (DEFINED HERE — cross-package contracts consumers must honor):
  - `<repoRoot>/.content-collections/generated/index.js` — `generatedCollectionsPath()`.
  - `renders/<outSubdir>/<slug>` under `repoRoot`, or `$SA_MEDIA_ROOT/renders/<outSubdir>/<slug>` — `outDir()`.
  - Env var `SA_MEDIA_ROOT` routes heavy renders to an external media vault.
  - Props staging: `<base>.props.json` → `<base>-<tag>.props.json`.
  - Assumed render-script location: `<pkg>/src/render/<script>.mjs` (basis for `packageRootFromRenderScript`).
  - Remotion CLI shape emitted by `runJobs`: `npx remotion <render|still> [entryPoint] <compositionId> <outFile> --props <propsFile> [--crf N] [--frame N]`.
  - `viz-discovery.mjs` expects, under `--package=<dir>`: `discovery.manifest.json`, `__harness__/index.ts` (searched by walking up ≤4 levels), `<Name>.discovery.md` files (recursive, skipping `__harness__`/`node_modules`/`dist`/`helpers` and subdirs with their own manifest), optional `helpers/<Name>.discovery.md` (flat).
  - Required doc sections checked: `## What it is`, `## When to use`, `## Params`, `## Composes with`.
  - Harness counting regex: matches the literal pattern `primitive: "<Name>",` (Name = `[A-Z][A-Za-z0-9]*`) inside `__harness__/index.ts`.
  - Retired default (comment only): the old `--package` default `packages/render-remotion/src/viz` was removed ("phase-arch-viz-retire"); `--package` is now required.

## 8. Local glossary
- primitive — a named viz component listed in `discovery.manifest.json#primitives`; must have a `<Name>.discovery.md` doc and ≥1 harness case.
- helper — a pure single-file function listed in `manifest.helpers`; needs a `helpers/<Name>.discovery.md` doc but no harness coverage.
- discovery doc (`.discovery.md`) — markdown file with four required section headers (What it is / When to use / Params / Composes with).
- harness — `__harness__/index.ts` containing `primitive: "Name"` entries the audit counts.
- manifest — `discovery.manifest.json` listing `primitives` and optional `helpers`.
- job — a render/still unit: `{ label, compositionId, outFile, propsFile, crf?, frame? }`.
- outSubdir / slug — output path components used by `makePaths`/`outDir`.
- tsx-safe — importable under `tsx` without triggering `ERR_UNKNOWN_FILE_EXTENSION` on `.svg`; the package's stated zero-React/zero-Remotion constraint.
- SOW — "Statement of Work"; referenced throughout comments (e.g. "SOW Finding 1 / §4.2") as the change's source of truth.
- T1–T8 — task/phase tags referenced in `viz-discovery.mjs` comments (T8 added the helpers walk).

## 9. Unknowns / not visible from here
- Which packages consume `@sa/render-cli` — not visible. Comments name `@sa/hud-sm-shorts`, `@sa/animated-comic`, `@sa/render-remotion`, and `packages/episode-visuals` as historical/contextual, but none of their code is present here.
- The actual shape/content of `discovery.manifest.json`, `__harness__/index.ts`, and `.discovery.md` files — referenced by `viz-discovery.mjs` but not part of this package.
- `install.sh` and its tsx-safe smoke test — referenced in `index.mjs` comments; not present here.
- Remotion version, `remotion.config`, and the `root.tsx` entry points the render loop drives — external to this package.
- Whether/where `viz-discovery.mjs` is invoked (no `bin` registration; not in `exports`) — not visible.
- The SOW document (`§2.2`, `§4.2`, `§7`, "Finding 1") cited throughout — not present.
- ESLint configuration referenced by the `lint` scripts — not in this package (likely at the monorepo root — not visible).
- Whether the listed `@sa/...` siblings still contain the duplicated copies the headers describe removing — not visible from here.



<!-- ============================================================ -->
<!-- FILE: README-render-diagnostics.md -->
<!-- ============================================================ -->

# DUCKTYPER-PACKAGE-SUMMARY — @sa/render-diagnostics

## CARD
- Package: `@sa/render-diagnostics` · Path: `sovereignagents-platform/packages/render-diagnostics`
- Kind: cli + library (private workspace; `bin` entry plus importable pure modules)
- Size: ~3,000 lines / 31 TypeScript source files + 1 JSON schema · Tests: yes (8 `*.test.ts`) · Golden/snapshot fixtures: no golden output snapshots; hand-authored **input** fixtures yes (`test/fixtures/`)
- Maturity (one word): solid
- Purity: mixed — `checks/`, `pipelines/`, and the arithmetic in `core/differ.ts`/`core/sampler.ts`/`core/pixel-diff.ts` are pure; `commands/`, `core/render-driver.ts`, `core/frame-hash.ts`, `core/provenance.ts` carry the filesystem/child-process/clock effects.
- Defines brand/content facts here? no — only a default content stem `001-memory-architecture` (`src/cli.ts`) and test-fixture voice-over text.
- Most load-bearing thing it provides: drives existing render/compile pipelines via `make`, hashes decoded frames, and produces/diffs a `REPORT.json` baseline.
- Top risks / smells:
  - `sharp` is imported **statically** in `core/frame-hash.ts` (for `hashStill`), contradicting the README claim that `sharp` is only dynamically imported and a failed install "leaves the rest of the package fully working."
  - Pipeline C (`src/pipelines/pipeline-c.ts`) is built and tested but **not wired**: no `runPipelineC` exists in `core/render-driver.ts` (its own comment references one) and the CLI `--pipeline` only accepts `a|b|both`.
  - `capture` chain omits `probe`, but `baseline` refuses to write without a probe result — a clean `capture` cannot complete without a separately-run `probe`.

## 1. One line
A private CLI-plus-library tool that drives the monorepo's existing `make`-based render/compile pipelines, hashes decoded frames, and records a versioned `REPORT.json` that a later run can regression-diff for byte-identity.

## 2. What it is
`@sa/render-diagnostics` is a verification harness: it contains no rendering logic of its own. It invokes the monorepo's `make` targets to render content, hashes the *decoded* video frames (or a still PNG) with deterministic methods, samples those hashes, and writes a `REPORT.json` "baseline". A later checkpoint run can be `diff`'d against that baseline to detect whether a render changed. It also runs a registry of seven named "checks" (environment, content identifiers, content-collections shape, frame-count integrity, render-artifact existence, build provenance, materialized-IR alignment) at different stages. "Pipeline A" = slides (`make animated-comic-render`); "Pipeline B" = episodes (`make episode-materialize` + `render.mjs`); "Pipeline C" = daily-post stills (`make hud-sm-shorts-still`).

## 3. Public surface — what it exposes / what it can do

### Entry points
- `bin/render-diagnostics.mjs` — plain-ESM dispatcher; spawns `node --import tsx src/cli.ts` and forwards argv/exit code. Mapped in `package.json` `bin` as `render-diagnostics`.
- `src/cli.ts` — argument parsing (`node:util parseArgs`) and subcommand dispatch.

### CLI subcommands (`src/cli.ts` → `src/commands/*`)
- `preflight` — runs checks 1, 2, 3, 6 (cold-checkout safe).
- `render` — drives each pipeline×ratio target via `make`; for Pipeline B runs check 7 on the freshly compiled IR.
- `hash` — runs check 5 (artifact exists), then frame-hashes (`ffmpeg framemd5`), then check 4 (frame-count integrity).
- `sample` — applies per-pipeline sampling (content-aware for A, fixed-stride for B).
- `probe` — determinism probe (renders twice, compares); selects diff comparison mode; mandatory input to `baseline`.
- `baseline` — assembles `REPORT.json`; refuses without a probe result.
- `diff` — provenance gate + sampled-hash comparison + best-effort pixel enrichment.
- `capture` — convenience chain `preflight → render → hash → sample → baseline`, stop at first non-zero exit.

### Load-bearing library exports
- `run(argv: string[]): Promise<CliOutcome>` — parse + dispatch; never throws (`src/cli.ts`). Also `parseCliArgs`, `exitCodeFor(outcome): 0|1|2|3`, `mapError(error): 2|3`.
- `diff(baseline: ReportV1, checkpoint: ReportV1): DiffOutcome` — pure diff core (`src/core/differ.ts`).
- `hashRender(mp4Path: string): Promise<HashRenderResult>` and `hashStill(pngPath: string): Promise<HashRenderResult>` (`src/core/frame-hash.ts`); plus `ffprobeVideoFrameCount`, `parseFramemd5Output`, `parseFfprobeCount`, `buildFramemd5Args`, `buildFfprobeFrameCountArgs`, `framemd5InvocationString`, `stillHashInvocationString`.
- `writeReport(report, filePath)` / `readReport(filePath)` / `validateReportV1(input): ReportV1` / `toSnake` / `toCamel` (`src/core/report.ts`).
- `sampleContentAware(hashes, {coarseStride})` / `sampleFixedStride(hashes, {stride})` (`src/core/sampler.ts`).
- `describeFrameDiff(a, b)` / `diffRawBuffers(...)` (`src/core/pixel-diff.ts`).
- `evaluateProbeArm`, `combinePipelineBResult`, `overallProbeResult` (`src/commands/probe.ts`).
- Seven checks barrel (`src/checks/index.ts`): `checkEnvResolution`, `checkContentIdentifier`, `resolveContentId`, `checkCollectionValidity`, `checkFrameCount`, `checkRenderArtifactExistence`, `checkBuildProvenance`, `checkMaterializedIrAlignment`, plus `preflightChecks`, `runPreflightChecks`, `PreflightContext`, `RegisteredCheck`.
- `assertArtifactFresh(input: FreshnessInput): Promise<FreshnessResult>` (`src/checks/freshness-guard.ts`) — S12 staleness guard. **Not invoked by any command in this package.**
- Pipeline invocation builders: `buildPipelineAInvocation`, `buildPipelineBInvocations`, `materializedIrPath`, `buildPipelineCInvocation`, `DEFAULT_STILL_FRAME`.
- `getPackageProvenance(): PackageProvenance` (`src/core/provenance.ts`).
- Types: `ReportV1`, `RenderRecord`, `DeterminismProbe`, `RenderIdenticalEntry`, `ProvenanceMismatch`, `CheckResult`, `Pipeline`, `Ratio`, `ContentId`, `RenderTarget`, `HashMethod`, `Sample`, `UsageError`, `EnvironmentError`.

## 4. Dependencies
- Internal (workspace) packages: **None imported.** It declares itself a workspace of `sovereignagents-monorepo` and walks up to the repo root at runtime (`findRepoRoot` in `src/cli.ts`), but imports no `@sa/*` package by code. It drives sibling packages only through `make`/`node` subprocesses (e.g. `packages/comic-episodes`, `COMIC_PACKAGE_REL` in `core/render-driver.ts`).
- Notable external packages: `sharp` `^0.33.0` (only runtime dep — pixel decode in `core/pixel-diff.ts` dynamically, and `core/frame-hash.ts`/`test/pipeline-c.test.ts` statically). Dev: `tsx`, `vitest`, `@vitest/coverage-v8`, `typescript`, `@types/node`. External tools required on `PATH` at runtime (not npm deps): `ffmpeg`, `ffprobe`, `make`, `node`, `git`.
- Declared-but-unused: none observed — `sharp` is the sole declared dependency and is imported.
- Deliberately absent: `zod` (README + `core/report.ts` comment explain the validator is hand-written to avoid contributing a constraint to the monorepo's dependency resolution).

## 5. Internal structure
- `src/cli.ts` — argv parsing, repo-root discovery, dispatch, exit-code mapping, `capture` orchestration.
- `src/types.ts` — shared camelCase types + `UsageError`/`EnvironmentError`.
- `src/checks/` — the seven checks (pure, dependency-injected) + `index.ts` registry; plus `freshness-guard.ts` (S12, separate from the seven).
- `src/core/` — `render-driver.ts` (subprocess orchestration, output discovery), `frame-hash.ts` (framemd5 + still hashing), `sampler.ts`, `differ.ts`, `pixel-diff.ts`, `report.ts` (serialization + hand-written validator), `provenance.ts`.
- `src/commands/` — one module per subcommand + `diag-state.ts` (intermediate `_diag-state.json`/`_probe.json`) and `shared.ts` (`.env` parse, fs helpers, content-collections loader, progress).
- `src/pipelines/` — `pipeline-a.ts`, `pipeline-b.ts`, `pipeline-c.ts` (pure invocation construction).
- `src/schema/report.schema.json` — on-disk snake_case `REPORT.json` contract (JSON Schema draft-07).
- `test/` — vitest unit tests + `fixtures/` (`helpers.ts`, `ir-aligned.json`, `ir-misaligned.json`; tests also read `framemd5-video-only.txt` and `ffprobe-count.txt`, which are referenced but not present in the supplied dump).
- `bin/render-diagnostics.mjs` — the dispatcher.

## 6. State & maturity
- Purity: **mixed.**
  - Filesystem: `readFile`/`writeFile`/`mkdir`/`stat`/`readdir`/`mkdtemp`/`rm` in `core/frame-hash.ts`, `core/render-driver.ts`, `core/report.ts`, `core/pixel-diff.ts` (via diff command), `commands/diag-state.ts`, `commands/diff.ts`, `checks/freshness-guard.ts`; synchronous `statSync`/`readFileSync` in `commands/shared.ts`, `cli.ts`, `core/provenance.ts`. Effects enter directly via imported `node:fs` APIs, **except** the seven checks, which receive `fileExists`/`dirExists`/`env` as injected ports (`PreflightContext` in `checks/index.ts`).
  - Child process: `spawn` in `core/render-driver.ts` (`runProcess`); `spawnSync("git", …)` in `core/provenance.ts`. Called directly.
  - Clock: `Date.now()` / `new Date()` throughout for timing and report timestamps (`commands/*`, `cli.ts`, `core/render-driver.ts`).
  - Network: none observed.
  - Randomness: no `Math.random`; `mkdtemp` produces OS-random temp dirs only.
- Determinism: report `generatedAt`/probe `ranAt` come from `new Date()` and are **not injectable**, so `REPORT.json` is not byte-reproducible across runs. Frame hashing itself is deterministic by design (`ffmpeg framemd5`, fixed `rgb24`, `-map 0:v:0`; `sha256` of decoded RGBA for stills). Tests pin time via `FIXED_RAN_AT` in `test/fixtures/helpers.ts` and use hand-authored input fixtures; no golden-output/snapshot tests observed.
- Solid / production-looking: the A/B baseline→diff path — checks registry, `differ.ts` provenance gate + comparison-mode selection, `report.ts` round-trip (snake/camel) and validator, sampler, probe arm logic — all unit-tested.
- Stubbed / placeholder / WIP: Pipeline C and its supporting leaves (`pipeline-c.ts`, `hashStill`, `freshness-guard.ts`) are implemented and tested but not reachable through any command — appear to be RH-3/RH-4 groundwork ("Phase HUD-RH" comments).
- Dead / suspicious / duplicated:
  - `runPipelineC` is referenced in `pipeline-c.ts`'s header comment but **does not exist** in `core/render-driver.ts`.
  - `assertArtifactFresh` and `hashStill` have no in-package caller (only tests).
  - `buildDriverContext` is duplicated near-verbatim in `commands/render.ts` and `commands/probe.ts`.
  - `core/report.ts` `PIPELINES = ["a","b","c"]` and `types.ts` `Pipeline` allow `"c"`, but `schema/report.schema.json` restricts `pipeline` enums to `["a","b"]` — schema and code diverge.
  - README states `sharp` is loaded only by dynamic import in `pixel-diff.ts`; `core/frame-hash.ts` imports it statically.
  - `capture` (stages in `cli.ts`) excludes `probe`, yet `commands/baseline.ts` throws `UsageError` without a probe result.
- Notable TODO/FIXME/HACK comments: None observed (no literal `TODO`/`FIXME`/`HACK` markers; the code carries extensive `C1`–`C9`/`S12`/`RH-*` design-reference comments instead).

## 7. Hardcoded facts, versions & contracts

### Brand/content facts
- Default content stem `"001-memory-architecture"` (DEFINED HERE — `src/cli.ts`, used as `--content` default and in fixtures/tests); its derived slug `"memory-architecture"`.
- Test-fixture voice-over text (DEFINED HERE — `test/fixtures/ir-aligned.json` / `ir-misaligned.json`): "Memory is not a warehouse.", "It is a process.", "And it forgets on purpose." (input fixtures only, not product brand facts).
- No colors/hex, palette names, fonts, or typography values defined here.

### User-facing copy/strings
- CLI/console messages only (DEFINED HERE), e.g. `capture plan: preflight → render → hash → sample → baseline …`, progress lines, and check pass/fail messages. No end-user product copy.

### Versions / schema identifiers (all DEFINED HERE)
- `pkg version "0.1.0"` (`package.json`).
- `schemaVersion: "1"` / schema const `"schema_version": "1"` — the `REPORT.json` schema version.
- `SOW_REVISION = "8"` (`commands/baseline.ts`).
- `AMENDMENT_REVISION = "Phase 0a"` (`commands/baseline.ts`).
- `engines`: node `">=22"`, npm `">=10.9"`.
- Schema `$id`: `https://sovereignagents.dev/schemas/render-diagnostics/report.schema.json` (draft-07).
- Magic numbers: `STRIDE_DRIFT_THRESHOLD_PCT = 0.01` (`baseline.ts`); `DEFAULT_TOLERANCE_THRESHOLD = 0.5` (`probe.ts`); `DEFAULT_COARSE_STRIDE = 15`, `DEFAULT_PIPELINE_B_STRIDE = 3` (`sampler.ts`); `DEFAULT_STILL_FRAME = 30` (`pipeline-c.ts`); `MAX_ENRICHED_FRAMES = 20` (`diff.ts`); `HEARTBEAT_MS = 30_000`, `TAIL_LIMIT = 16*1024`, default subprocess timeout 45 min (`render-driver.ts`).
- Fixed vocabularies: `ALL_RATIOS = ["1x1","9x16","4x5"]` (`shared.ts`); `Pipeline = "a"|"b"|"c"`, `Ratio = "1x1"|"9x16"|"4x5"` (`types.ts`).

### Path / filename contracts
- Render output discovered under `$SA_MEDIA_ROOT/renders/**.mp4` (newest after render start) — `core/render-driver.ts`.
- Tool artifacts default to `$SA_MEDIA_ROOT/render-diagnostics/`, falling back to `<repo>/.render-diagnostics` (`src/cli.ts`); filenames `_diag-state.json`, `_probe.json` (`commands/diag-state.ts`), `REPORT.json` (`baseline.ts`), `REPORT.diff.json` (`diff.ts`).
- Materialized IR read from `<repo>/.episode-cache/<file-stem>.ir.json` (`pipelines/pipeline-b.ts` `materializedIrPath`).
- Content-collections index loaded from `<repo>/.content-collections/generated/index.js`, expecting export `allProtocols` or `protocols` (`commands/shared.ts`).
- Content dirs by pipeline: `content/protocols` (a), `content/episodes` (b), `content/daily-posts` (c); content file pattern `<dir>/<file-stem>.md` (`checks/content-identifier.ts`).
- `make` targets driven (cross-package contracts honored, not defined): `make animated-comic-render protocol=<slug> ratio=<ratio> quality=social`; `make episode-materialize episode=<stem>`; `node src/render/render.mjs --episode=<stem> --ratio=<ratio> --quality=social --skip-compile` (run from `packages/comic-episodes`); `make hud-sm-shorts-still post=<date> format=<ratio> frame=<n>`.
- Hash method recorded in reports: `ffmpeg -hide_banner -loglevel error -i <VIDEO> -map 0:v:0 -pix_fmt rgb24 -f framemd5 <OUT>`.

## 8. Local glossary
- **Pipeline A / B / C** — slides (`animated-comic`), episodes (`comic-episodes`), and daily-post stills (`hud-sm-shorts`) render paths.
- **file stem vs slug** — a content file's on-disk stem (`001-memory-architecture`) vs its content-collections slug (`memory-architecture`); resolver is pipeline-scoped (`resolveContentId`).
- **preflight checks** — the four genuine pre-render checks (1 env, 2 content-id, 3 collection, 6 provenance); 4/5 are render-dependent (run in `hash`), 7 runs in `render`.
- **determinism probe** — render-twice-and-compare; result `pass`→`exact` diff mode, `fail`→`tolerance` mode. Pipeline B has two never-collapsed arms (render-determinism, compile+render-determinism).
- **REPORT.json / baseline / checkpoint / diff** — the recorded artifact; a baseline is the reference, a checkpoint is a later run, `diff` compares them.
- **content-aware / fixed-stride sampling** — keep changed frames + coarse-stride witnesses (A) vs every Nth frame (B).
- **materialized IR / alignment / duration_source** — Pipeline B's compiled intermediate; "aligned" = every voice event has a non-empty `debug.align.wordTimings`; `duration_source` derived as `measured` vs `estimate-contaminated`.
- **provenance gate / provenance-mismatch** — pre-comparison check that baseline and checkpoint were produced the same way; a mismatch is a distinct error class, not a render-identical failure.
- **freshness guard (S12) / fake-green** — `assertArtifactFresh` aborts a verdict when the artifact predates its source; "fake-green" = a passing verdict measured against a stale/unrefreshed artifact.
- **hashStill / still-input leaf** — sibling of `hashRender` that `sha256`-hashes decoded RGBA pixels of a single PNG.

## 9. Unknowns / not visible from here
- Which packages or CI consume `@sa/render-diagnostics` — not visible (it imports no workspace package and is `"private": true`).
- The shapes/behaviour of the `make` targets and sibling render scripts (`render.mjs`, `still.mjs`, `comic-episodes`) — driven as subprocesses; their internals are external.
- The content-collections `index.js` runtime shape beyond the `allProtocols`/`protocols`/`slug`/`format`/`slides` fields the loader/check touch.
- The referenced SOW/amendment documents ("SOW Rev 8", "Phase 0a", "Phase WP Rev K §C", "design §3–§8", `C1`–`C9`, `D-F1`, `D-G1`) — cited throughout but not included here.
- Test fixtures `framemd5-video-only.txt` and `ffprobe-count.txt` are referenced by `test/frame-hash.test.ts` but their contents are not present in the supplied files.
- `INSTALL.sh` (mentioned in README as "one directory up from `payload/`") and the `payload/` layout are not present in this package directory.
- Whether Pipeline C is intended to be CLI-reachable in a later revision, or remains internal groundwork — not determinable from the code as given.
- Exact total line count is an estimate (files not measured line-by-line on disk; supplied as a text dump).



<!-- ============================================================ -->
<!-- FILE: README-render-remotion.md -->
<!-- ============================================================ -->

# @sa/render-remotion — Package Summary

## CARD
- Package: `@sa/render-remotion` · Path: `packages/render-remotion`
- Kind: library
- Size: ~3,000 lines / ~18 live source files (+5 dead `.ts` in `tokens.dead/`, +6 `.yaml`) · Tests: no · Golden/snapshot fixtures: no
- Maturity (one word): mixed
- Purity: mixed — pure data/helpers (`tokens.ts`, `subtitle-chunker.ts`) vs. React/Remotion render components; only runtime side-effect is `console.warn` in the variant guards
- Defines brand/content facts here? yes — palette hexes, character variant names, world-prop & scene names
- Most load-bearing thing it provides: frame-deterministic Remotion component substrate (characters, world props, grid/radar, design tokens) for video compositions
- Top risks / smells:
  - `@sa/brand`, `@sa/assets`, `@sa/core` are imported but NOT declared in `package.json` (only resolved via `tsconfig.json` `paths`).
  - `katex ^0.17.0` is a declared dependency with no observable import anywhere in this package.
  - Dead duplicate token dir `src/tokens.dead/` is retained and its values diverge from live `src/tokens.ts`; scene layer is mostly stubs (only `Shelves` is real).

## 1. One line
A library of frame-deterministic (Remotion-native, no framer-motion) React/SVG components and design tokens — characters, world-building props, grid/radar overlays, scene primitives, subtitle chunking, and static adapters around brand primitives — meant to be composed inside Remotion video compositions.

## 2. What it is
This package exposes building blocks for rendering video frames with Remotion. "Frame-deterministic" means each component computes its appearance purely from the current frame number (via Remotion's `useCurrentFrame`/`useVideoConfig`) rather than wall-clock animation, so the same frame always renders identically. It provides three cartoon "characters" (Mator, Quackster, Rod/ProfRod) backed by an external asset registry, a large catalogue of "world props" (trees, towers, desks, signs, etc.) drawn as inline SVG `<g>` groups, atmospheric overlays (animated grid, radar sweep), reusable design tokens (colors, timings, gradients, box styles), and small pure utilities (a subtitle phrase-chunker and variant-string validators). It also re-exports living-background components and brand "Static*" adapters from sibling packages.

## 3. Public surface — what it exposes / what it can do
Barrel is `src/index.ts`. Subpath `./tokens` → `src/tokens.ts`; wildcard `./*` → `src/*.ts`.

Design tokens (`src/tokens.ts`, also via `@sa/render-remotion/tokens`)
- `colors`, `fonts` — re-exported from `@sa/brand`.
- `gradients`, `shadows` — `gradients.hero` (4-layer CSS gradient string); `shadows.soft|card|elevated`.
- `NOTATION_COLORS`, `TIMINGS_MS`, `LAYER_OPACITY`, `BOX_STYLE`, `DIAGRAM_TIMINGS` — token records + their `…Key` types.
- `msToFrames(ms: number, fps: number): number` — ms→frame conversion.
- `diagramPhaseFromFrame(localFrame: number, fps: number, holdFrames?: number): { phase: "build"|"reveal"|"hold"|"unbuild"; phaseProgress: number }` — pure lifecycle-phase resolver.

Atmospheric components
- `RemotionGrid` — animated subtle SVG grid (`src/RemotionGrid.tsx`).
- `RemotionRadar` — frame-driven radar sweep (`src/RemotionRadar.tsx`).

Characters (each renders an `<img>` from an external registry)
- `RemotionMator` + `RemotionMatorProps` (`src/RemotionMator.tsx`).
- `RemotionQuackster` + `RemotionQuacksterProps` (`src/RemotionQuackster.tsx`).
- `RemotionRod` + `RemotionRodProps` (`src/RemotionRod.tsx`) — component keeps the "Rod" name but uses `PROFROD_*` assets/`ProfRodVariant`.

Variant guards (string → typed-variant narrowing, warn-on-miss)
- `toMatorVariant`, `isMatorVariant` (`src/matorVariantGuard.ts`).
- `toProfRodVariant`, `isProfRodVariant`, `listProfRodVariants` (`src/profrodVariantGuard.ts`).
- `toQuacksterVariant`, `isQuacksterVariant`, `listQuacksterVariants` (`src/quacksterVariantGuard.ts`).

Adapters & hooks (`src/adapters.tsx`, `src/adapterHooks.ts`)
- `StaticSovereignGrid`, `StaticRadarSweep`, `StaticNoiseOverlay`, `StaticClawChevron`, `StaticRetroSeal`, `StaticBlueprintNodes`, `StaticStarburst`, `StaticAtomicOrbital`, `StaticBoomerang` — wrap `@sa/brand` primitives with animation frozen (`animate={false}`).
- `useBrandProgress(): number` (frame/duration), `useCycleProgress(periodInFrames: number): number` (looping 0→1).

Audio
- `SafeAudio` — null-safe wrapper around Remotion `<Audio>`; renders nothing if `src` is falsy (`src/SafeAudio.tsx`).

Living backgrounds (`src/livingBackgrounds.ts`, pure re-export shim)
- `renderLivingBackground`, `isLivingBackground`, `resolveLivingBgColors`, `speedFromSeed`, `LIVING_BACKGROUND_VARIANTS`, `LivingBackgroundRemotion`, `Starfield`, `OrbitalCluster`, `DiamondWaveLattice`, `BoomerangField`, `GradientAtmosphere`, `OrbitingSatellites`, `InfinityDance`, `DriftField`, `MarbleAtmosphere`; types `LivingBackgroundVariant`, `LivingBgColors`.

World props (`src/worldProps.tsx`)
- `W` palette constant; `WorldPropProps`; `PROP_GRAMMAR` (`@deprecated`).
- ~31 SVG components: `AtomicTree`, `BoomerangShrub`, `OrbitalCloud`, `RollingHill`, `HorizonStrip`, `RetroHouse`, `GoogieTower`, `AutomationWorkshop`, `OperatorDesk`, `ComputeStack`, `AtomicLamp`, `RetroScreen`, `StreetLamp`, `StarburstOrnament`, `OrbitalDecoration`, `KidneyShape`, `BoomerangShape`, `AtomicSun`, `CredentialNode`, `DomeLab`, `RetroKiosk`, `RoundedBench`, `PlanterPod`, `OrbitalSculpture`, `Signpost`, `BoomerangBanner`, `WallPanel`, `ModularShelf`, `WorkflowCapsule`, `DispatchBox`, `DataPipe`.
- `renderPropInner(el: PlacedProp, base: WorldPropProps): React.ReactNode` and `renderElement(el, i, depth?)` — kind-switch dispatchers; `renderElement` optionally applies "Paper Mario" depth + contact shadow.

NOT in the barrel (reachable only via the `./*` wildcard subpath, e.g. `@sa/render-remotion/subtitle-chunker`)
- `chunkSubtitles(cleanText: string, wordTimings: WordTiming[]): SubtitlePhrase[]` + `WordTiming`, `SubtitlePhrase` (`src/subtitle-chunker.ts`).
- `src/scenes/`: `Shelves` + `ShelvesState`/`ShelvesProps`; `getSceneComponent(sceneId: string)`; `SceneProps`; stub scenes `Pipeline`, `Graph`, `Inventory`, `ZoomStack`, `SplitReveal`.

## 4. Dependencies
Internal (workspace)
- `@sa/atmospherics` — declared dep; `src/livingBackgrounds.ts` re-exports its `adapters/remotion` surface.
- `@sa/brand` — used by `adapters.tsx` (`SovereignGrid`, `RadarSweep`, `NoiseOverlay`, `ClawChevron`, `RetroSeal`, `BlueprintNodes`, `Starburst`, `AtomicOrbital`, `Boomerang` + prop types), `tokens.ts` (`colors`, `fonts`), `worldProps.tsx` (`@sa/brand/colors`). NOT in `package.json`.
- `@sa/assets` — used by the three character components and the variant guards (`MatorRegistry`/`MatorTypes`, `QuacksterRegistry`/`QuacksterTypes`, `ProfRodRegistry`/`ProfRodTypes`). NOT in `package.json`.
- `@sa/core` — used by `worldProps.tsx` (`PROP_CLASS`, `depthTransform`, `propDepthFromY`, `PlacedProp`, `PropKind`). NOT in `package.json`.
- `@sa/studio` — present in `tsconfig.json` `paths` but no observable import.

Notable external
- `remotion` (^4.0.0, peer) — `useCurrentFrame`, `useVideoConfig`, `Audio`, `staticFile`.
- `react` / `react-dom` (^19, peer) — all components.

Declared-but-unused
- `katex` (^0.17.0) — listed under `dependencies`; no import observed in any file here. (Token comments reference a `src/viz/notation/` area that is not present in this package's files; if such files exist they are not visible from here.)

## 5. Internal structure
- `src/index.ts` — barrel; documents removed exports (`VideoThumbnail*`, `ThumbnailAspectRatio`, `CharacterRenderer`).
- `src/tokens.ts` — single source of truth for tokens; inlined viz/diagram tokens with idempotency sentinels.
- `src/tokens.dead/` — retired former `tokens/` dir (`boxes.ts`, `colors.ts`, `index.ts`, `layers.ts`, `timings.ts` + `README.md`, `RETIRED.md`); marked safe to delete.
- `src/RemotionGrid.tsx`, `src/RemotionRadar.tsx` — atmospheric SVG overlays.
- `src/RemotionMator.tsx`, `src/RemotionQuackster.tsx`, `src/RemotionRod.tsx` — character `<img>` wrappers.
- `src/matorVariantGuard.ts`, `src/profrodVariantGuard.ts`, `src/quacksterVariantGuard.ts` — variant validators.
- `src/adapters.tsx`, `src/adapterHooks.ts` — static brand-primitive adapters + progress hooks.
- `src/SafeAudio.tsx` — null-safe audio wrapper.
- `src/livingBackgrounds.ts` — back-compat re-export shim to `@sa/atmospherics`.
- `src/worldProps.tsx` — the large prop catalogue + dispatchers (largest file).
- `src/subtitle-chunker.ts` — pure subtitle phrase chunker.
- `src/scenes/` — `Shelves.tsx` (real), `index.ts` (registry + stubs), `*.yaml` scene definitions.
- `tsconfig.json` — extends `../../tsconfig.base.json`; `jsx: react-jsx`; workspace path aliases.

## 6. State & maturity
- Purity: mixed. React/Remotion components render SVG/DOM (rendering effects). The only JS runtime side-effect is `console.warn` via `warnOnce` in `profrodVariantGuard.ts` and `quacksterVariantGuard.ts`, and a `console.warn` in `matorVariantGuard.ts` (`toMatorVariant`). All character/registry data and asset URLs enter by import from `@sa/assets` (not injected). No filesystem, network, child-process, clock, or randomness observed in this package's own code.
- Determinism: no `Math.random`, no `Date.now`/`new Date`, no network observed. Animation is frame-derived (`useCurrentFrame`/`useVideoConfig`) plus deterministic `Math.sin`/`Math.cos`. `subtitle-chunker.ts` and the token helpers are pure. No golden/snapshot/determinism tests present (test script is a no-op).
- Solid / production-looking: `worldProps.tsx` (full prop catalogue + depth dispatcher), `tokens.ts`, the three character components, `RemotionGrid`, `RemotionRadar`, `SafeAudio`, `subtitle-chunker.ts`, the variant guards, `scenes/Shelves.tsx`.
- Stubbed / placeholder / WIP: `scenes/index.ts` `Pipeline`/`Graph`/`Inventory`/`ZoomStack`/`SplitReveal` render `StubScene` placeholders ("Phase 4 deliberate scope cap"); `scenes/graph.yaml`, `inventory.yaml`, `pipeline.yaml`, `split-reveal.yaml`, `zoom-stack.yaml` are identical boilerplate stubs (only `shelves.yaml` is filled in).
- Dead / suspicious / duplicated: `src/tokens.dead/` is a retired duplicate of the live token surface (`RETIRED.md`: "Safe to delete entirely…"). Its values diverge from `tokens.ts` — e.g. dead `colors.ts` maps `equationDim → colors.foregroundMuted` and `definitionFill → colors.card`, whereas live `tokens.ts` maps `equationDim → colors.foregroundMid` and `definitionFill → colors.background`. `PROP_GRAMMAR` is `@deprecated` (kept for back-compat, "Zero external importers at extraction time").
- Notable TODO/FIXME/HACK: None observed (no `TODO`/`FIXME`/`HACK` literals). Phase-tag comments present instead (e.g. `phase-wp-04a-depth`, `phase-df-01-facing-resolver`).

## 7. Hardcoded facts, versions & contracts
- Brand/content facts:
  - `W` palette literals DEFINED HERE (`worldProps.tsx`): `card="#F5F1E8"`, `muted="#7A726A"`, `terracotta="#CC5C30"`, `sage="#5E9470"`, `navy="#2A3557"`. The rest of `W` is IMPORTED from `@sa/brand` (`colors.primary`/`secondary`/`accent`/`background`/`foreground`/`panelBorder`; inline comments claim `#E8621A`, `#3D9990`, `#D4A017`, `#FAF7F0`, `#2A2520`, `#DDD5C8`).
  - `Shelves.tsx` DEFINED HERE: `SHELF_COLOR="#8B6B4A"`, `ITEM_COLORS=["#E8621A","#3D9990","#D4A017"]`.
  - `scenes/index.ts` stub colors DEFINED HERE: fill `"#faf7f0"`, text `"#666"`; accents Pipeline `"#3D9990"`, Graph `"#E8621A"`, Inventory `"#D4A017"`, ZoomStack `"#8B6B4A"`, SplitReveal `"#2A3557"`.
  - `RemotionGrid` default `color="hsl(30, 10%, 15%)"`; `RemotionRadar` default `color="hsl(175, 45%, 42%)"` (DEFINED HERE).
  - `tokens.ts` `gradients.hero` hsl stops (DEFINED HERE): `hsl(24 85% 55% / 0.10)`, `hsl(175 45% 42% / 0.08)`, `hsl(45 70% 50% / 0.10)`, base `hsl(42 30% 97%)`→`hsl(40 28% 95%)`; `shadows` use `hsl(30 10% 15% / …)`.
  - Character variant names DEFINED HERE: `matorVariantGuard.ts` `KNOWN_VARIANTS` = `default, greeting, celebrating, confused, teaching, reading, searching, working, studying, watching, building, seedling, rocket, trophy, automation, lightning, chatting, analytics, prompting, integrating, scaling, support, sales, strategy, mouth-closed, mouth-mid, mouth-wide` (27). `quacksterVariantGuard.ts` = `default, casting, scheming, triumphant, confused, teaching, shocked, smug, tired, reading, thinking, mouth-closed, mouth-mid, mouth-wide` (14). ProfRod variant names are IMPORTED (`PROFROD_POSES` from `@sa/assets/.../ProfRodTypes`).
  - World-prop kind names DEFINED HERE (the ~31 components in §3) and scene ids DEFINED HERE: `shelves, pipeline, graph, inventory, zoom-stack, split-reveal`; `ShelvesState` = `empty, 1-filled, 2-filled, 3-filled, all-filled`.
  - Visual magic numbers DEFINED HERE: char default `size=400`; grid `size=2800, cell=56, majorEvery=5`; subtitle `MAX_WORDS=5`, `MIN_WORDS_BEFORE_CLAUSE_BREAK=2`, `PAUSE_THRESHOLD_MS=400`; depth `DEPTH_BLUR_MAX=1.5`, `SHADOW_BASE_RX=40`, `SHADOW_FLATTEN=0.18`, `SHADOW_BASE_OPACITY=0.18`.
- User-facing copy/strings: scene stub labels `"Pipeline"`, `"Graph"`, `"Inventory"`, `"ZoomStack"`, `"SplitReveal"` and `state: … · phase: …` (`scenes/index.ts`); `console.warn` messages in the variant guards. Character alt text is IMPORTED (`*_ALT_TEXTS` from `@sa/assets`).
- Versions (DEFINED HERE in `package.json` unless noted): pkg `version "0.0.0"`; deps `@sa/atmospherics: "*"`, `katex: "^0.17.0"`; peers `react: "^19"`, `react-dom: "^19"`, `remotion: "^4.0.0"`. Idempotency sentinels DEFINED HERE in `tokens.ts`: `VIZ_TOKENS_INLINED_v1`, `DIAGRAM_TIMINGS_INLINED_v1`. Timing records DEFINED HERE: `TIMINGS_MS` (`entryConfident:200, dwell:400, exitSoft:150, termRestDelay:80`), `DIAGRAM_TIMINGS` (`build:400, reveal:600, hold:3000, unbuild:300`), `LAYER_OPACITY` (`background:1.0, equationInactive:0.4, equationActive:1.0, annotation:0.9`).
- Path/filename contracts:
  - Subpath export contract: `@sa/render-remotion/tokens` (→ `src/tokens.ts`); wildcard `@sa/render-remotion/<name>` (→ `src/<name>.ts`).
  - `SafeAudio` passes its `src` to Remotion `staticFile(src)` — `src` is a path relative to Remotion's `publicDir` (contract owned by the calling composition, not defined here).
  - Character components set `<img src=…>` from `MATOR_ASSETS`/`QUACKSTER_ASSETS`/`PROFROD_ASSETS` (URLs IMPORTED from `@sa/assets`; not defined here).
  - `scenes/*.yaml` carry `sceneId` strings matching the `REGISTRY` keys in `scenes/index.ts`.

## 8. Local glossary
- Frame-deterministic / "Remotion-native": appearance derived from the current frame, no framer-motion (repeated in component headers).
- Static adapter (`Static*`): a wrapper that renders a `@sa/brand` animated primitive with `animate={false}` so it is frozen per-frame.
- Variant guard: runtime narrowing of an arbitrary string to a known character-variant union, falling back to `"default"` and warning once on a miss.
- World prop / prop grammar: an SVG scene element; `PROP_CLASS` buckets `ANCHORED`/`SUSPENDED`/`ORBITAL` decide placement/physics (sourced from `@sa/core`).
- Prop depth / "Paper Mario depth": optional per-prop scale, blur, and contact shadow applied by `renderElement` for `ANCHORED` props when a `depth` arg is supplied.
- Scene / `transitionPhase`: a stateful SVG component (e.g. `Shelves`) that interpolates between adjacent states; `transitionPhase` 0→1 blends previous→current state.
- Lifecycle phases (`build`/`reveal`/`hold`/`unbuild`): the four stages a diagram primitive walks, resolved by `diagramPhaseFromFrame`.
- Living background: animated full-frame background variant; here only re-exported from `@sa/atmospherics`.

## 9. Unknowns / not visible from here
- Which packages consume `@sa/render-remotion` is not visible (index.ts mentions "director packages", "animated-comic", "hud-sm-shorts", "comic-slides", "comic-episodes", "comic-primitives" — none present here).
- Shapes/values inside `@sa/brand`, `@sa/assets`, `@sa/core`, `@sa/atmospherics`, `@sa/studio` are not visible: actual `colors.*` values, the `MatorVariant`/`QuacksterVariant`/`ProfRodVariant` unions, `PROFROD_POSES`, asset URLs, `PlacedProp`/`PropKind` shapes, `PROP_CLASS` membership, and the living-background surface.
- `katex`'s purpose here is undetermined — no importer is present; the referenced `src/viz/notation/` area is not in this package's files.
- Why `@sa/brand`/`@sa/assets`/`@sa/core` are absent from `package.json` (intentional vs. omission) cannot be determined from here.
- Remotion `<Composition>` registration, the renderer that calls `getSceneComponent`/`renderElement`, fps/aspect-ratio defaults, and `publicDir` layout live outside this package.
- No tests or fixtures exist here, so the intended runtime contracts are inferred from source comments only.
- Total exact line count is estimated, not measured (files were read from a provided dump, not the live tree).



<!-- ============================================================ -->
<!-- FILE: README-sa-agents.md -->
<!-- ============================================================ -->

## CARD

- Package: `@sa/sa-agents` · Path: `sovereignagents-platform/packages/sa-agents/`
- Kind: library
- Size: ~560 lines / 4 source files (`src/*.ts`) · Tests: declared but source NOT in provided files · Golden/snapshot fixtures: referenced (`bridge-payloads.json`) but NOT in provided files
- Maturity (one word): mixed
- Purity: mixed — `bridge-protocol.ts` is pure schemas; `escalation-handler.ts` + `ts-bridge-client.ts` do filesystem/stdin/clock/random
- Defines brand/content facts here? yes — objection/severity/status enum vocab; `bibleSection` `§N` format; example character ids in a comment
- Most load-bearing thing it provides: the Zod `bridge-protocol` schemas (declared source-of-truth for the TS↔Python message contract)
- Top risks / smells:
  - Tests + fixture named in README/`tsconfig` "include" but their source is not present in the provided files — cannot verify the "most important test" exists.
  - Stale header comments: 3 `src` files claim path `packages/narrative-engine/src/agents/…` while the package lives at `packages/sa-agents/`.
  - Python counterpart location is inconsistent (`bridge-protocol.ts`: `services/character-agents/shared/src/bridge_protocol.py`; README: `../sa-python-agents/`); the `validate-bridge-protocol` sync check is "a future addition", so contract sync is manual review only.

## 1. One line
A TypeScript library defining Zod schemas/types for an orchestrator↔character-agent JSON-RPC "bridge", plus a file-based client that exchanges those messages over a directory and a human-in-the-loop escalation handler; declared out-of-v1-scope and not imported by any other package (per its README).

## 2. What it is
This package holds the message contract and TS-side plumbing for a "bridge" between a TypeScript orchestrator and Python "character agents." A *character agent* reviews a draft and raises *objections*; the orchestrator drives rounds until *convergence* or *escalation* to a human. Communication is done by writing/reading JSON files in `inbox/`, `outbox/`, and `archive/` subdirectories keyed by a `correlationId`. The README states the package is "quarantined" / out of v1 scope and that nothing in the v1 build path imports it.

## 3. Public surface — what it exposes / what it can do
Everything is re-exported through `src/index.ts` (`export * from` each of the three modules).

Schemas & inferred types (`bridge-protocol.ts`) — declared source-of-truth for the TS↔Python contract:
- `ObjectionTypeSchema` — `z.enum(["out-of-character","voice-violation","factual","continuity","relationship"])`.
- `ObjectionSeveritySchema` — `z.enum(["minor","notable","blocker"])`.
- `ObjectionSchema` / `type Objection` — `.strict()` object: `momentId`, `lineText`, `objectionType`, `bibleSection`, `rationale`, `proposedRevision` (nullable), `severity`.
- `ReviewRequestSchema` / `type ReviewRequest` — `.strict()`: `correlationId`, `episodeId` (`/^\d{3,}$/`), `draftMoments`, `sourceArtifactPath`, `relevantMemory`, `contextNotes`, `requestedAt`.
- `ReviewResponseSchema` / `type ReviewResponse` — `.strict()`: `correlationId`, `objections`, `signOff`, `reviewDurationMs`, `notes`.
- `EpisodeRequestSchema` / `type EpisodeRequest` — `.strict()`: `correlationId`, `sourceArtifactPath`, `templateId` (nullable), `slug`, `directionNotes`, `requestedAt`.
- `EpisodeDraftStatusSchema` — `z.enum(["converged","escalated","failed"])`.
- `EpisodeDraftSchema` / `type EpisodeDraft` — `.strict()`: `correlationId`, `status`, `draftPath` (nullable), `escalationReport`, `rounds[]`, `totalDurationMs`.

Filename contract helpers (`bridge-protocol.ts`):
- `reqFilename(correlationId: string): string` — returns `` `req-${correlationId}.json` ``.
- `resFilename(correlationId: string): string` — returns `` `res-${correlationId}.json` ``.
- `REQ_FILENAME_RE` = `/^req-([a-zA-Z0-9_-]+)\.json$/`; `RES_FILENAME_RE` = `/^res-([a-zA-Z0-9_-]+)\.json$/`.

Bridge client (`ts-bridge-client.ts`):
- `class TsBridgeClient` (config `TsBridgeClientConfig`: `bridgeRoot`, `characterId`, `defaultTimeoutMs?`).
- `generateCorrelationId(): string` — `randomUUID()`.
- `sendReviewRequest(request: ReviewRequest): Promise<string>` — validates, writes to `inbox/`.
- `waitForReviewResponse(correlationId, timeoutMs?): Promise<ReviewResponse>` — default timeout `300_000`ms.
- `sendEpisodeRequest(request: EpisodeRequest): Promise<string>`.
- `waitForEpisodeDraft(correlationId, timeoutMs?, onProgress?): Promise<EpisodeDraft>` — default timeout `900_000`ms; `onProgress` is accepted but unused (`void onProgress; // hook reserved for v3.1`).
- `archiveCompletedExchange(correlationId): Promise<void>` — moves `inbox`/`outbox` files into `archive/`.
- `pruneArchive(days: number): Promise<number>` — deletes archive entries older than `days`, returns count.

Escalation handler (`escalation-handler.ts`):
- `interface EscalationReport`, `interface PromptUserOptions`, `type EscalationDecision` = `{kind:"accept"} | {kind:"send-back"; directionNotes} | {kind:"abort"}`.
- `promptEscalationDecision(report, options?): Promise<EscalationDecision>` — prints report, reads a keystroke choice.
- `applyEscalationDecision(args): Promise<{acted: string; nextDraftPath?: string}>` — `accept` renames draft into `protocolsDir`; `abort` unlinks draft; `send-back` issues a new `EpisodeRequest` via the bridge client.

## 4. Dependencies
- Internal (workspace) packages: none imported. No `@sa/*` import appears in any source file. (README *names* `@sa/studio`, `@sa/episode-compiler`, `@sa/render-remotion`, `@sa/animated-comic`, `@sa/episode-author` in prose only — none are imported.)
- Notable external packages: `zod` (`^3.23.0`) — all schemas in `bridge-protocol.ts`; `chokidar` (`^4.0.0`) — file watching in `ts-bridge-client.ts` (`watch`, `FSWatcher`, `awaitWriteFinish`). Node built-ins used: `node:fs`, `node:path`, `node:crypto`, `node:readline`, `node:process`, `node:console`.
- Declared-but-unused: none observed — both runtime deps (`zod`, `chokidar`) are imported. (`@types/node`, `typescript`, `vitest` are devDependencies.)

## 5. Internal structure
- `src/bridge-protocol.ts` — Zod schemas + inferred TS types for all bridge messages; filename helpers and regexes. Pure.
- `src/ts-bridge-client.ts` — `TsBridgeClient`: atomic-write requests to `inbox/`, watch `outbox/` for responses (chokidar primary, 250ms polling fallback), archive/prune.
- `src/escalation-handler.ts` — interactive human-in-the-loop flow (console prompt → accept/send-back/abort) and its application logic.
- `src/index.ts` — barrel; `export *` from the three modules.
- `package.json` — name/scripts/deps; `build` is a no-op echo (`"@sa/sa-agents: no build step (source-first pattern)"`).
- `tsconfig.json` — extends `../../tsconfig.base.json`, `noEmit: true`, `types: ["node"]`, `include: ["src", "tests/**/*"]`.
- `README.md` — declares "quarantined"/out-of-v1 status and lists a `tests/` tree (see §6 — those files are not present in the provided material).

## 6. State & maturity
- Purity: mixed.
  - Pure: `bridge-protocol.ts` (schemas + string helpers, no effects).
  - Effectful: `ts-bridge-client.ts` — filesystem (`fs.writeFile/rename/readFile/readdir/stat/unlink/mkdir`, `existsSync`), file-watch (`chokidar.watch`), clock (`Date.now()`), randomness (`randomUUID()`, `randomBytes()`); effects are imported and called directly. `escalation-handler.ts` — stdin/stdout via `node:readline`/`console`, filesystem (`fs.mkdir/rename/unlink`), clock (`new Date().toISOString()`); the stdin reader is injectable via `PromptUserOptions.reader`, the rest is called directly.
  - Injected ports: `bridgeRoot`, `characterId`, `defaultTimeoutMs` (client config); `reader` (escalation, for tests). Clock/random are NOT injected.
- Determinism: nondeterministic inputs present — `randomUUID`/`randomBytes` (`ts-bridge-client.ts`), `Date.now` (`ts-bridge-client.ts` `pruneArchive`, `waitForOutbox` timeout), `new Date()` (`escalation-handler.ts` send-back). Only the escalation `reader` is overridable; clock/random are not. Whether outputs are golden/snapshot-tested is NOT verifiable here — the test files are absent (see below).
- Solid / production-looking: schemas are complete `.strict()` objects with bounds; `writeToInbox` uses atomic tmp-write+rename; `waitForOutbox` has a watcher+timeout race with a polling fallback and cleanup.
- Stubbed / placeholder / WIP: `build` script is a no-op echo (`package.json`). `onProgress` param accepted but discarded (`ts-bridge-client.ts`, "hook reserved for v3.1"). README declares the whole package "quarantined" / out-of-v1 and not wired into any consumer; version is `0.0.0`.
- Dead / suspicious / duplicated: header path comments in `bridge-protocol.ts`, `escalation-handler.ts`, `ts-bridge-client.ts` all read `packages/narrative-engine/src/agents/…`, which does not match this package's actual path `packages/sa-agents/` (only `index.ts` has the correct path). Python-counterpart location is given two different ways: `services/character-agents/shared/src/bridge_protocol.py` (`bridge-protocol.ts`) vs `../sa-python-agents/` (README).
- Notable TODO/FIXME/HACK comments: none observed (no `TODO`/`FIXME`/`HACK` tokens). Related forward-looking notes: `validate-bridge-protocol` CI is "a future addition" and "Until that ship, eyes-on review is the guarantee" (`bridge-protocol.ts`); `onProgress` "hook reserved for v3.1" (`ts-bridge-client.ts`).

## 7. Hardcoded facts, versions & contracts
- Brand/content facts:
  - Objection taxonomy (DEFINED HERE, `bridge-protocol.ts`): types `out-of-character`, `voice-violation`, `factual`, `continuity`, `relationship`; severities `minor`, `notable`, `blocker`.
  - Episode-draft status vocab (DEFINED HERE): `converged`, `escalated`, `failed`.
  - `bibleSection` format (DEFINED HERE, comment): `"§3"` / `"§5"`, generically `"§X"`; described as a "§X bible rule".
  - Character id example strings (DEFINED HERE, comment only): `"mator"`, `"profrod"`, `"orchestrator"` — illustrative values for `characterId`, not an enforced roster.
  - No color/hex/font/typography values present.
- User-facing copy/strings (DEFINED HERE, `escalation-handler.ts` unless noted):
  - Menu: `[a]ccept-as-is`, `[s]end-back-with-direction`, `[x]abort`; header `ESCALATION — episode ${episodeId}`; labels `rationale:`, `rounds run:`, `final unresolved objections:`, `objections:`, `recommendation:`, `draft is at:`, `forensic session dirs:`; prompts `> ` and `direction notes (one line): `.
  - Outcomes: `accepted: ${target}`, `aborted; draft removed.`, `sent back; new correlation …`.
  - Errors: `escalation requires a TTY`; bridge timeout `bridge: timeout waiting for ${filename} from "${characterId}" after …ms (limit was …ms)` (`ts-bridge-client.ts`).
  - Build echo `@sa/sa-agents: no build step (source-first pattern)` (`package.json`).
- Versions:
  - `pkg version 0.0.0` (DEFINED HERE, `package.json`); `private: true`, `type: "module"`.
  - Dep ranges (DEFINED HERE, `package.json`): `zod ^3.23.0`, `chokidar ^4.0.0`, `typescript ^5.5.0`, `vitest ^2.0.0`, `@types/node ^20.0.0`.
  - No formal `SCHEMA_VERSION`/spec-id constant. Informal phase labels appear in comments/README only: "v1"/"v2"/"v3", "v3 suite", "v3.1", "Phase 1", "§1".
  - `requestedAt` fields validated as `z.string().datetime()` (ISO 8601 per comment).
- Path/filename contracts (cross-package — IMPORTED expectations / DEFINED HERE emitters):
  - `inbox/req-${correlationId}.json` (TS→Python request), `outbox/res-${correlationId}.json` (Python→TS response); plus `archive/` (DEFINED HERE, `bridge-protocol.ts` + `ts-bridge-client.ts`).
  - Regexes `REQ_FILENAME_RE` / `RES_FILENAME_RE` (DEFINED HERE).
  - Escalation accept moves `<draft>.md` into a caller-supplied `protocolsDir` (README phrases it as `draft/<slug>.md` → `protocols/<slug>.md`); drafts are `.md`.
  - `sourceArtifactPath`, `draftPath` are repo-relative paths (per comments).
  - Python counterpart file (IMPORTED expectation, must match this contract): `services/character-agents/shared/src/bridge_protocol.py` (`bridge-protocol.ts`); README also cites Python repo `../sa-python-agents/`.

## 8. Local glossary
- bridge — file-based request/response channel between the TS orchestrator and Python character agents (`inbox/`/`outbox/`/`archive/`).
- bridge-protocol — the Zod schemas/types in `bridge-protocol.ts`; declared "SOURCE OF TRUTH" the Python side must mirror.
- correlationId — id (a UUID, per code) tying one request file to its response file.
- character agent — Python-side reviewer of a draft; identified by `characterId`.
- orchestrator — TS-side coordinator that drives review rounds and produces an `EpisodeDraft`.
- objection — a character agent's complaint about a draft line (`Objection` schema).
- signOff — boolean on a review response, true when there are no objections.
- moment / momentId / draftMoments — units of a draft; `draftMoments` is an opaque `z.array(z.unknown())` here.
- bible / bibleSection — the character-canon rules; an objection cites a section like `§3`.
- convergence — multi-agent agreement state (`status: "converged"`); the named (absent) `convergence.test.ts` targets it.
- escalation — human-in-the-loop branch when the orchestrator returns `status: "escalated"`.
- ReviewRequest/ReviewResponse — the character-agent review round-trip.
- EpisodeRequest/EpisodeDraft — the orchestrator's own request/result round-trip.
- protocols / draft — `.md` outputs; accepted drafts are renamed from a draft location into `protocolsDir`.

## 9. Unknowns / not visible from here
- The test files `tests/unit/bridge-protocol.test.ts` and `tests/unit/convergence.test.ts` and the fixture `tests/fixtures/bridge-payloads.json` are referenced in the README and the `tsconfig.json` "include" glob, but their contents are NOT present in the provided files — their actual assertions, fixture shapes, and whether they pass are unknown.
- Which packages consume `@sa/sa-agents`: README asserts none in v1; not otherwise verifiable from inside this package.
- The Python side (`bridge_protocol.py` / `sa-python-agents`): its actual shapes, and whether they currently match these schemas, are not visible. The two cited Python locations are not reconciled here.
- `TsBridgeChannelAdapter`, the "preview server's MomentWatcher", `curateMemoryForEpisode`, the orchestrator implementation, and the "spec"/"project plan §1" referenced in comments are external and not present here.
- Concrete shapes behind `z.unknown()` fields (`draftMoments`, `relevantMemory`, `escalationReport`) are intentionally opaque in this package.
- The `validate-bridge-protocol` CI step is described as future and is not present.
- Whether the stale `packages/narrative-engine/…` header comments indicate a prior package this code was moved from is not determinable from inside this package.
- Exact line counts are estimates (files were read inline, not measured on disk).



<!-- ============================================================ -->
<!-- FILE: README-studio.md -->
<!-- ============================================================ -->

# @sa/studio — Package Summary

## CARD
- Package: `@sa/studio` · Path: `packages/studio` (under `sovereignagents-platform/`)
- Kind: library
- Size: ~2,800 lines (estimate) / 31 source `.ts` files · Tests: yes (5 `.test.ts`) · Golden/snapshot fixtures: no
- Maturity (one word): mixed
- Purity: mixed — pure resolver/router/prosody/cache-key core vs. fs + ffmpeg + cache + CLI effectful modules
- Defines brand/content facts here? yes — character roles, registers, audio-mix constants
- Most load-bearing thing it provides: `CharacterDefinition` canon (schemas + loaders) that voice routing and the audio pipeline read through
- Top risks / smells:
  - `@sa/voice` is imported in code but absent from `package.json` dependencies (undeclared workspace dep).
  - `package.json` `exports` declares subpaths whose target files are not present among the provided files: `./schema`, `./translator`, `./components`, `./lint`, `./agents`.
  - `CharacterDefinitionSchema` declares optional `signatureSfx`/`leitmotif`, but `character/loader.ts` never populates them; `audio-pipeline/leitmotif-injector.ts` depends on them.

## 1. One line
A pure-ish TypeScript library for the "Sovereign Agents" episode pipeline that loads/validates character canon and voice config (Zod), routes text to a voice, applies prosody markup, runs a post-IR ffmpeg audio mix, and provides a content-hashed on-disk audio cache plus author CLIs.

## 2. What it is
`@sa/studio` is a workspace library that owns the data side of an animated-comic production pipeline. It reads per-character definition files (`bible.md`, `voice.yaml`, `relationships.yaml`) and a narrator "voice palette" from disk, validates them with Zod, and exposes typed objects (`CharacterDefinition`, `VoicePalette`, `ActionDefinition`) plus functions that route a speaker+register to a concrete voice config. It also contains an ffmpeg-driven post-synthesis audio mixer (holds, ducking, ambient bed, leitmotifs) and a disk cache keyed by a SHA-256 of the text+voice. Per its own `package.json` description it is a "Pure library … No Vite/React/Remotion" — meaning it carries no UI framework, not that it is effect-free. Package-specific terms: a *moment* is one unit of an episode; a *register* is a labeled speaking style (e.g. `urgent`); a *palette* maps registers to voice configs; an *action* is a pose/animation vocabulary entry.

## 3. Public surface — what it exposes / what it can do

Top-level barrel `src/index.ts` re-exports `character`, `voice`, `actions`, `audio-pipeline`, `preview` (NOT `cli`). `package.json` `exports` also offers subpaths (`./character`, `./voice`, `./actions`, `./actions/loader`, `./audio-pipeline`, `./preview`, `./cli`) plus several dangling ones (see §6).

Character canon (`@sa/studio/character`, `src/character/`):
- `loadCharacterDefinition(characterId: string, charactersDir?): Promise<CharacterDefinition>` — reads the four per-character files, validates, returns the composite (loader.ts).
- `loadAllCharacters(charactersDir?): Promise<Map<string, CharacterDefinition>>` — alphabetical map.
- `listCharacterIds(charactersDir?): string[]` — sync directory listing, skips `_`/`.` entries.
- `loadCharacterShared(charactersDir?): Promise<CharacterShared>` — reads `_shared/ensemble-rules.md` + `_shared/relationships.md`.
- `defaultCharactersDir(cwd?): string` — resolves `content/definitions/characters`.
- `writeBibleFrontmatter`, `writeVoiceConfig`, `readVoiceConfig` (serialize.ts) — atomic write-back (temp + rename).
- Schemas/types (schemas.ts): `CharacterDefinitionSchema`/`CharacterDefinition`, `CharacterBibleFrontmatterSchema`, `VoiceConfigSchema`/`VoiceConfig`, `RelationshipsSchema`, `CharacterStatusSchema`, `CharacterRoleSchema`, `VoiceVendorSchema`, `RelationshipClassSchema`, `SignatureSfxSchema`, `LeitmotifSchema`, `MomentSchema`/`Moment`, `AudioBlockSchema`/`AudioBlock`, `CharacterSharedSchema`.

Voice config (`@sa/studio/voice`, `src/voice/`):
- `routeVoice(input: RouteVoiceInput): RoutedVoice` — pure; narrator→palette, known character→character voice (with register tempo nudge) or its palette, unknown→throws (router.ts).
- `loadVoicePalette(filePath): Promise<VoicePalette>` — loads/validates narrator palette; warns on `TODO`-prefixed voiceIds (palette.ts).
- `resolveVoiceForRegister(palette, register): RimeVoiceConfig` — register lookup, falls back to `explainer` with a console warning (palette.ts).
- `applyProsodyMarkup(text: string, register: string): string` — rewrites `*emphasis*` per register (prosody.ts).
- `loadVoiceDirections(dir): Promise<Map<string, VoiceDirection>>` — globs `*.yaml`, returns a `VoiceDirection` map (character-definition.ts).
- Schemas/types: `VoiceDirectionSchema`/`VoiceDirection`, `VoicePaletteSchema`/`VoicePalette`, `RimeVoiceConfig`, `PROSODY_REGISTERS`/`ProsodyRegister`.

Action vocabulary (`@sa/studio/actions`, `src/actions/`):
- `ActionDefinitionSchema`/`ActionDefinition` — browser-safe Zod schema with XOR + length + monotonic refinements (definition.ts).
- `resolveActionFrame(args: ResolveActionArgs): ResolvedAction` — pure; picks frame variant for a loop or one-shot (resolver.ts).
- `resolveCursorAtTime(args: ResolveCursorArgs): ResolvedCursor` + `Cursor` type — pure timing-curve walker (cursor.ts).
- `resolveSceneState(args): ResolvedSceneState` — scene transition phase (scene-state.ts).
- `loadActionDefinitions(dir): Promise<Map<string, ActionDefinition>>` — Node-only YAML loader, exposed ONLY at `@sa/studio/actions/loader`, deliberately NOT in the actions barrel (loader.ts).

Post-IR audio mix (`@sa/studio/audio-pipeline`, `src/audio-pipeline/`):
- `buildEpisodeAudio(args: BuildEpisodeAudioArgs): Promise<BuildEpisodeAudioResult>` — 6-step orchestrator (concat+splice→duck→ambient→leitmotif→move) (mix-pipeline.ts).
- `spliceHolds(segments, holds, outDir): Promise<SplicedAudio>` — ffmpeg concat with inserted silence; shifts word timings (hold-splicer.ts).
- `applyDucking(config: DuckConfig): Promise<string>` — ffmpeg `asendcmd`+`volume` BGM ducking under speaking windows (ducking-mix.ts).
- `mixAmbientBed(config: MixAmbientBedConfig): Promise<string>` — low-volume looped room tone (ambient-bed.ts).
- `planLeitmotifCues(args): LeitmotifMixCue[]` — pure planning of per-character SFX/theme cues (leitmotif-injector.ts).
- Boundary types: `AudioTrack`, `TranslatedEpisode`, `ResolvedMixCue` (the latter two re-declared locally; see §6).

Preview/cache (`@sa/studio/preview`, `src/preview/`):
- `class AudioCache(cacheDir)` with `get/set/has/evict` — atomic temp+rename writes, `.mp3`-only eviction by min(atime,mtime) (audio-cache.ts).
- `computeAudioCacheKey(input: AudioCacheKeyInput): string` — `sha256(text|voiceId|register|speedAlpha)` hex (cache-key.ts).
- `synthOrCache(req): Promise<SynthOrCacheResult>` — cache-first façade over an injected `TTSProvider` (synth-or-cache.ts).
- `class MomentWatcher(filePath) extends EventEmitter` — emits `change`/`error`; format-tolerant for moment vs legacy slide/panel YAML (watcher.ts).

CLI (`@sa/studio/cli`, `src/cli/`):
- `cli/index.ts` barrel re-exports only `./list-characters`.
- `list-characters.ts` — `studio list characters`, prints id/role/status/voiceVersion table (executable `main()`).
- `generate-from-ir.ts` — `npx tsx … --ir=<path>`; reads compiled IR, synthesizes/caches every voice clip to `$SA_MEDIA_ROOT`, writes a JSON report (executable `main()`).
- `load-repo-env.ts` — `loadRepoEnv(): string`, walks up to the workspace root and loads `.env`.

## 4. Dependencies
Internal (workspace) packages it imports:
- `@sa/voice/core` — `type TTSProvider` (synth-or-cache.ts, cli/generate-from-ir.ts) and `type WordTiming` (hold-splicer.ts).
- `@sa/voice/adapters/tts-rime` — `RimeTTS`, dynamically imported in cli/generate-from-ir.ts.
- (Test only) `../../../voice/src/registries/voice-loader` — `loadVoiceRegistry` etc. (voice-loader.test.ts actually tests the `@sa/voice` package, not studio).
- `tsconfig.json` declares path aliases for `@sa/voice`, `@sa/core`, `@sa/assets`, `@sa/episode-ir`, `@sa/music`, but only `@sa/voice` is imported in observed code.
- NOTE: `@sa/voice` is NOT listed in `package.json` `dependencies` — undeclared.

Notable external packages:
- `zod` — all schemas/validation.
- `yaml` — `parse`/`stringify` across loaders and serialize.
- `chokidar` — file watching in preview/watcher.ts.
- Node built-ins: `node:fs`, `node:path`, `node:crypto`, `node:child_process`, `node:events`, `node:url`.
- `ffmpeg` — invoked as an external binary via `spawn` in every audio-pipeline module (not an npm dependency).

Declared-but-unused: `mime-types` (and `@types/mime-types`) — no import observed in any provided file.

## 5. Internal structure
- `src/index.ts` — top-level barrel (re-exports character/voice/actions/audio-pipeline/preview; omits cli).
- `src/character/` — `loader.ts` (disk read + validate), `schemas.ts` (Zod canon: bible frontmatter, voice, relationships, composite, moment projection, sfx/leitmotif), `serialize.ts` (atomic write-back), `index.ts`.
- `src/voice/` — `router.ts` (pure routing), `palette.ts` (palette loader + register resolution), `prosody.ts` (`*emphasis*` rewriting), `character-definition.ts` (`VoiceDirection` schema + loader), `index.ts`.
- `src/actions/` — `definition.ts` (browser-safe schema), `resolver.ts`, `cursor.ts`, `scene-state.ts` (pure timing math), `loader.ts` (Node-only, off-barrel), `index.ts`. Comment notes folder was renamed from `components/`.
- `src/audio-pipeline/` — `hold-splicer.ts`, `ducking-mix.ts`, `ambient-bed.ts`, `leitmotif-injector.ts`, `mix-pipeline.ts` (orchestrator), `index.ts`. All ffmpeg-driven except the pure leitmotif planner.
- `src/preview/` — `audio-cache.ts`, `cache-key.ts`, `synth-or-cache.ts`, `watcher.ts`, `index.ts` (library-only remnant; UI moved to `apps/preview`).
- `src/cli/` — `generate-from-ir.ts`, `list-characters.ts`, `load-repo-env.ts`, `index.ts`.
- `tests/unit/` — `cache-key-and-cache.test.ts`, `character-loader.test.ts`, `prosody-markup.test.ts`, `watcher.test.ts`, `voice-loader.test.ts` (cross-package). Config: `tests/tsconfig.json`, `vitest.config.ts`, `tsconfig.json`.

## 6. State & maturity
- Purity: mixed.
  - Filesystem: character/loader.ts (`fs.readFile`, `readdirSync`, `statSync`), character/serialize.ts (atomic writes), actions/loader.ts, voice/character-definition.ts, voice/palette.ts, preview/audio-cache.ts, preview/watcher.ts (+ chokidar), cli/* . Effects enter by imported-and-called `node:fs` directly (paths are parameters; the fs handle is not injected).
  - Child process: audio-pipeline/{ambient-bed,ducking-mix,hold-splicer,mix-pipeline}.ts `spawn("ffmpeg", …)`; mix-pipeline.ts also `await import("node:child_process")`. ffmpeg path is hardcoded, not injected.
  - Clock: `Date.now()` in synth-or-cache.ts, audio-cache.ts (`evict` cutoff), hold-splicer.ts (`episode-${Date.now()}.mp3`), cli; `new Date()` in cli. Not injectable.
  - Randomness: `randomBytes` (node:crypto) for temp filenames in serialize.ts, audio-cache.ts, ducking-mix.ts, hold-splicer.ts, mix-pipeline.ts. Not injectable.
  - Network: none directly; TTS is an injected `TTSProvider` port (synth-or-cache.ts) and a dynamically imported `RimeTTS` in cli.
  - Process/env/console: cli reads `process.argv`/`process.env`/`process.cwd()`/`process.exit`; load-repo-env.ts reads `.env`; `console.warn` in palette.ts.
  - Pure (no observed effects): actions/cursor.ts, actions/resolver.ts, actions/scene-state.ts, voice/router.ts, voice/prosody.ts, preview/cache-key.ts, audio-pipeline/leitmotif-injector.ts (clock/state are passed in as args).
- Determinism: no `Math.random` observed. Nondeterminism comes from `randomBytes` temp filenames and `Date.now()` output filenames in the audio pipeline (not overridable). Time-based resolvers take `nowSec`/`nowSec`-style args, so they are deterministic/injectable. cache-key tests assert determinism; prosody tests assert exact strings; no snapshot/golden files exist. Audio-pipeline outputs are not determinism-tested.
- Solid / production-looking: preview/cache-key.ts, preview/audio-cache.ts (atomicity + eviction, well tested), character/loader.ts (pointed errors, well tested), voice/prosody.ts (tested), preview/watcher.ts (tested).
- Stubbed / placeholder / WIP: audio-pipeline/index.ts states the whole pipeline is "deferred to week 2.5 in the project plan." voice/palette.ts has explicit `TODO`-voiceId acceptance-gate handling and Phase-3 "not complete" warnings. preview/synth-or-cache.ts notes a Phase-3 `register`→`promptMood` mapping placeholder.
- Dead / suspicious / duplicated:
  - `package.json` `exports` declares `./schema`, `./schema/*`, `./translator`, `./translator/*`, `./components`, `./components/*`, `./lint`, `./lint/*`, `./agents`, `./agents/*`, but no `src/schema`, `src/translator`, `src/components`, `src/lint`, or `src/agents` files are present here. (Cannot confirm whether they exist elsewhere in the package — not visible.)
  - Duplicated voice config: a second, different `VoiceConfigSchema` (local, modelId `enum ["arcana","mistv3","mistv2"]`) lives in voice/character-definition.ts, alongside the exported one in character/schemas.ts (modelId `z.string()`, vendor enum). Two `SignatureSfxSchema`/`LeitmotifSchema` shapes exist too (volume `0..2` in character/schemas.ts vs `0..1` + `name`/`description` in voice/character-definition.ts).
  - `CharacterDefinitionSchema` optional `signatureSfx`/`leitmotif` are never set by `loadCharacterDefinition`, yet `leitmotif-injector.ts` reads `char.signatureSfx`/`char.leitmotif` — so loader-produced characters would never trigger leitmotif cues.
  - `mix-pipeline.ts` re-declares `TranslatedEpisode`/`ResolvedMixCue` locally with a comment that they "used to live in deleted translator modules."
  - Doc inconsistency: audio-pipeline/index.ts calls ducking "sidechain-ducks," but ducking-mix.ts explicitly rejects `sidechaincompress` and uses a `volume` envelope instead.
  - cli/index.ts comment references a `bin/studio.mjs` dispatcher; no `bin` field or that file is present here.
  - voice-loader.test.ts imports from `../../../voice/src/...` and tests the `@sa/voice` package, not studio.
  - Untested modules: all of actions/*, all of audio-pipeline/*, voice/router.ts, voice/palette.ts, voice/character-definition.ts, character/serialize.ts, preview/synth-or-cache.ts, cli/* (cli excluded from coverage config).
- Notable TODO/FIXME/HACK comments:
  - voice/palette.ts: detects `voiceId.startsWith("TODO")` and warns `"Phase 3 is not complete until the audition runs."`
  - preview/watcher.ts: `// ── Parsing helpers — deliberately minimal, to be replaced in Phase 2 ───────` and an inline `// FIX: Explicitly narrow the type before stringifying to avoid no-base-to-string`.
  - cli/index.ts: lists subcommands "removed in v3 (do not restore without spec change)".

## 7. Hardcoded facts, versions & contracts

Brand/content facts:
- Character roles `CharacterRoleSchema` (character/schemas.ts): `agent-protagonist`, `teacher`, `foil`, `narrator`, `guest` — DEFINED HERE (comments map to Mator / Rod / Quackster).
- Character statuses `CharacterStatusSchema`: `canonical`, `draft`, `deprecated` — DEFINED HERE.
- Relationship classes `RelationshipClassSchema`: `teacher-student`, `peer`, `peer-foil` — DEFINED HERE.
- Registers `PROSODY_REGISTERS` (voice/prosody.ts): `explainer`, `urgent`, `reveal`, `warm-cta`, `deadpan`, `whisper` — DEFINED HERE.
- Register tempo multipliers `REGISTER_TEMPO_OVERRIDES` (voice/router.ts): `urgent 1.1`, `whisper 0.88`, `deadpan 0.95`, `reveal 0.95`, `explainer 1.0`, `warm-cta 1.0` (bounded `<= ±15%`) — DEFINED HERE.
- Voice vendors `VoiceVendorSchema`: `rime`, `elevenlabs`, `openai` — DEFINED HERE.
- modelId values (voice/character-definition.ts, voice/palette.ts): `arcana`, `mistv3`, `mistv2` — DEFINED HERE.
- Audio mix magic numbers — DEFINED HERE: ambient default `volume = 0.04` (ambient-bed.ts, "the Kurzgesagt trick"); ducking defaults `duckDb = -6`, `rampDownMs = 8`, `rampUpMs = 16`, ramp `steps = 4` (ducking-mix.ts); leitmotif `ABSENCE_RETRIGGER_MS = 5000`, `MAX_LEITMOTIF_MS = 3000` (leitmotif-injector.ts); silence source `anullsrc=r=44100:cl=stereo`, mp3 `-q:a 4` (silence `-q:a 9`) across audio-pipeline.
- `timingCurve` illustrative value `[0.10, 0.25, 0.75, 0.90, 1.00]` (cursor.ts comment).
- Character ids `mator`, `profrod`, `quackster` — appear in tests/comments; the actual canon data lives outside this package in `content/definitions/` — IMPORTED (external data).

User-facing copy/strings:
- No end-user UI copy in this package (library + CLI). Notable developer/CLI strings: build script echo `'@sa/studio: no build step (source-first pattern)'`; CLI usage `usage: generate-from-ir.ts --ir=<path-to-ir.json>`; palette warnings prefixed `[voice-palette]`. Otherwise None of note.

Versions:
- `pkg version 0.4.0` (package.json) — DEFINED HERE.
- `voiceVersion` (`z.number().int().positive()`) — per-character version FIELD on `VoiceConfigSchema` — DEFINED HERE (field; value lives in data).
- `voicePaletteVersion?` read from IR `meta` in cli/generate-from-ir.ts — IMPORTED (IR shape from `@sa/episode-*`).
- Validation error codes referenced in comments: `E220` (unknown-action), `E221` (incompatible-action) (actions/index.ts), `E305` (palette) (voice/index.ts) — DEFINED ELSEWHERE (compiler-owned).
- Comment-level project markers (`v3`, `v3.1.1`, `Phase 1/2/3`, `Module 1–6`, `week 2.5`, `MOMENT_FORMAT_SPEC v3`, `Q1.1`) — prose only, not code constants.
- No exported numeric `SCHEMA_VERSION` constant — None.

Path/filename contracts:
- Character layout (character/loader.ts): `content/definitions/characters/<id>/bible.md`, `…/voice.yaml`, `…/relationships.yaml`, `…/memory/*.jsonl` (referenced; schema said to live in absent `./memory.ts`), and `_shared/ensemble-rules.md`, `_shared/relationships.md`.
- Frontmatter contract: file must start `---\n` and close with `\n---\n` (loader.ts, serialize.ts, watcher.ts).
- Narrator palette (cli): `content/definitions/voices/narrator-palette.yaml`.
- Audio cache (audio-cache.ts / cli): dir `$SA_MEDIA_ROOT/.narrative-cache/audio`, file `${key}.mp3`.
- Audio output target (cli): `$SA_MEDIA_ROOT/<event.audioFile>`.
- Report file (cli): `<slug>.audio-report.json` (beside the IR).
- Temp file patterns (audio-pipeline): `silence-<hex>.mp3`, `concat-<hex>.txt`, `episode-<Date.now()>.mp3`, `duck-<hex>.cmd`, `ducked-<hex>.mp3`, `ambient-<hex>.mp3`, `leitmotif-<hex>.mp3`.
- Env: `.env` at repo (workspace) root; env var `SA_MEDIA_ROOT` required by the generate CLI.
- `endBehaviour` string contract (actions/definition.ts): `hold-last`, `return-to-default`, or `go-to:<actionId>`.

## 8. Local glossary
- Moment — one unit of an episode; carries an `audio` block and optional `character[]` (character/schemas.ts `MomentSchema`).
- Register — a labeled speaking style (e.g. `urgent`, `whisper`) that selects voice and prosody.
- Palette — a map from register to a Rime voice config; the only place registers resolve to voices (voice/palette.ts).
- Voice direction (`VoiceDirection`) — Phase-3 per-character voice config; renamed from "CharacterDefinition" to disambiguate (voice/character-definition.ts).
- Character definition (`CharacterDefinition`) — composite of bible frontmatter + body + voice + relationships + rootPath returned by the loader (character/schemas.ts).
- Action — a pose/animation vocabulary entry with frames + a timing curve; either a loop (`cyclePeriodSec`) or one-shot (`durationSec`), XOR-enforced (actions/definition.ts).
- Cursor — a `named`/`numeric`/`fractional` position into an action's timing curve (actions/cursor.ts).
- Timing curve — monotonically non-decreasing "ends-at" fractions per frame (`timingCurve`).
- Ducking — lowering BGM volume during speaking windows via an ffmpeg `volume` envelope (ducking-mix.ts).
- Ambient bed — a near-inaudible looped room-tone track mixed under everything (ambient-bed.ts).
- Hold — an author-specified silent gap inserted between segments; shifts later word timings (hold-splicer.ts).
- Leitmotif — a short per-character theme/SFX scheduled at first appearance/return (leitmotif-injector.ts).
- Routed voice (`RoutedVoice`) — the structural `{voiceId, modelId, speedAlpha, …}` produced by `routeVoice` (router.ts).
- IR / audioTimeline — the compiled intermediate representation the CLI consumes; its `audioTimeline` holds `kind:"voice"` events (cli/generate-from-ir.ts; shape owned externally).
- Slug — an episode identifier from `ir.meta.slug` used in output paths (cli).
- speedAlpha — per-voice tempo multiplier (`1.0` = spec'd speed).

## 9. Unknowns / not visible from here
- Which packages consume `@sa/studio` — not visible from inside this package.
- Concrete shapes of `@sa/voice/core` (`TTSProvider`, `WordTiming`) and `@sa/voice/adapters/tts-rime` (`RimeTTS`) — imported as types/values, defined elsewhere.
- Whether the `exports` targets `src/schema`, `src/translator`, `src/components`, `src/lint`, `src/agents` exist anywhere (e.g. elsewhere in the package not included here) — cannot confirm; absent from provided files.
- `src/character/memory.ts` (referenced by schemas.ts for `memory/*.jsonl`) — referenced but not present.
- `bin/studio.mjs` dispatcher (referenced by cli/index.ts) and any `bin` wiring — not present here; no `bin` field in package.json.
- The full `MOMENT_FORMAT_SPEC v3`, IR shape, and `@sa/episode-compiler`/`@sa/episode-ir`/`@sa/render-remotion`/`@sa/sa-agents` interfaces — referenced in comments, defined elsewhere.
- Actual canon content: `content/definitions/characters/*` and `content/definitions/voices/narrator-palette.yaml` live in the repo's `content/` tree, outside this package; their concrete values (voiceIds, palette registers, sfx/leitmotif files) are not visible here.
- Whether `tsconfig.json` path aliases `@sa/core`, `@sa/assets`, `@sa/episode-ir`, `@sa/music` are used anywhere — no imports observed in the provided source.
- `RIME_CASTING` (referenced in cache-key.ts comment) — external mapping, not visible.
- Exact line count — estimated, not measured.



<!-- ============================================================ -->
<!-- FILE: README-voice.md -->
<!-- ============================================================ -->

## CARD

- Package: `@sa/voice` · Path: `packages/voice` (within repo `sovereignagents-platform/`)
- Kind: library (also bundles run-directly CLIs and one-time generation scripts)
- Size: ~4,000 lines / 22 source files (`.ts`/`.tsx`/`.mjs`) · Tests: no (`test` script echoes `"@sa/voice: no tests"`) · Golden/snapshot fixtures: no
- Maturity (one word): mixed
- Purity: mixed — pure type/schema core (`core/interfaces.ts`, `core/manifest.ts`) vs. effectful adapters/services/CLI (network, filesystem, child-process, randomness, clock)
- Defines brand/content facts here? yes — voice casting + BGM/SFX/ambient asset registries; character/format IDs
- Most load-bearing thing it provides: TTS/ASR ports + provider adapters, plus the Zod `EpisodeManifest` schema
- Top risks / smells:
  1. `registries/voice-loader.ts` (the runtime voice registry) is not reachable through any `exports` path or barrel re-export.
  2. Imported-but-undeclared deps: `@sa/studio`, `@sa/core`, and `yaml` are imported but absent from `package.json`.
  3. `scripts/generate.mjs` dynamically imports `./generate.ts` which is not present in the package; `scripts/generate-ambient.mjs` `OUT_DIR` resolves to a path inside `src/`.

## 1. One line

`@sa/voice` is the audio/voice pipeline package: it defines TTS/ASR port interfaces and concrete provider adapters, the Zod `EpisodeManifest` schema, static BGM/SFX/ambient + voice-casting registries, Remotion audio-layer React components, audition/regression tooling, two Nebius-LLM text-transformation services, and CLIs/scripts that synthesize and align speech clips.

## 2. What it is

A TypeScript "source-first" package (no build step; `main`/`exports` point straight at `.ts`/`.tsx` files) that wraps everything needed to turn writer scripts into pre-baked audio for two runtimes named in comments — Remotion (video rendering) and PixiJS (interactive NPCs). It follows a "ports and adapters" shape: `core/interfaces.ts` declares `TTSProvider`/`ASRProvider` contracts and adapters in `adapters/` implement them against external services (Rime, ElevenLabs, Speechmatics, a local Whisper microservice, and a Deepgram stub). `core/manifest.ts` is the `EpisodeManifest` schema — the data contract describing audio nodes, an audio event timeline, and a stage/animation timeline. The `services/` directory holds two LLM clients that rewrite human voiceover scripts (`translator.ts`) and code (`code-narrator.ts`) into TTS-ready text. ("Rime Arcana" = a text-to-speech model that, per the code's comments, speaks every character literally and has no emotion/SSML markup.)

## 3. Public surface — what it exposes / what it can do

Exposed via `package.json` `exports`:

- `.` (`src/index.ts`) — re-exports registries `BGM_LIBRARY`, `SFX_LIBRARY`, `AMBIENT_LIBRARY`; types `BgmBundle`, `BgmTrackKey`, `SfxTrackKey`; and manifest types `AnimationTrack`, `StageTimeline`, `WordTiming`.
- `./core` (`src/core/interfaces.ts`) — port contracts: `TTSRequest`, `TTSProvider`, `ASRRequest`, `WordTiming`, `AudioManifest`, `ASRProvider`.
- `./core/manifest` (`src/core/manifest.ts`) — Zod schemas (`EpisodeManifestSchema`, `AudioTimelineSchema`, `StageTimelineSchema`, `AnimationTrackSchema`, `AudioNodeSchema`, `SfxNodeSchema`, `AudioEventSchema`, `AmbientMotionSchema`, …), their inferred types, and `parseEpisodeManifest(raw: unknown): EpisodeManifest`.
- `./registries` (`src/registries/index.ts`) — `BGM_LIBRARY`, `SFX_LIBRARY`, `AMBIENT_LIBRARY`, `RIME_CASTING`; types `BgmBundle`, `SfxTrackKey`, `RimeVoiceConfig`.
- `./hooks/*` (`src/hooks/useAudioSync.ts`) — `useAudioSync(manifest: AudioManifest): AudioSyncState` — the "master clock" hook deriving `totalFrames`/`currentWord`/`isSpeaking`/`audioProgress` from word timings.
- `./components/*` (`src/components/Soundscape.tsx`) — Remotion `<Audio>` layer components: `DynamicBGM`, `AmbientLayer`, `TypewriterSFX`, `PanelSFX`, `SfxTextLayer`, `VoiceOver`, and `DuckedBGM` (marked `@deprecated`). Volume/ducking via `computeDuckedVolume(...)` (multi-window `Math.min` ramp).
- `./adapters/*` — `RimeTTS`, `ElevenLabsTTS` (implement `TTSProvider`); `SpeechmaticsASR`, `LocalWhisperASR`, `DeepgramASR` (implement `ASRProvider`). `RimeTTS.generate()` enforces a `BRACKETED_PREFIX_REGEX` guard refusing text that starts with a `[...]` prefix.
- `./services/*` — `DialectTranslator` (`translate(humanScript): Promise<TranslatedScript>` → `{rimeDialect, cleanDialect}`); `CodeNarrator` (`narrate(req): Promise<NarratedCode>`, `optimizeForVoice(beats, source): Promise<NarratedCode>`); plus exported validators `validateBeats`, `validateVoiceBeats` and constants `NARRATOR_PROMPT_VERSION`, `RIME_PROMPT_VERSION`.

CLI entry points (run directly, not in `exports`):

- `src/cli/voice-audition.ts` — subcommands `voice-audition --character=<id>` and `voice-migrate prepare --character=<id> --to-version=<n> --voice-id=<v>`; synthesizes reference lines, computes a perceptual diff vs. the prior version, emits an HTML comparison page.
- `src/cli/generate-from-ir.ts` — `--ir=<path>`; generates every voice clip in an IR's `audioTimeline` via `RimeTTS`, idempotent/resumable, writes a `${slug}.audio-report.json`.
- `src/scripts/generate.mjs` — `--protocol=`/`--post=`/`--all`; arg validation + help, then dispatches to `./generate.ts` (absent here).
- `src/scripts/generate-ambient.mjs` — one-time ElevenLabs SFX-v2 generation of ambient loops.

Internal-only (no `exports` path): `audition/*`, `registries/rime-voices.ts` (re-exported through the `./registries` barrel), and `registries/voice-loader.ts` (NOT re-exported anywhere).

## 4. Dependencies

Internal (workspace) — none declared in `package.json`, all imported directly:
- `@sa/studio` (+ subpaths `/character`, `/voice`, `/preview`) — `VoiceConfig`, `VoiceConfigSchema`, `loadCharacterDefinition`/`loadAllCharacters`/`defaultCharactersDir`/`CharacterDefinition`, `loadVoicePalette`/`routeVoice`/`RoutedVoice`, `AudioCache`/`computeAudioCacheKey`/`synthOrCache`. Used by `audition/*`, `registries/voice-loader.ts`, `cli/*`.
- `@sa/core` — `SpeakingWindow`, `BackgroundVariant`. Used by `components/Soundscape.tsx`.
- `@sa/voice/core` — self-import by package name in `cli/generate-from-ir.ts` (`TTSProvider`).

Notable external:
- `zod` ^3 (declared) — schemas in `core/manifest.ts`.
- `@speechmatics/batch-client` ^5.1.0 (declared) — `BatchClient` in `adapters/asr-speechmatics.ts`.
- `remotion` ^4 (peer) — `Audio`/`interpolate`/`staticFile`/`useCurrentFrame`/`useVideoConfig` in `Soundscape.tsx`, `useAudioSync.ts`.
- `react` ^19 (peer) — `Soundscape.tsx`.
- `yaml` — imported (`parse`/`stringify`) by `voice-loader.ts` and `cli/voice-audition.ts` but NOT declared in `package.json`.
- External processes (not npm deps): `ffmpeg`/`ffprobe` spawned by `audition/perceptual-diff.ts`.

Declared-but-unused: none among `dependencies` (`zod`, `@speechmatics/batch-client` both used). `tsconfig.json` maps a path alias `@sa/music`/`@sa/music/*`, but no source file imports `@sa/music`.

(Which packages consume `@sa/voice` is not visible from here — see §9.)

## 5. Internal structure

- `src/core/` — `interfaces.ts` (TTS/ASR ports), `manifest.ts` (Zod `EpisodeManifest` schema + types).
- `src/adapters/` — five provider adapters (`tts-rime.ts`, `tts-elevenlabs.ts`, `asr-speechmatics.ts`, `asr-local-whisper.ts`, `asr-deepgram.ts`).
- `src/components/Soundscape.tsx` — Remotion audio-layer React components + ducking math.
- `src/hooks/useAudioSync.ts` — frame-sync hook over an `AudioManifest`.
- `src/registries/` — `index.ts` (asset libraries), `rime-voices.ts` (`RIME_CASTING`), `voice-loader.ts` (loads per-character `voice.yaml`).
- `src/services/` — `translator.ts` (`DialectTranslator`), `code-narrator.ts` (`CodeNarrator`, two-pass).
- `src/audition/` — `synth-references.ts`, `perceptual-diff.ts`, `comparison-page.ts` (voice regression/audition harness).
- `src/cli/` — `voice-audition.ts`, `generate-from-ir.ts`.
- `src/scripts/` — `generate.mjs`, `generate-ambient.mjs`.

## 6. State & maturity

- Purity: mixed.
  - Pure: `core/interfaces.ts` (types only), `core/manifest.ts` (Zod schemas/types), `registries/rime-voices.ts` and `registries/index.ts` (static maps), `Soundscape.tsx`'s `computeDuckedVolume` (math).
  - Network (effect, entered by direct `fetch`/SDK calls): `adapters/tts-rime.ts`, `adapters/tts-elevenlabs.ts`, `adapters/asr-local-whisper.ts`, `adapters/asr-speechmatics.ts`, `services/translator.ts`, `services/code-narrator.ts`, `scripts/generate-ambient.mjs`.
  - Filesystem: `audition/*`, `cli/*`, `registries/voice-loader.ts` (`fs` read/write).
  - Child-process: `audition/perceptual-diff.ts` (`spawn` of `ffmpeg`/`ffprobe`).
  - Process/env: every adapter/service reads keys from `process.env`; CLIs read `process.argv`/`process.exit`.
  - Effects enter BOTH ways: high-level functions inject ports (`synthesizeReferenceLines({tts})`, `processSingleVoiceEvent({tts, cache})` take a `TTSProvider`/`AudioCache`), while adapters/services/CLIs import and call `fetch`/`fs`/`spawn` directly.
- Determinism: `Math.random` not used. Nondeterminism from `crypto.randomBytes` (nonces in `translator.ts`/`code-narrator.ts`; temp filenames in `synth-references.ts`), `Date.now`/`new Date` (timestamps/wall-time in `cli/generate-from-ir.ts`), and pervasive network. None of the env-keyed adapter constructors are injectable (they read env and build clients internally). No golden/snapshot/determinism tests observed.
- Solid / production-looking: `RimeTTS`, `ElevenLabsTTS`, `SpeechmaticsASR`, `LocalWhisperASR`, `core/manifest.ts`, both `services/*` (full strict-JSON schemas + throwing post-hoc validators), `cli/generate-from-ir.ts`, `Soundscape.tsx`.
- Stubbed / placeholder / WIP: `adapters/asr-deepgram.ts` — `align()` always `Promise.reject(new Error("DeepgramASR: not yet implemented…"))`. `BGM_LIBRARY.ambient_data.stems` is commented-out placeholder (`registries/index.ts`).
- Dead / suspicious / duplicated:
  - `registries/voice-loader.ts` exists but is not exposed by any `exports` path or barrel — unreachable through the public surface.
  - `DuckedBGM` in `Soundscape.tsx` is `@deprecated` ("Remove once all callers are updated").
  - `cli/generate-from-ir.ts` header comment says `packages/audio/src/cli/generate-from-ir.ts` (stale "audio" path, package is `voice`).
  - `scripts/generate.mjs` imports `./generate.ts` (absent here) and `processSfxText()` is referenced in `registries/index.ts` comments but not present.
  - `scripts/generate-ambient.mjs` `OUT_DIR = path.resolve(__dirname, "../packages/assets/public/voice/ambient")` resolves to `…/packages/voice/src/packages/assets/public/voice/ambient` (inside `src/`), inconsistent with the documented asset root `packages/assets/public/`; its request body also omits a `loop` field though the comment says `loop=true`.
- Notable TODO/FIXME/HACK comments: none literally tagged `TODO`/`FIXME`/`HACK`. Long historical/"PREVIOUS BUG"/"SPEC DIVERGENCES" notes appear in `adapters/tts-rime.ts`, `components/Soundscape.tsx`, and `registries/voice-loader.ts` ("v3.1.1 — fix for the diagnostics bug").

## 7. Hardcoded facts, versions & contracts

- Brand/content facts (DEFINED HERE unless noted):
  - Character IDs / casting (`registries/rime-voices.ts`): `mator`→speaker `orion`/`arcana`/α1.0, `profrod`→`walnut`/`arcana`/0.95, `quackster`→`astra`/`arcana`/1.15, `narrator`→`sirius`/`arcana`/1.0.
  - Video HUD format IDs: `tool-of-the-day`→`cove`/`mistv2`/1.1, `feature-update`→`cove`/`mistv3`/1.05, `community-digest`→`cove`/`mistv3`/1.0, `article-spotlight`→`cove`/`mistv3`/1.0, `quick-tip`→`marina`/`mistv2`/1.15.
  - BGM keys (`registries/index.ts`): `ambient_data`, `retro_curious`, `tense_investigation`.
  - SFX keys: `data_blip`, `explosion`, `typewriter`, `pop`.
  - Ambient/biome keys: `lab`, `office`, `server-room`, `outdoor`, `marketplace`, `factory`, `garden`, `void` (= `null`, "deliberate silence").
  - Asset filenames (relative to `packages/assets/public/`): e.g. `audio/bgm/ambient-data-flow.mp3`, `audio/sfx/blip.mp3`, `audio/sfx/typewriter-loop.mp3`, `audio/ambient/lab-hum-loop.mp3`, `audio/ambient/city-park-loop.mp3`, `audio/ambient/marketplace-bustle-loop.mp3`, etc.
  - Audio "magic numbers" (`Soundscape.tsx`): `DUCK_RAMP_F = 8`, `RECOVER_RAMP_F = 16`; default volumes `AmbientLayer` 0.08, `DynamicBGM` full 0.28 / ducked 0.04 (rhythm ×0.7, texture ×0.5×melody), `TypewriterSFX` 0.35, `PanelSFX` 0.8, `SfxTextLayer` 0.9, `VoiceOver` 1.0, `DuckedBGM` 0.3/0.05.
  - `AmbientMotion.frequency` examples: `0.3` (slow sway) … `1.8` (flicker) (`core/manifest.ts`).
  - HTML page styling hex (`audition/comparison-page.ts`): `#1a1a1a`, `#ddd`, `#666`, `#888`, `#b84a3f`; font stack `-apple-system, system-ui`.
  - `speedAlphaOverride` acceptable range "roughly 0.85 – 1.15" (`core/interfaces.ts`).
  - Brand domain `sovereignagents.co` appears in `services/translator.ts` prompt examples (illustrative, not config). "Kurzgesagt" cited as the target style in service prompts.
- User-facing copy/strings: mostly CLI/diagnostic output (`generate.mjs` help banner `🎙️  Sovereign Agents — Audio Generation Pipeline`, "Did you mean…" suggestions via a `levenshtein` impl) and large literal LLM system prompts in `services/translator.ts` and `services/code-narrator.ts`. No end-user UI copy beyond the audition HTML page labels.
- Versions (DEFINED HERE unless noted):
  - `package.json` version `0.0.0`.
  - `NARRATOR_PROMPT_VERSION = "v1"`, `RIME_PROMPT_VERSION = "v1"` (`code-narrator.ts`).
  - `AudioNodeSchema.voiceVersion` default `1`; `voiceVersion` integer positive (`core/manifest.ts`).
  - `voice-loader.ts` header "v3.1.1"; `registries/index.ts` comment "v3 — format voices".
  - LLM models: `NARRATOR_MODEL`/`NARRATOR_RIME_MODEL`/`TRANSLATOR_MODEL` = `"Qwen/Qwen3-30B-A3B-Instruct-2507"` (temperature `0.1`).
  - TTS/ASR model identifiers: ElevenLabs `model_id` `"eleven_turbo_v2_5"` (TTS) and `"eleven_text_to_sound_v2"` (SFX); Rime models `"arcana" | "mistv3" | "mistv2"`; Speechmatics `operating_point: "enhanced"`, format `"json-v2"`, `appId: "sovereign-agents"`.
  - Char caps: `BEAT_MAX_CHARS = 240`, `RIME_BEAT_MAX_CHARS = 280` (`code-narrator.ts`).
- Path/filename contracts (cross-package):
  - Per-character voice config: `content/definitions/characters/<id>/voice.yaml` (`voice-loader.ts`, `voice-audition.ts`).
  - References cache: `content/definitions/characters/<id>/voice-references/v<voiceVersion>/<line.id>.mp3` and a snapshotted `…/v<n>/voice.yaml` (`synth-references.ts`, `voice-audition.ts`).
  - Comparison pages: `compare-v<from>-v<to>.html`, `migrate-v<from>-to-v<to>.html`.
  - IR-driven output: `$SA_MEDIA_ROOT/<audioFile>`; audio cache `$SA_MEDIA_ROOT/.narrative-cache/audio`; report `${slug}.audio-report.json` (`generate-from-ir.ts`).
  - Narrator palette: `<dirname(charactersDir)>/voices/narrator-palette.yaml` (`generate-from-ir.ts`).
  - Content-collections: `<repoRoot>/.content-collections/generated/index.js` (`generate.mjs`).
  - Manifest node keys: `slide{n}-p{i}-d{j}` (dialogue), `slide{n}-p{i}-sfxText` (`core/manifest.ts`).
  - Service endpoints: Rime `https://users-east.rime.ai/v1/rime-tts`; ElevenLabs `https://api.elevenlabs.io/v1/...`; Nebius `https://api.tokenfactory.nebius.com/v1/chat/completions`; local Whisper `http://localhost:8000/align` (`/health`).
  - Env vars consumed: `RIME_API_KEY`, `ELEVENLABS_API_KEY`, `SPEECHMATICS_API_KEY`, `NEBIUS_API_KEY`, `SA_MEDIA_ROOT`; `USE_SPEECHMATICS` referenced in comments.

## 8. Local glossary

- Port / adapter: a `TTSProvider`/`ASRProvider` interface (`core/interfaces.ts`) vs. a concrete impl in `adapters/`.
- `EpisodeManifest`: the Zod-validated data object describing a scene's audio nodes, audio-event timeline, and stage/animation timeline (`core/manifest.ts`).
- `rimeDialect` / `cleanDialect`: the two outputs of `DialectTranslator` — TTS-ready text (prosody punctuation, `spell(...)`) vs. clean subtitle/alignment text.
- Beat (`CodeBeat`): `{ text, lines:[from,to] }` — one spoken didactic sentence bound to a 1-based source-line range (`code-narrator.ts`).
- Register: a named speaking style key with an optional `speedAlpha` override, looked up per voice (`voice-loader.ts`; default `"explainer"` in `generate-from-ir.ts`).
- `speedAlpha`: Rime tempo multiplier (>1 faster, <1 slower); explicitly "tempo only, not emotion".
- Ducking / SpeakingWindow: lowering BGM volume during voice; `computeDuckedVolume` takes `SpeakingWindow[]` and returns the per-frame `Math.min` ramp (`Soundscape.tsx`).
- Audition / perceptual diff: synthesize reference lines, compare two versions via a 3-tier heuristic (bytes → duration ratio → spectral centroid) to flag voice drift.
- "Source-first pattern": no build output; `exports` resolve to raw `.ts`/`.tsx` (`package.json` `build` is an echo).

## 9. Unknowns / not visible from here

- Which packages consume `@sa/voice`, and how the `./hooks`/`./components`/`./adapters`/`./services` entry points are wired into the Remotion/PixiJS runtimes (both named only in comments).
- Shapes of imported workspace packages `@sa/studio` (+ `/character`, `/voice`, `/preview`) and `@sa/core` — e.g. `VoiceConfig`, `CharacterDefinition`, `AudioCache`, `routeVoice`, `loadVoicePalette`, `SpeakingWindow`, `BackgroundVariant`.
- `scripts/generate.ts` (dynamically imported by `generate.mjs`, providing `generateForProtocol`/`generateForPost`/`generateAll`) and `processSfxText()` are referenced but not present in the provided files.
- The `services/audio-ml/` FastAPI microservice backing `LocalWhisperASR`, and the `Makefile` targets referenced (`make audio-worker`, `make audio-generate`, `make ambient-generate`, `make sfx-generate`, `make link-media`, `make content-gen`) — outside this package.
- The actual asset files under `packages/assets/public/` and the per-character `voice.yaml` / `narrator-palette.yaml` files — referenced but not in this package.
- Whether `@sa/music` (mapped in `tsconfig.json`) is intended for future use; no import exists today.
- Runtime behavior/correctness of the suspected path issues (`generate-ambient.mjs` `OUT_DIR`, the missing `loop` field) was inferred from the literals, not executed.

