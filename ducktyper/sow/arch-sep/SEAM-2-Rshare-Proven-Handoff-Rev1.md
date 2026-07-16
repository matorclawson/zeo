# SEAM-2 — R-share Proven + Device Handoff, Rev1  (SOW / STOP-report to Master + resume surface)
**Created:** 2026-07-09 · **Last-updated:** 2026-07-09 · **Status:** `ACTIVE`
**Stream:** SEAM-2 · **Branch:** `feat/seam-2-brand-token-data` · **origin HEAD: `78e2d2f3`** (pushed).
**Base:** `86ceb474` (unmoved; convert-on-stable-base per R-base ruling).
**Purpose:** (1) the STOP-report Master's R-share ruling required — R-share is render-proven
green, conversion #1 is cleared; (2) the resume surface for the `rodrivera` device (work
moves there; `riverar` stops — one active location).

---

## 1. R-share: RENDER-PROVEN GREEN (the ruling's arbiter delivered)
Master ruled (a): proceed on the lean, proven by render. The config-load render proof — the
arbiter for the one risk lint/typecheck cannot catch (the loader following `brand.config.mjs`
→ `@sa/brand-descriptor/select` `.ts` at config-load) — **passed under both brands:**
- `--brand=sovereign-agents` → **`🎨 brand → sovereign-agents (…/sovereign-agents.brand.yaml)`** printed; still rendered (`✅ 1 still complete`, `2026-07-04_9x16_poster.png`), rc=0.
- `--brand=aipe-quackster` → **`🎨 brand → aipe-quackster (…/aipe-quackster.brand.yaml)`** printed; still rendered, rc=0.
- **No `Cannot find module` / `ERR_MODULE_NOT_FOUND`.** The lean held: the Remotion config
  loader DOES follow the moved specifier into the `.ts` subpath. Option (b) `.mjs` shim NOT
  needed. The AIPE second-brand render is banked (conversion #1 needs it anyway).

**Static verify (also green):** descriptor pkg typecheck + lint rc=0; HUD isolated lint still
**0 no-unsafe** (vs captured baseline — the F-a collision-zone edit added no red); R5
one-read-site preserved (the single `= process.env.SA_ACTIVE_BRAND` read relocated to
`select.ts:65`, zero reads in `brand.config.mjs`, CLI writes unchanged).

**Committed `78e2d2f3`:** `refactor(seam-2): share resolveActiveBrand via
@sa/brand-descriptor/select (R-share, render-proven both brands)` — 3 files (new node-side
`select.ts`, `package.json` `./select` export, `brand.config.mjs` thin re-export). Verbatim
lift: logic unchanged, only home + import indirection. §1b cwd fragility carried as-is (noted,
not de-fragiled — out of scope).

## 2. Commit ladder on origin (pushed, durable)
- `78e2d2f3` — R-share (this report's subject). **← origin HEAD**
- `ceb664b0` — boundary doc r3, tracked (living arbiter; untracked-work trap closed).
- `b9209cf0` — declare-first (`@sa/brand` declared where imported).
- `86ceb474` — base (origin/main at checkpoint; NOT rebased — converge at merge on Master).

## 3. CLEARED: conversion #1 is the next action
R-share was the one careful edit in the F-a collision zone; it's proven and committed. The
selection layer is now shared and loader-verified. **Conversion #1 = comic-episodes (3
imports)**, smallest-first, against the ratified scoped-verify gate
(`SEAM-2-Scoped-Verify-Gate-Rev1.md`): build+typecheck, isolated lint (F-a caution),
acceptance grep → 0 for the package, render-verify (SA byte-identical / AIPE second-brand).

## 4. RESUME SURFACE (for the `rodrivera` device — read this first)
**Boot before any work (§0/§1 — assume nothing about the other device):**
1. `cd` to the seam-2 worktree on `rodrivera` (or provision it from origin if absent —
   `git worktree add` off `feat/seam-2-brand-token-data`).
2. **Pull + verify HEAD == `78e2d2f3`** and parent chain intact (`78e2d2f3` → `ceb664b0` →
   `b9209cf0` → `86ceb474`). If origin moved, reconcile before working.
3. Confirm the worktree is provisioned/green on `rodrivera` — note this device already had
   `SA_MEDIA_ROOT`/fonts/producers set in the prior session, so it may already be green;
   VERIFY, don't assume. The scoped gate (not whole `verify-full`) is the SEAM-2 green per
   Master's scoped-green ruling (`@sa/school` OAuth-secret + ffmpeg gaps are out-of-scope
   fresh-device infra, tracked on the Wave-1 provisioning queue).
4. Then: **conversion #1 (comic-episodes)** per §3.

**Standing STOP-gates (do NOT convert past these without Master):**
- `@sa/atmospherics` — recon + candidate split-line to Master, NO conversion, before any
  atmospherics-dependent consumer. Master's prior (falsifiable): selection=brand,
  engine=engine (pillarMaps-shaped).
- Any schema ripple into HUD's colocated `brand/*` contract as a WRITE → STOP, tell Master
  (F-a collision — HUD's brand render logic is the reference model, not a conversion target).

## 5. Standing ledger (from the boundary doc §5 — the DoD count)
68 acceptance-grep hits = 63 functional imports (N, convert) + 1 esbuild alias
(`build-bundle.ts:33`, rewire w/ injection at `image`) + 2 dead (`tokens.dead/`, delete —
bytes-verified) + 2 comment (scrub, non-echoing per the negative-grep rule). Per-package:
office-hours-scenes 23 · comic-primitives 13 · image 11 · comic-slides 8 · render-remotion 7
(2 dead) · comic-episodes 3. **Injection design (ratified):** shared `resolveActiveBrand`
(now done) + one `virtual-active-brand.brand.yaml` specifier contract, injected per-loader
(webpack blocks transplanted from HUD; esbuild alias for cover). All four non-HUD paths
unwired — each conversion wires its path (inject) then converts its imports, atomic, one
commit per package.

## 6. Changelog
- **Rev1 — 2026-07-09:** R-share render-proven green under both brands (loader follows the
  moved `.ts` specifier — lean held, no shim needed); committed `78e2d2f3`, pushed. STOP-report
  to Master delivered; conversion #1 (comic-episodes) cleared. Doubles as `rodrivera`-device
  resume surface. Work moves to `rodrivera`; `riverar` stops (one active location).
