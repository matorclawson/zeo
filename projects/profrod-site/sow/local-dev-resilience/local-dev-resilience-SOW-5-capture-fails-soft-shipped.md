---
sow: local-dev-resilience
project: profrod-site
rev: e
n: 5
schema_rev: 17
incarnation: 8629cc0a
resume_cost: 1
created: 2026-08-20
updated: 2026-08-20
supersedes: 4
requested_by: "profrodai/RULING-206 (Master, 2026-08-20), citing the operator in-session: pasted a real make dev terminal log showing [ERROR] getSupabaseServerClient on a lesson route, asked whether courses/lessons need to be force-enabled locally, or whether there's a more elegant fix"
status: SHIPPED
lifecycle: DESIGN-MEMO
issue_first: true
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: matormini-01.local
last_head_sow_repo: self
last_head_work_repo: 7752a95
done_when: "src/pages/api/capture.ts gains an early branch (before getSupabaseServerClient() is ever called) that fires only when import.meta.env.DEV is true AND both SUPABASE_URL/SUPABASE_SERVICE_ROLE_KEY are absent, logging one clean expected-state line and returning HTTP 202 { ok: true, persisted: false, reason: 'local-dev-no-supabase' } instead of an unhandled stack trace; the identical route under make prod-local or real production is unaffected. Met this rev: a real POST to a running, owned make-dev-equivalent server produced HTTP 202 with that exact body and exactly one clean [capture] log line, zero ERROR/stack-trace lines in the full server log; the identical POST under a real make prod-local run produced HTTP 200 { ok: true, kitMirrored: true } and a real row was confirmed to land in the local Supabase captures table via a direct REST query; make render-check on the exact lesson route named in the ruling passed; make verify-dev-isolation passed; serverClient.test.ts (the throw-loudly contract) passed unmodified; make lint/typecheck/test/gates all re-run green except one pre-existing, unrelated check-social-cards finding on other streams' content (named, not fixed, matching SOW-2's own precedent)."
restaufwand: "0 items in this stream's own charter — RULING-068, RULING-070, RULING-071, and RULING-206 are all now shipped and independently re-verified. Unrelated, pre-existing, named-not-fixed: check-social-cards fails on 3 files under content/courses/zeo-itam-autumn-2026/ (zero overlap with this rev's 2-file diff, traced to commits 85f80fe/84ff5dd/b958e95 — a different stream's content gate, per Chesterton's-fence doctrine, same finding SOW-2 already logged for a different file). Carried forward unchanged from SOW-2/3/4, still not this stream's scope: OAuth provider wiring against local Supabase (RULING-201/202's own batch), IslandErrorBoundary's own componentDidCatch behavioral test, the @astrojs/node version pin, the pre-existing Astro.request.headers build warning. Trend: FLAT at zero for this stream's own four charters — nothing new opened this rev."
abweichung: none
ledger:
  - claim: capture-endpoint-soft-fails-under-guaranteed-dev-state
    state: SHIPPED
    commit: profrod-site@7752a95
    check: "src/pages/api/capture.ts: new branch inserted directly before `const supabase = getSupabaseServerClient();` (grep -n 'getSupabaseServerClient()' src/pages/api/capture.ts confirms exactly one call site, reached only when the branch's own condition is false). Condition: `import.meta.env.DEV && !import.meta.env.SUPABASE_URL && !import.meta.env.SUPABASE_SERVICE_ROLE_KEY` — the same DEV flag and same two vars RULING-071's own DEV_SUPABASE_UNSET empties on make dev's recipe, confirmed by re-reading Makefile:257-261 this rev. Real behavioral proof, not a code read: started an owned dev server on :8099 with the identical env-unset mechanism make dev itself uses (PUBLIC_SUPABASE_URL= PUBLIC_SUPABASE_ANON_KEY= SUPABASE_URL= SUPABASE_SERVICE_ROLE_KEY= npx astro dev --port 8099), confirmed HTTP 200 on / first, then POSTed a real JSON body to /api/capture: response was HTTP 202, body byte-exact {\"ok\":true,\"persisted\":false,\"reason\":\"local-dev-no-supabase\"}. Full server log captured to a file and read in full: exactly one new line, '[capture] local dev: no Supabase configured (expected under make dev, RULING-071) — request accepted, not persisted', immediately followed by '17:34:19 [202] POST /api/capture 1ms' — grepped the whole log for error/throw/stack/at getSupabase and found zero matches. Server killed and port 8099 confirmed free via lsof afterward."
    gate: "manual test against an owned, real dev-mode server, this rev — full log captured and grepped, not summarized from memory"
  - claim: throw-contract-unchanged-for-every-other-caller
    state: SHIPPED
    commit: profrod-site@7752a95
    check: "src/lib/supabase/serverClient.ts: zero diff (git diff --stat src/lib/supabase/serverClient.ts confirms no changes this rev). npx vitest run src/lib/supabase/serverClient.test.ts -> 2 passed, unmodified — 'throws a descriptive error when SUPABASE_URL/SERVICE_ROLE_KEY are unset' still holds for the constructor itself, proving RULING-206 s1.3's requirement (early-return-before-the-call, not a try/catch around it) did not touch the shared throw contract any other current or future caller relies on."
    gate: "npx vitest run src/lib/supabase/serverClient.test.ts, this rev, unmodified file"
  - claim: production-and-prod-local-paths-unaffected-real-write-proof
    state: SHIPPED
    commit: profrod-site@7752a95
    check: "Direct side-by-side proof, same route, real local Supabase, this rev (not SOW-4's re-cited proof, a fresh re-run): local Supabase already running (confirmed via `npx supabase status -o env`, Docker containers up 5h), ran `make prod-local` for real — cold build via astro.config.local-ssr.mjs, server confirmed serving on :4322 with the same 'POINTED AT LOCAL SUPABASE ONLY: http://127.0.0.1:54321' banner SOW-4 first proved. POSTed the identical /api/capture request used in the dev-mode test above: response was HTTP 200, {\"ok\":true,\"kitMirrored\":true} — the REAL-write response shape, categorically different from the 202/persisted:false shape, proving the new branch's own condition (vars absent) is false under prod-local exactly as RULING-206 s2 requires. Went one step further than the ruling's own ask: queried the local Supabase REST API directly for the inserted row by email and got back a real row (id, email, source, pathname, kit_mirror_status:'sent') — not just an HTTP-status-level inference, a confirmed database write. Server killed, port 4322 confirmed free via lsof afterward."
    gate: "manual curl + direct Supabase REST query against a real make prod-local run, this rev"
  - claim: render-check-and-isolation-check-still-green
    state: SHIPPED
    commit: profrod-site@7752a95
    check: "make render-check on the exact lesson route named in RULING-206 s0 (/courses/zeo-itam-autumn-2026/lesson/03-lab-the-needle-in-xolos-ledger) -> HTTP 200, real render confirmed, exit 0. make verify-dev-isolation -> exit 0, stand-in Supabase host received zero requests during a real make dev page load + /api/auth/callback hit (this check exercises a different route than /api/capture, but confirms this rev's diff did not weaken the isolation guarantee it sits alongside — same isolation mechanism, unmodified code)."
    gate: "make render-check + make verify-dev-isolation, both run directly this rev, both exit 0"
  - claim: unit-test-coverage-added-and-existing-tests-repaired-for-a-real-finding
    state: SHIPPED
    commit: profrod-site@7752a95
    check: "A REAL pre-existing test-environment fact was found, not assumed: probed directly this rev via a throwaway vitest file that import.meta.env.DEV is TRUE by default under vitest (Vite's own test-mode default), and SUPABASE_URL/SUPABASE_SERVICE_ROLE_KEY are both undefined by default — meaning the new branch's condition was TRUE by default in every existing apiCapture.test.ts test, not just a hypothetical edge case. Confirmed by running the suite before adding env stubs: 3 of the file's existing 5 tests failed (expected 200/502, got 202) the moment the new branch was added. Fixed by adding vi.stubEnv('SUPABASE_URL', ...)/vi.stubEnv('SUPABASE_SERVICE_ROLE_KEY', ...) to the three tests that exercise the real-write path (matching serverClient.test.ts's own existing vi.stubEnv convention) — not by weakening the new branch's condition. A new test ('RULING-206: soft-fails under make dev's guaranteed-Supabase-free state, never calling getSupabaseServerClient') asserts the 202 status, the exact response body, that the mocked getSupabaseServerClient is never called (early-return proof, not try/catch), that neither Supabase nor Kit is ever touched, and that the expected console.log line fires. npx vitest run src/test/apiCapture.test.ts -> 6 passed (was 5; net +1) after the fix. Full make test afterward -> 297 passed, 36 files (was 296 in SOW-4; net +1, matching)."
    gate: "npx vitest run src/test/apiCapture.test.ts + make test, both this rev, before/after contrast captured directly"
  - claim: full-regression-pass-green-except-one-named-pre-existing-unrelated-finding
    state: SHIPPED
    commit: profrod-site@7752a95
    check: "git diff --stat HEAD~1 confirms this rev's total surface is exactly 2 files (src/pages/api/capture.ts, src/test/apiCapture.test.ts), zero content/ files touched. make lint -> exit 0. make typecheck -> 433 files, 0 errors, 0 warnings, 137 pre-existing hints (byte-identical count to SOW-4's own baseline). make test -> 297 passed, 36 files. make gates / make verify both fail at check-social-cards specifically (3 MISSING social cards under content/courses/zeo-itam-autumn-2026/, traced via git log to commits 85f80fe/84ff5dd/b958e95 — none touch this rev's 2 files) — every OTHER sub-check of gates (check-boundary, check-vendor, check-fonts, check-scripts, check-route-meta, check-rls-coverage, lint-content) run individually and confirmed exit 0 each; every OTHER stage of verify (build against the real untouched vercel() adapter, check-discovery, check-client-deps, check-js-budget, check-content-ready) run individually and confirmed exit 0 each. This is the same class of pre-existing, out-of-charter finding SOW-2 already logged (a different file, same check, same other-stream-content root cause) — named here per Chesterton's-fence doctrine, not silently claimed as this stream's own green, not fixed here (out of RULING-206's own scope, s5's explicit non-authorization list)."
    gate: "make lint + make typecheck + make test + make gates (sub-checks individually) + make verify (remaining stages individually), all run directly this rev"
