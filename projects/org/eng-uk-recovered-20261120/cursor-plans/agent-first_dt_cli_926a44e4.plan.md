---
name: Agent-first dt CLI
overview: Introduce a new `dt` binary in `packages/cli` as the single owner of all Ducktyper command-line ops. Absorb root `scripts/` core logic into that package; Makefile becomes thin wrappers; agents discover and invoke a flat, self-describing, JSON-first command catalog.
todos:
  - id: phase-0-scaffold
    content: Create packages/cli (@ducktyper/cli) with dt bin, registry, parser, outcome/JSON, meta commands (help/commands/tips/version)
    status: completed
  - id: phase-1-authoring
    content: Port agent authoring loop commands (doctor, content-*, episode-*, agent-smoke); thin Makefile wrappers; update AGENTS.md
    status: completed
  - id: phase-scripts-absorb
    content: Move core root scripts/ into packages/cli (ops modules + commands); rewire Makefile/hooks/studio-web imports; leave only classified one-offs or delete empty scripts/
    status: completed
  - id: phase-2-render
    content: Port HUD, animated-comic, and image render/still commands with unified flag vocabulary
    status: completed
  - id: phase-3-ops
    content: Port remaining media/voice/character-agents/diagnostics; add dt status artifact summary
    status: completed
  - id: phase-4-sole-api
    content: Drive capabilities + studio-web ops from CLI registry; deprecate scattered documented entry points; scripts/ gone or archive-only
    status: completed
isProject: false
---

# Agent-first `dt` CLI

## Verdict

Build **`dt`** as the canonical operator API. Makefile, studio-web, hooks, and docs all call into it. **Root [`scripts/`](scripts/) is not a permanent home** — essential operator logic moves into `packages/cli` as first-class modules + flat commands. Agent usability is the primary design constraint: flat commands, stable schemas, no interactive prompts, machine-readable everything.

## Why this replaces make-as-API

Today agents must know ~145 make targets, inconsistent flag names (`episode` vs `slug`, `ratio` vs `format`), broken bins (`npx studio`), and scattered `node`/`tsx` entry points under `scripts/` that look disposable but are core ops. Studio-web already treats the Makefile as data ([`apps/studio-web/src/server/ops.ts`](apps/studio-web/src/server/ops.ts)) because discovery is otherwise impossible. Moving ownership into a typed command registry — and relocating script logic beside it — fixes discovery, drift, and the web/CLI gap at once.

```mermaid
flowchart TD
  agents[Agents_hooks_studioWeb]
  dt[dt_CLI_registry]
  handlers[Command_handlers]
  ops[packages_cli_ops_modules]
  libs[Domain_packages]
  make[Makefile_thin_wrappers]

  agents --> dt
  make --> dt
  dt --> handlers
  handlers --> ops
  handlers --> libs
  studioWeb[studio_web] --> ops
```

## Package layout

New workspace package [`packages/cli`](packages/cli):

| Piece | Role |
|-------|------|
| `bin/dt.mjs` | Node entry → `src/main.ts` |
| `src/registry.ts` | **Source of truth**: flat `CommandDefinition[]` |
| `src/parse.ts` | Shared `--flag=value` / `--flag value` parser (hand-rolled; no nested subcommand framework) |
| `src/outcome.ts` | Shared exit contract `0/1/2/3` (match content-lint / compiler) |
| `src/format.ts` | Text vs `--json` envelope on stdout; progress/diagnostics on stderr |
| `src/tips.ts` | Always-on next-step tips (disable with `--no-tips`) |
| `src/commands/*.ts` | Thin handlers: parse context → call ops/domain → return `CliOutcome` |
| `src/ops/**` | **Moved core logic** from root `scripts/` (pure-ish modules, importable by CLI and studio-web) |
| `src/catalog.ts` | Emit machine catalog for `dt commands --json` + capabilities |

**Package name:** `@ducktyper/cli` (root is already `ducktyper-studio`; avoids deepening `@sa/*` while the namespace migration lands). Bin: **`dt`**.

Export shared ops from the package (e.g. `@ducktyper/cli/ops/music-review`) so studio-web keeps the music-review-ops anti-drift pattern without importing from `scripts/`.

## Absorb root `scripts/` into the CLI

