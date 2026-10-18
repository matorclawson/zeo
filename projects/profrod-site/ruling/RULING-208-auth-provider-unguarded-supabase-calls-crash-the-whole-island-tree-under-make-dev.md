---
ruling: "208"
title: "RULING-206 diagnosed the wrong crash: /api/capture's server-side throw was real but not what breaks navigation. The actual site-wide 'no JavaScript works' symptom is AuthProvider.tsx's signInWithProvider() and signOut() calling getSupabaseBrowserClient() completely unguarded — one uncaught throw inside a provider takes the whole IslandProviders tree down with it. Fix: wrap both, fail open to a clear, contained, user-visible error — modals keep opening, buttons keep responding, no network call is ever made against an endpoint that cannot answer locally"
authority: master
scope: stream:local-dev-resilience
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: "operator, in-session, 2026-08-20: 'make dev renders a super static site on astro that is unusable, it seems it disables all javascript and i can't navigate through the site, this is not the solution! the modals should still fire, but we should just not send data out to endpoints that don't exist, we should just pass the cookies, etc!'"
created: 2026-08-20
updated: 2026-10-08
landing_commit: self
binds: [local-dev-resilience, master]
genre: ruling
conformance: "under make dev, clicking a sign-in button (or anything reaching AuthProvider's signInWithProvider/signOut) never crashes the island tree or makes the page unresponsive — the modal stays open, other UI stays interactive, a clear inline error appears where the user clicked, and no network request is attempted against Supabase; real production and make prod-local (where Supabase IS configured) are completely unaffected, the real OAuth flow there is untouched"
---

# RULING-208 — the crash was real, the diagnosis in RULING-206 wasn't the whole story

