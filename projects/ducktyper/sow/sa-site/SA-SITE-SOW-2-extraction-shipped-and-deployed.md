---
sow: sa-site
project: ducktyper
rev: b
n: 2
schema_rev: 16
created: 2026-07-26
updated: 2026-07-26
supersedes: a
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: sa-site
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sa-site
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: bd8df47
last_head_work_repo: 7ba13a1
issue_first: true
ledger:
  - claim: apps-web-extracted-to-standalone-sa-site-repo
    state: SHIPPED
    commit: sa-site@2871293
    check: "407 files committed to github.com:sovereignagents/sa-site. SEVEN monorepo couplings severed: content-collections ../../ paths (package.json:11, vite.config.ts:19); @sa/brand carve (RetroShapes.tsx + globals.ts + tokens.ts + tailwind-preset.ts); @sa/assets carve (Mator/Quackster/ProfRod registries + types); tsconfig.json extends ../../tsconfig.base.json; generated-types + typeRoots ../../ paths; content-collections.ts importing @sa/episode-ir + studio schemas; tailwind.config.ts requiring @sa/brand/tailwind-preset via Node/jiti."
  - claim: site-is-engine-free-and-the-rule-is-mechanized
    state: SHIPPED
    commit: sa-site@c904aea
    check: "make check-boundary → greps for engine IMPORT statements across src, content-collections.ts, tailwind.config.ts, vite.config.ts (comments allowed) AND asserts no ../../ escapes in config; exits non-zero citing RULING-090. Verified: 0 engine imports, 0 path escapes. The rule moved from prose to gate (CLAUDE.md s12 mechanize-then-compress)."
  - claim: content-layer-split-website-collections-only
    state: SHIPPED
    commit: sa-site@2871293
    check: "content-collections.ts carved 1500+ lines → 205, from 15 collections → the 10 the SITE reads (articles, videos, jobs, stackTools, courses, courseLessons, socialNotes, workflows, stackCategories, stackConfig). The 5 engine collections (dailyPosts, protocols, characters, characterShared, briefs) and their content dirs stay in ducktyper. Build output: 'finished build of 10 collections and 112 documents'."
  - claim: full-gate-green-from-clean-install
    state: SHIPPED
    commit: sa-site@7ba13a1
    check: "make verify-full (clean-all → fresh npm install → boundary → lint → content-gen → typecheck → test → build) GREEN. lint runs --max-warnings=0 and emits ZERO. typecheck clean. 1 test passes. vite build 3.41s. Repo 46MB."
  - claim: deployed-live-to-vercel
    state: SHIPPED
    commit: sa-site@2871293
    check: "none — operator eye-verdict. Vercel auto-detected Vite, built in 53s, live at sovereignagents.co (also sa-site-two.vercel.app). Operator confirmed the rendered site: 'visually all looks good'."
  - claim: profrod-svg-trim-201MB-avoided
    state: FINDING
    commit: sa-site@2871293
    check: "The site renders <ProfRod size=.../> with NO variant prop (3 usages, DT-VARIANT-EXACT-121), so ProfRod carried 1 of 61 SVGs (default.svg, 540KB) with a 1-member PROFROD_POSES union. Mator kept all 32 (36MB) because variant={course.matorVariant} is DYNAMIC from content frontmatter — trimming it would 404 at runtime. Quackster kept all 5 (4MB). Result 46MB, not 241MB."
  - claim: verify-full-caught-an-ordering-bug-a-warm-verify-cannot
    state: FINDING
    commit: sa-site@7ba13a1
    check: "First verify-full run FAILED with 14 tsc errors: clean-all removes .content-collections/ (the generated .d.ts), and typecheck ran before anything regenerated it, so `import { allArticles } from 'content-collections'` was unresolvable. Fixed by a content-gen target that typecheck DEPENDS on. A warm verify passed indefinitely on stale artifacts; only the clean install — what Vercel does every deploy — exposed it. This is why deploy-prod is gated on verify-full, not verify."
---

# SA-SITE SOW-2 — extraction SHIPPED, gated, and deployed (CLOSEOUT)

> **Created:** 2026-07-26 · **Status:** SHIPPED / CLOSEOUT-RECORD · supersedes rev-a (which was
> DESIGN). Authority: `RULING-090` §4. Work repo `sa-site` at `7ba13a1`, live at sovereignagents.co.

## A. WHAT SHIPPED
`apps/web` is extracted from the ducktyper monorepo into a standalone, engine-free, deployable repo.
Seven couplings severed (ledger 1). The site imports NO engine code and the rule is now a gate, not a
memory (ledger 2). Its content layer holds only the website's own 10 collections (ledger 3). The full
clean-install gate is green (ledger 4) and it is deployed (ledger 5).

## B. THE LESSON THIS EXTRACTION PAID FOR
**Import analysis maps the code surface; only running the build maps the whole surface.** The charter
mapped THREE couplings from source imports. The extraction surfaced SEVEN. The four extras —
`tsconfig extends`, generated-types paths, the content config's engine schema imports, and a Node/jiti
`require` in `tailwind.config.ts` — are all BUILD-CONFIG coupling, structurally invisible to a grep for
`from "@sa/..."` in `src/`. Any future extraction should budget for that: recon gives you the shape,
the first green build gives you the truth.

## C. THE GATE (what a future Claude inherits)
`make check-boundary` — engine imports + path escapes, seconds, cites the ruling on failure.
`make verify` — boundary → lint (0 warnings) → content-gen → typecheck → test → build.
`make verify-full` — the above from a CLEAN INSTALL, plus a size report. `deploy-prod` requires it.
`make deploy` / `deploy-prod` / `deploy-fast` — manual Vercel, with `deploy-fast` the labelled
iteration-only escape hatch. Zero-warning lint is enforced by `--max-warnings=0`: a rule that does not
apply gets an EXPLAINED override in eslint.config.mjs (see the shadcn cva block), never a backlog.

## D. CARRY-FORWARD (not blocking, recorded)
- **Vercel git connection FAILED** at deploy: the Vercel GitHub app is not authorised on the
  `sovereignagents` org, so there is no push-to-deploy. Deploys are manual via `make deploy-prod`
  until that is granted. Worth fixing — sustainable cadence wants a content edit to publish itself.
- **Three brand/asset dirs are COPIES**, not a shared source (operator-decided, to ship today). When
  profrod-site lands there will be two copies. A `brand-assets` repo consumed as a versioned git
  dependency is the eventual fix, and Directive 4 §1 already rules the SVG instances as brand
  property rather than engine — so extracting them corrects a misplacement rather than inventing one.
- 8 shadcn `react-refresh` warnings resolved by a targeted rule override, not a blanket ignore: those
  files still lint for everything else.
- Bundle warning: `index-*.js` is 2.2MB (639KB gzip). Code-splitting is a future optimisation.

## E. RESUME POINTER
sa-site is DONE. The next act is profrod-site: the little Claude copies THIS repo (see
`profrodai/org/projects/profrod-site/sow/build/BUILD-SOW-1-*`), changes `SITE_NAME`/`SITE_DOMAIN` at
the top of the Makefile, reskins, and runs `make verify-full` before `make deploy-prod`. The boundary
gate travels with the copy — which is what stops the reskin re-coupling to the engine.

## CHANNEL AUDIT
All decisions/findings/ruling-requests this session are filed in the SOW chain: yes.
