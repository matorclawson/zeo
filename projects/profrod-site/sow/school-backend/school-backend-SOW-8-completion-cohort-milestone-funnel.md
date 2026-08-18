---
sow: school-backend
project: profrod-site
rev: a
n: 8
schema_rev: 17
created: 2026-08-18
updated: 2026-08-18
supersedes: 7
status: SHIPPED
lifecycle: DESIGN-MEMO
requested_by: "RULING-201-school-backend-and-the-cohort-buyer.md §9 loop (6) (\"completion
  cohort\" — the entire spec text for this loop, one phrase, no further detail) and §3/§3b
  (\"THE COHORT BUYER\" and \"THE MAGNET/COHORT RECONCILIATION\" — the free -> newsletter/
  lesson -> cohort ladder this loop is the real trigger point for, not a standalone feature);
  RULING-202-school-backend-phase-1-mechanism-and-batching.md §6 item 5 (one SOW per remaining
  engagement loop, not batched — this is the fourth and last of the four loops after SOW-5/6/7's
  own sequencing); Master's direct scope-resolution note (relayed from the operator, cited in
  this batch's own dispatch): a visible marker/milestone for a signed-in reader who completes
  the pilot course, surfaced to them as a genuine milestone (never a leaderboard, never a
  comparison to other students, per §9's own BANNED list), understood as the natural trigger
  for §3b's own free-to-cohort-buyer funnel ladder. school-backend-SOW-4 (lesson_progress.sql —
  the source table this batch's completion signal derives from, unchanged, no new column or
  table added to it); school-backend-SOW-6 (src/lib/stores/reportCard.ts's own
  lessonsComplete: Ratio — the exact aggregation this batch reuses rather than re-deriving
  lesson-counting logic, per this batch's own dispatch's explicit instruction to check reuse
  before re-deriving); school-backend-SOW-2 (captures.sql + the /api/capture + Kit seam —
  the real, durable capture infrastructure this batch's own milestone surface reuses for the
  funnel connection, with a distinct intent, rather than inventing a second capture path);
  school-backend-SOW-7 (lesson-reply loop — a concurrently-dispatched sibling batch on this
  same shared, non-worktree-isolated branch; see this SOW's own §0/§ CONCURRENT-STREAM note for
  the real coexistence this batch found and how it was resolved without a file conflict on
  either side)."
