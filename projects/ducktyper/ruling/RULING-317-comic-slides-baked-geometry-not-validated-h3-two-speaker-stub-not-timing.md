---
ruling: "317"
title: "Sparring's mechanical review of the four post-RULING-313 974-fixture
  slides (edge-stroke traces, character-height measurement, region crops): the
  x-slot/staging model genuinely holds (heads clear, bubbles in the upper
  band, S1/S4 measure 0.53*H mid-lane exactly as resolve() should produce, S1
  now has a real grounded world) -- but FIVE hard-constraint violations
  shipped anyway. Root cause CONFIRMED by Master's own independent pipeline
  trace, file:line cited: the solver's H1/H2/H9-H12 checks validate a
  bubble's plain, unperturbed, zero-stroke rect (packages/comic-primitives/
  src/layout/solver.ts's own runHardFilters); the bubble's ACTUAL rendered
  geometry -- outline wobble (margin+jitter measured 14-33px beyond the
  rect), stroke, and the tail's own full polygon (reachable 88px beyond the
  box) -- is computed entirely AFTER the solver picks a winner, in
  OrganicBubbleBody/boxOrganicPath, and is never re-validated. So a candidate
  that legally passes H2 (frame_safe) can render with its actual outline
  crossing the frame border, exactly as S1/S3 show. ONE CORRECTION to
  Sparring's own diagnosis, verified independently before filing: S2's bubble
  overlap is NOT the same order-of-operations bug -- checkH3 (bubble_i
  overlaps bubble_j) is a documented, UNCONDITIONAL no-op stub dating to
  RULING-307 s2, explicitly scoped out as two-speaker work never yet landed,
  not a timing defect introduced by this dispatch. The fix for H2/H9 is
  order-of-operations (validate baked polygons); the fix for H3/H4/H5 is
  landing the two-speaker constraints that were always chartered but never
  built. Also charters: effect-text collision with the head (a predicted
  failure per spec s5), a scale-ceiling breach at S3 (0.74*H against a
  0.60*H near-lane cap), an unlaned floating prop (the 'grey-card' failure
  class recurring in new form), tag-driven variant/expression (oldest
  unlanded item, S1 ships smiling instead of frowning at 'busy board'), and
  two minor tuning items (far-lane prop fade reads as an error not depth;
  a prop cut mid-object at the frame edge needs the same fully-in-or-out
  rule stickers already have)"
authority: sparring
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: "operator: live in-session 2026-08-19, relaying a second
  Sparring review round run outside this session's own peer-session channel"
created: 2026-08-19
updated: 2026-08-19
landing_commit: self
binds: [comic-slides-bubbles]
binds-class: stream
conformance: "the next comic-slides-bubbles SOW carries a real ledger entry
  against this ruling's own dispatch order (see §5): items 1-4 first
  (baked-geometry validation, effect-text through the solver, post-resolve
  scale enforcement, every prop through resolve()), each proven against a
  fresh re-render of the 974-fixture batch, viewed directly -- S2 showing
  zero bubble overlap, S1/S3 bubbles fully inside frame_safe as rendered
  (not as an unperturbed rect), S3 at or under its archetype's own scale
  cap, zero unlaned floating props. Items 5-6 (variant/expression tags,
  far-lane fade tuning) may be separately chartered follow-on work, named
  as such rather than silently folded in or silently dropped."
genre: ruling
---

# RULING-317 — the staging model holds; validation runs on the wrong geometry

## 0 — provenance, stated plainly (same discipline as RULING-316)

This ruling's content is Sparring's review, relayed by the operator in this
session rather than arriving via the peer-session-files-to-org-main channel
`RULING-314`/`315` used. Unlike `RULING-316`, Master did NOT file this one on
relay alone: the central mechanical claim (post-solver perturbation is
unvalidated) was independently re-traced by Master through the real pipeline,
file:line cited in §2, BEFORE filing — because this claim, if wrong, would
charter real engineering effort against a misdiagnosis, the exact failure
`RULING-315` caught in Master's own prior work. One part of Sparring's own
diagnosis did not survive that independent check and is corrected in §3,
named plainly as a correction, not silently absorbed.

## 1 — what genuinely landed, confirmed by measurement

Sparring measured the real re-rendered `974-fixture-profrod-one-register-
slides` batch (the same batch `RULING-315` reviewed for the x-slot fix)
directly, not by eye alone: edge-stroke traces past the panel border,
character height from hair-top to boot-bottom, crops of three suspect
regions. **The staging model's core promise holds — this is the first batch
where it does.** Heads clear on all four slides. Bubbles sit in the upper
band. S1/S4 measure `0.53·H` with feet at `y≈0.655·H` — exactly the mid-lane
derivation (`0.60` scale, feet near `0.68·H`), confirming `resolve()` is
producing screen coordinates as designed. S1 now has a real world: grounded
props, behind the character, on a floor line — the fixture that used to be a
grey card over a sweater now reads as a room. Two-shot reading order holds.
Header, footer captions, progress dots, CTA bar all correct. Archetype
variety is real (≥3 across the four slides).

