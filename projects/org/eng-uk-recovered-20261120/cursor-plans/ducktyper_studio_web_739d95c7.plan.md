---
name: Ducktyper Studio Web
overview: "Build `apps/studio-web`, a local-only React studio that turns Ducktyper's CLI surface into a polished authoring environment: a Grammarly-style brief and script editor with live compiler diagnostics, a Remotion preview wired to the real composition, pipeline job control with streaming logs, and a writers' room negotiation viewer."
todos:
  - id: scaffold
    content: "Scaffold apps/studio-web workspace: package.json, tsconfig extending base, Vite config with the Remotion alias block copied from apps/preview, Tailwind + brand token setup, eslint/vitest wiring into the root fan-out"
    status: completed
  - id: server-core
    content: "Build the server core: http.createServer composing Hono getRequestListener with Vite middleware, WebSocket /ws, SQLite schema in .studio/studio.db (runs, run_events, drafts, compile_cache, library), and a doctor/env endpoint"
    status: completed
  - id: library-index
    content: "Library index service: chokidar-watched scan of content/briefs, content/episodes, content/definitions/characters into SQLite, exposed via GET /api/library with WS invalidation"
    status: completed
  - id: design-system
    content: "Design system layer in src/app/ui: Panel, SplitPane, Tabs, Dialog, Toast, StatusDot, Badge, DiffView, CommandPalette, plus the app shell with routing and navigation"
    status: completed
  - id: compile-service
    content: "Compile service: debounced compile() with sourceHash-keyed cache, materialized-IR swap from packages/assets/public/episodes, diagnostics normalization, streamed to clients over WS"
    status: completed
  - id: episode-workspace
    content: "Episode workspace route: CodeMirror script editor with compiler diagnostics as inline lint, Remotion Player pane with moment seeking and timeline strip, inspector tabs"
    status: completed
  - id: moments-editor
    content: "Dual-mode moment editing: YAML editor with schema-driven completion from @sa/episode-ir constants and voice.yaml, plus card view writing back through the yaml Document API"
    status: completed
  - id: save-model
    content: "Save model: draft autosave to SQLite, explicit write-to-disk, external-edit detection with conflict diff banner"
    status: completed
  - id: brief-editor
    content: Brief editor route with cast chips and beat detection, plus generateFromBrief() over SSE with provider picker and a diff-based review step before writing content/episodes
    status: completed
  - id: job-runner
    content: "Job runner: spawn compile/materialize/render CLIs as cancellable child processes, stream logs over SSE, persist runs, surface stage-level materialize progress"
    status: completed
  - id: artifacts
    content: Artifact browser over $SA_MEDIA_ROOT renders and midpoints with inline playback, plus the /ops Makefile target catalog
    status: completed
  - id: writers-room
    content: "Writers' room viewer: watch the character-agent bridge and session directories, render rounds/objections/convergence, and wire the escalation accept/send-back/abort decision"
    status: completed
isProject: false
---

# Ducktyper Studio Web

A new workspace app, `apps/studio-web` (`@sa/studio-web`), that is the human-facing counterpart to the Makefile. It absorbs the working parts of [apps/preview](apps/preview) — the Remotion `<Player>` integration, the compile-on-save loop, the brand/Tailwind token system — and grows them into a multi-route studio. `apps/preview` keeps working untouched until studio-web reaches parity, then gets deprecated.

## Architecture

One Node process: Hono API + WebSocket + Vite middleware, same single-port pattern [apps/preview/src/server/episode-preview-server.ts](apps/preview/src/server/episode-preview-server.ts) already proves. The pipeline packages are imported as libraries (`compile()`, `materialize()`, `generateFromBrief()`); only genuinely long/effectful work (render, batch materialize) is spawned as a child process so it can be cancelled and streamed.

