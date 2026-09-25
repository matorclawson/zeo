---
sow: zbs
n: 23
rev: 1
created: 2026-09-25
updated: 2026-09-25
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: FINDING
lifecycle: RECON
title: "Charter rev 3 §5 item 10, the astro recon: no 5.x fix exists; the studio uses none of the features behind the critical and high advisories; the upgrade to 7.2.8+ crosses Zod 4 (one confirmed break) and needs one new package"
requested_by: "elders, ZBS charter rev 3 §5 item 10 (#735 comment 5832233359)"
authority: "ZBS charter rev 3, #735 comment 5832233359, fetched body sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private; read only
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs
branch: none (read-only recon)
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-23/
last_host: Mac-mini
last_head_sow_repo: a255ff4a
last_head_work_repo: 5fce90a9c916af10463bf1fb890eaae710da0e4e
issue_first: true
next_three_acts: ["the elders rule on the recon; ZBS changes no dependency before that", "if they rule for the upgrade: first put oxc-transform-react's registry facts to the elders (§3.3); then one PR away from any class window, gated plus a full frame review", "owed item 13 waits for the next PR touching Equation.tsx"]
ledger:
  - claim: astro recon (a) backports, (b) exposure, (c) breaking changes against this repo
    state: FINDING
    commit: this commit
    check: "readback-01: GitHub advisory API for all 13 advisories; grep counts over src/ at studio main 5fce90a; the v6 and v7 upgrade guides read at withastro/docs (v7 last changed 4d90d25); a Zod 3 vs Zod 4 run proving the enum-keyed record break"
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `FINDING` · **Lifecycle:** RECON · All times UTC

# ZBS-SOW-23: the astro recon

**Scope.** Read-only. Nothing was installed and no dependency changed. The astro 6.4.8 and 7.3.5 package tarballs were downloaded to scratch and read, not installed. Every fact is in readback-01.

## (a) Is there a 5.x fix?

**No.** Every astro advisory has a single vulnerable range that covers all of 5.x, and the studio runs 5.18.2, the last 5.x release.

- **The latest 6.x, 6.4.8,** fixes 5 of the 10 astro advisories.
- **All 10 need 7.2.8 or later:**
  - the critical AVIF one is first patched in 7.2.8;
  - the base-path one in 7.2.4;
  - the View Transitions one in 7.1.0.
- **`sharp`** is fixed in 0.35.4. The tree has 0.34.5, under astro.
- **`esbuild`'s advisory** covers 0.27.3 to 0.28.0. The tree has 0.27.7 under astro.

## (b) Does the studio use the affected features?

The studio is `output: 'static'` (`astro.config.mjs:7`) and has 9 `.astro` files. Its content is written in this repo. `make today` serves it on the LAN.

| Advisory | Severity | Needs | In the studio |
|---|---|---|---|
| GHSA-26w7 · remote code execution through AVIF image optimization | critical | Astro's image optimization | **Not used:** 0 uses of `astro:assets`, `getImage`, `<Image>` or `<Picture>`; 0 `.avif` files |
| GHSA-2pvr · host-header SSRF in the prerendered error-page fetch | high | on-demand rendering and an error page | **Not applicable:** static output, and no 404 or 500 page |
| GHSA-8hv8 · XSS via an unescaped slot name | high | named slots | **Not used:** 0 |
| GHSA-j687 · XSS in `define:vars` | moderate | `define:vars` carrying hostile text | **1 use:** `src/pages/visual-lab/index.astro:14`, whose values are job strings written in `examples.ts`. The dev visual lab only |
| GHSA-jrpj, GHSA-f48w · spread attribute names | moderate | spreads in `.astro` templates | **Not used:** 0 in `.astro`. The 7 files with spreads are React or TypeScript |
| GHSA-4g3v, GHSA-7pw4 · View Transitions and `transition:*` | moderate, low | those features | **Not used:** 0 |
| GHSA-376h · base-path authorization bypass | moderate | a configured `base` | **Not used:** no `base` |
| GHSA-xr5h · server islands | low | `server:defer` | **Not used:** 0 |
| `sharp` (2 advisories) | high | image processing | **Not used:** it is only astro's image service |
| `esbuild` | low | the dev server on Windows | **Not applicable:** the host is macOS |

**Reading.** None of the critical or high findings is reachable through the studio's current code. The one used feature, `define:vars`, carries repo-written text on a dev page. **This holds only while that stays true.**

- Adding Astro image optimization would make the critical one reachable.
- Serving content that someone else writes would make the XSS class matter.

## (c) Breaking changes against this repo (5 → 6 → 7)

**Must change:**

1. **Zod 4.** Astro 6's `astro/zod` is Zod 4. Five files import it (`src/{book-series/schema,editorial/schema,editorial/lint,editorial/market,visuals/schema}.ts`), and `src/content.config.ts` uses `z` from `astro:content`.
   - **Confirmed break.** An enum-keyed `z.record` is exhaustive in Zod 4. A run shows `{profrodai:'x'}` passes under Zod 3 and fails under Zod 4 ("rasahq … expected string, received undefined"). `src/content.config.ts:23` (`videoIds`) and `:25` (`playlist`) would reject one-channel maps. **Fix:** `z.partialRecord`.
   - **Present but, per the guide, still supported:** 67 `.strict()`, 3 `superRefine`, 3 `addIssue({ code: 'custom', message })` and 49 `.default(`, none with a transform found by grep. Each is to be proven by `make check` after the upgrade, not assumed.
   - **Deprecated in 6:** `z` from `astro:content` (`src/content.config.ts:1`). Import it from `astro/zod` instead.
2. **`@astrojs/react` 4 to 7.** Version 7.0.0 adds a peer dependency, **`oxc-transform-react`**, which is **not in the lockfile** (0 entries). Under §3.3 it goes to the elders with its registry facts before any install.

**Must be checked by rendering, not by grep:**

- **Astro 7's Rust compiler, and whitespace defaulting to `compressHTML: 'jsx'`.** Either can change text spacing in the 9 `.astro` files.
- **Vite 7.** The config proxies `/api` and `/events`.

The full frame review (`scripts/review-simulations.mjs` plus every cue) is the check.

**Not affected:**

| Change | Why |
|---|---|
| Legacy content collections removed | The studio already uses `glob` loaders (`src/content.config.ts:9,42,120,135`) |
| `Astro.glob` removed | not used |
| `<ViewTransitions />` removed | not used |
| CommonJS config | the config is `astro.config.mjs` |
| `import.meta.env` inlining | not used |
| Numeric `getStaticPaths` params | none |
| Script and style order | one file, one of each |
| v7's new Markdown processor | slide Markdown is parsed by `src/lib/manifest.ts:24` from `entry.body`, not by Astro's renderer |
| Reserved `src/fetch.ts` | it does not exist |
| Node 22.12 or later | `engines` asks for 22.13; the host runs 24.19 |

## Asked of the elders

**Whether and when to upgrade.** ZBS's reading:

- the exposure today is low;
- the upgrade is one PR, with one confirmed code change (`partialRecord`), one import move, one new package for the elders, and a full frame review;
- it belongs in a week with no class.

**What ZBS does meanwhile.** Nothing. The next step, if the elders rule for the upgrade, is `oxc-transform-react`'s registry facts.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