Root `scripts/` currently dumps essential studio logic into a folder that reads as temporary. That ends: **operator logic lives under `packages/cli/src/ops/`**, exposed only via `dt <command>` (and package exports for web).

### Placement rules

1. **Core operator script** → `packages/cli/src/ops/<domain>/` + a registered flat command.
2. **Shared with studio-web** → same ops module, imported by web (no duplicate copy).
3. **Shell/Python glue that must stay a process** (character-agent start scripts, one-off Python utilities) → still owned by the CLI package under `packages/cli/scripts/` or `packages/cli/src/ops/.../bin/`, invoked only through `dt` handlers — never as the agent-facing API.
4. **True one-offs / research** → `packages/cli/archive/` (or delete if unused). Not in the default `dt commands` catalog unless marked `hidden: true` for maintainers.
5. **End state:** root `scripts/` is empty or removed. Makefile/hooks never call `node scripts/...` directly.

### Core → move into `packages/cli` (first-class commands)

| Current path | Becomes | `dt` command(s) |
|--------------|---------|-----------------|
| `generate-capabilities.mjs` | `ops/capabilities/` | `capabilities`, `capabilities-check` |
| `content-lint-changed.mjs` | `ops/content/` | `content-lint-changed` (hooks call `dt`) |
| `preflight.mjs` | `ops/doctor/` | `preflight` / folded into `doctor` |
| `episode-lint.ts`, `sa-episode-inspect.mjs` | `ops/episode/` | `episode-lint`, `episode-inspect` |
| `generate-sfx-enum.mjs`, `generate-sfx-sidecar.mjs` | `ops/sfx/` | `sfx-enum`, `sfx-sidecar` (+ `-check`) |
| `music-extract/prep/tag/review.mjs`, `lib/music-review-ops.mjs` | `ops/music/` | `music-extract`, `music-prep`, `music-tag`, `music-review` |
| `normalize-avatars/recordings/stickers.mjs` | `ops/media/` | `normalize-avatars`, … |
| `scaffold-video-variant.mjs`, `verify-variant-coverage.mjs` | `ops/variants/` | `new-video-variant`, `verify-variant-coverage` |
| `strip-c2pa.mjs`, `df-intake-directional-art.mjs` | `ops/media/` | `strip-c2pa`, `df-art-intake` |
| `flatten.mjs` | `ops/context/` | `flatten` (+ existing flatten-* make aliases) |
| `insurance.mjs` | `ops/diag/` | `insurance` |
| `sa-snapshot.sh` | `ops/diag/snapshot` | `snapshot` (drop `sa-` prefix; make alias kept) |
| `character-agents/*.sh` | `ops/character-agents/` | `character-agents-up\|down\|status` |
| `generate-tool-tokens.mjs` | `ops/tokens/` | `tool-tokens` (if still in verify path) |

### Likely archive / hidden maintainer tools (not agent-default catalog)

Classify during move; do not leave them in root `scripts/`:

- `phase0-measure/`, `extract-memory/`, `_harness_support/`
- `hardened-batch-render.mjs`, `render-organic-baseline.mjs`, `render-organic-shout.mjs`
- `sa-find-node-imports.mjs`, `sa-probe-harness.mjs`, `sa-remotion-add-node-externals.mjs`, `sa-tail-seam-scan.mjs`
- `annotate_headers_web.py`, `remove_sticker_background.py`, `voice-migration/`

These either become `hidden: true` maintainer commands or land in `packages/cli/archive/` with a short README of why they exist.

### Migration mechanics

- Prefer **move + re-export** over rewrite: copy logic into TypeScript modules under `ops/`, adapt argv to the shared parser, keep behavior identical.
- Leave temporary shims at old paths only if something outside the repo still calls them; otherwise delete and update Makefile/husky in the same PR as the move.
- Rename `sa-*` scripts to unprefixed command names as they land (`snapshot`, `episode-inspect`, …).

## Agent UX contract (non-negotiable)

