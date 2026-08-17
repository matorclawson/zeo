---
ruling: "288"
title: "Wide/multi-line speech bubbles render with a visibly wobbly outline and a
  disproportionately thin, blob-merged tail, distinct from RULING-098's already-shipped
  placement fix -- root cause measured at bytes in organicBubbleGeometry.ts: buildAnchors's
  outline wobble amplitude scales MULTIPLICATIVELY with box half-width (a fixed FRACTION, not
  a fixed pixel budget) while resolveDownTail's tail width is capped at a flat TAIL_W=20px
  constant regardless of boxW -- both must scale with boxW so a bubble twice as wide does not
  wobble twice as much or keep an unchanged-width tail"
authority: master
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: "operator, live in-session (2026-08-17): visual inspection of real rendered
  frames from 981-fixture-matern-residual-channels_9x16_social.mp4, confirming short
  single-line bubbles render clean and wide two-line bubbles render broken"
created: 2026-08-17
updated: 2026-08-17
landing_commit: self
binds: [spoken-bubble, speechbubble]
binds-class: role
conformance: "spoken-bubble's next SOW ships a fix to buildAnchors's amplitude formula
  (organicBubbleGeometry.ts ~line 554) and resolveDownTail/resolveSideTail's tail-width cap
  (~lines 384-407, 415-440) such that outline wobble is bounded in absolute px (not a pure
  boxW-proportional fraction) and tail width scales with boxW rather than staying fixed at
  TAIL_W=20 for every bubble wider than ~35px; adds a wide+tailed+multi-line test case to
  organicBubbleBody.test.tsx (the existing suite's max boxW is 400 and its one wide case has
  no tail and is single-line -- exactly the untested combination that let this regression
  ship); re-renders and re-verifies at least one fixture with both a narrow and a wide
  multi-line bubble via real frame extraction, not just unit-test green"
genre: ruling
---

# RULING-288 — the bubble tail defect is real, distinct from RULING-098, and unaddressed

## 0 — what happened

The operator reported, live, that speech bubbles in a recent real render
(`981-fixture-matern-residual-channels`) "still have the old glued tail on the side, or they just
render weirdly, but not always" — and noted a prior ducktyper Master gave the spoken-bubble stream
a closeout despite this apparently being unsolved. Master extracted 8 real frames from the actual
rendered mp4 (not a synthetic repro) at `ffmpeg -ss {10,25,40,55,70,85,100,115}` and visually
confirmed the pattern directly: short, single-line bubbles (frames at 25s, 40s, 70s) render with a
clean rounded-rectangle outline and a small, distinct, cleanly-attached triangular tail. Wide,
two-line bubbles (frames at 10s, 55s, 85s, 100s — every one with long wrapped text) render with a
visibly wobbly, irregular outline and a tail that reads as a blob merging directly into the
character's mouth rather than a distinct triangle. The correlation with bubble width/line-count is
consistent across all 4 wide-bubble frames sampled and both narrow-bubble frames sampled — not a
one-off render glitch.

A general-purpose research pass then read the actual live geometry code and confirmed the
mechanism at bytes, independently verified by Master reading the same lines directly:

- `packages/comic-primitives/src/organicBubbleGeometry.ts:554` — `const amp = irregularity * 0.55`
  — and line 572 — `const r = baseRadius(hx, hy, ca, sa, margin) * (1 + amp * p)` — the outline
  wobble is a MULTIPLICATIVE factor on the box-proportional base radius. A 120×60 short bubble
  wobbles roughly 7px; a 520×100 wide two-line bubble wobbles roughly 27px; a bubble near 700px
  wide wobbles roughly 36px. The amplitude was tuned by eye (the code's own comment: "0.18
  independent looked shaky... ~0.10 correlated reads confident") almost certainly at one bubble
  size, and was never re-checked at width extremes.
- `organicBubbleGeometry.ts:317` — `export const TAIL_W = 20` — and `resolveDownTail`
  (lines 384-407) — `const effW = Math.min(TAIL_W, boxW * MAX_BASE_FRAC, boxW - 2*inset)`. For any
  `boxW` over roughly 35px, the flat `TAIL_W` cap always wins, so the tail base width never grows
  past 20px no matter how wide the bubble is — proportionate on a 120px bubble (~17% of width),
  vanishingly thin on a 520-700px bubble (~3-4% of width), and its shoulder anchor is spliced onto
  whichever outline anchor lands nearest the requested center — an anchor already displaced by the
  same oversized wobble on a wide bubble. The combination is a direct, measured explanation for
  "wavy outline" plus "tail reads as a blob merging into the mouth."

**This is NOT the defect RULING-098 fixed.** RULING-098 (shipped, real, correctly closed) is
entirely about bubble PLACEMENT — how far a bubble may be displaced from its speaker before the
tail can no longer visually reach, fixed in `packages/core/src/bubblePlacementUtils.ts`. It never
touches `organicBubbleGeometry.ts`'s outline-spline or tail-width generation at all. RULING-104
(real, checked directly — not a hallucinated citation) resolved IR-staleness/tracking-location
questions, also unrelated to bubble shape geometry. Neither ruling's `conformance:` clause, nor
any SOW that closed against them, claims anything about outline wobble amplitude or tail-width
scaling. The prior closeout was correct on what it actually verified; it did not verify this.

**Confirmed as a real, untested gap, not a random flake.** The only test file that exercises
actual bubble-shape geometry, `packages/comic-primitives/src/organicBubbleBody.test.tsx`, never
uses a `boxW` above 400px anywhere in its ~638 lines, and its single wide-box case (boxW=400) has
no tail and is single-line — asserting only bake-determinism (`pathFor(...) === pathFor(...)`),
never wobble-amplitude bounds or tail-width-to-boxW ratio. The exact combination that triggers the
visible defect (wide + multi-line + has-a-down-tail) has never been exercised by any test.

## 1 — the ruling

**(a) This is chartered as a real, standalone defect fix, distinct from and not superseding
RULING-098/104.** The spoken-bubble/speechbubble stream's next SOW must fix BOTH halves measured
above: (i) `buildAnchors`'s wobble amplitude must be bounded in absolute pixels (not left as a pure
fraction of box size) so a bubble twice as wide does not wobble twice as much; (ii)
`resolveDownTail`/`resolveSideTail`'s tail width must scale with `boxW` rather than staying pinned
at a flat 20px constant for every bubble past ~35px wide. The implementing stream picks the exact
formula/bounds (e.g. a `Math.min` absolute-px cap alongside the existing fractional term for (i); a
`boxW`-scaled `TAIL_W` with its own sane min/max for (ii)) and justifies its choice in its SOW —
not fixed here.

**(b) A real regression test closing the gap is required, not optional.** The closing SOW must add
at least one test case to `organicBubbleBody.test.tsx` (or a sibling file) that exercises a WIDE
(≥500px), MULTI-LINE, TAILED bubble specifically — the exact combination that shipped untested —
and asserts something about outline smoothness/wobble bound and tail-width proportionality, not
just bake-determinism.

**(c) Real re-render + real frame extraction is the closing proof, not unit tests alone.** Per this
project's standing practice, the closing SOW must re-render at least one fixture containing both a
short and a wide/multi-line tailed bubble, extract real frames from the real output mp4 the same
way this ruling's own investigation did, and visually confirm the wobble/tail defect is gone —
unit-test green alone does not close this ruling, exactly because the existing unit suite already
had green tests while this defect was live in production renders.

**(d) Once the fix lands, ALL previously-rendered episodes and fixtures containing speech bubbles
must be re-rendered.** The operator's own instruction is explicit: this is not a fix-forward-only
item. A full re-render sweep is authorized and required as part of this ruling's own closure, not
deferred to a separate future decision.

## 2 — what this does not decide

Whether the fix touches `SpeechBubble.tsx`'s consumption of the geometry functions, or is fully
contained within `organicBubbleGeometry.ts` itself, is an implementation call for the stream.
Whether wobble-amplitude and tail-width fixes ship in one SOW or two is also the stream's call —
this ruling requires both problems solved before closeout, not a particular filing shape. Whether
the required re-render sweep runs as one dispatched stream or is batched/parallelized across
several is Master's ordinary dispatch call, not fixed here.

— ducktyper Master (AGENT, RULING-206), 2026-08-17
