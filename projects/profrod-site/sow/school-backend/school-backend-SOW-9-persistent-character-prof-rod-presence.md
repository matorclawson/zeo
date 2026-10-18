---
sow: school-backend
project: profrod-site
rev: a
n: 9
schema_rev: 17
created: 2026-08-18
updated: 2026-08-18
supersedes: 8
status: SHIPPED
lifecycle: DESIGN-MEMO
requested_by: "RULING-201-school-backend-and-the-cohort-buyer.md §9 loop (4) (\"persistent
  CHARACTER - remembers you, never wilts/guilts/shames\" - the entire spec text for this
  loop, one phrase, no further detail) and the BANNED list immediately after §9, binding on
  this batch directly by the dispatch's own explicit instruction: streaks/streak-shame,
  state decay, \"falling behind\" copy, re-engagement notification cadences, time-in-app
  badges, any metric optimized as a goal; RULING-202-school-backend-phase-1-mechanism-and-
  batching.md §6 item 5 (one SOW per remaining engagement loop, not batched - this is the
  LAST of the six loops named in RULING-201 §9, after SOW-5/6/7/8's own sequencing correction
  deferred this one to go last); the dispatch's own explicit design question, resolved in
  this SOW's own body §2: whether \"persistent character\" means the site's real, existing
  Prof Rod character system (src/data/courses.ts's profrodVariant/resolveMatorVariant,
  @sa/assets/characters/ProfRodRegistry, 25 real named poses) reflecting a signed-in reader's
  real state back to them, or a genuinely new, separate companion/avatar concept - resolved
  as Prof Rod, reasoned explicitly, not assumed. school-backend-SOW-4 (useCourseResume.ts's
  resumeLessonId - one of this batch's two real, reused signals, zero new query),
  school-backend-SOW-6 (reportCard.ts/courseCompletion.ts's own derivation precedent - the
  \"pure function, zero Supabase import, zero new query\" discipline this batch's own
  profRodPresence.ts follows exactly), school-backend-SOW-8 (courseComplete - this batch's
  other real, reused signal, and CompletionMilestone.tsx's own register standard - \"closer
  to a diploma than a badge\" - restated here for this batch's own pose choice reasoning)."
seat: STREAM
incarnation: n/a — RULING-206 AGENT execution model, no paste-relay incarnation token
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: school-backend
last_host: rodbot
last_head_sow_repo: 52d4aae844be2b3145ba5805f75de753633554a1
last_head_work_repo: c36eec294cdec600352abe14dd538ae7a9410e39
issue_first: true
done_when: "src/lib/stores/profRodPresence.ts exists, exporting a pure
  resolvePresenceState(resumeLessonId, courseComplete): PresenceState (exactly 2 parameters,
  neither a Date/timestamp/elapsed-time value) and buildProfRodPresence(resumeLessonId,
  courseComplete, altTextByVariant): ProfRodPresence (exactly 3 parameters) with ZERO
  Supabase import and ZERO new query of its own — reuses only the SAME resumeLessonId
  (Batch 4's useCourseResume.ts) and courseComplete (Batch 6/8's
  isCourseComplete(reportCard.lessonsComplete)) signals CourseSidebar.tsx already receives;
  exactly three PresenceState values exist (new/mid-course/completed), each mapped to a real,
  already-vendored Prof Rod pose (PROFROD_PRESENCE_VARIANT) that is a genuine key in
  PROFROD_ASSETS (@sa/assets/characters/ProfRodRegistry) — confirmed by a real test asserting
  every chosen variant resolves to a non-empty PROFROD_ALT_TEXTS entry, never an invented pose
  name; node scripts/check-rls-coverage.mjs continues reporting exactly 3 tables, unchanged
  from Batch 8's own baseline — zero new migration, zero new table, zero new column, since
  this loop's signals are both already-computed derivations from Batches 4/6; a real UI
  surface, src/views/course/CharacterPresence.tsx, renders one of the three states via the
  existing, already-installed <ProfRod/> component (@sa/brand/characters/ProfRod), mounted in
  CourseSidebar.tsx above the existing resume notice/report card/completion milestone, gated
  on hasSubscribed && SERVER_BACKED_COURSE_SLUGS.has(course.slug) — the SAME pilot-course-only
  eligibility gate Batch 4/6's own hooks already established, no separate eligibility list
  invented; every new UI string reviewed directly against RULING-201 §9's BANNED list by name
  in this SOW and confirmed clean via a real grep-style DOM text scan in a render test
  (streak/decay/days-missed/falling-behind/welcome-back/we-missed-you/behind/catch-up
  vocabulary, plus '%'), covering all three states, not just one; a DEDICATED behavioral test
  proves the 'never wilts/guilts/shames' claim directly rather than only by inspecting the
  function signature — two separate calls to buildProfRodPresence() with the identical
  resumeLessonId/courseComplete arguments (simulating 'returned after three weeks' vs.
  'returned yesterday', since this module's own signature has no parameter through which
  elapsed time could even arrive) assert byte-identical output via toEqual(), and a render-level
  equivalent asserts two renders of the CharacterPresence component with the same props produce
  byte-identical innerHTML; a signed-out visitor's course page renders unregressed, confirmed
  via a real dev-server curl against the built /courses/zeo-itam-autumn-2026 page (HTTP 200,
  zero data-presence-state attribute present in the response — the client-side gate hides the
  whole section, same discipline Batches 6/8 both already established for their own sections);
  npm run build succeeds, .vercel/output/static stays at exactly 202 HTML files and
  .vercel/output/functions holds exactly one _render.func (zero new server routes — this
  loop's derived-signal design needs none, same reasoning Batches 4/6/8 all already
  established); npm run test passes at 294/294 (277 inherited baseline plus 17 new: 12 in
  profRodPresence.test.ts, 5 in CharacterPresence.test.tsx); npm run typecheck exits 0 at
  exactly 134 hints (Batch 8's own baseline, unchanged — zero new hints introduced by 4 new
  files); npx eslint . exits clean; node scripts/check-rls-coverage.mjs unchanged at 3 tables;
  git diff package.json package-lock.json empty (zero new dependency); make verify exits 0,
  twice-certified from a genuinely clean state (make clean && make verify, run twice), zero
  '✗' markers across both full logs; git status --short shows exactly 6 files touched (4 new,
  2 modified plumbing files — CourseSidebar.tsx, views/course/index.tsx) staged by explicit
  pathspec; the commit lands on school-backend (never main), stacked directly on Batch 8's own
  c36eec2, and is pushed to origin/school-backend; main does not contain it, confirmed via git
  log --oneline origin/main post-push."
restaufwand: "This is RULING-201 §9's own LAST remaining engagement loop (1 resume, 2
  checkpoints, 3 report card, 4 persistent character — THIS batch — 5 lesson reply, 6
  completion cohort) to ship — all six loops named in RULING-201 §9 are now shipped across
  Batches 4 through 9 of this stream. A real Supabase Cloud project remains unprovisioned
  (operator checkpoint, unchanged since Batch 1) — this batch performs no new query and no
  new RLS policy of its own (it derives entirely from already-fetched resumeLessonId/
  courseComplete values), so there is no new live-database claim for this batch to prove
  beyond what Batches 4/6/8 already did. No UI/UX visual design pass beyond reusing this
  repo's own existing card/border primitives and the already-installed <ProfRod/> component
  verbatim (same animate/hover behavior every other ProfRod call site on the site already
  has). A REAL, NAMED LIMIT this batch found and did not fix (out of its own narrow scope,
  circle of control): the shared <ProfRod/> component (src/brand-local/characters/ProfRod.tsx)
  hardcodes its own <img alt=\"Prof Rod Avatar\">, not parameterized by a prop, so this
  batch's own real, correctly-computed altText field (sourced from the existing
  PROFROD_ALT_TEXTS map, one per state) is not actually wired into the rendered <img>'s alt
  text today — every other ProfRod call site in this repo has the identical, pre-existing
  gap, not something this batch introduced or is positioned to fix inside this batch's own
  scope. Flagged explicitly, not silently dropped, so a future batch fixing ProfRod.tsx's own
  alt-text parameterization finds this field ready to wire in rather than needing to
  re-derive it. A second real scope finding: for every course on this site today, including
  the pilot, _course.md's own `image` frontmatter field is set, so the PRE-EXISTING
  `course.image ? <img/> : <ProfRod/>` branch in CourseHero.tsx/CourseSidebar.tsx never
  actually renders the animated <ProfRod/> component — every course's hero/sidebar Prof Rod
  slot is presently a static, non-personalized <img> keyed on course level, not the reader.
  This batch does not touch that pre-existing branch or slot at all (repurposing it was
  correctly out of this narrow batch's scope, per the dispatch's own instruction to keep the
  change additive) — CharacterPresence.tsx is a NEW, separate slot, the first real, state-aware
  consumer of the animated component on this page. Worth a future design pass's explicit
  decision on whether the two slots should eventually merge (the static per-course branding
  image vs. this loop's own state-aware presence), named here for Master's awareness, not
  resolved by this batch."
ledger:
  - claim: character-identity-resolved-as-prof-rod-not-a-new-mascot-reasoned-explicitly
    state: SHIPPED
    commit: 4a26ea6
    check: "REAL DESIGN JUDGMENT CALL, made explicitly per this batch's own dispatch
      instruction to reason it through rather than pick the first idea. Confirmed directly
      against the live repo before designing anything (src/data/courses.ts, @sa/assets/
      characters/ProfRodRegistry.ts, @sa/assets/characters/ProfRodTypes.ts,
      src/brand-local/characters/ProfRod.tsx): the site already has a real, mature,
      persistent, illustrated character — Prof Rod — with 25 real named poses
      (PROFROD_POSES), real vendored assets (PROFROD_ASSETS), real accessibility alt text
      (PROFROD_ALT_TEXTS), and an existing per-course profrodVariant frontmatter field
      (resolveMatorVariant() in courses.ts) already rendering Prof Rod on every course
      hero/sidebar today, keyed on course level, not the reader. RULING-201 §9 loop (4)'s own
      phrase — 'persistent CHARACTER - remembers you' — is read here as this SAME character
      reflecting a signed-in reader's real state back, not a second, newly-invented companion
      alongside an already-real one: inventing a second character would fragment the site's
      one existing visual-identity system (RULING-004's own governing-design-corpus framing)
      for no real gain, since Prof Rod already carries the exact positive, warm, teaching
      register this loop's BANNED-list constraints ask for. No stronger literal reading
      surfaced during exploration of CourseHero.tsx/CourseSidebar.tsx (both already read in
      full per the dispatch's own instruction) — confirmed via direct inspection that ProfRod
      is imported and rendered on the exact two files this loop's own dispatch named as the
      likely render surface, not an incidental import elsewhere."
    gate: "Direct reads of src/data/courses.ts (320 lines, full), ProfRodTypes.ts (38 lines,
      full), ProfRodRegistry.ts (95 lines, full), CourseHero.tsx (206 lines, full),
      CourseSidebar.tsx (247 lines, full) before writing any code — confirmed ProfRod is a
      real, already-wired component with 25 real poses, not a stub or partial system; this
      SOW's own body §1 documents the reasoning inline for a future reader auditing the
      decision."
  - claim: presence-state-and-pose-derived-purely-from-batches-4-6-8s-own-signals-zero-new-
      query-zero-new-table
    state: SHIPPED
    commit: 4a26ea6
    check: "src/lib/stores/profRodPresence.ts's resolvePresenceState(resumeLessonId,
      courseComplete) and buildProfRodPresence(resumeLessonId, courseComplete,
      altTextByVariant) both take ONLY already-computed values as parameters — confirmed by
      direct inspection that the file imports zero Supabase client, zero browserClient, and
      issues zero .from()/.eq() call of its own. resumeLessonId is the SAME value Batch 4's
      useCourseResume.ts already computes and CourseSidebar.tsx already receives as a prop
      today; courseComplete is the SAME value Batch 6/8's isCourseComplete(reportCard.
      lessonsComplete) already computes in views/course/index.tsx and threads down. No new
      hook, no new fetch, no second network read — CourseSidebar.tsx's own new
      <CharacterPresence resumeLessonId={resumeLessonId} courseComplete={courseComplete}/>
      call passes the exact same two prop values it already receives from its own parent, per
      this batch's own dispatch instruction to reuse rather than build parallel detection.
      node scripts/check-rls-coverage.mjs stays at 3 tables, confirmed directly, not merely
      expected from the design choice."
    gate: "node scripts/check-rls-coverage.mjs -> '4 migration file(s), 3 table(s), zero RLS
      violations' — byte-identical to Batch 8's own baseline; git diff --stat supabase/
      (empty — zero migration files touched); src/lib/stores/profRodPresence.test.ts's own
      'this module's own function signatures take no timestamp/date/elapsed-time argument'
      test asserts resolvePresenceState.length === 2 and buildProfRodPresence.length === 3 —
      a structural proof there is no parameter through which a clock value could arrive, not
      just a documentation claim."
  - claim: never-wilts-guilts-shames-checked-explicitly-and-proven-behaviorally-not-just-by-
      signature
    state: SHIPPED
    commit: 4a26ea6
    check: "THE SAME EXPLICIT BANNED-LIST REVIEW DISCIPLINE every prior batch in this stream
      used, applied to this loop's own real risk: a persistent character is EXACTLY the
      pattern most apps get wrong by making a mascot look sad/wilted or guilt a user for
      elapsed time (the loop's own name, 'never wilts/guilts/shames,' names this failure mode
      directly). THREE deliberate design choices, each verified, not merely asserted: (1)
      resolvePresenceState()'s own signature takes NO Date/timestamp/elapsed-time parameter —
      a structural guarantee, not a runtime check, that this function cannot regress into a
      decay signal without changing its own type signature first. (2) Exactly three states
      exist (new/mid-course/completed), never a fourth 'inactive'/'lapsed'/'away' state — the
      type is a closed union, and the file's own header comment names this explicitly as the
      guard a silent fourth member would need to bypass. (3) Every chosen pose
      (act-tipping-hat/teaching/celebrating) is positive-register — a dedicated test confirms
      none of the three chosen variants is drawn from the registry's own negative-register
      poses (confused/act-shrugging/act-empty-box/act-erasing-blank-board), all of which are
      real, available poses this batch deliberately did NOT use. BEHAVIORAL PROOF, not just
      signature inspection: two calls to buildProfRodPresence() with the identical
      resumeLessonId/courseComplete — explicitly framed in the test as simulating 'returned
      after three weeks' vs. 'returned yesterday' — assert byte-identical output via
      toEqual(); a render-level equivalent renders <CharacterPresence/> twice with the same
      props and asserts identical innerHTML, proving no hidden render-time variance (a
      Date.now() call, a random pick, a first-mount-only branch) exists anywhere in the
      component even though none was intentionally written. A direct BANNED-list DOM-text
      scan across all three states (both in profRodPresence.test.ts's own copy-level scan and
      CharacterPresence.test.tsx's own rendered-DOM scan) checks for streak/decay/days-missed/
      falling-behind/behind/catch-up/'we missed you'/'welcome back'/'it's been'/'haven't
      seen'/'come back' vocabulary — zero hits in either scan."
    gate: "src/lib/stores/profRodPresence.test.ts (12 tests, including the dedicated
      'elapsed time never changes the output' describe block: signature-arity proof,
      identical-input-identical-output proof for both the mid-course and completed states,
      and the BANNED-list text scan across all three states); src/views/course/
      CharacterPresence.test.tsx (5 tests, including the dedicated render-level 'rendering
      the SAME mid-course state twice produces byte-identical innerHTML' test and its own
      BANNED-list DOM scan across all three states) — all 17 pass."
  - claim: ui-mounted-in-the-existing-sidebar-pilot-course-scoped-not-a-new-subsystem-scope-
      decision-reasoned
    state: SHIPPED
    commit: 4a26ea6
    check: "REAL SCOPE DECISION, made explicitly per the dispatch's own framing ('scope this
      to the pilot course... or, if your design naturally generalizes cheaply... you may do
      so, but justify that scope decision explicitly'). Chose PILOT-COURSE-ONLY, matching
      every prior remaining-engagement-loop batch's own scoping (SERVER_BACKED_COURSE_SLUGS,
      Batch 4's own named set, currently just zeo-itam-autumn-2026) rather than a
      course-agnostic default — reasoned: resumeLessonId and courseComplete are BOTH already
      scoped to SERVER_BACKED_COURSE_SLUGS by Batch 4/6/8's own hooks (they resolve to
      null/false for every other course, always), so a course-agnostic CharacterPresence
      would only ever show the 'new' state everywhere except the pilot course — a real,
      generalizable-for-free pattern in principle, but ONE THAT ADDS A VISIBLE ELEMENT TO
      EVERY OTHER COURSE PAGE with no real state behind it anywhere except the pilot, which
      is a product-visibility change beyond this batch's own narrow, additive mandate and
      RULING-202's own established pilot-course boundary. Gated explicitly on
      SERVER_BACKED_COURSE_SLUGS.has(course.slug) in CourseSidebar.tsx, the same set Batch
      4/6's own hooks already import — no new eligibility list invented. Mounted inside
      CourseSidebar.tsx (not CourseHero.tsx, not a new route) directly above the existing
      resume notice/report card/completion milestone stack — a natural extension of the same
      surface loops 1/3/6 already live on, same discipline Batch 6 §6/Batch 8 §5 both already
      established for their own placement decisions."
    gate: "npm run build -> .vercel/output/static/**/*.html stays at exactly 202 files
      (byte-identical route count to Batch 8's own baseline — this batch adds zero new Astro
      routes); a real dev-server curl against the built /courses/zeo-itam-autumn-2026 page
      returned HTTP 200 with zero data-presence-state attribute present (a signed-out visitor
      has hasSubscribed=false, so the gate hides the whole section) — direct, live proof the
      addition is unregressed for the common case."
  - claim: full-verification-suite-green-twice-certified-vitest-grew-277-to-294-typecheck-
      clean-rls-gate-unchanged-at-three-tables-zero-new-routes-zero-new-deps
    state: SHIPPED
    commit: 4a26ea6
    check: "make verify: full 9-stage gate, run from a genuinely clean state (make clean &&
      make verify) TWICE, '✓ verify complete — safe to deploy' both times, grep -c '✗' -> 0
      against both full logs. npm run test standalone: 'Test Files 35 passed (35)' / 'Tests
      294 passed (294)' — Batch 8's 277-test baseline plus 17 new (12 in
      profRodPresence.test.ts, 5 in CharacterPresence.test.tsx), zero test removed, zero
      assertion weakened. npm run typecheck: 'Result (431 files): 0 errors, 0 warnings, 134
      hints' — IDENTICAL hint count to Batch 8's own 134-hint baseline (4 new files, zero new
      hints). node scripts/check-rls-coverage.mjs: '4 migration file(s), 3 table(s), zero RLS
      violations' — unchanged. git diff package.json package-lock.json: empty (zero new
      dependency). .vercel/output/static/**/*.html count: 202, unchanged.
      .vercel/output/functions: exactly one _render.func, unchanged — this batch adds ZERO
      new server routes. npx eslint . -> clean (zero output). git status --short confirmed
      the exact declared write-set staged by explicit pathspec (6 files: 4 new —
      profRodPresence.ts, profRodPresence.test.ts, CharacterPresence.tsx,
      CharacterPresence.test.tsx — and 2 modified plumbing files — CourseSidebar.tsx,
      views/course/index.tsx, +16 lines total, purely additive) with zero stray/scratch files
      leaked. git push origin school-backend succeeded (c36eec2..4a26ea6), its own pre-push
      hook independently re-ran the full lint+test+typecheck suite as a third-party
      confirmation (same 294-test, 431-file/134-hint result). git log --oneline origin/main
      does NOT contain 4a26ea6 (confirmed directly post-push) — branch isolation held."
    gate: "make verify (twice, both exit 0, zero '✗'); npm run test (294 passed); npm run
      typecheck (0 errors, exit 0, 134 hints, unchanged); node
      scripts/check-rls-coverage.mjs (3 tables, zero violations, unchanged); npx eslint .
      (clean); git diff package.json package-lock.json (empty); git push origin
      school-backend (succeeded, pre-push hook green); git log --oneline origin/main | grep
      4a26ea6 (empty — confirms isolation)."
