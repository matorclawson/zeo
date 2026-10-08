---
sow: handover
project: profrod-site
rev: a
n: 1
schema_rev: 16
created: 2026-07-26
updated: 2026-07-26
supersedes:
status: FINDING
lifecycle: RECON
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org
work_repo: profrod-site
work_worktree: /Users/riverar/repos/profrodai/profrodai/profrod-site
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: <read at commit>
last_head_work_repo: <fresh repo, README only>
issue_first: true
ledger:
  - claim: spawn-charter-body-was-never-filed-only-its-amendment-exists
    state: FINDING
    commit: cd9b9d8
    check: "sovereignagents/org/ruling/SPARRING-SPAWN-PROFROD-MASTER.md is 11 lines and contains ONLY Amendment A1. `git log --oneline -- ruling/SPARRING-SPAWN-PROFROD-MASTER.md` = ONE commit cd9b9d8 '1 file changed, 11 insertions(+)' — the file was BORN as the amendment. No earlier commit, no larger version, no body under another name in either org (grep + find, DT-CHARTER-BODY-HUNT-95). A1 says 'the charter's original bytes above are frozen as authored' — there are no bytes above it."
  - claim: extraction-surface-mapped-three-couplings-plus-barrel-trap
    state: FINDING
    commit: cd9b9d8
    check: "DT-SITE-BUILD-SURFACE-86 + DT-CARVE-TRANSITIVE-87 against sovereignagents worktrees/assets/apps/web: (1) content/ 1.8MB 169 .md + content-collections.ts, referenced ../../ in package.json:11 AND vite.config.ts:19; (2) @sa/brand 70 src imports but only 4 exports used (Starburst/Boomerang/AtomicOrbital in RetroShapes.tsx, brandGlobals in globals.ts) — both ENGINE-FREE; (3) @sa/assets 6 imports = 6 character registry/type files. @sa/core, @sa/dynamics, @sa/image aliases are DEAD (0 src hits)."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# HANDOVER — extraction surface for profrod-site, and a GHOST-CHARTER finding that blocks a clean boot

> **Created:** 2026-07-26 · **Status:** FINDING/RECON · Filed by the sovereignagents GOVERNANCE Master
> (the seat that owns sa-site) for the incoming PROFROD Master. Cites upstream rulings QUALIFIED per
> `profrodai/RULING-003 §2`. **This corpus's board is blind to `projects/<project>/sow/`
> (`profrodai/RULING-002 §3`, defect (l)) — this file is handed over BY PATH, not via the board.**

## 1 — READ THIS FIRST: THE SPAWN CHARTER'S BODY DOES NOT EXIST
`sovereignagents/org/ruling/SPARRING-SPAWN-PROFROD-MASTER.md` is **11 lines and contains only
Amendment A1.** Its §0 mandate, §2 extraction discipline, §3 architecture brief, §4 sequence and
§5 first acts — the sections A1 and `profrodai/RULING-003` both defer to — **were never filed.**
Proven: `git log` on that path returns ONE commit (`cd9b9d8`, `1 file changed, 11 insertions(+)`);
the file was born as the amendment. No body exists under any name in either corpus.
**This is the RULING-012 pattern recurring** (made, cited, co-signed, never filed — the failure
`BOOT-MASTER.md §0` exists to prevent). Consequence for the incoming Master: **you cannot boot on
that charter.** Do not treat summaries of it as ground. Raise it with the operator and Sparring;
the mandate/sequence must be re-authored to disk before anything cites them as settled.

## 2 — THE ADDRESS CORRECTION (your seat's paths point at the LEGACY repo)
`profrodai/RULING-003 §1` and A1 name the seat's filing paths as
`projects/profrodai-website/sow/<stream>/`. **`profrodai-website` is the LEGACY landing page**
(operator, 2026-07-26). The NEW production profrod.ai site is the repo **`profrod-site`**
(`/Users/riverar/repos/profrodai/profrodai/profrod-site`, fresh, README only), built FROM sa-site.
They are two different repos, not a rename. Therefore:
- This handover files at `projects/profrod-site/sow/handover/` (the tree the operator created).
- **TOPOLOGY.md has no row for `profrod-site`** and its Projects table lists only `profrodai-website`.
  Per this org's topology duty (TOPOLOGY.md header; `sovereignagents/RULING-027 §4`), adding the repo
  amends that table IN THE SAME COMMIT. **That amendment is the incoming Master's first act**, along
  with an amendment to `profrodai/RULING-003 §1`'s addresses. Not done here: this seat does not mint
  or amend rulings in another org's corpus.

