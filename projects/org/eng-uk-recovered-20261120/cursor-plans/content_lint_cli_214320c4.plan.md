---
name: Content Lint CLI
overview: Build a unified `@sa/content-lint` CLI that coding agents can run on any content-collection markdown, moments markdown, or IR.json—hard-failing on real errors while always printing actionable Fix/Tip guidance in the compiler’s diagnostic style.
todos:
  - id: pkg-scaffold
    content: Scaffold @sa/content-lint package (bin, cli, detect, diagnostics formatter, package.json workspace wiring)
    status: completed
  - id: compiler-lint-api
    content: Add episode-compiler lintProtocol() for stages 1–3 only; export for content-lint
    status: completed
  - id: checker-collection
    content: Port/generalize lint-moments Zod+line mapping for all content-collections schemas
    status: completed
  - id: checker-moments
    content: Moments checker wrapping lintProtocol() with shared printer
    status: completed
  - id: checker-ir
    content: "IR checker: CompiledEpisodeSchema + pacing tips; rich Zod diagnostics"
    status: completed
  - id: tips-ux
    content: Always-on Tips section + --format=json + --strict; alias lint-moments
    status: completed
  - id: make-docs-tests
    content: Makefile targets, AGENTS.md/docs/CONTENT_LINT.md, fixture tests, capabilities OPS_TARGETS
    status: completed
isProject: false
---

# Content Lint CLI

## Goal

One agent-friendly command that validates **YAML markdown** (content-collections), **moments markdown** (`content/episodes/` + moment-format protocols), and **IR.json**, with:

- **Hard fails** on schema/semantic errors (exit 1)
- **Always-on suggestions** (`Fix:`, `Did you mean:`, and a trailing **Tips** section even on success)
- **No schema duplication** — reuse existing Zod / compiler validators

## Why this shape

Today validation is split and incomplete for agents:

| Surface | Today | Gap |
|---------|-------|-----|
| Daily posts | `lint-moments` | Good UX, daily-only |
| Other collections | `make content-gen` only | No per-file CLI |
| Episodes (`content/episodes/`) | Full `episode-compiler` | Not in content-collections; slow / overkill mid-draft |
| IR | Zod in materialize + warn-only `episode-lint` | Terse Zod dumps; pacing never fails |

Agents need a **sub-second, path-in → diagnostics-out** tool they can call after each generated file.

## Package: `@sa/content-lint`

New workspace at [`packages/content-lint/`](packages/content-lint/), following the established bin pattern:

```
packages/content-lint/
  bin/content-lint.mjs          # thin tsx dispatcher (like episode-compiler)
  src/cli.ts                    # args, routing, exit codes, pretty/json printer
  src/detect.ts                 # path + content → kind
  src/diagnostics.ts            # shared Diagnostic shape + formatter (COMPILER_ERRORS §2)
  src/checkers/
    collection.ts               # Zod from content-collections.ts
    moments.ts                  # episode-compiler parse+validate+cross-validate
    ir.ts                       # CompiledEpisodeSchema + tip rules
  src/tips.ts                   # success-path improvement tips
  tests/                        # fixtures per kind
```

Keep [`@sa/lint-moments`](packages/lint-moments/) as a **thin alias** that shells to `content-lint` (or re-exports the daily-post checker) so existing docs/skills keep working.

## CLI contract (agent UX)

```bash
# Auto-detect from path
content-lint path/to/file.md
content-lint path/to/file.ir.json

# Explicit kind (when ambiguous)
content-lint --kind=moments content/episodes/foo.md
content-lint --kind=ir .episode-cache/foo.ir.json

# Batch / CI
content-lint content/episodes/*.md
content-lint --strict --format=json content/daily-posts/2026-08-15.md
```

**Exit codes** (match episode-compiler):

| Code | Meaning |
|------|---------|
| 0 | No errors (warnings/tips OK unless `--strict`) |
| 1 | Validation errors |
| 2 | Usage / bad args |
| 3 | Env / cannot load schemas |

**Flags:** `--format=text|json`, `--no-color` / `NO_COLOR`, `--strict` (warnings fail), `--max-warnings=0`, `--tips` (default on) / `--no-tips`.

**Text output** follows [`docs/COMPILER_ERRORS.md`](docs/COMPILER_ERRORS.md) §2 for every finding:

```
error E207 unknown-character: ...
  at content/episodes/foo.md:42
  in moment beat-01

  <explanation>

  Fix: ...
  Did you mean: mator, humanrod?

  See: docs/COMPILER_ERRORS.md#e207

tips
  Tip: prefer explicit audio.kind on every moment (see MOMENT_FORMAT_SPEC §3)
```

Stderr for diagnostics; a one-line summary on stderr; JSON mode emits a single stdout object for agents to parse.

## Detection rules

