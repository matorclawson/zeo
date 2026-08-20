---
sow: local-dev-resilience
project: profrod-site
rev: d
n: 4
schema_rev: 17
incarnation: 8629cc0a
resume_cost: 1
created: 2026-08-20
updated: 2026-08-20
supersedes: 3
requested_by: "profrodai/RULING-071 (Master, 2026-08-20), citing the operator in-session: 'make dev that is purely local and no supabase, and make prod that is for having a local supabase connection and simulates the exact website as it would be live on server'"
status: SHIPPED
lifecycle: DESIGN-MEMO
issue_first: true
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: matormini-01.local
last_head_sow_repo: a4100d0
last_head_work_repo: f96de94
done_when: "make dev is structurally, provably Supabase-free even with real-looking Supabase credentials present in .env (verified via a network-level check, not a code read), AND a new make target runs a real production build and serves it wired to the local Supabase stack, printing an unambiguous local-only confirmation every run, AND both are documented side by side in make help per RULING-071 §3. Met this rev: (1) make dev's recipe unconditionally unsets PUBLIC_SUPABASE_URL/PUBLIC_SUPABASE_ANON_KEY/SUPABASE_URL/SUPABASE_SERVICE_ROLE_KEY on its own npm run dev invocation, confirmed via Vite's own loadEnv() to give process.env precedence over .env file content; scripts/verify-dev-supabase-isolation.mjs stood up a real request-logging stand-in HTTP host, pointed real-looking credentials at it via a throwaway .env, ran the real make dev, hit a page load and /api/auth/callback, and confirmed the stand-in received ZERO requests (make verify-dev-isolation, exit 0, run twice this rev including after the eslint.config.mjs fix) — a negative-control test also confirmed the stand-in's own logging actually works. (2) make prod-local ships: ensures local Supabase running (tested both branches — already-running, and a genuine cold start with supabase stop run first), builds for real via astro.config.local-ssr.mjs (@astrojs/node standalone adapter, not astro preview — see abweichung), serves on :4322, prints 'POINTED AT LOCAL SUPABASE ONLY: http://127.0.0.1:54321' every run. Faithful-rehearsal proof: curl against /api/auth/callback?code=fake under make prod-local returned HTTP 302 to a real GoTrue PKCE error ('PKCE code verifier not found in storage...') — a genuine round trip to local Supabase Auth — versus the identical route under make dev returning HTTP 500 auth_not_configured, never touching Supabase at all. (3) make help and the Makefile's own top-of-file and section comments list both modes side by side with a one-line distinction each. make verify (all 9 stages, including the untouched real make build/deploy path), make gates, make lint, make typecheck, and make test (296 tests, 36 files) all re-run green after every change in this rev, most recently after the eslint.config.mjs dist-local-ssr/** ignore fix."
restaufwand: "0 items in this stream's own charter — RULING-068, RULING-070, and RULING-071 are all now shipped and independently re-verified. Two small carried notes, neither this stream's scope: (a) @astrojs/node is pinned at 9.4.4 (peer-compatible with this repo's astro@5.7.14) rather than the patched 9.5.4 (needs astro@^5.17.3+) — 9.4.4 carries several moderate-severity advisories (SSRF/DoS-shaped) that matter for a public-facing server and do not apply to a tool that only ever binds 127.0.0.1 for local rehearsal, never deployed; bumping astro itself to pick up a patched adapter is a separate stream's call, named here so it isn't rediscovered from scratch. (b) an unrelated, pre-existing Astro build warning surfaced more visibly under the Node adapter this rev — 'Astro.request.headers was used when rendering route X ... not available on prerendered pages' on several static pages (welcome.astro, workshops.astro, topics/[topic].astro, others) — flagged for whichever stream owns those pages next, not investigated or fixed here (out of this stream's charter, and make verify's own full build+discovery+client-deps+js-budget gates are all still green under the REAL vercel() build path, which is what actually ships). Carried forward unchanged from SOW-2/3, still not this stream's scope: OAuth provider wiring against local Supabase (RULING-201/202's own batch), IslandErrorBoundary's componentDidCatch behavioral test."
abweichung: "design-fork-astro-preview-cannot-serve-ssr — RULING-071 §2 item 3's literal text names 'astro preview or equivalent' to serve the production build. Confirmed directly this rev (not assumed): astro preview only serves dist/'s static directory, and this repo's real adapter (adapter: vercel()) does not even write a servable server entry into dist/ — it emits Vercel's own Build Output API format at .vercel/output/ instead, executable only via `vercel dev`/`vercel deploy --prebuilt`, both of which require a linked, authenticated Vercel project (confirmed against Astro's and Vercel's own docs). That credential requirement directly conflicts with RULING-071 §4 ('does not touch production Supabase, any deploy step, or any real credential') and with the operator's own stated goal of inspecting content 'without touching supabase.com' — a Vercel account link is the same category of dependency. Resolved by building make prod-local's own real production build against a SEPARATE config file (astro.config.local-ssr.mjs, invoked via `astro build --config`, never touched by make build/make deploy*) that swaps ONLY the adapter to @astrojs/node's standalone mode — a first-party Astro adapter producing a genuinely self-contained server, executing the identical adapter-agnostic Astro SSR pipeline (same middleware, same prerender=false route execution, same import.meta.env reads) as any other adapter would, confirmed via @astrojs/node's own docs and via this repo's own src/pages/api/auth/callback.ts containing no Vercel-specific API. This is not a downgrade dressed as an equivalent — it is the closest-to-faithful SSR rehearsal actually achievable without a real credential, and it demonstrably satisfies the ruling's own STATED GOAL ('same code path, same bundling, same SSR behavior') better than the literal example command would have, since astro preview could not have executed the SSR route at all. Flagged per the spawn message's own instruction to report a genuine design fork rather than silently working around it; proceeded rather than blocking because RULING-071's own 'or equivalent' wording leaves room for this resolution and the ask is otherwise fully satisfied and behaviorally proven."
ledger:
  - claim: make-dev-guaranteed-supabase-free-network-level-proof
    state: SHIPPED
    commit: profrod-site@f96de94
    check: "Makefile's dev target: 'DEV_SUPABASE_UNSET := PUBLIC_SUPABASE_URL= PUBLIC_SUPABASE_ANON_KEY= SUPABASE_URL= SUPABASE_SERVICE_ROLE_KEY=' set as a shell-level override on the npm run dev invocation itself (grep -n 'DEV_SUPABASE_UNSET' Makefile). Mechanism proven, not assumed: a standalone node -e snippet this rev confirmed Vite's own loadEnv() gives process.env precedence over .env file content for the identical var name. Behavioral proof: scripts/verify-dev-supabase-isolation.mjs — a real HTTP stand-in server on 127.0.0.1:58321 logging every request, a throwaway .env with real-looking JWT-shaped credentials pointed directly at that stand-in's own reachable address (not a DNS-failing supabase.co domain, so silence is a genuine negative), the real 'make dev' run against it, a page load (/) and a direct hit on /api/auth/callback (the two request paths reading PUBLIC_SUPABASE_URL on every hit — Astro middleware's resolveSession() and the callback route directly). Run twice this rev (before and after the eslint.config.mjs fix), both times: page loaded HTTP 200 with a real <title>, callback route responded without hanging, and the stand-in logged ZERO requests. A negative control (a direct fetch against the same stand-in outside make dev) confirmed the logging mechanism itself genuinely works, ruling out a silently-vacuous test."
    gate: "make verify-dev-isolation (exit 0, both runs this rev)"
  - claim: fail-open-defense-in-depth-unweakened
    state: SHIPPED
    commit: profrod-site@f96de94
    check: "Empty string ('') was the deliberate override value chosen, not merely 'unset' — confirmed against all four real call sites (src/lib/supabase/browserClient.ts, serverClient.ts, ssrServerClient.ts, src/lib/auth/resolveSession.ts) that every one tests '!url || !anonKey' / '!url || !serviceRoleKey', and JS treats empty string as falsy identically to undefined — so make dev's override trips the EXACT SAME RULING-068 fail-open path a genuinely absent .env would, rather than inventing a second isolation mechanism. verify-dev-supabase-isolation.mjs's own page-load assertion (HTTP 200, real <title> present) is itself the proof fail-open rendering still works under the override, not merely that Supabase was avoided."
    gate: "make verify-dev-isolation + code read of all 4 call sites, this rev"
  - claim: prod-local-target-ships-and-runs-real-build
    state: SHIPPED
    commit: profrod-site@f96de94
    check: "New .PHONY: prod-local target (Makefile), scripts/prod-local.mjs (new, lint clean via npx eslint --max-warnings=0), astro.config.local-ssr.mjs (new, thin overlay reusing the real config's own integrations/vite/markdown blocks, swapping only output dir + adapter to @astrojs/node standalone mode). Two full real runs this rev: (1) local Supabase already running — build completed (astro build --config astro.config.local-ssr.mjs, real Astro SSG+SSR pipeline, confirmed via build log's own 'adapter: @astrojs/node' / 'mode: server' lines), server started on :4322, page served HTTP 200. (2) a genuine COLD START — 'npx supabase stop' run first, then make prod-local: printed 'Local Supabase is not running — starting it now (make supabase-dev)', ran supabase-dev's own logic for real (Docker containers came up from backup), then proceeded through build+serve identically. Both runs' processes and ports (4322, plus Supabase's own 54321-54324) confirmed clean via lsof after teardown."
    gate: "manual test, both branches (already-running and cold-start), this rev"
  - claim: prod-local-faithful-rehearsal-not-degraded
    state: SHIPPED
    commit: profrod-site@f96de94
    check: "Direct side-by-side curl on the SAME route, same fake ?code= query param, proving categorically different behavior: under make dev, GET /api/auth/callback?code=fake-test-code-123 -> HTTP 500, body {\"ok\":false,\"error\":\"auth_not_configured\",...} (RULING-068's fail-open path, never attempts a Supabase connection — consistent with the isolation claim above). Under make prod-local (same route, same query param), the identical request -> HTTP 302, Location header containing a REAL GoTrue error message ('PKCE code verifier not found in storage. This can happen if the auth flow was initiated in a different browser or device...') — a message @supabase/supabase-js's own exchangeCodeForSession() only produces after a genuine round trip to a live Supabase Auth server, proving the SSR route executed real logic against the local stack rather than degrading. This IS the 'signed-in-adjacent flow' proof the charter required."
    gate: "manual curl test, both modes, same route, this rev — see also abweichung for why @astrojs/node rather than astro preview was needed to make this route executable locally at all"
  - claim: prod-local-always-confirms-local-only-on-screen
    state: SHIPPED
    commit: profrod-site@f96de94
    check: "scripts/prod-local.mjs step 4: regex-checks supaEnv.API_URL against /^https?:\\/\\/(127\\.0\\.0\\.1|localhost)[:\\/]/ and REFUSES to proceed (exit 1) if it does not match, rather than trusting supabase status's own output silently — confirmed printed on both real runs this rev: '✓ POINTED AT LOCAL SUPABASE ONLY: http://127.0.0.1:54321' / 'This process never touches supabase.com or any Cloud project.', bracketed by a visible banner. Mirrors RULING-068 part C's own hard requirement for supabase-dev, restated per RULING-071 §2 item 4."
    gate: "manual test, both runs this rev — output captured directly, not summarized from memory"
  - claim: build-time-vs-runtime-env-bug-caught-and-fixed
    state: SHIPPED
    commit: profrod-site@f96de94
    check: "A REAL bug found by behavioral testing, not code review: the first version of prod-local.mjs set the local Supabase vars only on the SERVED process's env (step 3), not on the BUILD step (step 2). Because PUBLIC_SUPABASE_URL/PUBLIC_SUPABASE_ANON_KEY are Vite build-time-inlined values, that first version's build baked 'unconfigured' into the bundle permanently — caught by curling /api/auth/callback?code=fake and getting auth_not_configured (500) instead of a real Supabase error, DESPITE the server process itself having a real SUPABASE_URL. Fixed by moving the supabaseVars object construction before the build step and passing it into the astro build subprocess's own env. Re-tested after the fix (see prod-local-faithful-rehearsal-not-degraded claim above) and confirmed correct."
    gate: "manual test (before/after contrast), this rev — the exact kind of finding 'reading the code' would have missed"
  - claim: dist-local-ssr-and-new-config-file-do-not-break-existing-gates
    state: SHIPPED
    commit: profrod-site@f96de94
    check: "eslint.config.mjs gained a 'dist-local-ssr/**' ignore entry after make lint FIRST caught 12614 real errors from linting the new build artifact directory (a genuine finding, fixed same rev, not silently worked around) — confirmed clean (exit 0, zero output) after the fix. .gitignore gained 'dist-local-ssr/' (confirmed via git status --short showing no untracked dist-local-ssr entries after two full builds). check-boundary's own engine-import and path-escape scans extended to cover astro.config.local-ssr.mjs alongside astro.config.mjs (grep -n 'astro.config.local-ssr.mjs' Makefile, two call sites). tsconfig's literal 'dist' exclude confirmed NOT to accidentally also exclude dist-local-ssr (different literal string, prefix-path match, not substring) — checked directly, not assumed. Full make verify (all 9 stages including the REAL make build against the untouched vercel() adapter config), make gates, make lint, make typecheck (0 errors/0 warnings/137 pre-existing hints), and make test (296 tests, 36 files, all passing) re-run green after every change this rev, most recently after the eslint.config.mjs fix itself."
    gate: "make verify + make gates + make lint + make typecheck + make test, all this rev, all green"
  - claim: both-modes-documented-side-by-side
    state: SHIPPED
    commit: profrod-site@f96de94
    check: "make help's own output (confirmed by running it directly, not just reading the Makefile): the ▶ Development section is retitled '▶ Development — two distinct local modes (RULING-071)' with make dev and make prod-local as the first two, bolded lines, each with its one-line distinction ('Fast iteration, NO Supabase, ever' / 'Full local rehearsal, exactly like production') per RULING-071 §3's own wording. The Makefile's top-of-file banner comment gained a matching two-line summary. The Local Supabase section's own comment block and supabase-dev's own printed output were corrected — the prior 'Then: make dev' instruction (now misleading, since make dev never reads this stack post-fix) was replaced with 'make dev never uses this (RULING-071 — always Supabase-free)... For the full local rehearsal wired to this stack: make prod-local'. make preview's own help line and .PHONY comment were annotated 'STATIC ONLY — cannot execute SSR routes' to prevent it being mistaken for the faithful-rehearsal target."
    gate: "make help, run directly and read, this rev"