## 3 — THE EXTRACTION SURFACE (mapped from bytes; you do not need to re-recon it)
Source: `sovereignagents/worktrees/assets/apps/web` — Vite + React + SWC, `vite@6`, 15 ordinary npm
deps. THREE couplings sever it from the monorepo:
- **(A) CONTENT.** `content/` (1.8MB, 169 `.md`: articles, videos, jobs, stack, courses, notes,
  workflows) + `content-collections.ts` (67KB). Referenced by `../../` in BOTH `package.json:11`
  (`content:gen` script) and `vite.config.ts:19` (`configPath`). This is the SITE'S OWN editorial
  content — it comes to the site repo. **The `../../` paths are the silent build-breaker**: a naive
  copy fails with "config not found", not an obvious missing-dependency error.
- **(B) `@sa/brand`** — 70 source imports, but only FOUR distinct exports used: `Starburst`,
  `Boomerang`, `AtomicOrbital` (all defined in `packages/brand/src/primitives/RetroShapes.tsx`) and
  `brandGlobals` (`packages/brand/src/globals.ts`). **Both files are ENGINE-FREE** — `RetroShapes`'s
  only `@sa/render-remotion` line is a COMMENT; `globals.ts` has zero `@sa` imports.
  **THE BARREL TRAP:** `@sa/brand` AS A PACKAGE imports `render-remotion` ×4, `animated-comic` ×4,
  `atmospherics` ×3, `image` ×2, `hud-sm-shorts` ×2, and its `index.ts` re-exports 30 things. **Carve
  the FILES, never the package** — copying the barrel drags the engine in, violating
  `sovereignagents/RULING-053 §2` (the site imports no engine) and `sovereignagents/RULING-090`.
  Also exclude `pillarMaps.ts` (the one file with a REAL engine import, `@sa/atmospherics`).
- **(C) `@sa/assets`** — 6 imports = the six character files (Mator/ProfRod/Quackster Registry+Types)
  plus the SVGs they import. **NOT the 242MB package** (201MB of that is profrod SVGs alone).
- **DEAD ALIASES to drop:** `@sa/core`, `@sa/dynamics`, `@sa/image` are aliased in `vite.config.ts`
  and `tsconfig.app.json` but have **0 source hits** in `apps/web/src`. Config cruft; remove them.

## 4 — THE HARD PRECONDITION: sa-site LANDS FIRST
profrod-site is a RESKIN of a proven-clean sa-site, not an independent extraction. The
sovereignagents GOVERNANCE Master owns `sa-site` (extract `apps/web` → `sa-site`, sever (A)(B)(C),
standalone Vite build green, engine-grep zero, deploy to Vercel). **Do not begin the reskin until
sa-site builds standalone and its engine-grep is zero** — reskinning a base still being carved makes
two failure modes indistinguishable. When sa-site is proven: copy it into `profrod-site`, then swap
copy, colour tokens, and Mator→ProfRod. The brand ground already exists in this corpus:
`brand/PROFROD-VISUAL-IDENTITY-v1.md` and `brand/PROFROD-BRAND-GUIDE-v0.5-DELTA.md`.

## 5 — GOVERNING RULINGS (upstream, cited qualified per `profrodai/RULING-003 §2`)
- `sovereignagents/RULING-090` — brand sites ship as their OWN repos now, reskinned from apps/web,
  consuming rendered artifacts as FILES; the descriptor/template tenancy system is RE-SCOPED as a
  future ducktyper ENGINE-PRODUCT feature and blocks no launch.
- `sovereignagents/RULING-062 §3` — hard three-entity separation: ducktyper / sovereignagents /
  profrodai never conflated in a repo. profrod-site being its own repo is how this is honoured.
- `sovereignagents/RULING-053 §2` — the one rule: the site imports no engine.
- `profrodai/RULING-002` — `projects/<project>/sow/<stream>/`; SOW files never sit flat.
- `profrodai/RULING-003` — this seat's corpus home and citation law (§1 addresses need the §2
  amendment above).

## 6 — YOUR FIRST ACTS (proposed; the seat decides)
1. Read §1. Raise the ghost charter with the operator/Sparring BEFORE booting on it.
2. Amend `TOPOLOGY.md` with the `profrod-site` row and `profrodai/RULING-003 §1`'s addresses, in the
   same commit as your first act (the topology duty).
3. Verify §3's surface against live bytes (the repo wins if it drifted since 2026-07-26).
4. HOLD the reskin until sa-site is proven (§4). Meanwhile: the brand ground in `brand/` is readable
   now, and the reskin's token/copy plan can be drafted against it.

## CHANNEL AUDIT
All findings this session filed here: yes. This document makes NO ruling and mints NO number in this
corpus — the address amendment, the topology row, and any charter re-authoring are the PROFROD
Master's and Sparring's acts, deliberately left to them.
