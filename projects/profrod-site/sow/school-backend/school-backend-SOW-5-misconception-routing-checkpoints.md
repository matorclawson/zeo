---
sow: school-backend
project: profrod-site
rev: a
n: 5
schema_rev: 17
created: 2026-08-18
updated: 2026-08-18
supersedes: 4
status: SHIPPED
lifecycle: DESIGN-MEMO
requested_by: "RULING-201-school-backend-and-the-cohort-buyer.md §9 (\"BUILT in order: (1)
  RESUME... (2) misconception-routing checkpoints - a wrong answer routes to the fix, never
  costs points; ships with the pilot.\" - and the BANNED list immediately after: streaks/
  streak-shame, state decay, \"falling behind\" copy, re-engagement notification cadences,
  time-in-app badges, any metric optimized as a goal); RULING-202-school-backend-phase-1-
  mechanism-and-batching.md §6 item 5 (groups this loop into the LATER \"remaining engagement
  loops\" batch - the written batch order this stream's dispatch corrects against, see below);
  a direct dispatch from Master naming a real sequencing correction: RULING-201 §9 states this
  loop ships WITH the resume loop (Batch 4), but RULING-202 §6, written before Batch 4 started,
  grouped it into the later batch instead; Batch 4 correctly followed RULING-202's own written
  instruction and skipped it (see SOW-4 §8's own restaufwand, which names Batch 5 as
  'the remaining engagement loops... not started'); Master caught this discrepancy after Batch
  4 shipped and, with the operator's direct confirmation, is dispatching THIS loop first among
  the remaining five, closest to RULING-201's original intent even though it lands one batch
  late. Not a defect in Batch 4's own work - Batch 4 did exactly what it was told; this batch
  is simply going first among what was left. school-backend-SOW-1 (the RLS-coverage gate this
  batch's third table is tested against), school-backend-SOW-2 (captures.sql's default-deny
  RLS shape, the shape this batch's own table deliberately does NOT use), school-backend-SOW-3
  (useAuth()/AuthProvider - real Supabase Auth, this batch reads AuthContext directly rather
  than useAuth() itself, a deliberate divergence named below), school-backend-SOW-4
  (lesson_progress.sql - the direct RLS-design precedent this batch's own owner-scoped policy
  follows, and hybridCourseProgressStore.ts - the hybrid-store-conditional-on-session pattern
  this batch's own signed-in-only write follows)."
seat: STREAM
incarnation: n/a — RULING-206 AGENT execution model, no paste-relay incarnation token
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: school-backend
last_host: rodbot
last_head_sow_repo: 0c1fa3326b8fd77c67c8ad3d716f0d9342e60bb9
last_head_work_repo: 12f2a4082c04ed0ce7569b0c83740c22d6d21c0b
issue_first: true
done_when: "supabase/migrations/20260820000000_checkpoint_attempts.sql exists, timestamp later
  than Batch 4's 20260819000000_lesson_progress.sql; creates exactly one table,
  checkpoint_attempts, with user_id references auth.users, NO unique constraint (one row PER
  ATTEMPT, not upserted), and ALTER TABLE ... ENABLE ROW LEVEL SECURITY in the same file; node
  scripts/check-rls-coverage.mjs reports '3 table(s), zero RLS violations' (was 2 tables after
  Batch 4); exactly two RLS policies exist (select, insert - to authenticated, auth.uid() =
  user_id), with NO update or delete policy at all (an attempt is immutable history, a
  deliberate divergence from lesson_progress's own four-policy shape, named and justified); a
  real local Supabase instance confirms a second signed-in user's session cannot SELECT or
  forge-INSERT against a different user's checkpoint_attempts rows (a forged INSERT returns a
  genuine 403 row-level-security violation), that the row's own owner CANNOT update or delete
  their own row either (403 at the GRANT layer, no such grant exists), that the row's owner CAN
  select/insert their own rows normally, and that a signed-out (anon) request gets a genuine
  401; src/components/content/blocks/Checkpoint.tsx's explanation panel (children) moves from
  always-visible-before-answering to a post-submit reveal that opens automatically on a wrong
  answer and stays collapsed-but-reachable on a correct one - the real 'routes to the fix'
  behavior, register 'here's the thing to re-read,' never a penalty; a new optional
  explain-id directive attribute exists for an explicit anchor-jump, purely additive, no
  existing lesson's authored :::checkpoint syntax requires any change; Checkpoint.tsx reads
  AuthContext directly (useContext), not the useAuth() hook, so it degrades to 'no session
  known' rather than throwing when no <AuthProvider/> is mounted above it - documented as a
  deliberate divergence from useAuth()'s own throw-on-missing-provider contract; a signed-in
  reader's checkpoint attempt writes to checkpoint_attempts via the anon browser client + RLS
  (src/lib/stores/checkpointAttempts.ts's recordCheckpointAttempt), best-effort and
  non-blocking, never awaited by the local UI state; courseSlug/lessonId thread from
  views/Lesson.tsx through LessonContent.tsx through MarkdownRenderer.tsx through
  useMarkdownComponents.tsx into the checkpoint directive, so an attempt records against the
  real course/lesson it happened in when available, and records with null course_slug/
  lesson_id on a non-course surface (an article, a note) rather than refusing to record; every
  one of the 13 existing ZEO ITAM lessons' 27 real :::checkpoint usages renders unregressed for
  a signed-out reader (same localStorage-only persistence, same checkpoint-<id> key, same
  correct/incorrect state, confirmed both by static build inspection and a real dev-server
  curl); every new UI string is reviewed against RULING-201 §9's BANNED list by name in this
  SOW and confirmed clean; npm run build succeeds, .vercel/output/static stays at exactly 202
  HTML files and .vercel/output/functions holds exactly one _render.func (this batch adds zero
  new server routes, by design - the anon-client-with-RLS path needs none, same reasoning Batch
  4 established for lesson_progress); npm run test passes at 241/241 (210 inherited + 31 new,
  real branch logic against a mocked Supabase client boundary plus a real React render suite
  for Checkpoint.tsx - the FIRST render test this component has ever had); npm run typecheck
  exits 0 at exactly 130 hints (Batch 4's own baseline, unchanged - a stray unused test import
  was found and fixed during this batch, not left as unexplained drift); npx eslint . exits
  clean; make verify exits 0, twice-certified, zero '✗' markers across both full runs; the
  commit lands on school-backend (never main) and is pushed to origin/school-backend; main does
  not contain it."
restaufwand: "A real, provisioned Supabase Cloud project remains unprovisioned (operator
  checkpoint, unchanged since Batch 1) - every claim in this SOW verified against a real local
  Supabase instance (Docker/Postgres/GoTrue/PostgREST via `supabase start` + `supabase db
  reset`), including the cross-user RLS isolation test and the immutable-history (no update/
  delete grant) test, both the single most security-relevant claims in this batch; whether
  Supabase Cloud's own project-provisioning default ACLs differ from this local CLI project's
  (the same open question Batch 2 flagged for service_role and Batch 4 flagged for
  authenticated) is still genuinely untested without one. No UI/UX visual design pass on the
  explanation-panel affordance beyond reusing Solution.tsx's own existing expandable-panel
  primitives (chevron toggle, bordered panel) - functional and copy-reviewed against RULING-201
  §9's BANNED list, not a fresh design review against RULING-007 §3's register. The report card
  (RULING-201 §9 loop (3), explicitly NOT this batch's job) is the next real consumer of
  checkpoint_attempts' own per-attempt history - this batch records the signal and proves it
  durable and correctly isolated per-user, but builds no reading/aggregation surface over it
  (no query beyond what this batch's own store module needs, which is none - the store only
  ever inserts, never reads, in this batch). The next unit of real work is whichever of the
  four remaining engagement loops (report card, persistent character, lesson reply loop,
  completion cohort) Master dispatches next, per RULING-201 §9's own stated build order - not
  started, correctly out of this SOW's scope."
ledger:
  - claim: checkpoint-attempts-migration-owner-scoped-insert-only-rls-reasoned-explicitly-
      against-both-prior-tables
    state: SHIPPED
    commit: 12f2a40
    check: "supabase/migrations/20260820000000_checkpoint_attempts.sql: user_id uuid not null
      references auth.users(id) on delete cascade, checkpoint_id text not null (the authored
      :::checkpoint{id=\"...\"} attribute, free text not a foreign key - checkpoints are
      content, not a database-owned entity, per R1), course_slug/lesson_id text (both
      nullable - a checkpoint can render on a non-course surface), selected_index integer not
      null, is_correct boolean not null, created_at timestamptz. NO unique constraint and NO
      upsert-on-conflict logic anywhere in this batch's code - a REAL, DELIBERATE DESIGN
      DIVERGENCE from Batch 4's lesson_progress.sql (which upserts on (user_id, course_slug,
      lesson_id)), reasoned explicitly in the migration's own header comment: RULING-201 §9
      loop (3) (the report card, a later batch) reads 'capabilities lit as checkpoints prove
      them, ratio-to-own-baseline' - a ratio needs a real count of attempts and outcomes over
      time, which a single overwritten 'current state' row per checkpoint cannot reconstruct
      once a visitor re-attempts a question. One row PER ATTEMPT preserves that history
      honestly rather than collapsing it, so a later batch's report card has something real to
      read. RLS design, reasoned against BOTH prior tables by name in the migration's own
      comments: captures.sql (Batch 2) is default-deny for anon/authenticated because it has no
      legitimate non-service-role access pattern; lesson_progress.sql (Batch 4) is owner-scoped
      with four policies (select/insert/update/delete) because a signed-in user legitimately
      edits their own progress; checkpoint_attempts is owner-scoped like lesson_progress (a
      checkpoint attempt is unambiguously the attempting user's own data) but with only TWO
      policies (select/insert) and NO update/delete grant at all - an attempt is immutable
      history, and allowing a visitor's own client to rewrite or erase it would corrupt the
      exact ratio-to-own-baseline signal the report card needs later. Explicit `revoke all ...
      from anon`, same second-independent-layer discipline both prior tables established."
    gate: "node scripts/check-rls-coverage.mjs -> '4 migration file(s), 3 table(s), zero RLS
      violations' (was 2 tables after Batch 4 - the THIRD real test of that gate, and the first
      against a table with a genuinely different, narrower policy shape than either prior
      table); src/lib/supabase/checkpointAttempts.migration.test.ts (10 vitest tests, all
      pass): filename convention and timestamp ordering after lesson_progress.sql, exactly one
      CREATE TABLE, auth.users FK present, explicitly NO unique constraint on (user_id,
      checkpoint_id) (asserted directly, not just absent by omission), is_correct/
      selected_index present as plain factual columns with the CREATE TABLE column list itself
      (not the surrounding comment prose, which legitimately discusses the BANNED list by name
      to document its own reasoning) checked clean of streak/decay/attempts-remaining/
      days-since vocabulary, RLS enabled in-file, exactly select+insert policies present AND
      update+delete policies explicitly ABSENT (asserted both directions), anon REVOKE present,
      authenticated GRANT present (select+insert only, not update/delete), zero trigger/
      function (R1)."
  - claim: rls-grant-finding-for-authenticated-confirmed-a-third-time-on-this-exact-local-
      project-not-assumed-to-still-hold
    state: SHIPPED
    commit: 12f2a40
    check: "REAL FINDING, same class as Batch 2's service_role finding and Batch 4's
      authenticated finding, confirmed AGAIN directly against this table specifically rather
      than assumed to carry over from the prior two: ran a genuine local Supabase instance
      (`supabase start` + `supabase db reset`, real Docker/Postgres/GoTrue/PostgREST) and
      confirmed this local CLI project's own ambient default ACL for the public schema does not
      extend SELECT/INSERT to `authenticated` on a table created by the postgres migration
      role - the same gap, reconfirmed on checkpoint_attempts specifically, not inferred from
      the pattern holding twice before. Fixed with an explicit `grant select, insert on table
      checkpoint_attempts to authenticated` in the same migration, deliberately narrower than
      lesson_progress's own four-privilege grant (select/insert/update/delete) - matching this
      table's own two-policy RLS shape exactly, so the GRANT layer and the RLS-policy layer
      agree on what's possible rather than one being more permissive than the other."
    gate: "Real curl tests against the live local PostgREST API (see the cross-user isolation
      claim below for the full command/response set) directly confirmed UPDATE and DELETE both
      403 with 'permission denied for table checkpoint_attempts' and the API's own hint
      ('Grant the required privileges to the current role with: GRANT UPDATE/DELETE ON
      public.checkpoint_attempts TO authenticated') - proving the GRANT layer, not just the RLS
      policy layer, is what blocks those two commands even for a row's own real owner."
  - claim: cross-user-rls-isolation-and-immutability-behaviorally-proven-against-two-real-
      users-not-asserted
    state: SHIPPED
    commit: 12f2a40
    check: "THE SINGLE MOST SECURITY-RELEVANT CLAIM IN THIS BATCH, verified for real against a
      genuine local Supabase instance, same rigor as Batch 4's own cross-user test. Signed up
      two real, independent users via the local Auth API (user A, user B - real signup, real
      access tokens, real distinct auth.uid() values). User A inserted a real row for
      themselves (201, confirmed, real returned row). Using ONLY user B's real session token:
      (1) SELECT of all checkpoint_attempts rows returned [] - user A's row genuinely invisible
      to user B, not client-filtered; (2) SELECT scoped to user A's own user_id also returned
      []; (3) an INSERT attempting to FORGE a row claiming user_id = user A's id returned a
      genuine 403, {\"code\":\"42501\",...\"new row violates row-level security policy for
      table \\\"checkpoint_attempts\\\"\"} - proving WITH CHECK is load-bearing on this table
      too. Using user A's OWN real token against their OWN real row: (4) UPDATE returned 403
      'permission denied for table checkpoint_attempts' (the GRANT-layer block, not an RLS
      policy denial - no UPDATE policy exists at all, so this fails before RLS is even
      evaluated) - proving an attempt is genuinely immutable, not just protected from OTHER
      users; (5) DELETE returned the same 403 GRANT-layer block. POSITIVE CONTROLS: (6) user A
      reading their own row returned 200 with correct data; (7) user A inserting a SECOND real
      attempt at the SAME checkpoint_id returned 201 with a genuinely NEW row id, and (8) a
      follow-up SELECT confirmed TWO distinct rows now exist for that (user, checkpoint_id)
      pair - real, direct proof the insert-only, one-row-per-attempt design behaves as intended
      under a real re-attempt, not just asserted from the schema's own lack of a unique
      constraint; (9) a request with no session at all (anon role) got a genuine 401
      'permission denied for table checkpoint_attempts' (blocked at the GRANT layer, matching
      the revoke all ... from anon line)."
    gate: "All nine requests (three cross-user negative tests, two immutability tests against
      the row's own real owner, two positive-control reads/re-attempts, one anon-denial, one
      initial insert) run as real curl requests against the real local PostgREST API with real,
      distinct JWTs, output read directly and quoted above, not assumed from the policy's SQL
      text alone. Test users and their rows cleaned up via `supabase stop` (backing store
      discarded) after verification, confirmed via git status --short showing zero scratch
      files leaked into the tracked tree."
  - claim: checkpoint-explanation-panel-moves-from-always-visible-spoiler-to-a-real-post-
      submit-routes-to-the-fix-reveal
    state: SHIPPED
    commit: 12f2a40
    check: "REAL FINDING, the core design correction this batch makes to already-shipped,
      widely-used code: read src/components/content/blocks/Checkpoint.tsx (pre-existing,
      unmodified by any prior batch) directly against a real authored lesson's own
      :::checkpoint usage (content/courses/zeo-itam-autumn-2026/lessons/
      01-why-now-2026-landscape.md) and confirmed the `children` slot (the body text between
      the :::checkpoint{...} line and the closing :::, which every one of the 27 real checkpoint
      usages across ZEO ITAM Autumn 2026 uses to carry a real explanation of the correct answer)
      rendered UNCONDITIONALLY, before the reader had even answered - spoiling the question and
      leaving RULING-201 §9 loop (2)'s 'routes to the fix' requirement nowhere further to go
      (the component already revealed the correct answer as inline text on a wrong submission,
      but never routed anywhere - the dispatch's own framing that 'routes to the fix' is
      stronger than 'shows the answer' was a real, correctly-named gap). FIXED: children now
      renders inside a collapsible panel (visually and interactively modeled on this repo's own
      existing Solution.tsx block - chevron toggle, bordered panel, Eye-adjacent register -
      reused rather than inventing new UI) that is invisible before answering, OPENS
      AUTOMATICALLY on a wrong submission (real 'routes to the fix' - the reader is taken to the
      explanation, not left to go looking for it), and stays available but COLLAPSED on a
      correct submission (reinforcement, never forced). New optional explain-id directive
      attribute (:::checkpoint{... explain-id=\"some-heading-id\"}) renders an explicit anchor
      link inside the panel for an author who wants to send a reader to a specific nearby
      section - purely additive, no existing lesson sets it, confirmed via grep that zero of the
      13 lesson files use this attribute today. NOTE ON A REAL LIMIT NAMED, NOT WORKED AROUND:
      this repo has no rehype-slug plugin (confirmed directly - grepped the full remark/rehype
      pipeline in MarkdownRenderer.tsx and found remarkGfm + remarkDirective + a custom
      directive plugin only), so headings do NOT auto-generate id attributes - an author-set
      explain-id can only resolve if that heading also happens to get an id some OTHER way
      (this repo's own HeadingH2/HeadingH3 markdown overrides DO already slugify+id every H2/H3,
      confirmed in markdownComponents.tsx, so in practice every lesson heading already has a
      real id an author can target) - documented in the prop's own doc comment rather than
      silently assumed to always resolve."
    gate: "src/components/content/blocks/Checkpoint.test.tsx (15 real React Testing Library
      render tests, the FIRST render test this component has EVER had - confirmed via search
      that zero test file referenced Checkpoint.tsx before this batch): question/options render
      with the explanation absent before answering (the real regression fix, asserted
      directly); a wrong answer both shows the incorrect state AND persists to localStorage
      under checkpoint-<id> unchanged; a correct answer shows 'Correct.'; a saved answer
      restores as submitted on remount; a wrong answer opens the explanation panel
      automatically with the exact register 'Here's the thing to re-read'; a correct answer
      shows 'Why this is the answer' collapsed, expandable on click; explainHref renders a real
      anchor link with the correct href when set, absent when not; a checkpoint authored with
      NO children shows no explanation panel at all (nothing to route to); a BANNED-list text
      scan of the full rendered output after a wrong answer, confirming no streak/try-again/
      attempt-count/days-behind/falling-behind language anywhere. ALSO real, live confirmation
      beyond the automated suite: ran a genuine `npm run dev` server and curl'd the actual
      built lesson-1 page - 3 'Quick check' checkpoints render, explanation text ('Think about
      which number stops growing first' from the content-kit's own live fixture, and the real
      lesson-1 explanations) is CORRECTLY ABSENT from the pre-answer static HTML, matching the
      automated assertion exactly rather than merely trusting it."
  - claim: checkpoint-reads-authcontext-directly-not-useauth-a-deliberate-divergence-from-
      batch-3s-own-throw-on-missing-provider-contract
    state: SHIPPED
    commit: 12f2a40
    check: "REAL DESIGN JUDGMENT CALL, flagged for Master's review rather than inherited
      silently: src/contexts/auth/useAuth.ts (Batch 3) deliberately THROWS if no
      <AuthProvider/> is mounted above it - documented there as correct for VIEW-level
      auth-gating code (views/Lesson.tsx, views/course/useCourseResume.ts), where a missing
      provider is a real bug worth surfacing loudly. Checkpoint.tsx is a genuinely different
      class of consumer: a leaf content-kit block reused across every markdown surface this
      repo has (lessons, articles, notes - confirmed via grep, MarkdownRenderer.tsx is
      consumed by LessonContent.tsx, views/Note.tsx, views/Video.tsx, and
      views/article/ArticleBody.tsx), and its signed-out, localStorage-only behavior must keep
      working unconditionally, including inside a future unit-render test that doesn't happen
      to wrap it in <AuthProvider/> - confirmed this is not hypothetical: the pre-existing
      src/components/content/MarkdownRenderer.test.tsx renders <MarkdownRenderer/> with NO
      <AuthProvider/> wrapper at all (its 4 tests don't currently render checkpoint content, so
      this was previously latent, not yet triggered). Chose useContext(AuthContext) directly
      (bypassing the useAuth() hook's own throw) so a missing provider degrades to 'no session
      known' (user = null) rather than crashing - confirmed every REAL production mount path
      (RoutedIsland and ViewIsland, the only two any markdown-rendering view uses) does wrap
      children in IslandProviders -> <AuthProvider/>, so this divergence changes nothing about
      production behavior; it only changes what happens in a test or future edge case that
      doesn't provide one. Named explicitly as a genuinely different judgment call than Batch
      3's own useAuth()-throws decision, not asserted as obviously correct."
    gate: "npm run test -> the full pre-existing MarkdownRenderer.test.tsx suite (4 tests,
      unmodified, rendering with no AuthProvider) still passes unchanged after this batch's
      Checkpoint.tsx edit - direct, real proof the useContext-not-useAuth choice holds;
      Checkpoint.test.tsx's own dedicated test ('never throws or crashes when no
      <AuthProvider/> is mounted') asserts this directly and explicitly, not just incidentally
      via the other suite passing."
  - claim: courseslug-lessonid-threaded-through-markdownrenderer-so-a-signed-in-attempt-
      records-against-its-real-course
    state: SHIPPED
    commit: 12f2a40
    check: "MarkdownRenderer.tsx gained two new OPTIONAL props (courseSlug, lessonId),
      forwarded into useMarkdownComponents(context) (also newly optional, defaulting to {}),
      which now memoizes on those two fields (was an empty array before this batch) and wraps
      CheckpointComponent in a small inline closure supplying them - every OTHER directive
      component (callout, tabs, steps, solution, etc.) is completely unaffected, confirmed by
      inspection that only the `checkpoint` entry in the components map changed shape.
      views/Lesson.tsx -> LessonContent.tsx (gained a new optional courseSlug prop) ->
      MarkdownRenderer is the one real call site that supplies real values (slug/lessonId from
      useParams()); every other MarkdownRenderer consumer (views/Note.tsx, views/Video.tsx,
      views/article/ArticleBody.tsx, src/pages/articles/[slug].astro's own render chain)
      supplies neither, confirmed via grep that none of those call sites were touched by this
      batch - they get courseSlug/lessonId as undefined, which recordCheckpointAttempt's own
      migration-backed nullable columns handle correctly (a signed-in reader's attempt on an
      article still records, just without a course attached, which is correct - those surfaces
      genuinely are not course lessons). The `checkpoint` field's own TYPE in
      MarkdownComponents changed from `typeof CheckpointComponent` (now wrong, since
      CheckpointComponent's real signature also accepts courseSlug/lessonId, which are NOT
      directive attributes) to `ComponentType<CheckpointDirectiveProps>` (the directive's own
      real, author-facing prop shape) - a real type-correctness fix this batch made, not
      incidental, confirmed by npm run typecheck passing at 0 errors."
    gate: "npm run typecheck -> 0 errors against the full plumbing chain
      (MarkdownRenderer.tsx, useMarkdownComponents.tsx, markdownComponents.tsx,
      markdownTypes.ts, LessonContent.tsx, views/Lesson.tsx); Checkpoint.test.tsx's own signed-
      in test group asserts recordCheckpointAttempt is called with the EXACT courseSlug/
      lessonId values passed as props, and a separate test confirms it still records (with
      null course/lesson) when neither is supplied; git diff --stat 2054f79..12f2a40 confirms
      zero content/course/lesson file touched and zero touch to
      src/lib/stores/serverCourseProgressStore.ts, src/views/course/useCourseResume.ts,
      src/views/course/CourseSidebar.tsx, or src/pages/api/capture.ts - Batch 4's and Batch
      2's own files, correctly left alone per this batch's own dispatch."
  - claim: banned-list-review-done-explicitly-schema-code-and-copy-all-checked
    state: SHIPPED
    commit: 12f2a40
    check: "RULING-201 §9's BANNED list read directly before finalizing (streaks/streak-shame,
      state decay, 'falling behind' copy, re-engagement notification cadences, time-in-app
      badges, any metric optimized as a goal) and checked against THREE separate surfaces, not
      just one: (1) SCHEMA - checkpoint_attempts.sql's own CREATE TABLE column list (not its
      surrounding comment prose, which legitimately discusses the banned list by name to
      document its own reasoning) contains no streak count, no day-gap/days-since column, no
      attempts-remaining ceiling - only checkpoint_id/selected_index/is_correct/course_slug/
      lesson_id/created_at, all purely factual; (2) CODE - recordCheckpointAttempt() never
      aggregates, counts, or compares attempts across time; it only ever inserts one factual
      row per real attempt; (3) COPY - the two new UI strings ('Here's the thing to re-read'
      and 'Why this is the answer') carry zero attempt-count language, zero try-again framing,
      zero shame-adjacent wording, zero streak/day/cadence vocabulary - register is 'here's the
      thing to re-read,' matching RULING-201 §9's own explicit framing that this loop is closer
      to a bookmark than a nudge, same register discipline Batch 4's own resume-affordance
      copy established. The pre-existing 'Not quite — the correct answer is: X' inline reveal
      (Batch-1-era code, unmodified by this batch) was also re-read against the same list and
      confirmed clean - factual, not shaming."
    gate: "Checkpoint.test.tsx's own dedicated BANNED-list test greps the full rendered DOM
      text after a wrong answer for streak/try-again/attempt-\\d/days-(in-a-row|missed|behind)/
      falling-behind patterns, all asserted absent; checkpointAttempts.migration.test.ts's own
      dedicated test extracts and checks ONLY the CREATE TABLE column-list substring (not the
      full file, to avoid false-positiving on the migration's own explanatory comments) for
      streak/decay/attempts-remaining/last_viewed_at-or-days-since vocabulary, confirmed
      absent."
  - claim: full-verification-suite-green-twice-certified-vitest-grew-210-to-241-typecheck-
      clean-rls-gate-now-shows-three-tables-zero-new-server-routes
    state: SHIPPED
    commit: 12f2a40
    check: "make verify: full 9-stage gate, run from a genuinely clean state (`make clean` then
      a fresh `npm run build` inside make verify) TWICE, '✓ verify complete — safe to deploy'
      both times, grep -c '✗' -> 0 against both full logs. npm run test standalone: 'Test Files
      29 passed (29)' / 'Tests 241 passed (241)' - Batch 4's 210-test baseline plus 31 new (10
      in checkpointAttempts.migration.test.ts, 6 in checkpointAttempts.test.ts, 15 in
      Checkpoint.test.tsx - the component's first-ever render test), zero test removed, zero
      assertion weakened. npm run typecheck: 'Result (417 files): 0 errors, 0 warnings, 130
      hints' - IDENTICAL to Batch 4's own 130-hint baseline; a transient 131st hint (an unused
      `within` import in this batch's own new Checkpoint.test.tsx) was found and fixed during
      this session, not left as unexplained drift - confirmed by re-running typecheck before
      and after the fix. node scripts/check-rls-coverage.mjs: '4 migration file(s), 3
      table(s), zero RLS violations' - up from 2 tables, the third real test of that gate.
      .vercel/output/static/**/*.html count: 202, unchanged from every prior batch's own
      baseline. .vercel/output/functions: exactly one _render.func, unchanged - this batch adds
      ZERO new server routes (the anon-client+RLS design needs none, same reasoning Batch 4
      established), confirmed directly by inspection. npx eslint . -> clean. git status
      --short confirmed the exact declared write-set staged by explicit pathspec (12 files: the
      migration, the new store module + its test, the migration test, the new Checkpoint render
      test, and six edited plumbing/component files) with zero stray/scratch files leaked (all
      local-Supabase test users/rows discarded via `supabase stop`, confirmed via git status
      --short --ignored showing nothing beyond the repo's own standing ignore set). git push
      origin school-backend succeeded (2054f79..12f2a40), its own pre-push hook independently
      re-ran typecheck as a third-party confirmation (same 130-hint result). git log --oneline
      origin/main does NOT contain 12f2a40 (confirmed directly post-push) - branch isolation
      held."
    gate: "make verify (twice, both exit 0, zero '✗'); npm run test (241 passed); npm run
      typecheck (0 errors, exit 0, 130 hints, investigated and explained); node
      scripts/check-rls-coverage.mjs (3 tables, zero violations); npx eslint . (clean); git
      push origin school-backend (succeeded, pre-push hook green); git log --oneline
      origin/main | grep 12f2a40 (empty — confirms isolation)"
---

# SOW-5: school-backend Batch 5 (Misconception-routing checkpoints) — `checkpoint_attempts`,
insert-only owner-scoped RLS, and the real "routes to the fix" behavior in `Checkpoint.tsx`

Direct execution of RULING-201 §9 loop (2), dispatched first among the remaining engagement
loops per Master's own sequencing correction (see this SOW's `requested_by` field for the full
account of why this batch's order deviates from RULING-202 §6's own written batch list — a
real, named discrepancy Master caught after Batch 4 shipped, not a defect in Batch 4's own
work). On top of Batches 1-4's foundation, captures seam, renames, real auth, and the pilot
course + resume loop.

## 0 — BRANCH, VERIFIED FIRST, PER RULING-202 §8

Before touching any file: `git checkout school-backend` in the work repo. Confirmed via
`git branch --show-current` returning `school-backend`, HEAD at `2054f79` (Batch 4's own final
commit), matching that SOW's own recorded state exactly, tree clean. All work in this rev
landed on `school-backend` only (single commit `12f2a40`); `main` re-confirmed untouched
(`git log --oneline origin/main` does not contain it) after pushing.

## 1 — WHAT SHIPPED

Everything in this batch's own scope shipped in one commit (`12f2a40`, pushed to
`origin/school-backend`): the `checkpoint_attempts` migration with owner-scoped, insert-only
RLS; `checkpointAttempts.ts` (the write-only store, anon client + RLS, same hybrid-conditional-
on-session precedent Batch 4 established); `Checkpoint.tsx`'s real "routes to the fix" behavior
change (the explanation panel moves from always-visible to a post-submit reveal); the new
optional `explain-id` directive attribute; `courseSlug`/`lessonId` plumbing through
`MarkdownRenderer.tsx` → `useMarkdownComponents.tsx` → `markdownComponents.tsx` →
`LessonContent.tsx` → `views/Lesson.tsx`. Plus real design findings named explicitly below,
none silently absorbed.

## 2 — THE TABLE DESIGN: OWNER-SCOPED LIKE `lesson_progress`, BUT INSERT-ONLY — A REAL, REASONED
DIVERGENCE FROM BOTH PRIOR TABLES

This batch's dispatch asked for a real design decision on whether `lesson_progress` needed a
new column or a new table warranted its own. Reasoned through explicitly, following Batch 4's
own precedent for reasoning through `lesson_progress` vs. `captures`:

A checkpoint attempt is genuinely different in shape from a lesson-progress row.
`lesson_progress` is per-lesson, upserted in place (`unique(user_id, course_slug, lesson_id)`)
— there is exactly one current state per lesson, and re-viewing or re-completing a lesson
updates that same row. A checkpoint is per-question, and a reader can genuinely re-attempt one
after reading the explanation — RULING-201 §9 loop (3) (the report card, explicitly not this
batch's job) reads "capabilities lit as checkpoints prove them, **ratio-to-own-baseline**" — a
ratio needs a real count of attempts and outcomes over time, which a single overwritten
"current state" row per checkpoint cannot reconstruct once a reader has tried again. A new
table, `checkpoint_attempts`, one row **per attempt**, is the correct shape: it keeps that
history honest rather than collapsing it, so a later batch's report card has something real to
read.

RLS design: owner-scoped like `lesson_progress` (a checkpoint attempt is unambiguously the
attempting user's own data — the same reasoning that made `lesson_progress` diverge from
`captures`' default-deny shape applies again here), but with only **two** policies
(select/insert) rather than `lesson_progress`'s four, and **no update or delete grant at all**.
This is the one real, deliberate divergence from Batch 4's own owner-scoped precedent, reasoned
explicitly: an attempt is immutable history. Allowing a visitor's own client to edit or erase
their own attempt rows would corrupt the exact ratio-to-own-baseline signal the report card
needs later — the whole point of insert-only, one-row-per-attempt is defeated if a client can
quietly rewrite the record after the fact.

The same real finding Batch 2 and Batch 4 both already hit — this local CLI project's own
ambient default ACL for the `public` schema does not extend SELECT/INSERT to `authenticated` on
a table the `postgres` migration role creates — was confirmed a **third** time, directly against
this specific table, rather than assumed to still hold from the pattern repeating twice before.
Fixed with an explicit `GRANT SELECT, INSERT` (deliberately narrower than `lesson_progress`'s
own four-privilege grant, matching this table's two-policy RLS shape exactly).

## 3 — CROSS-USER ISOLATION AND IMMUTABILITY: BOTH VERIFIED FOR REAL, NOT ASSERTED

Per this batch's own dispatch, and matching Batch 4's own rigor: ran a genuine local Supabase
instance (`supabase start` + `supabase db reset`, real Docker/Postgres/GoTrue/PostgREST),
signed up two real, independent users, and confirmed directly against the real REST API:

- User B cannot see, read, or forge-insert against user A's rows — SELECT returns `[]`
  (genuinely invisible, not client-filtered), a scoped SELECT on A's own `user_id` also returns
  `[]`, and a forged INSERT claiming `user_id = <A's id>` returns a genuine `403`,
  `"new row violates row-level security policy for table \"checkpoint_attempts\""`.
- **The new claim beyond Batch 4's own test shape**: user A's OWN real token, against their
  OWN real row, cannot UPDATE or DELETE it either — both return `403 permission denied for
  table checkpoint_attempts`, a **GRANT-layer** block (no such grant exists at all), not an RLS
  policy denial. This is real, direct proof the "immutable history" design decision (§2 above)
  actually holds under a live database, not just a documented intention.
- Positive controls: user A reading their own row succeeds (200, correct data); a real
  re-attempt at the same `checkpoint_id` inserts a genuinely new row (201, a different id), and
  a follow-up SELECT confirms two distinct rows exist for that (user, checkpoint) pair — direct
  proof the insert-only design behaves as intended under a real re-attempt, not just inferred
  from the schema's own lack of a unique constraint. A request with no session at all gets a
  genuine `401`.

All nine requests, real curl output, quoted in the ledger above.

## 4 — THE "ROUTES TO THE FIX" BEHAVIOR CHANGE: A REAL CORRECTION TO ALREADY-SHIPPED, WIDELY-USED
CODE

This is the core design finding this batch makes. `Checkpoint.tsx` (pre-existing, unmodified by
any prior batch) rendered its `children` slot — the real explanation every one of the 27
existing checkpoint usages across ZEO ITAM Autumn 2026 writes as the body text between
`:::checkpoint{...}` and the closing `:::` — **unconditionally, before the reader had even
answered**. This spoiled the question and left "routes to the fix" with nowhere further to go:
the component already revealed the correct answer as inline text on a wrong submission, but
never actually routed anywhere. RULING-201 §9 loop (2)'s own framing ("routes to the fix," not
"shows the answer") is a genuinely stronger requirement than what the pre-existing code did —
this is the real gap this batch's own dispatch named and asked to be closed.

Fixed: `children` now renders inside a collapsible panel — visually and interactionally modeled
directly on this repo's own existing `Solution.tsx` block (chevron toggle, bordered panel,
reused rather than inventing new UI) — invisible before answering, **opens automatically on a
wrong submission** (the real routing behavior: the reader is taken to the explanation, not left
to go looking for it), and stays available but collapsed on a correct one (reinforcement,
never forced). A new optional `explain-id` directive attribute
(`:::checkpoint{... explain-id="some-heading-id"}`) adds an explicit anchor-jump link inside the
panel for an author who wants to send a reader to a specific nearby section — purely additive;
confirmed via grep that zero of the 13 existing lesson files use this attribute, so every
current authored `:::checkpoint` usage is unaffected.

**A real limit named, not silently worked around**: this repo has no `rehype-slug` plugin
(confirmed directly — the full remark/rehype pipeline in `MarkdownRenderer.tsx` is `remarkGfm`
+ `remarkDirective` + a custom directive plugin only), so headings do not automatically gain
`id` attributes from that layer. In practice this repo's own `HeadingH2`/`HeadingH3` markdown
overrides (`markdownComponents.tsx`) already slugify and assign an `id` to every H2/H3 directly,
so `explain-id` can resolve against any real lesson heading today — but this is documented in
the prop's own doc comment rather than silently assumed to always work, since it depends on
that separate mechanism continuing to exist.

## 5 — `useContext(AuthContext)`, NOT `useAuth()`: A DELIBERATE DIVERGENCE FROM BATCH 3'S OWN
THROW-ON-MISSING-PROVIDER CONTRACT

A real design judgment call, flagged for Master's review rather than inherited silently.
Batch 3's `useAuth()` deliberately throws if no `<AuthProvider/>` is mounted above it —
documented there as correct for view-level auth-gating code (`views/Lesson.tsx`,
`useCourseResume.ts`), where a missing provider is a real bug worth surfacing loudly.
`Checkpoint.tsx` is a genuinely different class of consumer: a leaf content-kit block reused
across every markdown surface this repo has (lessons, articles, notes, video), and its
signed-out, localStorage-only behavior must keep working unconditionally — including inside a
test that doesn't happen to wrap it in `<AuthProvider/>`. This was not hypothetical: the
pre-existing `MarkdownRenderer.test.tsx` renders `<MarkdownRenderer/>` with no `<AuthProvider/>`
wrapper at all (previously latent, since its 4 tests never rendered checkpoint content).

Chose `useContext(AuthContext)` directly, bypassing `useAuth()`'s own throw, so a missing
provider degrades to "no session known" (`user = null`) rather than crashing. Confirmed every
real production mount path (`RoutedIsland` and `ViewIsland`, the only two any markdown-rendering
view uses) does wrap children in `IslandProviders` → `<AuthProvider/>`, so this changes nothing
about production behavior — only what happens in a test or future edge case that doesn't
provide one. The pre-existing `MarkdownRenderer.test.tsx` suite (unmodified) still passes
unchanged after this batch's edit, direct proof the choice holds.

## 6 — COURSE/LESSON CONTEXT THREADING, AND THE SIGNED-IN-ONLY, NEVER-BLOCKING WRITE

`MarkdownRenderer.tsx` gained two new optional props (`courseSlug`, `lessonId`), threaded
through `useMarkdownComponents()` (now optionally parameterized, defaulting to `{}` — every
existing caller keeps the exact same memoization stability it had before this batch) into
`CheckpointComponent`. `views/Lesson.tsx` → `LessonContent.tsx` → `MarkdownRenderer` is the one
real call site supplying real values; every other consumer (articles, notes, video) supplies
neither and is completely unaffected. A signed-in reader's checkpoint attempt writes to
`checkpoint_attempts` via the anon browser client + RLS — the same hybrid-store-conditional-
on-session pattern `hybridCourseProgressStore.ts` established, applied here directly inside the
component rather than through a separate dispatcher (this table has no per-course routing
decision to make; every signed-in attempt on any surface is legitimate to record). The write is
fire-and-forget (`void recordCheckpointAttempt(...)`), never awaited by the local UI state — a
signed-in reader sees the exact same immediate correct/incorrect feedback a signed-out reader
does, with the durable write happening invisibly alongside it.

## 7 — BANNED-LIST REVIEW, DONE EXPLICITLY ACROSS THREE SURFACES

RULING-201 §9's BANNED list (streaks/streak-shame, state decay, "falling behind" copy,
re-engagement cadences, time-in-app badges, any metric optimized as a goal) read directly before
finalizing and checked against three separate surfaces, not one: the **schema** (the migration's
own `CREATE TABLE` column list, distinct from its surrounding comment prose, which legitimately
discusses the banned list by name to document its own reasoning — checked and confirmed clean of
streak/decay/attempts-remaining/days-since columns); the **code** (`recordCheckpointAttempt()`
never aggregates or compares attempts across time — it only ever inserts one factual row per
real attempt); and the **copy** (the two new UI strings, "Here's the thing to re-read" and "Why
this is the answer," carry zero attempt-count, try-again, shame-adjacent, or streak/day/cadence
language — register is a bookmark, not a nudge, matching Batch 4's own resume-affordance
discipline). The pre-existing inline reveal ("Not quite — the correct answer is: X," Batch-1-era
code, unmodified here) was re-read against the same list and confirmed clean.

## 8 — VERIFICATION

`make verify`: full 9-stage gate, run from a genuinely clean state twice, `✓ verify complete —
safe to deploy` both times, zero `✗` markers across both full logs. `npm run test`: 241/241
(210 inherited unchanged + 31 new — 10 migration tests, 6 store tests, and 15 real React render
tests for `Checkpoint.tsx`, the component's first-ever render test suite). `npm run typecheck`:
0 errors, 130 hints — identical to Batch 4's own baseline; a transient 131st hint (an unused
`within` import in this batch's own new test file) was found and fixed during this session, not
left as unexplained drift. `node scripts/check-rls-coverage.mjs`: 4 migrations, 3 tables, zero
violations. Route count held at 202 throughout; exactly one server function bundle
(`_render.func`), unchanged — this batch adds zero new server routes, same reasoning Batch 4
established for `lesson_progress`. `npx eslint .`: clean. A real dev-server curl against the
actual built lesson-1 page confirmed 3 "Quick check" checkpoints render and the explanation text
is correctly absent from the pre-answer static HTML, not merely trusted from the automated
suite. All 13 existing ZEO ITAM lessons' checkpoints confirmed unregressed for a signed-out
reader.

## 9 — WHAT REMAINS OPEN

**restaufwand**, named precisely: a real Supabase Cloud project remains unprovisioned (operator
checkpoint, unchanged since Batch 1) — every claim above, including the cross-user isolation and
immutability tests, was verified against a real *local* instance; whether Cloud's own default
ACLs differ (the same open question flagged three times now, for `service_role`,
`authenticated`/`lesson_progress`, and `authenticated`/`checkpoint_attempts`) is untested
without one. No visual design pass on the explanation-panel affordance beyond reusing
`Solution.tsx`'s own existing primitives. The report card (RULING-201 §9 loop (3), explicitly
not this batch's job) is the next real consumer of `checkpoint_attempts`' own history — this
batch records the signal and proves it durable and correctly isolated, but builds no
reading/aggregation surface over it. Whichever of the four remaining engagement loops (report
card, persistent character, lesson reply loop, completion cohort) Master dispatches next is not
started, correctly out of this SOW's scope.

**Findings for Master's review, named explicitly, none silently absorbed:**
- §2's insert-only, no-update-no-delete RLS shape — a real, deliberate divergence from Batch
  4's own four-policy `lesson_progress` precedent, reasoned and verified, but worth Master's
  explicit sign-off as the standing pattern for any future "immutable history" table this
  stream creates.
- §5's `useContext(AuthContext)` instead of `useAuth()` — a real, deliberate divergence from
  Batch 3's own throw-on-missing-provider contract, made for a leaf content-kit block rather
  than a view, reasoned explicitly and verified against the pre-existing
  `MarkdownRenderer.test.tsx` suite, but a genuinely different judgment call worth explicit
  review, not assumed to be obviously correct just because it is safer.
- §4's `rehype-slug`-absence finding — `explain-id` happens to work today because
  `HeadingH2`/`HeadingH3` already assign real ids independently, but this batch did not verify
  or add a general heading-id guarantee; worth naming so a future batch doesn't assume
  `rehype-slug` exists.
- **Pre-existing, out-of-scope, correctly left alone (circle of control)**: the same `npm audit`
  advisories every prior batch already recorded — this batch adds zero new dependencies (no new
  `package.json` entry at all; confirmed via `git diff package.json package-lock.json` showing
  no changes in this commit).

## 10 — CHANNEL AUDIT

All decisions, the real findings (the table-shape divergence and its reasoning, the cross-user
isolation and immutability test results, the "routes to the fix" behavior correction to
already-shipped code, the `useContext`-not-`useAuth()` judgment call, the `rehype-slug`-absence
finding, the BANNED-list review across three surfaces) and every judgment call this session made
are filed in this SOW chain, not left in chat prose. No ruling-request is open from this rev —
the findings above are flagged for Master's *awareness and optional ruling*, not framed as a
blocking fence; nothing in the next dispatched loop's own scope depends on any of them being
resolved first.

— school-backend stream, profrod-site, 2026-08-18
