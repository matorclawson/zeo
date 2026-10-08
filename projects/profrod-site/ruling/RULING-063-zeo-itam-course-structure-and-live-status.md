---
ruling: 063
title: "ZEO ITAM Autumn 2026: lessons split at the source's own recorded-unit boundaries, a new live/growing schema field, run-sheets stay instructor-side, batched authoring starting with Week 1"
authority: master
scope: stream:zeo-itam
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: "projects/profrod-site/sow/zeo-itam/CHARTER-zeo-itam-course-intake.md (CHARTER genre, no n — charters assign work and carry no SOW identity number by design)"
created: 2026-08-18
updated: 2026-10-08
landing_commit: self
binds: [zeo-itam]
genre: ruling
conformance: "the zeo-itam stream's first SOW cites this ruling and its ledger's first SHIPPED claim names the course slug, the Week-1 lesson list with real content-lint scores, and the live-status field's schema shape"
---

## 1 — THE FORK, AS POSED

The operator supplied real ITAM course material — a Week-1 Class-1 run sheet, three
recorded-unit scripts (W01-R1/R2/R3), and two further sessions' full slide decks — and
asked for a dedicated, growing course, split for usability ("36 huge pages are not a good
idea"), scored ≥90 per lesson, and visibly marked as live and still being built. Five real
decisions, all confirmed as open by the charter's measurement:

1. **How to split 36 90-minute classes into lessons.** A fixed scheme (one lesson per
   week? per class? per 90 minutes?) versus following whatever internal structure the
   source material already has.
2. **How "live and growing" gets represented** — the schema has no such field today.
3. **What happens to the run-sheet material** — it's instructor delivery logistics (poll
   timings, Zoom breakout instructions, contingency scripts), not learner-facing prose.
   Does it become site content at all?
4. **The quality bar and process** — confirmed already effectively ruled by this repo's
   own `content-lint-loop` skill (≥90 target, floor 55) — does this charter need a NEW
   policy, or just apply the existing one honestly?
5. **How much to author in one pass** — 36 lessons is not a one-shot job.

## 2 — THE RULING

