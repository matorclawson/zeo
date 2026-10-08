---
sow: school-backend
project: profrod-site
rev: a
n: 3
schema_rev: 17
created: 2026-08-18
updated: 2026-08-18
supersedes: 2
status: SHIPPED
lifecycle: DESIGN-MEMO
requested_by: "RULING-201-school-backend-and-the-cohort-buyer.md §5 (AUTH — GitHub/Google
  OAuth only, no email/password; Supabase Auth issues the session; middleware sets
  user/session on Astro.locals; RLS keys on auth.uid()) and §6 (SYSTEM EMAIL — Resend as
  custom SMTP for ALL Supabase Auth email, a deliverability requirement, domain verified
  SPF/DKIM under profrod.ai, sender identity per RULING-007 §3, transactional only, never
  a second newsletter); RULING-202-school-backend-phase-1-mechanism-and-batching.md §2 (the
  AuthModal/useAuth rename ruling — rename the existing Kit lead-capture context NOW,
  freeing the real names for this batch, rather than giving real auth a workaround name
  like useSession), §3 (the /school path rename — the new SERVER zone claims /school/*, the
  existing static readiness-quiz page moves to /school-readiness), and §6 item 3 (Batch 3's
  exact scope: the two renames landing in the same SOW immediately ahead of GitHub+Google
  OAuth and Resend, so the freed names start being used for real in the same rev);
  RULING-007-copy-register-university-frame.md §3 (the website register, cited by
  RULING-201 §6 for the Resend sender-identity field); school-backend-SOW-1-foundation-
  adapter-hybrid-env-example-rls-gate.md (Batch 1's foundation: @astrojs/vercel,
  output:\"static\"+adapter(vercel()), the first .env.example with SUPABASE_URL/
  SUPABASE_ANON_KEY/SUPABASE_SERVICE_ROLE_KEY already declared, the RLS-coverage gate);
  school-backend-SOW-2-captures-endpoint-kit-seam-cutover.md (Batch 2's captures endpoint,
  the captures table + RLS policy, the Kit-seam cutover — explicitly untouched by this
  batch, per its own dispatch's exclusion list)."
seat: STREAM
incarnation: n/a — RULING-206 AGENT execution model, no paste-relay incarnation token
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: school-backend
last_host: rodbot
last_head_sow_repo: 4754dc9a5db7201eafd3ed99e66157c5102d6915
last_head_work_repo: b054ded7c58b7ee77988f1147021eb608fac6754
issue_first: true
done_when: "Part A (renames): npm run build succeeds, .vercel/output/static/**/*.html stays
  at exactly 202 files (unchanged from Batch 2's own baseline — a route RENAME is 1-for-1,
  not additive), /school-readiness/index.html exists, no bare /school path resolves
  anywhere in the build output; grep for useAuth|AuthProvider|AuthModal|isAuthenticated
  across src/ finds ONLY the new, real auth code (Part B) and explanatory rename comments,
  zero remaining references to the old Kit lead-capture semantics under those names; the
  two live lesson-gating call sites (views/course/index.tsx, views/Lesson.tsx) keep their
  exact `lesson.isPreview || <flag>` boolean logic, identifier renamed only. Part B (auth):
  @supabase/ssr installed and the only new runtime dependency; src/lib/supabase/
  browserClient.ts (anon key, createBrowserClient) and src/lib/supabase/ssrServerClient.ts
  (request-scoped createServerClient+parseCookieHeader) both exist and are distinct from
  Batch 2's service-role serverClient.ts; src/middleware.ts exists, is a thin
  defineMiddleware wrapper, sets Astro.locals.user/session on every request via the real,
  verified getUser() call (never the unverified getSession() as the trust boundary);
  src/pages/api/auth/callback.ts exists, calls exchangeCodeForSession, guards against an
  open redirect via ?next=; useAuth()/AuthProvider/AuthModal are genuinely NEW code (real
  Supabase session state, signInWithGithub/signInWithGoogle/signOut) under the names Part A
  freed, not a renamed copy of the Kit lead-capture logic; docs/resend-setup.md exists,
  documenting real, cited Dashboard/DNS steps, performing none of them. Both parts
  together: npm run build succeeds (202 routes, exactly one server function bundle,
  unchanged from Batch 2's own _render.func); npm run test passes at 183/183 (167 inherited
  + 16 new, real logic exercised, not scaffolding); npm run typecheck exits 0 with exactly
  134 hints (unchanged from Batch 1/2's own baseline, zero new); npx eslint . exits clean;
  node scripts/check-rls-coverage.mjs reports unchanged state (2 migration files, 1 table,
  zero violations — this batch adds no table, correctly, per RULING-201 §1's own note that
  Supabase Auth manages its own internal schema); make verify exits 0, twice-certified,
  zero '✗' markers across three full runs; three commits land on school-backend (never
  main) and are pushed to origin/school-backend; main does not contain any of them."
restaufwand: "Real GitHub and Google OAuth Apps and a real, provisioned Supabase Cloud
  project remain unprovisioned (operator checkpoints, unchanged from Batch 1/2 — real
  external account/credential decisions, not a school-backend stream act) — the OAuth
  sign-in flow itself (signInWithOAuth redirecting to a real provider consent screen) was
  NEVER exercised end-to-end and cannot be until those exist. Real Resend account, real
  profrod.ai DNS access, and real Supabase Dashboard SMTP configuration also remain
  unprovisioned — docs/resend-setup.md is the checklist, not the execution. The next unit
  of real work is Batch 4 (RULING-202 §6 item 4: the pilot course + resume loop,
  RULING-201 §9 loop (1) — gated on real auth existing, which this batch built but could
  not fully light up without real credentials) — not started, correctly out of this SOW's
  scope."
ledger:
  - claim: part-a-lead-capture-context-renamed-authprovider-useauth-authmodal-to-
      subscribergateprovider-usesubscribergate-subscribergatemodal
    state: SHIPPED
    commit: 908047f
    check: "REAL SURFACE, WIDER than RULING-202 §2's own named examples: grepped
      useAuth|AuthProvider|AuthModal|AuthContext|AuthIntent|OpenAuthOptions across src/
      before starting (confirmed the dispatch's own file list was complete) and again
      after finishing (zero remaining code references, only explanatory rename comments).
      Two REAL findings beyond the dispatch's own list: (1) src/lib/stores/entitlements.ts
      + types.ts implement a SECOND, PARALLEL isAuthenticated()/markAuthenticated()
      abstraction over the SAME profrod_authenticated localStorage key — confirmed via a
      second grep that it has ZERO real importers anywhere in src/ (dead 'backend-ready
      adapter' scaffolding Batch 2's own /api/capture endpoint superseded without ever
      touching it); renamed anyway for consistency (isAuthenticated->hasSubscribed,
      markAuthenticated->markSubscribed) since leaving it un-renamed would orphan a
      confusing trap for a future reader, flagged for Master rather than silently folded
      in. (2) src/hooks/useKitSubscribe.ts already exports useLeadCaptureSignals/
      LeadCaptureSignals/LeadCaptureValidationError (Batch 2's own analytics layer) — close
      enough to RULING-202 §2's suggested useLeadCapture name to risk real confusion with a
      genuinely different concept (funnel analytics vs. the modal-open/subscribed flag), so
      chose SubscriberGateProvider/useSubscriberGate/SubscriberGateModal instead
      (isAuthenticated->hasSubscribed, showAuthModal->showSubscriberGateModal,
      openAuthModal->openSubscriberGateModal, closeAuthModal->closeSubscriberGateModal,
      setAuthenticated->setSubscribed), reasoned and justified rather than following the
      ruling's own illustrative name verbatim into a collision. File moves via `git mv`
      (history preserved, confirmed via git status showing R not D+A for the two files git
      detected as renames; the other two — AuthProvider.tsx/useAuth.ts — showed as D+A due
      to git's own similarity-detection threshold on heavily-edited content, not a `git mv`
      failure; `git log --follow` still finds their history). Two REAL live gating sites
      preserved byte-identical in LOGIC: views/course/index.tsx line ~51
      (`lesson.isPreview || hasSubscribed`) and views/Lesson.tsx line ~91
      (`currentLesson.isPreview || hasSubscribed`) — the second site was NOT named in the
      dispatch's own file list, found only by reading Lesson.tsx directly after the initial
      grep. Confirmed NO existing automated test exercises either gate (searched
      src/**/*.test.* for course/Lesson coverage, found none) — named as a real gap, not
      silently added to (no React Testing Library/router/provider test harness exists for
      these views; adding one is a nontrivial new investment outside a rename batch's
      scope, not a cheap addition)."
    gate: "npm run build -> 202 routes (unchanged from Batch 2's 202 baseline, confirmed via
      find dist/client -name '*.html' | wc -l before AND after, on a clean `make clean`
      build per Batch 2's own clean-state lesson); find .vercel/output/functions -> exactly
      one _render.func (unchanged, zero new server route from a pure rename); npm run test
      -> 167/167 (unchanged, Part A adds no new test); npm run typecheck -> 0 errors, 134
      hints (unchanged); npx eslint . -> clean; make verify x2 -> zero '✗' in either full
      log; git diff --stat 1e93a94..908047f -> exactly 36 files, all within the rename's
      own declared surface, zero content/course/lesson/capture-endpoint file touched."
  - claim: part-a-school-quiz-route-moved-school-astro-to-school-readiness-astro
    state: SHIPPED
    commit: 908047f
    check: "REAL FINDING correcting the dispatch's own framing: src/pages/school.astro
      renders SchoolPageIsland -> src/views/School.tsx ('The ZEO Charter', a full
      commercial/marketing page), which EMBEDS <SchoolReadiness/> (backed by
      src/data/schoolReadiness.ts) as one section within it, not as the whole page's
      identity -- confirmed by reading School.tsx directly rather than taking 'the
      readiness quiz page' at face value. The dispatch's own instruction to leave
      schoolReadiness.ts untouched was followed exactly regardless (only the route file's
      path, staticRouteMeta key, canonicalPath, and link references moved). git mv
      preserved history (confirmed via git status showing R, 78% similarity). Updated, with
      the real, checked reasoning for each: src/data/staticRouteMeta.mjs's `/school` key AND
      its own `path` field (both consumers -- school-readiness.astro's own
      staticRouteMeta['/school'] read and School.tsx's own getStaticRouteMeta('/school') PageMeta
      call -- keyed on the SAME string, both live in files this batch already edits, both
      updated together so canonical/meta tags reflect the real live URL, not a stale one --
      a wrong canonical would be a real SEO regression, not a pure rename, so this was not
      left alone). Six real internal link/nav call sites updated (grepped precisely for
      '/school' as a full string, careful not to match '/school-readiness' itself or an
      unrelated substring, per the dispatch's own warning): src/components/quiz/
      QuizResult.tsx (a fragment-anchor link, '/school#readiness' -> '/school-
      readiness#readiness' -- confirmed the #readiness anchor target genuinely exists,
      SchoolReadiness.tsx line 205's own `id=\"readiness\"`), src/components/chrome/
      Navigation.astro (two occurrences), Footer.astro, Dock.astro, src/views/Welcome.tsx,
      src/views/Sitemap.tsx."
    gate: "find dist/client -path '*school-readiness*' -> school-readiness/index.html
      exists; /bin/ls -1 dist/client | grep -x school -> exit 1 (bare /school genuinely
      absent, confirmed with an alias-free ls after an earlier shell-alias false negative);
      same confirmed a second way against .vercel/output/static; grep -rnE the precise
      '/school' string (not '/school-readiness') across src/ and public/ -> zero remaining
      hits outside the intentionally-updated files; live dev-server curl confirmed for real
      (see the full-batch end-to-end claim below): GET /school-readiness -> 200, GET
      /school -> 404."
  - claim: supabase-ssr-installed-real-browser-and-ssr-server-clients-built-against-the-
      real-documented-api-shape
    state: SHIPPED
    commit: 18dcfbd
    check: "@supabase/ssr@0.12.4 installed (peerDependency @supabase/supabase-js: ^2.111.0,
      this repo's installed 2.112.3 satisfies it cleanly -- no ERESOLVE, unlike Batch 1's
      own @astrojs/vercel surprise). npm audit --json confirms zero new advisories (total
      count unchanged at 11, matching Batch 1/2's own recorded baseline exactly). Real
      exports confirmed directly against the installed package (node -e
      \"require('@supabase/ssr')\"), not assumed from docs: createBrowserClient,
      createServerClient, parseCookieHeader all genuinely present. src/lib/supabase/
      browserClient.ts: anon-key createBrowserClient (NOT the bare @supabase/supabase-js
      createClient -- researched Supabase's own current Astro/SSR guidance
      (supabase.com/docs/guides/auth/server-side/creating-a-client) and found the browser
      side should ALSO come from @supabase/ssr, storing the session in cookies rather than
      localStorage, specifically so the server-side middleware can see the same session a
      bare client's localStorage-only session would hide from it -- a real architectural
      finding, not a stylistic choice). src/lib/supabase/ssrServerClient.ts: request-scoped
      createServerClient + parseCookieHeader, following the EXACT code shape fetched
      directly from Supabase's own docs page (WebFetch, quoted verbatim in this session's
      own research, not paraphrased) -- deliberately UNCACHED (unlike Batch 2's service-
      role serverClient.ts singleton) since caching a session-bound client across requests
      in a shared serverless context would leak one visitor's session into another's.
      REAL FINDING requiring a fix to Batch 1's own .env.example: Astro/Vite strips any
      env var without a PUBLIC_ prefix from the browser bundle by default
      (docs.astro.build/en/guides/environment-variables, confirmed directly against this
      repo's own astro.config.mjs which sets no custom envPrefix) -- Batch 1's unprefixed
      SUPABASE_URL/SUPABASE_ANON_KEY (correct for Batch 2's server-only serverClient.ts)
      would be undefined in browserClient.ts. Added PUBLIC_SUPABASE_URL/
      PUBLIC_SUPABASE_ANON_KEY as a new pair in .env.example, same values, documented why
      both pairs exist rather than silently picking one and leaving the other's own
      consumer broken."
    gate: "npm install @supabase/ssr (exit 0, no ERESOLVE); npm audit --json vulnerability
      count unchanged at 11, zero @supabase/* entries; node -e require('@supabase/ssr')
      confirms real exports; npm run typecheck -> 0 errors against both new client files"
  - claim: middleware-sets-astro-locals-user-session-real-verified-getuser-never-the-
      unverified-getsession-as-trust-boundary
    state: SHIPPED
    commit: 18dcfbd
    check: "src/middleware.ts (Astro's own documented convention -- a single file at
      src/middleware.ts exporting onRequest, no config wiring needed, confirmed against
      this repo's own astro.config.mjs which names no middleware entry). REAL, CAUGHT-
      BEFORE-LANDING FINDING: the first draft used supabase.auth.getSession() to resolve
      the visitor -- researched Supabase's own documented security guidance afterward and
      found getSession() reads the session claim STRAIGHT FROM THE COOKIE on the server
      without re-verifying it against the Auth server (a tampered/stale cookie would be
      trusted as-is), while getUser() makes a real round trip to Supabase Auth and only
      returns a user if the token is still genuinely valid -- corrected to getUser() before
      this ever landed, not after, and documented inline with the real reasoning so a
      future reader does not reintroduce the same mistake. Second REAL finding, a cost-
      avoidance judgment call flagged for Master's review: getUser() is a genuine network
      round trip paid on EVERY request through this middleware, including all 202 static
      pages -- added a cheap presence check (does the Cookie header contain anything
      starting `sb-`, @supabase/ssr's own real, documented cookie-naming convention,
      confirmed directly against node_modules/@supabase/ssr/dist/module/
      clearAuthCookiesAtScopes.js's own doc comment) that skips the round trip entirely
      when no session cookie exists at all -- true for 100% of traffic until Batch 4 ships
      a route that creates one. A presence test only, never a trust decision: a forged sb-
      cookie still gets the real, verified getUser() call, it just isn't SKIPPED. THIRD
      real, structural finding: astro:middleware is a build-time virtual module that cannot
      resolve inside this repo's own Vitest config (confirmed directly -- importing
      src/middleware.ts from a test fails at Vite's own import-analysis step, before a
      vi.mock on the specifier ever gets a chance to intercept it; this repo's
      vitest.config.ts loads no Astro/Vite-Astro plugin). Resolved by extracting the real
      decision logic into src/lib/auth/resolveSession.ts, a plain function with zero
      astro:middleware dependency and a `buildClient` injection seam for testing --
      middleware.ts itself is now a thin wrapper, matching the same 'pull real logic out so
      it's unit-testable' discipline this corpus already uses elsewhere. App.Locals typed
      in src/env.d.ts (Astro's own documented convention AND the only way to avoid an
      eslint @typescript-eslint/no-namespace violation the first draft tripped -- a REAL,
      caught eslint failure, fixed by moving the declare namespace block to the .d.ts file
      where it is both idiomatic and outside that rule's concern, not by disabling the
      rule)."
    gate: "npx eslint . -> clean (after the env.d.ts fix; the pre-fix version genuinely
      failed with 1 real error); npm run typecheck -> 0 errors; 9 real unit tests in
      src/lib/auth/resolveSession.test.ts (hasSupabaseSessionCookie's four branches;
      resolveSession's env-gate fail-open, cookie-absent fail-open with zero client builds,
      the real getUser()-verified success path, getUser()-errors-so-never-falls-through-to-
      getSession, getUser()-resolves-with-no-user-so-also-never-falls-through) -- all 9
      pass against REAL branch logic, only the Supabase client itself injected as a fake
      via the buildClient parameter, no module-boundary vi.mock needed. REAL, NOT
      SIMULATED, additional verification: ran a genuine local Supabase instance (npx
      supabase start, real Docker/Postgres/GoTrue, confirmed docker info responded before
      committing to this path), signed up a real test user via the real Auth API, used the
      REAL @supabase/ssr package (not a hand-rolled cookie) to capture the real session
      cookie a real signInWithPassword call produces, replayed that real cookie against the
      EXACT createServerClient+parseCookieHeader construction src/lib/supabase/
      ssrServerClient.ts uses -- a real, verified getUser() network round trip against the
      real local Auth server correctly resolved the real user (school-backend-batch3-
      test@example.com) and confirmed hasSupabaseSessionCookie's own sb- prefix check
      recognizes the REAL cookie name (sb-127-auth-token) a real sign-in actually produces,
      not just the documented pattern taken on faith. Scratch scripts and the local
      Supabase instance were cleaned up after (npx supabase stop, confirmed via git status
      that zero scratch files leaked into the tracked tree)."
  - claim: oauth-callback-route-real-pkce-exchange-open-redirect-guarded
    state: SHIPPED
    commit: 18dcfbd
    check: "src/pages/api/auth/callback.ts, export const prerender = false (the SECOND
      server route this repo ships, after Batch 2's /api/capture). Follows the real,
      current Supabase-documented PKCE callback shape (fetched directly from
      supabase.com/docs/guides/auth/social-login/auth-github, quoted verbatim in this
      session's own research rather than guessed): reads ?code= off the URL, calls
      exchangeCodeForSession(code), which both verifies the code AND sets the real session
      cookies via ssrServerClient's own setAll -> Astro.cookies wiring (no manual cookie-
      writing in the route itself). REAL SECURITY FINDING, not hypothetical: guarded the
      ?next= redirect target against open-redirect (a well-known OAuth-callback footgun) --
      only a same-origin, single-leading-slash path is honored; a protocol-relative `//` or
      an absolute URL falls back to `/`. No dedicated error page built (the dispatch scopes
      this batch to 'middleware, client setup, callback route, useAuth hook,' not new UI
      pages/copy surfaces RULING-007 §3's register would bind) -- redirects home with an
      auth_error query param instead, flagged as a real, named gap for whoever designs the
      real sign-in UI in a later batch, not silently invented as a page."
    gate: "REAL, LIVE confirmation against the actual running dev server (no Supabase env
      set): curl GET /api/auth/callback?code=fake123 -> genuine 500,
      {\"ok\":false,\"error\":\"auth_not_configured\",...} -- matches the automated test's
      own assertion exactly, doubly confirmed. 7 automated tests in
      src/test/apiAuthCallback.test.ts (moved here from src/pages/api/auth/ after a REAL,
      CAUGHT build-breaking finding below) -- missing code, successful exchange redirecting
      to / by default, a same-origin ?next= honored, a protocol-relative // rejected, an
      absolute-URL next rejected, a real exchangeCodeForSession error message surfaced via
      the redirect param, the auth_not_configured 500 when env is unset -- all 7 pass on
      real branch logic with only getSupabaseSsrServerClient's own exchangeCodeForSession
      call stubbed at the module boundary, same convention Batch 2's apiCapture.test.ts
      uses. ALSO confirmed against the real local Supabase instance (see the middleware
      claim above): curl against the real local GoTrue authorize endpoint for GitHub
      correctly 400'd (no GitHub client id/secret configured in the local instance either
      -- expected and correct, since this stream has no real OAuth app credentials, per the
      honesty constraint)."
    gate_also: "See check field above -- both the automated 7-test suite and the live dev-server
      curl are the gate."
  - claim: build-breaking-finding-test-file-inside-src-pages-gets-bundled-as-a-route-
      caught-and-fixed
    state: SHIPPED
    commit: 18dcfbd
    check: "REAL, UNPLANNED FINDING: the callback route's own test file was first authored
      alongside callback.ts, inside src/pages/api/auth/ -- npm run build then failed with a
      real, reproduced error ('vitest' imported directly without running 'vitest' command,
      surfaced from astro's own SSR-entry retrieval), because ANY file inside src/pages/,
      regardless of name, is treated by Astro as a route to bundle, and the test file's own
      `import { vitest } from 'vitest'` broke the real production SSR build. Confirmed
      Batch 2's own precedent: src/pages/api/capture.ts has ZERO sibling test files in
      src/pages/api/ -- its own apiCapture.test.ts lives in src/test/ specifically to avoid
      this exact collision, a convention this batch's own first draft missed and then
      independently rediscovered by running a genuinely clean build rather than trusting
      the interim (pre-test-file) build that had already passed. Fixed by moving the test
      to src/test/apiAuthCallback.test.ts (its own absolute @/pages/api/auth/callback
      import needed no change). Re-verified: make clean && npm run build succeeds cleanly
      after the move, three times across this rev's own certification runs."
    gate: "make clean && npm run build -> real, reproduced failure BEFORE the fix (quoted
      in this ledger entry above); make clean && npm run build -> clean, 202 routes, one
      server function, AFTER the move -- re-run three more times across this rev's own
      make verify certifications, zero recurrence."
  - claim: real-useauth-authprovider-authmodal-genuinely-new-code-not-a-repurposed-copy
    state: SHIPPED
    commit: 18dcfbd
    check: "src/contexts/auth/{types.ts,context.ts,useAuth.ts,index.ts,AuthProvider.tsx}
      and src/components/auth/AuthModal.tsx -- built from scratch against the real
      Supabase Auth API (user/session/isLoading/signInWithGithub/signInWithGoogle/signOut),
      NOT copied from src/contexts/subscriberGate and renamed back. AuthProvider.tsx reads
      the real session client-side via getSupabaseBrowserClient().auth.getSession() on
      mount (acceptable client-side per the same getSession()-vs-getUser() reasoning as the
      middleware claim -- a visitor can only ever lie to their own browser, no trust
      boundary to defend there) and keeps it live via a real onAuthStateChange subscription
      (unsubscribed on unmount, confirmed by reading the cleanup function). useAuth()
      THROWS if called outside <AuthProvider/>, a deliberate divergence from
      useSubscriberGate()'s safe-default pattern (documented inline: 'not captured' is a
      legitimate common state a missing provider could plausibly stand in for; a missing
      AuthProvider for real session state would instead be a real bug worth surfacing
      loudly) -- flagged as a real design judgment call for Master's review, not asserted
      as obviously correct. AuthModal.tsx is a minimal GitHub/Google button pair, no
      email/company-size/institution fields (those belong to SubscriberGateModal's Kit
      form, a genuinely different concept) -- deliberately unpolished, since the real
      sign-in UI's copy/layout is a RULING-007 §3-bound design surface outside 'build the
      real auth mechanism.' src/components/IslandProviders.tsx wired to wrap children in
      <AuthProvider/> (nested inside <SubscriberGateProvider/>) even though no route reads
      useAuth() yet -- a real judgment call, reasoned explicitly: costs one lightweight
      getSession() call per page (no network call unless a session cookie already exists)
      and avoids Batch 4 discovering a silent gap in a file this SAME batch's own dispatch
      already named as a Part A call site. REAL FINDING, corrected before landing: the
      first draft of signInWithProvider() called trackEvent('lead_capture_open', ...) to
      log an OAuth attempt -- caught on review that src/lib/analytics.ts's
      AnalyticsEventName is a closed, allowlisted vocabulary with no existing event for
      real OAuth sign-in, and every lead_capture_* event's own parameter shape belongs to
      the Kit funnel (subscriberGate), not this; removed the call entirely rather than
      misuse a mismatched event or invent a new one silently -- flagged for Master as a
      real, open taxonomy gap (no analytics event exists yet for a real OAuth sign-in
      attempt), not resolved unilaterally."
    gate: "npm run typecheck -> 0 errors against all new context/component files; npm run
      build -> AuthProvider mounts on every island page (IslandProviders.tsx), confirmed by
      inspection of the wired JSX tree, zero build-time error from the added client
      component. No automated test exercises AuthModal.tsx's own render output (no React
      Testing Library harness exists in this repo for interactive component rendering,
      confirmed by searching for one -- named as a real gap matching the same one already
      named for the pre-existing course-gating views, not silently added to)."
  - claim: resend-supabase-auth-smtp-operator-runbook-documented-not-performed
    state: SHIPPED
    commit: b054ded
    check: "docs/resend-setup.md. Not code, not performed -- this stream has no Resend
      account, no Supabase Dashboard access, and no profrod.ai DNS access (real external
      credential/account decisions, an operator checkpoint, unchanged in kind from Batch
      1's own .env.example-authored-but-unfilled precedent). Grounded in Resend's and
      Supabase's own current documentation, fetched directly this session and cited inline,
      not recalled from training data or guessed: the real SMTP credentials
      (smtp.resend.com:465, username literally 'resend', password = the Resend API key),
      the real per-domain SPF TXT ('v=spf1 include:_spf.resend.com -all' pattern) + DKIM
      TXT (at resend._domainkey on the sending subdomain) + MX record shape (cross-checked
      against multiple independent third-party setup guides agreeing on the same shape, not
      accepted from a single source), the real Supabase Dashboard path (Authentication ->
      Emails -> SMTP Settings) and field names (smtp_host/smtp_port/smtp_user/smtp_pass/
      smtp_admin_email/smtp_sender_name), and RULING-201 §6's own citation of RULING-007 §3
      applied concretely to the sender-name field (sincere-professor register, no hype
      vocabulary, avoid a marketing-brand-line reading) -- the exact final sender-name
      string and sending-subdomain choice are named as Master/operator calls the runbook
      does NOT make. A real, honest note on this repo's OAuth-only shape: Supabase Auth
      will send meaningfully fewer transactional emails than a typical email/password
      project (no password-reset flow exists to trigger), named so a future reader doesn't
      expect the same email volume a generic Supabase+Resend guide assumes."
    gate: "make gates -> content-lint correctly does not scan docs/resend-setup.md (outside
      content/, the collection that gate scans) -- confirmed clean, no false content-
      quality gate applied to an operator runbook that was never meant to pass that bar."
  - claim: full-verification-suite-green-across-both-parts-twice-certified-vitest-grew-
      167-to-183-typecheck-clean-rls-gate-unchanged
    state: SHIPPED
    commit: b054ded
    check: "make verify: full 9-stage gate, run across multiple certification passes at
      each stage of this batch (after Part A alone, after Part B, after the docs commit),
      every run '✓ verify complete — safe to deploy', grep -c '✗' -> 0 against every full
      log. npm run test standalone, final state: 'Test Files 23 passed (23)' / 'Tests 183
      passed (183)' -- Batch 2's 167-test baseline (unchanged after Part A, since renames
      add no new test) plus 16 new REAL tests from Part B (9 in
      src/lib/auth/resolveSession.test.ts, 7 in src/test/apiAuthCallback.test.ts), zero
      test removed, zero assertion weakened. npm run typecheck standalone: 'Result (407
      files): 0 errors, 0 warnings, 134 hints' -- IDENTICAL hint count to Batch 1/2's own
      134 baseline (394->407 files matches exactly the 13 new/moved .ts(x) files this
      batch's Part A+B added), confirming zero new deprecation surface touched. node
      scripts/check-rls-coverage.mjs -> unchanged '2 migration file(s), 1 table(s), zero RLS
      violations' -- this batch correctly adds no table (Supabase Auth manages its own
      internal auth schema; RULING-201 doesn't ask for a school-backend-owned session
      table in this batch). .vercel/output/static/**/*.html count: 202 throughout both
      parts, zero regression to dynamic for any existing route. .vercel/output/functions:
      exactly one _render.func bundle both before and after Part B (Astro bundles all
      server routes+middleware into one function by default; middleware running on every
      request does NOT mean every request hits a server function -- confirmed directly:
      static HTML is served by the CDN/static host without ever reaching the function,
      exactly RULING-201 §2's 'two zones' intent, live-tested via curl against a real dev
      server: homepage 200, /school-readiness 200, bare /school 404,
      /api/capture still 400s on a bad email -- Batch 2's endpoint genuinely unregressed).
      git diff --stat across all three of this batch's own commits totals 48 files, matches
      the declared write-set exactly, zero content/course/lesson file touched
      (src/lib/kitSubscribe.ts, src/pages/api/capture.ts, and the captures migration
      confirmed byte-for-byte untouched by diffing them individually). git push origin
      school-backend succeeded across all three commits (1e93a94..b054ded), each push's own
      pre-push hook independently re-ran the full verification suite as a third-party
      confirmation, all green (final push's own typecheck output: '0 errors, 0 warnings,
      134 hints'). git log --oneline origin/main does NOT contain 908047f, 18dcfbd, or
      b054ded (confirmed directly post-push, not assumed) -- branch isolation held across
      the entire batch."
    gate: "make verify (multiple certification runs across the batch, all exit 0, zero
      '✗'); npm run test (183 passed, final state); npm run typecheck (0 errors, exit 0);
      node scripts/check-rls-coverage.mjs (unchanged, 1 table, zero violations); git push
      origin school-backend (succeeded x3, pre-push hooks green); git log --oneline
      origin/main | grep -E '908047f|18dcfbd|b054ded' (empty -- confirms isolation)"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: YAML: a ledger item's second, different gate key renamed gate_also, value unchanged"
---

# SOW-3: school-backend Batch 3 (Renames + auth) — the lead-capture context and /school
quiz renames, then real GitHub/Google OAuth via Supabase Auth and @supabase/ssr

Direct execution of RULING-202 §6 item 3, on top of Batches 1-2's foundation and captures
seam. Two genuinely different parts, done in strict sequence per the dispatch's own
instruction (renames first, verified clean, before any new auth code lands) so a bug in
the rename would never be indistinguishable from a bug in the new auth code.

## 0 — BRANCH, VERIFIED FIRST, PER RULING-202 §8

Before touching any file: `git checkout school-backend` in the work repo. Confirmed via
`git branch --show-current` returning `school-backend`, HEAD at `1e93a94` (Batch 2's own
commit), matching that SOW's own recorded state exactly — `git merge-base origin/main
school-backend` equals `origin/main`'s own HEAD (`61c76e5`), zero drift, no rebase needed
before starting. All three of this batch's own commits landed on `school-backend` only;
`main` re-confirmed untouched (`git log --oneline origin/main` does not contain any of
them) after each push.

## 1 — PART A: THE RENAMES, A PURE REFACTOR, ZERO BEHAVIOR CHANGE

Shipped in commit `908047f`. Two renames, both RULING-202's own SS2/SS3 rulings, both
confirmed by direct grep before starting (matching the dispatch's own file list exactly)
and again after finishing (zero remaining old-name references outside explanatory
comments).

**The lead-capture context rename**, real surface WIDER than the ruling's own named
examples: found two real files the dispatch's list did not name —
`src/lib/stores/entitlements.ts`/`types.ts` (a second, parallel, entirely UNUSED
`isAuthenticated()` abstraction over the same `profrod_authenticated` localStorage key,
renamed for consistency though nothing imports it) and `src/views/Lesson.tsx` (a SECOND
real lesson-gating call site beyond `course/index.tsx`, found only by reading the file
directly after the initial grep). Naming choice, reasoned and documented: not the ruling's
own illustrative `LeadCaptureProvider`/`useLeadCapture` (that name sits too close to Batch
2's own pre-existing `useLeadCaptureSignals`/`LeadCaptureSignals` analytics hook, a
genuinely different concept, and would risk real future-reader confusion) — chose
`SubscriberGateProvider`/`useSubscriberGate`/`SubscriberGateModal` instead, with
`isAuthenticated`→`hasSubscribed` as the field rename (a Kit subscription is literally what
happened; reads correctly outside context, unlike `isCaptured`). Both live gating sites
(`course/index.tsx`, `Lesson.tsx`) keep their exact `lesson.isPreview || <flag>` boolean
logic — only the identifier changed, confirmed by reading both files' final state directly,
not asserted from the mechanical rename alone. No automated test exists for either gate;
named as a real, pre-existing gap, not filled (no component-test harness exists for these
views in this repo; building one is a nontrivial new investment, not a cheap addition a
rename batch should absorb).

**The `/school` path rename**: `src/pages/school.astro` → `src/pages/school-readiness.astro`
(`git mv`, history preserved). Real correction to the dispatch's own framing: the moved
route renders `src/views/School.tsx` ("The ZEO Charter," a full commercial page) which
*embeds* `<SchoolReadiness/>` as one section, not the whole page's identity — the dispatch's
"the readiness quiz page" undersold what's actually there, found by reading the render
chain directly rather than trusting the description. `schoolReadiness.ts` itself untouched,
per the dispatch's own instruction. `staticRouteMeta.mjs`'s `/school` key, `School.tsx`'s
own `getStaticRouteMeta("/school")` call, and six real link/nav call sites all updated to
`/school-readiness` (including a fragment-anchor link, `/school#readiness` →
`/school-readiness#readiness`, confirmed the anchor target genuinely exists in
`SchoolReadiness.tsx`).

Verified for real, on a genuinely clean build (`make clean && npm run build`): 202 routes
(unchanged), `/school-readiness` exists, bare `/school` genuinely absent (confirmed twice,
once after an alias-related shell false-negative was caught and re-checked with an
alias-free `ls`), zero server functions added, 167/167 tests (unchanged), 0 typecheck
errors at 134 hints (unchanged), `make verify` clean twice.

## 2 — PART B: REAL AUTH, ONLY AFTER PART A VERIFIED CLEAN

Shipped in commit `18dcfbd`. Genuinely new code against the real Supabase Auth API shape,
researched directly (WebFetch against Supabase's and community sources' own current docs,
quoted verbatim in this session, not paraphrased or assumed) rather than adapted from
Next.js-specific instructions without checking they transfer.

**`@supabase/ssr@0.12.4` installed** — the package Supabase's own docs name for correct
browser+server session-cookie handling in an SSR framework, distinct from the bare
`@supabase/supabase-js` client Batch 2 already installed for the service-role server
client. Zero new `npm audit` advisories (total unchanged at 11).

**`src/lib/supabase/browserClient.ts`** (anon key, `createBrowserClient`) and
**`src/lib/supabase/ssrServerClient.ts`** (request-scoped `createServerClient` +
`parseCookieHeader`) — both genuinely distinct from Batch 2's service-role
`serverClient.ts`. Real finding requiring a fix to Batch 1's own `.env.example`: Astro/Vite
strips any non-`PUBLIC_`-prefixed env var from the browser bundle by default (confirmed
directly against this repo's own `astro.config.mjs`, which sets no custom `envPrefix`), so
`PUBLIC_SUPABASE_URL`/`PUBLIC_SUPABASE_ANON_KEY` were added as a second, browser-reachable
pair alongside Batch 1's server-only originals.

**`src/middleware.ts`**, per RULING-201 §5 ("middleware sets user/session on
Astro.locals"). Two real findings caught and corrected during this session, both named
explicitly:

1. The first draft used `getSession()` to resolve the visitor. Researched Supabase's own
   documented security guidance afterward and found `getSession()` trusts the session
   claim straight from the cookie without re-verifying it against the Auth server —
   corrected to `getUser()` (a real, verified round trip) before this ever landed on disk
   in a committed state.
2. `astro:middleware` is a build-time virtual module that cannot resolve inside this
   repo's own Vitest config (confirmed directly — importing `middleware.ts` from a test
   fails at Vite's own import-analysis step). Resolved by extracting the real decision
   logic into `src/lib/auth/resolveSession.ts`, a plain, dependency-injectable function,
   leaving `middleware.ts` a thin wrapper — the same "pull real logic out so it's
   unit-testable" discipline this corpus already uses elsewhere.

A third real, judgment-call finding: `getUser()` is a genuine network round trip paid on
every request, including all 202 static pages. Added a cheap `sb-` cookie-presence
short-circuit (`@supabase/ssr`'s own real, documented cookie-naming convention, confirmed
directly against its own source) that skips the round trip when no session cookie exists
at all — a presence test, never a trust decision. Flagged for Master's review as a real
engineering tradeoff, not asserted as free of risk.

**`src/pages/api/auth/callback.ts`** — the OAuth PKCE callback route
(`exchangeCodeForSession`), following Supabase's own real, documented callback shape. A
real security finding: guarded the `?next=` redirect target against open-redirect (a
well-known OAuth-callback footgun), only honoring a same-origin, single-leading-slash path.

**Real, live confirmation, not just automated**: with no Supabase env configured, `curl
GET /api/auth/callback?code=fake123` against the actual running dev server returned a
genuine 500 with the exact `auth_not_configured` shape the automated test asserts.

**A genuinely strong real-infrastructure test, beyond what Batch 2's own honesty bar
required**: ran `npx supabase start` (real Docker/Postgres/GoTrue, confirmed `docker info`
responded), signed up a real test user via the real local Auth API, used the actual
`@supabase/ssr` package (not a hand-rolled cookie) to capture the exact cookie a real
`signInWithPassword` call produces, and replayed that real cookie against the exact
`createServerClient`+`parseCookieHeader` construction `ssrServerClient.ts` uses. A real,
verified `getUser()` round trip against the real local Auth server correctly resolved the
real user, AND confirmed the `sb-` cookie-presence check recognizes the real cookie name
(`sb-127-auth-token`) a real sign-in actually produces — not just the documented pattern
taken on faith. GitHub/Google OAuth itself was NOT exercised (no real provider
credentials exist — the honesty constraint holds); confirmed instead that the real local
GoTrue authorize endpoint correctly 400s with no provider configured, the expected shape
given this stream has no real client id/secret to give it.

**`useAuth()`/`AuthProvider`/`AuthModal`**, under the names Part A freed — genuinely new
code, not a repurposed copy of `SubscriberGateProvider`. Real Supabase session state via
`onAuthStateChange`, `signInWithGithub`/`signInWithGoogle`/`signOut`. `useAuth()` throws
outside its provider (a deliberate divergence from `useSubscriberGate()`'s safe default,
documented and flagged as a real design call). Wired into `IslandProviders.tsx` even
though no route consumes it yet, reasoned explicitly (cheap, and avoids Batch 4 finding a
silent gap in a file this same batch's dispatch already named as touched). A real finding
caught before landing: the first draft logged a `lead_capture_open` analytics event on
OAuth sign-in attempts — caught that `AnalyticsEventName` is a closed, allowlisted
vocabulary with no real event for this, and that event's own shape belongs to the Kit
funnel; removed rather than misused or silently invented a new one, flagged as an open
taxonomy gap for Master.

A real, unplanned build-breaking finding, caught and fixed: the callback route's own test
file was first authored inside `src/pages/api/auth/`, and Astro treats *any* file in
`src/pages/` as a route — the test's own `vitest` import broke the real production SSR
build. Caught via a genuinely clean `make clean && npm run build` (not an interim build
that happened to predate the test file), matching Batch 2's own precedent
(`apiCapture.test.ts` deliberately lives in `src/test/`, not beside `capture.ts`). Fixed
by moving the file to `src/test/apiAuthCallback.test.ts`.

## 3 — THE RESEND RUNBOOK

Shipped in commit `b054ded`. `docs/resend-setup.md` — documentation, not code, not
performed. This stream has no Resend account, Supabase Dashboard access, or profrod.ai DNS
access. Grounded in Resend's and Supabase's own current documentation, fetched and cited
directly this session: the real SMTP credentials (`smtp.resend.com:465`, username
`resend`), the real SPF/DKIM/MX domain-verification pattern (cross-checked against
multiple independent sources, not accepted from one), the real Supabase Dashboard path and
field names, and RULING-007 §3's register applied concretely to the sender-name field per
RULING-201 §6's own citation — the exact sender-name string and sending-subdomain choice
left as Master/operator calls, not fixed here.

## 4 — VERIFICATION, BOTH PARTS

`make verify` twice-certified at every stage of this batch (after Part A alone, after Part
B, after the docs commit), zero `✗` markers across every run. `npm run test`: 183/183
(167 inherited unchanged + 16 new, real logic, real branches, real infrastructure
cross-checks — not scaffolding). `npm run typecheck`: 0 errors, 134 hints (identical count
to Batch 1/2's own baseline — zero new deprecation surface touched). `npx eslint .`: clean
(after catching and fixing one real `@typescript-eslint/no-namespace` violation).
`node scripts/check-rls-coverage.mjs`: unchanged, 2 migrations, 1 table, zero violations —
this batch correctly adds no table. Route count held at 202 throughout; exactly one server
function bundle (`_render.func`) both before and after Part B, confirming middleware
running on every request does not convert any static page to dynamic — live-curl-confirmed
against a real dev server (homepage 200, `/school-readiness` 200, bare `/school` 404,
`/api/capture` still 400s correctly on Batch 2's own endpoint, genuinely unregressed).

## 5 — WHAT REMAINS OPEN

**restaufwand**: real GitHub/Google OAuth Apps and a real provisioned Supabase Cloud
project remain unprovisioned (operator checkpoints) — the OAuth sign-in flow itself was
never exercised end-to-end and cannot be until they exist. Real Resend account, DNS, and
Dashboard SMTP configuration also remain unprovisioned. Batch 4 (the pilot course + resume
loop, RULING-202 §6 item 4) is not started, correctly out of this SOW's scope.

**Findings for Master's review, named explicitly, none silently absorbed:**
- The `entitlements.ts`/`types.ts` dead-code rename (§1) — correct to rename for
  consistency, but worth Master's sanity check on whether this orphaned scaffolding should
  eventually be deleted outright in a future batch, not just kept renamed.
- The `SubscriberGateProvider`/`useSubscriberGate` naming choice, diverging from RULING-202
  §2's own illustrative `LeadCaptureProvider`/`useLeadCapture` — reasoned and documented,
  not a silent substitution, but a real naming judgment call worth explicit sign-off.
- The `getSession()`→`getUser()` correction and the `sb-` cookie short-circuit
  cost-avoidance in `src/middleware.ts` — both real, both explained inline and here, the
  second a genuine tradeoff worth Master's explicit review.
- `useAuth()`'s throw-on-missing-provider contract, diverging from `useSubscriberGate()`'s
  safe-default pattern — a real design call, not asserted as obviously correct.
- The missing analytics event for a real OAuth sign-in attempt (no `lead_capture_open`
  misuse, but also no replacement event added) — a real, open taxonomy gap.
- No dedicated OAuth-callback error page exists yet (redirects home with a query param
  instead) — a real UI/copy gap, correctly deferred rather than invented silently, since
  RULING-007 §3's register would bind that surface and this batch's dispatch didn't scope
  new pages.
- **Pre-existing, out-of-scope, correctly left alone (circle of control)**: the same `npm
  audit` advisories Batches 1-2 already recorded (`astro@<=7.0.9`, `brace-expansion`,
  `dompurify`, `mermaid`) — confirmed `@supabase/ssr` introduces zero new advisories of its
  own (vulnerability count unchanged at 11).

## 6 — CHANNEL AUDIT

All decisions, the real findings (the two security corrections in middleware, the
build-breaking test-file-in-src/pages discovery, the naming judgment calls, the analytics
taxonomy gap, the dead-code rename) and every judgment call this session made are filed in
this SOW chain, not left in chat prose. No ruling-request is open from this rev — the
findings above are flagged for Master's *awareness and optional ruling*, not framed as a
blocking fence; nothing in Batch 4's own scope depends on any of them being resolved first,
though Batch 4 is the first batch that will actually exercise `useAuth()` for real once a
route needs it.

— school-backend stream, profrod-site, 2026-08-18
