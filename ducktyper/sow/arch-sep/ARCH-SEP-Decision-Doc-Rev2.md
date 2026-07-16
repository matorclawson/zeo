> **Created:** 2026-07-09 · **Last-updated:** 2026-07-09 · **Status:** `ACTIVE`
> _(§13 dated status header — backfilled 2026-07-09 per CLAUDE.md Rev 6; source of Created: (mtime). Header-only: content below is unchanged from the original.)_

# ARCH-SEP — Decision Doc, Rev2  (SOW-class deliverable for Master)
**Stream:** ARCH-SEP (scope-only recon; zero repo mutation)
**Base:** `origin/main` @ `86ceb4742eb184dec719b908b9aa8077968afed8` (clean, verified)
**Method:** `arch-sep-recon-v3.sh` over 986 real-source files (`packages/*/src` +
`apps/*/src`) on BOTH the `main` checkout and the `feat/d2-watcher-voice`
worktree, plus direct reads of the four container files. Every claim cites
`file:line`. Behavior-dependent claims verified only by grep are marked
`PRESENT_BEHAVIOR_UNVERIFIED` (§6).

> **Supersedes `ARCH-SEP-Decision-Doc-Rev1.md`.** This file is complete and
> standalone — do not require Rev1 to read it.
> **Net change from Rev1 (trigger: the d2-worktree recon — a new finding):**
> (1) FOLDED a cross-branch verification: the audit was re-run on
> `feat/d2-watcher-voice` and came back byte-identical (986 files, same edges) —
> zero separation drift, Rev1's verdict confirmed on a second checkout.
> (2) CORRECTED Rev1 §6: Rev1 told the operator to run `arch-sep-recon-v3.sh`
> against the d2 worktree to settle the "same watcher or two?" question. That
> was wrong on two counts and is retracted here (see §6). The old guidance is
> marked superseded, not deleted, so the reasoning isn't re-derived later (§5).
> No verified finding from Rev1 changed; the mount-boundary verdict stands.

---

## 0. Headline (read this if nothing else)

The separation is **asymmetric**, and that asymmetry is the whole plan:

- **Content is already separable.** Nothing in the engine imports it; the web app
  is its only real consumer. The container merely *chooses* to bake it.
- **Brand is not — yet.** The render/engine layer imports `@sa/brand` design
  tokens (colors/fonts/typography) as code, broadly and mostly undeclared. You
  cannot mount brand as external data while the engine imports it as a package.
- **The unlock already exists as a pattern:** `@sa/brand-descriptor` (pure,
  brand-as-data, `yaml`+`zod` only) is exactly what the token coupling must
  become. HUD already consumes brand this way.

**Verdict:** draw the content mount-boundary now (safe, no git-split); convert
brand tokens to data before drawing the brand mount-boundary; the git-repo split
happens last and invisibly. Master's container-boundary reframe is **confirmed
for content, refuted-for-now for brand.**

**Master decisions this doc asks for (all in §6):** (a) Wave-1's brand-in-engine
interim vs wait-for-token-refactor fork; (b) whether "hybrid by contributor" (C)
promotes contributor-class to a first-class axis; (c) sequencing the Phase-0
work against the live sprint.

---

## 1. Current-state map (verified bytes)

### 1a. Content ingestion — build-time compile, baked into the image
- Root `package.json`: `"content:gen": "content-collections build --config ./content-collections.ts"`;
  `build:web` / `typecheck:web` / `build:video` all run `content:gen` first.
- `content-collections.ts` (v3.2) defines ~18 collections reading `content/*`
  (articles, videos, jobs, courses, notes, workflows, protocols, character
  bibles, briefs…) → `.content-collections/generated/`. 268 md/mdx files;
  `Makefile:58` `CONTENT_DIR ?= packages/content`.
- **Fork resolved (charter Q1):** content is a **BUILD dependency today**.
  `Dockerfile.web` bakes it (`COPY . .` → `RUN npm run content:gen` →
  `build -w @sa/web`); `.dockerignore` excludes `.content-collections` so it is
  regenerated inside the container.

