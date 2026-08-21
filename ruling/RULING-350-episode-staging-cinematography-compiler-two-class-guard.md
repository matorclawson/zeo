---
ruling: "350"
title: "Episode staging & cinematography, amending RULING-342. Frame-
  verified by a dispatched stream against the current 004-skill-tool-
  boundaries render, independently re-confirmed by Master on the same
  bytes: the bottom-heavy/empty-top composition is real (~70% of
  content below y=1350/1920), and frame 20 (explain-13) carries a real,
  worse-than-described defect -- Rod's own bubble tail forks and
  converges exactly at his face, bisecting it -- confirmed directly.
  TWO of the review's own claims do NOT reproduce and are struck, not
  carried forward: Quackster is NOT occluded on frame 05 (no bubble
  anywhere near him), and the review's central diagnostic claim
  ('bubble anchor computed before text measured') is FACTUALLY WRONG
  against current code -- both bubble pipelines already measure real
  text before generating placement candidates, contradicted by
  bakeBubble.ts's own inline comment. The review's framing-constants/
  band-plan section is confirmed to be substantially a RE-DISPATCH of
  RULING-342 SS B/C, which remain UNLANDED (InfoProp: zero references
  anywhere in the repo; the band plan: one decorative-asset code
  comment, not a system; dressSlide: never existed under that name) --
  re-affirmed, not superseded, with new numeric framing constants
  added. The lane/depth model, blocking compiler, and camera system are
  genuinely NEW proposals, doctrine-consistent with RULING-337's
  deterministic-compiler-over-authored-IR precedent, and confirmed to
  have substantial real, reusable infrastructure already in code
  (Lane/GroundPlane in packages/core/src/staging.ts; CameraDispatcher's
  existing single-transform camera; computeDestinationOffset's existing
  walk/kinematics primitive) -- genuinely incremental, not a rewrite.
  RULES: the H15 head-intersection check extended to tail geometry (the
  real frame-20 defect); RULING-342 SS B/C re-affirmed with added
  framing constants and a void-band assertion; the lane model, blocking
  compiler (with Sparring's composition-class/semantic-class guard,
  binding), and camera system adopted as charters; prop-reaction
  coupling and the 60-90s length ceiling deferred pending a scope
  decision (the length call is the operator's content-cadence decision,
  not a technical one, and the chaptered-master idea is conditional on
  a long-form home existing, not built speculatively)."
