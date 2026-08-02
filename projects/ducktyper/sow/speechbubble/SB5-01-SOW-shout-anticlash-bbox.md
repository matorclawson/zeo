# SOW — phase-br-shout-anticlash (collision bbox)

## Status
Diagnosis complete, root cause pinned to bytes. Awaiting Master ruling on
TWO structural questions (Section 5) before build. Speechbubble 5.

## Problem
Renders 07/08/09 show spiky "Pow!/Wham!/Boom!" shout starbursts overlapping
the character (quackster). The anticlash placement scorer is not pushing them
clear.

## Root cause (pinned, not inherited)
Shouts DO go through the anticlash scorer. BubbleDispatcher.tsx:620 filters
out only caption/narrator; every other style — including shout — builds
dialogueLike { type: ev.style } and calls placeBubble (call site 670-678,
full anticlash). So the earlier "shouts bypass placement" hypothesis is FALSE.

The real defect: the scorer measures the bubble footprint with
estimateBubbleSize(text, fontSize, maxW) — pure text geometry, ZERO spike
awareness. The rendered spiky starburst extends a FIXED, aspect-independent
ring beyond the text box:
  SPIKY_VALLEY_MARGIN (8) + SPIKY_SPIKE_LEN (22) = 30px on EVERY side
(organicBubbleGeometry.ts:884-885, ring radius assembled at :935). The
scorer sees the text box only, under-reports the footprint by ~30px/side,
concludes the bubble clears the character, and never pushes it off. The
spikes overlap precisely because the scorer cannot see them. Single bug,
not two — confirmed shouts reach the scorer.

(Note: the downward tail spike drops further — SPIKY_TAIL_DROP = 8+22+28 = 58
below the box bottom — but that is the tail aimed AT the speaker, WANTED, not
the clash. The lateral/upward 30px ring is what occludes.)

## Proposed fix (shape)
Add an optional trailing param to placeBubble:
    placeBubble(..., cell?, collisionPadding: number = 0)
Inside scoreCandidate, inflate the SCORED obstacle rects by collisionPadding
(see Section 5 Q2 for which terms). Padding is 0 for every non-shout bubble, so:
  - the RETURNED rect is the unpadded text box (unchanged renderer contract),
  - candidate generation / tail anchoring are unchanged,
  - every existing caller and every core test is byte-identical (no test feeds
    "shout" today — regression surface is type:"speech" only).
A shout passes collisionPadding = 30, so the scorer sees the true starburst
footprint and the anticlash pushes it clear.

## Section 5 — TWO questions for Master

### Q1 — where does the 30px (= SPIKY_SPIKE_LEN + SPIKY_VALLEY_MARGIN) live?
The constants are PRIVATE in comic-primitives (const, not export const,
:884-885). Core (@sa/core) is the pure brain — it CANNOT import comic-
primitives (React-adjacent; would breach the layering charter and core's
package.json has no such dep). Two options:

  OPTION A (recommended) — one-source, dispatcher computes padding:
    - export SPIKY_SPIKE_LEN + SPIKY_VALLEY_MARGIN from comic-primitives
    - dispatcher imports them (it already imports from BOTH packages:
      @sa/core line 50, @sa/comic-primitives line 59/63 — cheap edge)
    - dispatcher passes collisionPadding = SPIKY_SPIKE_LEN+SPIKY_VALLEY_MARGIN
      ONLY when ev.style === "shout"
    Pro: ONE source of truth (the render constants). Core stays geometry-blind.
    Con: one new export + one new import edge.

  OPTION B — core owns SHOUT_COLLISION_PADDING = 30, branches on d.type itself:
    Pro: zero new edges, zero dispatcher change.
    Con: duplicates the 22+8 magic number across the pure/React boundary —
    the EXACT brittleness Tier 2 just killed (multi-constant drift). The two
    files cannot share the constant (core can't import primitives), so the
    duplication is unguarded.

  Recommendation: A. The whole saga has favored one-source-both-consume; the
  dispatcher is the sanctioned bridge layer. Master to confirm A, or name a
  shared geometry-constants module if neither edge is wanted.

### Q2 — does collisionPadding inflate the offscreen term too, or only the
       character/other-bubble overlap terms?
scoreCandidate has W.speakerOverlap, W.faceOcclusion, W.otherCharOverlap,
W.otherFaceOccl, W.offscreen, W.bubbleOverlap. The clash is char + bubble
overlap. Padding the OFFSCREEN term too would also keep the spikes from
clipping the frame edge (likely desirable) but could nudge a shout whose text
box fits with spikes a few px over the edge.
  - Option (i): pad ONLY speaker/face/otherChar/otherFace/bubble overlap
    (the literal clash). Minimal, conservative.
  - Option (ii): pad offscreen too (spikes shouldn't clip the frame either).
  Recommendation: (ii) — spikes clipping the canvas edge is the same class of
  defect; but flagging because it's a behavior choice, not a correctness one.

## Gating tests (must stay byte-green)
- packages/core/tests/unit/tailAim.913.test.ts
- packages/core/tests/unit/placementProbe.test.ts
- packages/core/tests/unit/bubbleNotationClearance.913.test.ts
- packages/core/tests/sceneEngine.determinism.test.ts + sceneSpec.parity.test.ts
All byte-green by construction (padding defaults 0; no test feeds "shout").

## New test (the fix's proof)
A core unit test feeding type:"shout" with collisionPadding=30 and a speaker
rect the unpadded text box would clear but the padded footprint must not —
asserting placeBubble moves the shout off the character. TAUTOLOGY GUARD:
assert OUTPUT placement vs INPUT speaker rect, never a sibling output.

## Scope
- packages/core/src/bubblePlacementUtils.ts (param + scored-rect inflation)
- packages/comic-primitives/src/organicBubbleGeometry.ts (export 2 constants) [Option A]
- packages/comic-episodes/src/dispatchers/BubbleDispatcher.tsx (pass padding) [Option A]
- packages/core/tests/unit/<new shout-anticlash test>
NOT in scope: changing the starburst geometry, the tail, or any non-shout path.