### 1b. Render-path filesystem assumptions (containerizability)
- **Good anchor:** `SA_MEDIA_ROOT` is used correctly and pervasively — `Makefile`
  `link-{media,fonts,music,compiled,recordings,anchors}` symlink
  `packages/assets/public/*` → `$SA_MEDIA_ROOT/*` (`Makefile:1122-1213`). Media/
  fonts are vault-relative (PH1-C), which HELPS containerization.
- **Remaining assumptions (charter Q2):** beyond `SA_MEDIA_ROOT`, render/CLI code
  computes roots by walking from `__dirname` or `process.cwd()`:
  - `comic-episodes/src/render/preflight-audio.mjs:59` `REPO_ROOT = resolve(__dirname,"..","..","..","..")`
  - `apps/preview/src/server/preview-server.ts:25` `REPO_ROOT_GUESS = resolve(__dirname,"..","..","..","..")`
  - `episode-materializer/src/cli/materialize.ts:144` `resolve(process.cwd(), irPath)`
  - `voice/src/registries/voice-loader.ts:37-60` walks `__dirname`, falls back to `process.cwd()`
  - `render-diagnostics/src/cli.ts:195`, `narrative-author/src/*/cli.ts:76,86` `findRepoRoot(process.cwd())`
  - **Distinction:** package-relative `resolve(__dirname,"..","..")` (a package
    finding its OWN root) is portable and moves with the package; `process.cwd()`
    and 4-level `REPO_ROOT` guesses assume the monorepo layout — those are the
    fragile ones in a slimmed engine container.
  - `PRESENT_BEHAVIOR_UNVERIFIED`: grep-identified, not proven to break. Severity
    needs a container smoke-test (§5, an operator-eyes checkpoint). A *constraint
    to resolve*, not a confirmed defect.

### 1c. Brand boundary — two distinct "brand" things
- `@sa/brand-descriptor`: **pure, near-zero-dep** ("brand-as-data: fail-closed
  YAML parser/loader… no node built-ins, no React/framer/tailwind, no `@sa/brand`";
  deps only `yaml`+`zod`; split `.`(pure)/`./node`(fs) exports). Brand YAML lives
  as data at `content/definitions/brand/sovereign-agents.brand.yaml`. Sole
  engine-side importer: `hud-sm-shorts/src/brand/descriptor.ts:22`. **Already
  mount-clean** (charter Q3 confirmed).
- `@sa/brand` (heavy): React/tailwind/tokens, `transpilePackages`. The coupling
  (see 1d).

### 1d. Dependency-law audit (the linchpin)

| Concern | Verdict | Evidence |
|---|---|---|
| **Content → engine** | **CLEAN** | No engine/render pkg imports content or `content-collections`. Consumers only: `packages/content/src/index.ts` (wrapper), `apps/web/src/data/*.ts`, `apps/preview` vite config. |
| **Brand → engine** | **COUPLED (tokens), mostly UNDECLARED** | `render-remotion/src/tokens.ts:16,19`, `render-remotion/src/adapters.tsx`, `image/src/covers/comicCover/designs/*`, `comic-{slides,episodes,primitives}/src/*`, `office-hours-scenes/src/scenes/*` all `import {colors,fonts,typography} from "@sa/brand"`. Only `office-hours-scenes` DECLARES it (`package.json:25`); `render-remotion` declares just `@sa/atmospherics`; `image` and `comic-*` declare **no** `@sa/brand` — they run on hoisting. |
| **brand-descriptor → engine** | **CLEAN (allowed)** | Only `hud-sm-shorts` consumes it, correctly. |
| **App → brand** | **ALLOWED (consumer)** | `apps/web` imports `@sa/brand/characters/Mator`, `/primitives/RetroShapes`; `@sa/school` declares `@sa/brand`. Apps are consumers — permitted. |

**The single blocker:** engine/render's undeclared `@sa/brand` *token* imports.
Characterizable (visual tokens, not arbitrary brand logic) → convertible to data
on the `brand-descriptor` model.

