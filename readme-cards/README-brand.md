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
