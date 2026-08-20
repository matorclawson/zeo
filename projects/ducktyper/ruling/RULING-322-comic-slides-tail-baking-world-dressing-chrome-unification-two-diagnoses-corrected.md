---
ruling: "322"
title: "Sparring's comic-slides tail/world-dressing/chrome review, relayed by the
  operator, independently pixel-verified against the CURRENT trunk render (2026-
  08-20, ducktyper@6f670cb0) before filing -- not transcribed on trust. CONFIRMED
  real, with measurement: S1/S4 bubbles carry NO tail at all (a genuine authoring
  gap, distinct from the review's own framing); S2's two speech bubbles
  geometrically overlap (outlines cross at a real X-junction, near-zero
  separation); S3's tail tip lands on the sweater/torso, not the mouth (113px
  from mouth vs 60px from torso). CORRECTED, not merely relayed: the review's own
  'S1/S4 bubble occluded by the speaker's own sticker' claim is REFUTED by direct
  pixel measurement (the bubble's own outline is fully intact and continuous,
  separated from the character by a real background gap -- the defect is 'no tail
  exists', not 'the character draws over the bubble'); the review's own 'S3 tail
  is an UNSTROKED white wedge' claim is REFUTED (every one of the wedge's 142
  boundary pixels has a stroke pixel within 2px -- the tail geometry is fully
  inked, only its TARGET point is wrong). Adopts the review's own prescribed
  fix (bake bubble+tail as one unioned, perturbed polygon; validate the BAKED
  polygon, not a pre-bake rect; H13 minimum-tail-length as a real hard filter)
  because it independently explains and would fix all three CONFIRMED defects,
  even though two of the review's own diagnostic claims about the CURRENT
  symptom were wrong. Charters world-dressing (S3/S4 cream voids, a real,
  independently-confirmable defect) and chrome unification with covers as
  real, separate, sequenced work -- both adopted as sound design proposals,
  not independently pixel-verified against a live render the way the tail
  defect was, since they describe a target state rather than a claim about
  what current pixels show"
authority: sparring
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: "operator, live in-session 2026-08-20"
created: 2026-08-20
updated: 2026-08-20
landing_commit: self
binds: [comic-slides-bubbles]
binds-class: stream
conformance: "the next comic-slides-bubbles SOW carries a real ledger entry
  against §1's dispatch order item 1 (the bake-and-validate-baked-polygon
  fix, H13, the stale-layout hash assertion), each proven against a fresh
  re-render of the 974-fixture, with the SAME pixel-measurement discipline
  this ruling itself used (connected-component/boundary tracing against
  real pixel data, not a visual description) -- S1/S4 must show a real,
  measured tail geometry; S3's tail tip must land within the head/mouth
  region, not the torso; S2 must show a real, measured gap between the two
  bubble footprints, not merely an assertion of 'zero overlap.' World-
  dressing and chrome-unification items may be separately, later chartered
  follow-on work per this ruling's own §3 sequencing, not silently folded
  into item 1's own scope."
genre: ruling
---

# RULING-322 — the tail-baking fix is adopted; two of the review's own diagnoses are corrected first

## 0 — provenance and the verification this ruling itself performed before filing

This ruling's content is Sparring's review, relayed by the operator, in
the same channel-shape as `RULING-316`/`317` earlier this session. Unlike
a bare relay, Master did NOT file this on trust: before writing a single
word of ruling text, Master dispatched a dedicated, pixel-level
measurement pass (connected-component labeling over the real rendered
PNGs at `~/Documents/SA_Media/renders/comic-slides/974-fixture-profrod-
one-register-slides/`, current trunk `ducktyper@6f670cb0`, rendered fresh
this same session) against each of the review's own three specific,
checkable claims about S1/S2/S3/S4's current rendered state. Two of the
three were found, by measurement, to have gotten the DIAGNOSIS wrong
while correctly identifying that SOMETHING is wrong. This is recorded
plainly, the same discipline `RULING-315`/`317` already established this
session for correcting this seat's own prior work — a relayed review
deserves the same scrutiny, not less, because a wrong diagnosis chartered
as fact would send an implementing stream chasing the wrong mechanism.

## 1 — what the pixel measurement actually found, claim by claim

