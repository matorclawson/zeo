---
sow: arch-sep
project: ducktyper
rev: g
created: 2026-07-12
updated: 2026-07-12
supersedes: f                    # continues the chain; rev-f recorded the schema commit, this hands the conversion unit to a fresh Claude
schema_rev: 11
status: HANDOVER
lifecycle: HANDOVER
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-seam-2
branch: feat/seam-2-brand-token-data
last_host: riverar
last_head_sow_repo: 22a1a84                                   # sows local HEAD (rev-f, unpushed) -- DURABILITY TRIPWIRE
last_head_work_repo: sovereignagents-platform@e860e2d7        # schema commit -- LOCAL, push pending Master -- DURABILITY TRIPWIRE
issue_first: true
# No new ledger claims: this is a HANDOVER. The shipped claims are in rev-f (schema, e860e2d7)
# and the adapter chain (09d30210). This SOW's job is a lossless resume for ARCH-SEP-5.
---

# SEAM-2 — Conversion #2 HANDOVER to ARCH-SEP-5 · schema shipped, conversion-proper is yours

> Read this, then the chain (rev a..f), then boot. ARCH-SEP-4 shipped the schema-first commit and is
> handing off at a clean, verified boundary before the conversion unit (context length, §9). Nothing
> is forced green; nothing is half-done. Your first move is a READ, not a build — orient in the
> DECIDED STATE (this chain), not just the repo.

## 0. FIRST: durability tripwires (check before you build)
Both foundation commits are LOCAL, unpushed (push is Master's clearance, §4 — this is correct, not a
loss). Your first checks:
- `origin/feat/seam-2-brand-token-data` should contain `9d94078c` (adapter+docs, PUSHED) but NOT yet
  `e860e2d7` (schema, local). Verify: `git log --oneline -3` in the work worktree.
- sows `origin/main` should NOT yet contain `22a1a84` (rev-f, local). The a..f SOW chain rides the
  next sows batch push (live-range-read, flag foreign, never force — §SHARED-MAIN).
- If Master has since cleared+pushed, adjust; content-address, never trust position.

## 1. Where things are (verified, byte-grounded)
- **Adapter contract SHIPPED + PUSHED:** `sovereignagents-platform@09d30210` — `buildComicColors(d)`
  fail-closes on absent comic slice, resolves 8 comic refs. (docs `9d94078c` pushed.)
- **Schema-first commit SHIPPED (LOCAL `e860e2d7`):** `schema.ts` gained `RolesSchema` (optional
  `{foreground,primary,secondary,accent}`), comic `+= bubbleText`, `pillarAccents`/`slideTypeAccents`
  optional loose records, `checkRolesRefs`/`checkAccentMapRefs`. SA descriptor filled: `roles`
  (identity refs), `comic.bubbleText: foreground`, the accent maps (byte-preserving the former
  hardcoded `PILLAR_ACCENTS`/`SLIDE_TYPE_ACCENTS`), and `palette += primaryLight: "24 85% 72%"`.
  Gates green: `tsc` rc0 + `parseBrandDescriptor(SA)` superRefine GREEN (behavioral, not presence).
  Pure-additions diff (98/0). Recorded in rev-f.

## 2. The design you build under (Sparring SP-AS4-RULING-03 + Master M.1-M.8; banked in rev-d)
- **grain-follows-surface:** ROLE where consumption is diffuse (foreground/primary/secondary/accent),
  SITE where a slot is real+bounded+brand-controllable (only `bubbleText` this conversion), MAP for
  content-category->color (pillar/slide accents). All per-brand palette refs.
- **NO cross-brand inheritance (M.6, hard):** every brand fills every required key or fail-closes.
  There is no SA-default AIPE falls back to. This is the seam's core guarantee.
- **resolve-matrix = Part A2 (M.5/D.1): "resolves OR correctly fail-closes"** — for each consumed key
  x each brand, the adapter resolves it OR throws the correct fail-closed error for a brand that
  legitimately lacks that capability (AIPE has no comic slice -> buildComicColors fail-closes = PASS,
  not a gate failure). A throw from an UNDECLARED gap = FAIL. Static, no render.