---

# SOW — local-dev-resilience — Rev d (SOW-4: two distinct local modes, RULING-071 shipped)

Cites `profrodai/RULING-071` (this rev's own charter, ACKNOWLEDGED by this citation — was
`NOT-YET-CITED` at boot) and, unchanged, `profrodai/RULING-068` (fail-open behavior, preserved as
defense-in-depth, not superseded) and `profrodai/RULING-070` (`render-check`, re-verified green
this rev as a regression check, not re-scoped). Supersedes SOW-3
(`local-dev-resilience-SOW-3-render-check-loop-shipped.md`, `n:3`).

## 0 — The precise gap this rev closes, restated from the ruling

SOW-2 made `make dev` TOLERATE a missing Supabase config (RULING-068's fail-open fix, real and
correct, unchanged here). But `make dev` still read whatever was literally in `.env` — if a real
Supabase Cloud project's credentials were sitting there, nothing stopped `make dev` from silently
talking to that live project. RULING-071 asked for a MODE, not a fallback: `make dev` guaranteed
Supabase-free regardless of `.env`'s content, proven by a real network-level test, not a code read.
Separately, no single command ran an actual production build, served it, and wired it to local
Supabase — RULING-071's second ask, a new target for that, faithfully (not the dev-mode degraded
experience wearing production's env values).

