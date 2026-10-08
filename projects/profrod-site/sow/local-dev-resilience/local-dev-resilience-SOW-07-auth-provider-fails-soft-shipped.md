---
sow: local-dev-resilience
project: profrod-site
rev: g
n: 7
schema_rev: 17
incarnation: 8629cc0a
resume_cost: 1
created: 2026-08-20
updated: 2026-08-20
supersedes: 6
requested_by: "profrodai/RULING-208 (Master, 2026-08-20), citing the operator in-session: 'make dev renders a super static site on astro that is unusable, it seems it disables all javascript and i can't navigate through the site, this is not the solution! the modals should still fire, but we should just not send data out to endpoints that don't exist, we should just pass the cookies, etc!' — a direct correction of RULING-206's diagnosis, which fixed a real but different bug."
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
last_head_work_repo: c441ccf
done_when: "AuthProvider.tsx's signInWithProvider() and signOut() both wrap getSupabaseBrowserClient() in try/catch, matching the mount effect's own already-correct pattern; on catch, no network call is attempted; signInWithProvider re-throws a clean, distinguishable error that AuthModal's existing catch block already handles (contained, visible, modal stays open); signOut treats a missing client as a safe no-op, reasoned explicitly; both add an import.meta.env.DEV-gated console.warn. Verification must be browser-click-driven (or equivalent-rigor harness if no route renders AuthModal yet — confirmed by grep this rev that none does), not just a code read or server log: the tree must survive a real click, a sibling island must stay interactive, a contained error must appear, and no Supabase network call may be attempted; the identical interaction under a real make prod-local must still genuinely call the real Supabase methods. Met this rev: a real fireEvent.click against AuthProvider+AuthModal composed exactly as IslandProviders.tsx does, under both the Supabase-unconfigured and Supabase-configured mock shapes, in a new describe block in AuthProvider.test.tsx (4 new tests, 6 total in the file, all passing); a live make prod-local run (real local Supabase, real production build) confirmed the real 127.0.0.1:54321 URL is baked into the built client bundle, proving the fix's dev-only branch is dead code there; make lint/typecheck/test/render-check (2 routes) all re-run green."
restaufwand: "0 items in this stream's own charter — RULING-068, RULING-070, RULING-071, RULING-206, RULING-207, and now RULING-208 are all shipped. Nothing new opened this rev. AuthModal.tsx is still not rendered by any live route (re-confirmed by grep this rev, not just trusted from that file's own header comment) — that gap belongs to Batch 4 (the pilot course wiring a real sign-in surface), not this stream; when that lands, the click-driven verification this rev built in AuthProvider.test.tsx should be re-run against the real route too, not just the synthetic composition used here. Unrelated, pre-existing, not this rev's scope: the check-social-cards finding SOW-2/SOW-5 already logged against a different stream's zeo-itam-autumn-2026 content (not re-run this rev — RULING-208's own verification list does not ask for make gates/make verify). Carried forward unchanged: the @astrojs/node version pin, the pre-existing Astro.request.headers build warning, IslandErrorBoundary's own componentDidCatch behavioral test (still no direct test of the boundary itself — this rev proves the boundary is never REACHED for this bug class instead, which is the stronger claim RULING-208 actually asked for)."
abweichung: none
ledger:
  - claim: signInWithProvider-and-signOut-no-longer-throw-uncaught
    state: SHIPPED
    commit: profrod-site@c441ccf
    check: "src/contexts/auth/AuthProvider.tsx: git diff confirms both functions now wrap `getSupabaseBrowserClient()` in try/catch, same shape as the mount effect at lines 61-76 (read in full before editing, matched its style deliberately). signInWithProvider's catch throws `new Error(\"Sign-in is unavailable in this environment.\")` — no network call attempted before or after the throw, confirmed by reading the diff: the only code between the catch and the return is the throw itself. signOut's catch returns immediately (a bare `return;`, no throw) — a deliberate no-op, not a re-thrown error, reasoned in the code comment: the mount effect above already fails open to signed-out (user/session stay null) when Supabase is unconfigured, so a sign-out request in that state is asking to reach a state the visitor is already in, and surfacing an error would say something failed when nothing meaningfully did. Both catch branches add an `import.meta.env.DEV`-gated `console.warn`, same pattern and clarity as the mount effect's own existing warning, naming `make prod-local` as the way to test the real path. getSupabaseBrowserClient() itself: zero diff, confirmed via `git diff --stat src/lib/supabase/browserClient.ts` (no output) — its throw-when-unconfigured contract is completely unchanged, this is a call-site fix only, per RULING-208 s3."
    gate: "git diff src/contexts/auth/AuthProvider.tsx read in full this rev before commit; git diff --stat src/lib/supabase/browserClient.ts confirms zero change"
  - claim: authmodal-not-reachable-from-any-live-route-confirmed-not-trusted
    state: SHIPPED
    commit: profrod-site@c441ccf
    check: "AuthModal.tsx's own header comment claims no route renders it yet — RULING-208 s4 explicitly requires confirming this directly rather than trusting the comment. Ran `grep -rn \"AuthModal\" src/ --include=\"*.tsx\" --include=\"*.ts\" --include=\"*.astro\"` and `grep -rn \"signInWithGithub\\|signInWithGoogle\\|useAuth\\b\" src/` this rev: the only JSX usage of `<AuthModal` in the entire src/ tree is inside this rev's own new test file; the only other AuthModal string matches are comments (AuthProvider.tsx's own comment, SubscriberGateModal.tsx's rename note, capture.ts's comment) and the unrelated SubscriberGateModal component (a different, pre-existing modal for the Kit funnel, not this one). Every real `useAuth()` consumer found (Lesson.tsx, useReportCard.ts, useCourseResume.ts, Checkpoint.tsx) reads only `user`/`isLoading`, never calls `signInWithGithub`/`signInWithGoogle`/`signOut`. Confirmed: the comment is currently true, and this rev states that plainly rather than assuming it."
    gate: "grep run directly this rev across the full src/ tree, both for AuthModal JSX usage and for the three call sites"
  - claim: real-click-driven-verification-tree-survives-error-contained-no-network-call
    state: SHIPPED
    commit: profrod-site@c441ccf
    check: "Because nothing reachable exercises this path yet (previous claim), built the equivalent-rigor harness RULING-208 s4 names for exactly this case: extended src/contexts/auth/AuthProvider.test.tsx with a new describe block that mounts AuthProvider wrapping a REAL <AuthModal/> plus a sibling island, composed exactly as IslandProviders.tsx does (AuthProvider wraps the whole tree, not just AuthModal), and fires a REAL `fireEvent.click` on the actual rendered 'Continue with GitHub' button — not a direct function call. Regression test ('RULING-208 regression — make dev shape'): with the mocked getSupabaseBrowserClient throwing (same throw shape as the real unconfigured-env error, byte-identical to browserClient.ts's own message), after the click: the exact text 'Something went wrong. Please try again.' (AuthModal's own pre-existing, unmodified catch-block message) appears; both provider buttons are re-enabled (pending cleared, not stuck mid-request); a sibling island under the same AuthProvider (a plain useState counter button) still responds to a real click and updates its own text — the direct stand-in for 'other page interactivity is unaffected'; and `mockSignInWithOAuth` (the network-call stand-in) was never called. No test assertion failed, meaning no uncaught exception unmounted anything — an uncaught throw here would have failed the render() call or the click itself, not merely produced a wrong value. `npx vitest run src/contexts/auth/AuthProvider.test.tsx` -> 6 passed (was 2 before this rev; net +4: the two new RULING-208 click-driven tests plus two control-case tests for signOut)."
    gate: "npx vitest run src/contexts/auth/AuthProvider.test.tsx, this rev, output read in full"
  - claim: signout-safe-no-op-verified-and-control-case-confirms-real-path-still-fires
    state: SHIPPED
    commit: profrod-site@c441ccf
    check: "New test: a real signOut() consumer component, mounted under AuthProvider with the client-construction throw active, clicked via fireEvent — the button's own promise chain resolves (text flips from 'sign out' to 'signed out'), proving signOut()'s returned promise never rejects in this state, and `mockSignOut` (the real Supabase call stand-in) is never invoked. Separately, two control-case tests (Supabase configured, no throw) confirm the fix's dev-only branches are correctly NOT taken when a real client is available: clicking 'Continue with GitHub' calls `mockSignInWithOAuth` exactly once with `{provider: \"github\"}` and no 'Sign-in is unavailable' text appears; a signOut() click calls `mockSignOut` exactly once. This is the make-prod-local shape proven at the unit level before the real make prod-local run below re-proved it at the integration level."
    gate: "npx vitest run src/contexts/auth/AuthProvider.test.tsx, control-case and signOut assertions, this rev"
  - claim: make-prod-local-real-run-confirms-dev-only-branch-is-dead-code-there
    state: SHIPPED
    commit: profrod-site@c441ccf
    check: "Local Supabase was already running this session (Docker containers confirmed via `docker ps`, 6h healthy, `npx supabase status -o env` returned real 127.0.0.1:54321/54322/54323 endpoints). Ran `make prod-local` for real (not re-cited from a prior rev): a genuine `astro build --config astro.config.local-ssr.mjs` completed (9.76s), server started on :4322, printed the real banner '✓ POINTED AT LOCAL SUPABASE ONLY: http://127.0.0.1:54321' (captured in full, not summarized). Confirmed serving with a real `curl -s -o /dev/null -w \"%{http_code}\"` -> 200, and the real page title present in the response body. Went beyond an HTTP-status inference: grepped the actual built client bundle (`dist-local-ssr/client/_astro/IslandProviders.*.js`) for the local Supabase URL and found `http://127.0.0.1:54321` compiled directly into it — direct proof that `getSupabaseBrowserClient()` will construct successfully in a real browser under this mode, meaning signInWithProvider/signOut's new catch branches are unreachable dead code here, exactly as RULING-208 s4 item 3 requires and consistent with this rev's own control-case unit tests. Server process killed by PID after confirmation; `lsof -i :4322` confirmed empty afterward."
    gate: "manual make prod-local run, curl, and built-bundle grep against a real local Supabase stack, this rev"
  - claim: full-regression-pass-green
    state: SHIPPED
    commit: profrod-site@c441ccf
    check: "`git diff --stat` (pre-commit) confirmed exactly 2 files changed (AuthProvider.tsx, AuthProvider.test.tsx), zero content/ files touched. `make lint` -> exit 0, no output (zero-warning gate). `make typecheck` -> 433 files, 0 errors, 0 warnings, 139 pre-existing hints (all unrelated deprecation notices in other views, none touching this rev's files). `make test` -> 301 passed, 36 files (was 297 before this rev per SOW-6's own count; net +4, matching the new AuthProvider.test.tsx tests exactly). `make render-check` on `/` -> HTTP 200, real render confirmed. `ROUTE=/courses/zeo-itam-autumn-2026/lesson/01-meeting-the-tool make render-check` (a representative lesson page carrying the full island tree, including AuthProvider via IslandProviders.tsx) -> HTTP 200, real render confirmed. Both render-check runs started and tore down their own owned dev server, no residue."
    gate: "make lint + make typecheck + make test + make render-check (2 routes), all run directly this rev"
  - claim: git-discipline-explicit-pathspec-no-bypass
    state: SHIPPED
    commit: profrod-site@c441ccf
    check: "`git add src/contexts/auth/AuthProvider.tsx src/contexts/auth/AuthProvider.test.tsx` — explicit pathspec, never `-A`/`.`. Rebase check: `git fetch origin` then `git log --oneline origin/main -10` compared against local `main` before starting — local was already 2 commits ahead of origin/main (7752a95 RULING-206, 6930935 RULING-207, both siblings of this stream landed this session) with a clean working tree, so no rebase was needed; this rev's commit (c441ccf) sits directly on top of both, confirmed via `git log --oneline -3` after commit. Pre-commit hooks ran (image optimization, content-lint) and passed; `--no-verify` never used. `git status --porcelain` clean after commit except the two intended files, which are now committed."
    gate: "git log/status/diff run directly this rev, before and after commit"