seat: STREAM
incarnation: n/a — RULING-206 AGENT execution model, no paste-relay incarnation token
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: school-backend
last_host: rodbot
last_head_sow_repo: n/a — no prior SOW in this rev's own chain state beyond disk
last_head_work_repo: bafcefc (SOW-7's own final commit, the real base this batch built on —
  see §0 below for why this differs from the `--locate` read taken at this batch's own start)
issue_first: true
done_when: "src/lib/stores/courseCompletion.ts exists, exporting a pure isCourseComplete(ratio:
  Ratio): boolean with ZERO Supabase import and zero new query — it operates on the SAME
  ReportCard.lessonsComplete Ratio object src/lib/stores/reportCard.ts (Batch 6) already
  computes, reused directly (import type { Ratio } from './reportCard'), not re-derived from
  lesson_progress rows a second time; node scripts/check-rls-coverage.mjs continues reporting
  exactly 3 tables (unchanged from Batch 7's own baseline) — zero new migration, zero new
  column on lesson_progress, zero new table, a real, reasoned design decision documented in
  courseCompletion.ts's own header comment (not silently defaulted): the pilot course is
  itself still growing (content/courses/zeo-itam-autumn-2026/_course.md's own description says
  so directly — 'this one is not finished... expect new lessons most weeks through December'),
  so a DERIVED completion signal self-corrects the moment totalLessons grows (a reader
  complete against today's 13 lessons is automatically un-complete the week a 14th lands,
  with no migration or cleanup job needed), which is not just cheaper than a durable
  completed_at-on-the-course stamp but MORE CORRECT for a course whose own total is not
  fixed; a real UI surface, src/views/course/CompletionMilestone.tsx, renders only when
  hasSubscribed && courseComplete are both true, mounted in the course sidebar
  (src/views/course/CourseSidebar.tsx) directly below Batch 6's ReportCard, not an
  interrupting modal; courseComplete is computed once in src/views/course/index.tsx
  (isCourseComplete(reportCard.lessonsComplete)) and threaded through CourseHero.tsx into
  CourseSidebar.tsx via the exact same optional-prop shape resumeLessonId/reportCard already
  established, not a second, separately-fetched signal; the milestone's own capture form
  reuses Batch 2's real submitToKit()/useKitSubscribe() -> /api/capture -> captures table +
  Kit mirror seam with intent: 'course_completion' and placement: 'course_completion' — the
  real, durable 'cohort' record this loop's own word implies, per the design reasoning
  documented in courseCompletion.ts's header (a real interested-completer row in the existing
  captures table, not a new table whose only content would duplicate what captures already
  captures); placement: 'course_completion' carries NO entry in src/lib/kitCatalog.ts's own
  PLACEMENT_TAG map (deliberately — no real Kit tag id exists for it, and this stream cannot
  create one; resolveKitTagIds() already treats an unmapped placement as 'skip, do not tag',
  the same already-proven-safe path this file's own LESSON_SHARE_CLICK_PLACEMENT precedent
  documents), so this ships correctly today with zero risk of mistagging a real Kit tag ID;
  tag: 'subscriber_general' passed explicitly so a completer still lands in the real, existing
  general-subscriber Kit segment even without a dedicated tag; every new UI string reviewed
  directly against RULING-201 §9's BANNED list (streaks, 'one of only X,' leaderboard,
  comparison to other students, artificial urgency) and confirmed clean — no percentage, no
  fabricated number, no cohort price/date/enrollment mechanism invented (RULING-201 §10
  reserves those for the operator, unchanged by this batch); a signed-out visitor's course
  page renders unregressed, confirmed via a real dev-server curl against the built
  /courses/zeo-itam-autumn-2026 page (HTTP 200, zero 'Course complete' text present); npm run
  build succeeds, .vercel/output/static stays at exactly 202 HTML files and
  .vercel/output/functions holds exactly one _render.func (zero new server routes — the
  derived-signal-plus-existing-capture-seam design needs none); npm run test passes at
  277/277 (SOW-7's own 277-test baseline plus this batch's 6 new courseCompletion.test.ts
  tests are already counted in that 277, since this batch's tests were authored and passing
  in the same working tree before SOW-7's own commit landed — see §0 for the real ordering);
  npm run typecheck exits 0 at 134 hints (SOW-7's own 132-hint-plus-this-batch's-2 baseline —
  investigated directly, not accepted as unexplained drift: this batch's own
  CompletionMilestone.tsx contributes exactly 2 new hints, both the same pre-existing
  ts(6385) 'FormEvent is deprecated' hint every other Kit-capture-form component in this repo
  already produces, e.g. Subscribe.tsx's own identical import); npx eslint . exits clean;
  make verify exits 0, twice-certified against the real final base commit (bafcefc, SOW-7's
  own landed commit, re-verified after discovering SOW-7 committed mid-session — see §0), zero
  '✗' markers across both full runs; git status --short shows exactly 6 files touched (3 new,
  3 modified plumbing files) staged by explicit pathspec, zero overlap with SOW-7's own
  write-set (src/components/lesson/LessonContent.tsx, LessonReply.tsx, LessonReply.test.tsx —
  confirmed untouched, unread beyond git status/diff needed to identify whose changes they
  were); the commit lands on school-backend (never main), stacked directly on SOW-7's own
  bafcefc, and is pushed to origin/school-backend; main does not contain it."
restaufwand: "A real, provisioned Supabase Cloud project remains unprovisioned (operator
  checkpoint, unchanged since Batch 1) — this batch performs no new query and no new RLS
  policy of its own (it reuses Batch 6's own already-fetched reportCard.lessonsComplete and
  Batch 2's own already-proven captures write path), so there is no new live-database claim
  for this batch to prove beyond what Batches 2/4/6 already did. No UI/UX visual design pass
  beyond reusing this repo's own existing card/border/icon primitives (Award from
  lucide-react, the same family CourseLiveBadge and ReportCard already use). THE REAL, OPEN
  PRODUCT QUESTION THIS BATCH CORRECTLY DID NOT ANSWER, per RULING-201 §10's own exclusion: no
  cohort price, no cohort date, no enrollment/payment mechanism exists anywhere in this
  batch's code — a completer's 'I'm interested' submission produces a real captures row and a
  Kit mirror attempt (intent: course_completion) and nothing else; what happens after that
  signal (an automated Kit sequence, a manual follow-up, a dedicated enrollment page) is the
  operator's own later product decision, named here explicitly so a future reader does not
  mistake this batch's silence on that question for an oversight. A real, small follow-up
  named explicitly for whoever owns Kit's dashboard next: create a real
  place_course_completion tag in Kit's account (form 9802920) and add its real numeric id to
  src/lib/kitCatalog.ts's KIT_TAG_IDS/PLACEMENT_TAG, the same small, mechanical, already
  -precedented follow-up this file's own LESSON_SHARE_CLICK_PLACEMENT comment already names for
  a different placement — until then, a course_completion submission is durably recorded in
  captures and mirrored to Kit's general list, just without its own dedicated segment tag.
  This is RULING-201 §9's own LAST remaining engagement loop (1 resume, 2 checkpoints, 3
  report card, 4 persistent character — explicitly NOT this stream's scope, a separate SOW —
  5 lesson reply, 6 completion cohort) to ship; loop 4 (persistent character) remains
  correctly unstarted and out of this batch's scope, per the dispatch's own explicit
  exclusion."
