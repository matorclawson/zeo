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
