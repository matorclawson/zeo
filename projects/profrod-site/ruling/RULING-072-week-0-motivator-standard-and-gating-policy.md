---
ruling: 072
title: "Every course gets a Week 0: a short, always-ungated motivator lesson answering why the reader should spend time on this course specifically, positioned before Week 1 - Week 0 is ungated by rule, Week 1 lesson 1 stays the only other ungated lesson, everything after is gated as today; retrofit all 10 existing courses (122 lessons, zero currently have one) plus bind this as a standing requirement on every future course this pipeline authors"
authority: master
scope: program:profrod-site
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: "operator, in-session, 2026-08-20: every course should have a Week 0 that serves as a motivator, explaining why the reader should spend time on this, and it's a rule that Week 0 is always ungated, and only the first lesson of week 1 is ungated"
created: 2026-08-20
updated: 2026-10-08
landing_commit: self
binds: [course-week-zero-retrofit-a, course-week-zero-retrofit-b, course-week-zero-retrofit-c, course-week-zero-retrofit-d, master]
genre: ruling
conformance: "every course under content/courses/ (excluding _staging) has a Week 0 lesson with isPreview: true, positioned before its first Week 1 lesson in the module/lessonOrder structure, and RULING-065's inherited pipeline (or its own future-course-authoring successor) requires Week 0 as a standing lesson-unit type for any course authored from this ruling forward"
---

# RULING-072 — Week 0, the motivator lesson every course owes its reader before asking for an account

**Created:** 2026-08-20 · **Status:** `ACTIVE` · **Genre:** ruling (charter, per this session's
own standing precedent).

Cites: `MASTER-CHARTER-PROFROD-COURSE-MIGRATION` s2 (the lesson-unit law this ruling extends with
a new lesson TYPE, not a new mechanism) · `RULING-065` s6 (the 89 floor, unchanged, applies to
Week 0 lessons same as any other) · the site's own existing `isPreview` field (Zod-schema-typed
boolean, confirmed this session at `src/content.config.ts:26` and consumed across seven files
including `CourseCurriculum.tsx` and `Lesson.tsx` — the gating mechanism already exists, this
ruling is a CONTENT and POLICY standard, not a new engineering build).

## 0 — THE TWO RULES, STATED PRECISELY, SO NEITHER GETS BLURRED INTO THE OTHER

**Rule 1 — every course gets a Week 0.** A short lesson, before Week 1's own first lesson, whose
entire job is answering "why should I spend time on this course" — the motivator, not a
curriculum preview and not a syllabus. It teaches nothing technical. Its only obligation is to
make the reader's next click ("start Week 1") feel earned rather than assumed.

**Rule 2 — the gating boundary, stated as a rule, not a convention.** Week 0 is **always
ungated** (`isPreview: true`), by rule, for every course, no exception. **Week 1's own first
lesson is the ONLY OTHER ungated lesson** — every lesson after that, in every module, is gated
(`isPreview: false`) as the current default already has it. This is a **two-lesson-deep** free
tier: Week 0 plus Week 1 Lesson 1, nothing more, nothing less, and it is uniform across every
course — no course gets three free lessons because its material is denser, and no course gets
one because its material is short. Retrofitting any existing course whose current preview count
differs from exactly these two lessons is IN SCOPE for this ruling.

## 1 — WHAT WEEK 0 ACTUALLY CONTAINS (a content spec, not a vibe)

Per lesson, Week 0:

1. **Answers "why should I spend time on this," concretely, for THIS course's specific reader** —
   not a generic "AI is important" framing reusable across any course. Ground it in the actual
   capability the course teaches and the actual gap in the reader's current situation that
   capability closes. If the course already has a `_course.md` with `whatYouWillLearn` capability
   statements, Week 0 is the human, motivating version of that list, not a duplicate of it.
2. **Names the reader's current pain or blind spot honestly** — the misconception-first
   discipline this pipeline already applies to every other lesson (`MASTER-CHARTER-PROFROD-
   COURSE-MIGRATION` s3) applies here too: what does the reader currently believe or do that this
   course's own thesis corrects? A motivator that never names a real gap is just enthusiasm.