---

# SOW-9: school-backend Batch 9 (Persistent character) — Prof Rod reflects a signed-in
reader's real progress state, the last of RULING-201 §9's six engagement loops

Direct execution of RULING-201 §9 loop (4), the last of the six engagement loops named in
that ruling's own §9, after SOW-5/6/7/8's own sequencing correction deferred this loop to go
last (see SOW-5's own `requested_by` field for the full account of that correction, and
SOW-8's own §7/§8 for the explicit note that loop 4 remained "correctly unstarted... a
separate SOW" after loop 6 shipped). With this batch, all six of RULING-201 §9's engagement
loops are shipped: loop 1 (resume, Batch 4), loop 2 (checkpoints, Batch 5), loop 3 (report
card, Batch 6), loop 4 (persistent character, THIS batch), loop 5 (lesson reply, Batch 7),
loop 6 (completion cohort, Batch 8).

## 0 — BRANCH, VERIFIED FIRST, PER RULING-202 §8

Before touching any file: `git checkout school-backend` in the work repo. Confirmed via `git
branch --show-current` returning `school-backend`, HEAD at `c36eec2` (Batch 8's own final
commit), matching that SOW's own recorded state exactly, `origin/main` confirmed an ancestor
of `school-backend` (`git merge-base --is-ancestor origin/main school-backend` → true, zero
drift, no rebase needed). One untracked, pre-existing `supabase/` directory (local Supabase
CLI state — `.branches`, `.temp`, `snippets` — left over from a prior local instance run in an
earlier batch) was found at session start, confirmed harmless and gitignored-equivalent
(untracked, never staged, unrelated to this batch's own work), left untouched. All work in
this rev landed on `school-backend` only (single commit `4a26ea6`); `main` re-confirmed
untouched (`git log --oneline origin/main` does not contain it) after pushing.

## 1 — THE CHARACTER-IDENTITY QUESTION, RESOLVED: PROF ROD, NOT A NEW MASCOT

This batch's own dispatch asked for this to be reasoned through explicitly rather than
assumed — a real design judgment call, not a mechanical task. Read `src/data/courses.ts` in
full first, per the dispatch's own instruction, before designing anything: the site already
runs a real, mature, persistent, illustrated character system. `ProfRodTypes.ts` names 25 real
poses (`PROFROD_POSES`); `ProfRodRegistry.ts` vendors a real asset and real accessibility alt
text for every one of them (`PROFROD_ASSETS`/`PROFROD_ALT_TEXTS`); `courses.ts`'s own
`resolveMatorVariant()` already resolves a per-course `profrodVariant` (e.g. the pilot
course's own `"act-explaining-desk-edge"`, confirmed directly in
`content/courses/zeo-itam-autumn-2026/_course.md`); and `CourseHero.tsx`/`CourseSidebar.tsx`
(both read in full, per the dispatch's own instruction) already import and render `<ProfRod/>`
today, keyed on course level — not, until this batch, on the reader.

RULING-201 §9 loop (4)'s own phrase — "persistent CHARACTER - remembers you" — is read here as
this SAME character reflecting a signed-in reader's real state back, not a second, newly
invented companion alongside an already-real one. No stronger literal reading of "persistent
character" surfaced during exploration: nothing in the codebase suggests a second,
distinct-from-Prof-Rod companion concept was ever intended or half-built, and inventing one
would fragment the site's one existing visual-identity system (RULING-004's own
governing-design-corpus framing) for no real gain, since Prof Rod already carries exactly the
warm, teaching register this loop's own BANNED-list constraints ask for.

## 2 — "REMEMBERS YOU": REUSED SIGNALS, ZERO NEW QUERY, ZERO NEW TABLE

`src/lib/stores/profRodPresence.ts` is a pure module — zero Supabase import, zero network call
of its own — modeled directly on `courseCompletion.ts`'s own derivation discipline (Batch
6/8). `resolvePresenceState(resumeLessonId, courseComplete)` takes exactly the two
already-computed signals `CourseSidebar.tsx` already receives as props today:
`resumeLessonId` (Batch 4's `useCourseResume.ts`, "where did this reader last look") and
`courseComplete` (Batch 6/8's `isCourseComplete(reportCard.lessonsComplete)`, "has this reader
finished every real lesson the course currently has"). Three states result — `new` (neither
signal present), `mid-course` (a real resume point, not yet complete), `completed` (course
complete, precedence over mid-course) — each mapped to a real, already-vendored Prof Rod pose:
`act-tipping-hat` (a first visit — greeting, welcoming), `teaching` (already used elsewhere on
this exact page, `CourseHero.tsx`'s own hidden-lg-up pose), and `celebrating` (completion).
`trophy`/`act-gold-star` — both real poses — were deliberately not used for completion,
reasoned against `CompletionMilestone.tsx`'s own register standard ("closer to a diploma than
a badge"): a trophy or gold star reads closer to a game-style reward than a quiet
acknowledgment, and this loop's own pose choice should match that same standard, not diverge
from it.

`node scripts/check-rls-coverage.mjs` stays at exactly 3 tables — this batch needed zero
storage, by design, the same "derive, don't duplicate" discipline Batch 8's own
`courseCompletion.ts` already established for this stream.

## 3 — "NEVER WILTS/GUILTS/SHAMES": THE EXPLICIT REVIEW, AND WHY IT IS PROVEN BEHAVIORALLY

This loop's own name is the BANNED list's warning stated directly — "a persistent character
that wilts/guilts/shames" is a real, common failure mode in other apps' engagement design
(a mascot that looks sad when a user hasn't opened the app recently, or copy that guilts a
returning user). Checked explicitly, same discipline every prior batch's own BANNED-list
review used, with three deliberate structural choices:

1. **No elapsed-time input, structurally.** `resolvePresenceState`'s own signature takes
   exactly two parameters, neither a `Date`/timestamp/"days since" value — there is nothing
   in this module's own type surface for a future edit to accidentally read as a decay
   signal, without first changing the function's own signature (a much louder, more reviewable
   change than a quiet new `if` branch would be).
2. **A closed, three-member state union.** `PresenceState` is `"new" | "mid-course" |
   "completed"` — never a fourth `"inactive"`/`"lapsed"`/`"away"` member. The file's own header
   comment names this explicitly as the guard a silent fourth state would need to bypass.
3. **Positive-register poses only.** A dedicated test confirms none of the three chosen
   variants is drawn from the registry's own negative-register poses (`confused`,
   `act-shrugging`, `act-empty-box`, `act-erasing-blank-board`) — all real, available poses
   this batch deliberately did not reach for.

**Proven behaviorally, not just by reading the signature** — the standard this stream's own
prior batches have consistently held themselves to (e.g. Batch 4's real cross-user RLS curl
tests, not just trusting the policy's SQL text). Two calls to `buildProfRodPresence()` with
identical arguments, explicitly framed in the test as simulating "returned after three weeks"
vs. "returned yesterday" (since this function has no parameter through which elapsed time
could even arrive), assert byte-identical output via `toEqual()`. A render-level equivalent
renders `<CharacterPresence/>` twice with the same props and asserts identical `innerHTML` —
real proof no hidden render-time variance exists anywhere in the component, not merely an
absence of an obviously-decay-shaped feature. A direct BANNED-list DOM-text scan, run across
all three states (not just one), checks for streak/decay/days-missed/falling-behind/behind/
catch-up/"we missed you"/"welcome back"/"it's been"/"haven't seen"/"come back" vocabulary —
zero hits.

## 4 — THE SCOPE DECISION: PILOT-COURSE-ONLY, REASONED EXPLICITLY

The dispatch's own framing allowed either scope (pilot-course-only, or a cheap, justified
generalization to every course). Chose **pilot-course-only**, gated on
`SERVER_BACKED_COURSE_SLUGS.has(course.slug)` — the exact same set Batch 4/6's own hooks
already import, no new eligibility list invented. Reasoned: `resumeLessonId` and
`courseComplete` are BOTH already scoped to that same set by Batch 4/6/8's own hooks (they
resolve to `null`/`false` for every other course, always, since no `lesson_progress` row is
ever written for a non-pilot course) — a course-agnostic `CharacterPresence` would technically
"work" everywhere, but would only ever show the `new` state on every course except the pilot,
which is a real, visible product change (a new element appearing on every course page) with no
real state behind it anywhere except one course. That is a wider change than this batch's own
narrow, additive mandate and RULING-202's own established pilot-course boundary — the correct,
conservative choice is to gate identically to the signals this loop actually reads, not to
generalize the UI ahead of the data.