```mermaid
flowchart TB
  subgraph browser [Browser SPA]
    R[React Router routes]
    ED["CodeMirror editors<br/>brief + moments"]
    PL["Remotion Player"]
    JOBS[Job console]
  end

  subgraph server [Node process :4200]
    HONO["Hono /api/*"]
    WS["WebSocket /ws"]
    VITE[Vite middleware]
    LIB["library index<br/>chokidar watch"]
    CMP["compile service<br/>@sa/episode-compiler"]
    GEN["generate service<br/>@sa/narrative-author + @sa/llm"]
    RUN["job runner<br/>child_process"]
    DB[("SQLite .studio/studio.db")]
  end

  subgraph disk [Disk]
    BR["content/briefs/*.md"]
    EP["content/episodes/*.md"]
    BRIDGE["services/character-agents/*/bridge"]
    MEDIA["$SA_MEDIA_ROOT"]
  end

  R --> HONO
  ED --> HONO
  WS --> R
  VITE --> R
  HONO --> LIB & CMP & GEN & RUN
  LIB --> BR & EP
  CMP --> DB
  RUN --> DB
  RUN --> MEDIA
  GEN --> EP
  LIB --> BRIDGE
  PL --> MEDIA
```

**Persistence.** Markdown under `content/` stays the only source of truth and is git-owned. SQLite (`better-sqlite3`) lives in a gitignored `.studio/studio.db` and holds only derived/ephemeral state: `runs` + `run_events` (job history and logs), `drafts` (editor autosave keyed by file path + base hash), `compile_cache` (IR keyed by `meta.sourceHash`), `library` (file index), and later `negotiations`. Deleting `.studio/` must lose nothing but history.

**Save semantics.** The editor buffer autosaves to `drafts` continuously; writing to disk is an explicit action. A chokidar watcher detects external edits and shows a conflict banner with a diff rather than silently clobbering.

## Stack additions

Kept deliberately small, all additive to the existing Vite + React 19 + Tailwind 3 setup:

- `hono` + `@hono/node-server` — `getRequestListener(app.fetch)` composes directly with `vite.middlewares` in the same `http.createServer` handler
- `react-router` v7 (library mode, no framework), `@tanstack/react-query`
- `codemirror` 6 (`@codemirror/lang-markdown`, `@codemirror/lang-yaml`, `@codemirror/lint`) — chosen over Monaco for the lighter, prose-first Grammarly feel and easy custom decorations
- `radix-ui` for accessible dialog/menu/tooltip/tabs primitives, `lucide-react` for icons, `motion` for transitions
- `better-sqlite3`, `yaml` (AST-preserving edits to the `yaml moments` block)

Vite config copies the alias block from [apps/preview/src/app/vite.config.ts](apps/preview/src/app/vite.config.ts) verbatim — it must keep mirroring `remotion.config.ts` or the Player breaks.

## Design language

Extends the preview palette (`sa-bg #FAF7F0`, `sa-fg #2A2520`, `sa-orange #E8621A`, `sa-teal #3D9990`, `sa-brass #D4A017`) from [apps/preview/src/app/tailwind.config.mjs](apps/preview/src/app/tailwind.config.mjs), with runtime brand tokens injected via `@sa/brand-descriptor`. Space Grotesk for chrome, JetBrains Mono for IDs, timings and diagnostics. A local primitives layer in `src/app/ui/` (Panel, SplitPane, Tabs, Toast, StatusDot, CommandPalette, DiffView) — not a shared package yet, extractable later.

Global command palette (`Cmd-K`) over episodes, briefs, characters, and every pipeline action, so the app is keyboard-first and the CLI's power stays reachable.

## Routes

- `/` — dashboard: recent episodes, pipeline health (`doctor` checks incl. `SA_MEDIA_ROOT`), running jobs, latest renders
- `/briefs`, `/briefs/:slug` — brief editor + generate-to-episode
- `/episodes`, `/episodes/:slug` — the episode workspace (script / storyboard / timeline / diagnostics / render tabs)
- `/runs`, `/runs/:id` — job center with streaming logs and artifacts
- `/writers-room` — negotiation viewer
- `/library` — characters, voices, registers, backgrounds, camera and action vocabulary
- `/ops` — the Makefile surface, grouped and runnable