3. **States what the reader will be ABLE TO DO, not what they will read about** — capability
   framing (`MASTER-CHARTER-PROFROD-COURSE-MIGRATION` s2's own "after this you can X" rule),
   applied to the whole course rather than one lesson.
4. **Is short.** This is a motivator, not a lesson — target well under the standard 8-15 minute
   reading band; a Week 0 that takes as long to read as a real lesson has failed its own job.
5. **Carries no first-party-receipt burden beyond what's honest.** If the course already has a
   receipt-grounded hook from its own lesson 1 or `_course.md`, Week 0 may reuse it briefly to
   ground the "why," but Week 0 is not required to introduce a NEW receipt of its own — it is
   allowed to be a synthesis/framing lesson, explicitly exempted from the refusal rule's "every
   lesson needs its own receipt" reading, per the same logic `RULING-065` s5 already applied to
   pure-fact-driven mechanical-pattern lessons (an explicit, named exemption, not a silent gap).
6. **Ends with a clear, low-friction next step** — a `:::cta` into Week 1 Lesson 1, the one other
   ungated lesson, so a reader who is convinced can act immediately without hitting a paywall on
   their very next click.
7. **`isPreview: true`, unconditionally.** Not a judgment call per course — every Week 0, every
   time.

## 2 — THE RETROFIT: TEN COURSES, ZERO CURRENTLY HAVE ONE

Confirmed this session by direct enumeration (`content/courses/*/lessons/`, excluding
`_staging`): **zero of the ten shipped courses have a Week 0**, and current `isPreview: true`
counts vary — some courses (e.g. `why-agents-fail`) already correctly have exactly one ungated
lesson (their own lesson 01); others need auditing. Full list, lesson counts confirmed this
session: `agentic-workflows-with-claude` (10), `claude-code-for-business` (11), `langgraph-
agent-orchestration` (8), `nvidia-nim-in-production` (5), `tools-memory-and-multi-agent-systems`
(33), `transformation-tracker-with-claude-code` (12), `two-architectures` (11), `voice-agents-
not-chatbots` (10), `why-agents-fail` (9), `zeo-itam-autumn-2026` (13).

**Per course, the retrofit is:**
1. Author a genuine Week 0 lesson per the s1 spec above, grounded in that specific course's own
   actual content — not a templated paragraph copy-pasted ten times with the course name swapped
   in. A motivator that reads as a mail-merge defeats its own purpose.
2. Set its `isPreview: true`.
3. Audit every OTHER lesson in the course: exactly one (Week 1's own first lesson) stays
   `isPreview: true`; everything else is `isPreview: false`. Fix any course whose current state
   differs (extra previews, a preview lesson that isn't actually the first Week 1 lesson, etc.) —
   name the fix explicitly in the stream's own SOW rather than silently changing gating state.
4. Update the course's `_course.md` (`modules`/`lessonOrder`) so Week 0 is positioned correctly
   — before Week 1's own first module — and the site's own navigation/curriculum view reflects it.
5. Run the full pipeline: draft, self-review FORCE-stance, `content-lint-loop` to the **89 floor**
   (`RULING-065` s6, still the program standard for this whole property), `make render-check`
   (`RULING-070`) against the new lesson's real route before calling it done.

## 3 — WHY THIS IS A RULING AND NOT JUST TEN CONTENT COMMITS

Because it is a STANDING RULE, not a one-time content addition — it binds every future course
this pipeline authors, not just the ten that exist today. Per `MASTER-CHARTER-PROFROD-COURSE-
MIGRATION` s2's own lesson-unit law (which already names required lesson-unit elements every
lesson carries), Week 0 is now a required lesson-UNIT TYPE every course carries, alongside the
existing per-lesson requirements. Any future course-authoring stream — including `tutorial-
courses-nim`/`tutorial-courses-langgraph`'s own future work, and any course this pipeline
authors from `quackslides` under `course-migration` — owes a Week 0 as part of what "a complete
course" means from this ruling forward, not as an afterthought bolted on post-launch.

## 4 — SEATING: PARALLEL STREAMS, NOT ONE STREAM SERIALLY RETROFITTING TEN COURSES

Given the scope (10 courses, 122 existing lessons to audit, 10 new lessons to author), this is
seated as multiple parallel streams, split by course, rather than one stream working through the
list serially. The Master spawns them; each stream owns 2-3 courses, cites this ruling, and files
its own SOW chain. Streams do not touch each other's courses. A stream that finds a course's
existing gating state already correct (exactly Week 1 Lesson 1 previewed, nothing else) still
owes that course a Week 0 — the retrofit's content half (s2 item 1) is universal even where the
gating half (s2 item 3) needs no fix.

## 5 — WHAT THIS RULING DOES NOT AUTHORIZE

Does not change the TWO-lesson-deep free tier itself — this ruling fixes it at Week 0 + Week 1
Lesson 1, exactly two, and does not authorize a stream to preview more "because this course is
harder" or fewer "because this course is short." Does not touch any course's actual paid/gated
content beyond the `isPreview` boolean audit named in s2 item 3. Does not authorize renumbering
existing lesson `id`s in a way that breaks existing external links — a stream adding Week 0
inserts it structurally (a new module/lessonOrder position) without renumbering lessons that
already have stable, potentially-linked-to IDs, unless renumbering is genuinely unavoidable, in
which case it's named and escalated, not done silently. Does not lower the 89 floor or bypass
`render-check`.

*A reader who hasn't been told why should not be the one deciding whether to trust the paywall.
Week 0 earns that decision before the site asks for it.*

— PROFROD Master, 2026-08-20, at the operator's direction.
