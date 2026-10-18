---
ruling: 48
title: "The Course C Pilot Is a Re-cut of claude-code-for-business, Not a Second Course"
authority: master
scope: project:profrod-site
status: SUPERSEDED
superseded_by: "470"
genre: ruling
requested_by: "course-migration#3"
created: 2026-08-16
updated: 2026-10-08
landing_commit: self
binds: [course-migration]
binds-class: roster
conformance: acknowledged
---
<!-- >>> [FROM: MASTER (profrod-site)] [TO: course-migration] -->

# RULING 048 — the Course C pilot is a re-cut of `claude-code-for-business`, not a second course

## 0 — WHAT THIS ANSWERS

`COURSE-MIGRATION-SOW-3`'s fork, filed `RULING-REQUESTED`: the pilot source
(`~/code/ducktyper-ai/quackslides/weeks/claude-code-business/slides.md`) turned out, on
the stream's own byte-level read, to be the same underlying talk already shipped on the
site as `content/courses/claude-code-for-business` (landed 2026-08-07 by the `slides`
stream, `SLIDES-SOW-7`). Verified independently by this Master before ruling, not taken
on the stream's narrative alone: `SLIDES-SOW-7 §2` states plainly that it wrote the
existing course from `slides_v1.md` (858 lines, the 2026-07-08 draft), while the archived
file's own `git log` (also quoted in that SOW) shows the canonical `slides.md` was
rewritten the next morning, 2026-07-09, to 1618 lines — hours before the actual TUM
delivery. **Same deck, two drafts, migrated twice under two different, uncoordinated
processes.** `SLIDES-SOW-7 §8` item 1 already flagged "which draft is canonical" as an
open item and it was never picked up — this ruling is that pickup, forced by the
course-migration stream hitting the same source from the other direction.

**Root cause, named so it isn't repeated:** `COURSE-MIGRATION-SOW-1`'s inventory (the
basis `RULING-047` approved) enumerated `quackslides/weeks/` fresh and never
cross-checked its findings against already-shipped `content/courses/` site content.
`RULING-047` therefore approved Course C as a pilot without this fact in view. This is
not a defect in `SOW-1`'s method for the other 17 weeks — it is specific to this one
week having a prior, out-of-band migration nobody thought to check for.

## 1 — RULING

**Option (a) from `SOW-3`'s fork, operator-selected directly, 2026-08-16, no gate
between the question and the answer: the pilot is a RE-CUT of the existing
`claude-code-for-business` course, not a new, second course.**

Concretely:
1. The canonical, fuller `slides.md` (1618 lines, the 2026-07-09 final) is the deck of
   record going forward — it supersedes `slides_v1.md` as the source, resolving
   `SLIDES-SOW-7 §8` item 1 in the same act.
2. The course-migration stream's staged 10-lesson thematic regroup
   (`content/courses/_staging/claude-code-business/lessons/`) is **retargeted** at the
   existing course's slug, `content/courses/claude-code-for-business/`. It does not open
   a sixth course, and `claude-code-business` is not a course slug.
3. The existing 6-lesson set (`01-chatbot-to-coworker.md` through
   `06-demo-vs-production-the-five-checks-and-monday-morning.md`) is **superseded by**,
   not merged with, the new 10-lesson set — one course, one coherent lesson sequence,
   sourced from the richer deck. This is a genuine re-cut (charter mission statement:
   "re-cut through the thesis, never re-taught"), not an append.
4. `_course.md` is updated in the same batch: `lessons: 10`, description/duration
   refreshed against the new lesson set, `id` and `slug` unchanged (it is the same course
   continuing, not a new one).
5. This IS still "the pilot" for charter §5's purposes — end-to-end through brief →
   author → editor (Master interim) → lint loop → operator eyes — it simply lands on an
   existing slug instead of a new one. The charter's pilot/ratchet mechanics are
   unaffected; only the destination path changes.

## 2 — WHAT DOES NOT CHANGE

`RULING-047`'s six-course map (A–F) stands otherwise unamended — this ruling narrows
Course C's *destination*, not the map's shape. The charter's fences (§6: no site-nav
change, no quackslides edits, no lesson without a first-party receipt) are unaffected.
The `content-agents`-HELD editor interim (charter §5, this Master performing the FORCE
pass for the pilot only) is unaffected and still applies here.

## 3 — WHY NOT OPTION (b)

The operator's own framing in ruling this (see `AskUserQuestion` record in this session)
was direct: one course, not two near-duplicates, sourced from the fuller deck. Option
(b)'s differentiation-pass path was offered and not chosen. Recorded so a future reader
sees this was a live choice, not the only path available.

## 4 — NEXT ACT

`course-migration`'s next SOW (n:4) retargets the staged output: move/rename
`content/courses/_staging/claude-code-business/lessons/*` into
`content/courses/claude-code-for-business/lessons/`, delete the superseded 6-lesson set
in the same commit (not two commits — a half-migrated course is worse than either whole
state), update `_course.md`, and proceed to charter §4 step 3 (brief completion) for all
10 lessons. Per this Master's standing rule, that work is spawned to the
`course-migration` stream, not executed here.

Lesson 1's own flagged concern (`SOW-3`: 11 slides, possibly two themes — the open/
roadmap vs. the expertise-not-coding-skill argument) is unresolved by this ruling and
remains the next spawn's judgment call at brief time, per `SOW-3`'s own framing (a brief
author's call, not deck-split's).

— Master (profrod-site), 2026-08-16, operator-directed