- **byte-corrections (rev-f D):** `primaryLight`/`foregroundDim` are palette LITERALS not derivations
  (byte-identity forbids runtime lighten/dim). Only `white` (#fff) + gradients/alpha derive in-adapter.

## 3. THE CONVERSION UNIT (yours) — smallest-first, gated per Scoped-Verify-Gate-Rev2
1. **General adapter** in comic-primitives (mirror `buildComicColors`'s idiom): `buildBrandColors(d)`
   resolving `roles` (via colorOf on the role refs), `ground` roles, and the `pillarAccents`/
   `slideTypeAccents` maps (resolve each content-key's ref; the CONSUMER validates key completeness vs
   `episode-ir` PILLARS / `SlideTypeEnum` and fail-closes on unknown/missing — M.3). Derive only
   `white` + gradients/alpha in-adapter. Extend `buildComicColors` to emit `bubbleText`
   (`colorOf(d, c.bubbleText)`), and update its proof 8/8 -> 9/9.
2. **Part-A2 resolve-matrix** — a `tsx` proof that loads every brand descriptor (`select.ts`
   enumerates `content/definitions/brand/*.brand.yaml`) and asserts each consumed key resolves OR
   correctly fail-closes (D.1). This is the check that would have caught conv#1's latent AIPE `primary`
   throw. Bind it into the per-conversion gate between Part A and Part B.
3. **Swap comic-slides (8) then comic-primitives (13)** `@sa/brand/*` source imports onto the adapters:
   - `SpeechBubble.tsx` text (`colors.foreground` at 203/222/318/531 in `renderFormattedText`) ->
     `buildComicColors(d).bubbleText`.
   - `ComicCover` `PILLAR_ACCENTS` + `ComicFrame` `SLIDE_TYPE_ACCENTS` -> the descriptor maps via the
     adapter (delete the hardcoded maps' color-values; keep the content-key structure).
   - general `colors.foreground/primary/secondary/accent` -> `buildBrandColors(d).<role>`.
   - Each gated Parts A/A2/B/C (per-package source-grep for `@sa/brand[\"'/]` -> 0) + bundle-completes
     D-proxy (100%, no `@sa/brand/* not found`). Alias KEPT (R-alias-lifetime). One atomic commit per
     conversion; APPLY -> verify -> commit; never push without Master.
4. **Comic-cluster pixel D-verdict** — deferred until comic-episodes + comic-primitives +
   render-remotion all convert. SA pinned deltas (captionBg golden->cream) + AIPE fail-closed
   surface-aware. Gated behind the **E.7 comic-episodes retrofit** (Master chartered it separately:
   comic-episodes' `colorOf(d,"primary")` must resolve via roles before AIPE first renders comics; its
   acceptance check IS the resolve-matrix). Confirm E.7 landed before the D-verdict.

## 4. OPEN (not yours to invent)
- **D.2 (operator): does AIPE/Quackster render comics?** If YES -> AIPE needs a `comic` slice +
  `bubbleText` value + roles/map fills, which YOU author aesthetically from the operator's Quackster
  palette PNG (role-named pixel/game identity: `Primary #8B5CF6`, `Game *`/`Pixel *` sets, Press Start
  2P) — see rev-d §E / rev-e §D (operator delegated AIPE aesthetic fills to ARCH-SEP-4). If NO -> AIPE
  stays comic-fail-closed, owes no comic-package fills; the resolve-matrix passes it under D.1. Until
  ruled, AIPE is untouched and that is correct.
- **AIPE re-palette:** the on-disk `aipe-quackster.brand.yaml` is a self-documented DUMMY (alchemy +
  SA fonts) superseded by the real Quackster palette PNG. Adopting it is a re-palette (ground/formats/
  chrome refs reconcile). Operator's/brand-Claude's act; you gate via resolve-matrix. Never fabricate.
- **M.5 resolve-matrix homing** (lint mode vs bundle gate) — Master's; build it per D.1 semantics.

## 5. NOT yours (§7 circle of control)
- LLMaLS-HUD's `TweetSpotlight.tsx` Inter font bug — confirmed by recon, routed by Master to a
  separate FONT-INFRA unit (NOT the color seam). Do not touch it.
- `preview<->comic-episodes` TS2307; `@sa/atmospherics` STOP-gate (escalate before any atmospherics
  consumer); the alias-delete (final phase); the SEAM-deprecated `brand/pillarMaps.ts Pillar` duplicate
  (flag, don't fix); the naming/§5-ledger items with Master.

## 6. Delivery lessons banked this session (bank them — §2)
- **NO heredoc into the operator's iTerm** — a heredoc parse-harness this session ran from /tmp and
  false-greened on a `yaml` module-not-found (the pipe-to-head ate the exit code). Author files on your
  side, present for download, run via a tiny `cp` + invocation. Run tsx harnesses from the WORKTREE
  ROOT (deps resolve), not /tmp.
- **NO hand-reproduction of large files** — my first schema.ts rewrite silently stripped 20 blank
  lines (tsc-green but a dirty diff). Use anchored Python patch scripts (idempotent, fail-loud on
  anchor!=1). The `git diff` (0 deletions) is the corruption gate, not tsc.
- **Anchor every block** to `$WT` (the operator's shell drifts between worktrees); **flat commit
  messages** (no parens/arrows/`!`); **rc via `$?` not through a pipe**; **content-address git facts**,
  never position.

## 7. Resume pointer
Work worktree `sovereignagents-seam-2` @ `e860e2d7` (LOCAL). Next action: build the general adapter +
resolve-matrix (§3.1-2), then the import swaps (§3.3). Gate: `SEAM-2-Scoped-Verify-Gate-Rev2.md`.
Design: rev-d (paired ruling) + rev-f (schema shipped). Alias: `SEAM-2-Alias-Lifetime-Finding-Rev1.md`.
Boundary: `docs/BRAND-ENGINE-BOUNDARY.md` §3.6/§3.7. Blocks this session: AS4-BOOT-01 ..
AS4-SCHEMA-SOW-FILE-28. Master hears from you ONLY through a SOW, never chat.

## 8. Changelog
- **rev g — 2026-07-12:** HANDOVER to ARCH-SEP-5 at the schema-shipped boundary. Foundation verified
  (adapter `09d30210` pushed; schema `e860e2d7` local). Design ruled (M.1-M.8, D.1; D.2 operator-
  pending). Conversion unit fully specified (general adapter + resolve-matrix + 21 import swaps, gated
  per Scoped-Verify-Gate-Rev2, pixel verdict deferred behind E.7). Open items + circle-of-control +
  delivery lessons banked. Clean context boundary; no forced green, no half-work. Supersedes rev-f.