```mermaid
flowchart TD
  input[Path + peek content]
  input --> ext{Extension}
  ext -->|json / ir.json / episode.json| ir[IR checker]
  ext -->|md| path{Path prefix}
  path -->|content/episodes/| moments[Moments checker]
  path -->|content/daily-posts/| daily[Collection: daily]
  path -->|content/protocols/| proto{format field}
  proto -->|moments| moments
  proto -->|legacy| legacy[Collection: legacy protocol]
  path -->|content/social-posts/ briefs characters| coll[Collection Zod]
  path -->|other .md with yaml moments fence| moments
```

## Checker strategy (reuse, don’t rewrite)

### 1. Collection YAML-md

- Import schemas from [`content-collections.ts`](content-collections.ts) (same approach as [`packages/lint-moments`](packages/lint-moments/)).
- Map Zod issues → diagnostics with line numbers via `yaml` `LineCounter` (already in lint-moments).
- Cover: daily-posts, social-posts, briefs, character bibles, protocols (legacy + structural moments via existing `MomentSchema`).
- Preserve Rider A unknown-key warnings for non-strict daily video shapes.

### 2. Moments markdown (the main gap)

Add a **lint-only API** on `@sa/episode-compiler` — e.g. `lintProtocol()` — that runs stages **1–3 only** ([`01-parse`](packages/episode-compiler/src/stages/01-parse.ts) → [`02-validate`](packages/episode-compiler/src/stages/02-validate.ts) → [`03-cross-validate`](packages/episode-compiler/src/stages/03-cross-validate.ts)) and returns `Diagnostic[]` **without** emit/assets/shiki.

- Reuse the existing diagnostic catalog and printer conventions.
- Default `--no-assets` / no runtime side effects — safe for agents mid-generation.
- Applies to `content/episodes/*.md` and `format: moments` protocols.

### 3. IR.json

- Parse JSON → `CompiledEpisodeSchema.safeParse` from [`@sa/episode-ir`](packages/episode-ir/src/schema.ts).
- Convert Zod failures into rich diagnostics (path → field, Fix text, enum “did you mean” from [`constants`](packages/episode-ir/src/constants.ts)).
- **Tips** (not hard fail by default): fold in [`pacingReport`](packages/episode-visuals/src/codeblocks/pacingReport.ts) findings currently used by warn-only [`scripts/episode-lint.ts`](scripts/episode-lint.ts).
- Under `--strict`, pacing findings become warnings that can fail.

Hard fail = invalid IR shape / broken invariants. Soft tips = pacing, density, style.

## Always-on tips

Even when the file is valid, print a short **Tips** block when high-signal heuristics fire (and a one-liner “all clear — see MOMENT_FORMAT_SPEC §14” when none fire). Examples:

- Missing explicit `audio.kind` opportunities (if any soft signals remain)
- Deprecated `## Voiceover` section (W019)
- IR pacing outliers
- “Next: `make episode-compile episode=<slug>`” when moments file is clean

Tips never invent new schema rules; they point at existing specs (`MOMENT_FORMAT_SPEC`, `IR_SPEC`, `COMPILER_ERRORS`).

## Makefile / agent wiring

Add to [`Makefile`](Makefile) (and `make help`):

```makefile
content-lint: ## Lint content md or IR (path=<file|glob>)
	@test -n "$(path)" || (echo "Usage: make content-lint path=<file>" && exit 1)
	@$(NPX) content-lint $(path)

content-lint-all: ## Lint all content collections + episodes + cached IR
	@$(NPX) content-lint content/daily-posts content/protocols content/episodes .episode-cache
```

Document in [`AGENTS.md`](AGENTS.md) under operator commands:

> While generating content or IR: `make content-lint path=<file>` (or `npx content-lint <file>`). Exit 0/1 is the gate.

Wire a **fast** check into `agent-smoke` only if it stays sub-second on a small fixture set — prefer documenting the per-file invocation for agents rather than scanning the whole corpus in every smoke run. Full corpus lint can live under `verify` later if desired; V1 does not block `verify` on whole-tree scan unless we confirm runtime is acceptable.

Register the make target in `scripts/generate-capabilities.mjs` `OPS_TARGETS` if that list is maintained for operator surface.

## Docs

- Short operator doc: `docs/CONTENT_LINT.md` — usage, kinds, exit codes, JSON schema of `--format=json`.
- Point daily-post skill ([`docs/authoring/moments-markdown-SKILL.md`](docs/authoring/moments-markdown-SKILL.md)) at `content-lint` (keep `lint-moments` as alias).
- Cross-link from `COMPILER_ERRORS.md` / `MOMENT_FORMAT_SPEC.md` “how to validate” one-liners.

## Tests

- Unit: detect routing; Zod→diagnostic mapping; IR invalid fixture; moments fixture with known E-code.
- Golden: pretty-printer snapshot (NO_COLOR).
- CLI smoke: exit codes 0/1/2 on fixture paths.
- Ensure `lint-moments` alias still exits correctly for one daily-post fixture.

## Out of scope for V1

- Brand / actions / templates YAML under `content/definitions/` (not content-collections; load-time Zod already exists).
- Replacing `make content-gen` (still the batch build); this is the **per-file agent gate**.
- Making pacing a hard fail without `--strict`.
- Editor LSP integration.