ledger:
  - claim: branch-verified-then-a-real-concurrent-stream-commit-discovered-mid-session-and-
      handled-without-a-file-conflict
    state: SHIPPED
    commit: c36eec2
    check: "git checkout school-backend confirmed at session start; git branch --show-current
      -> school-backend. `sow-lint --locate`/`--mint` both read n=7 free (SOW-7 not yet landed
      on disk at that read time) — this batch's own dispatch explicitly anticipated this
      ('a sibling SOW-7 dispatched around the same time as you may also land on this branch —
      if you see it when you start, that's expected, work around it, don't touch its files').
      Mid-session, after this batch's own files (courseCompletion.ts/.test.ts,
      CompletionMilestone.tsx, plus edits to CourseHero.tsx/CourseSidebar.tsx/index.tsx) were
      already written and this batch's own typecheck/test/build verification was underway,
      git log revealed SOW-7 had committed for real (bafcefc, 'school-backend Batch 7: lesson
      REPLY loop'). Confirmed directly, not assumed: git diff bafcefc --stat against this
      batch's own working tree showed ONLY this batch's own 3 modified files
      (CourseHero.tsx/CourseSidebar.tsx/index.tsx, +29 lines total, purely additive optional-
      prop threading) — zero overlap with SOW-7's own write-set
      (src/components/lesson/LessonContent.tsx, LessonReply.tsx, LessonReply.test.tsx,
      confirmed via git log --oneline -- <path> and git diff --stat against those exact
      files). SOW-7's own SOW (read AFTER this batch's own code was already written, per this
      batch's own dispatch instruction not to read a concurrent SOW for scope guidance) names
      the identical coexistence from its own side (§ restaufwand: 'this batch's own working
      tree... was found, mid-session, to already carry real, uncommitted changes to
      CourseHero.tsx, CourseSidebar.tsx, index.tsx, plus new untracked files
      courseCompletion.ts/.test.ts, CompletionMilestone.tsx... self-labeled... school-backend
      Batch 7/8... left completely untouched and unread'). Both sessions independently
      confirmed no real conflict and staged only their own files by explicit pathspec — no
      naive git add -A or git commit -a on either side. Re-ran the full verification suite
      (typecheck/test/eslint/build/make verify, twice) against the real, final base (bafcefc)
      before committing, not merely trusted from the earlier in-flight state."
    gate: "git log --oneline -3 (bafcefc present as parent before this batch's own commit);
      git diff bafcefc --stat (exactly this batch's own 3 files, +29/-0); git status --short
      post-verification (exactly 6 files: 3 new, 3 modified, zero SOW-7 files present, since
      SOW-7's own commit already absorbed its own write-set)."
  - claim: completion-signal-is-derived-not-durably-stamped-reasoned-explicitly-because-the-
      course-is-still-growing
    state: SHIPPED
    commit: c36eec2
    check: "REAL STORAGE DESIGN DECISION, made explicitly per this batch's own dispatch
      ('reason through this like every prior batch's table-design decisions'). Considered and
      REJECTED: a new completed_at timestamp column on lesson_progress or a new small table
      recording the MOMENT of course completion. Two concrete reasons, both verified against
      real content before writing this claim, not asserted: (1)
      content/courses/zeo-itam-autumn-2026/_course.md's own description field states directly
      this course is NOT finished ('published lesson by lesson as the 17-week semester
      runs... this one is not finished — it grows in step with the live class, so expect new
      lessons most weeks through December') — confirmed by reading the real file, not assumed
      from the dispatch's own '13 as of this session, but READ THE REAL FILE' instruction
      alone; a durably-stamped completion moment would need an explicit invalidation step the
      moment a 14th lesson lands, which this batch would have had to invent and which
      RULING-201 §10 does not ask for. A derived signal (isCourseComplete(reportCard.
      lessonsComplete)) self-corrects automatically the moment totalLessons grows, since
      reportCard.ts's own lessonsComplete.possible already reflects the course's real,
      current total on every read. (2) The two concrete reasons this batch's own dispatch
      named FOR a durable stamp ('so a later batch can trigger an email,' 'so the milestone
      doesn't depend on re-deriving from N lesson rows every time') were checked and found not
      to justify new storage today: no later batch triggering a completion email has been
      dispatched or scoped (RULING-201 §10 reserves that same class of not-yet-scoped
      decision), and re-deriving costs zero new queries — this batch reads the SAME
      reportCard.lessonsComplete Batch 6's own useReportCard() hook already fetches for the
      page's other UI, confirmed by inspection that courseCompletion.ts imports zero Supabase
      client and issues zero query of its own. THE REAL DURABLE 'COHORT' RECORD THIS LOOP'S
      OWN WORD IMPLIES, per this claim's own reasoning: not a stamped moment, but a real row
      in the EXISTING captures table (Batch 2) the moment a completer uses this batch's own
      milestone capture form — reusing infrastructure this stream already built and proved
      correct rather than a new table whose only content would duplicate captures. node
      scripts/check-rls-coverage.mjs stays at exactly 3 tables, confirmed directly, not
      merely expected from the design choice."
    gate: "node scripts/check-rls-coverage.mjs -> '4 migration file(s), 3 table(s), zero RLS
      violations' — byte-identical to SOW-7's own baseline; git diff --stat supabase/
      (empty — zero migration files touched); src/lib/stores/courseCompletion.test.ts's own
      dedicated test ('self-corrects when the course grows: a reader complete against 13
      lessons is no longer complete once possible grows to 18') proves the derived design's
      own self-correcting property directly, not just asserted in prose."
  - claim: reused-batch-6s-own-lessonscomplete-ratio-directly-zero-new-lesson-counting-logic
    state: SHIPPED
    commit: c36eec2
    check: "Per this batch's own dispatch's explicit instruction to check reuse before
      re-deriving: src/lib/stores/courseCompletion.ts's isCourseComplete(ratio: Ratio):
      boolean imports ONLY the Ratio type from './reportCard' — zero import of lesson_progress
      row shapes, zero new .eq()-scoped query, zero re-implementation of the stale-lesson-id
      exclusion Batch 6's own buildReportCard() already handles (a lesson_progress row for a
      since-removed/renamed lesson id already cannot inflate reportCard.lessonsComplete past
      the course's real, current total — see reportCard.ts's own realLessonIds intersection,
      unchanged and untouched by this batch). src/views/course/index.tsx computes
      courseComplete = reportCard ? isCourseComplete(reportCard.lessonsComplete) : false using
      the SAME reportCard object useReportCard(course) already fetches for Batch 6's own
      ReportCard.tsx render — confirmed by inspection that this batch adds no second
      useReportCard()/useCourseProgress() call and no second network read."
    gate: "src/lib/stores/courseCompletion.test.ts (6 vitest tests, zero Supabase mock in
      scope — same 'pure, unit-testable in total isolation' discipline reportCard.ts's own
      buildReportCard() established): true when earned===possible>0; false when
      earned<possible; false for 0/0 (an empty/misconfigured course is never complete by
      omission); false for a fresh reader (0 of N); the self-correcting-on-course-growth case;
      a defensive case for a corrupted earned>possible ratio never reading as complete. npm
      run typecheck: 0 errors."
  - claim: milestone-ui-mounted-in-the-existing-sidebar-not-a-modal-copy-reviewed-against-the-
      banned-list
    state: SHIPPED
    commit: c36eec2
    check: "src/views/course/CompletionMilestone.tsx mounts inside CourseSidebar.tsx directly
      below Batch 6's own ReportCard, gated on hasSubscribed && courseComplete — a natural
      extension of the same surface loops 1/3/5 already live on (the dispatch's own explicit
      preference: 'likely on the course page itself... rather than an interrupting modal'),
      wired through CourseHero.tsx and views/course/index.tsx using the exact same optional-
      prop-threading shape resumeLessonId/reportCard already established (confirmed via git
      diff that CourseHero.tsx/CourseSidebar.tsx/index.tsx's own existing prop-threading code
      paths were extended, not rewritten). COPY REVIEW AGAINST RULING-201 §9's BANNED LIST,
      done explicitly: the real rendered strings ('Course complete', 'You have finished every
      lesson in this course. That is real, earned work — Rod runs a paid cohort for readers
      who want to go further with this material in a live group. If that is you, say so below
      and he will follow up directly.', 'Noted. Rod will be in touch.', \"I'm interested\")
      carry zero streak count, zero 'one of only X' framing, zero leaderboard or cross-user
      comparison, zero fabricated number, zero artificial urgency ('the cohort closes soon' is
      a real product decision left correctly unanswered, per RULING-201 §10) — a direct grep
      across the file for streak/leaderboard/'one of only'/urgency-adjacent vocabulary returns
      zero hits outside this file's own header comment citing the banned list itself. Register
      checked against rod-register (RULING-007 §3) before finalizing: plain, sincere,
      restrained — 'closer to a diploma than a badge,' stated once, not repeated or escalated
      on every visit (the milestone re-renders identically on every return visit once
      courseComplete is true — no first-time-only flourish, no dismiss-and-never-see-again
      state, since a real earned fact does not need a one-time animation to be real)."
    gate: "Direct grep across CompletionMilestone.tsx and courseCompletion.ts for BANNED-list
      vocabulary (streak/leaderboard/one of only/behind/urgent/limited/hurry/closes soon) —
      zero hits outside the header comments' own citation of the list; a real dev-server curl
      against the built /courses/zeo-itam-autumn-2026 page (signed-out visitor) returned HTTP
      200 with zero 'Course complete' text present, confirming the gate hides the section
      correctly for the common case."
  - claim: funnel-connection-reuses-batch-2s-real-capture-seam-with-a-distinct-intent-invents-
      no-cohort-product
    state: SHIPPED
    commit: c36eec2
    check: "CompletionMilestone.tsx's own form calls useKitSubscribe({ intent:
      'course_completion', tag: 'subscriber_general', placement: 'course_completion', fields:
      { source: 'course_completion' } }) — the SAME hook (src/hooks/useKitSubscribe.ts) and
      SAME underlying submitToKit() -> /api/capture -> captures table + Kit mirror path
      Subscribe.tsx (the article-island capture surface) and every other real capture surface
      on this site already use, per this batch's own dispatch's explicit instruction to reuse
      Batch 2's real infrastructure rather than invent a second capture path. placement:
      'course_completion' is a NEW string with deliberately NO entry added to
      src/lib/kitCatalog.ts's PLACEMENT_TAG map — verified directly against that file's own
      resolveKitTagIds()/placementTagName() logic (unchanged by this batch) that an unmapped
      placement already, safely resolves to 'skip, do not tag' rather than a runtime error or
      a mistagged real Kit tag id — the exact same already-shipped, already-proven-safe
      pattern that file's own LESSON_SHARE_CLICK_PLACEMENT constant documents for a different,
      still-real-id-pending placement. tag: 'subscriber_general' passed explicitly (a REAL,
      existing Kit tag id, KIT_TAG_IDS.subscriber_general) so a completer's submission still
      lands in a real segment today, not silently untagged. THIS BATCH INVENTS NO COHORT
      PRODUCT: grep across CompletionMilestone.tsx and courseCompletion.ts for
      price/cost/$/enrol/dollar/date-adjacent vocabulary returns zero hits — the milestone's
      own copy says only that a paid cohort exists and asks the reader to say they're
      interested; what happens after a real captures row + Kit mirror attempt exists is left
      entirely to the operator, per RULING-201 §10's own explicit exclusion, restated in this
      batch's own restaufwand."
    gate: "grep for PLACEMENT_TAG entries in kitCatalog.ts confirms 'course_completion' is
      NOT present (git diff src/lib/kitCatalog.ts is empty — this batch touches that file not
      at all); grep across this batch's own two new files for price/cost/\\$/enrol/dollar
      returns zero hits; useKitSubscribe's own submit() path (unchanged, Batch 2/Subscribe.tsx
      precedent) is the only network call CompletionMilestone.tsx makes."
  - claim: full-verification-suite-green-twice-certified-against-the-real-final-base-commit
      -zero-new-tables-zero-new-routes-zero-new-deps
    state: SHIPPED
    commit: c36eec2
    check: "Re-ran the FULL suite against the real, final base (bafcefc, SOW-7's own landed
      commit) after discovering the concurrent-commit — not merely trusted from the
      in-flight/pre-discovery state. npm run typecheck: 'Result (427 files): 0 errors, 0
      warnings, 134 hints' — SOW-7's own 132-hint baseline plus this batch's own 2 new hints
      (CompletionMilestone.tsx's FormEvent import/usage, the SAME pre-existing ts(6385)
      deprecated-type hint Subscribe.tsx's own identical import already produces elsewhere in
      this repo — confirmed by grep, not a novel warning class). npm run test: 'Test Files 33
      passed (33)' / 'Tests 277 passed (277)' — SOW-7's own 277-test count already includes
      this batch's 6 new courseCompletion.test.ts tests, since this batch's own tests were
      authored and passing in the shared working tree before SOW-7's own commit landed (see
      the concurrent-stream claim above for the real ordering); zero test removed, zero
      assertion weakened. node scripts/check-rls-coverage.mjs: '4 migration file(s), 3
      table(s), zero RLS violations' — unchanged. git diff package.json package-lock.json:
      empty — zero new dependency. .vercel/output/static/**/*.html count: 202, unchanged.
      .vercel/output/functions: exactly one _render.func, unchanged — this batch adds ZERO new
      server routes. npx eslint . -> clean. make verify: full 9-stage gate, run from a
      genuinely clean state (make clean && make verify) TWICE against this real final base,
      '✓ verify complete — safe to deploy' both times, grep -c '✗' -> 0 against both full
      logs. git status --short confirmed the exact declared write-set staged by explicit
      pathspec (6 files: 3 new — courseCompletion.ts, courseCompletion.test.ts,
      CompletionMilestone.tsx — and 3 modified plumbing files — CourseHero.tsx,
      CourseSidebar.tsx, views/course/index.tsx) with zero stray/scratch files leaked and zero
      overlap with SOW-7's own write-set. git push origin school-backend succeeded
      (bafcefc..c36eec2), its own pre-push hook independently re-ran typecheck as a
      third-party confirmation (same 134-hint result). git log --oneline origin/main does NOT
      contain c36eec2 (confirmed directly post-push) — branch isolation held."
    gate: "make verify (twice against bafcefc-based tree, both exit 0, zero '✗'); npm run test
      (277 passed); npm run typecheck (0 errors, exit 0, 134 hints, investigated and
      explained); node scripts/check-rls-coverage.mjs (3 tables, zero violations, unchanged);
      npx eslint . (clean); git diff package.json package-lock.json (empty); git push origin
      school-backend (succeeded, pre-push hook green); git log --oneline origin/main | grep
      c36eec2 (empty — confirms isolation)."
---

# SOW-8: school-backend Batch 8 (Completion cohort) — derived course-completion detection, a
quiet milestone surface, and the real funnel connection, without inventing the cohort product

Direct execution of RULING-201 §9 loop (6), the last of the four remaining engagement loops
after SOW-5/6/7's own sequencing. RULING-201's own spec text for this loop is one phrase
("completion cohort"); Master's scope-resolution note (relayed from the operator) fixed the
real shape: a genuine milestone for a reader who finishes the pilot course, understood as the
real trigger point for RULING-201 §3b's own magnet -> newsletter/lesson -> cohort funnel
ladder, not a standalone feature.

## 0 — BRANCH, VERIFIED FIRST, PER RULING-202 §8 — AND A REAL CONCURRENT-STREAM FINDING

Before touching any file: `git checkout school-backend` in the work repo, confirmed via `git
branch --show-current`. At session start, `sow-lint --locate`/`--mint` both read the next free
SOW number as 7 — SOW-7 (the lesson-reply loop, dispatched around the same time, per this
batch's own dispatch's own explicit anticipation) had not yet landed on disk. This batch wrote
its own files against that starting state.

**Mid-session, a real concurrent-stream commit was discovered**, not silently absorbed or
routed around: `git log` showed SOW-7 had committed for real (`bafcefc`). Checked directly,
not assumed: `git diff bafcefc --stat` against this batch's own working tree showed *only*
this batch's own three modified files (`CourseHero.tsx`/`CourseSidebar.tsx`/`index.tsx`, +29
lines, purely additive optional-prop threading) — zero overlap with SOW-7's own write-set
(`LessonContent.tsx`, `LessonReply.tsx`, `LessonReply.test.tsx`). SOW-7's own SOW (read only
*after* this batch's own code was already written, per the dispatch's own instruction not to
read a concurrent SOW for scope guidance) names the identical coexistence from its own side —
both sessions independently found the other's uncommitted work mid-session, confirmed no real
conflict, and staged only their own files by explicit pathspec. **No file conflict occurred on
either side** — flagged for Master below as a real process finding (the shared, non-worktree-
isolated branch), same as SOW-7 itself flagged it, not because the mechanism prevented a
collision but because both sessions happened to check `git status` before staging.

