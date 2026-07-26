---
sow: profrod-site
project: ducktyper
rev: a
n: 1
schema_rev: 16
created: 2026-07-26
updated: 2026-07-26
supersedes:
status: DESIGN
lifecycle: DESIGN-MEMO
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: profrod-site
work_worktree: /Users/riverar/repos/profrodai/profrodai/profrod-site
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: 1b69d64
last_head_work_repo: <read at first commit — repo is fresh, README only>
issue_first: true
ledger:
  - claim: extraction-surface-is-three-couplings-all-mapped
    state: FINDING
    commit: 1b69d64
    check: "DT-SITE-BUILD-SURFACE-86 + DT-CARVE-TRANSITIVE-87: apps/web (Vite+React) couples to the monorepo in THREE ways: (1) content — content/ (1.8MB, 169 .md) + content-collections.ts, referenced via ../../ in package.json script + vite.config.ts:19; (2) @sa/brand (70 src imports) — but only RetroShapes.tsx (Starburst/Boomerang/AtomicOrbital) + globals.ts, both ENGINE-FREE (RetroShapes @sa line is a COMMENT); (3) @sa/assets (6 imports) — the 6 character registry/type files. @sa/core, @sa/dynamics, @sa/image aliases are DEAD (0 src hits) — drop them."
  - claim: brand-barrel-drags-engine-so-carve-the-files-not-the-package
    state: FINDING
    commit: 1b69d64
    check: "@sa/brand as a whole imports render-remotion/animated-comic/atmospherics/image/hud-sm-shorts (DT-CARVE-TRANSITIVE-87 [1]); its index.ts re-exports 30 things. The site uses 4 (Starburst/Boomerang/AtomicOrbital/brandGlobals), all engine-free. Carve the SPECIFIC FILES (RetroShapes.tsx + globals.ts + token deps), repoint the alias there — NOT the engine-coupled barrel. Same for @sa/assets: 6 character files + referenced svgs, not the 242MB package."
---

# PROFROD-SITE SOW-1 — extract apps/web to sa-site (standalone), deploy, then reskin to profrod-site (CHARTER)

> **Created:** 2026-07-26 - **Status:** DESIGN charter under RULING-090 (brand sites ship as own repos;
> tenancy is a future engine-product, NOT a launch blocker). Authority to proceed = RULING-090 §4.
> The full extraction surface is MAPPED below (DT-SITE-BUILD-SURFACE-86 / DT-CARVE-TRANSITIVE-87) so a
> little Claude builds from bytes. Goal: 3 clean repos (sa-site, profrod-site, ducktyper) + 2 Vercel
> deploys. ASCII-only. Recon before build: re-verify the surface against live bytes; repo wins if drifted.

## 0. FOR THE LITTLE CLAUDE
Read CLAUDE.md + BOOT-LITTLE-CLAUDE.md. This is REPO SURGERY across 3 repos — anchor every block to the
RIGHT repo (source = worktrees/assets; targets = sa-site, profrod-site). Two target repos are FRESH
(README only, on main). DoD: sa-site builds + deploys standalone (zero @sa/engine deps); profrod-site
is sa-site reskinned (copy/tokens/Mator->ProfRod) + deploys. Honors RULING-062 §3 (three separate repos).

## 1. AUTHORITY + BOUNDARY
RULING-090: brand sites ship as their OWN repos, reskinned from apps/web, consuming rendered artifacts
as files, importing NO engine code. RULING-062 §3: ducktyper/sovereignagents/profrodai never conflated
in a repo. RULING-053 §2: the site imports no engine. This charter executes exactly that.