## 1 — Part 1: `make dev` guaranteed Supabase-free

**Mechanism chosen: (a), explicit env overrides on the recipe's own shell invocation** — not (b), a
separate `.env.dev` file. Justification: `.env.dev` would still need active maintenance to never
drift toward real values (the exact failure mode this ruling exists to close, just moved one file
over); an unconditional shell-level override on `make dev`'s own `npm run dev` invocation makes
`.env`'s content **structurally irrelevant to that one target** with zero new file to keep honest.
Proven correct, not assumed: a direct `node -e` test this rev confirmed Vite's own `loadEnv()`
gives `process.env` precedence over `.env` file content for an identical variable name — so a
shell-level override on the recipe line wins unconditionally, regardless of what Make's own
`include .env`/`export` mechanism loaded a moment earlier.

**Scope of vars, grounded by grep, not guessed:** `PUBLIC_SUPABASE_URL`, `PUBLIC_SUPABASE_ANON_KEY`,
`SUPABASE_URL`, `SUPABASE_SERVICE_ROLE_KEY` — the exact four vars any `src/` code actually reads
(`browserClient.ts`, `serverClient.ts`, `ssrServerClient.ts`, `resolveSession.ts`). `.env.example`
also declares a bare `SUPABASE_ANON_KEY` (no `PUBLIC_` prefix) that no `src/` code reads at all
(confirmed by grep) — deliberately excluded from the override list for that reason.