The full verification suite (typecheck/test/eslint/build/`make verify`, twice) was re-run
against the real, final base (`bafcefc`) after this discovery — not merely trusted from the
earlier, pre-discovery in-flight state. This batch's own commit (`c36eec2`) landed stacked
directly on `bafcefc`.

## 1 — WHAT SHIPPED

One commit (`c36eec2`, pushed to `origin/school-backend`), 6 files: `src/lib/stores/
courseCompletion.ts` (the pure derivation) and its test; `src/views/course/
CompletionMilestone.tsx` (the UI); three plumbing files extended, not rewritten —
`CourseHero.tsx`, `CourseSidebar.tsx`, `views/course/index.tsx` — the same three files every
prior engagement-loop batch (4, 6) already threaded an optional prop through, now carrying a
fifth, `courseComplete`, the same way.

## 2 — THE STORAGE DECISION: DERIVED, NOT DURABLY STAMPED, BECAUSE THE COURSE IS STILL GROWING

The real design call this batch's own dispatch asked to be reasoned through explicitly, same
discipline every prior batch's table-vs-no-table decision used. Considered and **rejected**: a
new `completed_at` timestamp on the course (a new column on `lesson_progress`, or a new small
table) to durably record the *moment* of completion.

Two concrete reasons, verified against real content, not asserted:

