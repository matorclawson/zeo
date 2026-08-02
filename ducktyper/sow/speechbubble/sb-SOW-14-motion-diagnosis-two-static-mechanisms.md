---
sow: sb
project: ducktyper
n: 14
rev: 1
schema_rev: 13
created: 2026-07-15
updated: 2026-07-15
supersedes: null
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sb
branch: feat/sb-bubble-motion
last_host: ENG-UK-0006
last_head_sow_repo: 1395954
last_head_work_repo: 1d99e83c
ledger:
  - claim: charter-cause-falsified-contour-is-time-invariant
    state: FINDING
    commit: sovereignagents-platform@1d99e83c
    check: "none — perceptual: 3 contact sheets (12 cells each, 0.75s apart) from the md5-verified fixture 361852f7; the moment-2 contour is pixel-stable across all 12 cells and across 9s. Operator eyes concur ('it is also the speechbubble'). Instrument: SB13-03 contact-sheet block; frames in vault motion-recon-frames/"
  - claim: defect-A-lens-root-is-word-blind-line-count
    state: FINDING
    commit: sovereignagents-platform@1d99e83c
    check: "hand-computed against the frame: estimateLineCount(58-char moment-2 text) = 2 for EVERY (maxW, fs) in the placement grid (widest case 432/28: floor(432/(28*0.52))=29 chars/line, ceil(58/29)=2); the rendered frame shows 3 lines. Under-count proven without executing code."
  - claim: defect-B-needle-tails-root-is-reach-without-base
    state: FINDING
    commit: sovereignagents-platform@52dcadcb
    check: "byte-read: TAIL_REACH_MAX=88 (SB step-4) against fixed TAIL_W=20 -> length:base 4.4 vs the deleted CSS tail's 46:20 = 2.3. Side gaps in a 9:16 panel hit the cap; down gaps (~40-60) do not — which is exactly the operator's down-vs-side split across 921 and 925."
---

**Created:** 2026-07-15 · **Last-updated:** 2026-07-15 · **Status:** FINDING

# SB-SOW-14: the motion defect is not in motion — two static mechanisms convicted

## §1. THE CHARTER'S CAUSE IS FALSIFIED (RULING-009 §Fold-1, as instructed)
The ruling's hypothesis — *"the spline recomputes per-frame from mid-tween
inputs it was only certified against at rest"* — predicts the contour MORPHS
between midpoints. It does not.

Evidence: three contact sheets from the md5-verified fixture (`361852f7`),
twelve frames each at 0.75s spacing, cropped to the speaker+bubble band and
tiled (SB13-03):
- **moment 2** (the contour class, t10/t16/t19 live inside it): the bubble is
  **pixel-stable across all twelve cells** — same contour, same tail, same
  position, over nine seconds. Only the background gradient drifts.
- **moment 1**: stable within the moment (identical modulo the typewriter);
  its last cells catch moment 2 entering **already at full lens shape** at the
  text "And we k" — i.e. sized from the ghost, not growing per frame.
- **moment 4** (control): the good down-tail beat, stable and good.

The contour is TIME-INVARIANT within a moment. The defect the operator's eye
found is real, but it is STATIC — it was equally present in the SB5-12
certification stills. The ruling is correct that a still-only cert cannot see
motion; it is incorrect that motion is what broke this. Both defects below
would have failed a still gate had SB read the stills correctly (§4).

**RULING-009's motion bar is not weakened by this** — it caught a real defect
the cert missed, and the sheets exist because of it. The bar stands; only the
stated cause is retired.