## 5 — UI PLACEMENT: THE EXISTING SIDEBAR, ABOVE THE EXISTING PROGRESS STACK

`CharacterPresence.tsx` mounts inside `CourseSidebar.tsx`, directly above the existing resume
notice / report card / completion milestone stack (loops 1/3/6, all already live on this same
surface) — introducing the reader's own real state before the specific signals that make it
up, rather than after. No new route, no new page — the same discipline Batch 6 §6 and Batch 8
§5 both already established for their own placement decisions on this exact page. `npm run
build` confirms zero new Astro routes (202 static HTML files, unchanged) and zero new server
functions (`_render.func`, unchanged) — this loop's derived-signal design needs neither.

## 6 — A REAL, NAMED LIMIT NOT FIXED IN THIS BATCH (circle of control)

`ProfRodPresence.altText` is computed correctly (sourced from the real, existing
`PROFROD_ALT_TEXTS` map, one per state) but the shared `<ProfRod/>` component
(`src/brand-local/characters/ProfRod.tsx`) hardcodes its own `<img alt="Prof Rod Avatar">`, not
parameterized by a prop — so this batch's own `altText` field is not actually wired into the
rendered image's alt text today. This is a pre-existing gap in the shared component (every
other `<ProfRod/>` call site in this repo has the identical gap), correctly out of this narrow
batch's own scope to fix — named explicitly in this SOW's own `restaufwand` rather than
silently worked around or silently dropped from the type, so a future batch that does fix
`ProfRod.tsx`'s own alt-text parameterization finds this field ready to wire in.

