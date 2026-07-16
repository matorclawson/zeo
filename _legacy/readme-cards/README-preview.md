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
