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
