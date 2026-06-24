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
