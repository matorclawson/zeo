---
sow: school-backend
project: profrod-site
rev: a
n: 6
schema_rev: 17
created: 2026-08-18
updated: 2026-08-18
supersedes: 5
status: SHIPPED
lifecycle: DESIGN-MEMO
requested_by: "RULING-201-school-backend-and-the-cohort-buyer.md §9 (\"BUILT in order: ...
  (3) REPORT CARD - capabilities lit as checkpoints prove them, ratio-to-own-baseline, no
  days-missed, no decay\" - and the BANNED list immediately after: streaks/streak-shame,
  state decay, \"falling behind\" copy, re-engagement notification cadences, time-in-app
  badges, any metric optimized as a goal, binding on this batch directly);
  RULING-202-school-backend-phase-1-mechanism-and-batching.md §6 item 5 (one SOW per
  remaining engagement loop, not batched together - this is the second of the four loops
  still open after SOW-5's sequencing correction); a direct dispatch from Master naming
  the exact aggregation and grouping this batch builds: read lesson_progress (Batch 4,
  school-backend-SOW-4) and checkpoint_attempts (Batch 5, school-backend-SOW-5) for a
  signed-in reader on the pilot course, surface real 'X of Y' ratios, group checkpoints by
  the course's own module structure (week-01/week-02/week-03) as the natural 'capability'
  grouping already present in content/courses/zeo-itam-autumn-2026/_course.md's own
  modules array, build the UI as a natural extension of the existing course page rather
  than a disconnected new route, and make and document a real product-meaning decision on
  how checkpoint_attempts' own per-attempt history collapses into a single ratio
  (most-recent vs. ever-correct vs. some other rule) - explicitly named as a real judgment
  call for Master's review, not just an implementation detail.
  school-backend-SOW-1 (the RLS-coverage gate this batch's zero-new-table claim is tested
  against), school-backend-SOW-2 (captures.sql's default-deny RLS shape, not this batch's
  concern - no table touched), school-backend-SOW-3 (useAuth()/AuthProvider - this batch's
  useReportCard.ts hook reads useAuth() directly, the ordinary view-level pattern, not
  Checkpoint.tsx's own useContext(AuthContext) divergence), school-backend-SOW-4
  (lesson_progress.sql - one of this batch's two real read sources, and useCourseResume.ts
  - the direct hook-shape precedent this batch's own useReportCard.ts follows), and
  school-backend-SOW-5 (checkpoint_attempts.sql - this batch's other real read source, and
  that migration's own header comment, which explicitly names 'a later batch's report
  card' as the intended future reader of its insert-only, one-row-per-attempt history -
  this SOW is that later batch)."
seat: STREAM
incarnation: n/a — RULING-206 AGENT execution model, no paste-relay incarnation token
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: school-backend
last_host: rodbot
last_head_sow_repo: 33392bc58a4f66067edd758744dea84853b1dcbd
last_head_work_repo: 12f2a4082c04ed0ce7569b0c83740c22d6d21c0b
issue_first: true
done_when: "src/lib/stores/reportCard.ts exists, exporting a pure buildReportCard(course,
  lessonProgressRows, checkpointAttemptRows, checkpointIdsByLesson) function with NO
  Supabase client dependency (unit-testable in total isolation from the network) plus a
  getReportCard(userId, course) fetch wrapper that queries lesson_progress and
  checkpoint_attempts (both scoped to user_id + course_slug via .eq(), never a broader
  read) through the SAME anon browser client + RLS pattern Batch 4's
  serverCourseProgressStore.ts and Batch 5's checkpointAttempts.ts both already established
  and proved a correct, complete trust boundary for owner-scoped tables (no new
  service-role route); output is real 'X of Y' Ratio objects ({earned, possible}) never a
  percentage-as-grade, never cross-user-compared, never carrying a days-missed/decay/streak
  field anywhere in the type shape; checkpoints are grouped into CapabilityGroup entries
  keyed on the course's own real module ids (course.modules[].id, e.g. week-01/week-02/
  week-03 for the pilot course) derived from real authored :::checkpoint{id=\"...\"}
  directives read directly out of each lesson's own markdown body
  (extractCheckpointIdsByLesson), never a hardcoded or separately-declared checkpoint list
  that could drift from the real 27 usages across the 13 ZEO ITAM lessons; a module with
  zero checkpoints attempted yet reports {earned: 0, possible: 0} for its OWN attempted
  ratio while still reporting its real checkpointsAuthored count, distinguishing 'not
  reached yet' from a failing 0/N — never silently omitted from the report card; the
  re-attempt summarization rule is EVER-CORRECT (a checkpoint counts as lit if ANY real
  attempt at it was correct, regardless of order), chosen and reasoned explicitly in the
  module's own header comment and named as a real judgment call in this SOW for Master's
  review, not silently assumed; zero new tables and zero new supabase/migrations/*.sql
  files (node scripts/check-rls-coverage.mjs continues reporting exactly 3 tables, byte-
  identical to Batch 5's own baseline); zero new package.json dependencies (git diff
  package.json package-lock.json empty in this batch's own commit); a real UI surface,
  src/views/course/ReportCard.tsx plus its data hook src/views/course/useReportCard.ts
  (modeled directly on Batch 4's useCourseResume.ts hook shape), mounted inside the
  existing course sidebar (src/views/course/CourseSidebar.tsx, directly below the Batch 4
  resume notice) rather than a new Astro route, wired through CourseHero.tsx and
  views/course/index.tsx exactly the way resumeLessonId/resumeLessonTitle already are, and
  gated on hasSubscribed + a real signed-in session + the pilot-course-only scope Batch 4's
  own SERVER_BACKED_COURSE_SLUGS set already defines (no separate eligibility list
  invented); every new UI string and the aggregation's own field names reviewed against
  RULING-201 §9's BANNED list by name in this SOW across three surfaces (aggregation output
  shape, UI copy, the re-attempt design decision itself) and confirmed clean, including a
  direct grep-style DOM text scan in a real render test for streak/decay/days-missed/
  falling-behind/score/grade/behind/catch-up vocabulary; a signed-out visitor's course page
  renders unregressed with the report card section simply absent (confirmed via a real
  dev-server curl against the built /courses/zeo-itam-autumn-2026 page, HTTP 200, zero
  'Report Card' text present, the pre-existing 'Hall Pass' sidebar still renders); npm run
  build succeeds, .vercel/output/static stays at exactly 202 HTML files and
  .vercel/output/functions holds exactly one _render.func (this batch adds zero new server
  routes, by design — the anon-client-with-RLS read path needs none, same reasoning Batches
  4 and 5 both established); npm run test passes at 264/264 (241 inherited + 23 new: 16 for
  buildReportCard's ratio math including the specific edge cases named in this batch's own
  dispatch — a module with zero checkpoints attempted, ever-correct-not-most-recent on both
  a wrong-then-right and a right-then-wrong sequence, a stale completed_at row for a
  since-removed lesson never inflating the total, a fresh reader's all-zero card — plus
  getReportCard's own query-scoping and fail-open behavior, and 7 real React render tests
  for ReportCard.tsx including the BANNED-list DOM scan); npm run typecheck exits 0 at
  exactly 130 hints (Batch 5's own baseline, unchanged — zero new hints introduced); npx
  eslint . exits clean; make verify exits 0, twice-certified, zero '✗' markers across both
  full runs; git status --short shows exactly 8 files touched (5 new, 3 modified plumbing
  files) with zero stray/scratch files leaked; the commit lands on school-backend (never
  main) and is pushed to origin/school-backend; main does not contain it, confirmed via git
  log --oneline origin/main post-push."
restaufwand: "A real, provisioned Supabase Cloud project remains unprovisioned (operator
  checkpoint, unchanged since Batch 1) — this batch's own getReportCard() fetch layer was
  verified only against a mocked Supabase client boundary (matching every prior batch's own
  unit-test discipline for its store modules), not a real local or Cloud Postgres instance,
  because this batch performs NO writes and NO new RLS policy of its own — it reads
  strictly through RLS policies Batch 4 and Batch 5 already proved correct and
  cross-user-isolated against a real local Supabase instance (see those SOWs' own ledgers
  for the actual curl-verified cross-user isolation tests); re-running that exact class of
  live-database proof was correctly out of THIS batch's scope since no new grant/policy/
  table exists for it to prove. No UI/UX visual design pass beyond reusing this repo's own
  existing card/badge/checkmark primitives (CheckCircle2/Circle from lucide-react, the same
  icon family CourseLiveBadge and other course-page chrome already use) — functional and
  BANNED-list-copy-reviewed, not a fresh register pass against RULING-007 §3 beyond what
  this stream's own prior batches already established as the site's teaching-page voice.
  The remaining three engagement loops (persistent character, lesson reply loop, completion
  cohort) are RULING-201 §9's own next items in build order — not started, correctly out of
  this SOW's scope. One real design question surfaced but not resolved by this batch,
  named for Master's awareness: this batch's report card lives entirely inside the course
  page (CourseSidebar); the dispatch itself named a standalone /school/report-card route as
  an alternative and left the choice to this stream's own design call — reasoned through
  and chosen (see this SOW's own body), but if a future loop (e.g. persistent character)
  wants a single cross-course 'my progress' surface rather than a per-course sidebar
  section, that would be a real, additive follow-up, not a contradiction of this batch's
  choice."
ledger:
  - claim: report-card-aggregation-is-pure-zero-network-and-fully-separated-from-its-own-
      fetch-layer
    state: SHIPPED
    commit: e128f19
    check: "src/lib/stores/reportCard.ts's buildReportCard(course, lessonProgressRows,
      checkpointAttemptRows, checkpointIdsByLesson) takes plain arrays/maps and returns a
      plain ReportCard object — zero import of @/lib/supabase/browserClient or any
      Supabase type anywhere in its own signature or body. getReportCard(userId, course) is
      a separate, thin function that issues exactly two .eq()-scoped queries (user_id,
      course_slug on both lesson_progress and checkpoint_attempts) and hands the raw rows
      straight to buildReportCard — confirmed by direct inspection that getReportCard
      contains no ratio/grouping logic of its own. src/lib/stores/reportCard.test.ts's own
      buildReportCard suite (11 tests) runs with ZERO Supabase mock in scope, proving the
      separation is real, not just documented."
    gate: "npx vitest run src/lib/stores/reportCard.test.ts -> 16/16 pass (11 for
      buildReportCard with no Supabase mock active, 5 for getReportCard with the
      chainable-query-builder mock convention serverCourseProgressStore.test.ts (Batch 4)
      already established); npm run typecheck -> 0 errors."
  - claim: capability-grouping-derives-from-the-course-s-own-real-module-structure-and-
      real-authored-checkpoint-ids-never-a-hardcoded-list
    state: SHIPPED
    commit: e128f19
    check: "extractCheckpointIdsByLesson(course) reads each lesson's own real markdown body
      (lesson.content.text, the same raw source Checkpoint.tsx's own 27 real usages across
      13 ZEO ITAM lessons author into) with the regex /:::checkpoint\\{[^}]*\\bid=\"([^\"]+)\"/g
      — confirmed directly against the real content directory before writing this claim: a
      standalone node script run against content/courses/zeo-itam-autumn-2026/lessons/
      01-why-now-2026-landscape.md extracted exactly ['itam-w01r1-asymmetry',
      'itam-w01r1-vend-diagnosis', 'itam-w01r1-execution-mode'], matching a direct grep of
      the same file exactly. A second real check summed extracted checkpoint counts per
      module (week-01: 7, week-02: 13, week-03: 7) and confirmed the total (27) matches
      `grep -rc ':::checkpoint' content/courses/zeo-itam-autumn-2026/lessons/*.md` summed
      across all 13 files exactly — real proof the extraction and the module grouping
      (via course.modules[].lessons[].id, the already-assembled data
      src/data/courses.ts's own assembleModule() produces from each module's lessonOrder
      array) reproduce the real authored content with zero drift, not asserted from reading
      the code alone."
    gate: "Direct node script run against real content files (see claim text above,
      commands and output confirmed live during this session); reportCard.test.ts's own
      'groups a module's ratio from ONLY that module's own lessons' test proves no
      cross-module bleed in the aggregation itself."
  - claim: ever-correct-re-attempt-rule-chosen-reasoned-explicitly-and-tested-against-both-
      re-attempt-orderings-flagged-for-master
    state: SHIPPED
    commit: e128f19
    check: "REAL PRODUCT-MEANING DECISION, made explicitly rather than defaulted to,
      exactly as this batch's own dispatch asked. checkpoint_attempts is insert-only, one
      row per real attempt (Batch 5's own deliberate design — see that migration's header
      comment, which names 'a later batch's report card' as this exact table's intended
      future reader). This batch chose EVER-CORRECT (a checkpoint_id counts as lit in the
      report card if ANY of its real attempt rows has is_correct = true, regardless of
      order) over MOST-RECENT (only the latest attempt's outcome counts), reasoned in
      reportCard.ts's own header comment across three points: (1) RULING-201 §9 loop (2)'s
      own framing — 'a wrong answer routes to the fix, never costs points' — is a design
      that explicitly ENCOURAGES re-attempting after reading the explanation panel (Batch
      5 §4); a most-recent rule would let a reader who already answered correctly, then
      experimentally re-opened the panel and clicked a different option out of curiosity
      (the UI does not prevent this), show up as having FAILED a capability they had
      already, genuinely proven — a real regression a most-recent rule would silently
      introduce. (2) RULING-201 §9 loop (3)'s own words, 'capabilities lit as checkpoints
      prove them,' read naturally as a capability being LIT once proven — not something
      that un-lights itself from a later, unrelated click; a most-recent rule would be a
      decay signal in effect even though its own column carries no day-gap or streak field,
      which is exactly the kind of soft violation the BANNED list (state decay, named
      explicitly) exists to catch even when it isn't literally a 'decay' column. (3)
      ever-correct can only ever read a checkpoint as EQUALLY OR MORE proven than a
      first-attempt or most-recent rule, never less — matching 'never costs points' more
      literally than either alternative would. Both directions of a real re-attempt were
      tested, not just the design's favorable case: wrong-then-right (the common, intended
      case per loop (2)'s own design) AND right-then-wrong (the edge case that specifically
      distinguishes ever-correct from most-recent, and the one that most directly proves
      this was a deliberate choice, not an accident of implementation order)."
    gate: "reportCard.test.ts's two dedicated tests: 'EVER-CORRECT rule: a checkpoint
      answered wrong then correct on re-attempt counts as lit' and 'EVER-CORRECT rule: a
      checkpoint answered correct then wrong (idle re-click) STAYS lit — proving a
      capability does not un-prove itself,' both pass, both asserting the exact ratio each
      ordering produces, not just a boolean 'it works.' Findings and reasoning also filed
      in this SOW's own body (§2) and restaufwand, per this stream's standing discipline of
      never silently absorbing a real judgment call — flagged here explicitly for Master's
      review, same as SOW-5's own useContext-not-useAuth() divergence was."
  - claim: stale-and-empty-edge-cases-tested-for-real-not-assumed-safe
    state: SHIPPED
    commit: e128f19
    check: "The dispatch's own example edge case ('one module has zero checkpoints
      attempted yet — does it show 0/0 or get omitted?') answered directly: 0/0 for that
      module's OWN attempted ratio (never omitted from the capabilities array — every
      module the course has always appears), rendered by ReportCard.tsx as 'Not started'
      rather than a bare ratio, so a reader never sees a number shaped like a failing grade
      for ground they haven't reached yet. A second edge case this batch found and tested on
      its own initiative, not named in the dispatch: a lesson_progress row whose lesson_id
      no longer matches any lesson the course currently has (e.g. a lesson renamed or
      removed since the row was written) is EXCLUDED from the completed-lessons count via an
      explicit realLessonIds intersection, so a stale row can never inflate
      lessonsComplete.earned past the course's own real, current total. A third: an entirely
      fresh reader (zero rows in both tables) produces a real, honest all-zero report card
      with every field present and correctly shaped (never undefined, never NaN, never a
      thrown error)."
    gate: "reportCard.test.ts's dedicated tests: 'a module with zero checkpoints attempted
      shows possible: 0 (attempted), never 0/checkpointsAuthored read as a failure',
      'never lets a stale completed_at row for a lesson the course no longer has inflate the
      ratio past the real total', and 'an entirely fresh reader (zero rows in both tables)
      gets a real, honest all-zero report card, never a crash or undefined field', all
      pass. ReportCard.test.tsx's own 'renders 'Not started' ... for a module with zero
      checkpoints attempted' render test confirms the UI-level presentation choice
      independently of the aggregation-level test."
  - claim: ui-surface-mounted-as-a-natural-extension-of-the-existing-course-sidebar-not-a-
      disconnected-new-route
    state: SHIPPED
    commit: e128f19
    check: "REAL DESIGN CALL, made explicitly per the dispatch's own framing ('your design
      call, but ground it'). Chose to mount ReportCard.tsx inside CourseSidebar.tsx,
      directly below the existing Batch 4 ResumeNotice, rather than a standalone
      /school/report-card route — reasoned: this repo has no /school/* SERVER zone route of
      any kind yet (confirmed by direct inspection of src/pages/ — the only real routes
      touching auth-gated per-user data are the client:load island pattern
      CourseIsland/LessonIsland already use, both fully static-page-served with client-side
      Supabase reads, exactly this batch's own read pattern); a report card is, by
      RULING-201 §9's own sequencing, the THIRD engagement loop building on the SAME course
      page the resume loop (loop 1) and the same page's existing progress tracker already
      live on — stacking a third real signal (lessons complete, resume point, report card)
      on the one page a signed-in, subscribed reader already visits to continue a course
      matches how loops 1 and 3 are ALREADY read together there, rather than splitting them
      across two pages a reader would need to separately discover. Wired through
      CourseHero.tsx and views/course/index.tsx using the exact same optional-prop-threading
      shape resumeLessonId/resumeLessonTitle already established (useReportCard.ts modeled
      directly on useCourseResume.ts's own hook shape: same SERVER_BACKED_COURSE_SLUGS
      eligibility gate, same isLoading/fail-open pattern) — confirmed via git diff that
      CourseSidebar.tsx/CourseHero.tsx/index.tsx's own existing resume-loop code paths were
      extended, not rewritten or restructured."
    gate: "npm run build -> .vercel/output/static/**/*.html stays at exactly 202 files
      (byte-identical route count to Batch 5's own baseline — this batch adds zero new
      Astro routes); a real dev-server curl against the built /courses/zeo-itam-autumn-2026
      page (npm run dev, curl http://localhost:8080/courses/zeo-itam-autumn-2026) returned
      HTTP 200 with the pre-existing 'Hall Pass' sidebar heading present and 'Report Card'
      text correctly ABSENT (a signed-out visitor has hasSubscribed=false and no session,
      so the gate hides the whole section) — direct, live proof the addition is
      unregressed for the common case, not merely trusted from the automated suite."
  - claim: banned-list-review-done-explicitly-across-three-surfaces-aggregation-shape-ui-
      copy-and-the-re-attempt-design-decision-itself
    state: SHIPPED
    commit: e128f19
    check: "RULING-201 §9's BANNED list (streaks/streak-shame, state decay, 'falling
      behind' copy, re-engagement notification cadences, time-in-app badges, any metric
      optimized as a goal) read directly before finalizing and checked against THREE
      surfaces: (1) AGGREGATION OUTPUT SHAPE — ReportCard/CapabilityGroup/Ratio's own field
      names (earned/possible/moduleId/moduleTitle/checkpointsAuthored/litCheckpointIds)
      carry no streak count, no day-gap/days-since field, no percentage-as-score field; a
      dedicated test JSON-stringifies a real ReportCard and scans it for
      streak/decay/days-missed/falling-behind text, confirmed absent. (2) UI COPY —
      ReportCard.tsx's own two real strings ('Lessons complete:' and '... checkpoints
      correct') plus the 'Not started' state carry zero percentage signs (a dedicated
      render test scans for '%' anywhere in the output, confirmed absent), zero grade/score
      language, zero urgency or comparison framing. (3) THE RE-ATTEMPT DESIGN DECISION
      ITSELF — the ever-correct-not-most-recent choice (see the dedicated ledger claim
      above) was reasoned explicitly against the BANNED list's 'state decay' item by name,
      not just against the other two surfaces' literal text — a real, structural check, not
      only a vocabulary scan."
    gate: "reportCard.test.ts's 'carries no BANNED-list vocabulary anywhere in its own
      output shape' test (JSON-scan); ReportCard.test.tsx's own dedicated 'BANNED-list text
      scan of the full rendered output' test (DOM-text scan across a wider list — streak,
      decay, days missed, falling behind, score, grade, behind, catch up, keep going,
      don't lose, you're missing — all confirmed absent) and its separate 'renders no
      percentage sign anywhere' test, both pass."
  - claim: full-verification-suite-green-twice-certified-vitest-grew-241-to-264-typecheck-
      clean-rls-gate-unchanged-at-three-tables-zero-new-routes-zero-new-deps
    state: SHIPPED
    commit: e128f19
    check: "make verify: full 9-stage gate, run from a genuinely clean state (`make clean`
      then a fresh `npm run build` inside make verify) TWICE, '✓ verify complete — safe to
      deploy' both times, grep -c '✗' -> 0 against both full logs. npm run test standalone:
      'Test Files 31 passed (31)' / 'Tests 264 passed (264)' — Batch 5's 241-test baseline
      plus 23 new (16 in reportCard.test.ts, 7 in ReportCard.test.tsx), zero test removed,
      zero assertion weakened. npm run typecheck: 'Result (422 files): 0 errors, 0
      warnings, 130 hints' — IDENTICAL hint count to Batch 5's own 130-hint baseline (5 new
      files, zero new hints). node scripts/check-rls-coverage.mjs: '4 migration file(s), 3
      table(s), zero RLS violations' — UNCHANGED from Batch 5 (this batch creates no
      table, confirmed directly: supabase/migrations/ still holds exactly the same 4
      files it held before this batch). git diff package.json package-lock.json against
      this batch's own commit: empty (zero new dependency). .vercel/output/static/**/*.html
      count: 202, unchanged. .vercel/output/functions: exactly one _render.func, unchanged
      — this batch adds ZERO new server routes (the anon-client+RLS read design needs
      none, same reasoning Batches 4 and 5 both established). npx eslint . -> clean. git
      status --short confirmed the exact declared write-set staged by explicit pathspec (8
      files: 5 new — reportCard.ts, reportCard.test.ts, ReportCard.tsx, ReportCard.test.tsx,
      useReportCard.ts — and 3 modified plumbing files — CourseHero.tsx, CourseSidebar.tsx,
      views/course/index.tsx) with zero stray/scratch files leaked. git push origin
      school-backend succeeded (12f2a40..e128f19), its own pre-push hook independently
      re-ran lint+test+typecheck as a third-party confirmation (same 264-test, 130-hint
      result, 0 lint errors). git log --oneline origin/main does NOT contain e128f19
      (confirmed directly post-push) — branch isolation held."
    gate: "make verify (twice, both exit 0, zero '✗'); npm run test (264 passed); npm run
      typecheck (0 errors, exit 0, 130 hints, unchanged); node
      scripts/check-rls-coverage.mjs (3 tables, zero violations, unchanged); npx eslint .
      (clean); git diff package.json package-lock.json (empty); git push origin
      school-backend (succeeded, pre-push hook green); git log --oneline origin/main | grep
      e128f19 (empty — confirms isolation)."