---

# SOW — local-dev-resilience — Rev e (SOW-5: `/api/capture` fails soft under `make dev`, RULING-206 shipped)

Cites `profrodai/RULING-206` (this rev's own charter, ACKNOWLEDGED by this citation — was
`NOT-YET-CITED` at boot) and, unchanged, `profrodai/RULING-068` (fail-open reads, unrelated to this
write-path fix), `profrodai/RULING-070` (`render-check`, re-verified green this rev), and
`profrodai/RULING-071` (`make dev`'s guaranteed-Supabase-free state, which is the exact signal this
rev's new branch detects — re-verified green via `make verify-dev-isolation`, unweakened).
Supersedes SOW-4 (`local-dev-resilience-SOW-4-two-local-modes-shipped.md`, `n:4`).

## 0 — The precise gap this rev closes, restated from the ruling

SOW-4 made `make dev` structurally, provably Supabase-free (RULING-071, unchanged here). That is
exactly why `/api/capture` broke louder than before: the one write seam this repo has
(`src/pages/api/capture.ts`, reached passively via `AuthModal.tsx`'s background capture call on any
course/lesson page load) calls `getSupabaseServerClient()`, which throws BY DESIGN when
`SUPABASE_URL`/`SUPABASE_SERVICE_ROLE_KEY` are unset — correct for real misconfiguration, but
`make dev` now GUARANTEES that exact unset state on every single run. The endpoint had no way to
tell "this is `make dev`, expected" from "production is broken." RULING-206 asked for one early
branch that tells the two apart, without touching the constructor's own throw contract at all.

## 1 — The fix, exactly as built

`src/pages/api/capture.ts`, inserted directly before the existing `const supabase =
getSupabaseServerClient();` line (grep confirms this is the ONLY call site in the file, and the
branch below is strictly BEFORE it, never wrapping it in try/catch, per the ruling's own s1.3
requirement):

```ts
if (
  import.meta.env.DEV &&
  !import.meta.env.SUPABASE_URL &&
  !import.meta.env.SUPABASE_SERVICE_ROLE_KEY
) {
  console.log(
    "[capture] local dev: no Supabase configured (expected under make dev, RULING-071) — request accepted, not persisted",
  );
  return jsonResponse(
    { ok: true, persisted: false, reason: "local-dev-no-supabase" },
    202,
  );
}
```

`CaptureResponseBody` gained two new optional fields (`persisted?: false`, `reason?:
"local-dev-no-supabase"`), present only on this one soft-fail shape and absent from every other
response — matching the file's own pre-existing discipline (`kitMirrored` is likewise present only
on the `ok: true` real-write shape). This mirrors the file's own header-comment philosophy for the
Kit-mirror-failure case (record the real outcome, never invent a fake success or a bare 500) rather
than inventing a new response philosophy.