This is worth saying plainly and separately from the defects below: the
`RULING-310`/`312`/`313` work is not undone or cast in doubt by this ruling.
It is confirmed working at a structural level none of the prior verification
rounds tested this precisely.

## 2 — the real root cause of the frame_safe/H9 violations, independently confirmed

Sparring's own diagnosis: hard filters validate rects; the renderer draws
perturbed outlines plus tails; the fix is "hard filters run on the final
baked polygons." **Master independently re-traced this claim through the
real pipeline before filing** (an Explore-agent dispatch, read-only, no code
changed) and confirms it exactly, with sharper numbers than the review
itself states:

- `solveSlide()` (`packages/comic-primitives/src/layout/solver.ts:1091-1119`)
  runs `runHardFilters` (line 829) — including `checkH2` (line 632,
  `boxContainsBox(safe, b.rect)`) and `checkH9` — against `b.rect`, a plain
  axis-aligned box with **zero concept of stroke width or outline
  perturbation.**
- `solverBridge.ts`'s `trySolveSingleSpeakerPanel` (lines 251-332) and
  `layoutToBubblePlacement` (line 180) carry that same unperturbed `rect`
  forward unchanged — no geometry is perturbed at this stage either.
- **Perturbation happens for the first time entirely after the solver has
  already picked a winner**, inside `OrganicBubbleBody`
  (`organicBubbleBody.tsx:147-352`), which calls `boxOrganicPath()` (line
  245) → `buildAnchors()` (`organicBubbleGeometry.ts:570-618`). Anchors sit
  at `baseRadius = boxReach + margin` (margin defaults **14px**, line 1575)
  plus up to **12px more wobble** (`WOBBLE_MAX_PX`, line 341). The module's
  own comment (organicBubbleBody.tsx:266-271) states measured shoulder
  vertices land **11.6–21.8px outside the nominal box** on real fixtures.
  Stroke (`strokeWidth = 2.5px` default, line 155) draws on top of that,
  inside an explicitly `overflow: visible` SVG wrapper (line 316) — nothing
  clips the bulge back to `rect`.
- The tail is worse: `checkH9` gates only the tail's **base point** against
  the frame edge gutter. The tail's actual rendered polygon
  (`buildTailedControlPoints`/`bowedTailEdge`,
  `organicBubbleGeometry.ts:663-904`) is built in the same post-solver call,
  reachable **88px beyond the box** (`TAIL_REACH_MAX`, line 349), and is
  never re-checked against frame_safe or against the other bubble/character
  at all.

**Verdict: Sparring's own H2/H9 diagnosis is correct, and the real margin
of error (14–33px of wobble+margin, 88px of tail reach) is far larger than
the review's own framing suggested** — this is not a narrow edge case, it is
the expected, designed behavior of `OrganicBubbleBody` running with zero
awareness that a solver already validated a *different*, smaller shape.

## 3 — ONE CORRECTION: S2's bubble overlap is not this same bug

Sparring's own text calls all five violations "one bug, five symptoms" and
files S2's bubble-overlap (H3) under the same order-of-operations diagnosis.
**Independently checked before filing, and this is not accurate.**
`checkH3` (`solver.ts:645-648`) is not a rect-vs-perturbed-polygon timing gap
— it is a **documented, unconditional no-op**:

```
function checkH3(): HardCheckResult {
  // H3: bubble_i ∩ bubble_j ≠ ∅ — inter-bubble overlap, two-speaker only.
  return { id: "H3", passed: true };
}
```

The file's own header (lines 34-38, dating to `RULING-307` §2) states this
plainly: two-speaker constraints (H3/H4/H5) were chartered from the start
and deliberately never built — "kept as real functions (not deleted) so the
interface doesn't need reshaping when step 3 lands." S2 is a two-shot
(two-speaker) slide. Its bubble overlap is not a regression introduced by
perturbation timing; it is the **expected, always-known consequence of a
constraint that has never been implemented for the exact case that needs
it.** H4 (tail-crossing) and H5 (reading order) are the same category —
real, named, stubbed since `RULING-307`, not touched by any dispatch since.

This distinction matters for the fix: H2/H9 need an order-of-operations
change (validate the polygon that actually ships). H3/H4/H5 need the
two-speaker constraints to be WRITTEN, which is real, separately-scoped
work RULING-307 always intended and no dispatch has yet done — landing it
is not "fix the timing bug," it is "build the thing."

## 4 — the other four findings, as Sparring reported, unverified independently but not disputed

Master did not independently re-trace these before filing (time/effort
trade-off, named honestly rather than silently assumed equivalent to §2's
own independent confirmation):

