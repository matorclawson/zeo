---
ruling: "206"
title: "The one deliberate write seam (/api/capture) still throws a raw, unhandled error under make dev when a lesson page's AuthModal fires a background capture call — fixed to fail soft with a clear, expected local-dev response, while keeping the loud throw everywhere Supabase should genuinely be configured"
authority: master
scope: stream:local-dev-resilience
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: "operator, in-session, 2026-08-20: pasted a real make dev terminal log showing [ERROR] getSupabaseServerClient on a lesson route, asked whether courses/lessons need to be force-enabled locally, or whether there's a more elegant fix"
created: 2026-08-20
updated: 2026-10-08
landing_commit: self
binds: [local-dev-resilience, master]
genre: ruling
conformance: "under make dev, hitting /api/capture (directly or via AuthModal's background call from a course/lesson page) never prints an unhandled stack trace to the terminal and never surfaces a raw 500 to the browser — it returns a clear, deliberate response identifying itself as a local-dev, no-Supabase state; the identical route under make prod-local or real production still throws/fails loudly exactly as RULING-201 SS7's SEAM RULE requires, unchanged; render-check and the existing verify-dev-isolation check both re-confirmed green"
---

# RULING-206 — the seam should announce itself locally, not crash into the terminal

**Created:** 2026-08-20 · **Status:** `ACTIVE` · **Genre:** ruling (charter, small and scoped).

