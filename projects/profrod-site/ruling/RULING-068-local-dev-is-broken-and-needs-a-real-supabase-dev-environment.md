---
ruling: 068
title: "make dev renders only chrome (the footer), nothing else - root cause unconfirmed, likely but not proven Supabase-env-related since resolveSession's own fail-open comment may not match observed behavior; charters a dev-resilience stream to find the real cause, make every Supabase-touching code path fail open with a visible operator signal, add Makefile robustness, and stand up a real local Supabase dev environment so nobody develops against production"
authority: master
scope: program:profrod-site
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: "operator, in-session, 2026-08-20: ran make dev, site renders only the footer, suspects Supabase env but wants root-caused not guessed; also wants a local Supabase test environment (Docker or better) so dev never hits prod"
created: 2026-08-20
updated: 2026-10-08
landing_commit: self
binds: [local-dev-resilience, master]
genre: ruling
conformance: "the stream's next SOW cites this ruling, names the confirmed (not guessed) root cause with a reproduction, and the standing dev environment (whatever shape it takes) is runnable by a fresh checkout with zero manual Supabase-dashboard steps"
---

# RULING-068 — local dev is broken; find the real cause, make the failure mode honest, stand up a real local Supabase

**Created:** 2026-08-20 · **Status:** `ACTIVE` · **Genre:** ruling (doubles as charter, per this
session's own `RULING-065`/`RULING-067` precedent of one document serving both for a fast-moving
program).

Cites: this session's own recon (below, [BYTES-READ] marked) · `school-backend`'s own merge
tonight (`main@6ddf3e5`, this session) · `src/middleware.ts` and `src/lib/auth/resolveSession.ts`
(read in full this session) · `.env.example` (read this session) · the Makefile (grepped this
session — zero `supabase` targets exist).

## 0 — THE REPORT, AND WHAT THIS RULING DOES NOT ASSUME

The operator ran `make dev` and the site renders only the footer — nothing else. The operator's
own hypothesis is a missing/unconfigured local Supabase setup, stated explicitly as a hypothesis,
not a fact, and paired with two real asks: **make the failure mode robust and legible** (whatever
the cause, a broken local render with no indication of why is a defect on its own), and **build a
real local Supabase dev environment** so development never depends on, or risks hitting, the
production database.

**[BYTES-READ] this session, before this ruling was written:** `src/middleware.ts` in full —
`onRequest` runs on every request, calling `resolveSession`. `src/lib/auth/resolveSession.ts` in
full — its own doc comment states plainly it "fails open to SIGNED_OUT (never throws) in every
'cannot honestly answer' case — no Supabase env configured... never takes down a request," and
the implementation's first branch (`if (!url || !anonKey) return SIGNED_OUT`) appears to honor
that comment, checked BEFORE the throwing client-builder (`getSupabaseSsrServerClient`) is ever
called. **This means the operator's own hypothesis — that a missing Supabase env is the direct
cause via an unhandled throw in THIS specific path — is NOT confirmed by the bytes, and may be
wrong.** `.env.example` was read; it documents six `SUPABASE_*`/`PUBLIC_SUPABASE_*` vars with no
indication which, if any, are set locally (reading `.env` itself is correctly outside this seat's
reach — a secrets boundary, not an oversight). The Makefile carries zero `supabase`-related
targets currently — confirmed by direct grep, not assumed.

