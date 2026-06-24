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