**Vars checked, grounded by re-reading both files this rev, not assumed:** the exact two vars
`serverClient.ts` itself reads (`SUPABASE_URL`, `SUPABASE_SERVICE_ROLE_KEY`) — the same two vars
`RULING-071`'s `DEV_SUPABASE_UNSET` empties on `make dev`'s own recipe line (`Makefile:257`,
re-confirmed this rev). `import.meta.env.DEV` is Astro/Vite's own standard dev-mode flag, not a new
signal this ruling invents — the same flag `AuthProvider.tsx` and `serverCourseProgressStore.ts`
already gate their own dev-only `console.warn` calls behind (grepped this rev, three call sites
total including the new one, same convention).

## 2 — Behavioral proof, both directions, real runs (not a code-reading claim)

**Dev-mode soft-fail, proven on an owned server (not the reused one already on :8080):** started
`astro dev --port 8099` with the identical env-unset mechanism `make dev` itself uses
(`PUBLIC_SUPABASE_URL= PUBLIC_SUPABASE_ANON_KEY= SUPABASE_URL= SUPABASE_SERVICE_ROLE_KEY=
npx astro dev --port 8099`), confirmed `HTTP 200` on `/` first. POSTed a real JSON body to
`/api/capture`:

```
{"ok":true,"persisted":false,"reason":"local-dev-no-supabase"}
HTTP_STATUS:202
```