## §2. DEFECT A — the LENS (moment 2): word-blind line counting
**Root:** `estimateLineCount` (organicBubbleGeometry) computes
`ceil(len / charsPerLine)` — it assumes text can break anywhere. Browsers break
at **spaces**. Moment 2's text carries `$\sum_{n=2}^{5}=2+3+4+5=14$,` — a
**28-character unbreakable token** (SP's spoken-form markup, rendered raw).

**Proof (no code executed; frame + arithmetic):** the rendered frame shows **3
lines**; the estimator returns **2 for every (maxW, fontSize) pair in the
placement grid** (`MAX_W_FRACTIONS=[0.4..0.82]×1080`, `FONT_SCALES=[1,0.88,
0.76]`; widest case 432/28 → `floor(432/14.56)=29` chars/line →
`ceil(58/29)=2`).

**Consequence chain:**
1. `boxHpx = round(2×28×1.35+24) = 100`, while the real div is
   `3×28×1.35+24 ≈ 137`.
2. `OrganicBubbleBody` stretches the spline over the div with
   `preserveAspectRatio="none"` → **vertical scale ≈ 1.37** (the (Z) squash
   class, vertical axis this time — (Z) fixed the horizontal one and the same
   trap was still open on Y).
3. The box aspect inflates to `561.6/100 = 5.6` (真 ≈ 4.1) → `k = ceil(5.6×6)
   = 34` anchors, a wide-short box whose corners the low-harmonic waviness
   dips inside → **the enclosure repair fires**, scaling the whole hull `1.06`
   per pass up to 4 passes (**×1.26**) about the centre.
4. Net: the contour bleeds ~115px past the div on each side (margin 14 +
   repair ~73 + waviness), spans ~790px against a 565px div, and **runs off
   the 1080px canvas**. That is the lens.

**The code named this boundary and it was never exercised until 925:** *"KNOWN
BOUNDARY (SOW): … Estimation error (a single very long unbroken word, unusual
glyphs) is bounded by this heuristic's accuracy and JUDGED ON STILLS."* SP's
LaTeX markup IS the single very long unbroken word. (The raw-markup display
itself remains an SP-lane observation, unowned by SB — but SB's geometry must
not deform for ANY text.)

## §3. DEFECT B — the NEEDLE tails: reach without base (SB's own step-4 cut)
**Root:** SB5 step-4 made the tail's reach span the real body→anchor gap,
clamped `[TAIL_REACH_MIN 18, TAIL_REACH_MAX 88]`, while the base stayed the
inherited constant `TAIL_W = 20`.
- deleted CSS tail: 46 long × 20 base → **ratio 2.3** (a comic tail)
- current at cap: 88 long × 20 base → **ratio 4.4** (a needle)

**Why side is worse than down** (the operator's split across 921 AND 925, twice
independently): in a 9:16 panel the horizontal speaker→bubble gaps are large,
so **side** tails saturate the 88 cap → needles; **down** gaps run ~40–60 → the
reach lands near the old ratio → acceptable. The frames match exactly: every
side beat reads glued-on/sliver; the one down beat (t29) reads fine.

**The instrument that missed it:** `tailAttachmentProbe` asserts
`shortfall = max(0, gap - REACH_MAX) == 0` — it measures whether the tail
REACHES, never what shape it is when it arrives. It has been green
(five-for-five) throughout. **A metric certified attachment while the
aesthetic degenerated — SB optimized the measurable and the picture paid.**
This is a proxy failure of the same family the doctrine warns about, and it is
SB's own instrument.

## §4. SB OWNS THE FAILURE CHAIN (named, not softened)
1. **The lens was in the SB5-12 certification stills** (`02-inline-sum-02.png`
   shows the same off-canvas lens). SB looked at it and wrote *"925 resolves
   the §4.1 symptom — organic contours, attached aimed tails, text fitting."*
   That was wrong on the bytes in front of SB's eyes.
2. **Bow v3 fixed the tail's curvature, never the body** — and never the
   proportion that makes side tails needles.
3. **SB inferred the operator's green from a procedural act.** SB5-12 §3 says
   "operator green given by executing the gated endgame." The post-bow-v3
   frames were never attached. That is a derived signal (a block was run)
   treated as ground (an eye verdict) — the exact substitution this org's
   doctrine exists to forbid. **SB will not record an eye-verdict again
   without attached frames and words.**

## §5. FIX DIRECTIONS (design only — the §1 gate holds; no code until ARCH-SEP)
- **A:** make the estimators **word-aware** — greedy wrap at spaces using the
  existing `GLYPH_ADVANCES` table (matching the browser's break model), so
  `estimateLineCount` and `estimateContentWidth` return the real wrapped line
  count and the real longest-line width. This is a determinism-safe change:
  same pure inputs, better model. It shrinks the viewBox/div mismatch toward 1
  on BOTH axes and deflates the aspect that triggers the repair.
- **A2 (separate question for Master):** the enclosure repair's ×1.26 blow-up
  and the `margin=14` bleed are *unbounded relative to the div* — even with a
  correct box, the contour can exceed the panel. A clamp or a
  panel-aware placement inset is a design fork, not a bug fix; SB proposes it
  as its own decision after A lands and the frames are re-judged.
- **B:** tie the tail's base to its reach (hold a comic ratio ≈ 2.2–2.5, i.e.
  base ≈ reach/2.3, floored at readability) and/or lower `TAIL_REACH_MAX`.
  Values are render-verdict items — the operator's eye picks them, cheaply,
  because they are named knobs.
- **New instrument (B's gate):** a **tail-proportion probe** asserting the
  rendered length:base ratio stays in the comic band across the placement grid
  — so the next reach change cannot certify itself green while shipping
  needles.

## §6. PROPOSED TO MASTER — the motion-cert instrument
The contact-sheet maker (SB13-03: md5-gate → dense sample → crop → tile, one
attachment per moment) is what made RULING-009's bar cheap enough to run. SB
proposes committing it to `packages/render-diagnostics/scripts/motion-cert/`
beside the ir-identity tools, as the org's standard instrument for
"certification samples frames from the rendered video across time." It touches
nothing in `@sa/comic-primitives`, so it is outside ARCH-SEP's surface —
Master's call whether it lands before the gate opens.

## §7. Other items on the record
- **sow-lint is ABSENT on this machine** (the hunt found only QuackVerse
  track-C SOWs *about* linters). SOW-13 §6's self-lint could not run; stated,
  not skipped. DOCS-SORT flagged via this line.
- **The platform worktree's `.env` carries 4 duplicate keys** (SOW-13 §5) —
  reported, outside SB's lane.
- **SB5-12 §4's carry-forward** (921 beat-08, the ceiling-clamped shout
  overlapping quackster) is untouched and still queued behind these two.

## §8. Next
Recon is complete: the charter's cause is falsified, both defects are
convicted with mechanisms and numbers, and the fixes are designed but NOT
built. SB holds at `1d99e83c` for (a) Master's ruling on §5-A2 and §6, and
(b) the ARCH-SEP merge that opens the build gate. The first build SOW will
cite that merge commit.

## §9. The one-line ethos
Read the bytes, verify the ground the charter's hypothesis claims, let the
frames narrow and the operator's eye decide — and when the instrument says
green while the picture says otherwise, believe the picture and go find out
what the instrument was too narrow to see.