**Created:** 2026-08-20 · **Status:** `ACTIVE` · **Genre:** ruling (correction/extension of scope,
not a reversal — `RULING-206`'s own finding about `/api/capture` stands, it was just not the cause
of the operator's actual, worse symptom).

Cites: `RULING-206` (this ruling's direct predecessor — its `/api/capture` server-side fix is real
and still owed, unchanged; this ruling adds the missing client-side half of the same class of bug)
· `RULING-068` (the original fail-open discipline this file's own header comment already documents
as its root-cause fix — that fix covered the passive `useEffect` at line 63, this ruling covers two
call sites the original fix did not reach) · `src/components/IslandProviders.tsx` (confirmed this
session: `IslandErrorBoundary` wraps the entire provider tree, "providers included" per its own
comment — meaning an uncaught throw inside ANY provider's exposed callback, not just its mount
effect, can unmount everything downstream of it, matching the operator's own "disables all
javascript" symptom exactly).

## 0 — THE OPERATOR'S OWN CORRECTION, TAKEN AT FACE VALUE

The operator's own diagnosis is right and this ruling adopts it directly: **"the modals should
still fire, but we should just not send data out to endpoints that don't exist, we should just pass
the cookies, etc."** That is precisely the fix below — not "disable Supabase-dependent UI in dev,"
not "fake a successful response," but "let the interaction happen, contain the failure to exactly
the part that cannot work locally, never let it propagate to the page."

## 1 — WHAT WAS ACTUALLY WRONG, CONFIRMED BY DIRECT READ THIS SESSION

`src/contexts/auth/AuthProvider.tsx` has three call sites for `getSupabaseBrowserClient()`
(a function that throws by design when `PUBLIC_SUPABASE_URL`/`PUBLIC_SUPABASE_ANON_KEY` are unset —
exactly the guaranteed state under `make dev`, per `RULING-071`):

1. **Line 63, inside the mount `useEffect`** — already correctly wrapped in try/catch, already
   fails open to a signed-out state, per this file's OWN comment citing `RULING-068 local-dev-
   resilience SOW-1`'s original root-cause fix. This one was never broken.
2. **Line 117, inside `signInWithProvider`** — **completely unguarded.** Any UI that calls
   `signInWithGithub()`/`signInWithGoogle()` (both thin wrappers around this) triggers an uncaught
   throw the instant a real click reaches it.
3. **Line 147, inside `signOut`** — **completely unguarded**, same shape.

Because `IslandProviders.tsx` wraps its entire tree in one `IslandErrorBoundary`, and because these
two functions are exposed through `AuthContext` to potentially many consumers across the page (not
just one isolated button), an uncaught throw from either one is exactly the kind of failure that
can take down more of the page's interactivity than the one button that was clicked — matching the
operator's own observed symptom ("can't navigate through the site," "disables all javascript") far
better than a server-side log line ever could. `RULING-206`'s `/api/capture` finding remains a real,
separate bug (a raw stack trace in the server log is still worth fixing) but it does not explain a
client-side, whole-page interactivity failure, because that endpoint's failure is server-side only
and was already being caught safely by whatever called it (per RULING-206's own s0, the error never
reached the browser as an uncaught exception — the terminal showed it, the page still rendered
200). This ruling corrects that gap in diagnosis, not the fact that RULING-206's own fix is worth
shipping too.

## 2 — THE FIX

Both `signInWithProvider` and `signOut` in `AuthProvider.tsx` gain the same discipline the mount
effect already uses, adapted for a function a user actively triggers (not a passive mount):

1. **Wrap the `getSupabaseBrowserClient()` call in try/catch**, same pattern as line 61-76.
2. **On catch: do not attempt any network call.** This is the operator's own "don't send data out
   to endpoints that don't exist" instruction, applied precisely — no fetch, no Supabase call, no
   fallback request to anything.
3. **Surface a real, contained, user-visible error through the EXISTING error-reporting path each
   caller already has** — `AuthModal.tsx`'s own `catch { setError(...) }` block (confirmed present,
   reading that file this session) is already exactly the right shape for this: `signInWithProvider`
   re-throwing a clear, catchable error (e.g. `new Error("Sign-in is unavailable in this
   environment.")`, or a distinguishable error the caller can pattern-match if a nicer local-dev
   message is wanted) is caught by `AuthModal`'s existing `catch` block, which already sets a
   visible error string and clears `pending` — the modal STAYS OPEN, other buttons STAY
   interactive, nothing crashes. This is not a new error-handling mechanism; it is completing a
   safe path AuthModal already has, that AuthProvider was breaking by throwing before AuthModal's
   own try ever got a chance to catch it.
4. **`signOut`** follows the same shape — catch locally, do not call Supabase, surface (or
   silently no-op, since "sign out" with no real session to sign out of is arguably not worth an
   error at all — the stream's own call, stated with reasoning) rather than throwing uncaught into
   whatever called it.
5. **`import.meta.env.DEV`-gated console diagnostic**, same pattern as the mount effect's own
   `console.warn`, so a developer sees a clear, expected line in the browser console — not a stack
   trace framed as a crash, but a clearly-labeled "this is expected under make dev" message.

## 3 — WHAT THIS DOES NOT AUTHORIZE

Does not touch real production or `make prod-local` behavior — both have real
`PUBLIC_SUPABASE_URL`/`PUBLIC_SUPABASE_ANON_KEY` configured, `getSupabaseBrowserClient()` never
throws there, none of this branch ever executes, the real OAuth flow is completely unaffected. Does
not change `getSupabaseBrowserClient()`'s own throw-when-unconfigured contract (same principle as
`RULING-206` s2 for the server-side client — the shared constructor keeps its loud-throw default,
individual call sites decide how to handle it). Does not add a fake/mocked successful sign-in under
`make dev` — the operator's own instruction is explicit that the interaction should fail honestly
and visibly, contained, not pretend to succeed. Does not touch `RULING-206`'s own `/api/capture`
fix, which remains separately owed and correct as scoped.

## 4 — VERIFICATION OWED, AND IT MUST BE A REAL BROWSER TEST THIS TIME

**Server logs and `render-check`'s HTTP-200-plus-title check are NOT sufficient evidence for this
ruling** — they already looked clean while this exact bug was live, which is precisely how it went
unnoticed. The stream must confirm, via an actual browser-driven check (Playwright/similar, or a
manually-documented real click sequence with before/after screenshots or console output) under a
real `make dev`:

1. Open any page with sign-in UI reachable, click through to trigger `signInWithProvider` (or
   `signOut` if that's the only reachable path today — the header comment on `AuthModal.tsx` notes
   no route currently renders it; if genuinely nothing reachable exercises this code path yet,
   the stream states that plainly and tests by direct function invocation/a temporary harness
   instead of a real click, naming the gap rather than skipping verification).
2. Confirm: no uncaught exception in the browser console framed as a crash: the page remains fully
   interactive after the click (other buttons/links/navigation still work); a clear, contained
   error is visible where appropriate; no network request appears in the browser's network panel
   for a Supabase auth endpoint.
3. Confirm the SAME interaction under `make prod-local` (real local Supabase) still genuinely
   attempts the real OAuth flow, unaffected by this fix's dev-only branch.

*A modal that dies quietly is worse than one that shows an honest "can't do this right now" —
the operator asked for the second, and that's what this build is."*

— PROFROD Master, 2026-08-20, correcting my own incomplete diagnosis, at the operator's direct
instruction.
