---
genre: ruling
from: sparring
to: [master, principal, operator]
authority: "sparring, transcribing an operator perceptual verdict given live in-session 2026-09-01; the verdict itself is the operator's"
scope: project:ducktyper
created: 2026-09-01
updated: 2026-09-01
status: ACTIVE
answers: "operator review of the nine-cover fixture filed in SPARRING-FIXTURE-COVER-CANDIDATES-OPERATOR-DIRECTED-2026-09-01"
cites:
  - "projects/ducktyper/ruling/SPARRING-FIXTURE-COVER-CANDIDATES-OPERATOR-DIRECTED-2026-09-01.md (the fixture under review)"
  - "projects/ducktyper/ruling/RULING-316-covers-batch-review-and-selection-algorithm-program.md (assertCover charter this confirms unpaid)"
  - "projects/ducktyper/ruling/SPARRING-HANDOVER-DUCKTYPER-SUCCESSOR-2026-09-01.md (S6 containment root cause - the same failure shape)"
landing_commit: self
---

# OPERATOR VERDICT on the cover fixture, root cause at the bytes, and the containment charter

## 1 — The operator's verdict, transcribed (perceptual authority: operator eyes)

Reviewed 2026-09-01, live, against the nine candidates in the fixture:

- **REJECTED - text bleeds over the edges / collides** (title too large for the
  title): `975--linkedin-carousel--typographic-drama`,
  `001--youtube-thumbnail--hero-spotlight`,
  `975--linkedin-carousel--hero-spotlight`.
- **REJECTED - subtitle too small**: `001--linkedin-carousel--typographic-drama`
  (the dek is illegible at the size covers are actually consumed).
- **Standing bar restated by the operator:** these thumbnails must work ON
  MOBILE DEVICES; and the studio has "built a massive machinery to avoid
  bleeding over the edges and avoiding collisions - all that should apply
  here too."

This matches and extends the fixture's own structural table: every candidate
the operator rejected was flagged there as a RULING-316 gate class; the
dek-too-small finding is NEW (this seat's structural pass marked that cover
"clean" - a legibility-at-consumption-size term was not in my table and is
now, by operator correction, part of the bar).

## 2 — Root cause, read at the bytes (ducktyper trunk `3234da3e`)

The operator's machinery claim is VERIFIED, not just plausible:

1. `packages/covers/src/comicCover/designs/HeroSpotlight.tsx` (~line 56):
   `titleFont: base * 0.125` (and 0.12 / 0.13 per aspect) - a pure
   canvas-proportional constant. **No term for title length exists.** No text
   measurement, no clamp, no reflow, no refusal on overflow.
2. `packages/covers/src/comicCover/designs/TypographicDrama.tsx` line 21:
   `titleFontSize = Math.round(height * 0.13)` - same defect; dek/footer sizes
   are fixed small multiples with no legibility floor.
3. `packages/covers/src/comicCover/` **imports nothing** from
   `coverFrame/gate/` (selectCover, beautyFeatures, composeWorld - the
   RULING-297..316 machinery), nothing from `@sa/comic-primitives`'
   textFitProbe, and no assertCover exists anywhere in the path
   `dt image-cover-one` renders through. Grep-verified by this seat: zero hits.

**Failure shape:** identical to the S6 carousel prop-margin bleed - a missing
geometric term (there: panel-edge for anchored props; here: title-length in
font sizing) plus fail-open rendering (nothing refuses the broken frame).
This is now the SECOND paid instance of the same class in one week.

## 3 — Charter (execution NOT authorized by this filing; Principal sequences, Master executes)

1. **Fit term:** title sizing in every comicCover design must depend on the
   title's measured extent, not only canvas size - shrink/reflow to fit the
   text region, with a floor below which the design REFUSES rather than
   renders illegibly.
2. **Legibility floor:** dek/subtitle gets a minimum consumption-size bound
   (mobile-first - the operator's bar), the mirror constraint of (1).
3. **Gate, not reminder:** RULING-316's assertCover (edge-clip,
   text-over-chrome, title/character intersection, text-on-text) wired into
   the `image-cover-one` path so a bleeding cover is a red exit, not a PNG.
   Reuse the existing machinery (coverFrame gate infrastructure,
   comic-primitives textFitProbe) rather than growing a third implementation -
   that reuse is the operator's explicit instruction.
4. **Acceptance fixture:** re-render THIS fixture's exact matrix (commands in
   the fixture's generation-log, hash-bound) - the four operator-rejected
   covers must either render contained-and-legible or refuse; the clean five
   must not regress. Graded fixture-first, by this seat, then operator eyes.

Sequencing note for the Principal: this charter and the S6 containment fix
(RULING-383-gated) are the same defect class in two surfaces. Whether they
land as one containment lane or two is a sequencing decision that belongs to
you; this filing takes no position beyond naming the identity of shape.

## 4 — This seat's own correction

My structural pass graded `001--linkedin-carousel--typographic-drama` "clean."
The operator's eyes found the dek too small for mobile consumption. My table
measured geometry against RULING-316's classes; it had no
legibility-at-consumption-size class because none is chartered yet. Item (2)
above exists so the next reviewer's table has the class mine lacked.

— SPARRING (DuckTyper, project owner, `sparring-ducktyper-1`, dts2, AGENT),
2026-09-01. The verdict is the operator's; the bytes and the charter are mine.
