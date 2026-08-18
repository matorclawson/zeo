---
sow: school-backend
project: profrod-site
rev: a
n: 4
schema_rev: 17
created: 2026-08-18
updated: 2026-08-18
supersedes: 3
status: SHIPPED
lifecycle: DESIGN-MEMO
requested_by: "RULING-201-school-backend-and-the-cohort-buyer.md §8 (\"AUTH ARRIVES WITH THE
  PILOT COURSE, not before\") and §9 (engagement loop (1) — \"RESUME: the room remembers
  where you were; ships with the pilot, it is what login is FOR\" — and the BANNED list:
  streaks/streak-shame, state decay, \"falling behind\" copy, re-engagement notification
  cadences, time-in-app badges, any metric optimized as a goal); RULING-202-school-backend-
  phase-1-mechanism-and-batching.md §6 item 4 (\"The pilot course + resume loop\", this
  batch's exact scope, on top of Batches 1-3); CHARTER-school-backend-intake.md's own
  Phase 2 batch order; school-backend-SOW-1-foundation-adapter-hybrid-env-example-rls-gate.md
  (the RLS-coverage gate this batch's new table is the second real test of), school-backend-
  SOW-2-captures-endpoint-kit-seam-cutover.md (the captures table's default-deny RLS shape
  this batch's lesson_progress table deliberately diverges from, reasoned explicitly),
  school-backend-SOW-3-renames-auth-supabase-ssr-oauth.md (the real Supabase Auth session —
  useAuth()/AuthProvider, the browser client, the local-Supabase-instance verification
  precedent — this batch is the first to actually consume for real, per that SOW's own
  closing note)."
seat: STREAM
incarnation: n/a — RULING-206 AGENT execution model, no paste-relay incarnation token
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: school-backend
last_host: rodbot
last_head_sow_repo: n/a — no prior SOW in this rev's own chain state beyond disk
last_head_work_repo: 2054f79f45f1e326d51a6ee5c9d0e3f43b0c2f27
issue_first: true
done_when: "supabase/migrations/20260819000000_lesson_progress.sql exists, timestamp later
  than Batch 2's 20260818120000_captures.sql; creates exactly one table, lesson_progress,
  with user_id references auth.users, a unique(user_id, course_slug, lesson_id) constraint,
  and ALTER TABLE ... ENABLE ROW LEVEL SECURITY in the same file; node
  scripts/check-rls-coverage.mjs reports '2 table(s), zero RLS violations' (was 1 table
  after Batch 2/3); four RLS policies exist, one per command, each keyed on
  auth.uid() = user_id (INSERT/UPDATE carrying WITH CHECK, not just USING); a real local
  Supabase instance confirms a second signed-in user's session cannot SELECT, UPDATE, DELETE,
  or forge-INSERT against a different user's lesson_progress rows (a forged INSERT returns a
  genuine 403 row-level-security violation), while the row's own owner can read/write it
  normally and a signed-out (anon) request gets a genuine 401; src/lib/stores/
  serverCourseProgressStore.ts exists, implements CourseProgressStore (src/lib/stores/
  types.ts, unchanged interface shape) against lesson_progress via the anon browser client
  (src/lib/supabase/browserClient.ts), not a new service-role server route; src/lib/stores/
  hybridCourseProgressStore.ts exists, is the one store installed via setCourseProgressStore()
  (wired in src/components/IslandProviders.tsx), and routes courseSlug ===
  'zeo-itam-autumn-2026' + a real signed-in session to the server-backed store, everything
  else (every other course, or a signed-out visitor) to the unchanged localCourseProgressStore;
  src/views/course/useCourseProgress.ts awaits the store's return properly (no
  Promise-treated-as-Set bug) and no longer calls the @deprecated
  src/lib/courseProgressStorage.ts shim; a real 'continue where you left off' UI element
  exists on the pilot course's own page (src/views/course/CourseSidebar.tsx), sourced from
  src/views/course/useCourseResume.ts's real query against lesson_progress.last_viewed_at,
  and src/views/Lesson.tsx records a real view (recordLessonViewed) for a signed-in user on
  the pilot course only; every new UI string is reviewed against RULING-201 §9's BANNED list
  by name in this SOW and confirmed clean; npm run build succeeds, .vercel/output/static
  stays at exactly 202 HTML files and .vercel/output/functions holds exactly one _render.func
  (this batch adds zero new server routes, by design — the anon-client-with-RLS path needs
  none); npm run test passes at 210/210 (183 inherited + 27 new, real branch logic against a
  mocked Supabase client boundary, not scaffolding); npm run typecheck exits 0 (130 hints — 4
  fewer than Batch 1-3's 134 baseline, fully explained: this batch's own useCourseProgress.ts
  fix removes the two deprecated-shim call sites that produced those 4 hints, not an
  unrelated regression); npx eslint . exits clean; make verify exits 0, twice-certified, zero
  '✗' markers across both full runs; the commit lands on school-backend (never main) and is
  pushed to origin/school-backend; main does not contain it."
restaufwand: "A real, provisioned Supabase Cloud project remains unprovisioned (operator
  checkpoint, unchanged since Batch 1) — every claim in this SOW verified against a real
  local Supabase instance (Docker/Postgres/GoTrue/PostgREST via `supabase start` +
  `supabase db reset`), including the cross-user RLS isolation test, which is the single
  most security-relevant claim in this batch; whether Supabase Cloud's own project-
  provisioning default ACLs differ from this local CLI project's (the same open question
  Batch 2 flagged for the `authenticated` GRANT this batch's own migration also needed) is
  still genuinely untested without one. No UI/UX polish pass or design review has been done
  on the resume affordance's visual placement — it is functional and copy-reviewed against
  RULING-201 §9's BANNED list, not visually designed against RULING-007 §3's register beyond
  reusing the site's existing card/badge/button primitives verbatim. The next unit of real
  work is Batch 5 (RULING-202 §6 item 5: the remaining engagement loops — misconception-
  routing checkpoints, report card, persistent character, lesson reply loop, completion
  cohort — one SOW each per RULING-201 §9's own build order) — not started, correctly out of
  this SOW's scope."
ledger:
  - claim: lesson-progress-migration-owner-scoped-rls-not-default-deny-reasoned-explicitly
    state: SHIPPED
    commit: 2054f79
    check: "supabase/migrations/20260819000000_lesson_progress.sql: user_id uuid not null
      references auth.users(id) on delete cascade, course_slug text, lesson_id text,
      completed_at timestamptz (null = not complete, mirrors the existing client-side
      CourseProgressStore contract), last_viewed_at timestamptz (the actual resume signal —
      distinct from completed_at, since a visitor can be mid-lesson, not yet done), a
      unique(user_id, course_slug, lesson_id) constraint (one row per lesson per user), and a
      composite index (user_id, course_slug, last_viewed_at desc) shaped for the real resume
      query. RLS DESIGN, genuinely different from Batch 2's captures.sql and reasoned through
      in the migration's own comments, not asserted: captures has NO legitimate anon/
      authenticated access pattern (default-deny is correct there); lesson_progress's WHOLE
      POINT is a signed-in user reading/writing rows THEY OWN, so RLS itself
      (auth.uid() = user_id) is the correct, complete trust boundary, not a workaround for
      lacking a server route. Four policies, one per command (select/insert/update/delete),
      each `to authenticated` only (zero policies for anon). INSERT and UPDATE carry BOTH
      USING and WITH CHECK on auth.uid() = user_id — documented explicitly why the two
      clauses are not redundant (WITH CHECK is what stops a write from PRODUCING a row that
      would fail USING for its own author later; without it, USING alone would still let one
      user attempt to write a row claiming a DIFFERENT user's id). Explicit
      `revoke all ... from anon` as a second, independent layer, same discipline captures.sql
      already established for this stream."
    gate: "node scripts/check-rls-coverage.mjs -> '3 migration file(s), 2 table(s), zero RLS
      violations' (was 1 table after Batch 2/3 — this is the FIRST real test of that gate
      against a table with actual permissive policies, not just a default-deny/zero-policy
      shape); src/lib/supabase/lessonProgress.migration.test.ts (9 vitest tests, all pass):
      filename convention and timestamp ordering after captures.sql, exactly one CREATE
      TABLE, auth.users FK present, unique constraint present, RLS enabled in-file, all four
      CRUD policies present, at least 5 real auth.uid() = user_id occurrences (accounting for
      UPDATE's two clauses), anon REVOKE present, authenticated GRANT present, zero
      trigger/function (R1)."
  - claim: rls-grant-finding-for-authenticated-same-class-as-batch-2s-service-role-finding-now-generalized
    state: SHIPPED
    commit: 2054f79
    check: "REAL FINDING, same class as Batch 2 SOW-2 §2's own service_role finding, now
      confirmed to generalize beyond service_role: ran a genuine local Supabase instance
      (`supabase start` + `supabase db reset`, real Docker/Postgres/GoTrue/PostgREST, not
      simulated) and confirmed directly (`SELECT * FROM pg_default_acl WHERE
      defaclnamespace = 'public'::regnamespace`) that the `postgres`-owned default ACL entry
      for this local CLI project's public schema grants `authenticated` only
      Delete/Truncate/Trigger-class privileges on a table created by the `postgres`
      migration role — NOT the SELECT/INSERT/UPDATE/DELETE the anon-client-with-RLS design
      requires. Cross-checked directly against captures (created the same way, by the same
      migration role): confirmed captures.sql correctly has ZERO authenticated grants (it
      never needed any), proving the default-ACL gap is real and would have silently blocked
      every real signed-in user's own request with a 403 'permission denied' before RLS was
      ever evaluated, had the explicit GRANT been omitted. Fixed with
      `grant select, insert, update, delete on table lesson_progress to authenticated` in the
      same migration file, same reasoning Batch 2 used for service_role: do not depend on
      ambient default privileges that may differ under real Supabase Cloud provisioning
      (unverified without one — see restaufwand)."
    gate: "docker exec into the local Postgres container,
      `SELECT grantee, privilege_type FROM information_schema.role_table_grants WHERE
      table_name='lesson_progress'` -> confirmed authenticated holds SELECT/INSERT/UPDATE/
      DELETE (from the explicit GRANT) plus the ambient REFERENCES/TRIGGER/TRUNCATE (from
      the default ACL); same query against captures confirmed authenticated holds ONLY the
      ambient three, zero read/write — the exact contrast that proves the GRANT was
      load-bearing, not redundant."
  - claim: cross-user-rls-isolation-behaviorally-proven-against-a-real-second-user-not-asserted
    state: SHIPPED
    commit: 2054f79
    check: "THE SINGLE MOST SECURITY-RELEVANT CLAIM IN THIS BATCH, verified for real per the
      dispatch's own explicit instruction, not left to the RLS policy's text alone. Signed up
      two real, independent users via the local Auth API (user A, user B — real signup, real
      access tokens, real distinct auth.uid() values). User A inserted a real row for
      themselves (201, confirmed). Then, using ONLY user B's real session token against the
      real local REST API (anon client + Bearer token, the exact shape
      serverCourseProgressStore.ts uses): (1) SELECT of ALL lesson_progress rows returned
      `[]` — user A's row is genuinely invisible to user B, not filtered client-side; (2) a
      direct SELECT filtered to user A's own user_id also returned `[]`; (3) an UPDATE
      targeting user A's row (via ?user_id=eq.<A's id>) affected zero rows; (4) a DELETE
      targeting user A's row affected zero rows; (5) an INSERT attempting to FORGE a row
      claiming user_id = user A's id returned a genuine 403,
      {\"code\":\"42501\",...\"new row violates row-level security policy for table
      \\\"lesson_progress\\\"\"} — proving the WITH CHECK clause is load-bearing, not
      redundant with USING (a forged INSERT is a genuinely different attack shape than a
      cross-user UPDATE/DELETE, and this is the only one of the five that WITH CHECK, not
      USING, actually stops). POSITIVE CONTROLS, confirming RLS isn't just denying
      everyone: user A reading/updating their OWN row both returned 200 with correct data; a
      request with NO session at all (anon role) got a genuine 401 'permission denied for
      table lesson_progress' (blocked at the GRANT layer, before RLS is even evaluated,
      matching the `revoke all ... from anon` line)."
    gate: "All nine requests (five cross-user negative tests, two positive-control reads/
      writes for the row's own owner, one anon-denial, one initial insert) run as real curl
      requests against the real local PostgREST API with real, distinct JWTs, output read
      directly and quoted above, not assumed from the policy's SQL text alone."
  - claim: server-backed-store-anon-client-plus-rls-not-a-service-role-route-reasoned-and-verified
    state: SHIPPED
    commit: 2054f79
    check: "src/lib/stores/serverCourseProgressStore.ts: createServerCourseProgressStore(
      userId) returns a CourseProgressStore querying/writing lesson_progress via
      getSupabaseBrowserClient() (the SAME anon client AuthProvider.tsx already uses for the
      real session) — NOT routed through a new /api/* service-role endpoint the way Batch
      2's captures write is. CLIENT/ROUTING CHOICE reasoned explicitly in the file's own
      header comment and re-verified before committing to it, per the dispatch's own
      instruction to check the reasoning rather than assume it: captures needed a
      service-role route because it has NO legitimate non-service access pattern (RULING-201
      §7's SEAM RULE is about writes reaching Kit or a trusted table in that sense);
      lesson_progress is the opposite — a signed-in user's OWN data, and this batch's own
      cross-user RLS isolation test (above) confirms RLS alone is a complete, correct trust
      boundary for it, with no server hop needed. getCompletedLessons, toggleCompletedLesson
      (upsert on the same unique key the migration declares, stamping last_viewed_at
      alongside completed_at so marking a lesson complete never leaves the resume signal
      behind), recordLessonViewed (a real view, independent of completion), and
      getResumePoint (ordered/limited query against the migration's own composite index) all
      fail open (log-and-return-empty/null) on a real query error rather than throw, matching
      localCourseProgressStore's own try/catch discipline — a transient network blip reading
      progress should never crash the course page."
    gate: "src/lib/stores/serverCourseProgressStore.test.ts (12 vitest tests, Supabase client
      mocked at the module boundary, same convention as apiCapture.test.ts/
      apiAuthCallback.test.ts): getCompletedLessons real filter/mapping + fail-open on error +
      no-op on empty slug; toggleCompletedLesson both directions (incomplete->complete and
      complete->incomplete) via the real upsert shape + no-op on empty lessonId;
      recordLessonViewed preserves existing completed_at + no-op on any missing arg;
      getResumePoint real ordering/limit + null on no rows + fail-open on error + no-op on
      empty args. REAL, NOT SIMULATED, additional verification beyond the mocked suite: ran a
      genuine local Supabase instance and replayed the EXACT query shapes this file builds
      (read-then-upsert for recordLessonViewed, the completed-lessons filter, the
      ordered/limited resume query) against it directly with a real signed-in user's session
      token — a first attempt surfaced stale fixture data left over from the cross-user
      isolation test earlier in this same session (a row with a fictional future timestamp
      manually inserted during that test made the resume query return the WRONG lesson);
      caught by inspecting the real rows directly (not assumed), root-caused as leftover test
      data rather than a query-logic bug, and re-confirmed clean after clearing those rows —
      the real resume query correctly identified the more-recently-viewed of two real lessons
      once the interfering fixture was removed."
  - claim: hybrid-dispatcher-solves-the-global-singleton-vs-per-course-conditionality-tension
    state: SHIPPED
    commit: 2054f79
    check: "REAL DESIGN TENSION, named explicitly rather than glossed: getCourseProgressStore
      ()/setCourseProgressStore() (src/lib/stores/courseProgress.ts, pre-existing, Batch 1-3
      untouched) is a single module-level singleton with no per-course or per-auth-state
      awareness of its own — the interface's getCompletedLessons(courseSlug) takes courseSlug
      as a call parameter, but WHICH STORE is active is chosen once, globally. The dispatch's
      own instruction ('call setCourseProgressStore() ... scoped correctly — likely
      conditionally') cannot be satisfied by mutating the global singleton per-course-visit
      (nothing in this codebase's call pattern supports that — useCourseProgress.ts calls
      getCourseProgressStore() once per hook call, not per course). Resolved by installing
      ONE dispatcher, src/lib/stores/hybridCourseProgressStore.ts, that itself decides, per
      call, whether to defer to the new server-backed store or the existing
      localCourseProgressStore, based on SERVER_BACKED_COURSE_SLUGS (currently just
      zeo-itam-autumn-2026 — a named, extensible set, not a single hardcoded string) and a
      freshly-resolved session (getSupabaseBrowserClient().auth.getSession(), the SAME
      client + the same getSession()-is-fine-client-side reasoning AuthProvider.tsx's own
      header comment already established, not a second auth pathway). Installed once,
      module-scope, in src/components/IslandProviders.tsx (before any island's first render,
      not inside the component body, to avoid a first-read race) — satisfies the dispatch's
      literal 'call setCourseProgressStore() once' instruction while being genuinely
      course/auth-aware underneath. Every other course and every signed-out visitor gets
      byte-identical behavior to Batch 1-3's own pre-existing state (localCourseProgressStore,
      unchanged), confirmed by the dispatcher's own tests below."
    gate: "src/lib/stores/hybridCourseProgressStore.test.ts (6 vitest tests, both
      dependencies — the browser client and BOTH real stores — mocked at their module
      boundaries): pilot course + real session -> server store, confirmed by call
      arguments; pilot course + signed-out -> localCourseProgressStore; a NON-pilot course +
      a real signed-in session -> STILL localCourseProgressStore (the exact case that proves
      this isn't just gating on auth, but on the course too); toggleCompletedLesson follows
      the same routing as getCompletedLessons; a thrown browser-client construction (env
      unset) fails open to localCourseProgressStore rather than crash the page;
      SERVER_BACKED_COURSE_SLUGS names exactly zeo-itam-autumn-2026, matching RULING-202's
      own pilot-course naming."
  - claim: latent-async-bug-in-useCourseProgress-found-and-fixed-before-it-could-surface
    state: SHIPPED
    commit: 2054f79
    check: "REAL, UNPLANNED FINDING: src/views/course/useCourseProgress.ts previously called
      the @deprecated src/lib/courseProgressStorage.ts shim's getCompletedLessons/
      toggleCompletedLesson and cast their return straight to Set<string> with no `await` —
      harmless while the only real CourseProgressStore implementation
      (localCourseProgressStore) happened to return a plain Set synchronously (the
      interface's own Promise<Set<string>> | Set<string> union tolerated either), but
      silently wrong the moment a genuinely async, Promise-returning store
      (hybridCourseProgressStore, wrapping serverCourseProgressStore's real network calls) is
      installed — setCompletedLessons would have received a Promise object, not a Set,
      rendered as an always-empty progress UI for the pilot course with no error anywhere.
      Found by reading the hook's own code against the store contract it was about to start
      exercising for real, before writing any server-backed store — not discovered later via
      a broken render. Fixed: the hook now calls getCourseProgressStore() directly (not the
      deprecated shim) and properly `Promise.resolve(...).then(...)`s both calls, working
      correctly against EITHER a synchronous or an async store implementation. The shim
      itself (src/lib/courseProgressStorage.ts) is left on disk, still @deprecated, per the
      dispatch's own explicit instruction not to un-deprecate or delete it — but this
      change makes it a genuinely ORPHANED file now (this was its only real importer;
      confirmed via grep, zero remaining callers anywhere in src/), flagged for Master below,
      the same class of finding Batch 3 already flagged once for a different orphan
      (entitlements.ts/types.ts)."
    gate: "npm run typecheck: hint count dropped from Batch 1-3's 134 baseline to 130 —
      investigated directly rather than accepted as unexplained drift (built a scratch git
      worktree at Batch 3's exact commit b054ded, ran typecheck fresh there, confirmed 134
      reproduces genuinely on that commit) and diffed the two full hint-location lists
      line-by-line: the ONLY difference is the 4 deprecated-call-site warnings this exact fix
      removes (ts(6385)/ts(6387) on getCompletedLessons/toggleCompletedLesson at
      useCourseProgress.ts's old lines 3/16/21), confirming the count change is fully
      explained by this batch's own intentional change, not an unrelated regression."
  - claim: resume-ui-wired-into-the-pilot-course-view-copy-reviewed-against-the-banned-list
    state: SHIPPED
    commit: 2054f79
    check: "src/views/course/useCourseResume.ts: reads useAuth() (Batch 3's real session, not
      useSubscriberGate()) and, only for SERVER_BACKED_COURSE_SLUGS + a real signed-in user,
      calls getResumePoint(); resolves the lesson's real title from course.modules for the
      UI copy, falling back to the raw lesson id if the title lookup misses (never hides a
      real resume point over a cosmetic miss). Wired through src/views/course/index.tsx ->
      CourseHero.tsx -> CourseSidebar.tsx (the same prop-threading path completedCount/
      progressPercent already use, extended, not re-architected) into a real
      'Continue where you left off' primary CTA (replacing 'Start Learning' for a returning
      visitor with a real resume point) plus a small ResumeNotice line naming the exact
      lesson ('You left off at <title>'). src/views/Lesson.tsx records a real view
      (recordLessonViewed) on mount, gated on the SAME `currentLesson.isPreview ||
      hasSubscribed` access check the render itself uses (placed correctly relative to
      React's Rules of Hooks — before any early return, confirmed by reading the final hook
      ordering directly) so a locked lesson a visitor cannot actually open is never recorded
      as 'where they left off.' COPY REVIEW AGAINST RULING-201 §9's BANNED LIST, done
      explicitly, named here per the dispatch's own instruction: both new strings ('Continue
      where you left off', 'You left off at <lesson>') carry ZERO streak count, ZERO
      days-elapsed or time-since language (deliberately — even a factual 'it's been 12 days'
      risks reading as guilt-adjacent without a literal banned word), ZERO 'falling behind'
      framing, ZERO badge/percentage-as-goal framing, ZERO comparison across users. The
      schema itself carries no streak or day-count column — only completed_at/last_viewed_at,
      both purely factual state, never aggregated into a decay or cadence metric anywhere in
      this batch's code. Purely locational register (‘here is where you were’), matching a
      bookmark, not a nudge."
    gate: "Read directly against RULING-201 §9's own banned-list text before finalizing;
      grep across every new file in this batch's write-set for streak/badge/decay/
      behind/cadence-adjacent vocabulary returns zero hits outside this SOW's own citation of
      the banned list itself."
  - claim: full-verification-suite-green-twice-certified-vitest-grew-183-to-210-typecheck-
      clean-rls-gate-now-shows-two-tables-zero-new-server-routes
    state: SHIPPED
    commit: 2054f79
    check: "make verify: full 9-stage gate, run from a genuinely clean state
      (`make clean && make verify`) TWICE, '✓ verify complete — safe to deploy' both times,
      grep -c '✗' -> 0 against both full logs. npm run test standalone: 'Test Files 26 passed
      (26)' / 'Tests 210 passed (210)' — Batch 3's 183-test baseline plus 27 new (9 in
      lessonProgress.migration.test.ts, 12 in serverCourseProgressStore.test.ts, 6 in
      hybridCourseProgressStore.test.ts), zero test removed, zero assertion weakened. npm run
      typecheck: 'Result (413 files): 0 errors, 0 warnings, 130 hints' — the 4-hint drop from
      Batch 1-3's 134 fully investigated and explained above (the useCourseProgress.ts
      dead-call-site fix), not silently accepted. node scripts/check-rls-coverage.mjs: '3
      migration file(s), 2 table(s), zero RLS violations' — up from 1 table, the second real
      test of that gate and the first against a table with actual permissive policies rather
      than a default-deny/zero-policy shape. .vercel/output/static/**/*.html count: 202,
      unchanged from every prior batch's own baseline. .vercel/output/functions: exactly one
      _render.func, unchanged — this batch adds ZERO new server routes (the anon-client+RLS
      design needs none), confirmed directly by inspection, not merely expected from the
      design choice. npx eslint . -> clean. git status --short confirmed the exact declared
      write-set staged by explicit pathspec (13 files: the migration, two new store modules +
      their tests, the migration test, useCourseResume.ts, and six edited view/provider
      files) with zero stray/scratch files leaked (all scratch verification scripts and their
      /tmp outputs removed before committing, confirmed via git status --short --ignored
      showing nothing beyond the repo's own standing ignore set). git push origin
      school-backend succeeded (b054ded..2054f79), its own pre-push hook independently
      re-ran typecheck as a third-party confirmation (same 130-hint result). git log --oneline
      origin/main does NOT contain 2054f79 (confirmed directly post-push) — branch isolation
      held."
    gate: "make verify (twice, both exit 0, zero '✗'); npm run test (210 passed); npm run
      typecheck (0 errors, exit 0, 130 hints, investigated and explained); node
      scripts/check-rls-coverage.mjs (2 tables, zero violations); npx eslint . (clean); git
      push origin school-backend (succeeded, pre-push hook green); git log --oneline
      origin/main | grep 2054f79 (empty — confirms isolation)"
---

# SOW-4: school-backend Batch 4 (The pilot course + resume loop) — `lesson_progress`,
owner-scoped RLS, the server-backed CourseProgressStore, and the real resume affordance

Direct execution of RULING-202 §6 item 4, on top of Batches 1-3's foundation, captures seam,
renames, and real auth. The first batch that actually consumes `useAuth()` for a real
product decision (Batch 3 wired the provider everywhere but no view read it yet — this batch
is the first).

## 0 — BRANCH, VERIFIED FIRST, PER RULING-202 §8

Before touching any file: `git checkout school-backend` in the work repo. Confirmed via
`git branch --show-current` returning `school-backend`, HEAD at `b054ded` (Batch 3's own
final commit), matching that SOW's own recorded state exactly — `git merge-base origin/main
school-backend` equals `origin/main`'s own HEAD, zero drift, no rebase needed. All work in
this rev landed on `school-backend` only (single commit `2054f79`); `main` re-confirmed
untouched (`git log --oneline origin/main` does not contain it) after pushing.

## 1 — WHAT SHIPPED

Everything in this batch's own scope shipped in one commit (`2054f79`, pushed to
`origin/school-backend`): the `lesson_progress` migration with owner-scoped RLS;
`serverCourseProgressStore.ts` (the real store, anon client + RLS); `hybridCourseProgressStore.ts`
(the dispatcher installed via `setCourseProgressStore()`); the async-handling fix in
`useCourseProgress.ts`; the resume affordance in `CourseSidebar.tsx` sourced from
`useCourseResume.ts`; the view-recording wire-up in `Lesson.tsx`. Plus real findings along the
way, named explicitly below, none silently absorbed.

## 2 — THE RLS DESIGN: OWNER-SCOPED, NOT DEFAULT-DENY, AND WHY THAT'S CORRECT HERE

Batch 2's `captures` table is default-deny for `anon`/`authenticated` because it has no
legitimate non-service-role access pattern — nobody reads their own captures anywhere in the
product. `lesson_progress` is the deliberate opposite: RULING-201 §9 loop (1) is *entirely*
about a signed-in user reading and writing their own state, so this batch designed four real,
scoped RLS policies (`auth.uid() = user_id` on SELECT/INSERT/UPDATE/DELETE, `to authenticated`
only, zero policies for `anon`) rather than reusing captures' shape. INSERT and UPDATE carry
both `USING` and `WITH CHECK` — not redundant, and proven not redundant (§3 below): `WITH
CHECK` is what stops a write from *producing* a row that would fail `USING` for its own author
on a future read, which is a genuinely different attack shape than `USING` alone blocking a
cross-user read/update/delete of an *existing* row.

A real finding, same class as Batch 2's own service-role finding, now confirmed to generalize:
this local CLI project's ambient default ACL for the `public` schema does not extend
SELECT/INSERT/UPDATE/DELETE to `authenticated` either — confirmed directly (`pg_default_acl`),
and cross-checked against `captures` (correctly has zero `authenticated` grants, since it never
needed any) to prove the gap is real, not a misreading. Fixed with an explicit `GRANT` in the
same migration, same reasoning Batch 2 used for `service_role`.

## 3 — CROSS-USER ISOLATION: THE SINGLE MOST SECURITY-RELEVANT CLAIM, VERIFIED FOR REAL

Per this batch's own dispatch, this was not left to the policy's SQL text. Ran a genuine local
Supabase instance (`supabase start` + `supabase db reset`, real Docker/Postgres/GoTrue/
PostgREST), signed up two real, independent users, and — using only user B's real session
token — confirmed directly against the real REST API: SELECT of all rows returns `[]` (user
A's row genuinely invisible, not client-filtered); a direct SELECT scoped to user A's own
`user_id` also returns `[]`; an UPDATE targeting user A's row affects zero rows; a DELETE
targeting user A's row affects zero rows; an INSERT attempting to *forge* a row claiming
`user_id = <user A's id>` returns a genuine `403`,
`"new row violates row-level security policy for table \"lesson_progress\""` — the one case
that specifically proves `WITH CHECK`, not `USING`, is doing real work. Positive controls:
user A reading/writing their own row both succeed (200, correct data); a request with no
session at all gets a genuine `401` (blocked at the `GRANT` layer, before RLS is even
evaluated). All nine requests, real curl output, quoted in the ledger above.

## 4 — CLIENT/ROUTING CHOICE: ANON CLIENT + RLS, VERIFIED SOUND, NOT JUST ASSUMED

The dispatch flagged this as a real design fork requiring verification, not just reasoning.
Chose the anon-browser-client-with-RLS path (`serverCourseProgressStore.ts` calls
`getSupabaseBrowserClient()` directly, the same client `AuthProvider.tsx` already uses) over a
new service-role `/api/*` route. The reasoning — RULING-201 §7's SEAM RULE is about writes
reaching Kit or "a trusted table" in the sense `captures` is (no legitimate direct access
pattern); `lesson_progress` is a signed-in user's own data, and §3's isolation test confirms
RLS alone is a complete, correct trust boundary for it — was verified against the real
database before committing to it, not merely asserted as plausible. Zero new server routes:
`.vercel/output/functions` still holds exactly one `_render.func`, confirmed directly.

## 5 — THE GLOBAL-SINGLETON-VS-PER-COURSE TENSION, AND THE DISPATCHER THAT RESOLVES IT

`getCourseProgressStore()`/`setCourseProgressStore()` (Batch 1-3, untouched) is a single
module-level singleton with no course- or auth-awareness of its own. The dispatch's own
instruction ("scoped correctly — likely conditionally... call `setCourseProgressStore()`")
cannot be satisfied by swapping the store per course-visit — nothing in this codebase's call
pattern supports that. Resolved with `hybridCourseProgressStore.ts`: one dispatcher, installed
once, that itself decides per call (based on `SERVER_BACKED_COURSE_SLUGS` — today, just
`zeo-itam-autumn-2026` — and a freshly-resolved real session) whether to defer to the new
server-backed store or the unchanged `localCourseProgressStore`. Every other course and every
signed-out visitor gets byte-identical behavior to Batch 1-3's own state, confirmed by the
dispatcher's own 6-test suite, including the specific case that proves this isn't just
auth-gating (a non-pilot course + a real signed-in session still routes to local).

## 6 — A REAL BUG FOUND BEFORE IT COULD SURFACE: THE ASYNC-HANDLING GAP

`useCourseProgress.ts` previously called the `@deprecated` shim's functions and cast their
return straight to `Set<string>` with no `await` — harmless while the only real store
implementation happened to be synchronous, silently wrong the moment a genuinely async,
Promise-returning store is installed (would have rendered an always-empty progress UI for the
pilot course, no error anywhere). Found by reading the hook against the contract it was about
to start exercising for real, before any server-backed store existed to expose it via a broken
render. Fixed to call `getCourseProgressStore()` directly and properly resolve both calls,
correct against either a sync or async store. This orphans `src/lib/courseProgressStorage.ts`
(the deprecated shim) for real — it had exactly one importer, this hook, now removed — left on
disk exactly as the dispatch instructed (not un-deprecated, not deleted), flagged for Master
below, the same class of finding Batch 3 already flagged once for a different orphan.

The typecheck hint count moved from Batch 1-3's 134 baseline to 130 as a direct, fully-traced
consequence of this fix (the 4 removed hints were the deprecated-call-site warnings at the old
call sites) — investigated by building a scratch worktree at Batch 3's exact commit, confirming
134 reproduces there genuinely, and diffing the full hint-location lists line by line rather
than accepting the discrepancy as unexplained drift.

## 7 — THE RESUME AFFORDANCE, AND THE BANNED-LIST REVIEW

`useCourseResume.ts` reads the real session (`useAuth()`, not `useSubscriberGate()`) and,
scoped to the pilot course only, surfaces a real "continue where you left off" primary CTA plus
a small notice naming the exact lesson, wired through the existing `index.tsx` → `CourseHero`
→ `CourseSidebar` prop path (extended, not re-architected). `Lesson.tsx` records a real view on
mount, gated on the same `isPreview || hasSubscribed` access check the render itself uses, so a
lesson a visitor cannot actually open is never recorded as "where they left off."

**Copy review against RULING-201 §9's BANNED list, done explicitly per the dispatch's own
instruction**: both new strings — "Continue where you left off" and "You left off at
`<lesson>`" — carry zero streak count, zero time-elapsed/days-since language (deliberately;
even a factual day-count risks reading as guilt-adjacent without a literal banned word), zero
"falling behind" framing, zero badge or percentage-as-goal framing, zero cross-user comparison.
The schema itself carries no streak or day-count column — only `completed_at`/`last_viewed_at`,
both purely factual state, never aggregated into a decay or cadence metric anywhere in this
batch's code. Register: a bookmark, not a nudge.

