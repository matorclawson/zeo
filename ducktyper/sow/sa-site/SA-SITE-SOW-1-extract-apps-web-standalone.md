---
sow: sa-site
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
work_repo: sa-site
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sa-site
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: 1c8fc51
last_head_work_repo: <fresh repo, README only — read at first commit>
issue_first: true
ledger:
  - claim: sa-site-is-the-precondition-for-profrod-site
    state: FINDING
    commit: 1c8fc51
    check: "profrod-site is a RESKIN of a proven-clean sa-site (RULING-090 §4; handover filed profrodai/org@5415950 §4). Reskinning a base still being carved makes extraction-failure and reskin-failure indistinguishable. So sa-site lands FIRST: standalone build green + engine-grep zero, THEN the reskin begins."
---

# SA-SITE SOW-1 — extract apps/web to a standalone sa-site repo (Phase 1)

> **Created:** 2026-07-26 · **Status:** DESIGN, cleared to build by `RULING-090 §4`. Owner: the
> sovereignagents GOVERNANCE Master (this seat). The extraction surface is mapped in
> `ducktyper/sow/profrod-site/PROFROD-SITE-SOW-1-charter-extract-and-reskin.md §2` — cited, not
> restated. This SOW records EXECUTION of Phase 1 only.

## 1 — SCOPE
Extract `worktrees/assets/apps/web` (Vite+React+SWC) into `/Users/riverar/repos/profrodai/sovereignagents/sa-site`
(fresh repo, README only, on main), severing the three monorepo couplings, until it builds and runs
standalone with ZERO engine dependencies, then deploy to Vercel.

## 2 — THE THREE SEVERANCES (surface mapped at DT-SITE-BUILD-SURFACE-86 / DT-CARVE-TRANSITIVE-87)
(A) CONTENT — copy `content/` (1.8MB, 169 .md) + `content-collections.ts`; fix the `../../` refs in
    `package.json` (`content:gen`) and `vite.config.ts:19` (`configPath`) to local paths.
(B) BRAND CARVE — copy `RetroShapes.tsx` (Starburst/Boomerang/AtomicOrbital) + `globals.ts`
    (brandGlobals) + their engine-free token deps. NEVER `@sa/brand/index.ts` (barrel re-exports
    engine-coupled modules) and NEVER `pillarMaps.ts` (real `@sa/atmospherics` import). Repoint the
    `@sa/brand` alias at the local copy.
(C) ASSET CARVE — copy the 6 character files (Mator/ProfRod/Quackster Registry+Types) + the SVGs they
    import. NOT the 242MB package. Repoint the `@sa/assets` alias.
DROP dead aliases `@sa/core`, `@sa/dynamics`, `@sa/image` (0 source hits) from `vite.config.ts` and
`tsconfig.app.json`. Remove the `"@sa/brand": "0.0.0"` workspace dep.

## 3 — THE GATE (what makes this SHIPPED, not asserted)
1. `npm install && npm run build` GREEN in sa-site, standalone.
2. `grep -rn "@sa/render-remotion\|@sa/animated-comic\|@sa/atmospherics\|@sa/hud-sm-shorts" sa-site/src`
   → **0 hits**. This is the RULING-053 §2 / RULING-090 compliance check, mechanical.
3. `npm run dev` → operator eye-verdict: the SA site renders correctly in a browser.
4. Deployed to Vercel (Vite preset; build `npm run build`, output `dist/`), live URL reachable.

## 4 — WHAT THIS DOES NOT DO
Does NOT delete `apps/web` from the monorepo (a separate act needing operator ok — the site here is a
COPY; removing the origin is its own decision). Does NOT touch the engine. Does NOT begin the
profrod-site reskin (that is the PROFROD Master's, gated on this SOW's §3 gate).

## 5 — RESUME POINTER
Execution is block-by-block with the operator relaying. Next act: copy `apps/web` into sa-site and
take an honest inventory of what came with it (before severing anything).

## CHANNEL AUDIT
All decisions/findings this session filed in this chain: yes.