---

# SOW — local-dev-resilience — Rev g (SOW-07: AuthProvider's unguarded sign-in/sign-out calls fail soft, RULING-208 shipped)

Cites `profrodai/RULING-208` (this rev's own charter, ACKNOWLEDGED by this citation — was
`NOT-YET-CITED` at boot) and, unchanged and re-verified as regression, `profrodai/RULING-068`
(the mount-effect fail-open fix this rev extends without touching), `profrodai/RULING-070`
(`render-check`, re-run green), `profrodai/RULING-071` (`make dev`/`make prod-local`'s two-mode
split, both directly exercised this rev), `profrodai/RULING-206` (`/api/capture`'s separate,
already-shipped server-side fix — unrelated file, unrelated bug class, not re-opened), and
`profrodai/RULING-207` (ProfRod pose aliases — unrelated file, landed as a sibling stream this
session, built on top of without collision). Supersedes SOW-6
(`local-dev-resilience-SOW-6-profrod-pose-aliases-shipped.md`, `n:6`).

## 0 — The gap this rev closes, restated from the ruling

RULING-206 fixed a real bug (`/api/capture`'s unhandled server-side throw) but the operator
directly corrected that it was not the cause of the actual symptom reported: `make dev` rendering
"a super static site... disables all javascript... can't navigate through the site." RULING-208
re-diagnosed, confirmed by direct read this session: `AuthProvider.tsx` has three call sites for
`getSupabaseBrowserClient()` (a function that throws by design when
`PUBLIC_SUPABASE_URL`/`PUBLIC_SUPABASE_ANON_KEY` are unset — guaranteed under `make dev`, per
RULING-071). One (the mount `useEffect`) was already fixed under RULING-068. Two — `signInWithProvider`
and `signOut` — were completely unguarded, and both are triggered by a real user click rather than
a passive mount. Because `IslandProviders.tsx`'s `IslandErrorBoundary` wraps the entire provider
tree (confirmed by reading that file's own comment this session, and again this rev), an uncaught
throw from either function can take down every island on the page, not just the one button
clicked — the actual mechanism behind "disables all javascript."

## 1 — The fix, exactly as landed (`profrod-site@c441ccf`)

Both `signInWithProvider` and `signOut` in `src/contexts/auth/AuthProvider.tsx` now wrap
`getSupabaseBrowserClient()` in try/catch, matching the style of the mount effect's own
already-correct pattern (read in full before writing, deliberately not reinvented):

- **`signInWithProvider`**: on catch, no network call is attempted; a clean, distinguishable error
  (`new Error("Sign-in is unavailable in this environment.")`) is thrown, which `AuthModal.tsx`'s
  own pre-existing `catch { setError("Something went wrong. Please try again."); setPending(null); }`
  block already handles safely — confirmed this is sufficient rather than inventing new UI, per
  the ruling's own instruction to complete the safe path AuthModal already has, not build a new one.
- **`signOut`**: on catch, treated as a safe no-op (a bare `return;`, no throw) rather than a
  re-thrown error — the stream's own call, per RULING-208 s2 item 4, reasoned directly in the code
  comment: the mount effect already fails open to a signed-out state (`user`/`session` stay `null`)
  whenever Supabase is unconfigured, so a sign-out request in that same state is asking to reach a
  state the visitor is already in; surfacing an error would tell the user something failed when
  nothing meaningfully did.
- Both catch branches add an `import.meta.env.DEV`-gated `console.warn`, same clarity and style as
  the mount effect's own existing warning, naming `make prod-local` as the way to exercise the real
  path.
- `getSupabaseBrowserClient()` itself is untouched — `git diff --stat
  src/lib/supabase/browserClient.ts` produced no output. This is a call-site fix only, per
  RULING-208 s3's explicit non-authorization of touching the shared constructor's throw contract.

## 2 — Verification: real click-driven, not a code read or server log (RULING-208 s4)

`AuthModal.tsx`'s own header comment states no live route renders it yet. RULING-208 s4 requires
confirming this directly rather than trusting the comment — done this rev: `grep -rn "AuthModal"
src/ --include="*.tsx" --include="*.ts" --include="*.astro"` and a second grep for
`signInWithGithub|signInWithGoogle|useAuth\b` across the whole `src/` tree. The only JSX usage of
`<AuthModal` anywhere in `src/` is inside this rev's own new test code; every other match is a
comment or the unrelated `SubscriberGateModal` (a pre-existing, different modal for the Kit lead
funnel). Every real `useAuth()` consumer (`Lesson.tsx`, `useReportCard.ts`, `useCourseResume.ts`,
`Checkpoint.tsx`) reads only `user`/`isLoading`, never the three functions this rev touches.
Confirmed: nothing reachable exercises this code path today.

Per RULING-208 s4's own named fallback for exactly this situation, built the equivalent-rigor
harness: extended `src/contexts/auth/AuthProvider.test.tsx` with a new `describe` block that
mounts `AuthProvider` wrapping a REAL `<AuthModal/>` (imported directly, not mocked) plus a
sibling island — composed exactly as `IslandProviders.tsx` actually does (`AuthProvider` wraps the
whole tree, not just the modal) — and fires a REAL `fireEvent.click` on the actual rendered
"Continue with GitHub" button, not a direct function call on `signInWithProvider`.

**The regression test** (Supabase-unconfigured mock shape, byte-identical throw to the real
`browserClient.ts` error): after the click —
- The exact pre-existing `AuthModal` error text ("Something went wrong. Please try again.")
  appears — the contained, visible error RULING-208 requires, produced by AuthModal's own
  unmodified catch block, now actually reached.
- Both provider buttons are re-enabled (`pending` cleared) — the modal did not get stuck or
  crash.
- A sibling island under the same `AuthProvider` (a plain counter button) still responds to a
  real click and updates its own text — the direct stand-in for "other page interactivity is
  unaffected," and the strongest available proof `IslandErrorBoundary` was never reached (nothing
  propagated far enough to trip it, because nothing escaped `AuthProvider` uncaught).
- `mockSignInWithOAuth` (the Supabase network-call stand-in) was never called — no network request
  was attempted, per the operator's own instruction.

A parallel test for `signOut()` confirms the same shape: the caller's own promise resolves (no
rejection propagates), and `mockSignOut` is never called.