**What this means for the chartered stream: do not inherit the operator's hypothesis as fact.**
Reproduce the actual failure (`make dev`, hit the page, capture the REAL error — browser console,
server stdout, and the actual HTTP response body, not a guess) before designing any fix. The cause
may be `resolveSession` after all (a different branch than the one read here, or a caller this
session didn't trace), a wholly different code path (an island component throwing client-side, a
build/HMR issue introduced by tonight's merge, something in the Vercel-adapter dev-mode wiring),
or something outside Supabase entirely. **Root-cause first, fix second — this ruling exists to
charter the INVESTIGATION as rigorously as the fix.**

## 1 — WHY THIS IS URGENT AND WHY IT IS FILED TONIGHT

`school-backend` merged to `main` this session (`RULING-`-adjacent work, same session, see this
program's own prior filings). If tonight's merge introduced or exposed this regression, every
local checkout is now broken for every future stream and for the operator's own work until this
lands — this is priority-one, ahead of any course-authoring work in flight.

## 2 — THE THREE-PART MANDATE

**(A) ROOT-CAUSE THE ACTUAL BREAK, WITH A REPRODUCTION.** Run `make dev`, hit the page, capture
the real failure (server log, browser console, response body/status). State the confirmed cause
with the file:line that throws or fails, or the request that never resolves. If the cause IS
Supabase-env-related, name exactly which code path this session's own recon missed or
mischaracterized — do not simply assert the operator's hypothesis was right without the evidence
this session's own recon says is currently missing.

**(B) EVERY SUPABASE-TOUCHING CODE PATH FAILS OPEN, VISIBLY, IN DEV.** Whatever the confirmed
cause, the standing requirement: no request should ever render "nothing" because a downstream
service is unconfigured. Two distinct failure modes need two distinct treatments —
- **Missing/invalid env in DEV:** fail open (render the page; the auth-dependent parts degrade to
  signed-out) AND surface a loud, unmissable, dev-only signal (a console warning naming exactly
  which env var is missing and pointing at `.env.example`, and/or a visible dev-mode banner —
  never a silent blank page, never a silent full feature loss with no signal).
- **Missing/invalid env in PRODUCTION:** this is an operator checkpoint (`CLAUDE.md` §8 item 2) —
  the build/deploy step should fail loudly and early (a `make verify`-time or build-time check
  naming the missing var), not silently ship a production site with auth broken.
Audit every `@supabase/*` import site (`browserClient.ts`, `ssrServerClient.ts`,
`src/lib/supabase/serverClient.ts` — Batch 2's distinct server client, per its own doc comment —
and any caller of any of them) for this same fail-open-and-say-why discipline; `resolveSession`'s
own comment claims it already does this for one path, so VERIFY that claim behaviorally (a real
test hitting the actual branch) rather than trust the comment, per this corpus's own standing
"presence ≠ behavior" doctrine.

**(C) A REAL LOCAL SUPABASE DEV ENVIRONMENT — RECOMMEND, DON'T ASSUME THE SHAPE.** The operator
named Docker as one option but explicitly asked whether a better, more elegant approach exists —
**this is a design question for the stream to answer with a real comparison, not a foregone
conclusion.** At minimum, weigh:
- **The Supabase CLI's own local stack** (`supabase start` — it already runs Postgres + Auth +
  Storage + Studio in Docker containers UNDER THE HOOD via the `supabase` CLI tool, which may
  already be the "better, more elegant" option the operator is reaching for, since it needs no
  hand-rolled Dockerfile/compose and is the same tool this repo's own `.gitignore` already
  anticipates — `supabase/.branches/`, `supabase/.temp/` are real, current ignores, meaning some
  local Supabase CLI usage already happened on this repo before tonight). Check whether the
  Supabase CLI is already a devDependency or documented prerequisite anywhere in this repo before
  assuming it needs introducing fresh.
- **A hand-rolled `docker-compose.yml`** running Postgres + a Supabase-compatible auth shim
  directly, if the CLI's own local stack proves insufficient for some concrete, named reason.
- **Whatever else the stream's own research surfaces** — this ruling does not pre-select.
Whichever shape wins, it must satisfy: (1) a fresh checkout can stand up a working local Supabase
with ONE documented command (a new `make` target, e.g. `make supabase-dev` or similar — naming is
the stream's own call), (2) local migrations apply automatically or with one clearly-documented
command (this repo already has real migrations under `supabase/migrations/` from tonight's
`school-backend` merge — four files, confirmed present), (3) `.env.example` is updated so a local
Supabase's own connection details are the DEFAULT documented shape, not the production ones, (4)
nothing about local development can accidentally write to or read from the production Supabase
project — this is the hard requirement, not a nice-to-have.

## 3 — MAKEFILE ROBUSTNESS (the operator's own explicit ask)

Beyond standing up local Supabase, the Makefile itself should be more resilient to this whole
class of failure: `make dev` (and any other target that needs Supabase) should PRE-FLIGHT CHECK
what it needs and say so — e.g., "local Supabase not running; run `make supabase-dev` first" or
"PUBLIC_SUPABASE_URL not set; see .env.example" — rather than let a downstream failure surface as
an unexplained blank render several layers removed from its actual cause. This is the Makefile's
own version of (B)'s fail-open-and-say-why discipline.

## 4 — WHAT THIS RULING DOES NOT AUTHORIZE

Does not authorize touching production Supabase configuration or credentials from this stream —
if a production-side check or change is genuinely needed, that is an operator checkpoint
(`CLAUDE.md` §8 item 2), named and escalated, not assumed. Does not authorize deleting or
rewriting the four existing migration files under `supabase/migrations/` — a new local-dev
environment must apply them as they exist, or the stream escalates a specific, named defect in
one of them, never silently rewrites a landed migration. Does not block the `tutorial-courses-nim`
or `tutorial-courses-langgraph` streams' own in-flight work — this is a parallel, independent
priority, urgent because local dev is broken for everyone, not because it outranks content work
in the map.

## 5 — SEATING AND RECEIPTS

The Master seats stream `local-dev-resilience` on landing this ruling, citing this ruling by
number — that citation is the receipt. Its SOW-1 is the reproduction-and-root-cause finding (part
A), filed before any fix or environment work begins, per this corpus's own recon-before-build
discipline. Its own linter and gate work as any other stream's — self-lint before filing,
`make verify` (or the relevant subset) before any commit claiming a fix.

*A blank page with no signal is a worse failure than a red error, because a red error tells you
where to look. Fix the signal first, then the cause, then the environment that would have caught
it before it shipped.*

— PROFROD Master, 2026-08-20.
