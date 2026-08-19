---
ruling: "310"
title: "Comic slides ground-plane lanes and 1:1-first staging (Sparring's amendment to
  RULING-307): the merged single-speaker solver is CORRECT (H1 head-exclusion genuinely
  works, confirmed independently at merge time) but searches a box that is
  STRUCTURALLY TOO SMALL -- no depth/lane concept exists, so the character is always
  rendered at one large, near-camera size, leaving the solver no room to place a bubble
  without covering the body. RULING-307's own s2.2 (degrees of freedom), s2.4 (soft
  costs), and s5 (archetypes -- not yet built) are REPLACED by a world-space
  three-lane ground-plane staging model; s1/s2.3/s2.5/s3/s6 stand unchanged. A new
  format doctrine ruling: comic slides are 1:1-only, general-aspect tables retired for
  this product. ADOPTED IN FULL, amending RULING-307, dispatched to the SAME stream
  (comic-slides-bubbles) as its next real work"
authority: sparring
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: "operator, live in-session 2026-08-19, relaying Sparring's own filed
  ground-plane amendment"
created: 2026-08-19
updated: 2026-08-19
landing_commit: self
binds: [comic-slides-bubbles]
binds-class: stream
conformance: "comic-slides-bubbles's next SOW carries a done_when matching this
  ruling's s2 scope, and cites this ruling; the real S1/S3/S4 regression re-render
  (this ruling's own s3 acceptance bar) is the proof this ruling's own conformance
  checks for"
genre: ruling
---

# RULING-310 — ground-plane lanes: the solver was right, the box was wrong

## 0 — provenance and independent grounding

`RULING-307`'s own merged work (`comic-slides-bubbles-SOW-1/2`, merged `e8228c2c`) fixed
the diagnosed head-overlap defect — confirmed independently by Master at merge time,
viewing the real re-rendered S3 with zero head overlap. Sparring's own follow-up review,
against the SAME real fixture post-merge, finds a second, real, structurally distinct
defect: the bubble no longer covers the head, but now sits pinned to the frame edge,
over the character's torso, with a tail originating at the margin rather than from a
real placement near the speaker. **Sparring's own diagnosis is precise and adopted
verbatim: "the solver is correct and the box it searches is too small."** This is not a
regression of the merged work; it is the next, previously-unaddressed layer of the same
bubble-placement problem.

## 1 — independent verification of the root cause (not accepted on citation)

Read the real, merged `packages/comic-primitives/src/layout/solver.ts` directly before
adopting this ruling. Confirmed exactly what Sparring's review implies: the solver's own
`characterBox` is a SINGLE, large, fixed-size square (the solver's own header comment
cites a real example: "615x615 characterBox") — there is no depth/lane/scale concept
anywhere in the merged code. The character is always rendered at one large, near-camera
size, which structurally leaves no room in the upper frame for a bubble without either
overlapping the body or clipping the frame edge — precisely the S1/S3/S4 symptom
Sparring's review names. **This independently confirms Sparring's diagnosis is correct
down to the actual mechanism**, not just plausible from the screenshots.

Also independently confirmed: `floorTreatment`/`groundedBottomPx` are real, existing
concepts already referenced in `packages/core/src/sceneEngine.ts` and even in the
merged `solver.ts` itself — Sparring's own claim that this new staging model
"generalises the BR grounding unification" is grounded in real, already-shipped
infrastructure, not invented. `content/staging/` does not yet exist (green field,
confirmed by direct search). `ComicSlide.tsx`'s own default aspect is already `1x1`,
though `9x16`/`4x5` are currently also accepted by the same component — the "1:1 only"
doctrine ruling below is a real, deliberate narrowing of current behavior, not already
true; it must actually be enforced, not merely observed as the common case.

## 2 — the ruling, adopted in full (Sparring's own structure, preserved)

### 2.1 Format doctrine (new, binding)

Comic slides: **1:1 primary, no secondary aspect.** Animated episodes and HUD shorts
keep their own existing aspect doctrine, unchanged. Comic-slide archetypes, scale
tables, and slot geometry are authored for 1:1 ONLY — general-aspect tables are
explicitly retired for this product, not merely deprioritized. A future 4:5 variant, if
ever built, is derived from 1:1 by extending the bubble band — named as explicitly out
of scope now, not silently implied.

### 2.2 Staging doctrine (new, binding, replaces RULING-307's own now-superseded
sections)

The screen-space 3×3 grid for character placement is RETIRED. Characters are placed on
a world-space ground plane with three discrete depth lanes (`far`/`mid`/`near`); screen
position and scale are DERIVED from `(lane, xSlot)`, never authored directly. **The
binding architectural rule, restated because it is the actual fix**: `resolve(lane,
xSlot, anchors, plane)` becomes the ONLY producer of a character's screen coordinates —
no `position` field exists anywhere in the slide IR. This is what makes a floating
character or a front-of-character prop structurally unrepresentable, the same
"impossible by construction" discipline `RULING-307` itself already established for
head-overlap.

Isometric projection is explicitly NOT adopted for characters (the current PNG cast is
front/three-quarter and will not sit correctly on an iso floor) — reserved for 2.5D
props only, and named as a natural fit if the cast is ever re-authored as vectors,
without requiring this model to change.

