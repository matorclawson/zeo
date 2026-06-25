# SOW — CUT 1 scope fork: narrow shout-gap vs complete the CSS→spline migration

## Status
Speechbubble 5. Grounding render-confirmed (feet ~1800 vs predicted 1805 —
Master's premise formally dead, CUT 1 ratified-in-advance condition MET). Ready
to build CUT 1, but reading the bytes for the one-source overhang surfaced a
SCOPE fork that only Master should rule. No code touched.

## The discovery that forks CUT 1
CUT 1's boundary ruling assumed ONE overhang ratio. There are TWO renderers:
  - CSS path (organicBubble:FALSE, the DEFAULT): polygon starburst, spike radius
    58/50 positioned by inset:-18%/136% → overhang PROPORTIONAL to box size.
    Separate-triangle-tail glued on (SpeechBubble.tsx:138-243, full CSS tail sys).
  - Organic spline path (organicBubble:TRUE, opt-in): edgeStyle:"spiky" via
    organicBubbleGeometry → overhang FLAT 30px (SPIKY_SPIKE_LEN 22 + VALLEY 8,
    "additive, aspect-independent"). Tail is PART of the spline contour.
Two encodings because two renderers. "Extract the one ratio" cannot be literal.

## Operator's stated architecture (the north star)
ONE technique (splines), FIVE styles, tail drawn as part of the body (no glue):
  smooth ellipsis (speech) · organic hand-drawn · spiky shout (character) ·
  spiky ambient/explosion (unattributed) · thought/reflection.
The CSS path IS the "shoddy gluing" being phased out.

## Migration state (bytes)
- organicBubble defaults to FALSE (SpeechBubble:261,581). Optional IR field
  (schema.ts:971), NO dispatcher default. CSS is the LIVE DEFAULT; organic is
  opt-in. Migration UNFINISHED (confirms operator's recollection).
- Spline machinery EdgeStyle = "smooth" | "spiky" | "cloud" (geom:190). Doc
  says "(V-a) ships smooth; spiky/cloud land in own cuts." smooth ✓ built,
  spiky ✓ built (V-c, line 1105), cloud ✗ UNBUILT (type only, no branch).
  → 3 of 5 styles exist (smooth/spiky); cloud=thought unbuilt; CSS still default.
- CSS path cost to remove: full tail system (down triangle+seam 138-163, side
  triangle 167-182, TailShape 187-243) + polygon starburst + rounded-rect. Not
  a few lines — the whole legacy renderer.

## The fork for Master

### PATH 1 — narrow CUT 1 (organic shout-gap only)
Derive the shout gap from the organic SPIKY_* overhang (flat 30px, already
single-sourced in organicBubbleGeometry). Thread organic-shout-ness + a
style-aware gap into generateCandidates. Fixes beats 08/09 (organic spiky
shouts — the operator's actual spiky style). Leaves beat 07 (CSS) as legacy.
  + Small, probe-confirmable, gates stay green, one render to verdict the gap.
  - Leaves the double logic the operator says "only confuses a Claude."
  - Fixes 2 of 3 shout beats; beat 07 CSS shout still covers the head.
  Boundary: SPIKY_* lives in comic-primitives (organicBubbleGeometry); @sa/core's
  gap CANNOT import it (forbidden direction). So either the gap-overhang constant
  is mirrored into @sa/core (the duplication risk), OR the dispatcher passes the
  organic overhang to placeBubble (caller-derivation, weaker). Needs a sub-ruling.

### PATH 2 — complete the migration (the north star IS the fix)
Build cloud (thought), wire every BubbleType → its edgeStyle, flip default to
organic, DELETE the CSS tail/polygon/rounded-rect. Then ONE machinery, ONE
overhang, ONE gap derivation; the shout-gap fix becomes trivial; the
Claude-confusing double logic is GONE; the "glue" is gone.
  + Realizes the operator's stated architecture. Removes the fork at its root.
  - A PHASE, not a cut: build cloud, re-wire 5 styles, flip default, delete CSS,
    re-render ALL bubble types (not just shouts) as the gate (every style's
    grounding/tail must survive — the control-render discipline at full scope).
  - Subsumes CUT 1 (gap fix falls out once there's one path).

## My read (not a decision — Master's call)
The operator pointed at PATH 2 as the goal ("one technique, five styles, no
glue"). PATH 1 fixes 08/09 now but entrenches the double logic the architecture
wants gone, and its boundary sub-ruling (mirror vs caller-pass the SPIKY overhang)
is itself a smell that the constant lives in the wrong layer — which PATH 2
dissolves. But PATH 2 is a multi-cut phase (cloud unbuilt, CSS deletion, full
re-render gate) and I will not self-authorize that scope.

## Requested ruling
1. PATH 1 (ship the organic shout-gap now, migration later) or PATH 2 (complete
   the migration as the real fix)?
2. If PATH 1: the boundary sub-ruling — mirror the organic overhang into @sa/core,
   or dispatcher-passes-overhang? (Same one-source tension as every prior cut.)
3. If PATH 2: confirm it's its own phase with the five-style re-render as gate,
   and sequence it (cloud build → style wiring → default flip → CSS delete →
   gap fix falls out).

## Unblocked-by-render note
Grounding is render-confirmed; whichever path, the gap VALUE is verdict'd by
render on the now-correct frame (probe4 gap>=130 points; render decides). The
INDOOR_DROP=22 value is operator-unconfirmed-as-final but NOT a correctness risk
(shared committed value); CUT 1's gap derives from spike overhang, independent of it.