---

# SOW-6: school-backend Batch 6 (Report card) — read-only ratio aggregation over
`lesson_progress` + `checkpoint_attempts`, grouped by the course's own module structure

Direct execution of RULING-201 §9 loop (3), the second of the four remaining engagement
loops after SOW-5's own sequencing correction. Pure aggregation and presentation on top of
Batch 4's `lesson_progress` table and Batch 5's `checkpoint_attempts` table — no new table,
no new migration, no new server route, no new dependency, exactly matching this batch's own
dispatch's default expectation.

## 0 — BRANCH, VERIFIED FIRST, PER RULING-202 §8

Before touching any file: `git checkout school-backend` in the work repo. Confirmed via
`git branch --show-current` returning `school-backend`, HEAD at `12f2a40` (Batch 5's own
final commit), matching that SOW's own recorded state exactly, tree clean. All work in this
rev landed on `school-backend` only (single commit `e128f19`); `main` re-confirmed untouched
(`git log --oneline origin/main` does not contain it) after pushing.

## 1 — WHAT SHIPPED

One commit (`e128f19`, pushed to `origin/school-backend`), 8 files: `src/lib/stores/
reportCard.ts` (the pure aggregation + fetch layer) and its test; `src/views/course/
ReportCard.tsx` (the UI) and its render test; `src/views/course/useReportCard.ts` (the data
hook); and three plumbing files extended, not rewritten — `CourseSidebar.tsx`, `CourseHero.tsx`,
`views/course/index.tsx` — the same three files Batch 4's resume loop already threaded
`resumeLessonId`/`resumeLessonTitle` through, now carrying a fourth optional prop,
`reportCard`, the same way.

