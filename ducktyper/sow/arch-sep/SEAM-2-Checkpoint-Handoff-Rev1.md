# SEAM-2 — Checkpoint Handoff, Rev1  (SOW / resume-from-here state for Master)
**Created:** 2026-07-09 · **Last-updated:** 2026-07-09 · **Status:** `SUPERSEDED-BY SEAM-2-Checkpoint-Handoff-Rev2.md`
**Stream:** SEAM-2 (verdict-repair: remove `@sa/brand` token imports from the
engine, read tokens as descriptor data, document the boundary).
**Worktree:** `sovereignagents-seam-2` · branch `feat/seam-2-brand-token-data` ·
base `86ceb474` · **HEAD `b9209cf0`** (declare-first commit).
**Why this exists:** §9 context-health checkpoint before the conversion phase (the
largest remaining chunk). A fresh SEAM-2 session resumes from this note + the
boundary doc + the SOW chain, with zero chat-history dependency.

---

## 1. DoD (five conditions — NOT just the grep)
1. Acceptance grep (§0.1 of the boundary doc, quoted `--include`) → **0** across the
   six engine packages.
2. `docs/BRAND-ENGINE-BOUNDARY.md` ledger complete — every case classified, all
   six packages converted (weighted DoD component, equal to the grep).
3. Each conversion render-verified: **SA byte-identical** AND **AIPE second brand
   on screen** (operator eyes).
4. Record corrected: `BRAND-SEAM.md` extended, a genuine partial→complete Delta.
5. Physical split chartered against the boundary doc's repo-assignment view.

## 2. The count (byte-reconciled — the number that matters)
Raw acceptance grep = **68** = **63 functional token imports (N, convert)** + 1
esbuild alias (`build-bundle.ts:33`, rewire w/ injection) + 2 dead (`tokens.dead/`,
delete — bytes-verified nothing imports it) + 2 comment refs (scrub). **All 68 must
clear for grep = 0.** Per-package functional counts: office-hours-scenes 23 ·
comic-primitives 13 · image 11 · comic-slides 8 · render-remotion 7 (2 are dead
deletes) · comic-episodes 3.

## 3. DONE and verified (with HOW)
- **Worktree provisioned**, §10 ritual steps 1–5, `make verify-full` **green twice**
  (baseline + post-declare), marker-grep 0 across 2081-line log. Rev-6 §10-step-5
  type-starvation condition did NOT trigger (would have flooded `no-unsafe-*`) — so
  `verify-full`'s chain covers the type-producers here.
- **Leak inventory** filed (`SEAM-2-Leak-Inventory-Rev1.md`, `ACTIVE`).
- **Boundary doc placed** at `docs/BRAND-ENGINE-BOUNDARY.md` — **r2**,
  sha `364ccaaff6b4a228f877881d39e02eef24717716`, 240 lines, **untracked (`??`),
  uncommitted.** Carries: the test, value-vs-mechanism principle, classified cases
  (R1 designTokens · R2 pillarMaps split · FORK-COLORS+tokens.dead · §3.5
  build-bundle alias · §3.4 atmospherics STOP), repo-assignment view, completeness
  ledger, dated changelog. Its SOW: `SEAM-2-Boundary-Doc-Skeleton-Rev2.md`.
- **Declare-first committed `b9209cf0`** — `@sa/brand` declared in the 5 undeclared
  packages (render-remotion, image, comic-slides, comic-episodes, comic-primitives);
  6 files / 10 insertions; verify-full held green.
- **§13 header backfill** done on the 6 SEAM-2/ARCH-SEP SOWs (charter untouched —
  not ours). Content byte-identical below headers.
- **Master rulings recorded:** R1 (brand-vs-derived, classification reported per
  role, ambiguous escalates) · R2 (pillarMaps → `pillars` descriptor slice; resolver
  + atmospherics mapping stay engine) · R3 (rename `@sa/brand-descriptor` deferred to
  a follow-up stream) · injection lean (`--brand`-resolved-descriptor-on-entry over
  per-path virtual modules).

## 4. Uncommitted / pending state (so nothing is lost)
- **Code repo (seam-2 worktree):** `docs/BRAND-ENGINE-BOUNDARY.md` untracked — rides
  its own commit or the first conversion commit (kept out of `b9209cf0` deliberately
  for a clean leak-fix diff).
- **Sows repo:** uncommitted — 5 header-stamped SOWs + `ARCH-SEP-Decision-Doc-Rev2`,
  `SEAM-2-Boundary-Doc-Skeleton-Rev2`, `SEAM-2-Descriptor-Extension-Proposal-Rev1`,
  and this handoff. Operator commits the sows repo at convenience; does not gate code.
- **Nothing pushed.** Merges are Master's on clearance (§4).

## 5. NEXT ACTION (exact — a fresh session starts here)
**Injection recon → design memo → Master ruling (design-first gate; no consumer
converts until ruled).** The load-bearing implementation question: how the active
brand's descriptor reaches the render paths (comic/cover/scene), which are invoked
via make targets + esbuild/Playwright, unlike HUD's Remotion virtual module.
- **The answer's shape is already in the bytes:** `image/src/renderer/build-bundle.ts`
  is an esbuild bundler with an **alias map** (`@sa/brand` → `resolve(REPO_ROOT,
  "packages/brand/src")`, line 33; `REPO_ROOT = resolve(ROOT, "../..")`, line 16).
  This is (a) the injection plug-in point for the `--brand`-resolved descriptor, and
  (b) a **live §1b `REPO_ROOT` render-path fragility instance** — the two converge on
  one file, as ARCH-SEP predicted.
- **First block for the resuming session:** read-only recon of the render-invocation
  path around `build-bundle.ts` (and the office-hours-scenes / comic render entries),
  then write the injection design memo for Master's ruling.

## 6. Conversion phase (after the injection ruling)
One package per commit, each **atomic**: convert imports → add/extend its colocated
descriptor adapter (emit `designTokens`-shape from the active descriptor) → boundary-
doc entry + changelog + SOW mirror-note (same block) → render-verify. Suggested order
(smallest/lowest-risk first): comic-episodes (3) → comic-slides (8) → comic-primitives
(13) → render-remotion (7, incl. tokens.dead delete + adapters.tsx unread tokens) →
office-hours-scenes (23) → image (11, incl. pillarMaps `pillars` slice + the
build-bundle alias/injection). **FORK-COLORS consumers render eye-judged, not
byte-identical** (values differ: foregroundDim 65 vs 55, navy 220 vs 224 — a
legitimate change, called out per render).

## 7. OPEN — Master rulings still needed
- **`@sa/atmospherics`** (boundary doc §3.4): STOP-for-Master, unclassified. The
  precedent-setting ambiguous case; the resuming session escalates before converting
  any consumer whose classification depends on it. (Operator's steer: the *only*
  clean border is physical separation; the boundary doc is the spec that split draws
  along, where a mislaid module becomes a compiler error a scouting Claude sees.)
- **Injection design approach** — memo pending (§5); Master rules against the bytes.
- **§4 record-correction divergence** (already reported, awaiting acknowledgment):
  `BRAND-SEAM.md` does NOT overclaim — it's the leak cautionary tale and files the
  converted surface as "Remaining surface (recorded, not owed)." Correction = extend
  (mark now-owed-and-closed), not retract. KaTeX Delta / CENSUS / V1_COMPARISON are
  NOT brand targets.

## 8. Changelog
- **Rev1 — 2026-07-09:** checkpoint created at HEAD `b9209cf0` before the conversion
  phase. All work through declare-first + governance/hygiene committed or filed;
  injection recon is the next action.
