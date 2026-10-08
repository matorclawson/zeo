---
ruling: 070
title: "make dev already fails open with no Supabase configured (RULING-068), but nothing turns that into a FAST render-check loop - one command that starts dev, waits for ready, hits the page, confirms it actually rendered (not just HTTP 200), reports pass/fail, and tears itself down, usable identically by the operator and by a Claude session with no manual curl/background-process dance"
authority: master
scope: program:profrod-site
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: "operator, in-session, 2026-08-20: we need to check make dev locally without Supabase, and Claude needs a way to render/verify it itself without being bound to Supabase, we need very fast feedback loops"
created: 2026-08-20
updated: 2026-10-08
landing_commit: self
binds: [local-dev-resilience, master]
genre: ruling
conformance: "a single documented make target starts the dev server, waits for real readiness, confirms actual page content (not just an HTTP status), reports pass/fail, and exits cleanly whether or not Supabase/.env exist"
---

# RULING-070 — a fast, zero-dependency render-check loop, for the operator and for Claude alike

**Created:** 2026-08-20 · **Status:** `ACTIVE` · **Genre:** ruling (doubles as charter, per this
session's own standing precedent).

Cites: `RULING-068` (the prior fix — `make dev` already renders correctly with no `.env`/Supabase,
confirmed independently by this Master this session via `curl`) · `local-dev-resilience-SOW-2`
(the fix this ruling extends, not repeats) · `Makefile`'s existing `dev`/`dev-preflight`/`preview`
targets (read this session — no target currently automates start-wait-check-teardown).

## 0 — WHAT'S ALREADY TRUE, AND WHAT'S STILL MISSING

`RULING-068`'s fix landed and is real: `make dev` with zero `.env` file renders the full site
today — verified directly this session (`curl` against a backgrounded `npm run dev`, `HTTP 200`,
real page content, not a blank page). **That problem is solved.** What the operator is naming now
is different: there is no ONE-COMMAND way to actually EXERCISE that fact. Checking it right now
requires manually backgrounding the dev server, sleeping an arbitrary guess at how long startup
takes, curling a URL, checking the response by hand, and remembering to kill the process —
exactly the improvised sequence this Master had to hand-build earlier this session to verify the
`RULING-068` fix in the first place. **That improvisation is the gap.** A fast feedback loop
means removing the improvisation, not re-proving the underlying fix again.

## 1 — THE ONE DELIVERABLE: `make render-check` (or an equivalently-named target)

A single `make` target that, unconditionally and without requiring `.env` or Supabase:

1. **Starts** the dev server (or reuses one already running on `DEV_PORT` — check first, don't
   collide with a session the operator already has open).
2. **Waits for real readiness**, not a fixed sleep — poll the port/health signal until the server
   actually answers or a bounded timeout is hit (a few seconds is plenty per this session's own
   measured ~500ms Astro dev startup; the timeout exists so a genuinely broken server fails fast
   and loud instead of hanging forever).
3. **Hits the page and checks CONTENT, not just status.** An `HTTP 200` on an error boundary's own
   fallback page is still 200 — per this session's own root-cause chain (`RULING-068`), the exact
   failure mode was a page that still returned successfully while rendering almost nothing. The
   check must assert something structural is present (a real `<title>`, a nonzero count of
   `<nav>`/`<main>`/`<article>` tags, whatever the site's own chrome guarantees on every route —
   the stream's own call on the right assertion, grounded in what `IslandErrorBoundary`/chrome
   always emit) — not merely that a response arrived.
4. **Reports pass/fail in one unambiguous line** — exit 0 on a genuine render, nonzero with a
   named reason on failure (timeout, non-200, missing structural marker), so both a human glancing
   at output and an agent parsing an exit code get the same clear signal.
5. **Tears itself down** — if this target started the dev server, it stops it; if it reused an
   already-running one, it leaves that alone (never kill a session the operator didn't ask this
   target to manage).

**Runs identically with and without `.env`/local Supabase.** The whole point is proving the
`RULING-068` fail-open guarantee holds, every time, in one command — not requiring Supabase to be
running to check that the site works WITHOUT it.

## 2 — WHY THIS MATTERS FOR A CLAUDE SESSION SPECIFICALLY, NAMED EXPLICITLY

The operator named this for both sides: themselves, checking locally, AND any Claude (this Master,
a spawned stream, a future session) that needs to verify a change actually renders before claiming
it does. Every verification this session performed on a live render (the `RULING-068` fix, both
courses' pages) was hand-built ad hoc, each time, with a manually-chosen sleep duration and a
manually-written curl call — real, honest verification, but SLOW to construct and easy to get
subtly wrong (a `sleep` too short reads a not-yet-ready server as broken; forgetting to kill the
background process leaks it). **A stable target removes the improvisation tax from every future
render check, not just today's.** This is squarely the kind of thing `CLAUDE.md`'s own governing
metric names directly: "anything that reduces the operator's per-issue manual time is ON the
critical path" — and by extension, anything that reduces a Claude session's own per-check
improvisation cost is the same category of win, because that cost is paid by every future session
that needs to verify a render, not just this one.

## 3 — WHAT THIS RULING DOES NOT AUTHORIZE

Does not re-open or re-litigate `RULING-068`'s own fix — that work is done, verified, landed. Does
not require Supabase, Docker, or any external service to be running as a PRECONDITION of this
check succeeding — that would defeat the entire point. Does not replace `make verify`'s own real
gate (build, lint, test, the full contract) — this is a narrower, faster, render-specific check for
exactly the "does the page actually show something" question, meant to run in seconds during
active development, not as a substitute for the full pre-commit/pre-push gate. Does not authorize
touching production Supabase or any deploy step.

## 4 — SEATING

The Master seats this on `local-dev-resilience` (the stream that already owns `RULING-068`'s fix
and the Makefile's dev-loop targets) rather than opening a new stream — this is a direct, small
extension of work already in that stream's own lane, not a new investigation. Its SOW cites this
ruling by number. Self-lint before filing, `make verify` (or the relevant subset) before any
commit, same as every other stream tonight.

*The fix means the page renders without Supabase. The loop means anyone — human or Claude — can
prove that in one command instead of building the proof by hand every time.*

— PROFROD Master, 2026-08-20, at the operator's direction.