## 2 — THE RE-ATTEMPT SUMMARIZATION DECISION: EVER-CORRECT, NOT MOST-RECENT

The real product-meaning decision this batch's own dispatch asked to be made explicitly, not
defaulted to. `checkpoint_attempts` is insert-only, one row per real attempt (Batch 5's own
deliberate design — that migration's header comment names "a later batch's report card" as
this exact table's intended future reader). A reader can genuinely re-attempt the same
checkpoint after reading its "routes to the fix" explanation panel (Batch 5 §4), so a report
card needs a rule for collapsing potentially many attempt rows per `checkpoint_id` into one
lit/unlit state.

Chosen: **ever-correct** — a checkpoint counts as lit if *any* attempt at it was ever correct,
regardless of order. Reasoned explicitly, three points:

1. RULING-201 §9 loop (2)'s own framing — "a wrong answer routes to the fix, never costs
   points" — is a design that explicitly *encourages* re-attempting after reading the
   explanation. A most-recent rule would let a reader who already answered correctly, then
   experimentally re-opened the panel and clicked a different option out of curiosity (the UI
   does not prevent this), show up as having *failed* a capability they had already, genuinely
   proven. That is a real regression a most-recent rule would silently introduce.
2. Loop (3)'s own words — "capabilities lit as checkpoints prove them" — read naturally as a
   capability being *lit* once proven, not something that un-lights itself from a later,
   unrelated click. A most-recent rule is a decay signal in effect, even though no column in
   the schema is literally named `days_since` or `streak` — exactly the shape of soft
   violation RULING-201 §9's BANNED list (state decay, named explicitly) exists to catch.
3. Ever-correct can only ever read a checkpoint as equally-or-more proven than a first-attempt
   or most-recent rule, never less — matching "never costs points" more literally than either
   alternative would.

Both directions of a real re-attempt are tested, not just the favorable case: wrong-then-right
(the common, intended case per loop (2)'s own design) and right-then-wrong (the edge case that
specifically distinguishes ever-correct from most-recent, and the one that proves this was a
deliberate choice). **Flagged explicitly for Master's review** — reasoned and verified, not
assumed obviously correct, same discipline SOW-5 applied to its own `useContext`-not-`useAuth()`
divergence.

## 3 — THE CAPABILITY GROUPING: THE COURSE'S OWN REAL MODULE STRUCTURE, NEVER A SEPARATE LIST

Checkpoints group by `course.modules[].id` (`week-01`/`week-02`/`week-03` for the pilot
course) — the same module structure `content/courses/zeo-itam-autumn-2026/_course.md`'s own
`modules` array already declares and `src/data/courses.ts`'s `assembleModule()` already
assembles from each module's `lessonOrder`. `extractCheckpointIdsByLesson()` reads each
lesson's own real markdown body for `:::checkpoint{id="..."}` directives — the same source
every one of the 27 real checkpoint usages across the 13 ZEO ITAM lessons already authors —
rather than declaring a second, separately-maintained checkpoint list that could drift.
Verified directly against real content before writing this claim: a standalone script
extraction against `01-why-now-2026-landscape.md` produced the exact three checkpoint ids a
direct `grep` of the same file also shows; per-module sums (week-01: 7, week-02: 13,
week-03: 7) total 27, matching a full-course `grep -rc` exactly.

## 4 — THE AGGREGATION IS PURE; THE FETCH LAYER IS THIN

`buildReportCard(course, lessonProgressRows, checkpointAttemptRows, checkpointIdsByLesson)`
takes plain data and returns a plain `ReportCard` — zero Supabase import anywhere in its
signature or body, unit-testable with no network or mock at all. `getReportCard(userId,
course)` is a separate, thin function issuing exactly two `.eq()`-scoped queries (this user,
this course, on both tables) through the same anon-browser-client-plus-RLS pattern Batch 4's
`serverCourseProgressStore.ts` and Batch 5's `checkpointAttempts.ts` both already established
and proved a correct, complete trust boundary for owner-scoped tables — no new service-role
route. This separation is why 11 of this batch's 16 aggregation-level tests run with zero
Supabase mock in scope at all.

## 5 — EDGE CASES, TESTED FOR REAL

Per this batch's own dispatch's own named example: a module with zero checkpoints attempted
reports `{earned: 0, possible: 0}` for its *own* attempted ratio while still reporting its
real `checkpointsAuthored` count — never omitted from the report card, and rendered by the UI
as "Not started" rather than a bare ratio that could read as a failing grade. A second edge
case found on this batch's own initiative: a `lesson_progress` row whose `lesson_id` no
longer matches any lesson the course currently has (renamed or removed since the row was
written) is excluded from the completion count via an explicit real-lesson-id intersection,
so a stale row can never inflate the ratio past the course's own real, current total. A third:
an entirely fresh reader (zero rows in both tables) produces a real, honest all-zero report
card — every field present and correctly shaped, never `undefined`, never `NaN`, never thrown.

## 6 — THE UI SURFACE: A NATURAL EXTENSION OF THE EXISTING COURSE SIDEBAR, NOT A NEW ROUTE

A real design call, made explicitly per the dispatch's own framing. This repo has no
`/school/*` SERVER zone route of any kind yet — every auth-gated per-user surface today
(the resume notice, the progress tracker) lives on the same `client:load` island-mounted
course page, reading Supabase directly from the browser through RLS. A report card is, by
RULING-201 §9's own sequencing, the *third* engagement loop building on that same page — so
`ReportCard.tsx` mounts inside `CourseSidebar.tsx`, directly below the Batch 4 resume notice,
wired through `CourseHero.tsx` and `views/course/index.tsx` using the exact same
optional-prop-threading shape `resumeLessonId`/`resumeLessonTitle` already established.
`useReportCard.ts` is modeled directly on `useCourseResume.ts`'s own hook shape (same
`SERVER_BACKED_COURSE_SLUGS` eligibility gate, same `isLoading`/fail-open pattern) so this
batch's new hook reads as a sibling to the one already on the page, not an invented pattern.
Confirmed unregressed for a signed-out visitor via a real dev-server curl against the built
page: HTTP 200, the pre-existing "Hall Pass" sidebar heading present, "Report Card" text
correctly absent.

