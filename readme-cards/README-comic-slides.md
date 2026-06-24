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