authority: master
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: "operator, 2026-08-21: relayed a technical review titled
  'the episode gets a director' answering the operator's own closing
  question ('it's beautiful but I struggle to watch 2.5 minutes') with
  a staging & cinematography compiler proposal. Binds on operator
  authority per SPARRING-HANDOFF-2026-08-21 s3.4 -- no provenance query
  owed -- frame-verification mandatory and performed: a dispatched
  stream independently verified frame-level and code-level claims
  against real bytes and real source, and this seat independently
  re-confirmed the two most load-bearing findings (the tail-through-
  head defect, the false Quackster claim) directly on the same render
  files before ruling. Sparring (org-2d) separately engaged for
  architectural read; filed SPARRING-REVIEW-PULP-COVER-HUD-SKILL-
  DIRECTOR-2026-08-21, endorsing the IR-authors-what/compiler-derives-
  how split as a direct extension of RULING-337's own precedent, with
  one binding guard (the composition-class/semantic-class rule, SS4
  below) adopted verbatim."
created: 2026-08-21
updated: 2026-08-21
landing_commit: self
folds_into: projects/ducktyper/sow/rasa-episode/
conformance: "Fix conforms when: (1) H15 (RULING-337) evaluates full
  baked tail geometry, not just bubble-body-vs-head, and frame 20's
  tail-through-head defect is gone on a fresh render; (2) RULING-342 SS
  B (InfoProp, wall-board first) and SS C (dressSlide/laneTint reuse,
  band plan) actually land in code -- not just re-specified again --
  with the new numeric framing constants (floor 0.82*H, horizon
  0.45*H, near-lane character height 0.30-0.36*H) and a void-band
  assertion (upper band must contain the info prop or ceiling props on
  every interior shot); (3) episodes consume @sa/core's existing Lane/
  GroundPlane model (not a reinvention) with >=2 lanes in use and at
  least one on-camera lane cross on a sampled render; (4) the blocking
  compiler is classified per SS4's two-class rule before any rule
  ships, semantic-class rules never guess without an explicit IR field
  or a neutral/fail-visible fallback, and motion coverage >=0.7 is
  asserted, not reviewed; (5) the camera system extends the existing
  CameraDispatcher with the named shot grammar and >=12 camera events
  at 2-5s ASL on a sampled render; (6) prop-reactions and the length
  ceiling remain UNDISPATCHED until Master or the operator makes the
  scope call named in SS6."
binds: [rasa-episode]
binds-class: stream
genre: ruling
---

# RULING-350 — Episode renderer: staging & cinematography (amends RULING-342)

## Provenance

An operator-relayed technical review answering the operator's own closing complaint
("beautiful but I can't watch 2.5 minutes") with a diagnosis: the episode renderer has no
director. Per the standing rule, this lands on operator authority, no provenance query
owed — but frame-verification against real bytes was mandatory and was performed by a
dispatched stream, independently re-confirmed by this seat on the same files before
ruling. Sparring separately reviewed the architectural split (IR-authors-what vs.
compiler-derives-how) and its cosign is adopted in §4.

## Verification — confirmed, refuted, and corrected, named precisely

**Confirmed, independently, by both the stream and this seat directly:** the bottom-heavy
composition is real — roughly 67–75% of drawn content sits below y=1350/1920 across the
five named frames (an edge-density measurement, not the review's own metric, which did not
reproduce at the review's claimed magnitude but confirms the same conclusion). Floor-line
and character-height numbers are close to the review's claim (torso ~0.82–0.92·H, visible
character span ~0.16·H against the review's claimed 0.18·H, feet at ~0.95–0.97·H).

**A real defect, confirmed and better-named than the review's own framing:** on frame 20
(`explain-13`), Rod's own bubble tail forks into two legs that converge exactly at his
nose/mouth, visually bisecting his face. This seat viewed the frame directly and confirms.
This is worse than the review's generic "head occlusion" language — "tail-through-head,"
not a body-bubble overlap.

**Two claims independently found NOT to reproduce, struck rather than carried forward:**

1. *"Quackster's head behind his own bubble on `05`"* — **FALSE.** This seat directly
   viewed `05-hook-05.png`: Quackster is not the speaker on that frame, carries no bubble
   anywhere near him, and is fully unoccluded. The frame's one bubble belongs to Rod.
2. *The review's own central diagnostic claim for §1* ("position is chosen against a
   nominal bubble, then the measured text inflates the real one over the speaker's head...
   nothing may compute a bubble anchor before the text is measured") — **factually
   incorrect against the current codebase.** Both bubble pipelines
   (`packages/core/src/bubblePlacementUtils.ts` and `packages/comic-primitives/src/bubble`
   `bakeBubble.ts`) already measure/wrap real text via
   `estimateBubbleSize`/`estimateContentWidth` BEFORE generating any placement candidate —
   `bakeBubble.ts` states this inline in its own comments. **The review's proposed fix
   describes what the code already does.** This ruling does not adopt "anchor-from-estimate"
   as the mechanism of the confirmed frame-20 defect; the real cause is scoped in §1 below.

## 1 — The confirmed frame-20 defect: an H15 extension, not a re-solve

**Ruled:** RULING-337's own H15 hard constraint (bubble-vs-head-box intersection) is
extended to evaluate the FULL baked tail geometry, not only the bubble body. A tail leg
crossing the head box fails H15 exactly as the body already does. This is a small, isolated
fix, not the pipeline reordering the review proposed — the review's own §1 is REJECTED as
diagnosed; the confirmed defect is re-scoped here instead of silently inheriting a wrong
mechanism.

## 2 — RULING-342 §B/§C: re-affirmed, still owed, extended with real numbers

Independently confirmed via direct code search (not the SOW chain's own self-report):
RULING-342 §B (the `InfoProp` system) has **zero references anywhere in the repository** —
entirely unbuilt. RULING-342 §C is also unbuilt under its own name: `dressSlide` does not
exist in either comic-slides or episodes; the "band plan" exists as exactly one decorative
code comment (`worldProps.tsx:347`), not a placement system; `laneTint` is live in
episodes, but only incidentally inherited through a shared module from a comic-slides fix
(RULING-338), not something RULING-342 itself caused to land.

**Ruled: RULING-342 §B and §C are RE-AFFIRMED, not superseded.** This ruling adds the
numeric framing constants the prior ruling never specified, confirmed as a small,
well-isolated change against the existing single-source floor function
(`packages/core/src/narrativeUtils.ts` `floorLine`, `sceneEngine.ts` — already documented
as the one place sprite and bubble placement agree on the floor, so this is a constant
edit, not a scattered rewrite):

```
floor line              0.82·H   (current effective: ~0.95·H)
horizon                 0.45·H
near-lane character ht  0.30–0.36·H  (current: ~0.18·H)
```

A `void-band` assertion (the upper band must contain the info prop or ceiling props on
every interior shot) is adopted as a direct, precedented analog to RULING-338's own
already-ruled `void-slide` check — same law, new axis, not invented. Chip occupancy
(RULING-342 §D.4) is reconfirmed still live in the current render (chip touching character
in 4 of 5 sampled frames, not 5 of 5 as the review claimed — corrected for precision) and
remains owed under the same rule.

## 3 — Lane/depth model: adopted, real infrastructure exists, real migration owed

Confirmed: a real `Lane`/`GroundPlane` model already exists
(`packages/core/src/staging.ts`, far/mid/near with `feetYFraction`/`scale`/`zOrder`) and is
consumed by comic-slides today. Confirmed NOT imported anywhere in
`packages/comic-episodes/src` — episodes still run an older, explicitly-documented-as-
out-of-scope `H_STYLE`/`resolveCharacterAnchorPx` system. **Ruled: episodes migrate onto
`@sa/core`'s existing `Lane`/`GroundPlane` types** — reusing the type, not reinventing the
model — with the review's own lane table (near/mid/far, y/scale/shadow) as descriptor
data. Cross-lane scale interpolation during a walk is adopted, using the walk/kinematics
primitive confirmed to already exist (§ below), not a new animation system. Camera-parallax
between lanes (±3% on any camera move) is adopted as a cheap, optional enhancement, not a
blocking requirement.

## 4 — The blocking compiler: adopted in principle, WITH Sparring's binding two-class guard

The IR-authors-what/compiler-derives-how split is RULING-337's own precedent (panels
derived from authored content by a deterministic solver) extended one layer — confirmed
doctrine-consistent, not a departure. Confirmed real, existing infrastructure:
`computeDestinationOffset` (`packages/comic-primitives/src/characterKinematics.ts`)
already interpolates character position with easing and a walk-bob envelope, wired into
episodes — the motion primitive exists; only the rule-ordered decision of WHEN to invoke it
per beat is missing.

**Sparring's guard, adopted verbatim and binding — every compiler rule is classified
before it is built:**

- **Composition-class** (framing, lane assignment, cut timing, idle motion): a wrong guess
  is aesthetically suboptimal, never semantically wrong. Seeded deterministic derivation is
  fine; variance is harmless. The review's priority-ordered rules (new-speaker step,
  topic-shift regroup, emphasis gesture, idle law) are COMPOSITION-class and charter
  directly under this classification.
- **Semantic-class** (WHICH listener reacts, WHAT expression, emphasis attribution): a
  wrong guess asserts something about characters that nobody authored. **Rule, binding: a
  fallback is reached with less authorial intent than an explicit tag, so it carries a
  HIGHER appropriateness bar, not the same bar** — the engaged-incident law (RULING-343,
  restated and generalized by RULING-349 item 0's second confirmed instance this same
  session). Semantic-class choices derive from an explicit IR field when present; where
  absent, the fallback is constrained to neutral, single-valence options (nearest-speaker
  attention, never a bespoke emotional read) — or the compiler fails visible rather than
  guess. **The mechanism that produced this session's own brand-safety incidents (both of
  them) was exactly a compiler-adjacent silent default resolving to unreviewed semantics.
  This ruling does not authorize rebuilding that shape with a camera attached.**

