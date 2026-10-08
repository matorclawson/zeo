---
ruling: "202"
title: "School backend Phase 1: path domain, rename-first naming collisions, hybrid Astro output, the five-batch Phase 2 sequence, and branch isolation from main for the migration's duration"
authority: master
scope: project:profrod-site
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: "CHARTER-school-backend-intake.md (pre-schema, no n: yet — a charter, not a
  SOW), forks (a) through (f), operator-decided on (a) and (d) 2026-08-18, Master-ruled on
  (b)/(c)/(e)/(f) same date; also operator directive 2026-08-18, mid-turn, on branch
  isolation (see §9)"
created: 2026-08-18
updated: 2026-10-08
landing_commit: self
binds: [school-backend]
binds-class: stream
genre: ruling
conformance: "school-backend's first SOW cites this ruling and RULING-201 together, sets
  branch: school-backend (not main, per §8) in its own frontmatter, and its ledger names the
  adapter installed, the output-mode change, and the two rename PRs (readiness quiz path,
  lead-capture context) as SHIPPED before any Supabase/auth code lands"
---

# RULING - school-backend Phase 1: the mechanism, the renames, and the batch order

## 0 - What this closes

`CHARTER-school-backend-intake.md`'s Phase 1 named six forks RULING-201 itself left open
(RULING-201 §10 explicitly excludes the DNS/path choice and the DDL/Astro mechanism from its
own scope). This ruling closes all six, clearing Phase 2 authoring to start.

## 1 - (a) DOMAIN SHAPE: `profrod.ai/school`, operator's call

**Path, not subdomain.** Same domain, same cookie origin, no cross-origin session
complexity, and it keeps the site's existing SEO authority under one domain rather than
splitting it — consistent with RULING-201 §2's own framing that this is "a DNS choice, not
an architecture split." The new SERVER zone lives under `/school/*` — see §3 below for the
naming collision this creates and how it's resolved, not avoided.

## 2 - (d) THE `AuthModal`/`useAuth` COLLISION: rename the existing thing now

**Rename before real auth lands, don't work around it.** The charter's measurement found
`src/contexts/auth/{AuthProvider.tsx,types.ts,context.ts,useAuth.ts}` and
`src/components/auth/AuthModal.tsx` implementing what is actually a Kit lead-capture flow —
`isAuthenticated` is a `localStorage` flag set after a form POST, nothing to do with a real
session. Leaving that name in place and giving real OAuth a different name (`useSession`) was
the lower-risk-looking option and was rejected: it launders confusion into the codebase
permanently rather than fixing it once, and every future engineer (or agent) reading
`useAuth()` in this repo would reasonably assume it does what its name says.

**The rename, concretely, first SOW in Phase 2's Batch 3 (auth), NOT before**: 
`AuthProvider`/`useAuth`/`AuthModal` become `LeadCaptureProvider`/`useLeadCapture`/
`LeadCaptureModal` — same files, same logic, renamed only. `useAuth()` and `<AuthModal/>`
are reserved names, unused until real OAuth actually implements them. Doing the rename
immediately before Batch 3 (not in Phase 1 itself, not in Batch 1) keeps it adjacent to the
work that actually needs the name freed, so the rename's own diff is easy to review against
the real auth work landing right after it, rather than sitting alone for batches with no
context.

## 3 - (c) THE `/school` PATH COLLISION: rename the existing quiz page

Per §1's path choice, `/school` is now claimed by the new SERVER zone. The existing static
readiness quiz (`src/pages/school.astro`, backed by `src/data/schoolReadiness.ts`) moves to
`/school-readiness`. It is content, not infrastructure — a same-batch-as-the-rename-above,
low-risk move: update the route file's path, update any internal links/nav pointing at
`/school`, no data or logic changes. Also lands in Batch 3, same SOW as §2's rename, since
both are pure renames clearing names for Batch 3's real work, not architecture changes in
their own right.

## 4 - (b) THE ASTRO MECHANISM: hybrid output, not a full switch to server