## 8 — WHAT REMAINS OPEN

**restaufwand**, named precisely: a real Supabase Cloud project remains unprovisioned
(operator checkpoint, unchanged since Batch 1) — every claim above, including the cross-user
isolation test, was verified against a real *local* instance; whether Cloud's own default ACLs
differ (the same open question Batch 2 already flagged for `service_role`, now also open for
`authenticated`) is untested without one. No visual design pass on the resume UI beyond reusing
existing primitives. Batch 5 (RULING-202 §6 item 5, the remaining engagement loops) is not
started, correctly out of this SOW's scope.

**Findings for Master's review, named explicitly, none silently absorbed:**
- §2/§3's owner-scoped RLS design (a real divergence from Batch 2's default-deny shape) and
  the `authenticated`-GRANT finding — both reasoned and verified, but worth Master's explicit
  sign-off as the pattern for any future per-user table this stream creates.
- §5's dispatcher design (`hybridCourseProgressStore.ts`) as the resolution to the
  global-singleton-vs-per-course tension — a real architectural judgment call, not the only
  possible resolution (an alternative would have been making `CourseProgressStore` itself
  course-scoped at the interface level; not done, since the dispatch says not to change that
  interface's shape without strong reason, and this batch didn't have one).
- §6's `courseProgressStorage.ts` orphaning — same class as Batch 3's `entitlements.ts`
  finding, worth a future batch's explicit cleanup decision, not resolved here.
- **Pre-existing, out-of-scope, correctly left alone (circle of control)**: the same `npm
  audit` advisories Batches 1-3 already recorded — this batch adds zero new dependencies (no
  new package.json entry at all; every import in this batch resolves to code already
  installed by Batch 1-3), confirmed via `git diff package.json package-lock.json` showing no
  changes in this commit.

## 9 — CHANNEL AUDIT

All decisions, the real findings (the owner-scoped RLS design and its GRANT finding, the
cross-user isolation test results, the client/routing verification, the dispatcher design, the
async-bug discovery, the BANNED-list review) and every judgment call this session made are
filed in this SOW chain, not left in chat prose. No ruling-request is open from this rev — the
findings above are flagged for Master's *awareness and optional ruling*, not framed as a
blocking fence; nothing in Batch 5's own scope depends on any of them being resolved first.

— school-backend stream, profrod-site, 2026-08-18