The review's §4 "LISTENERS may emit a reaction pose on tagged lines (alarm, delight)" is
therefore SEMANTIC-class and must derive from an explicit IR tag or fail visible — it may
NOT default to a guessed emotional read for an unlabeled line. The motion-coverage build
metric (fraction of 2-second windows containing a blocking or camera event ≥ 0.7) is
adopted as a real, asserted gate.

## 5 — The camera system: adopted, confirmed near-complete infrastructure

Confirmed: `CameraDispatcher.tsx` already wraps a single root stage layer in one
`{transform}` (`computeCameraTransform`: push-in/pull-back/pan, gated by `cameraSpans.ts`),
with bubbles deliberately kept OUTSIDE the camera-transformed layer so text does not drift
under a move. The review's `camera = {scale, tx, ty}` proposal is close to already-shipped.
**Ruled:** the shot grammar (WIDE/MED-2/CLOSE/INSERT/MOVE) and cut rules (cut/reframe on
speaker change every 2–3 exchanges, push-in ~4% on emphasis, cut to listener on a TAGGED
reaction only — per §4's semantic-class guard, never an untagged guess, ASL 2–5s, ≤6s
without a beat change) are adopted as a beat-driven extension of the existing dispatcher,
not new architecture. Bubbles re-solve per shot, per §1's own solver discipline.

