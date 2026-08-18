# CHARTER - zeo-itam (profrod-site)
> Created: 2026-08-18 · Status: PROPOSED · Authority when cut: the profrodai Master
> Requested by: the operator, 2026-08-18, directly: "We need a dedicated course for the
> material that we are teaching at ITAM. It can be ZEO ITAM Autumn 2026... This will be
> evolving organically, we add more lessons... 17 weeks, 36 lessons, 90min each. However,
> we should split this in our course to increase usability and make it more engaging. 36
> huge pages are not a good idea." Real material supplied: a Week-1 Class-1 (Tuesday) run
> sheet, three Week-1 recorded-unit scripts (W01-R1 "Why Now," W01-R2 "The Semester
> Contract," W01-R3 "Lab — Minutes Baseline"), and two full Marp slide decks (Session 02
> "Hire your first employee," Session 03 "Your loop, gone industrial").

## THE MEASUREMENT, RUN BEFORE THIS CHARTER (2026-08-18)

Verified directly against the live schema and real shipped content:

- **`src/data/courses.ts`'s `CourseSchema` has no field for "live / growing / in-progress"
  status at all** — `id`, `slug`, `title`, `description`, `longDescription`, `level`,
  `duration`, `lessons`, `students`, `rating`, `image`, `profrodVariant`, `color`,
  `isPremium`, `tags`, `instructor`, `modules`, `whatYouWillLearn`, `prerequisites`. No
  status enum, no badge field, no "updated weekly" concept anywhere in the type or in any
  shipped course's frontmatter. This is a real, confirmed gap the operator's "highlight it
  as this being a live course that is growing" instruction needs a new field to satisfy —
  not an existing one to repurpose.
- **Real course/lesson shape, confirmed by reading a shipped example
  (`content/courses/claude-code-for-business/`)**: lessons run ~1000+ words, in the site's
  full content-kit vocabulary (`:::callout`, `:::diagram`, headers, prose) — this matches
  the density and directive usage already present in the supplied ITAM source material
  (the W01-R1/R2/R3 units already use callout-shaped emphasis, tables, and would render
  cleanly through the same kit).
- **content-lint's real floor for the `lesson` pack is 55** (`scripts/content-lint/
  config.mjs` `SCORE_FLOOR.lesson`), but the **publish target is ≥90**, per the
  `content-lint-loop` skill's own documented directive (§6) — floor is the commit gate,
  not the ship bar. The operator's "score more than 90 across all lessons" instruction
  matches this repo's own already-established target exactly; it does not need a new
  scoring policy invented, only real editorial iteration per lesson to actually hit it
  (site average today is 81, max 96 — 90+ is achievable, not automatic).
- **Next free course `id` is 8** (`content/courses/*/_course.md`, ids 1-7 taken); no course
  slug collides with `zeo-itam-autumn-2026` or similar (checked against all 7 real slugs).
- **The source material's own structure already suggests the split.** Class 1 alone
  supplies FOUR distinct units — a run-sheet (delivery instructions, not learner-facing)
  plus three ~20-25-minute recorded blocks (W01-R1, W01-R2, W01-R3), each with its own
  `duration_min: 25` and a real, self-contained topic. This is not a guess at how to split
  90 minutes into lessons — the source material was ALREADY authored in ~25-minute
  teaching units by whoever wrote the ITAM run sheets. The operator's "36 huge pages are
  not a good idea" concern is best answered by respecting that existing internal
  structure, not inventing a new one.

## THE JOB

**PHASE 1 - RULING.** Master rules on: (a) the lesson-splitting unit (this charter's
measurement above argues for the source's own ~20-30-minute recorded-unit boundaries, not
a fixed lesson-per-week or lesson-per-90-minutes scheme — Master confirms or revises), (b)
the new "live and growing" status representation — a real schema field, not cosmetic copy,
plus how it renders on the course card/detail page, (c) the run-sheet material's role (it
is delivery/logistics for the live class, not learner-facing content — does it become a
distinct content type, get folded into lesson intros, or stay out of the site entirely?),
(d) the quality bar and process (≥90 per lesson, iterated via the real content-lint-loop
skill, not just floor-cleared), (e) batching — 36 lessons is far too much for one
authoring pass; Phase 2 proceeds in real, reviewable batches, not all at once.

**PHASE 2 - BUILD, BATCHED.** Content-authoring streams (using this repo's existing
brief-authoring → content-author → content-editor → lint-loop pipeline, not invented
fresh) convert supplied source material into real lessons, course-by-course as material
arrives — starting with what's already supplied (Week 1's three R-units at minimum; the
two slide decks for sessions 2 and 3 if Master's ruling scopes them as lessons too, since
they are dense, complete, and further along than a mere outline).

**PHASE 3 - VERIFY.** Every landed lesson scores ≥90 via the real `content-lint` tool
(not asserted), the course's live/growing status renders correctly on real screenshots
(mobile AND desktop, per this session's own established discipline), and the course
appears correctly in navigation/listing surfaces without breaking any existing course.

## GROWTH MODEL — THIS CHARTER STAYS OPEN

Per the operator's own framing ("evolving organically, we add more lessons"), this is
NOT a one-shot charter that closes after Week 1 lands. Future weeks' material, as the
operator supplies it over the actual 17-week semester, are new SOW revs in this same
stream, citing the same charter and ruling — not a new charter each time, unless a later
rev's material reveals a real structural problem the ruling didn't anticipate.

## WRITE-SET (declared)

`content/courses/zeo-itam-autumn-2026/` (new course + lessons), `src/data/courses.ts`
(the new status field, additive to the schema — do not break any existing course's
frontmatter), whatever course-card/detail-page component renders the new status badge,
this stream's own SOW/ruling chain. **No other course's content, no unrelated site
surface.**

## DoD (Phase 1, this charter's own scope)

A ruling exists covering all five sub-decisions in Phase 1. Week 1's supplied material
(at minimum the three R-units) is scoped into a concrete lesson list with real slugs,
ready for Phase 2 authoring. The live/growing status field is designed (schema shape +
render location), not yet necessarily built.

## NOT THIS

Not authoring all 36 lessons in one pass — batched per Phase 1(e), explicitly. Not
inventing scoring policy beyond this repo's own already-ruled ≥90 target. Not touching
any other course's schema usage in a way that would require backfilling old courses with
the new field (it must be optional/defaulted, not a breaking schema change). Not
publishing anything without running the real content-lint tool and confirming the score,
not asserting it.