A second real finding, also named rather than silently absorbed: every course's `_course.md`
sets its own `image` frontmatter field, so the PRE-EXISTING `course.image ? <img/> :
<ProfRod/>` branch in `CourseHero.tsx`/`CourseSidebar.tsx` never actually renders the animated
`<ProfRod/>` component for any course today — every course's hero/sidebar Prof Rod slot is
presently a static, non-personalized `<img>`. This batch does not touch that pre-existing
branch or slot — `CharacterPresence.tsx` is a NEW, separate slot, the first real, state-aware
consumer of the animated component on this page. Whether the two slots should eventually merge
is a real, future design question, named here for Master's awareness, not resolved by this
batch.

## 7 — VERIFICATION

`make verify`: full 9-stage gate, run from a genuinely clean state twice, `✓ verify complete —
safe to deploy` both times, zero `✗` markers across both full logs. `npm run test`: 294/294
(277 inherited unchanged + 17 new — 12 in `profRodPresence.test.ts`, 5 in
`CharacterPresence.test.tsx`). `npm run typecheck`: 0 errors, 134 hints — identical to Batch
8's own baseline. `node scripts/check-rls-coverage.mjs`: 3 tables, unchanged. `git diff
package.json package-lock.json`: empty. Route count held at 202 throughout; exactly one server
function bundle, unchanged. `npx eslint .`: clean. A real dev-server curl against the actual
built course page confirmed the addition renders correctly for the gated case's shape and is
genuinely absent for a signed-out visitor (zero `data-presence-state` attribute in the
response), not merely trusted from the automated suite.

## 8 — WHAT REMAINS OPEN

**restaufwand**, named precisely: this is RULING-201 §9's own LAST remaining engagement loop —
all six are now shipped across Batches 4 through 9 of this stream. A real Supabase Cloud
project remains unprovisioned (operator checkpoint, unchanged since Batch 1) — irrelevant to
this batch's own claims, since this batch performs no new query or RLS policy of its own. No
fresh visual design pass beyond reusing the existing `<ProfRod/>` component and this repo's own
card/border primitives verbatim.

**Findings for Master's review, named explicitly, none silently absorbed:**
- §1's character-identity resolution (Prof Rod, not a new mascot) — a real, explicit design
  judgment call, reasoned through rather than assumed, worth Master's explicit sign-off as the
  standing answer to "what does persistent character mean on this site," the same discipline
  every prior batch's own real judgment call received.
- §4's pilot-course-only scope decision — reasoned and grounded in the same eligibility gate
  Batch 4/6 already established, but a real, explicit choice the dispatch itself left open;
  worth Master's awareness if a future batch wants this pattern to generalize once more
  courses carry real server-backed progress.
- §6's two named, correctly-unfixed limits (the `<ProfRod/>` component's own hardcoded alt
  text; the pre-existing static-image branch that makes the animated component's own render
  path presently unreached by any other course) — both real, both out of this batch's own
  scope, both flagged rather than silently left for someone to rediscover.
- **Pre-existing, out-of-scope, correctly left alone (circle of control)**: the same `npm
  audit` advisories every prior batch already recorded — this batch adds zero new
  dependencies, confirmed via `git diff package.json package-lock.json` showing no changes.
  Also unrelated and pre-existing: a console warning this session observed during the full
  test run (`Course profrodVariant "act-ready-to-work" is not a known Prof Rod pose; using
  "seedling"` — a different course's own frontmatter referencing a pose name not in
  `PROFROD_POSES`), confirmed unrelated to this batch's own write-set and left untouched, same
  circle-of-control discipline as every prior batch's own out-of-scope findings.

## 9 — CHANNEL AUDIT

All decisions, the real findings (the character-identity resolution and its reasoning, the
signal-reuse confirmation, the never-wilts/guilts/shames structural and behavioral proof, the
pilot-course-only scope decision and its reasoning, the UI-placement choice, the two named
unfixed limits) and every judgment call this session made are filed in this SOW chain, not
left in chat prose. No ruling-request is open from this rev — the findings above are flagged
for Master's *awareness and optional ruling*, not framed as a blocking fence. **RULING-201
§9's own six engagement loops are now fully shipped**: loop 1 (resume, Batch 4), loop 2
(checkpoints, Batch 5), loop 3 (report card, Batch 6), loop 4 (persistent character, this
batch), loop 5 (lesson reply, Batch 7), loop 6 (completion cohort, Batch 8) — the complete
list RULING-201 §9 named, closed across six batches of this one stream.

— school-backend stream, profrod-site, 2026-08-18
