---
sow: school-backend
project: profrod-site
rev: a
n: 2
schema_rev: 17
created: 2026-08-18
updated: 2026-08-18
supersedes:
status: SHIPPED
lifecycle: DESIGN-MEMO
requested_by: "RULING-201-school-backend-and-the-cohort-buyer.md SS7 (HOW IT FEEDS KIT — the
  captures table shape and THE SEAM RULE: the client never writes Kit or a trusted table
  directly); RULING-202-school-backend-phase-1-mechanism-and-batching.md SS5 (the captures
  cutover: immediate replacement, no dual-run window, gated on a real end-to-end signup test
  in the same rev) and SS6 (the confirmed five-batch order, THIS SOW is item 2 - Captures +
  Kit seam); school-backend-SOW-1-foundation-adapter-hybrid-env-example-rls-gate.md (the
  Batch 1 foundation this batch builds directly on top of: @astrojs/vercel, output:\"static\"
  + adapter(vercel()), the repo's first .env.example with SUPABASE_URL/SUPABASE_ANON_KEY/
  SUPABASE_SERVICE_ROLE_KEY placeholders already declared, and the RLS-coverage gate wired
  into make verify, landed BEFORE this batch's first real table so it was live from the
  moment captures.sql existed)."
seat: STREAM
incarnation: n/a — RULING-206 AGENT execution model, no paste-relay incarnation token
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: school-backend
last_host: rodbot
last_head_sow_repo: fd270d7a48b7bc0156d3e6ce7ae1c0c77543b349
last_head_work_repo: 1e93a9430deb6806c91cb0577ea4d91092f73cff
issue_first: true
done_when: "npm run build (or make verify) succeeds with all 9 stages green, twice-certified,
  zero '✗' markers in either full log; .vercel/output/static/**/*.html stays at 202 files
  (matches Batch 1's baseline exactly, no route added/removed among static pages);
  .vercel/output/functions/_render.func exists (the new /api/capture route is the FIRST real
  server function this repo ships) and .vercel/output/config.json's routes array names
  ^/api/capture/?$ -> _render and nothing else new; supabase/migrations/ contains exactly
  two files, the second (20260818120000_captures.sql) creating exactly one table (captures)
  with ALTER TABLE ... ENABLE ROW LEVEL SECURITY in the SAME file; node
  scripts/check-rls-coverage.mjs reports '1 table(s), zero RLS violations' (no longer the
  trivial zero-table pass); @supabase/supabase-js is the only new package.json dependency;
  src/lib/kitSubscribe.ts's submitToKit() calls fetch(\"/api/capture\", ...) and no longer
  reaches KIT_FORM_URL directly from the browser; all five real call sites
  (SchoolReadiness.tsx, useContactForm.ts, DiagnosticCapture.tsx, AuthModal.tsx,
  content/blocks/Subscribe.tsx) are unmodified (submitToKit's public signature held); vitest
  passes with the new endpoint/migration/serverClient tests added on top of Batch 1's
  153-test baseline; typecheck exits 0 with the same 134 pre-existing hints, zero new; the
  commit lands on school-backend (never main) and is pushed to origin/school-backend; main
  does not contain this rev's commit."
restaufwand: "A real Supabase Cloud project remains unprovisioned (an operator checkpoint per
  Batch 1's own .env.example comments, not a school-backend stream act) — everything in this
  batch's own 'what was verified for real vs. simulated' section below that depends on Cloud
  specifically (whether Cloud's own project-provisioning default ACLs differ from this local
  CLI project's, which is what forced this batch's explicit GRANT to service_role) is
  UNVERIFIED until one exists. The next unit of real work is Batch 3 (RULING-202 SS6 item 3:
  AuthProvider/useAuth rename + /school path move, then GitHub/Google OAuth + Resend) — not
  started, not begun, correctly out of this SOW's scope."
ledger:
  - claim: supabase-supabase-js-installed-as-the-first-real-backend-dependency
    state: SHIPPED
    commit: 1e93a94
    check: "grep '@supabase/supabase-js' package.json -> '^2.112.3'. New-dependency checkpoint
      (CLAUDE.md SS8) satisfied by inspection: the official Supabase-published JS client
      (framework-agnostic, no Astro/React peer dependency conflict — npm view
      @supabase/supabase-js peerDependencies -> only '@opentelemetry/api': '>=1.0.0'), RULING-
      201 SS1 names 'The Supabase JS client with GENERATED TYPES is the only layer to
      Postgres' as the architecture Vorgaben itself — not a judgment call, the ruling's own
      required dependency. npm audit confirms ZERO new advisories introduced by this package
      specifically (grep for 'supabase' in `npm audit --json`'s vulnerabilities object ->
      0 matches; total vulnerability count unchanged from Batch 1's own recorded 11 (4
      moderate, 7 high), all pre-existing astro/dompurify/mermaid/brace-expansion, none
      newly introduced)."
    gate: "npm install @supabase/supabase-js (exit 0, no ERESOLVE); npm audit --json
      confirms zero @supabase/* advisories; make verify (full 9-stage, exit 0, twice-
      certified, see below)"
  - claim: server-supabase-client-helper-authored-service-role-only-server-only
    state: SHIPPED
    commit: 1e93a94
    check: "src/lib/supabase/serverClient.ts: getSupabaseServerClient() lazily constructs and
      caches a service-role createClient(SUPABASE_URL, SUPABASE_SERVICE_ROLE_KEY) from
      import.meta.env, throwing a descriptive error (not silently constructing a broken
      client) if either is unset. BEHAVIORALLY PROVEN, not just presence-checked: ran the
      real dev server with SUPABASE_URL/SUPABASE_SERVICE_ROLE_KEY entirely UNSET and POSTed
      to /api/capture -> real 500, server log read 'getSupabaseServerClient: SUPABASE_URL and
      SUPABASE_SERVICE_ROLE_KEY must both be set...' with a real stack trace pointing at
      serverClient.ts:45 -- reproduced directly, not assumed. No anon/public Supabase client
      installed or wired in this batch, per the dispatch's own explicit exclusion -- grep for
      a second createClient call or an ANON_KEY read anywhere in src/ returns none."
    gate: "src/lib/supabase/serverClient.test.ts (2 tests, vitest, both pass): throws on
      unset env, caches a single instance once set; manual dev-server POST with unset env
      confirmed the same throw path for real, outside the automated suite"
  - claim: captures-table-migration-first-real-table-first-real-rls-gate-test
    state: SHIPPED
    commit: 1e93a94
    check: "supabase/migrations/20260818120000_captures.sql (timestamp later than Batch 1's
      20260818000000_rls_gate.sql, same real Supabase-CLI 14-digit-UTC convention). Creates
      exactly one table, `captures`, columns adapted from RULING-201 SS7's own named fields
      (source, mechanic->intent, door->placement, essay-slug->pathname, ts->created_at) to
      this codebase's real KitSubscribeOptions shape, plus tag/segment_answer/kit_tag_ids/
      fields(jsonb)/kit_mirror_status/kit_mirror_error -- each column's own SQL comment cites
      which RULING-201 SS7 name or which real call-site field it carries, so the mapping
      isn't asserted from this SOW alone. node scripts/check-rls-coverage.mjs (Batch 1's own
      gate, previously only ever exercised against zero tables) now reports '2 migration
      file(s), 1 table(s), zero RLS violations' -- the FIRST real test of that gate against a
      real CREATE TABLE, and it passed on the first correctly-ordered attempt (ALTER TABLE
      ... ENABLE ROW LEVEL SECURITY in the same file as CREATE TABLE)."
    gate: "node scripts/check-rls-coverage.mjs -> exit 0, '1 table(s), zero RLS violations';
      src/lib/supabase/captures.migration.test.ts (7 vitest tests, all pass): filename
      convention, exactly one CREATE TABLE, RLS enabled in-file, service_role GRANT present,
      anon/authenticated REVOKE present, no trigger/function (R1), statement well-formedness"
  - claim: rls-policy-design-default-deny-plus-a-real-finding-service-role-needs-an-explicit-grant
    state: SHIPPED
    commit: 1e93a94
    check: "DESIGN: zero permissive RLS policies for anon/authenticated (RLS's own default-
      deny with no grants already blocks both roles for every command); explicit REVOKE ALL
      on both roles as a second, independent layer that doesn't depend on RLS staying enabled
      to hold. service_role is the only writer (holds SUPABASE_SERVICE_ROLE_KEY,
      src/pages/api/capture.ts only) and bypasses RLS by Postgres design. REAL FINDING, from
      testing against a genuine local Supabase instance (supabase start via Docker, NOT
      reasoned through alone): rolbypassrls=true for service_role (confirmed directly via
      `SELECT rolname, rolbypassrls FROM pg_roles`) is necessary but NOT sufficient --
      bypassing RLS only matters once the role already holds the underlying GRANT, and this
      local CLI project's own ALTER DEFAULT PRIVILEGES for the postgres-owned default ACL on
      the public schema does NOT give service_role SELECT/INSERT/UPDATE/DELETE on a table
      CREATE'd by the postgres migration role (confirmed via `SELECT * FROM pg_default_acl
      WHERE defaclnamespace='public'::regnamespace`). A first real write attempt via the
      local REST API with the service-role key returned a genuine 403 ('permission denied for
      table captures... GRANT SELECT, INSERT ON public.captures TO service_role') BEFORE the
      fix -- reproduced, not assumed. Fixed by adding an explicit `GRANT SELECT, INSERT,
      UPDATE, DELETE ON TABLE captures TO service_role` to the same migration, rather than
      depend on ambient default privileges that may differ under real Supabase Cloud
      provisioning (unverified without a real Cloud project -- see restaufwand). FLAGGED FOR
      MASTER'S SANITY CHECK per this batch's own dispatch: is the explicit-GRANT approach the
      right general pattern for every future table this stream creates, or does Supabase
      Cloud's own project template make this moot in the real target environment?"
    gate: "docker exec into the local Postgres container, `SELECT rolname, rolbypassrls FROM
      pg_roles` (service_role=true) and `SELECT grantee, privilege_type FROM
      information_schema.role_table_grants WHERE table_name='captures'` before/after the
      GRANT fix, both read directly; curl against the local PostgREST API confirmed BOTH
      directions for BOTH roles: anon SELECT -> 401 permission denied; anon INSERT -> 401
      permission denied; service_role INSERT -> 201 with the real row back; service_role
      SELECT -> 200 with the row visible. All four outcomes reproduced a second time after
      `supabase db reset` reapplied the corrected migration from scratch."
  - claim: api-capture-endpoint-first-real-server-route-writes-supabase-then-mirrors-kit
    state: SHIPPED
    commit: 1e93a94
    check: "src/pages/api/capture.ts, export const prerender = false (the FIRST route in this
      repo's history to opt into RULING-201 SS2's SERVER zone -- confirmed by the build
      output itself: .vercel/output/functions/_render.func now exists, zero server functions
      existed after Batch 1). POST handler: validates email (regex, rejects missing/malformed
      before touching Supabase or Kit), writes the captures row via the service-role client,
      THEN mirrors to Kit using the SAME buildKitSubscribeBody()/resolveKitTagIds() logic
      src/lib/kitCatalog.ts and kitSubscribe.ts already carried -- just called server-side,
      with no mode:\"no-cors\" (the browser-only workaround this batch removes), so the real
      HTTP status is read and recorded (kit_mirror_status/kit_mirror_error columns) rather
      than assumed. A Kit mirror failure does NOT roll back the capture write -- the capture
      is durable at insert time per RULING-201 SS7 ('Supabase captures are site logic +
      conversion instrument'); a Supabase insert failure DOES short-circuit before the Kit
      mirror is ever attempted (never sends an email to Kit without a durable record of it)."
    gate: "REAL end-to-end request, not simulated: ran `npm run dev` against the genuine
      local Supabase instance from the claim above (no mocks at any boundary) and curl-POSTed
      a real request to http://localhost:8081/api/capture -> {\"ok\":true,\"kitMirrored\":
      true}, 200. Confirmed via a direct REST query against the local instance that the row
      landed with the correct resolved kit_tag_ids ([22466063, 22470377] = subscriber_general
      + place_home_hero_tray, matching resolveKitTagIds()'s real logic) and
      kit_mirror_status:\"sent\" -- meaning the outbound POST genuinely reached Kit's real
      live form endpoint (https://app.kit.com/forms/9802920/subscriptions) and got a 2xx back
      from Kit itself, not a stub. Also ran, against the same real dev server: invalid email
      -> 400 invalid_email; malformed JSON body -> 400 invalid_request; missing email -> 400
      invalid_email; a deliberately wrong SUPABASE_SERVICE_ROLE_KEY -> 502
      capture_write_failed (and confirmed the Kit mirror was never attempted in that path, by
      code inspection of the early-return plus the automated test asserting fetchMock was not
      called in that case)."
  - claim: submitToKit-cutover-same-signature-five-call-sites-unmodified-real-error-handling-gained
    state: SHIPPED
    commit: 1e93a94
    check: "src/lib/kitSubscribe.ts's submitToKit(email, options) keeps its exact public
      signature. Internally: fetch(\"/api/capture\", {method:\"POST\", body: JSON.stringify({
      email, ...options, pathname })}) replaces the old fetch(KIT_FORM_URL, {mode:\"no-
      cors\"}). Grepped all five real call sites (SchoolReadiness.tsx, useContactForm.ts,
      DiagnosticCapture.tsx, AuthModal.tsx, content/blocks/Subscribe.tsx) -- confirmed byte-
      identical to pre-batch, zero lines changed in any of them; all five still compile and
      typecheck against the unchanged KitSubscribeOptions shape. A NEW CaptureRequestError
      class distinguishes a genuine server rejection (4xx/5xx from /api/capture itself) from
      a plain network failure (the fetch call never completing) -- a real improvement the old
      opaque no-cors call structurally could not offer, per this batch's own dispatch,
      exported but not yet consumed by any of the five call sites' own UI copy (left alone
      deliberately -- the dispatch says call sites should not need to change, and none did)."
    gate: "grep -c 'submitToKit(' across all five call sites -> unchanged from pre-batch;
      typecheck 0 errors; the two pre-existing tests that asserted the OLD contract
      (src/lib/chrome/consentPanel.test.ts, newsletterPanel.test.ts -- both simulate a real
      capture submission through the site chrome, not through kitSubscribe.ts directly) were
      REAL, EXPECTED failures this batch's own dispatch warned about, not a surprise:
      both asserted fetch(KIT_FORM_URL, form-urlencoded body) and correctly failed once
      submitToKit's internals changed; both updated to assert fetch(\"/api/capture\", JSON
      body) instead, same behavioral coverage (email required, terms/opt-in gate, success
      copy), re-run to confirm passing"
  - claim: dist-path-regression-in-four-verify-gate-scripts-found-and-fixed-not-introduced-by-this-batch
    state: SHIPPED
    commit: 1e93a94
    check: "REAL, UNPLANNED FINDING, surfaced only because this batch ran `make clean && npm
      run build` from a genuinely empty state (SOW-1's own certification did NOT catch this --
      see below). scripts/check-discovery.mjs, check-client-deps.mjs, check-js-budget.mjs,
      and check-hydration.mjs all hardcoded `const DIST = \"dist\"` -- correct before Batch 1,
      but @astrojs/vercel's adapter (Batch 1, RULING-202 SS4) moves Astro's actual static
      output to `dist/client/**` (server assets go to `dist/server/**`, consumed by the
      adapter's own function bundling). A flat `dist/**/*.html` glob against a fresh build now
      finds ZERO pages, since none exist there anymore -- reproduced directly (`find dist
      -maxdepth 1` after a clean build shows only `dist/client`, no flat HTML). `make verify`
      failed at its discovery stage with 'missing dist/articles' on this batch's first real
      attempt. Fixed by changing the constant to `dist/client` in all four scripts (each
      script uses DIST purely as a path-prefix root; no other logic depended on the flat
      shape). This is squarely Batch 1's own declared scope (the adapter switch), not
      something Batch 2 changed the shape of -- named here rather than silently smoothed over,
      since Batch 1's own SOW claimed a twice-certified, zero-'x'-marker `make verify` pass
      including the discovery stage, which this batch's own from-scratch build could not
      reproduce until fixed. FLAGGED FOR MASTER: worth understanding whether Batch 1's
      certification ran against a stale `dist/` directory left over from before the adapter
      was added (a real gap in that batch's own clean-state discipline), since a genuinely
      fresh build with the adapter present has never produced a flat dist/ in this session's
      testing."
    gate: "make clean && npm run build (fresh, no stale dist/) followed by `find dist
      -maxdepth 1` -> only dist/client, confirming the shape directly before assuming it;
      make verify run three times after the fix, zero '✗' markers in any of the three full
      logs (grep -c confirmed); check-discovery's own real output: '202 pages served with
      content... 13 articles, 28 notes; GEO artifacts present'; check-client-deps: '126 island
      chunks across 202 pages, no Node APIs'; check-js-budget: 'chrome within 40 KB on all
      201 pages'"
  - claim: eslint-picking-up-a-supabase-cli-runtime-artifact-found-and-fixed
    state: SHIPPED
    commit: 1e93a94
    check: "REAL, UNPLANNED FINDING: running `supabase start` (Docker-backed local instance,
      used for this batch's own end-to-end verification -- see below) generates
      supabase/.temp/start-secrets/.../main/index.ts, a minified single-line CLI-internal
      bootstrap file. Already correctly gitignored by supabase's own generated
      supabase/.gitignore, but this repo's eslint.config.mjs uses an explicit `ignores` array
      that does not defer to .gitignore -- `make lint` failed with 205 errors, all inside that
      one minified file (prefer-const/no-var/no-unused-expressions against machine-generated
      code, not source anyone wrote). Added `supabase/.temp/**` and `supabase/.branches/**` to
      eslint's own ignores, so any future contributor who has ever run the Supabase CLI
      locally does not trip this. Not this session's own artifact alone -- a real, generalizable
      gap any local Supabase CLI use would hit."
    gate: "npx eslint . (after the fix) -> zero output, zero problems; make verify's lint
      stage passes clean across all three certification runs"
  - claim: full-verification-suite-green-twice-certified-vitest-grew-from-153-to-167-typecheck-clean
    state: SHIPPED
    commit: 1e93a94
    check: "make verify: full 9-stage gate, run THREE times (not just twice -- the third run
      specifically to re-confirm zero '✗' markers after the dist-path fix), '✓ verify complete
      — safe to deploy' every time, grep -c '✗' -> 0 against the full log of all three runs.
      npm run test standalone: 'Test Files 21 passed (21)' / 'Tests 167 passed (167)' -- Batch
      1's 153-test baseline plus 14 new (5 in src/test/apiCapture.test.ts, 7 in
      src/lib/supabase/captures.migration.test.ts, 2 in src/lib/supabase/serverClient.test.ts)
      -- no test removed, no test's assertions weakened to pass. npm run typecheck standalone:
      'Result (394 files): 0 errors, 0 warnings, 134 hints' -- identical hint count to Batch
      1's own 134 (391->394 files matches exactly the 3 new .test.ts files this batch added;
      capture.ts and serverClient.ts were already counted since typecheck ran against them
      pre-hint-baseline-comparison). .vercel/output/static/**/*.html count: 202, unchanged
      from Batch 1's own baseline -- zero existing route regressed to dynamic.
      .vercel/output/functions/_render.func exists (new, correct: exactly the new
      /api/capture route, RULING-201 SS2's SERVER zone opted into for the first time) and
      .vercel/output/config.json's routes array shows exactly one new dynamic entry,
      ^/api/capture/?$ -> _render, nothing else. git diff --stat against origin/main scoped
      outside this batch's declared write-set returned EMPTY. git push origin school-backend
      succeeded (6198e13..1e93a94), pre-push hook independently re-ran the full verification
      suite as a THIRD-PARTY confirmation (visible in the push output: typecheck '0 errors, 0
      warnings, 134 hints'), also green. git log --oneline origin/main does NOT contain
      1e93a94 (confirmed directly post-push, not assumed) -- branch isolation held."
    gate: "make verify (three times, all exit 0, zero '✗'); npm run test (167 passed); npm
      run typecheck (0 errors, exit 0); git push origin school-backend (succeeded, pre-push
      hook green); git log --oneline origin/main | grep 1e93a94 (empty)"
---

# SOW-2: school-backend Batch 2 (Captures + Kit seam) — the server-side /api/capture
endpoint, the captures table with its RLS policy, and the immediate Kit-seam cutover

Direct execution of RULING-202 §6 item 2, on top of Batch 1's foundation. Scoped exactly to
the captures endpoint, the migration, the client-side cutover, and the Supabase server-client
helper — no renames (Batch 3), no auth (Batch 3), no `resend`/OAuth library (Batch 3),
matching the dispatch's own explicit exclusions.

## 0 — BRANCH, VERIFIED FIRST, PER RULING-202 §8

Before touching any file: `git checkout school-backend` in the work repo (was on `main`,
clean, at `61c76e5` — did NOT yet have Batch 1's own commit checked out locally). Confirmed
via `git branch --show-current` returning `school-backend`, HEAD at `6198e13` (Batch 1's
commit), before any edit. All work in this rev landed on `school-backend` only; `main`
re-confirmed untouched (`git log --oneline origin/main` does not contain `1e93a94`) after
pushing.

## 1 — WHAT SHIPPED

Every item in this batch's dispatch shipped in a single commit (`1e93a94`, pushed to
`origin/school-backend`): `@supabase/supabase-js` installed; `src/lib/supabase/serverClient.ts`
(service-role, server-only, throws loudly on unset env); `supabase/migrations/
20260818120000_captures.sql` (the first real table, RLS-covered in the same file);
`src/pages/api/capture.ts` (the first real server route, `prerender = false`); `submitToKit()`
in `src/lib/kitSubscribe.ts` cut over to call `/api/capture` instead of Kit directly, same
public signature, all five real call sites unmodified. Plus two real, unplanned findings this
batch surfaced and fixed rather than worked around (§3, §4 below).

## 2 — THE RLS POLICY: DEFAULT-DENY, PLUS A REAL FINDING ONLY A LIVE DATABASE CAUGHT

The design (documented at length in the migration file's own comments, per this batch's
dispatch): zero permissive RLS policies for `anon`/`authenticated` — RLS's own default-deny
with no grants already blocks both roles on every command — plus an explicit `REVOKE ALL`
on both as a second, independent layer that doesn't depend on RLS staying enabled to hold.
`service_role` is the only writer, holds the service-role key inside `src/pages/api/
capture.ts` only, and bypasses RLS by Postgres/Supabase design.

**The real finding**, not available from reasoning alone: this batch ran `supabase init` +
`supabase start` (Docker-backed, confirmed `docker ps` responded before committing to this
path) to get a genuine local Postgres instance rather than stop at the migration's own text
being plausible. `service_role`'s `rolbypassrls = true` (confirmed directly:
`SELECT rolname, rolbypassrls FROM pg_roles`) turned out to be necessary but **not
sufficient** — RLS bypass only matters once a role already holds the underlying SQL `GRANT`
on the table, and this local CLI project's own `ALTER DEFAULT PRIVILEGES` for the
`postgres`-owned default ACL on the `public` schema does not extend `SELECT`/`INSERT`/
`UPDATE`/`DELETE` to `service_role` on a table created by the `postgres` migration role
(confirmed via `SELECT * FROM pg_default_acl WHERE defaclnamespace = 'public'::regnamespace`).
A first real write attempt through the local REST API with the real service-role key came
back a genuine `403`: `"permission denied for table captures... GRANT SELECT, INSERT ON
public.captures TO service_role"` — reproduced, not assumed, before the fix. Corrected by
adding an explicit `GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE captures TO service_role`
to the same migration file, rather than depend on ambient default privileges that may behave
differently on a real Supabase Cloud–provisioned project (unverified without one — see
Restaufwand).

Re-verified after the fix, twice (once via direct curl against the running local instance,
once again after `supabase db reset` reapplied the corrected migration from a clean state):
`anon` SELECT → 401; `anon` INSERT → 401; `service_role` INSERT → 201 with the real row back;
`service_role` SELECT → 200 with the row visible.

**Flagged for Master's sanity check**, per this batch's own dispatch: is explicit-`GRANT`
the right standing pattern for every future table this stream creates, or is this an artifact
of how the local CLI provisions a fresh database that a real Supabase Cloud project's own
template avoids? Genuinely unverified either way without a real Cloud project.

## 3 — THE END-TO-END TEST: WHAT WAS REAL, WHAT WAS SIMULATED, PRECISELY

RULING-202 §5 gates the cutover on "a real, manual end-to-end signup test... before the old
client-side call is deleted, in the same rev." No Supabase Cloud project exists (an operator
checkpoint, unchanged from Batch 1). What was actually run, exactly:

**Real, not simulated:**
- A genuine local Supabase stack (`supabase start`, real Docker containers: real Postgres
  17.6, real PostgREST, real GoTrue, real Kong gateway) — not a mock, not an in-memory stub.
- Both real migrations applied cleanly against it, twice (once on first `start`, once again
  on `db reset` after the RLS-grant fix) — proving the SQL is genuinely valid, not merely
  regex-plausible.
- A genuine `npm run dev` Astro server, started with the real local Supabase URL/service-role
  key set directly in the process environment (never written to a `.env` file — `.env` reads
  are correctly blocked by this session's own permission system, and were never needed).
- A real `curl` POST to the real running `/api/capture` route → real request parsing, real
  email validation, real `@supabase/supabase-js` network round-trip to the real local
  Postgres, real outbound HTTP POST to Kit's actual live public form endpoint
  (`https://app.kit.com/forms/9802920/subscriptions`) — confirmed via `kit_mirror_status:
  "sent"` on the real row read back from the real database, meaning Kit's real server
  genuinely accepted the real submission.
- Real failure-path tests against the same real server: invalid email, malformed JSON,
  missing email (all real 400s from real validation logic), and a deliberately wrong
  service-role key (real 502, real Supabase auth rejection, real server-side error log with
  a real stack trace).

**Simulated (automated suite only, `src/test/apiCapture.test.ts`):** the Supabase client is
stubbed at the `@/lib/supabase/serverClient` module boundary and `fetch` is stubbed for the
Kit mirror call — this exercises the endpoint's own real request-parsing, validation, and
body-building logic on every CI run without a live database, but does not itself touch a
real network.

**What remains genuinely unverified** until a real Supabase Cloud project exists: whether
Cloud's own project-provisioning default ACLs differ from this local CLI project's (which is
what forced the explicit `GRANT` in §2 above) — the local finding is real and the fix is
sound engineering regardless, but whether Cloud would have needed it at all is not something
this batch could test.

## 4 — TWO REAL, UNPLANNED FINDINGS FROM RUNNING A GENUINELY CLEAN VERIFY

**Finding A — four `make verify` gate scripts hardcoded a stale `dist/` path.**
`check-discovery.mjs`, `check-client-deps.mjs`, `check-js-budget.mjs`, and
`check-hydration.mjs` all read `const DIST = "dist"`. Correct before Batch 1; wrong since —
`@astrojs/vercel`'s adapter moves Astro's real static output to `dist/client/**` (server
assets go to `dist/server/**`). Confirmed directly: `make clean && npm run build` then
`find dist -maxdepth 1` shows only `dist/client`, no flat HTML anywhere. `make verify` failed
at its discovery stage on this batch's own first attempt (`missing dist/articles`). Fixed by
changing the constant to `dist/client` in all four scripts. This is squarely inside Batch 1's
own declared scope (the adapter switch), not something Batch 2 changed the shape of — named
explicitly because Batch 1's own SOW-1 claimed a twice-certified, zero-`✗` `make verify`
pass including the discovery stage, which a genuinely fresh build in this session could not
reproduce until fixed. **Flagged for Master**: worth understanding whether Batch 1's own
certification ran against a stale `dist/` left over from before the adapter was installed,
since every fresh-build attempt in this session's own testing produced only `dist/client`.

**Finding B — ESLint picked up a Supabase CLI runtime artifact.** `supabase start` generates
`supabase/.temp/start-secrets/.../main/index.ts`, a minified, machine-generated bootstrap
file. Already correctly gitignored by `supabase init`'s own generated `supabase/.gitignore`,
but this repo's `eslint.config.mjs` uses an explicit `ignores` array that does not defer to
`.gitignore` — `make lint` failed with 205 errors, all inside that one file. Added
`supabase/.temp/**` and `supabase/.branches/**` to ESLint's ignores. Not an artifact of this
session alone — any future contributor who runs the Supabase CLI locally would hit the same
break; recorded so it doesn't get rediscovered as a mystery.

## 5 — WHAT REMAINS OPEN

**restaufwand**, named precisely rather than glossed: a real Supabase Cloud project is still
unprovisioned (operator checkpoint, unchanged from Batch 1) — the RLS-grant finding in §2 is
real and its fix is sound regardless of environment, but whether Cloud's own default
provisioning would have needed it at all is genuinely untested. Batch 3 (RULING-202 §6 item
3: the `AuthProvider`/`useAuth` and `/school` renames, then GitHub/Google OAuth + Resend) is
not started, correctly out of this SOW's scope.

**Findings for Master's review, named explicitly, none silently absorbed:**
- §2's RLS-grant finding — a real judgment call on whether explicit `GRANT`s to
  `service_role` should be this stream's standing pattern for every future table, flagged for
  sanity-check.
- §4 Finding A — the `dist/` → `dist/client` gate-script fix, and the open question of
  whether Batch 1's own certification ran clean against stale state.
- §4 Finding B — the `eslint.config.mjs` ignore addition, a small but real gap any local
  Supabase CLI use would have hit.
- **Pre-existing, out-of-scope, correctly left alone (circle of control):** the same `npm
  audit` advisories Batch 1 already recorded (`astro@<=7.0.9`, `brace-expansion`,
  `dompurify`, `mermaid`) — confirmed `@supabase/supabase-js` introduces zero new advisories
  of its own (`grep supabase` against `npm audit --json`'s vulnerabilities object returns no
  matches; total count unchanged at 11).

## 6 — CHANNEL AUDIT

All decisions, the two real unplanned findings, and the RLS-design judgment call this session
made are filed in this SOW chain, not left in chat prose. No ruling-request is open from this
rev — the findings above are flagged for Master's *awareness and optional ruling*, not framed
as a blocking fence; nothing in Batch 3's own scope depends on either being resolved first.

— school-backend stream, profrod-site, 2026-08-18