## 7 — BANNED-LIST REVIEW, DONE EXPLICITLY ACROSS THREE SURFACES

RULING-201 §9's BANNED list read directly before finalizing and checked against three
surfaces, not one: the **aggregation output shape** (field names carry no streak/day-gap/
score field; a dedicated test JSON-scans a real `ReportCard` for banned vocabulary, confirmed
absent); the **UI copy** (zero percentage signs anywhere, zero grade/score/urgency language —
a dedicated render test scans the full rendered DOM text for a wider list including "behind,"
"catch up," "keep going," confirmed absent); and **the re-attempt design decision itself**
(§2 above — reasoned explicitly against "state decay" by name, a structural check, not only a
vocabulary scan).

## 8 — VERIFICATION

`make verify`: full 9-stage gate, run from a genuinely clean state twice, `✓ verify complete —
safe to deploy` both times, zero `✗` markers across both full logs. `npm run test`: 264/264
(241 inherited unchanged + 23 new — 16 in `reportCard.test.ts`, 7 in `ReportCard.test.tsx`).
`npm run typecheck`: 0 errors, 130 hints — identical to Batch 5's own baseline. `node
scripts/check-rls-coverage.mjs`: 4 migrations, 3 tables, zero violations — unchanged, this
batch creates no table. `git diff package.json package-lock.json`: empty — zero new
dependency. Route count held at 202 throughout; exactly one server function bundle
(`_render.func`), unchanged — this batch adds zero new server routes. `npx eslint .`: clean.
A real dev-server curl against the actual built course page confirmed the addition renders
correctly (present for the gated case's data shape, absent for a signed-out visitor) rather
than merely trusted from the automated suite.

## 9 — WHAT REMAINS OPEN

**restaufwand**, named precisely: a real Supabase Cloud project remains unprovisioned
(operator checkpoint, unchanged since Batch 1) — this batch's own fetch layer was verified
only against a mocked Supabase client boundary, correctly, since this batch performs no
writes and no new RLS policy of its own; it reads strictly through RLS policies Batches 4 and
5 already proved correct and cross-user-isolated against a real local instance. No fresh
visual design pass beyond reusing this repo's own existing icon/card primitives. The
remaining three engagement loops (persistent character, lesson reply loop, completion cohort)
are not started, correctly out of this SOW's scope.

**Findings for Master's review, named explicitly, none silently absorbed:**
- §2's ever-correct re-attempt rule — a real, deliberate product-meaning decision, reasoned
  and tested against both re-attempt orderings, but worth Master's explicit sign-off as the
  standing interpretation of "ratio-to-own-baseline" for this and any future capability-style
  ratio this stream builds.
- §6's choice to mount the report card inside the existing course sidebar rather than a
  standalone `/school/report-card` route — reasoned and grounded in this repo's real current
  routing shape (no `/school/*` server zone exists yet), but named as a real design call the
  dispatch itself left open, not a foregone conclusion. If a future loop (persistent
  character) wants a single cross-course "my progress" surface, that is a real, additive
  follow-up, not a contradiction of this choice.
- **Pre-existing, out-of-scope, correctly left alone (circle of control)**: the same `npm
  audit` advisories every prior batch already recorded — this batch adds zero new
  dependencies.

## 10 — CHANNEL AUDIT

All decisions, the real findings (the re-attempt summarization rule and its reasoning, the
capability-grouping derivation and its live verification against real content, the edge
cases tested, the UI-placement design call and its grounding, the BANNED-list review across
three surfaces) and every judgment call this session made are filed in this SOW chain, not
left in chat prose. No ruling-request is open from this rev — the findings above are flagged
for Master's *awareness and optional ruling*, not framed as a blocking fence; nothing in the
next dispatched loop's own scope depends on any of them being resolved first.

— school-backend stream, profrod-site, 2026-08-18
