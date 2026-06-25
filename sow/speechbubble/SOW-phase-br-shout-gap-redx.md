# SOW — phase-br-shout-anticlash: RE-DIAGNOSIS (collision-padding disproven, gap is the lever)

## Status
Speechbubble 5. The inherited collision-padding fix is DISPROVEN by faithful
probes and has been REVERTED from the working tree (clean at HEAD). This SOW
brings Master evidence + two scoped cuts. No code committed; the disproven
padding patch is preserved at /tmp/sb5-artifacts/ (one git apply away if wanted
for the DIFFERENT scenario it actually helps — multi-character shout overlap).

## What the renders actually show (operator-confirmed)
921 beats 07/08/09 (quackster shouts Pow!/Wham!/Boom!): the spiky starburst
COVERS quackster's head, violating the rule every speech beat honors (bubble
hovers above, or moves beside when the ceiling crowds — see 921 beats 01/03/05/
12, all clean). The anti-collision engine is NOT repositioning shouts off the
head the way it does speech. The block is REAL.

## Honest correction of my own mid-session error
I briefly concluded "no bug — the shout clears" off a SYNTHETIC probe using the
wrong speaker geometry (profrod-ish rect, HEAD_F 0.52). That was wrong. With
quackster's REAL geometry (SIZE=335 md@9x16, HEAD_ANCHOR=0.24, lab/tiled
grounding) the block reproduces. Lesson re-applied: probe the REAL settled rect,
the render is the verdict.

## Finding 1 — collision-padding does NOT fix this (DISPROVEN, not theorized)
Faithful differential probe (padding 0 vs 30) on quackster's real rects:
  07 bottom: ovBody 7056 -> 7056  (Δx 0)
  08 top:    ovBody 7258 -> 7258  (Δx -29, tail flipped)
  09 mid:    ovBody 7258 -> 7258  (Δx -29, tail flipped)
Padding moves the bubble <=29px and flips the tail but the body overlap is
BYTE-IDENTICAL. Reason: quackster's body box is 335px tall and centered; EVERY
candidate slot is trapped inside it. Padding reshuffles WHICH trapped slot wins,
never clears. Collision-padding is the wrong lever for this case.

## Finding 2 — the working lever is a STYLE-AWARE VERTICAL GAP
Mechanism: the shout starburst RENDERS ~30px below its placement rect
(SpeechBubble.tsx ShoutBubble: SVG inset -18%, width/height 136%, outer spikes
radius 58 in a 50-radius box = 16%/side overhang; impact rays reach radius 90).
The scorer measures only the text rect, blind to this overhang. AND the gap that
lifts the bubble is a FIXED GLOBAL constant — bubblePlacementUtils.ts:221
`const gap = TAIL_H + 10` (=56), used by all 5 slot defs, NO style branch. So a
shout gets the same gap as speech despite 30px of extra spikes below.

Gap sweep probe (above-center slot, ring vs full body box):
  bottom-center: gap 56->ov 8568 ; gap 90->2788 ; gap 130->0 CLEARS (stays clear above)
  mid-center:    gap 56->ov 8568 ; gap 90->2788 ; gap 130->0 CLEARS
  top-center:    gap 56..320 -> ov 11016 FLAT, rect CLAMPED at ceiling (y=22) every gap
A larger shout gap (~74px more, gap>=130) clears the head at bottom/mid.

## Finding 3 — top-center is UNSOLVABLE by gap (the Option-B case the fixture predicted)
At top-center there is no sky above the head; the bubble clamps at the canvas
margin (y=22) and STAYS on the head at every gap. Gap is powerless. Side slots
are WORSE (probe: ovBody 19513). This is the master-option-B territory the 921
frontmatter explicitly named: "any beat that detaches/blocks here is a B case" —
place the bubble genuinely clear (beside, or open sky) and connect with a
variable-length tail across the gap.

## Two scoped cuts for Master's ruling

### CUT 1 (small, probe-confirmed) — style-aware shout gap
Make `gap` in generateCandidates style-aware: shouts get a larger gap so the
RENDERED starburst (not the text rect) clears the head where sky exists. Same
architectural shape as the rejected collisionPadding param (a per-call value the
engine consumes) but applied to the GAP — the lever the probe proves works.
ONE source for the overhang: derive the extra gap from the SAME starburst
geometry that renders it (the spike radius/inset), not a magic literal —
mirrors the one-source discipline. Fixes bottom/mid shouts (2 of 3 beats).
Question for Master: where does the starburst overhang constant live so both the
renderer (SpeechBubble) and the gap (core) derive from one source, given core
cannot import comic-primitives? (Same boundary question as before; likely the
dispatcher passes a shoutGap derived from the exported spike geometry.)

### CUT 2 (larger, architectural) — top-position side/variable-tail fallback
When above is clamped at the ceiling AND still overlaps (top-center shouts, and
any tall centered character with no sky), the engine must place BESIDE with the
bubble pushed clear, or use the Option-B variable tail. This is the predicted B
cut; recommend scoping as its own phase with the 921 top beats as its gate.

## Gating tests (must stay byte-green under CUT 1)
tailAim.913, placementProbe, bubbleNotationClearance.913, sceneEngine.determinism,
sceneSpec.parity. CUT 1 changes `gap` for shouts ONLY — non-shout paths unchanged.
Verify by RUN, not by construction (the placementProbe is the scene-aware gate).

## Acceptance
Re-render 921 07/08/09. CUT 1 success = bottom/mid shout starbursts clear
quackster's head (hover above). CUT 2 success = top-center shout placed beside,
clear, tail connected. The render is the verdict.