**Empty string, not merely "unset," was the deliberate choice:** every one of the four real call
sites tests `!url || !anonKey` / `!url || !serviceRoleKey`; JS treats `""` identically to
`undefined` for that test, so the override trips the *exact same* RULING-068 fail-open path a
genuinely absent `.env` would, rather than inventing a second isolation mechanism alongside it —
defense in depth, per the ruling's own closing framing, not a substitute for RULING-068.

**Behavioral proof (not a code-reading claim):** `scripts/verify-dev-supabase-isolation.mjs` stands
up a real local HTTP server that logs every request it receives, playing the role of "the Supabase
project." A throwaway `.env` is written with real-looking, JWT-shaped credentials pointed directly
at that stand-in's own reachable `127.0.0.1` address — deliberately not a `supabase.co` domain, so
a hit would be an observed TCP connection, not a DNS failure that merely *looks* like isolation.
The real `.env` (if any) is backed up and restored around the check. The real `make dev` is then run
against that throwaway `.env`, a page load (`/`) and a direct hit on `/api/auth/callback` are made
(the two request paths that read `PUBLIC_SUPABASE_URL` on every single request — Astro middleware's
`resolveSession()`, which runs on every route, and the callback route directly), and the stand-in's
own request log is asserted **empty** afterward. Run for real, twice this rev (before and after an
unrelated `eslint.config.mjs` fix, to confirm no regression): both times, the page loaded HTTP 200
with a real `<title>`, the callback route responded without hanging, and the stand-in logged **zero**
requests. A negative control — a direct fetch against the same stand-in outside `make dev` —
confirmed the logging mechanism itself genuinely works, ruling out a silently-vacuous test. Runnable
via `make verify-dev-isolation`.