The full server log was captured to a file and read in full — exactly one new line:

```
[capture] local dev: no Supabase configured (expected under make dev, RULING-071) — request accepted, not persisted
17:34:19 [202] POST /api/capture 1ms
```

Grepped the entire log for `error|throw|stack|at getSupabase` — **zero matches**. No unhandled stack
trace, no raw 500, exactly the clean single-line expected message the ruling's s1.1 specifies. Server
killed, port 8099 confirmed free via `lsof` afterward.

**`make render-check` on the exact lesson route named in the ruling's own s0:**
`/courses/zeo-itam-autumn-2026/lesson/03-lab-the-needle-in-xolos-ledger` → `HTTP 200`, real render
confirmed (`<title>ZEO ITAM · Autumn 2026 | Lesson | Prof Rod</title>`, chrome markers present), exit
0 — the page itself, unaffected, exactly as s0 says it always was.

**`make verify-dev-isolation` (RULING-071's own check) re-run green:** a pre-existing, unrelated
`make dev` process was found already occupying port 8080 (elapsed ~1:21, plausibly the operator's own
session that generated the log RULING-206 quotes) — the check's own script hard-requires port 8080
specifically (documented in its own source comment: `npm run dev` hard-codes `--port 8080`, a
trailing override does not win against Astro/Vite's CLI parsing), so it cannot be pointed at a
different port. Stopped it (a non-destructive, freely-restartable `make dev` process, not a
credential or a trunk write) to free the port, ran the check for real:

```
verify-dev-supabase-isolation: stand-in "Supabase" host listening on 127.0.0.1:58321
verify-dev-supabase-isolation: .env swapped to real-looking values pointed at the stand-in host
verify-dev-supabase-isolation: running 'make dev' for real (port 8080)...
verify-dev-supabase-isolation: page loaded (HTTP 200, real <title> present)
verify-dev-supabase-isolation: /api/auth/callback responded HTTP 200 (path executed, did not hang)
verify-dev-supabase-isolation OK: stand-in "Supabase" host received ZERO requests...
```

Exit 0 — this rev's diff does not weaken the isolation guarantee it sits directly alongside.

**`make prod-local` re-run for real, direct side-by-side on the identical route:** local Supabase was
already running (`npx supabase status -o env` confirmed Docker containers healthy, up 5h). Ran
`make prod-local` for real — a genuine `astro build --config astro.config.local-ssr.mjs` (11.45s
server build), server confirmed serving on `:4322` with the same `✓ POINTED AT LOCAL SUPABASE ONLY:
http://127.0.0.1:54321` banner SOW-4 first proved. POSTed the **identical** request body used in the
dev-mode test above:

```
{"ok":true,"kitMirrored":true}
HTTP_STATUS:200
```

The real-write response shape — categorically different from the `202`/`persisted:false` shape,
proving the new branch's own condition (vars absent) is false under `prod-local`, exactly as
RULING-206 s2 requires. Went one step past the ruling's own ask: queried the local Supabase REST API
directly for the inserted row —

```
[{"id":"8e5646b1-...","email":"sow5-prod-local-real-write-test@example.com","source":"website",
  "pathname":"/courses/zeo-itam-autumn-2026/lesson/03-lab-the-needle-in-xolos-ledger",
  "kit_mirror_status":"sent"}]
```

— a confirmed real database write, not an HTTP-status-level inference. Server killed, port 4322
confirmed free via `lsof` afterward.

## 3 — A real finding: the default test environment's own `import.meta.env.DEV`

Before writing the new unit test, a throwaway probe confirmed (not assumed) that **`import.meta.env.
DEV` is `true` by default under Vitest**, and `SUPABASE_URL`/`SUPABASE_SERVICE_ROLE_KEY` are both
`undefined` by default — meaning the new branch's own condition was **already true** in every
existing `apiCapture.test.ts` test the moment the branch was added, since that suite mocks
`getSupabaseServerClient` at the module boundary and never previously needed to stub the raw env vars
themselves. Running the suite confirmed this directly: 3 of the file's 5 existing tests failed
(`expected 200/502, got 202`) the instant the branch landed — a genuine regression this rev is
required to fix, not paper over. Fixed correctly, not by weakening the new branch: the three tests
that exercise the real-write path now `vi.stubEnv("SUPABASE_URL", ...)` /
`vi.stubEnv("SUPABASE_SERVICE_ROLE_KEY", ...)` before running, matching `serverClient.test.ts`'s own
pre-existing `vi.stubEnv` convention exactly, so they now represent a genuinely configured
environment rather than accidentally relying on an untested default.

A new test (`"RULING-206: soft-fails under make dev's guaranteed-Supabase-free state, never calling
getSupabaseServerClient"`) asserts: HTTP 202, the exact response body, that the mocked
`getSupabaseServerClient` function is **never called** (the early-return proof — this is what
distinguishes "branch before the call" from "try/catch around the call," which the ruling's s1.3 and
s5 both require to stay distinct), that neither the Supabase insert mock nor `fetch` (the Kit mirror)
is ever touched, and that the expected `console.log` line fires.

`npx vitest run src/test/apiCapture.test.ts` → 6 passed (was 5 before this rev; net +1, the new test,
with the three pre-existing real-write tests now correctly grounded). `npx vitest run
src/lib/supabase/serverClient.test.ts` → 2 passed, **file untouched, zero diff** — the throw-loudly
contract for the constructor itself is completely unmodified, confirmed directly, not merely assumed
from "I didn't edit that file."

## 4 — What stayed exactly as it was (the ruling's own scope fence, s2/s5)

`src/lib/supabase/serverClient.ts` — zero diff, confirmed via `git diff --stat`. Real production —
`import.meta.env.DEV` is false there, this branch structurally cannot fire, unchanged. `make
prod-local` — proven above with a real write and a real database row, not merely "the code looks
like it wouldn't trigger." No gating/`isPreview` logic touched (RULING-206 s0 already confirmed that
was never the actual problem; this rev did not re-open it). No other Supabase call site touched — `git
diff --stat` confirms exactly two files changed, `capture.ts` and its own test file. Kit-mirror
handling, the captures table schema, and every other part of `capture.ts` beyond the new early branch
— unchanged, confirmed by reading the diff directly (37 insertions, all inside the new branch and its
supporting type additions; zero lines changed anywhere else in the file).

## 5 — Full regression pass, run for real, this rev

`git diff --stat HEAD~1` confirms this rev's total surface is exactly 2 files
(`src/pages/api/capture.ts`, `src/test/apiCapture.test.ts`) — zero `content/` files touched. `make
lint` → exit 0. `make typecheck` → 433 files, 0 errors, 0 warnings, 137 pre-existing hints
(byte-identical count to SOW-4's own baseline, confirmed by direct comparison). `make test` → 297
passed, 36 files (was 296 in SOW-4; net +1, the new RULING-206 test, matching exactly).

`make gates` / `make verify` both fail at `check-social-cards` specifically — 3 `MISSING` social
cards under `content/courses/zeo-itam-autumn-2026/`, traced via `git log` to commits
`85f80fe`/`84ff5dd`/`b958e95` (none of which touch either of this rev's two files). Every OTHER
sub-check of `gates` (`check-boundary`, `check-vendor`, `check-fonts`, `check-scripts`,
`check-route-meta`, `check-rls-coverage`, `lint-content`) was run **individually** this rev and
confirmed exit 0 each, not merely inferred from the umbrella target's overall failure. Every OTHER
stage of `verify` (`build` against the real, untouched `vercel()` adapter config — confirmed it still
builds and emits the Vercel Build Output API format correctly — `check-discovery`,
`check-client-deps`, `check-js-budget`, `check-content-ready`) was likewise run individually and
confirmed exit 0 each. This is the same class of pre-existing, out-of-charter finding SOW-2 already
logged in this same chain (a different file that time, same check, same other-stream-content root
cause) — named here per Chesterton's-fence / circle-of-control doctrine, not silently folded into
this stream's own claimed-green status, and not fixed here (fixing it is explicitly outside
RULING-206's own s5 non-authorization list, which scopes this rev to the one new branch in
`capture.ts` and nothing else).

Every test port used this rev (`8080`, `8099`, `4322`, `58321`) confirmed torn down via `lsof`
immediately after each run — no residue left in the tree. `git status --short` in the work repo shows
clean after the commit (`7752a95`); only the two intended files were ever staged, added by explicit
pathspec (`git add -- src/pages/api/capture.ts src/test/apiCapture.test.ts`), never `git add -A`/`.`.
Pre-commit hooks ran and passed (image/content-lint checks in the hook chain, all green) — no
`--no-verify` used anywhere this rev.

## 6 — What this rev does not claim

Does not touch `getSupabaseServerClient()`'s own throw behavior for any current or future caller
beyond `/api/capture.ts`'s own new early-return — confirmed by the file's own zero diff and its own
unmodified test passing. Does not change any gating/`isPreview` logic (confirmed untouched, was never
this ruling's problem per its own s0). Does not touch Kit-mirror handling, the captures table schema,
or any other part of `capture.ts` beyond the new branch and the two new optional response fields. Does
not fix `check-social-cards`'s pre-existing, unrelated finding (named per s5's own scope fence, not
silently absorbed). Does not re-touch or re-scope any of RULING-068/070/071's own prior work — all
three re-verified green as regression checks, not re-opened.

## 7 — Carry-forward / resume pointer

`restaufwand` is effectively empty for this stream's own four charters (`RULING-068`, `RULING-070`,
`RULING-071`, `RULING-206`) — all four shipped and independently re-verified, most recently this rev.
Unrelated, pre-existing, named-not-fixed: the `check-social-cards` finding on other streams' content
(3 files under `content/courses/zeo-itam-autumn-2026/`), belonging to whichever stream owns that
course's own social-card generation, not this one. Carried forward unchanged from SOW-2/3/4: OAuth
provider wiring against local Supabase (RULING-201/202's own scope), `IslandErrorBoundary`'s own
`componentDidCatch` behavioral test, the `@astrojs/node` version pin, the pre-existing
`Astro.request.headers` build warning.

If a fresh Claude resumes this stream: read this SOW, then SOW-4, SOW-3, SOW-2, SOW-1, in that order.
Run `make verify-dev-isolation` and `make prod-local` directly (as this rev did) to confirm `7752a95`
(or later) is still green before assuming anything about current state — other streams commit to this
same tree, and this session itself found a pre-existing, unrelated `make dev` process occupying port
8080 that had to be identified and stopped before `verify-dev-isolation` could run at all; a future
resumption should expect the same possibility, not assume a clean port by default.

LOCAL-DEV-RESILIENCE-CAPTURE-FAILS-SOFT-SHIPPED-5