**S1/S4, claimed: "bubble occluded by the speaker's own sticker, no
tail."** Measured: **REFUTED (occlusion) / CONFIRMED (no tail).** The
bubble's own outline stroke is a single continuous, unbroken connected
component (S1: 2554px, closed curve; S4: 2723px, closed curve) — nothing
overwrites or breaks it. The character sticker sits beside the bubble
with a real background gap (S1 minimum edge-to-edge ≈ 4.5px, confirmed by
direct pixel dump: white highlight → black stroke → black stroke →
panel-background pixels → character halo, i.e. genuine space, not
overwritten ink). **But no tail wedge exists anywhere on either bubble's
own boundary** — the shape is a plain rounded blob with no triangular
protrusion connecting toward the character. The real defect is
"the tail was never drawn," not "the character draws over the bubble."

**S3, claimed: "tail is an unstroked white wedge pointing at the
sweater."** Measured: **REFUTED (unstroked) / CONFIRMED (wrong target).**
The tail wedge is a real, separate, connected shape (630px, positioned
with a real 5px gap from the bubble body and 2.8px gap from the
character) — and **every one of its 142 boundary pixels has a stroke
pixel within a 2px radius**; the wedge is fully inked on every edge, the
same as the rest of the bubble's own outline. What IS real: the tail's
own tip lands at a point 113px from the mouth's own center but only 60px
from the sweater/torso's own centroid — inside the sweater's own bounding
box, 21px below its collar line. The geometry is correctly stroked; its
TARGET is wrong.

**S2, claimed: "H3 bubble overlap ships unchanged."** Measured:
**CONFIRMED.** The two bubbles' own outlines geometrically cross at a
real X-junction point; their footprints collide with near-zero (single-
stroke-width) separation along the shared boundary — the signature of two
independently-drawn closed shapes whose true silhouettes intersect, not
two bubbles authored with a real gap or tail. This matches `RULING-318`'s
own already-filed finding exactly: S2 resolves via the pre-existing
legacy `placeBubble` path, untouched by this session's own H3/H4/H5
landing (`comic-slides-bubbles-SOW-15`), so an unresolved overlap on this
specific slide is expected, not a surprise — but it is real, and the
review is right to name it as still open.

## 2 — the fix is adopted anyway, because it independently explains and closes all three real defects

The review's own prescribed mechanism — bake bubble outline and tail as
ONE unioned, periodically-perturbed closed polygon before any hard-filter
validation runs, add `H13` (minimum tail length, a real hard filter that
discards a candidate whose bubble sits so close to the speaker no visible
tail exists rather than rendering a tail-less bubble), and re-validate
the BAKED polygon a second time after baking, not merely the pre-bake
rect — is adopted as written, `§1.2`/`§1.3` of the review's own text,
because it is the correct fix regardless of which specific diagnostic
framing motivated it:

- It makes the CONFIRMED S1/S4 defect (no tail exists) structurally
  impossible: a candidate close enough to the speaker to produce a
  degenerate/absent tail is discarded by `H13` before it can ever render,
  rather than shipping tail-less.
- It makes the CONFIRMED S3 defect (tail tip mistargeted) impossible by
  construction: `§1.2`'s own union algorithm computes the tail tip via
  `clipToBoundary(p(C, i), mouth, inflate(headHard, gutter))` — the tip
  aims explicitly at the mouth and stops at the head-exclusion boundary,
  never at a body/torso projection point, which is exactly the mechanism
  this session's own `RULING-317` §2 already traced as the general
  category of defect (validating a plain rect while a different, later
  step computes the real geometry) — this is that same root cause,
  recurring in the tail specifically.
- It does NOT, on its own, fix S2 — the review's own text says so
  explicitly (`§1.3`: "S2 must be re-solved through this path; its
  current H3 overlap indicates the two-shot never re-entered the
  solver"), and `RULING-318` already named this as real, separate,
  chartered-forward work (migrating the two-speaker case off the legacy
  `placeBubble` path). This ruling does not re-open that disposition —
  it restates it, because the review independently arrived at the same
  conclusion from a different angle.

This is directly analogous to `RULING-315`'s own finding this session
(a wrong citation attribution did not undermine the correct underlying
fix) and `RULING-317`'s own correction of a relayed diagnosis (H3 being
a stub, not a timing bug, while the H2/H9 order-of-operations diagnosis
was independently confirmed correct) — a diagnosis can be wrong about
WHY something looks broken while being right about WHAT to build to fix
it, and this corpus's own discipline is to correct the former without
discarding the latter.

## 3 — world dressing and chrome unification: adopted as design proposals, not independently pixel-verified