## 2 — Part 2: `make prod-local`, a real production simulation

**Naming:** `prod-local` — reads as "prod, but local," distinct at a glance from `deploy`/
`deploy-prod` (an actual Vercel deploy verb), and is the name RULING-071's own text uses as its
primary example.

**A genuine design fork, surfaced rather than worked around (see `abweichung` above for the full
citation-grade version):** RULING-071 §2 item 3's literal text names `astro preview` to serve the
build. Confirmed directly this rev — not assumed — that `astro preview` cannot execute this repo's
SSR routes (`src/pages/api/auth/callback.ts`, `prerender = false`) under the real `adapter:
vercel()` config: the Vercel adapter doesn't even write a servable server entry into `dist/`, it
emits Vercel's own Build Output API format at `.vercel/output/` instead, executable only via
`vercel dev`/`vercel deploy --prebuilt` — both of which require a linked, authenticated Vercel
project, directly conflicting with RULING-071 §4's own "no real credential" requirement and the
operator's stated goal of inspecting content "without touching supabase.com." Resolved by building
`prod-local`'s own production build against a **separate** config file,
`astro.config.local-ssr.mjs` (invoked via `astro build --config`, never touched by `make
build`/`make deploy*`), that swaps only the adapter to `@astrojs/node`'s standalone mode — a
first-party Astro adapter producing a genuinely self-contained server that executes the identical,
adapter-agnostic Astro SSR pipeline (same middleware, same `prerender=false` route execution, same
`import.meta.env` reads) as any other adapter would. `@astrojs/node@9.4.4` was pinned specifically
for peer-compatibility with this repo's installed `astro@5.7.14` (later patched releases require
`astro@^5.14.3+`/`^5.17.3+`, which this repo does not run — bumping astro is a separate stream's
call, named in `restaufwand`, not done here).

