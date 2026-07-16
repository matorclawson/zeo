# SOW — Bubble architecture: sequencing ratification (north star settled; path sized by parity)

## Status
Speechbubble 5. NOT a destination fork. The destination is settled and bytes-
confirmed: ONE spline machinery, FIVE styles, CSS deleted (operator's north star;
CSS is the live default, migration unfinished). This SOW asks Master to ratify the
SEQUENCING, sized by a parity read. No code touched.

## North star (settled — not in question)
One technique (splines), five styles, tail drawn AS PART of the body (no glue):
smooth ellipsis (speech) · organic hand-drawn · spiky shout (character) ·
spiky ambient/explosion (unattributed) · thought/reflection. CSS path = the
"shoddy gluing" being deleted.

## Parity read — is the migration one cut or a phase? (PHASE)
For each style, does the spline path render it AT PARITY, or is it an enum stub?
(organicBubbleGeometry.ts)
  - smooth  ✓ real contour (buildAnchors harmonic perturbation, line 377)
  - spiky   ✓ real contour (V-c branch, line 1105 `if edgeStyle === "spiky"`)
  - cloud   ✗ STUB — no `=== "cloud"` branch anywhere; doc (185) "spiky/cloud
            land in their own cuts"; buildAnchors (364) "default smooth" →
            a thought bubble renders as smooth, NOT rounded-bump cloud.
  - type→edgeStyle routing: ABSENT. Only assignment is SpeechBubble:631
    `edgeStyle:"spiky"` hardcoded in the shout branch. Nothing maps speech→smooth,
    thought→cloud. The 5-style routing is not built; only spiky is wired.
VERDICT: 2 of 5 styles real (smooth/spiky), cloud stubbed, routing absent,
spiky-ambient has no distinct path. The migration is a PHASE, not a cut.

## Consequence (Master's ruling applied): fix on the organic path, never CSS
The operator's visible defect is beats 08/09 (Wham/Boom) — ALREADY organic spiky,
ALREADY on the working path. So:
  1. Fix 08/09 by deriving the shout gap from the ORGANIC overhang (SPIKY_SPIKE_LEN
     22 + SPIKY_VALLEY_MARGIN 8 = 30px, flat, ALREADY single-sourced in
     organicBubbleGeometry) — in the renderer that already works. Probe4 (corrected
     frame): gap>=130 clears; the VALUE is verdict'd by render.
  2. Flip beat 07 (Pow) from organicBubble:false → true — a ONE-LINE IR change,
     the migration's first beat / down-payment — so it lands on the same working
     spiky path and gets the same gap fix. NOT a CSS gap patch.
  3. NEVER touch the CSS overhang. The two-overhang fork dissolves: CSS is never
     invested in (it's being deleted); the only live overhang is the organic flat 30.

## Boundary (the one-source question, now clean)
The gap derives from SPIKY_* which lives in organicBubbleGeometry (comic-primitives).
@sa/core's placement engine CANNOT import comic-primitives (forbidden direction).
So the shout gap cannot be computed inside @sa/core from SPIKY_*. Options:
  (a) the gap is computed in the dispatcher (which CAN import SPIKY_*) and passed
      to placeBubble as a per-call shoutGap — caller-derivation, but the caller is
      the integration layer that already bridges both, and SPIKY_* stays single-
      sourced in its geometry home. Mirrors the (correct) grounding pattern.
  (b) extract SPIKY_* down to @sa/core. But it's organic-bubble GEOMETRY, native to
      comic-primitives; pushing it to core to satisfy the gap is backwards.
Recommend (a): dispatcher derives shoutGap = SPIKY_SPIKE_LEN+SPIKY_VALLEY_MARGIN
from the geometry home, passes it; generateCandidates takes a per-call gap.
Requesting Master's confirm on (a) vs (b).

## The PHASE (tracked, sequenced, not started now)
Migration to one machinery, in order:
  1. Build `cloud` contour (thought) to parity in organicBubbleGeometry.
  2. (decide) spiky-ambient: distinct contour or spiky-reuse with no tail.
  3. Build type→edgeStyle routing (speech→smooth, thought→cloud, shout→spiky,
     ambient→spiky-tailless, whisper→smooth).
  4. Flip organicBubble default → true (or remove the flag; all-organic).
  5. DELETE the CSS path (tail triangles+seam 138-243, polygon starburst,
     rounded-rect) from SpeechBubble.
  6. GATE: re-render 921 (all 12 beats, every style) — each style's contour,
     grounding, and tail must survive. Control-render discipline at full scope.

## Requested ruling
1. Ratify: migration is a PHASE; fix operator's defect now on the organic path
   (08/09 gap + 07 flipped organic), CSS untouched, phase tracked separately.
2. Boundary: dispatcher-derives-shoutGap (a) vs extract SPIKY_* to core (b)?
3. Confirm the phase sequence + its five-style re-render gate.

## Front of execution (the render I owe, doubly load-bearing now)
First step under this plan is a render, NOT a patch:
  - 921 live confirms grounding (the ruling owed: feet ~1800 vs predicted 1805).
  - 921 live reads what the 5 styles ACTUALLY render through the spline path today
    (parity above is byte-derived; the render is the verdict — does smooth read as
    the operator's ellipsis, does organic-thought fall to smooth as predicted).
The bytes size the decision; the render makes it. No code before the render.