`§2` (world dressing: S3/S4 render as cream voids with faint watermarks;
the fix routes the SAME relevance/DPP/`resolve()`/H8 machinery already
used for character placement, applied at slide scope) and `§3` (chrome
unification: adopt the covers system's own chrome descriptor — category
label, `FILE №`, wedge, brass diagonal — as one shared `@sa/brand` export
consumed by both `covers` and `comic-slides`, replacing the current
default-UI-kit header/footer/CTA) are both adopted as sound, real design
work — but NOT independently pixel-verified the way the tail defect was,
for a different reason than a relay-trust gap: they describe a TARGET
state and a proposed mechanism, not an empirical claim about what current
pixels show that could be measured true or false. The cream-void
observation itself (S3/S4 lack a real world) is directly, visually
confirmable by anyone looking at the current renders and is not disputed.

## 4 — the ruling

1. **The tail-baking fix (review §1) is ADOPTED, exactly as specified**:
   one unioned baked polygon per bubble (outline + tail, perturbed as one
   shape); `H13` as a real hard filter (`dist(tailBase, tailTip) ≥
   0.035·W`); the baked polygon re-validated through the hard-filter set
   a second time after baking, not merely the pre-bake rect; a
   `stale-layout` build-error assertion (a slide whose spec changed but
   whose solver-output hash didn't is a build error).
2. **Two of the review's own diagnostic claims are CORRECTED, not
   adopted as written**: S1/S4's defect is "no tail exists," not
   "character occludes bubble" — the fix (§1 above) still closes it, but
   an implementing stream should not go looking for a z-order/occlusion
   bug that isn't there. S3's tail geometry is fully stroked; only its
   target point is wrong — an implementing stream should not go looking
   for a missing outline-stroke pass.
3. **S2 remains real, open, already chartered** (`RULING-318`,
   `RULING-307` §2's own long-deferred "step 3") — this ruling adds
   independent corroboration, not a new charter.
4. **World dressing (review §2) and chrome unification (review §3) are
   ADOPTED as real design proposals**, sequenced AFTER item 1 per the
   review's own `§5` ordering, and after `§4.2` (expression/variant tag
   files — already the corpus's own oldest-named unlanded item on this
   fixture, restated by the review, not new) — the review's own `§6`
   failure-mode list is correct that shipping visual polish on a cast
   that never emotes is the wrong order, and this ruling does not
   reorder it.
5. **The z-order law (review §1.1: bubbles always above every character
   plane) and the render-computes-no-geometry constraint (a grep-assert,
   same discipline `resolve()` already uses per `RULING-310`) are
   ADOPTED** as real, testable constraints for the implementing stream to
   land alongside the baking fix — not deferred.

## 5 — what this does NOT do

Does not fault the relayed review for its two wrong diagnostic claims —
a review working from a different render pass, or from a less granular
visual read, arriving at "something is wrong here" without pixel-level
measurement is a normal, expected gap this ruling's own verification
step exists to close, the same as `RULING-315` did not fault Master's own
prior citation error as bad faith. Does not relitigate `RULING-318`'s own
S2 disposition. Does not charter `§4.2` (expression/variant tags) as new
work — it is already the corpus's own standing, named, unlanded item,
restated here for sequencing only. Does not mandate the review's own
exact 1-day/half-day/1-day/1-day/quarter-day sequencing estimates as
binding — an implementing stream states and justifies its own real
timeline, same as every dispatch this session.

## CHANNEL AUDIT

Before writing this ruling, Master dispatched a dedicated pixel-
measurement pass (connected-component labeling, boundary-stroke checks,
and direct coordinate distance measurement, not a visual description)
against the review's own three specific, checkable claims, using the
CURRENT trunk render (`ducktyper@6f670cb0`, rendered fresh this session,
confirmed via file timestamp to postdate every relevant merge). Two
claims were found wrong in their diagnostic framing while correctly
identifying a real underlying problem; both are corrected here, in the
ruling's own text, rather than filed as fact and left for an implementing
stream to discover the discrepancy on its own. The two design-proposal
sections (world dressing, chrome unification) are named explicitly as
NOT having received the same empirical verification, because they are
not empirical claims — this distinction is stated so a future reader does
not assume uniform verification confidence across every section.

— DUCKTYPER SPARRING (relayed via operator, independently pixel-verified
and partially corrected by Master), 2026-08-20
