# MASTER CHARTER - THE QUACKSLIDES BACK-CATALOG BECOMES COURSES: seat the `course-migration` stream

**Created:** 2026-08-16 - **Last-updated:** 2026-08-16 - **Status:** ACTIVE
**Genre:** charter (ASSIGNS work and opens a stream; binds nothing beyond the assignment)
**Authority:** master, at the operator's direction 2026-08-16 - drafted by the profrodai Sparring
seat for the Master to land (the standing mechanism) - **Scope:** program:profrod-site
**Home:** profrodai/org root ruling/, beside the typeface and motion-elements charters it follows
in form - **Stream:** `course-migration` - SOWs at projects/profrod-site/sow/course-migration/
**Cites:** SPARRING-DIRECTIVE-FIRST-PARTY-CONTENT-AUTHORING (s2 deck row, s3 brief, s4, s6, s7,
s11 Charter D), the editorial flywheel s6 (back-catalog disposition), RULING-007 s3/s4,
content-skills SOW-2 (CLOSEOUT), content-tools SOW-2 (SHIPPED), content-agents SOW-2 (HELD)
**Seat and lanes:** work_repo profrod-site (writes content/courses/); the SOURCE
~/code/ducktyper-ai/quackslides/weeks/ is READ-ONLY INPUT and is never edited, never a
work_repo. Editor: the content-editor agent when content-agents ships; interim in s5.

## 0 - THE MISSION, ONE SENTENCE
Convert the quackslides back-catalog (weeks/*/slides.md, marp; 45-minute to 3-hour sessions)
into profrod-site courses that are extremely pedagogic - re-cut through the thesis, never
re-taught (flywheel s6) - via the authoring pipeline (brief -> author -> editor -> lint loop ->
operator eyes), one pilot course first, the rest by ratchet.

## 1 - THE FIRST ACT: INVENTORY AND THE COURSE MAP (SOW-1, FINDING, before any authoring)
Enumerate weeks/ off disk. Per week: slides.md present; slide count; speaker-notes present;
duration signal (agenda, timing marks, or slide count as proxy - say which); topic in one line;
OWNERSHIP CLASS - Rod's own teaching catalog vs employer/product-adjacent (the Rasa seam: the
latter is EXCLUDED, listed, and never converted); assets present (images, code) and their
formats. Then propose THE COURSE MAP: which weeks form which courses. A COURSE IS A THEME, NOT
A WEEK - several short weeks may be one course; one three-hour week may be one course of many
lessons; a thin week may become a note and no course at all. The map is filed as
RULING-REQUESTED to the operator (it is an editorial call), with this stream's lean per course
and the durations behind it. Nothing is authored until the map is approved.

## 2 - THE LESSON UNIT (binding on every course)
Slide GROUPS become lessons - never slide-per-lesson, never a deck as one lesson. One theme per
lesson (the motion-elements precedent). Reading band 8-15 minutes per lesson; a 3-hour deck
yields roughly 6-10 lessons, a 45-minute deck 2-4, but the theme decides the count, not the
arithmetic. Every lesson carries: the question it answers; the prerequisite pointer; the
objective stated as a CAPABILITY ("after this you can X"), never a topic; the theory beats with
lineage credited; a worked example or receipt (the brief's receipts, s3 of the directive - a
lesson with none is refused at the brief); the :::checkpoint on the named misconception; a
try-it exercise where the material admits one; the next-lesson pointer; :::cta at the end.
Speaker notes are prose SEEDS, not prose. Every course carries _course.md: objectives as
capabilities, sequence, prerequisites, what the capstone or final checkpoint proves.

## 3 - THE PEDAGOGY LAW (what "extremely pedagogic" means as checks, not adjectives)
Progressive layering: each lesson assumes exactly the prior lessons' capabilities and says so.
Misconception-first checkpoints: the checkpoint tests the thing readers get wrong, not recall.
Worked-then-yours: theory beat -> worked example -> the reader's turn. Measured claims only:
capability claims, never income claims; telemetry bounded to what it measures. Register per
RULING-007 s3 throughout; the professor's structure per the directive s4(e). The D19 term on
no lesson, no course page, no brief. Third-party material inside the decks is cited and
paraphrased under the directive s2; nothing copied whose licence is unread.

## 4 - THE PIPELINE, PER LESSON (no step skipped, in this order)
deck-split (content-tools) -> per-lesson scaffold + brief stub -> brief completed (brief-lint;
the refusal rule) -> content-author drafts from the brief -> content-editor FORCE pass, findings
not rewrites -> content-lint loop: >= floor to commit, >= 90 to publish -> operator eyes.
Assets: images converted to .webp under public/ per the linter's conventions; alt text real.
Ledger: each lesson is a SHIPPED claim whose check names its lint score, its editor pass, and
the render verdict as `none - operator eyes` where taken. Minutes and tokens per lesson,
measured, in the session-costs instrument.

## 5 - THE PILOT, THE RATCHET, AND THE EDITOR INTERIM
PILOT: ONE course - the operator picks it from the map - end-to-end before any second course
begins. Its integers (minutes per lesson, iterations, first-draft vs publish score) are the
price of the batch and are filed in SOW-2 before the ratchet opens.
RATCHET: courses proceed one at a time in the map's order; the ratchet closes on any lesson
that fails the editor twice or the operator's eyes once until the cause is filed.
EDITOR INTERIM: content-agents is HELD, so the content-editor agent may not exist at pilot
time. Interim: the MASTER performs the editor pass in FORCE stance against the directive s4
clause list - Master reviewing an author agent's output is not self-grading. THE HARD RULE:
the interim covers the pilot ONLY; batch does not open until the content-editor agent ships,
because a Master hand-editing thirty lessons is the per-issue manual cost the one law bans.

## 6 - WHAT THIS CHARTER DOES NOT AUTHORISE
Editing anything under quackslides/. Publishing without the operator's eyes. Converting
employer-adjacent decks (excluded at s1). Adding a course to the site nav or the enrollment
surfaces - the build stream's lane. Reviving the Billion-era funnels or any waitlist mechanic
inside a course. Any lesson that carries no first-party receipt - it is refused, not padded.

## 7 - SEATING AND RECEIPTS
The Master seats the stream on landing; its SOW-1 cites this charter, the authoring directive
and RULING-007 by name - the citation is the receipt. The stream is not blocked by
content-agents (s5 interim) or by the build stream's open request. PRECONDITION named
honestly: this charter lands when the Master can commit - if the corpus-wide gate defect still
blocks, the tool fix outranks this seating and this file waits staged with a clock, listed
with the other blocked filings, never bypassed.

*A week is a recording. A course is a curriculum. The map comes before the first lesson.*
- PROFROD Master, 2026-08-16, at the operator's direction - text drafted by the profrodai
  Sparring seat, landed by the Master under its own authority