**Sequence, each step proven by a real run:**
1. **Ensure local Supabase running** — `isSupabaseRunning()` checks `supabase status -o env`'s own
   exit code; calls `make supabase-dev` (reusing its existing logic, not duplicating it) only if
   not running. Tested **both branches** this rev: already-running, and a genuine cold start
   (`npx supabase stop` run first) — the cold-start run printed "Local Supabase is not running —
   starting it now," ran `supabase-dev` for real (Docker containers came up from backup), then
   proceeded through build and serve identically to the warm-start run.
2. **Real production build** — `astro build --config astro.config.local-ssr.mjs`, confirmed via the
   build's own log lines (`[build] adapter: @astrojs/node`, `[build] mode: "server"`) that this is
   the genuine Astro SSG+SSR pipeline, not dev mode.
3. **Serve, wired to local Supabase's real values** — `node dist-local-ssr/server/entry.mjs`, env
   populated from `supabase status -o env`'s own machine-readable output (never hand-copied,
   can't drift from what `supabase start` actually printed this run).
4. **Always-confirmed local-only banner** — `supaEnv.API_URL` is regex-checked against
   `127.0.0.1`/`localhost` and the script **refuses to proceed** (exit 1) if it doesn't match,
   rather than trusting the CLI's own output silently. Printed on both real runs this rev:
   `✓ POINTED AT LOCAL SUPABASE ONLY: http://127.0.0.1:54321` / `This process never touches
   supabase.com or any Cloud project.`

**A real bug, found by behavioral testing, not code review:** the first version of
`prod-local.mjs` set the local Supabase vars only on the *served* process's env (step 3), not the
*build* step (step 2). Since `PUBLIC_SUPABASE_URL`/`PUBLIC_SUPABASE_ANON_KEY` are Vite
build-time-inlined values, that build baked "unconfigured" into the bundle permanently — caught by
curling `/api/auth/callback?code=fake` and getting `auth_not_configured` (500) despite the server
process itself having a real `SUPABASE_URL`. Fixed by moving the env object construction before the
build step. This is exactly the class of bug "reading the code" would have missed and this stream's
own governing doctrine required catching by running it for real.

**Faithful-rehearsal proof, direct side-by-side, same route, same query param:** under `make dev`,
`GET /api/auth/callback?code=fake-test-code-123` → `HTTP 500`, `auth_not_configured`, fail-open,
never touches Supabase. Under `make prod-local`, the identical request → `HTTP 302` to
`/?auth_error=PKCE%20code%20verifier%20not%20found%20in%20storage...` — a real GoTrue error message
that `@supabase/supabase-js`'s own `exchangeCodeForSession()` only produces after a genuine round
trip to a live Supabase Auth server. This is the "signed-in-adjacent flow demonstrably uses the
local Supabase stack rather than degrading" proof the charter required, not asserted from reading
the route's code.

## 3 — Fallout fixed in the same rev, not deferred