### 1e. Cross-branch verification (NEW in Rev2)
The full audit was re-run on the `feat/d2-watcher-voice` worktree. Result:
**byte-identical** to `main` — same 986-file universe, same Q4a/Q4b/Q4c/Q2/Q1x
edges, same four Docker files. The branch HEAD is `86ceb474` — i.e. **at base,
zero commits ahead of main.** Two consequences: (i) a §6 second-instance check
CONFIRMS the dependency-law verdict with zero drift across checkouts; (ii) there
is **no committed D2-B watcher source in the audited scope** (bears on §6).

---

## 2. Mount-boundary verdict (Master's Docker reframe — confirmed/refuted)

**Where must mount-boundaries sit so a later git-split is invisible to the
deployed system?**

- **CONTENT mount-boundary — CONFIRMED drawable NOW.** No engine code imports
  content, so moving content from `COPY . .`-bake to an external/mounted source
  (`$CONTENT_ROOT` → `content:gen` at build/deploy) ripples into **zero** engine
  code. The current bake is a Dockerfile choice, not a code constraint. Strong
  half of Master's hypothesis — holds.
- **BRAND mount-boundary — REFUTED-for-now.** Cannot mount `@sa/brand` as data
  while `render-remotion`/`image`/`comic-*` import it as code. Requires first
  converting the token coupling to data (extend `brand-descriptor` to cover
  colors/fonts/typography) — or accepting `@sa/brand` as code INSIDE the engine
  container (interim; leaks brand into the image).
- **ENGINE container — caveated.** The `process.cwd()`/`REPO_ROOT`-guess
  assumptions (§1b) must be resolved or the container cwd pinned; `SA_MEDIA_ROOT`
  is already correct and needs only to be mounted.

Net: the reframe is **half-true today, fully-true after one refactor.** Deploy
the content mount-boundary now; brand waits on token-to-data; git-split last.

---

## 3. Topologies (fixed requirement: contributor adds content with ZERO engine access)

| Topology | Access control | Deploy complexity | Contributor ergonomics | Cadence independence | Reversibility |
|---|---|---|---|---|---|
| **A — three git repos** | Strong IP line; engine private | Moderate | Poor for non-tech: intern still meets GitHub | High | High |
| **B — engine private + content via non-git surface** | Strongest for the intern | Higher (CMS/watcher pipeline) | Best for "barely emails" | High | Moderate |
| **C — hybrid by contributor class** | Engine private; Jens-class gets a content repo, intern the friendly surface | Highest (two ingestion paths) | Best overall fit | High | Moderate |
| **D — container-topology-first, git-split-later** | Same as A at runtime, via mounts now | Lowest incremental (extends existing Docker) | Deferred to B/C surface | High | **Highest** — no git concrete poured until content ships |

**Assumption-delta flag (§3):** C promotes *contributor class* to a first-class
architectural axis (two ingestion paths) — a model decision, **Master's ruling**,
not the recon's.

**Recon's read (operator's decision):** the bytes favor **D as the sequencing
wrapper around B (or C)** — draw container mount-boundaries now (cheap, extends
existing Docker), pick the non-git surface (B/C) for the intern, defer the
git-repo split until content ships. D is not a rival to A/B/C; it is *when* you
cut them.

---

## 4. Non-git content surface for the non-technical contributor (charter Q5)

**Today there is no such surface.** What exists: a dev-preview watcher
(`packages/studio/src/preview/watcher.ts`, chokidar → WebSocket, per
`docs/STUDIO_PREVIEW.md`). The `@sa/school` app runs Next + Supabase + auth
(GitHub OAuth, Resend, Kit — per `docker-compose.yml`); Supabase config carries
S3 env vars. `.drafts/field-report-serg.md` documents "Webentity" (agent-as-CMS-
author) — on-point prior thinking.

Against the "barely sends emails" bar, and what the pipeline cheapest supports
(markdown landing where `content:gen` picks it up):

- **Ghost (roadmap)** — WYSIWYG, lowest load; needs a Ghost→markdown→mount
  bridge. Best pure "barely emails" fit.
- **Watched cloud folder (Dropbox/S3)** — drop a file, done. S3 env present; a
  watcher pattern exists (studio). Strong fit.
- **Form on the existing school/Supabase/Next stack** — most infra-aligned (auth
  + DB already there); slightly higher bar than Ghost/folder.