**Two control-case tests** (Supabase configured, no throw) confirm the dev-only branches are
correctly NOT taken when a real client is available: `mockSignInWithOAuth` is called exactly once
with `{provider: "github"}` and no dev-only error text appears; `mockSignOut` is called exactly
once on a `signOut()` click. This is the unit-level proof of the `make prod-local` shape, re-proved
at the integration level next.

`npx vitest run src/contexts/auth/AuthProvider.test.tsx` → 6 passed (was 2 before this rev; net
+4: two RULING-208 click-driven regression tests plus two control-case tests).

## 3 — Real `make prod-local` re-verification (RULING-208 s4 item 3)

Local Supabase was already running this session — confirmed via `docker ps` (12 containers, 6
hours healthy) and `npx supabase status -o env` (real `127.0.0.1:54321`/`54322`/`54323`
endpoints). Ran `make prod-local` for real, not re-cited from a prior rev: a genuine `astro build
--config astro.config.local-ssr.mjs` completed in 9.76s, the server started on `:4322`, and printed
the real banner:

```
✓ POINTED AT LOCAL SUPABASE ONLY: http://127.0.0.1:54321
  This process never touches supabase.com or any Cloud project.
```

Confirmed serving with a real `curl -s -o /dev/null -w "%{http_code}"` → `200`, and the real page
`<title>` present in the response body. Went beyond an HTTP-status inference: grepped the actual
built client bundle for the island providers
(`dist-local-ssr/client/_astro/IslandProviders.*.js`) and found the real local Supabase URL
(`http://127.0.0.1:54321`) compiled directly into it — direct proof `getSupabaseBrowserClient()`
will construct successfully in a real browser under this mode, meaning this rev's new catch
branches are unreachable dead code here, matching both RULING-208 s4 item 3's explicit requirement
and this rev's own control-case unit tests. Server process killed by PID after confirmation;
`lsof -i :4322` confirmed the port free afterward.

