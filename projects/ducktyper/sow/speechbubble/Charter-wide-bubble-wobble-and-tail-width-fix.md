---
sow: speechbubble
project: ducktyper
rev: charter
n: 0
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes:
status: ACTIVE
lifecycle: WORKING
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
issue_first: true
requested_by: "RULING-288-wide-bubble-outline-wobble-and-fixed-tail-width-must-scale-with-boxW.md"
landing_commit: self
done_when: "RULING-288's own conformance clause is fully met: buildAnchors's outline wobble
  amplitude is bounded in absolute px (organicBubbleGeometry.ts ~line 554-572), tail width
  scales with boxW instead of a flat 20px cap (~lines 384-440), a new wide+multi-line+tailed
  test case is added to organicBubbleBody.test.tsx (or a sibling), at least one real fixture
  is re-rendered and real frames extracted from the actual output mp4 (same method this
  ruling's own investigation used) visually confirming the fix on both a narrow and a wide
  bubble, and all 4 standard gates green"
restaufwand: 0
genre: charter
---

# Charter — fix wide-bubble outline wobble and fixed tail width, per RULING-288

## 0 — provenance

RULING-288 measured, at bytes, a real defect distinct from the already-shipped RULING-098
(placement/reach) and RULING-104 (IR staleness): `packages/comic-primitives/src/
organicBubbleGeometry.ts`'s outline-wobble amplitude scales multiplicatively with box size (a
120px bubble wobbles ~7px, a 700px bubble wobbles ~36px) while its tail width stays pinned at a
flat `TAIL_W = 20` constant for any bubble wider than ~35px — producing the operator-observed
"wavy outline, tail merges into a blob" look specifically on wide, multi-line bubbles, while
short single-line bubbles render clean. Confirmed live in a real render
(`981-fixture-matern-residual-channels`) via direct frame extraction, and confirmed as an
untested combination — the existing `organicBubbleBody.test.tsx` suite's widest case (400px) has
no tail and is single-line.

## 1 — what this authorizes

**(a) Fix the outline wobble amplitude** (`buildAnchors`, `organicBubbleGeometry.ts` around line
554-572) so it is bounded in absolute pixels rather than remaining a pure fraction of box
half-width — e.g. `amp * baseRadius` capped by a `Math.min` against a fixed max-px term, or an
amplitude formula that grows sub-linearly with box size. Exact formula is the implementing
stream's call, justified in its SOW with real before/after wobble measurements at multiple box
widths (not just "looks better").

**(b) Fix the tail-width scaling** (`resolveDownTail`/`resolveSideTail`, lines ~384-440) so tail
base width grows with `boxW` instead of staying flat at `TAIL_W = 20` past ~35px wide. Keep a
sane min/max so the tail doesn't become absurdly wide on very large bubbles or vanish on tiny
ones — exact bounds are the stream's call, justified in its SOW.

**(c) Add real test coverage for the untested combination.** At least one new test case in
`organicBubbleBody.test.tsx` (or a sibling file) exercising a WIDE (≥500px), MULTI-LINE, TAILED
bubble — asserting something meaningful about outline smoothness/wobble bound and tail-width
proportionality, not merely bake-determinism (which the existing wide case already covers and
which did not catch this).

**(d) Real re-render + frame-extraction proof, not unit tests alone.** Re-render at least one
real fixture containing both a short and a wide/multi-line tailed bubble (the existing 981
fixture, or another that exercises both), extract real frames the same way this ruling's
investigation did (`ffmpeg -ss <t> -frames:v 1`), and visually confirm the wobble/blob-tail
defect is gone on the wide bubble while the short bubble still looks correct (no regression in
the other direction).

**(e) Full re-render sweep, authorized by RULING-288(d).** Once the fix is verified, this charter
also authorizes (and the operator's own instruction requires) re-rendering ALL existing episodes
and fixtures that contain speech bubbles — not just the proof-of-fix fixture. This may be
dispatched as this same stream's own follow-up work, or as a separate batch/parallelized
dispatch — Master's call at merge time, not fixed here. Name a concrete plan (which
episodes/fixtures, batched how) in the closing SOW even if the actual re-render sweep itself is
scoped to a follow-up dispatch.

## 2 — what this does not authorize

- No change to bubble PLACEMENT logic (`packages/core/src/bubblePlacementUtils.ts`,
  RULING-098's own territory) — this charter is about outline/tail SHAPE at a given position and
  size, not where a bubble is placed.
- No change to IR schema or tracking-location questions RULING-104 settled.
- Not a license to redesign the bubble's overall visual style (the "organic wobble" aesthetic
  itself, `edgeStyle` choices, etc.) — the goal is proportionate scaling of the EXISTING
  aesthetic across bubble sizes, not a new look.

## 3 — governance

File the closing SOW under `projects/ducktyper/sow/speechbubble/` or `spoken-bubble/` (whichever
this stream's own convention prefers — both directories exist for this project; pick one and
note why if it matters). Cite this charter and RULING-288 as authorization. `commit:` stays
PLACEHOLDER_COMMIT / not-yet-merged until a Master lands it via the standard merge ritual.

— ducktyper Master (AGENT, RULING-206), 2026-08-17