`make lint` first caught 12,614 real ESLint errors from linting the new `dist-local-ssr/` build
artifact directory (a genuine finding, not a false alarm) — fixed by adding a `dist-local-ssr/**`
ignore to `eslint.config.mjs`, mirroring the existing `dist/**` entry, confirmed clean (exit 0,
zero output) afterward. `.gitignore` gained `dist-local-ssr/`. `check-boundary`'s own engine-import
and monorepo-path-escape scans were extended to also cover `astro.config.local-ssr.mjs` alongside
the real `astro.config.mjs`, for parity. `tsconfig`'s literal `"dist"` exclude was checked directly
(not assumed) to NOT accidentally also exclude `dist-local-ssr` — different literal string, a
prefix-path match rather than a substring match.

## 4 — Part 3: both modes documented side by side (RULING-071 §3)

`make help`'s own output (run directly and read, not just written and assumed correct): the
`▶ Development` section is retitled `▶ Development — two distinct local modes (RULING-071)`, with
`make dev` and `make prod-local` as the first two bolded lines, each carrying its one-line
distinction — *"Fast iteration, NO Supabase, ever"* vs *"Full local rehearsal, exactly like
production"* — matching RULING-071 §3's own wording almost verbatim. The Makefile's top-of-file
banner comment gained a matching two-line summary block. `supabase-dev`'s own printed output and
comment block were corrected: the prior `"Then: make dev"` instruction is now actively misleading
(post-fix, `make dev` never reads that stack), replaced with a pointer to `make prod-local`.
`make preview`'s help line and `.PHONY` comment are annotated `STATIC ONLY — cannot execute SSR
routes` so it is never mistaken for the faithful-rehearsal target.

## 5 — Full regression pass, run for real, this rev

`make verify` (all 9 stages, including the **untouched** real `make build` against the real
`adapter: vercel()` config — confirmed the new local-SSR config never touches the shipping deploy
path) — green, "safe to deploy." `make gates`, `make lint`, `make typecheck` (0 errors, 0 warnings,
137 pre-existing deprecation hints, unrelated), and `make test` (296 tests, 36 files, all passing)
— all re-run green, most recently after the `eslint.config.mjs` fix, not just once at the start.
`make render-check` and `make check-boundary` also re-confirmed green. Every test port (`8080`,
`4322`, `8099`, `58321`) and every spawned process confirmed torn down via `lsof` after each run —
no residue left in the tree; `git status --short` shows only the intended file changes.

## 6 — What this rev does not claim

Does not touch production Supabase, any deploy step, or any real credential (RULING-071 §4) — the
design fork in Part 2 exists specifically *because* the literal-reading alternative would have
required one. Does not weaken RULING-068's fail-open behavior — Part 1's own proof includes
confirming the page still renders (HTTP 200, real `<title>`) under the override, i.e. fail-open
still holds; the two are verified as defense-in-depth, not asserted to coexist. Does not bump
`astro` or `@astrojs/node` past their current peer-compatible pin (`restaufwand`, a separate
stream's call). Does not investigate the pre-existing `Astro.request.headers` build warning that
surfaced more visibly under the Node adapter this rev (`restaufwand`, unrelated to this charter,
`make verify`'s real build path is unaffected and still green).

## 7 — Carry-forward / resume pointer

`restaufwand` is effectively empty for this stream's own three charters (`RULING-068`,
`RULING-070`, `RULING-071`) — all three shipped and independently re-verified, most recently this
rev. Two small notes carried forward for whichever stream picks them up next: the `@astrojs/node`
version pin (tied to an eventual `astro` bump) and the pre-existing `Astro.request.headers` warning.
Unchanged from SOW-2/3: OAuth provider wiring against local Supabase (RULING-201/202's own scope),
`IslandErrorBoundary`'s own `componentDidCatch` behavioral test.

If a fresh Claude resumes this stream: read this SOW, then SOW-3, SOW-2, SOW-1, in that order. Run
`make verify-dev-isolation` and `make prod-local` directly to confirm `f96de94` (or later) is still
green before assuming anything about current state — other streams commit to this same tree.

LOCAL-DEV-RESILIENCE-TWO-LOCAL-MODES-SHIPPED-4
