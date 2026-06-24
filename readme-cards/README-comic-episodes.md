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