Ground-plane geometry (horizon at `0.34·H`, three lanes at `0.55/0.68/0.85·H` with
scales `0.35/0.60/1.00`, five x-slots at `0.12/0.31/0.50/0.69/0.88·W`) and the new hard
constraints (H9-H12: tail-not-at-frame-edge, bubble-never-in-lower-band, body-overlap
capped at 35% not merely costed, same-lane speakers ≥1 slot apart) and the revised
soft-cost formula (eight terms now, lane-aware ratio band and lane-preference terms
added) are ALL descriptor data (`content/staging/ground-plane.yaml`) or the solver's own
pure logic — none of it authored as magic constants, per this whole corpus's own
standing discipline on threshold values.

### 2.3 1:1 archetypes (new, replaces RULING-307's own not-yet-built §5)

Six archetypes (`establishing`/`bubble-over`/`bubble-beside`/`two-shot`/`reaction`/
`cta`), each fixing lane(s), an x-slot pattern, a bubble-zone preference, and a
character-height target. Concretely names how this fixes the reviewed batch: S1/S4
become `bubble-over` at mid lane (character at 0.42·H, bubble in the upper band); S3
becomes `establishing`/`bubble-over` at far/mid with a wide upper-band bubble; S2
(two-shot, already working) is unchanged. Carousel-level rules (slide 1 as thumbnail,
tag-driven expression, a DPP over `(archetype, variant, lane, x-slot)`) restate
`RULING-307`'s own already-adopted carousel discipline with the feature vector widened
to include lane — not a new mechanism, an extension of one already ruled.

### 2.4 Effect text and floaters (new)

`CHALK!`-style effect text, thought bubbles, and in-panel captions go through the SAME
occupancy solver as speech bubbles — additional placeable items with their own hard
constraints (no head overlap, no bubble overlap, inside frame), never a separate
placement path. Binding reasoning, adopted verbatim: "Anything placed outside the
solver will eventually collide."

### 2.5 What stands unchanged from RULING-307

Anchor derivation (§1), the hard-filter/fail-closed architecture itself (§2.3/§2.5 as a
PATTERN — the specific H1/H2/H6/H7/H8 filters remain, H9-H12 are added alongside them,
not replacing them), bubble tail/outline geometry (§3), and the GP-usage boundary (§6 —
GPs modulate outline texture and rank already-legal candidates, never decide placement
legality) are all explicitly preserved. This is an amendment to the degrees-of-freedom
and archetype layers, not a redesign of the solver's own core discipline.

## 3 — acceptance (Sparring's own bar, binding)

Re-render the real `974-fixture-profrod-one-register-slides` S1/S3/S4: the solver must
choose mid or far lane (never near, at the frame-filling scale that caused this defect),
place the bubble in the upper band, with zero body-overlap exceeding 35% and the tail
base never touching a frame edge. S2 (two-speaker, untouched by this ruling's own scope)
must still solve correctly with reading order preserved — a real regression check, not
assumed safe by inaction. `content/staging/`'s own real data and the `resolve()`
function are both new, real, testable artifacts — `grep` for `position` on character
IR nodes returning zero hits is itself a binding, checkable test per Sparring's own §7.

## 4 — sequencing (Sparring's own, binding, do not reorder)

1. `GroundPlane` + `resolve()` + lane z-order in `@sa/core/staging`; wire characters and
   props through it; delete the old grid's row axis. **Re-render 974 S1-S4 as this
   step's own proof — must show mid/far-lane placement with upper-band bubbles before
   step 2 begins.**
2. Add `lane` and the 5 x-slots to the solver; land H9-H12 and the revised cost formula.
3. The 1:1 archetype table + the widened DPP feature vector.
4. Fold effect text/thought bubbles into the same solver.
5. The preference session over the new cost terms (same `PreferenceGP` reuse `RULING-307`
   §6.2 already established, extended to the new terms).

## 5 — what this does NOT do

Does not touch the episode-scene-director's own layout path — Sparring's own text names
this as "not in scope" for THIS ruling, but explicitly worth a future design-first item
for whoever owns that surface (this lane model is the one the episode director should
adopt next, per Sparring's own closing note in §6 of the amendment) — named here as a
real, future, separate item, not silently folded into this dispatch. Does not reopen
`RULING-307`'s own already-merged anchor-derivation or bubble-geometry work (§1/§3
stand). Does not authorize touching `packages/covers/`, `packages/screenwriter/`,
`content/definitions/story/` — zero overlap expected, confirm before touching any
shared file regardless.

## CHANNEL AUDIT

Read Sparring's amendment in full before ruling. Independently verified before
adopting: the real, merged `solver.ts`'s own `characterBox` mechanism (direct read,
confirmed single-size, no lane concept — the exact root cause Sparring's review implies
rather than states in code terms). `floorTreatment`/`groundedBottomPx`'s real existing
presence in `sceneEngine.ts` and `solver.ts` itself (direct grep). `content/staging/`'s
real absence (direct search, genuine green field). `ComicSlide.tsx`'s own current
default aspect (`1x1`, confirmed real) and its own current acceptance of `9x16`/`4x5`
too (confirmed real — the "1:1 only" doctrine is a real narrowing to enforce, not an
already-true observation). Not independently re-derived: the exact geometric constants
(horizon at 0.34·H, lane feet-Y/scale values, x-slot fractions) — these are Sparring's
own specified design values, descriptor data by this ruling's own §2.2, and the
implementing stream's own recon (checking they render sensibly against the real
character art) is the correct place to validate them, not this ruling.

— DUCKTYPER Master, 2026-08-19, ratifying Sparring's amendment to RULING-307