- **Effect text over the head (S3, `CHALK!`).** Spec §5 predicted exactly
  this failure mode in advance — worth taking seriously precisely because it
  was anticipated, not discovered by accident.
- **Scale ceiling breach (S3, measured `0.74·H` against a `0.60·H` near-lane
  cap).** Sparring's own read: "whatever produced that number wasn't the
  lane table" — either the archetype cap isn't enforced post-`resolve()`, or
  a second scale path exists. Worth the next dispatch's own direct
  investigation before assuming either branch of that guess.
- **Floating prop (S3, a medal at chest height with no lane, no ground).**
  Named as "the grey-card class, back in a new costume" — the same failure
  shape `H8`'s own comment (`solver.ts`, near line 700) already names as a
  known risk category. A grep-based structural test was proposed in the
  original staging spec (§7) specifically to catch exactly this and did not
  catch it here.
- **Standing-neutral variant/neutral expression on all four slides,
  unchanged from before this dispatch.** The fixture's own scripted line
  ("Your board looks busy...") calls for a frown-and-point per the layout
  spec's own named example, and shipped smiling. Named as "the oldest
  unlanded item on this product," not new to this round.

Plus two minor, tuning-class items, explicitly not urgent: tail tips landing
at the top of the hair rather than mouth-side (the `RULING-315` tail-terminus
finding, on this batch too — same defect, independently reported a second
time from a different measurement); far-lane props faded to ~40% opacity
reading as a render error rather than depth; a prop cut mid-object at the
frame edge, needing the same fully-in-or-fully-out rule character stickers
already have.

## 5 — the ruling: dispatch order

1. **Filters run on baked geometry.** Insert the perturbation/stroke/tail
   construction BEFORE hard-filter validation, or equivalently inset every
   validated rect by (perturbation amplitude + stroke width) and validate
   the tail's own full polygon, not just its base point — the same
   discipline `H1`/`H6`/`H7` already apply to bubble/character rects,
   extended to what the renderer actually draws. Re-render this fixture; S1
   and S3's bubbles must be measured (edge trace, not boolean) fully inside
   `frame_safe` as rendered.
2. **Effect text through the solver** — not a separate placement path (spec
   §5's own instruction, restated because it was not followed).
3. **Scale enforced post-`resolve()`** — S3 to `≤0.60·H` or a legitimate
   head-and-shoulders crop, whichever this dispatch's own investigation into
   the "second scale path" question finds correct.
4. **Every prop through `resolve()`** — an unlaned, ungrounded prop
   (the medal) becomes a build error, not a silent render.
5. **The two-speaker constraints (H3/H4/H5) get built**, not just retimed —
   see §3. S2 must show zero bubble overlap and correct tail-crossing
   behavior as a REAL check, not a stub returning `true`.
6. Variant/expression tag-driving and far-lane fade tuning — real,
   chartered, lower priority, may be separately dispatched.

Items 1-4 share one principle stated four ways, per Sparring's own framing:
nothing ships that the solver did not approve in its FINAL, actually-
rendered form. Item 5 is a distinct, longer-standing gap this ruling
surfaces clearly rather than folds into the same fix.

## 6 — acceptance for the re-render

All four slides pass H1-H12 measured against baked polygons (not
unperturbed rects). Zero effect-text/head intersections. Every character at
or under their archetype's own height cap. Zero props without a lane. At
least two non-neutral expressions across the four, with S1 specifically
frowning at the busy board per its own scripted line.

## 7 — what this does NOT do

Does not revert or cast doubt on `RULING-313`'s own x-slot fix, `RULING-315`'s
own endorsement of it, or the ground-plane/lane mechanics `RULING-310`
landed — §1 confirms all of it independently holds at the structural level.
Does not charter H3/H4/H5 as "the same bug" as H2/H9 — §3 corrects that
attribution explicitly. Does not mandate a specific implementation shape for
any of items 1-5; the next dispatch states and justifies its own design
choice, same discipline as every prior comic-slides dispatch this session.

## CHANNEL AUDIT

Section 2's own central mechanical claim (post-solver perturbation is
unvalidated) was independently re-traced by Master through the real
pipeline via a read-only Explore dispatch BEFORE this ruling was filed —
file:line citations above are Master's own confirmation, not a restatement
of the relay. Section 3 is a correction Master made to Sparring's own
diagnosis after that same independent trace showed `checkH3` is an
unconditional documented stub, not a timing-sensitive check — named plainly
as a correction to a relayed ruling's own text, the same discipline
`RULING-315` applied to Master's prior citation error. Section 4's four
findings were not independently re-traced before filing (stated honestly,
not silently treated as equivalent-confidence to §2). No claim in this
ruling is presented as pixel-measured by Master; §1's measurements are
Sparring's own, attributed as such.

— DUCKTYPER SPARRING (relayed via operator, filed and independently verified
in part by Master), 2026-08-19