Cites: `RULING-068` (fail-open behavior for READS — page renders, session resolution — established
as the standing local-dev contract this ruling extends to one specific WRITE endpoint, not
duplicates) · `RULING-071` (the guaranteed-Supabase-free `make dev` mode this endpoint's current
behavior quietly violates the spirit of, even though no ruling required it to) · `src/pages/api/
capture.ts`'s own header comment (RULING-201 SS7's SEAM RULE: "the client never writes Kit or a
trusted table directly... this endpoint is that seam") — the loud-throw design in `getSupabase-
ServerClient()` was deliberate and correct for real, configured environments; this ruling does not
reverse that reasoning, it scopes it.

## 0 — WHAT ACTUALLY HAPPENED (confirmed by direct trace this session, not assumed)

The operator pasted a real `make dev` terminal log: a lesson page (`/courses/zeo-itam-autumn-2026/
lesson/03-lab-the-needle-in-xolos-ledger`) returned a clean `HTTP 200` — **the page itself rendered
correctly, this was never a gating or content-visibility bug.** Separately, an `[ERROR] getSupabase-
ServerClient: SUPABASE_URL and SUPABASE_SERVICE_ROLE_KEY must both be set` line appeared, traced
this session to exactly one call site: `src/pages/api/capture.ts`, reached via `AuthModal.tsx`'s
background POST. That endpoint's `getSupabaseServerClient()` throws BY DESIGN when unconfigured —
correct behavior for a real write path where a silent failure would hide a genuine problem — but it
was never scoped to distinguish "genuinely misconfigured production" from "this is `make dev`,
where the guaranteed-Supabase-free mode (`RULING-071`) makes an unconfigured Supabase the EXPECTED,
deliberate state, not an error."

**The operator's own question, answered directly:** no, courses/lessons do not need to be
force-enabled locally, and this is not a gating problem at all — gating already works correctly
(confirmed: the page rendered, `isPreview`/content-visibility logic never touched Supabase). The
fix is scoped to the one write endpoint that legitimately needs to know the difference between "no
Supabase because this is local dev" and "no Supabase because production is broken."

## 1 — THE FIX: /api/capture DETECTS make dev'S OWN DELIBERATE STATE, RESPONDS ACCORDINGLY

`src/pages/api/capture.ts` gains a check, before calling `getSupabaseServerClient()`, for the same
signal `RULING-071`'s own `make dev` recipe already establishes — the four Supabase env vars
unconditionally emptied on that target's own `npm run dev` invocation (`DEV_SUPABASE_UNSET`,
confirmed present in the `Makefile` this session). If `SUPABASE_URL`/`SUPABASE_SERVICE_ROLE_KEY`
are absent AND the process is running in Astro's own `dev` mode (`import.meta.env.DEV`, the
standard Vite/Astro flag — not a new one this ruling invents), the endpoint:

1. **Logs one clear, single-line, expected message** to the server console — not a raw stack
   trace — something in the shape of `[capture] local dev: no Supabase configured (expected under
   make dev, RULING-071) — request accepted, not persisted`. A developer scanning the terminal
   should immediately recognize this as normal, not alarming.
2. **Returns a real, honest HTTP response to the caller** — not a 500, not a silent 200 pretending
   the capture succeeded. A `202 Accepted` (or `200` with a body explicitly marking
   `persisted: false, reason: "local-dev-no-supabase"`) is the right shape: the request was
   received and handled correctly for what it is, the write genuinely did not happen, and the
   caller (or a developer inspecting network traffic) can tell the difference — this is the same
   "honest, distinguishable response" discipline the endpoint's own header comment already applies
   to the Kit-mirror-failure case, extended to this new case rather than inventing a different
   philosophy.
3. **Never touches `getSupabaseServerClient()` at all in this branch** — the throwing constructor
   is not called, not caught, not swallowed. This is a branch taken BEFORE that call, not a
   try/catch wrapped around it — keeping the constructor's own loud-throw contract completely
   intact for every caller that isn't this one, newly-scoped early return.

## 2 — WHAT STAYS EXACTLY AS IT WAS (the scope fence)

**Real production** (Vercel, real Supabase Cloud credentials): `import.meta.env.DEV` is false,
this branch never triggers, `getSupabaseServerClient()` throws exactly as it does today if
somehow misconfigured — a genuine production misconfiguration must still fail loudly, per RULING-
201 SS7's own reasoning, unchanged.

**`make prod-local`** (RULING-071's real-rehearsal mode, real local Supabase stack wired in):
`SUPABASE_URL`/`SUPABASE_SERVICE_ROLE_KEY` ARE set (to the local stack's real values, per
`prod-local.mjs`'s own env-population step) — this branch's own condition (vars absent) is false,
so `/api/capture` behaves exactly as production would: a genuine write against local Supabase,
unchanged. This is the whole point of `prod-local` existing (RULING-071 SS2) and this ruling does
not touch it.

**Every other Supabase call site** (`browserClient.ts`, `serverClient` — wait, this file itself is
`serverClient.ts` — `ssrServerClient.ts`, `resolveSession.ts`): untouched. Their existing
`RULING-068` fail-open behavior for reads is unchanged, unrelated to this write-path fix.

**`getSupabaseServerClient()`'s own throw, for any OTHER future caller**: unchanged. This ruling
scopes the new soft-fail branch to `/api/capture.ts`'s own request handler, not to the shared
constructor — a future server route reaching `getSupabaseServerClient()` directly still gets the
loud throw unless it explicitly adds the same dev-mode check, which is the correct default (most
future write endpoints SHOULD throw loudly; `/api/capture` earns the exception because it's reached
passively from page-load-adjacent UI, not a deliberate user action expecting a durable result).

## 3 — WHY THIS AND NOT THE ALTERNATIVE (force-enabling gating locally)

Named because the operator asked it directly. Force-enabling all courses/lessons under `make dev`
was considered and rejected: it would launder over a REAL signal (whether `isPreview`/gating logic
itself works) in exchange for silencing an error that was never actually about gating at all — the
page already rendered correctly. That path also directly contradicts this program's own standing
principle (this session, repeatedly) that `make dev` should let you catch REAL bugs fast, not hide
them behind a permissive local-only mode — the elegant fix is narrower and fixes the actual thing
that's wrong (an endpoint that doesn't know its own caller is running in an expected no-Supabase
mode), not the thing that merely LOOKED wrong (gating, which was fine).

## 4 — VERIFICATION OWED

`make render-check` on the same lesson route, confirming the page (already known-good) stays green.
A direct manual/scripted hit on `/api/capture` under `make dev` (POST with a plausible body, no
Supabase configured) confirming: no unhandled stack trace in the server log, a clean expected log
line instead, a real distinguishable HTTP response (not a 500) to the caller. The existing `make
verify-dev-isolation` check (`RULING-071`) re-run green — this fix must not weaken or bypass that
isolation guarantee, only add honest handling on top of the state it already guarantees. `make
prod-local`'s own existing faithful-rehearsal proof (SOW-4's side-by-side curl comparison) re-run
once more to confirm `/api/capture` still behaves as a real write under that mode, unaffected.

## 5 — WHAT THIS RULING DOES NOT AUTHORIZE

Does not change any gating/`isPreview` logic — confirmed working correctly, not touched. Does not
add a try/catch around `getSupabaseServerClient()` inside `/api/capture.ts` (the fix is an early
branch before the call, per s1.3, keeping the constructor's contract intact) or anywhere else. Does
not change `getSupabaseServerClient()`'s own throw behavior for any other current or future caller.
Does not touch Kit-mirror handling, the captures table schema, or any other part of `/api/
capture.ts` beyond the new early branch. Does not lower any existing gate or gate-check.

*A write endpoint that throws when misconfigured is doing its job. The bug was never the throw —
it was that `make dev`'s own deliberate, guaranteed state looked exactly like misconfiguration to
an endpoint that had no way to tell the two apart.*

— PROFROD Master, 2026-08-20, at the operator's direct instruction.
