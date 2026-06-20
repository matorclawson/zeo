# SOW — Phase BR — Rev AK · RECON DONE: the head position is NOT cheaply derivable from the asset (sprites are fully-opaque rasters) → DECLARE a per-character head-anchor is the robust path; scope ruling requested

**Owner:** Phase FX (BR track) · **Worktree:** `~/repos/profrodai/sovereignagents/sovereignagents-br/`
**Branch:** `feat/br-bubble-redesign` (permanent isolated worktree — cannot flip) · **Supersedes:** Rev AJ (immutable).
**Status:** RECON COMPLETE + scope ruling requested. Master ruled (Rev AJ): disposition (2) — HOLD, build the
head-anchor properly, never commit the brittle `HEAD_FRACTION` fraction; and CONDITIONED the build on a recon —
"where does the sprite's head actually sit in its box: derivable from existing draw metrics, or per-sprite
declared? Measure, don't assume." **FX did the recon. The measured answer: the head is NOT cheaply derivable
from the asset** — the character sprites are fully-opaque rasters (a figure baked on a solid background, zero
transparency), with no head metadata anywhere, so an automatic alpha/derive approach has no signal to read and a
color-scan would be brittle in a new disguise. **This flips FX's earlier lean: DECLARE a per-character
head-anchor (one number per character, measured once, written into character metadata like `voice.yaml` declares
voice) is now the ROBUST path, not the fallback.** FX requests master rule the scope on this measured evidence.
The tree is CLEAN (the brittle fraction was reverted per the AJ ruling); the 918 placement fixture is kept as the
verification harness. Nothing built since AJ — recon-first, as ruled.

---

## 0. CONTEXT FOR A COLD READ (self-contained)
Phase BR redesigns the comic speech-bubble system on the `sovereignagents` platform (isolated worktree
`sovereignagents-br`, branch `feat/br-bubble-redesign`; SOWs live in the separate `sovereignagents-sows` repo).
THE RENDER (the actual rendered PNG stills) is the only aesthetic verdict — a green sandbox/typecheck/lint can
sit atop a render that fails. The program's bar: **~70% of Kurzgesagt quality at DAILY output cadence**, which
means placement must be correct-by-construction (no human tuning pixels per-episode).

**The thread that led here (Rev AI → AJ → AK):**
- **AI:** (V-d) variable-length tail was built + sandbox-proven, but the 917 render REJECTED it (needle tails),
  which surfaced a PRE-EXISTING bug: speech bubbles float a frame-height from their speakers. Root cause
  (measured): the bubble ANCHOR is the TOP of an oversized ~500px-square character box, while the head sits ~half
  a box lower → 514–622px visual gap. (V-d) reverted clean. Master ruled the placement fix is its OWN cut and
  chose Option A (head-tighten the speaker rect in `BubbleDispatcher` via a `HEAD_FRACTION` knob).