`output: "server"` site-wide with `export const prerender = true` on every existing route
(Astro's documented hybrid-opt-out pattern) was considered and rejected in favor of the
inverse: **`output: "hybrid"`** stays the default (`prerender = true` implicitly) for
everything already shipping, and only the new `/school/*` SERVER zone's routes explicitly
set `export const prerender = false`. Reasoning: the charter's own measurement found this
repo has never run server code — flipping the GLOBAL default to server-first on a site that
is, today, 100% static content (articles, courses, lab notes, the whole existing surface)
inverts the risk profile of every one of those routes for zero benefit, since none of them
need per-request behavior. Opting IN the few new routes that actually need a server is the
smaller, more reviewable diff, and it matches RULING-201 §2's own "two zones" framing more
literally: the STATIC zone stays static by default, the SERVER zone is the explicit
exception, not the other way around.

**The adapter**: `@astrojs/vercel` (the site already deploys on Vercel per its own Makefile
and `.vercel` directory — RULING-201 §1 already specifies Vercel, this just names the real
package). Lands in Batch 1.

## 5 - (f) THE CAPTURES CUTOVER: replace immediately, no dual-run window

The charter asked whether the new server-side captures endpoint (RULING-201 §7) launches
alongside the existing client-side `submitToKit()` with a deprecation window, or cuts over
immediately. **Immediate cutover, same SOW that ships the endpoint.** A dual-run window
sounds safer but is the riskier choice here: it means two capture paths writing
(potentially divergent) records to Kit simultaneously, no clear signal for when the old path
is actually safe to remove, and it directly contradicts RULING-201 §7's own THE SEAM RULE
("the client never writes Kit or a trusted table directly") for however long the window
lasts — a rule this ruling isn't going to authorize temporarily breaking. The real
mitigation for cutover risk is not a parallel-run window, it's the same verification
discipline this whole corpus already uses elsewhere: gate the SOW on a real, manual
end-to-end signup test against the new endpoint before the old client-side call is deleted,
in the same rev, not a separate one.

## 6 - (e) BATCHING: the charter's own proposed order, confirmed, with §2/§3's renames folded in

Confirmed as proposed in `CHARTER-school-backend-intake.md`'s "SUGGESTED PHASE 2 BATCHES,"
with one addition (the renames from §2/§3 above, now explicit as part of Batch 3 rather than
left implicit):

1. **Foundation** — `@astrojs/vercel` adapter, `output: "hybrid"` (§4), first `.env.example`
   this repo has ever had, Supabase project provisioned, `supabase/migrations/` established
   with the RLS-gate-in-`make verify` migration landing FIRST, before any table that could
   violate it exists (RULING-201 §4 R2).
2. **Captures + Kit seam** — the server-side captures endpoint (RULING-201 §7), immediate
   cutover per §5 above, gated on a real manual end-to-end signup test in the same rev.
3. **Renames + auth** — §2's `AuthProvider`→`LeadCaptureProvider` rename and §3's
   `/school`→`/school-readiness` move, landing in the same SOW immediately ahead of GitHub +
   Google OAuth (RULING-201 §5) and Resend for Supabase Auth email (RULING-201 §6), so the
   names are freed exactly where they start being used for real.
4. **The pilot course + resume loop** — RULING-201 §9 loop (1), per RULING-201 §8's own
   sequencing ("auth arrives with the pilot course, not before").
5. **Remaining engagement loops**, RULING-201 §9's own stated order, one SOW per loop, not
   batched — misconception-routing checkpoints, report card, persistent character, lesson
   reply loop, completion cohort.

## 7 - WHAT REMAINS OPEN FOR A LATER RULING

Microsoft OAuth (RULING-201 §3a's own trigger — only if enrollment data surprises); the ORM
question (RULING-201 §1's own trigger — only once a named query proves the need); any
read-wall on articles (RULING-201 §10 — out of scope, RULING-028 stands); cohort price and
dates (operator, RULING-201 §10); the exact free-to-5k ladder product (RULING-201 §10, "a
later fork"). None of these block Phase 2 Batch 1 starting.

## 8 - BRANCH ISOLATION, OPERATOR DIRECTIVE (mid-turn, 2026-08-18) — CORRECTS THE DEFAULT

Not named in the charter, added by direct operator instruction after Phase 1's first draft
landed: **this entire stream works on a dedicated long-lived branch, not `main`, for its
full duration.** The operator's own reasoning, stated plainly: this is a multi-batch
migration that will take real time, and content/course/post publishing on profrod-site must
continue landing on `main` uninterrupted throughout — the standing pattern this session used
everywhere else (every stream's work reviewed and merged straight onto the shared working
tree) does NOT apply to `school-backend`, and applying it by default here, without this
section, would have been a real error the next SOW would have made silently.

**The mechanism, concretely:**

- A single branch, `school-backend` (matching the stream id), cut from `main` before Batch 1
  starts, and NOT merged back until Master judges the migration ready — likely not until
  Batch 3 or later, since Batches 1-2 alone don't touch any route a real visitor sees.
- Every `school-backend` SOW's own `branch:` frontmatter field names this branch, not `main`
  — a deviation from this session's own established pattern (every other stream this session
  set `branch: main` and worked directly in the shared tree) that future Master sessions
  reading this stream's SOWs should not read as an error; it is what THIS ruling requires.
- **The merge ritual still binds, unmodified** (per this corpus's standing doctrine): the
  branch itself still gets rebased onto `origin/main` regularly to avoid drift, gated on the
  branch, before any eventual merge `--no-ff` back — this ruling changes WHEN that merge
  happens (deferred, batch-by-batch or all at once, Master's call at the time) and WHERE
  interim work lives, not the ritual's own steps.
- Content/course/post streams (the zeo-itam pattern this same session already ran, and any
  future one) continue committing straight to `main` exactly as before — this ruling changes
  nothing about how any OTHER stream operates, only `school-backend`'s own.
- If a `school-backend` batch reaches a state where merging early would genuinely help (e.g.
  Batch 1's foundation work is inert until a route actually uses it, so merging it early
  costs nothing and reduces drift risk) — that is a real judgment call for whichever Master
  session is running the batch, not pre-decided here. The default, absent such a judgment,
  is: stay on the branch until the operator or Master explicitly calls for an interim merge.

## 9 - CLEARANCE

`CHARTER-school-backend-intake.md`'s Phase 1 is closed by this ruling and the operator's
three direct answers (§1, §2, §8 above). Phase 2 Batch 1 is cleared to dispatch as
`school-backend`'s first SOW, citing this ruling and RULING-201 together, working on the
`school-backend` branch per §8, per this file's own `conformance` field.

— Master, 2026-08-18, ruling filed grounded in the charter's own repo measurement, not
asserted from RULING-201's text alone; §8 added mid-drafting per direct, unambiguous
operator instruction.