## 6 — Deferred pending a scope decision: prop reactions, the length ceiling

Both are real and plausible, neither was verified for feasibility at the depth of §2–§5.
**The length ruling (60–90s primary cut vs. the current 2.5-minute master) is the
operator's own content-cadence decision, not a technical one** — the review itself
correctly attributes its origin to the operator's own complaint. **Ruled: named and
tracked, NOT authorized for dispatch in this ruling.** The chaptered-long-form-master idea
is explicitly conditional on a long-form home (e.g. YouTube) actually existing — it is not
built speculatively ahead of that decision. Prop-reaction coupling (§6 of the review) is
real and desirable but requires its own recon pass against the demo-layer machinery
(RULING-343 §3, itself still unbuilt) before a dispatch order is meaningful.

## Dispatch order

1. H15 tail-geometry extension (§1) — small, isolated, the one confirmed live defect.
2. RULING-342 §B/§C, re-affirmed and extended (§2) — InfoProp (wall-board first) +
   framing constants + void-band assertion. This is owed work, dispatch it as such, not as
   new scope.
3. Lane/GroundPlane migration for episodes (§3).
4. Blocking compiler, classified per §4's binding guard, + motion-coverage gate.
5. Camera shot grammar + cut rules (§5), reaction cuts gated to tagged lines only.
6. Prop reactions and the length ceiling: HOLD pending Master/operator scope ruling (§6).

## Acceptance on the next episode render

Zero tail-leg/head intersections (H15 extended) on sampled beats; zero frame-edge bubbles;
no chip touching a character; RULING-342 §B/§C's own acceptance criteria, unchanged and
still owed; upper band occupied (void-band green) on every interior shot; ≥2 lanes in use
with at least one on-camera lane cross; every semantic-class compiler decision traced to
either an explicit IR field or a documented neutral fallback — none traced to a guessed
emotional read; motion coverage ≥0.7; ≥12 camera events at 2–5s ASL. Quackster/frame-05
and the review's own exact edge-clip pixel counts are explicitly NOT acceptance criteria —
they did not reproduce and are not carried into this ruling's gate.

## Channel audit

Frame-level and code-level claims independently verified by a dispatched stream and
re-confirmed a second time by this seat directly on the same render bytes before ruling.
Two claims in the review found false or factually wrong and struck plainly, not silently
dropped or silently carried forward. Sparring's architectural read is adopted in full in
§4 — the single most consequential guard in this ruling, directly derived from this same
session's own two confirmed brand-safety incidents (RULING-343's original, and RULING-349
item 0's second confirmed recurrence), named here so the episode renderer does not
reproduce the same mechanism with a camera and a compiler attached.

— DUCKTYPER Master (AGENT, RULING-206), 2026-08-21