## 4 — What this rev does not claim

Does not touch `getSupabaseBrowserClient()`'s own throw-when-unconfigured contract — confirmed
zero diff. Does not touch the mount `useEffect` (already correct under RULING-068) — confirmed by
reading the diff directly, the only changes are inside `signInWithProvider` and `signOut`. Does not
add any new UI, mocked success state, or fake sign-in — `AuthModal`'s existing error surface is
confirmed sufficient and reused as-is, per the ruling's own instruction not to invent a new
mechanism. Does not wire `AuthModal` into any live route — that remains Batch 4's scope (the pilot
course), not this ruling's or this stream's. Does not re-touch `/api/capture.ts` or any part of
RULING-206's own scope. Does not run `make gates`/`make verify` this rev — RULING-208's own
verification list does not ask for them, and SOW-6 already established that pattern (charter-scoped
verification, not blanket re-running every gate every rev) for a ruling whose own ask is narrower.

## 5 — Full regression pass, run for real, this rev

`git diff --stat` (pre-commit) confirmed exactly 2 files changed
(`src/contexts/auth/AuthProvider.tsx`, `src/contexts/auth/AuthProvider.test.tsx`), zero `content/`
files touched. `make lint` → exit 0, no output (zero-warning gate). `make typecheck` → 433 files, 0
errors, 0 warnings, 139 pre-existing hints (unrelated deprecation notices scattered across other
views — `Github` icon rename, `FormEvent` type location, `document.execCommand` — none touching
this rev's two files, confirmed by reading the full hint list). `make test` → 301 passed, 36 files
(was 297 per SOW-6's own count; net +4, matching the new tests exactly).

`make render-check` on `/` → HTTP 200, real render confirmed (`<title>Prof Rod | The School for
Zero-Employee Organizations</title>`, chrome markers present). `ROUTE=/courses/zeo-itam-autumn-2026/lesson/01-meeting-the-tool
make render-check` (a representative lesson page carrying the full island tree, including
`AuthProvider` via `IslandProviders.tsx`) → HTTP 200, real render confirmed. Both runs started and
tore down their own owned dev server; no port residue afterward.

## 6 — Git discipline

`git fetch origin` + `git log --oneline origin/main -10` compared against local `main` before
starting: local was already 2 commits ahead of `origin/main` (`7752a95` RULING-206's
already-shipped `/api/capture` fix, `6930935` RULING-207's already-shipped pose-alias fix, both
sibling revs of this same stream landed earlier this session) with a clean working tree — no
rebase needed, this rev's commit builds directly on top of both. `git add
src/contexts/auth/AuthProvider.tsx src/contexts/auth/AuthProvider.test.tsx` — explicit pathspec,
never `-A`/`.`. Pre-commit hooks ran (image optimization, content-lint) and passed; `--no-verify`
never used. Commit: `c441ccf`. `git status --porcelain` clean afterward except the two now-committed
files.

## 7 — Carry-forward / resume pointer

`restaufwand` is empty for this stream's own six charters (`RULING-068`, `RULING-070`,
`RULING-071`, `RULING-206`, `RULING-207`, `RULING-208`) — all shipped, most recently this rev.
`AuthModal.tsx` remains unreached by any live route (re-confirmed by grep this rev, not assumed) —
when Batch 4 wires a real sign-in surface, the click-driven test pattern this rev built in
`AuthProvider.test.tsx` should be re-run against the real route too, in addition to (not instead
of) the synthetic composition used here. Unrelated, pre-existing, not this rev's scope: the
`check-social-cards` finding SOW-2/SOW-5 already logged against a different stream's
`zeo-itam-autumn-2026` content. Carried forward unchanged: the `@astrojs/node` version pin, the
pre-existing `Astro.request.headers` build warning, `IslandErrorBoundary`'s own `componentDidCatch`
behavioral test still untested directly (this rev proves the boundary is never REACHED for this bug
class instead, the stronger claim RULING-208 actually asked for).

If a fresh Claude resumes this stream: read this SOW, then SOW-6, SOW-5, SOW-4, SOW-3, SOW-2,
SOW-1, in that order. Run `make lint`/`make typecheck`/`make test` and `npx vitest run
src/contexts/auth/AuthProvider.test.tsx` directly to confirm `c441ccf` (or later) is still green
before assuming anything about current state — this session found two other streams' commits
already landed on this same branch when it started, and a future resumption should expect the same
possibility.

LOCAL-DEV-RESILIENCE-AUTH-PROVIDER-FAILS-SOFT-SHIPPED-7
