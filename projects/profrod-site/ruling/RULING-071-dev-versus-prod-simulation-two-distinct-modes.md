---
ruling: 071
title: "Two distinct, named local modes, not one mode that happens to tolerate both states - make dev is GUARANTEED Supabase-free (ignores any Supabase values even if .env has them, so it is always fast and never silently depends on a database), and a new make prod-local (or equivalent) wires the local Supabase stack plus a real production BUILD and serves it, so the operator can inspect actual shipped content (like a newly-landed course) at full production fidelity without touching supabase.com"
authority: master
scope: program:profrod-site
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: "operator, in-session, 2026-08-20: make dev that is purely local and no supabase, and make prod that is for having a local supabase connection and simulates the exact website as it would be live on server"
created: 2026-08-20
updated: 2026-10-08
landing_commit: self
binds: [local-dev-resilience, master]
genre: ruling
conformance: "make dev renders with zero Supabase reachability even when a real .env with live credentials is present (proven by a test that sets real-looking values and confirms dev mode never attempts a connection), and a new prod-local-shaped target runs an actual production build against the local Supabase stack and serves it, both documented in make help"
---

# RULING-071 — dev is always local-only; a new mode simulates production for real

**Created:** 2026-08-20 · **Status:** `ACTIVE` · **Genre:** ruling (charter, per this session's own
standing precedent).

Cites: `RULING-068` (the fail-open fix — necessary but not sufficient for this ask, see s0) ·
`RULING-070` (`render-check`, the verification tool this ruling's own new target should also be
checkable with) · `Makefile`'s existing `dev`/`build`/`preview`/`supabase-dev` targets (read this
session — no target currently guarantees dev's Supabase-independence or wires a full local
production rehearsal).

## 0 — WHY `RULING-068`'S FIX IS NOT THE SAME THING AS THIS ASK

`RULING-068` made `make dev` TOLERATE a missing Supabase config — it fails open, warns, keeps
rendering. That is real and it is correct. **But "tolerates absence" is not "guarantees
absence."** As things stand, `make dev` reads whatever is actually in `.env`: if a real Supabase
Cloud project's credentials are sitting there (left over from testing, copy-pasted from
elsewhere, whatever the reason), `make dev` will silently start talking to that live project —
nothing currently stops it. The operator's ask is stronger and cleaner: **`make dev` should be a
MODE, not a fallback** — guaranteed local-only, every time, regardless of what `.env` happens to
contain, so it is unconditionally fast and never a hidden liability. Separately, **there is
currently no way to rehearse the SITE AS IT WOULD ACTUALLY DEPLOY** — a real production build,
served, against a real (local) Supabase-backed auth/data layer — without either using
`supabase.com`'s live project (exactly what the operator does not want for routine inspection) or
hand-assembling `make build && make supabase-dev && make preview` and hoping the env values line
up correctly across all three.

## 1 — MODE ONE: `make dev` IS GUARANTEED SUPABASE-FREE

Redefine `make dev`'s contract: it does not merely tolerate a missing Supabase config, it
**actively ensures dev mode never attempts a Supabase connection, period** — even if `.env` has
real-looking `PUBLIC_SUPABASE_URL`/`PUBLIC_SUPABASE_ANON_KEY` values in it. The exact mechanism is
the stream's own implementation call (candidates: `make dev` could invoke Astro with those env
vars explicitly unset/overridden for the dev process regardless of `.env`'s own content; or it
could load a SEPARATE, dev-only env file that never has real values; state the chosen mechanism
and why in the SOW). **The property that must hold, provably:** running `make dev` with a `.env`
that contains real-looking Supabase values still results in zero outbound requests to any
Supabase host during a normal page load — verified by a real test, not asserted from reading the
code, per this corpus's own presence-vs-behavior doctrine (a network-level check, or at minimum a
mocked/intercepted-fetch test proving the client is never constructed with those values in dev
mode).

**Why this matters beyond tidiness:** a dev server that CAN accidentally reach a real project
is a standing risk (writes routed at a live database, an operator's local session unexpectedly
touching real user data) that "it fails open when unconfigured" does nothing to prevent once it
IS configured. Guaranteeing dev-mode isolation removes that risk category entirely rather than
mitigating one instance of it.

## 2 — MODE TWO: A NEW TARGET THAT ACTUALLY SIMULATES PRODUCTION, LOCALLY

Name it whatever fits this Makefile's own conventions best (`prod-local`, `preview-full`,
`serve-prod` — stream's call, state the reasoning; the operator said "make prod" but this
Makefile's existing `build`/`preview` naming pattern may suggest a more precise name that doesn't
collide with a real deploy verb). It must, in one command or a clearly-sequenced pair the operator
can run without guessing an order:

1. **Ensure the local Supabase stack is running** (reuse `supabase-dev`'s own logic — start it if
   not running, or fail with a clear instruction if starting it isn't safe to do implicitly; the
   stream's own call which is more correct, name the reasoning).
2. **Run a REAL production build** (`astro build`, the actual `make build` target, not dev mode
   with different env vars pretending to be a build) against the local Supabase stack's own
   connection details.
3. **Serve that build** (`astro preview` or equivalent) so the operator is looking at the actual
   built output — the same code path, the same bundling, the same SSR behavior a real deploy would
   run — not the dev server's hot-reload/dev-only behavior wearing production's env values.
4. **Confirm, and say so on screen when this target runs,** that it is pointed at the LOCAL
   Supabase stack (`127.0.0.1:54321` or equivalent), never a Cloud project — the same "never
   accidentally touch production" hard requirement `RULING-068` part C already established for
   `supabase-dev`, restated here because this target is the one most likely to be reached for
   specifically to "see the real site," which is exactly when a silent switch to a real project
   would be most dangerous and least likely to be noticed.

**This is the target the operator (and any Claude session) reaches for to inspect a newly-shipped
course, or anything else, exactly as a visitor or logged-in user would actually experience it** —
migrations applied, RLS enforced, auth working for real, not the dev-mode fail-open degraded
experience `make dev` correctly provides for fast iteration but which is NOT a faithful
representation of the live site's actual behavior for a signed-in user.

## 3 — BOTH MODES DOCUMENTED SIDE BY SIDE, SO THE CHOICE IS OBVIOUS

Update `make help`'s own output (and the Makefile's section comments) so `make dev` and the new
target are listed adjacent to each other with a one-line distinction each — "fast iteration, no
Supabase, ever" versus "full local rehearsal, exactly like production, local Supabase only" — so
a reader (operator or Claude) picks the right one without having to read source to understand the
difference.

## 4 — WHAT THIS RULING DOES NOT AUTHORIZE

Does not touch production Supabase, any deploy step, or any real credential. Does not remove or
weaken `RULING-068`'s fail-open behavior — `make dev` still degrades gracefully if somehow reached
without local Supabase running (defense in depth, not a contradiction: dev mode should both never
NEED Supabase per this ruling AND fail open if it somehow did per `RULING-068`). Does not require
Docker beyond what the Supabase CLI's own local stack already uses (per `RULING-068` part C's own
disposition, not re-litigated here).

## 5 — SEATING

Seated on `local-dev-resilience` again — same stream, same lane, third direct extension of one
coherent piece of work tonight. SOW cites this ruling by number. Self-lint, real gate, real tests
proving both properties (dev's guaranteed isolation; the new target's actual production-fidelity
build-and-serve), before any commit.

*"Fails open" answers "what if Supabase isn't there." This ruling answers a different question:
"which mode am I even in, and can I trust that." Two named modes, each doing exactly what its name
promises, nothing implied.*

— PROFROD Master, 2026-08-20, at the operator's direction.