- **AJ:** FX built Option A and calibrated `HEAD_FRACTION` on the 918 fixture — and the RENDER proved the knob
  is BRITTLE BY CONSTRUCTION. 0.2 fixed top/mid speakers but left bottom speakers ~500px too high; 0.6 (to reach
  the bottom head) BROKE everything (top bubbles jammed off-frame into the title bar, tail detached). The render
  falsified the FIXED-FRACTION MODEL: if the head sat at a constant fraction down the box, ONE value would fix
  all positions — instead 0.2 is right for top/mid and 0.6 for none (pushing top UP, bottom DOWN), the opposite
  of position-invariant. Cause: `HEAD_FRACTION` is not orthogonal to the 5-mechanism placement system (square
  box, candidate scoring, frame clamp, obstacle avoidance, the fraction) — it perturbs the scorer/clamp/tail
  non-locally. Master ruled disposition (2): HOLD, build a real head-anchor, never commit the fraction; recon
  WHERE the head metric lives first (measure, don't assume).
- **AK (this):** the recon is done. Findings below.

---

## 1. THE RECON — what the character sprites actually are (measured, not assumed)

FX traced the sprite asset path and MEASURED the real files (the same "probe the real thing" discipline that
found the placement bug):

1. **The asset resolver** (`resolveCharacterAsset` → `resolveAsset(id, assetKey)`) indexes an `ASSETS` map to a
   file under `packages/assets/src/assets/<character>/<variant>.svg`. Characters: `rod` (=profrod), `mator`,
   `quackster`, each with a `default.svg` + ~25 expression variants.
2. **The ".svg" sprites are NOT vector art.** Each is a **PNG base64-embedded** in an `<image>` inside an SVG
   mask/filter wrapper (`xlink:href="data:image/png;base64,…"`). There are NO vector paths, NO named
   `<g id="head">`/`face`/`eyes` groups — nothing in the asset declares where the head is.
3. **The embedded PNG is FULLY OPAQUE.** Measured the alpha channel: every row, top to bottom, is 100% opaque
   (400/400 sampled pixels at alpha>200 on both rod and quackster). The figure is baked onto a SOLID background
   (cream), not a transparent cut-out. The sticker-style transparency seen in rendered episodes is added at
   RENDER time (`StickerWrapper` / a background-removal step), NOT present in the source asset.
4. **No head/face metadata exists anywhere** (grep for `headOffset`/`headY`/`faceBox`/`anchorPoint` across
   `comic-primitives` + `comic-episodes` = empty). The head position is simply not a known quantity to the system.
5. The sprite is drawn `<img>` at `charSizePx × charSizePx` with **`object-fit: contain`** — so where the head
   lands in the box is a deterministic function of WHERE THE FIGURE SITS in the (opaque) image. But because the
   image is fully opaque, that "where the figure sits" cannot be read from alpha — it's only distinguishable by
   COLOR (figure vs cream background).

**Conclusion of the recon:** "derive the head from the asset automatically" — which FX had hoped would be the
clean structural win — is NOT viable cheaply. Alpha bounds find the whole canvas (no transparency). A
color-difference scan (figure vs cream) COULD locate the figure, but it is fragile per-asset: the background is
not pure white, figures contain light regions, and every character × ~25 variants would need to scan reliably.
That is brittleness in a new disguise — the exact thing the AJ ruling exists to avoid.

## 2. WHAT THIS MEANS — DECLARE becomes the robust path (FX's lean, flipped by the evidence)

In AJ, FX framed the scope as "derive (easy, automatic) vs declare (per-sprite hand data, clunky)" and leaned
toward derive. **The measured reality flips that:** derive is NOT easy here, and declare is the robust,
correct-by-construction answer for THIS asset reality. A per-character **declared head-anchor**:
- is **one number per character** (a fraction down the box, or a normalized {x,y} point), set ONCE, stable forever
  (the art does not move),
- is **explicit and readable** — the next Claude sees `headAnchor: 0.28` in the character definition, not a
  fraction buried in dispatcher logic that detonates when nudged,
- **cannot explode non-locally** — it is just the head's real position, which the scorer/tail then consume
  correctly (unlike `HEAD_FRACTION`, which was one global value fighting the whole placement system),
- **fixes the exact thing the render exposed** — the head sits at a DIFFERENT place per character (rod the
  compact human, quackster the duck with a tall pointed hat, mator the chunky robot), which a single global
  fraction could never capture; per-character declaration captures it by construction,
- **matches the phase's existing pattern** — characters ALREADY declare their voice (`voice.yaml`), their
  variants, their facing. Head-anchor is the same class of per-character declared metadata. A new character
  declares its head-anchor once (a ~30-second eyeball on the rendered sprite), exactly as it declares its voice.

This is still the structural-over-behavioral move the phase runs on (worktrees over remember-the-branch,
`.gitignore` over don't-commit-backups, the gated installer over name-the-files): the head-anchor becomes a
declared PROPERTY of the character, not a fudge in the placement code. The difference from AJ's framing is only
the MECHANISM (declared metadata, because the asset won't yield it automatically) — the principle is identical.

## 3. THE PROPOSED SHAPE (for master to rule the scope on)

**(A) A `headAnchor` field in the character definition.** One normalized value per character — most simply the
fraction down the box where the head sits (e.g. `headAnchor: 0.22`), or a normalized point if horizontal aim
matters for side tails later. Lives where character metadata lives (alongside the `voice.yaml` / character-def
that already declares voice + variants). `placeBubble`'s anchor reads `speakerRect.y + speakerRect.h *
character.headAnchor` instead of `speakerRect.y − 4`. Three characters to declare today.
  - **Scope question for master:** the `headAnchor` field is per-character metadata on SHARED character
    definitions (read by every episode's placement). It is additive (a new optional field, default preserving
    today's behavior so nothing regresses until each character declares its value) and small, but it touches the
    character-definition schema + `placeBubble`'s anchor line (shared `@sa/core`). Is this BR's cut to build, or
    does the character-schema change belong to whoever owns character definitions, with BR consuming it? FX can
    build it BR-locally (read the field in `BubbleDispatcher` before calling `placeBubble`, defaulting to a
    sane value when absent) WITHOUT touching `@sa/core` — that keeps the blast radius BR-scoped, same logic as
    the Option-A-over-B ruling in AI. **FX lean: build it BR-locally** (dispatcher reads `headAnchor` from the
    character def, head-tightens the rect with the per-character value, defaults safely when absent), so no
    shared-contract change and no other track is affected; the field can later migrate into the shared schema if
    other consumers want it.

**(B) The per-character head-anchor VALUES are measured ONCE, on the render, by eye.** Not an automatic scan
(the asset won't support one reliably). Render each character's default sprite, mark where the head sits as a
fraction of the box, write it into the character def. This is a stills-tuned value like every other taste knob in
the phase — but unlike `HEAD_FRACTION` it is PER-CHARACTER (so it is correct, not a compromise) and DECLARED
(so it is stable and readable, not a brittle global). The 918 fixture is the harness: render 918 with the
declared values, confirm every speaker (top/mid/bottom, all three characters) hovers just above its head, tail
to the head, no face overlap.

**(C) Bubble PADDING (carried from AJ §3B, same structural class).** The bubble is too tight to its text. Add a
named `PAD` constant in the box-sizing primitive (content + 2·PAD, sane default), tuned ONCE on 918 stills.
Build alongside the head-anchor; both are "make placement correct-by-construction." A typographic property, not
a per-episode fudge.

## 4. DISPOSITION + WHAT FX ASKS MASTER

The AJ ruling (HOLD, build the real anchor, never commit the fraction) STANDS — the recon confirms the fraction
was the right thing to refuse. What FX asks master to rule now, on the measured evidence:

1. **Confirm DECLARE (per-character head-anchor) as the approach** — given the recon proves derive-from-asset is
   not cheaply viable (fully-opaque sprites, no metadata, fragile color-scan). FX lean: yes, declare.
2. **Rule the scope:** BR builds it BR-locally (dispatcher reads a `headAnchor` from the character def, defaults
   safely when absent, no `@sa/core` change) — vs. the character-schema change being owned elsewhere with BR
   consuming it. FX lean: build BR-locally (smallest blast radius, no shared-contract change, no other track
   touched), with the field migratable to the shared schema later if wanted.
3. **Confirm the values are eye-measured once per character** (not auto-scanned), written into the character
   def, verified on 918.

## 5. STATE / ARTIFACTS
- **Working tree: CLEAN.** The `HEAD_FRACTION` patch was reverted per the AJ ruling (`git checkout --
  BubbleDispatcher.tsx`); BR is at the committed (V-c) tip `bce0b30e`. Nothing built since AJ — recon-first.
- **918 placement-coverage fixture KEPT** (untracked; 11 beats sweeping every speaker position × size + the
  two-close-speakers stacking case) — the controlled harness that surfaced the brittleness and will verify the
  declared head-anchor. Commits with the placement cut when it lands.
- **Recon tooling** (`extract-and-measure.py` / `measure-debug.py`, in outputs) proved the sprites are
  fully-opaque embedded PNGs — kept as the evidence record; superseded by eye-measurement for the actual values.
- `apply-cut-placement.mjs` (the Option-A `HEAD_FRACTION` patcher) preserved in outputs but its approach is
  retired by the AJ ruling — the declared head-anchor replaces it.
- Nothing committed this rev. No git history touched (BR code branch); this SOW commits to the SOW repo.

## 6. BUILD ORDER — current
✅ (V-0)…(V-c) [`bce0b30e`] → ⚠️ (V-d) render-reverted (AI) → placement fix: Option A `HEAD_FRACTION` built then
shown brittle (AJ), reverted → **RECON DONE (AK): derive-from-asset not viable; DECLARE per-character head-anchor
is robust — scope ruling requested** → build the declared head-anchor + bubble padding (BR-local, default-safe),
eye-measure 3 values, verify on 918 + a non-fixture control → placement correct-by-construction → (V-d)
re-derived for the STACKING case on correct placement → (V-e) cloud-thought + stacked-oval tail.

## 7. OPEN NOTES (carried)
1. Scenic tailless spiky shout (`effects.sfxText`) routing — unconfirmed (Rev AH note 1).
2. Authored `tailDirection` carried to IR but not yet consumed (Rev AH note 3).
3. Harness tail-attach probe reads old CSS-tail position (Rev AF §4 / AH note 4) — bundle with re-derived (V-d).
4. `@sa/render-diagnostics` video-determinism failure owned by render-pipeline owner (Rev S §4).
5. NON-FIXTURE control render (master's AI condition) still owed for the placement cut — 918 covers positions
   exhaustively but a real episode must confirm no-regression on the shared surface.

---

**For master, in one line:** per the AJ ruling (HOLD, build a real head-anchor, never commit the brittle
`HEAD_FRACTION`, and recon WHERE the head metric lives first — measure don't assume), FX did the recon and
MEASURED the answer: the character sprites are PNG rasters base64-embedded in an SVG wrapper, FULLY OPAQUE (figure
baked on a solid background, zero transparency), with NO head/face metadata anywhere — so "derive the head from
the asset automatically" has no alpha signal to read and a color-scan (figure vs cream background) would be
fragile per-asset across every character × ~25 variants, i.e. brittleness in a new disguise; this FLIPS FX's AJ
lean — **DECLARE a per-character head-anchor (one number per character, eye-measured once, written into the
character def the same way `voice.yaml` declares voice) is the ROBUST, correct-by-construction path, not the
fallback** — because it captures the head's genuinely different position per character (rod compact, quackster's
tall hat, mator chunky) which a single global fraction structurally could not, it's explicit/readable/stable
(the next Claude sees `headAnchor: 0.22` in the character def, not a fraction that detonates when nudged), it
can't explode non-locally (it's just the head's real position consumed by the scorer/tail), and it matches the
phase's existing per-character-declared-metadata pattern (voice, variants, facing); FX asks master to (1) confirm
DECLARE as the approach, (2) rule the scope — FX lean is build it BR-locally (the dispatcher reads `headAnchor`
from the character def and head-tightens the rect with the per-character value, defaulting safely when absent, so
NO `@sa/core` contract change and no other track touched, migratable to the shared schema later), and (3) confirm
the three values are eye-measured once and verified on the 918 fixture (kept as the harness) plus a non-fixture
control; the tree is CLEAN (the brittle fraction reverted), nothing built since AJ (recon-first as ruled), and
bubble PADDING (a named box-sizing constant, AJ §3B) builds alongside as the same structural-over-fudge move.