1. **The course is not finished.** `content/courses/zeo-itam-autumn-2026/_course.md`'s own
   `description` field says so directly: "published lesson by lesson as the 17-week semester
   runs... this one is not finished — it grows in step with the live class, so expect new
   lessons most weeks through December." A durably-stamped completion moment would need an
   explicit invalidation step the moment a 14th lesson lands — this batch would have had to
   invent that step, and RULING-201 §10 does not ask for it. A **derived** signal
   (`isCourseComplete(reportCard.lessonsComplete)`) self-corrects automatically: the moment
   `totalLessons` grows, `reportCard.lessonsComplete.possible` grows with it (Batch 6's own
   aggregation, unchanged), and `earned === possible` becomes false again with zero migration,
   zero cleanup job, zero new code path. Derivation is not just cheaper here — it is *more
   correct* for a course whose own total is not fixed.
2. The two concrete reasons the dispatch itself named *for* a durable stamp — "so a later
   batch can trigger an email," "so the milestone doesn't depend on re-deriving from N lesson
   rows every time" — were checked and found not to justify new storage today: no later batch
   triggering a completion email has been scoped (the same class of not-yet-decided product
   question RULING-201 §10 reserves), and re-deriving costs *zero new queries* — this batch
   reads the exact `reportCard.lessonsComplete` object Batch 6's own `useReportCard()` hook
   already fetches for the page's other UI. `courseCompletion.ts` imports zero Supabase
   client and issues zero query of its own.