## 2. THE EXTRACTION SURFACE (mapped — three couplings to sever)
Source: /Users/riverar/repos/profrodai/sovereignagents/worktrees/assets/apps/web (Vite+React+SWC, vite@6).
  (A) CONTENT: content/ (1.8MB, 169 .md: articles/videos/jobs/stack/courses/notes/workflows) +
      content-collections.ts (67KB config). Referenced via ../../ in package.json:11 (content:gen script)
      AND vite.config.ts:19 (configPath). -> COPY both into the site repo; fix ../../ paths to local.
  (B) @sa/brand (70 src imports, but only 4 distinct exports used): Starburst, Boomerang, AtomicOrbital
      (all in packages/brand/src/primitives/RetroShapes.tsx) + brandGlobals (packages/brand/src/globals.ts).
      BOTH ENGINE-FREE. -> COPY RetroShapes.tsx + globals.ts + their token deps (designTokens.ts, colors,
      fonts — grep each, exclude anything importing render-remotion/animated-comic/atmospherics/image/
      hud-sm-shorts and exclude pillarMaps.ts) into site as a LOCAL module. Repoint @sa/brand alias there.
      DO NOT copy @sa/brand/index.ts (barrel re-exports engine-coupled modules).
  (C) @sa/assets (6 imports): the 6 character files (Mator/ProfRod/Quackster Registry+Types) + the SVGs
      they import. -> COPY those into site; repoint @sa/assets alias. NOT the 242MB package.
  DROP: @sa/core, @sa/dynamics, @sa/image aliases in vite.config.ts + tsconfig.app.json — DEAD (0 src hits).

## 3. BUILD ORDER
PHASE 1 — sa-site (the UNCHANGED brand — extract clean FIRST, prove it before reskinning):
  1. Copy apps/web/* into sa-site/ (src, public, index.html, package.json, vite.config.ts, tsconfig*).
  2. Copy content/ + content-collections.ts into sa-site/; fix the ../../ refs (script + vite config) to ./.
  3. Carve @sa/brand subset (B) into sa-site/src/brand-local/ (or keep the alias, point at copied files);
     carve @sa/assets subset (C) into sa-site/src/assets-local/. Repoint vite + tsconfig aliases to local.
  4. Drop dead aliases (core/dynamics/image). Set package.json name -> @sa-site or profrod-sa-site;
     remove the "@sa/brand": "0.0.0" workspace dep (now local).
  5. npm install; npm run build. THE VERDICT: builds standalone. Grep the repo for
     @sa/render-remotion|animated-comic|atmospherics|hud -> MUST be 0.
  6. npm run dev -> operator eye-verdict: the SA site renders correctly in a browser.
  7. Commit sa-site; deploy to Vercel (Vite preset, build = npm run build, output = dist/).
PHASE 2 — profrod-site (sa-site reskinned):
  8. Copy the WORKING sa-site into profrod-site (it inherits the clean, engine-free base).
  9. Reskin: swap copy (brandGlobals text), color tokens, replace Mator with ProfRod (the character
     the site shows). profrod-site shows ProfRod, not Mator.
  10. Build + operator eye-verdict + commit + deploy to Vercel.
PHASE 3 — ducktyper stays engine: apps/web is now extracted; whether to DELETE apps/web from the
  monorepo is a SEPARATE ruling (do not delete source in this stream without operator ok — the sites
  are copies; removing the origin is a distinct act).

## 4. RISKS (named, priced)
- content-collections ../../ paths (§2A) — the silent build-breaker; fixed in step 2, verified at step 5.
- @sa/brand barrel dragging engine (§2B) — mitigated by carving FILES not the package; the grep at step 5
  (0 engine refs) is the gate that proves it.
- Vercel monorepo-vs-standalone: these are now standalone repos, so Vercel's default Vite preset applies;
  no monorepo root config needed. Confirm build command + output dir at deploy.
- The 242MB assets trap — copy only the 6 character files + their svgs, never the package (step 3).

## 5. WHAT THIS DOES NOT DO
- Does NOT build the tenancy/descriptor system (RULING-090: that's a future engine-product concern).
- Does NOT delete apps/web from the monorepo (Phase 3 — separate operator ok).
- Does NOT touch the engine (ducktyper) beyond reading apps/web as the copy source.

## CHANNEL AUDIT
All decisions/findings filed here: yes. The extraction surface is a FINDING (mapped, byte-grounded);
build claims become SHIPPED with the standalone-build check when the little Claude executes.