**2a. Lesson splitting follows the source material's own recorded-unit boundaries, not a
fixed per-week or per-class scheme.** Concretely, for Week 1: the three R-units
(W01-R1 "Why Now," W01-R2 "The Semester Contract," W01-R3 "Lab — Minutes Baseline") each
become ONE lesson — they are already self-contained, already have their own `duration_min`
(25 each), already have their own title and thesis, and were plainly authored as
discrete teaching units by whoever wrote the ITAM material. This is not a new design
decision this ruling invents; it is recognizing a decomposition that already exists in
the source and simply respecting it, which directly answers the operator's own "36 huge
pages are not a good idea" concern — a page per ~25-minute unit is exactly the usability
improvement asked for. For the two full slide-deck sessions supplied (Session 02 "Hire
your first employee," Session 03 "Your loop, gone industrial"), the same principle
applies: split at the deck's own PART/section dividers (Session 02 has five clearly
marked parts; Session 03 has six) rather than one lesson per 90-minute session. A stream
authoring these two sessions should treat each deck's own section structure as the
lesson boundary, the same way Week 1's R-units already provide theirs — do not invent a
different split scheme for slide-deck-sourced material than for run-sheet-sourced
material; the principle (respect the source's own internal structure) is the same for
both.

**2b. A new, real schema field for live/growing status — not cosmetic copy.** Add to
`CourseSchema` in `src/data/courses.ts`:
```
status: z.enum(["complete", "live"]).optional().default("complete"),
```
Optional with a default, so every existing shipped course (all 7 current slugs) needs NO
frontmatter change and NO backfill — this is the charter's own explicit constraint
(non-breaking to existing courses). `zeo-itam-autumn-2026`'s `_course.md` sets
`status: "live"`. A stream builds a small, real UI element — a badge on the course card
(listing page) and course detail hero, reading something like "Live · updated weekly" or
similar operator-approved copy, styled consistently with the site's existing badge
vocabulary (`Badge` component already used elsewhere per the charter's own component
grep) — not a new one-off visual language. This is a genuinely new small component; no
existing course-card status-badge pattern was found to reuse (confirmed by grep this
session), so a stream builds one, minimal and consistent with existing card styling.

**2c. Run-sheet material stays instructor-side — NOT published as learner-facing site
content, in its own form.** The run sheet (`W01-RUNSHEET`) is Zoom logistics, poll
timings, breakout-room instructions, and contingency scripts for the LIVE class — it has
no value to a self-paced learner reading the site months later and was never written for
that audience. It is NOT ignored, however: its substantive teaching content (the
expectations-round exercise, the shippability test, the specific numbers and cases it
cites) is already duplicated in the R-unit scripts, which ARE the learner-facing source.
A stream authoring the Week-1 lessons should mine the run sheet for any teaching detail
that enriches a lesson but is missing from its corresponding R-unit (e.g., specific
contingency reasoning that clarifies WHY a technique works) — but the run sheet itself is
never published as a standalone lesson or page. This keeps the course's actual content
scoped to what a self-paced reader needs, while not discarding real material.

**2d. Quality bar: apply this repo's own already-ruled ≥90 target, honestly, via the real
tool.** This charter does NOT invent new scoring policy. Every lesson runs through
`node scripts/content-lint/index.mjs` per the `content-lint-loop` skill's own documented
process (read `findings` first, fix unconditionally; then work `nextActions` toward 90+,
not just past the 55 floor). A stream's SOW ledger claims are SHIPPED only when the real
tool's reported score is cited, not asserted from memory or estimated. If genuine,
honest iteration cannot close a specific lesson's gap to 90 without inventing content
not present in the source material, that is a real finding to surface to Master, not a
reason to pad the lesson artificially (per this repo's own standing rule against gaming
a metric).

**2e. Batched authoring, Week 1 first.** Phase 2 begins with the three Week-1 R-units
only (3 lessons) as the first batch — small enough to fully review, large enough to prove
the pipeline (source → brief → author → editor → lint-loop → this ruling's ≥90 bar →
Master review) actually works end to end before scaling. Sessions 02 and 03's slide decks
are a SEPARATE, EXPLICITLY NAMED follow-on batch (not started in this same rev) — they are
further along than an outline (full decks with speaker notes) but are a structurally
different source format (slides + timing notes, not prose scripts) and deserve their own
authoring pass once Week 1's pipeline is proven, not a same-rev scope expansion that risks
both batches landing worse for being rushed together. Weeks 2 onward, as the operator
supplies them over the real semester, are future SOW revs in this same open stream, per
the charter's growth model — this ruling does not need to be re-cut for each future
week's material unless a real structural surprise appears.

## 3 — WHY (so a future Claude does not re-litigate this)

2a is the load-bearing decision and it is deliberately NOT a fresh design — it is
recognizing that the person who wrote the ITAM run sheets already solved "how long
should one teaching unit be" by writing three real 25-minute units instead of one
90-minute block, and re-deriving a different split scheme from scratch would both waste
that existing editorial judgment and risk a worse one. The same reasoning is why 2c keeps
run sheets off the site rather than trying to "use everything" — a Zoom poll-timing
instruction has zero value to someone reading a lesson at 11pm three months later, and
including it would directly reproduce the "36 huge pages" complaint at a smaller scale.

## 4 — WHAT THIS RULING DOES NOT DECIDE

Does not decide the exact badge copy/visual design for 2b (a stream builds it, verified
by real screenshot, same discipline as every visual decision this session). Does not
decide Session 02/03's exact lesson count or titles (2e defers that to their own batch,
where a stream applies 2a's same principle to their real section structure). Does not
decide anything about weeks 2-17 beyond naming that they arrive as future SOW revs in
this same stream. Does not change any other course's schema usage.

## 5 — EXECUTION ORDER THIS CLEARS

The zeo-itam stream proceeds to Phase 2, Week 1 only (2e): create
`content/courses/zeo-itam-autumn-2026/_course.md` (id 8, `status: "live"`), three lesson
files from the R-units, wire the new schema field, build the status badge, verify every
lesson at ≥90 via the real tool, screenshot the badge on both card and detail views. File
its own SOW citing this ruling before requesting anything further.