1. **Flat commands** — `dt episode-render --episode=…`, never `dt episode render …`. Groups exist only in help/catalog metadata.
2. **Flags over positionals** — required inputs are named flags. At most one optional path positional where it is unambiguous (`dt content-lint <path>`).
3. **Global flags on every command** — `--json`, `--help`, `--tips` / `--no-tips`, `--dry-run`, `--no-color`, `--version`.
4. **No prompts** — never block on stdin. Missing required flags → exit `2` with Fix + Did you mean + example.
5. **Stable exit codes** — `0` ok, `1` check/validation failure, `2` usage, `3` environment.
6. **JSON envelope** — with `--json`, stdout is only structured data; human tips/progress go to stderr.
7. **Self-describing catalog** — `dt commands --json` returns every command’s name, summary, flags (name/type/required/enum/default/example), examples, related, tips.
8. **Did-you-mean** — unknown command / flag suggests closest names (Levenshtein, same spirit as `[docs/COMPILER_ERRORS.md](docs/COMPILER_ERRORS.md)`).
9. **Unified vocabulary** — document once in the registry:
  - Content selectors: `--episode`, `--protocol`, `--post` (different content kinds; do not collapse)
  - Aspect: `--ratio` (`9x16|1x1|4x5`)
  - Named presets: `--format` (HUD/image format ids — distinct from ratio)
  - Quality: `--quality` (`social|high`)
10. **Idempotent discovery** — `dt help`, `dt commands`, `dt tips`, `dt doctor`, `dt status` work with zero content args.

### Example agent loop

```bash
dt commands --json                    # discover
dt content-lint --json path.md        # gate while drafting
dt episode-compile --episode=slug
dt episode-materialize --episode=slug
dt episode-render --episode=slug --ratio=9x16 --quality=social --json
dt agent-smoke --json                 # fast gate
```

## Command definition shape

```ts
type FlagDef = {
  name: string;
  type: "string" | "boolean" | "enum" | "path" | "int";
  required?: boolean;
  enum?: string[];
  default?: string | boolean | number;
  example?: string;
  description: string;
};

type CommandDefinition = {
  name: string;           // "episode-render"
  summary: string;
  group: string;          // help only: "episode" | "content" | "ops" | ...
  flags: FlagDef[];
  examples: string[];
  related: string[];
  tips: string[];         // printed after success unless --no-tips
  handler: (ctx: CommandContext) => Promise<CliOutcome>;
};
```

Registry is the single place Makefile wrappers, capabilities census, studio-web ops UI, and `dt help` all derive from.

## Command surface (migration map)

Port make targets into flat `dt` commands with the **same kebab names** where possible so muscle memory / docs / CAPABILITIES stay aligned (`episode-render`, `content-lint`, `agent-smoke`, …).


| Group         | Commands (first wave → later)                                                                                                                                          |
| ------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **meta**      | `help`, `commands`, `tips`, `version`, `doctor`, `status`                                                                                                              |
| **gates**     | `agent-smoke`, `verify`, `content-gen`, `content-lint`                                                                                                                 |
| **episode**   | `episode-compile`, `episode-materialize`, `episode-render`, `episode-render-fast`, `episode-preview`, `episode-midpoints`, `episode-inspect`, `episode-voice-generate` |
| **hud**       | `hud-sm-shorts-render`, `hud-sm-shorts-still`, `hud-sm-shorts-card`, …                                                                                                 |
| **comic**     | `animated-comic-render`, `animated-comic-still`, …                                                                                                                     |
| **image**     | `image-cover-one`, `image-background`, …                                                                                                                               |
| **media/ops** | `link-media`, `link-fonts`, `sfx-enum`, `music-*`, `normalize-*`, `character-agents-up|down|status`, … |
| **diag**      | `snapshot`, `insurance`, `fixture-*`, viz discovery |


Handlers call **`packages/cli` ops modules** or domain packages (`@sa/episode-compiler`, Remotion render entrypoints, etc.). Shell out only for long-lived processes (voice worker, Python character-agent runtime). Do not reimplement Remotion render math inside the CLI package. Do not add new operator logic under root `scripts/`.

## Makefile becomes thin

After a command lands in `dt`:

```make
episode-render: ## Render episode MP4 (dt)
	dt episode-render --episode=$(episode) $(if $(ratio),--ratio=$(ratio)) $(if $(quality),--quality=$(quality))
```

Rules:

- No new operator logic in Makefile recipes
- No `node scripts/...` in recipes once that script has moved
- `make help` / `help-check` remain, but summaries can eventually be generated from the registry
- Update [`.cursor/rules/makefile-ops.mdc`](.cursor/rules/makefile-ops.mdc): **prefer `dt`; make only wraps; never add new root scripts**

## Capabilities + studio-web

- Move capabilities generation into `packages/cli` (`dt capabilities` / `dt capabilities-check`) reading the **CLI registry**, not Makefile `##` lines.
- Point studio-web ops discovery ([`apps/studio-web/src/server/ops.ts`](apps/studio-web/src/server/ops.ts)) at `dt commands --json` (or import the registry package export) so the web UI cannot drift from the CLI.
- Rewire vault music review from `scripts/lib/music-review-ops.mjs` → `@ducktyper/cli/ops/music`.
- Fix the broken `studio`/`preview` path by routing `episode-preview` through `dt episode-preview` → `@sa/preview` APIs.
- Husky / lint-staged: call `dt content-lint` / `dt content-lint-changed` instead of root script paths.

## Phased delivery

### Phase 0 — Scaffold (foundation)

- Create `@ducktyper/cli` with registry, parser, outcome, `--json`, did-you-mean, `dt help|commands|tips|version`
- Wire root workspace bin via package `bin`
- Smoke test: `dt commands --json` schema round-trip

### Phase 1 — Agent authoring loop

- Port: `doctor`, `content-gen`, `content-lint` (wrap existing `@sa/content-lint`), `episode-compile|materialize|render|render-fast|preview|midpoints|inspect`, `agent-smoke`
- Thin-wrap those make targets
- Update [`AGENTS.md`](AGENTS.md) primary examples to `dt …`

### Phase 1b — Absorb `scripts/` (parallel with Phase 1–3)

- Inventory each root script → **core / shared / archive**
- Move core modules into `packages/cli/src/ops/**`, register commands, rewire Makefile + husky
- Move music-review-ops; update studio-web imports + tests
- Relocate character-agents shell helpers under the CLI package; expose only via `dt`
- Park or delete one-offs under `packages/cli/archive/`
- Remove emptied root `scripts/` (or leave a one-line README pointing at `dt` / `packages/cli`)

### Phase 2 — Other render surfaces

- HUD, animated-comic, image commands + make wrappers
- Normalize flag docs (`--ratio` vs `--format`)

### Phase 3 — Remaining ops / writers' room / diagnostics

- Media links, voice, any scripts not yet absorbed, verify
- `dt status` summarizing media root, agent pids, last artifact paths (closes the “CLI never tells you at a glance” gap noted in studio-web library code)

### Phase 4 — Sole interface

- Remaining make targets either wrap `dt` or are marked internal
- Capabilities + studio-web ops fully registry-driven
- No documented `node scripts/...` entry points remain
- Deprecate direct `npx content-lint` / `npx preview` as *documented* entry points (bins can remain as thin aliases calling `dt` if needed for hooks)

## Docs / agent instruction updates

- New [`docs/CLI.md`](docs/CLI.md): contract, exit codes, JSON schema, vocabulary, growth rules, **where ops logic lives** (`packages/cli/src/ops`)
- Update AGENTS.md, makefile-ops rule, CONTENT_LINT references to show `dt content-lint`
- Keep existing package CLIs (`content-lint`, `episode-compiler`, `render-diagnostics`) as libraries/bins initially; agents are told to use `dt` only

## Growth rules (so the CLI stays healthy)

When adding a command:

1. Add a `CommandDefinition` to the registry (required fields complete)
2. Put logic in `src/ops/<domain>/` (not root `scripts/`) and a thin handler in `src/commands/`
3. If studio-web needs the same logic, export the ops module — do not duplicate
4. Add make thin wrapper only for compatibility / muscle memory
5. Registry drift gate: `dt commands --check` (or capabilities-check) fails CI if help text / flag schema missing
6. Never add a nested subcommand path; use a new flat kebab name
7. Never add a new root `scripts/` file for operator workflows

## Out of scope for the first implementation PR

- Renaming all `@sa/*` packages (separate migration)
- Rewriting Remotion/domain packages into the CLI
- Replacing studio-web UI itself (only its ops backend discovery + shared ops imports)
- Interactive TUI for humans
- Full rewrite of every archived one-off into polished commands (classify + relocate is enough)

