# SOW — grounding A is ALREADY committed & proven; shout-gap is NOT grounding-gated

## Status
Speechbubble 5, course-correction to Master. Master ruled "build grounding A
first, shout-gap is downstream because 921 grounds through the broken branch and
the gap was tuned against a phantom head." The bytes REFUTE the premise. Bringing
evidence + a request to re-sequence. No code touched.

## Finding 1 — grounding unification (A) is ALREADY committed and correct
Commit 913cb0c4 "phase-br-grounding: scene-aware grounding unification
(groundedBottomPx single source in @sa/core)" — landed by the prior Claude,
several commits back. The unification Master ruled to build EXISTS:
  - groundedBottomPx (sceneEngine.ts) owns INDOOR_DROP=22, applies the tiled drop.
  - SPRITE derives from it: CharacterDispatcher.yAnchorStyle:126
      bottomPct = 100 - groundedBottomPx(position, sceneVariant, 0, 100, ar)
  - BUBBLE derives from it: characterLayout.anchorYPx:116
      box-top = groundedBottomPx(position, sceneVariant, sizePx, H, ar) - sizePx
  Both dispatchers resolve sceneVariant IDENTICALLY (findLastActiveBefore env,
  ?? "void"): CharacterDispatcher:323 and BubbleDispatcher:604. Same scene in →
  same drop. No scene-input divergence.

## Finding 2 — the cross-subsystem invariant HOLDS at 0.0px (the proof Master wanted)
Computed sprite-feet vs bubble-feet from the SHARED groundedBottomPx (one
subsystem checked against the OTHER, per Master's probe ruling):
  lab     bottom-center  spriteFeet=1804.8  bubbleFeet=1804.8  AGREE
  lab     mid-center     spriteFeet=960.0   bubbleFeet=960.0   AGREE
  outdoor bottom-center  spriteFeet=1382.4  bubbleFeet=1382.4  AGREE
  outdoor mid-center     spriteFeet=960.0   bubbleFeet=960.0   AGREE
Zero divergence. The 422px broken branch in the stills Master read PREDATES
913cb0c4 — already fixed. (Corroborated independently this session: placementProbe
test (b) asserts lab grounding differs from scene-blind by ~422px and PASSES —
i.e. the bubble already grounds scene-aware.)

## Finding 3 — therefore the probe4 gap sweep was in the CORRECTED frame, not phantom
Master's reason for sequencing gap AFTER grounding was "921 grounds through the
broken branch, gap tuned against phantom head." But probe4 grounded quackster via
groundedBottomPx("lab",...) — the SAME corrected path [J2] proves the render uses.
box=[1470..1805], head=1550 are the real grounded numbers. The sweep result
(ring clears at gap>=130 for bottom/mid; top-center clamped at ceiling, unsolvable
by gap) stands in the corrected frame. Per Master's own robustness clause
("re-verifying costs one render, the render is the verdict") this was re-verified
by computation + provenance, in the direction Master allowed for.

## Request to Master — re-sequence
Since A is committed and proven (0.0px), the sequence collapses. Proposed:
  1. RE-RENDER 921 07/08/09 NOW (no code change) to confirm the live render
     matches probe4's corrected-frame geometry — the render is the verdict, and
     it costs one render exactly as Master priced it.
  2. If confirmed, proceed DIRECTLY to CUT 1 (style-aware shout gap), which is
     NOT grounding-gated. CUT 1 boundary ruling from Master stands: extract the
     starburst overhang RATIO (spike radius 58 in 50-box) down to the pure
     geometry layer; SpeechBubble's SVG and the placement engine's shout-gap both
     derive from it (not a dispatcher-passed literal).
  3. CUT 2 (top-center no-sky) unchanged: own phase, downstream of variable-tail.

## What I will NOT do without Master's word
- Build a grounding fix (it's already committed — inventing work to match a stale
  framing is the inverse of the knob-over-structure error).
- Skip to CUT 1 unilaterally (that's a ruling change; surfacing evidence first).

## Operator precondition (still cheap, still wanted)
Confirm INDOOR_DROP=22 is the intended sprite look. It's already the committed
value both subsystems share (so not a correctness risk now), but if it's about to
change, CUT 1's gap should be derived/tested against the final value.

## One honest meta-note
I cycled through wrong theories this phase (no-bug; padding-fixes-it; then nearly
"build already-built grounding"). Each was killed by reading bytes / faithful
probe, not by trusting a label — the discipline Master set. This SOW is that
discipline applied to Master's own premise: the ruling's structural assumption is
checkable, I checked it, and it doesn't hold on disk. Surfacing rather than
silently diverging.