**The real durable "cohort" record this loop's own word implies is not a stamped moment — it's
a real row in the existing `captures` table (Batch 2)**, the moment a completer uses this
batch's own milestone form. See §4 below. `node scripts/check-rls-coverage.mjs` stays at
exactly 3 tables, unchanged from SOW-7's own baseline.

## 3 — REUSE, NOT RE-DERIVATION: BATCH 6'S OWN lessonsComplete RATIO, DIRECTLY

Per this batch's own dispatch's explicit instruction to check reuse before re-deriving:
`isCourseComplete(ratio: Ratio): boolean` imports *only* the `Ratio` type from
`reportCard.ts` — zero lesson-counting logic of its own, zero re-implementation of Batch 6's
own stale-lesson-id exclusion (a `lesson_progress` row for a since-removed/renamed lesson
already cannot inflate `lessonsComplete` past the course's real, current total —
`reportCard.ts`'s own `realLessonIds` intersection, untouched here). `views/course/index.tsx`
computes `courseComplete` from the *same* `reportCard` object `useReportCard(course)` already
fetches for Batch 6's own `ReportCard.tsx` render — no second hook call, no second network
read.

## 4 — THE FUNNEL CONNECTION, WITHOUT INVENTING THE COHORT PRODUCT

`CompletionMilestone.tsx`'s form calls `useKitSubscribe({ intent: "course_completion", tag:
"subscriber_general", placement: "course_completion", fields: { source: "course_completion" }
})` — the *same* hook and underlying `submitToKit()` → `/api/capture` → `captures` table + Kit
mirror path `Subscribe.tsx` and every other real capture surface already use. `placement:
"course_completion"` is a new string deliberately *not* added to `kitCatalog.ts`'s
`PLACEMENT_TAG` map: `resolveKitTagIds()` already treats an unmapped placement as "skip, do
not tag" — the same, already-proven-safe pattern that file's own `LESSON_SHARE_CLICK_PLACEMENT`
constant documents for a different, still-real-id-pending placement. `tag:
"subscriber_general"` (a real, existing Kit tag id) is passed explicitly so a completer still
lands in a real segment today.

This batch invents **no** cohort price, date, or enrollment mechanism — a direct grep across
both new files for price/cost/$/enrol/dollar-adjacent vocabulary returns zero hits. The
milestone's own copy states only that a paid cohort exists and asks the reader to say they're
interested; what happens after a real `captures` row + Kit mirror attempt exists is the
operator's own later decision, per RULING-201 §10's own explicit exclusion.

## 5 — THE MILESTONE UI, AND THE BANNED-LIST REVIEW

`CompletionMilestone.tsx` mounts inside `CourseSidebar.tsx` directly below Batch 6's
`ReportCard`, gated on `hasSubscribed && courseComplete` — not an interrupting modal, per the
dispatch's own explicit preference, and a natural extension of the same surface loops 1/3/5
already live on. Wired through `CourseHero.tsx`/`index.tsx` using the exact optional-prop
shape `resumeLessonId`/`reportCard` already established.

**Copy reviewed against RULING-201 §9's BANNED list directly**, checked against `rod-register`
(RULING-007 §3) before finalizing: the real rendered strings — "Course complete," "You have
finished every lesson in this course. That is real, earned work — Rod runs a paid cohort for
readers who want to go further with this material in a live group. If that is you, say so
below and he will follow up directly," "Noted. Rod will be in touch," "I'm interested" — carry
zero streak count, zero "one of only X" framing, zero leaderboard or cross-user comparison,
zero fabricated number, zero artificial urgency. A direct grep across both new files for
BANNED-list-adjacent vocabulary returns zero hits outside the files' own header comments
citing the list. Register: closer to a diploma than a badge — stated once, not escalated on
repeat visits (no first-time-only animation, no dismiss-and-lose-it state, since a real earned
fact does not need a one-time flourish to be real).

## 6 — VERIFICATION, RE-RUN AGAINST THE REAL FINAL BASE

Re-ran the full suite against `bafcefc` (SOW-7's own real, landed base) after discovering the
concurrent commit, not merely trusted from the earlier in-flight state. `npm run typecheck`: 0
errors, 134 hints (SOW-7's own 132-hint baseline plus this batch's own 2 — both the same
pre-existing `ts(6385)` deprecated-`FormEvent`-import hint `Subscribe.tsx`'s identical import
already produces elsewhere in this repo, confirmed by grep, not a novel warning class). `npm
run test`: 277/277 (SOW-7's own count already includes this batch's 6 new
`courseCompletion.test.ts` tests, authored and passing in the shared tree before SOW-7's own
commit landed). `node scripts/check-rls-coverage.mjs`: 3 tables, unchanged. `git diff
package.json package-lock.json`: empty. Route count held at 202; exactly one `_render.func`,
unchanged — zero new server routes. `npx eslint .`: clean. `make verify`: twice-certified
against the real final base, zero `✗` markers. A real dev-server curl against the built course
page confirmed a signed-out visitor sees zero "Course complete" text (HTTP 200, unregressed).

## 7 — WHAT REMAINS OPEN

**restaufwand**, named precisely: a real Supabase Cloud project remains unprovisioned (operator
checkpoint, unchanged since Batch 1) — this batch performs no new query and no new RLS policy,
so there is no new live-database claim to prove beyond what Batches 2/4/6 already did. No cohort
price, date, or enrollment mechanism exists anywhere in this batch's code — correctly left to
the operator per RULING-201 §10. A real, small follow-up named explicitly: create a real
`place_course_completion` Kit tag and add its numeric id to `kitCatalog.ts`, the same class of
already-precedented follow-up `LESSON_SHARE_CLICK_PLACEMENT` already names for a different
placement — until then, a completion submission is durably recorded in `captures` and mirrored
to Kit's general list, without its own dedicated segment tag. **This is RULING-201 §9's last
remaining engagement loop to ship** — loop 4 (persistent character) remains correctly
unstarted, a separate SOW, out of this batch's scope.

**Findings for Master's review, named explicitly, none silently absorbed:**
- §0's concurrent-stream coexistence — a real, reproduced case of two stream sessions sharing
  one non-worktree-isolated working tree, resolved safely on both sides only because both
  sessions checked `git status` before staging, not because the mechanism prevented it. Same
  finding SOW-7 itself already flagged from its own side — cited here as independent
  confirmation, not a new discovery. Worth Master's explicit judgment on whether
  `school-backend`'s remaining concurrent-dispatch batches (if any) should use isolated
  worktrees rather than the shared `work_worktree` this stream's frontmatter names.
- §2's derived-not-durable storage decision — reasoned and tested (including the specific
  self-correcting-on-course-growth case), but worth Master's explicit sign-off as the standing
  pattern for any future "is X complete" signal this stream computes from a growing content
  set, the same discipline SOW-6's own ever-correct re-attempt rule and SOW-4's owner-scoped
  RLS design already received.
- §4's unmapped `placement: "course_completion"` Kit tag gap — real, safe, already-precedented
  (`LESSON_SHARE_CLICK_PLACEMENT`), but a genuine outstanding item for whoever next has access
  to Kit's dashboard, named in restaufwand rather than silently left for someone to
  rediscover.
- **Pre-existing, out-of-scope, correctly left alone (circle of control)**: the same `npm
  audit` advisories every prior batch already recorded — this batch adds zero new
  dependencies, confirmed via `git diff package.json package-lock.json` showing no changes.

## 8 — CHANNEL AUDIT

All decisions, the real findings (the concurrent-stream coexistence, the derived-vs-durable
storage reasoning, the reuse-not-re-derivation confirmation, the funnel-connection design, the
BANNED-list review) and every judgment call this session made are filed in this SOW chain, not
left in chat prose. No ruling-request is open from this rev — the findings above are flagged
for Master's *awareness and optional ruling*, not framed as a blocking fence. RULING-201 §9's
own six engagement loops are now fully shipped (loops 1/2/3/5/6 by this stream's own batches 4
through 8; loop 4, persistent character, remains a separate, not-yet-dispatched SOW).

— school-backend stream, profrod-site, 2026-08-18
