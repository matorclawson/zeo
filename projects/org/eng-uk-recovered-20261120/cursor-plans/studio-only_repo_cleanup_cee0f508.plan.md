---
name: Studio-only repo cleanup
overview: Strip website/school so this monorepo is a pure animation studio — render pipelines plus a writers' room where character agents negotiate stories — then add agent-facing docs and boundaries for fast, safe coding-agent work.
todos:
  - id: remove-apps
    content: Delete apps/web, apps/school, packages/db, packages/content, supabase/, Dockerfiles, root dist/, components.json, HANDBOOK, web-only content dirs, comic-slides web bridge
    status: completed
  - id: decouple-root
    content: Strip web/school from package.json, Makefile, eslint, .env.example, preflight, docker-compose; retarget default dev; npm install
    status: completed
  - id: slim-content-collections
    content: Remove website collections from content-collections.ts; keep studio collections; regenerate
    status: completed
  - id: agents-docs
    content: Add AGENTS.md (incl. writers' room / cast agents), .cursor/rules for studio/brand/episode/content/character-agents, rewrite root README
    status: completed
  - id: verify
    content: Run content-gen + typecheck/verify (and optional agent-smoke/brand grep); fix fallout
    status: completed
isProject: false
---

# Animation studio cleanup and agent acceleration

## Goal

This repo becomes **only** the social/animation studio:

- **Production floor:** episode comics, legacy slide comics, HUD shorts, static image covers, brand descriptors, render/voice tooling
- **Writers' room (ambition, keep in-tree):** character agents (`@sa/sa-agents` + `services/character-agents/`) — cast members powered by agents that negotiate, debate, and converge stories against their personality/background before a draft enters the compile/render path

Marketing site and school move out (already split / separate repo). **Do not delete or wall off character agents as “not studio”** — they are the studio’s creative layer above the render engine.

## Phase 1 — Remove non-studio surfaces

### Delete trees

| Path | Why |
|------|-----|
| [`apps/web/`](apps/web/) | Marketing Vite SPA (split out) |
| [`apps/school/`](apps/school/) | Next.js learning product → separate repo |
| [`packages/db/`](packages/db/) | Prisma client; school-only |
| [`packages/content/`](packages/content/) | Unused content-collections re-export stub |
| [`supabase/`](supabase/) | School auth/DB stack |
| [`Dockerfile.web`](Dockerfile.web), [`Dockerfile.school`](Dockerfile.school) | App images |
| Root [`dist/`](dist/) | Orphaned web build (~39MB) |
| [`components.json`](components.json) | Root shadcn config for web |
| [`docs/HANDBOOK.md`](docs/HANDBOOK.md) | Website ops handbook |
| Web-only content dirs: `content/articles/`, `courses/`, `jobs/`, `stack/`, `videos/`, `workflows/`, `notes/`, and stack YAML under `content/config/` | Only consumed by `@sa/web` |
| [`packages/comic-slides/src/web/`](packages/comic-slides/src/web/) (+ `StaticComicSlide` if only used there) | Orphaned website carousel bridge |

**Keep:** [`apps/preview/`](apps/preview/) (Remotion episode preview), all render packages, `content/episodes|protocols|daily-posts|briefs|definitions/`, brand/assets/engine packages, **and** the writers' room stack: [`packages/sa-agents/`](packages/sa-agents/), [`services/character-agents/`](services/character-agents/), [`scripts/character-agents/`](scripts/character-agents/), [`docs/agents/`](docs/agents/), related Makefile targets (`character-agents-*`, `test-studio-py`).

### Slim shared config

- **[`content-collections.ts`](content-collections.ts):** Drop website collections (`articles`, `videos`, `jobs`, `stackTools`, `courses`, `courseLessons`, `socialNotes`, `workflows`, `stackCategories`, `stackConfig`). Keep `dailyPosts`, `protocols`, `characters`, `characterShared`, `briefs` (and any episode-related wiring already present).
- **[`package.json`](package.json):** Remove `dev`→web, `dev:school`, `build:web|school`, `typecheck:web|school`, `db:*`. Point default `dev` at episode preview (`@sa/preview`) or document `make episode-preview` as the primary loop. Drop `apps/web` lint-staged entries.
- **[`Makefile`](Makefile):** Strip web/school/supabase/prisma/docker-app targets and help text; keep content-gen, episode/HUD/comic/image/doctor/media targets. Retarget `doctor` away from supabase/web.
- **[`docker-compose.yml`](docker-compose.yml):** Remove or replace with studio-only services if any remain useful; otherwise delete.
- **[`eslint.config.mjs`](eslint.config.mjs), [`.env.example`](.env.example), [`scripts/preflight.mjs`](scripts/preflight.mjs):** Remove web/school env and path checks.
- **Brand comments** in [`packages/brand/`](packages/brand/) that still say “mirrors apps/web” — update to studio reality (no behavior change).
- Refresh lockfile via `npm install` after workspace removals.

### Verification after removal

- `npm run content:gen`
- `npm run typecheck -ws` / `make doctor` (or existing `make verify` if that is the standing gate)
- Spot-check: `make episode-compile` / HUD comps list / image CLI help still resolve

No need to extract school/web into new repos in this pass — only ensure this tree no longer depends on them.

---

## Phase 2 — Restructure for agentic development (high leverage, low churn)

Organic growth + seat docs in `.claude/` help Claude Code, but **Cursor agents lack a single map**. Prioritize orientation and fail-closed boundaries over a big package reshuffle.

### 1. Root [`AGENTS.md`](AGENTS.md) (always-on agent contract)

Short, concrete (not another handbook):

- **What this repo is / is not** (animation studio + writers' room; no website/school)
- **Production pipelines** and entry points:

```mermaid
flowchart LR
  episodes["content/episodes"] --> compiler["episode-compiler"] --> materializer["materializer"] --> comicEpisodes["comic-episodes Remotion"]
  protocols["content/protocols"] --> comicSlides["comic-slides Remotion"]
  dailyPosts["content/daily-posts"] --> hud["hud-sm-shorts Remotion"]
  protocols --> imageCli["@sa/image covers"]
```

- **Writers' room** (cast negotiation — sits *above* compile/render):

```mermaid
flowchart TD
  seed["seed / brief / artifact"] --> orch["orchestrator draft"]
  orch --> cast["character agents review"]
  cast -->|"objections / revisions"| orch
  cast -->|"converge"| draft["content/protocols/draft"]
  draft --> human["human merge to protocols or episodes"]
  human --> compilePath["normal compile → materialize → render"]
  canon["content/definitions/characters"] --> cast
```

  Metaphor for agents: movie studio where the cast argues the script into something that fits each character’s personality and background. Implementation today: Python harness in `services/character-agents/` + TS bridge in `@sa/sa-agents`; LLM path still partly stubbed; **not on the v1 compile critical path yet**, but first-class studio scope — develop toward wiring, don’t orphan.
- **Parallel authoring note:** `@sa/narrative-author` (Phase LS brief→labels) and character-agents share character canon but are separate paths; AGENTS.md must say which path a task belongs to.
- **Operator commands:** `make content-gen`, `episode-*`, `hud-sm-shorts-*`, `animated-comic-*`, `image-*`, `character-agents-*`, `make verify`
- **Brand rule:** brand facts live in `content/definitions/brand/*.brand.yaml` + `@sa/brand-descriptor`; engine must not hardcode brand; link [`docs/BRAND-ENGINE-BOUNDARY.md`](docs/BRAND-ENGINE-BOUNDARY.md) acceptance grep
- **Media:** renders go under `$SA_MEDIA_ROOT`, never commit binaries
- **Package map** (one table: purpose + when to touch), including writers' room packages
- **Do not edit:** `.content-collections/generated`, `.episode-cache` (generated/cache only — character agents *are* in scope when tasked)

### 2. Cursor rules under [`.cursor/rules/`](.cursor/rules/)

Scoped rules beat one giant file:

| Rule | Scope | Intent |
|------|-------|--------|
| `studio-overview.mdc` | `alwaysApply` | Point to AGENTS.md + production + writers' room maps |
| `brand-boundary.mdc` | `packages/{comic-*,render-*,image,hud-*,office-hours*}/**` | No new `@sa/brand` imports; use descriptor adapters |
| `episode-pipeline.mdc` | `packages/episode-*/**`, `content/episodes/**` | IR contract, compiler vs materializer vs renderer ownership |
| `content-authoring.mdc` | `content/**/*.md` | Moment format / daily-post lint pointers |
| `writers-room.mdc` | `packages/sa-agents/**`, `services/character-agents/**`, `docs/agents/**` | Cast negotiation model; bridge protocol; do not import into Remotion render path; link `docs/agents/overview.md` |
| `makefile-ops.mdc` | `Makefile` | Prefer Makefile targets over inventing npm scripts |

Reuse existing truth in [`docs/IR_SPEC.md`](docs/IR_SPEC.md), [`docs/MOMENT_FORMAT_SPEC.md`](docs/MOMENT_FORMAT_SPEC.md), [`docs/agents/overview.md`](docs/agents/overview.md), [`.claude/WORK-REPO.md`](.claude/WORK-REPO.md) — reference, don’t duplicate.

### 3. Replace root [`README.md`](README.md)

Current README is an atmospherics tarball note (misplaced). Rewrite as human+agent landing: studio purpose (production floor + writers' room / cast agents), setup (`SA_MEDIA_ROOT`, fonts, `make doctor`), primary make targets, link to AGENTS.md, `docs/agents/`, and key specs.

### 4. Agent-friendly verify surface

Ensure one documented gate agents always run before commit (align with existing `make verify` / typecheck + content-gen). Add a thin `make agent-smoke` if missing: `content-gen` + typecheck of the three render workspaces + brand acceptance grep. Keeps feedback fast without full Remotion renders.

---

## Phase 3 — Structural follow-ups (propose now, execute after cleanup unless cheap)

Do **not** block Phase 1–2 on these; they accelerate agents next:

1. **Finish SEAM-2** — Drive remaining `@sa/brand` imports out of the six engine packages per boundary doc; shrink cognitive load (“brand is data”).
2. **Optional package grouping** — Keep npm workspaces flat (`packages/*`) but document logical layers in AGENTS.md: `engine` (motion/dynamics/atmospherics/core), `ir` (episode-*), `surfaces` (comic-*/hud/image), `brand` (brand-descriptor + assets + legacy brand), `writers-room` (sa-agents + character-agents services). Physical moves are high-churn; defer until seams are clean.
3. **Split giant [`content-collections.ts`](content-collections.ts)** — After web collections are gone, optionally split studio collections into `content-collections/*.ts` imported by a thin root config so agents edit one surface at a time.
4. **Writers' room maturity (not deletion)** — Retire “OUT OF V1 / hands off” framing in package README toward “studio layer above render”; fix doc/code drift (missing TS tests claims, stale paths); document stub-vs-live LLM; wire `start-all` to include orchestrator; restore or document `episode-from-seed` round-trip; keep a hard boundary: character agents must not be imported by Remotion render packages. Dual loaders (TS `studio` vs Python `bible_loader`) on `content/definitions/characters/` need a parity check when this layer is actively developed.
5. **No Turborepo required** — Makefile + npm workspaces already orchestrate; Turbo adds little until CI fan-out exists. Prefer documented targets over new build systems.

---

## Suggested execution order

1. Delete app/backend trees and web-only content
2. Update root scripts / Makefile / eslint / env / compose / lockfile
3. Slim `content-collections.ts` and regenerate
4. Remove orphan `WebComicCarousel` path
5. Write `AGENTS.md`, `.cursor/rules/*`, new `README.md`
6. Run content-gen + typecheck / verify; fix any broken imports

## Out of scope for this cleanup

- Creating the new school repo or migrating history into it
- Completing full brand/engine SEAM-2 conversion
- Implementing full live-LLM cast negotiation / un-quarantining wiring (document + keep; deepen in a later pass)
- Changing Remotion composition APIs or IR schema
- Committing unless you ask