- **Standalone headless CMS** — most moving parts; only if Ghost is rejected.

**Recommendation (operator decides):** for the intern, **Ghost or a watched
Dropbox folder.** The §2 constraint dominates: whatever the surface, **it must
write into the content MOUNT, never the repo tree** — that is what survives the
later git-split unchanged.

---

## 5. Phased plan

**Phase 0 — NOW, safe, no git-split (unblocks the sprint):**
1. **Draw the content mount-boundary.** Refactor `Dockerfile.web` to source
   `content/` from a mount/build-arg (`$CONTENT_ROOT`) feeding `content:gen`,
   instead of `COPY . .`-then-bake. Zero engine-code change (§1d proves it).
2. **Make the brand coupling honest.** Add the missing `@sa/brand` deps to
   `render-remotion`, `image`, `comic-{slides,episodes,primitives}` package.json
   (they import undeclared today). Prep, not the fix — makes the coupling visible.
3. **Begin brand-token-to-data.** Extend `@sa/brand-descriptor` to carry colors/
   fonts/typography, so render packages read tokens as DATA (as HUD already does)
   instead of importing `@sa/brand`.
4. **De-fragile the render path.** Replace `process.cwd()`/4-level `REPO_ROOT`
   guesses (§1b) with explicit, injectable roots. Container smoke-test first to
   confirm severity.

**Phase 1 — behind the ratchet (separate chartered stream):** the git-repo
extraction (engine / brand / content), only after content ships through the
surface and brand tokens are data. No concrete poured until then.

**Build split-compatibly NOW (all sprint streams):** everything writes to
MOUNTS, not repo paths (§6).

---

## 6. What D2-B and Wave-1 MUST assume (so they aren't rebuilt)

**D2-B (content/distribution watcher):**
- Content lives at a **mount path** (`$CONTENT_ROOT`), not a repo-relative path.
  Watch/write there.
- "New content" → run `content:gen` (content-collections), which touches **no
  engine code** (verified §1d). D2-B never imports engine.
- **Open question — status corrected in Rev2:** *is the D2-B watcher the same
  mechanism as the non-git content-ingestion surface (§4), or two?*
  - ~~Rev1 said: run `arch-sep-recon-v3.sh` against the d2 worktree to answer.~~
    **SUPERSEDED.** That run was done and does NOT answer it: v3 is a
    dependency-law/fs auditor, not a watcher detector (v2's watcher search was
    dropped when v3 was hardened), AND `feat/d2-watcher-voice` is at base
    (`86ceb474`, §1e) with no committed D2-B source in scope.
  - **The question is PREMATURE, not answered.** Re-pose it with a
    watcher-targeted recon once D2-B commits code. (ARCH-SEP can produce that
    script on request when D2-B lands — not built speculatively now.)
  - The constraint above (mount path, run `content:gen`, never import engine)
    holds regardless of which mechanism D2-B turns out to be, so D2-B is not
    blocked on the answer.

**Wave-1 (server container):**
- Engine imports **no content** — content is a mounted/compiled input only.
- Brand is **NOT yet mountable-as-data.** Wave-1 must either (a) include
  `@sa/brand` as code in the engine image (interim, accepts brand-in-engine), or
  (b) wait for Phase-0 step 3. **Wave-1's key gating decision — Master's ruling.**
- Media mounts at `SA_MEDIA_ROOT` (already the pattern).
- Do not assume monorepo layout for repo-root resolution until §1b is cleaned, or
  pin the container cwd so existing `process.cwd()` resolution stays valid.

**Explicitly NOT gated by this recon (charter):** D3/profrod (third-brand card,
local), D1 (authoring tooling), Issue #1 — all proceed in parallel.

---

*End Rev2. Deliverable to Master + operator. The topology CHOICE and the
external-facing shape (private-forever vs API/SaaS-someday) remain the operator's
strategic call; this doc makes it well-informed on verified bytes. Next revision
trigger should be a NEW paid failure (a container smoke-test refuting a §1b
assumption, or a watcher-targeted recon answering §6 once D2-B lands) — not more
folding.*