## Phase 1 — the authoring loop (first shippable milestone)

The core screen is `/episodes/:slug`: a three-pane workspace of script editor, live Remotion preview, and inspector.

**Live diagnostics as squiggles.** This is the Grammarly analogue and the highest-value feature. `compile()` already returns `Diagnostic[]` carrying `SourceLocation`, and stage `03-cross-validate` already checks registers against `voice.yaml`, character existence, and unbalanced music `enter`/`exit`. Debounced compile on keystroke feeds a CodeMirror `linter` source, so authoring errors surface inline with hover explanations and, where the diagnostic proposes one, a quick fix.

**Dual-mode moment editing.** The fenced `yaml moments` block gets both a YAML editor with schema completion (positions, cameras, registers, variants — all enumerable from `@sa/episode-ir` constants and character `voice.yaml`) and a card-based structured view. Card edits are applied through the `yaml` package's Document API so comments and formatting survive round-trips.

**Preview.** Remotion `<Player>` fed by the debounced IR, reusing the `withPlayableAudio` trick from [apps/preview/src/app/irAudio.ts](apps/preview/src/app/irAudio.ts) so un-materialized voice events don't 404. Selecting a moment seeks; a timeline strip under the player shows acts, speakers and durations, with estimated-vs-materialized timing clearly marked.

**Brief → episode.** `/briefs/:slug` is a prose editor with cast chips and beat detection. "Generate" calls `generateFromBrief()` from [packages/narrative-author](packages/narrative-author) with a provider picker (Nebius needs `NEBIUS_API_KEY`; Ollama for local), streams progress over SSE, and lands in a **review view** — proposed episode markdown and labels shown as a diff against what's on disk, accepted or rejected explicitly. Briefs are never mutated, matching the existing `narrative-author` contract.

## Phase 2 — pipeline visibility

Job runner spawning the existing CLIs (`extract-ir.mjs`, `materialize.ts`, `render.mjs`) as child processes, with stdout/stderr streamed over SSE, persisted to `run_events`, and cancellable. The materialize view breaks the run into its real stages — narrate-code, verbalize, translate, synth, align, retime — with per-moment status, cache hits, and wall time pulled from `MaterializeResult`. An artifact browser over `$SA_MEDIA_ROOT/renders/episodes/<slug>/` plays MP4s and midpoint stills inline. `/ops` exposes the remaining Makefile targets as a grouped, runnable catalog.

## Phase 3 — writers' room

The bridge is filesystem JSON, so the UI watches `services/character-agents/*/bridge/{inbox,outbox,archive}` and `sessions/`, and renders negotiation as a readable timeline: rounds, objections grouped by character, severity and cited bible section, proposed revisions diffed against the draft line, and the convergence verdict. Escalation gets a real UI — accept / send-back / abort — writing the artifacts `applyEscalationDecision` in [packages/sa-agents/src/escalation-handler.ts](packages/sa-agents/src/escalation-handler.ts) already expects. Character canon (bible sections, voice registers, relationships, memory JSONL) is browsable alongside.

## Constraints to respect

- `make verify` must stay green: the new app needs `typecheck`, `lint:ci` (with `ESLINT_STRICT=1`), and `test` scripts wired into the workspace fan-out
- No `@sa/brand` imports (SEAM-2) — use `@sa/brand-descriptor`
- `@sa/sa-agents` and character-agent code stay in server-side modules, never in anything a Remotion composition can reach
- No auth, binds to localhost by default with an opt-in `--host` flag for VPN access
- Renders never get committed; everything heavy stays under `$SA_MEDIA_ROOT`