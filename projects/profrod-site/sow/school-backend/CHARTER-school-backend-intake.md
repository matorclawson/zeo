# CHARTER - school-backend (profrod-site)
> Created: 2026-08-18 · Status: PROPOSED · Authority when cut: the profrodai Master
> Requested by: `RULING-201-school-backend-and-the-cohort-buyer.md` (operator directive
> 2026-08-18, relaying and confirming a Sparring-drafted architecture ruling). This charter
> is the act RULING-201 §10/§12 names as still needed — the ruling sets the architecture
> Vorgaben; it does not itself charter a stream or dispatch a SOW. `binds: [school-backend,
> course-migration]` in RULING-201 names this charter's own stream before it existed on disk,
> per that ruling's own §12 closeout note.

## THE MEASUREMENT, RUN BEFORE THIS CHARTER (2026-08-18)

Verified directly against the live repo, not assumed from the ruling's own framing:

- **The repo is fully static today.** `astro.config.mjs` line 20 reads `output: "static"`,
  no adapter (`@astrojs/vercel` or similar) is installed. RULING-201 §1/§2's SERVER zone
  does not exist in any form — this is not a migration of an existing server surface, it is
  the FIRST server code this repo will ever run.
- **Zero backend dependencies exist.** No `@supabase/supabase-js`, no `resend`, no OAuth
  library of any kind in `package.json`. No lockfile is committed at all.
- **Zero environment-variable usage anywhere in `src/`** (`grep -r "import.meta.env"` returns
  nothing) and no `.env.example` exists, despite `.gitignore` already carrying a
  `!.env.example` exception as if one were expected. First real env-var usage in this repo's
  history.
- **A `/school` route already exists, and it is NOT what RULING-201 means by "school."**
  `src/pages/school.astro` renders a static marketing page backed by
  `src/data/schoolReadiness.ts` (a client-side readiness quiz, no server logic, no database).
  RULING-201 §2's `/school/*` SERVER zone is a different, new thing that happens to want the
  same path prefix — this charter's Phase 1 ruling fork (c) below asks Master to resolve the
  naming collision explicitly, not let it happen by accident.
- **A component already misleadingly named "auth" exists and is NOT real authentication.**
  `src/components/auth/AuthModal.tsx` plus `src/contexts/auth/{AuthProvider.tsx,types.ts,
  context.ts,useAuth.ts}` implement a lead-capture modal — `AuthProviderState.isAuthenticated`
  is a `localStorage` boolean flipped true after a successful Kit form POST, nothing more.
  RULING-201 §5's real GitHub/Google OAuth will collide, in name and in the `useAuth()` call
  surface, with this existing code unless Phase 1 explicitly renames or namespaces the
  existing lead-capture context before real auth lands. A real, confirmed collision risk, not
  a hypothetical one — flagged for Master's ruling fork (d) below.
- **The Kit capture path that RULING-201 §7 says must be mirrored already works, client-side
  only.** `src/lib/kitCatalog.ts` (`KIT_FORM_ID = 9802920`, real numeric `KIT_TAG_IDS`) plus
  `src/lib/kitSubscribe.ts`'s `submitToKit()` does a direct browser `fetch(...,
  { mode: "no-cors" })` straight to Kit's public form endpoint. RULING-201 §7's THE SEAM RULE
  ("the client never writes Kit or a trusted table directly") means this existing mechanism is
  the thing Phase 1 needs to REPLACE with a server-side endpoint, not extend — a real
  architecture change to working, currently-shipping code, not a greenfield addition next to
  it. Named here so no stream discovers this mid-Phase-2 and treats it as a surprise.
- **No table, migration, or RLS policy of any kind exists.** `RULING-201 §4`'s R2 ("security
  is a gate, not an option," every table ships an RLS policy in the same migration that
  creates it) has nothing to retrofit against — every table this stream creates starts
  correctly, if Phase 1's `make verify` gate is actually wired before Phase 2 writes any DDL.

## THE JOB

**PHASE 1 - RULING.** Master rules on the forks this measurement surfaced, none of which
RULING-201 itself resolved (by design — RULING-201 §10 explicitly excludes DDL, the
subdomain-vs-path choice, and Microsoft OAuth from its own scope):

  (a) **DNS/path shape.** `school.profrod.ai` (subdomain) vs. `profrod.ai/school` (path),
      per RULING-201 §2's own framing that this is "a DNS choice, not an architecture split."
      Operator's call, needed before Phase 1's adapter/routing work can be scoped precisely.
  (b) **The Vercel adapter and the static/server split, concretely.** RULING-201 §1 says
      "two zones, one repo" — Phase 1 needs a ruling on exactly which existing routes stay
      `prerender = true` (everything today) vs. which become the new SERVER zone, and whether
      switching `output: "static"` to `output: "server"` site-wide with per-route
      `prerender = true` overrides (Astro's own recommended hybrid pattern) is the adopted
      shape, since RULING-201 doesn't specify the Astro-level mechanism, only the outcome.
  (c) **The `/school` naming collision**, named in this charter's measurement above. Does the
      new SERVER zone take `/school/*` and the existing static readiness-quiz page moves to a
      different path (e.g. `/school-readiness` or folds into the new zone's own marketing
      surface), or does the new zone take a different prefix entirely (e.g. `/app/*`,
      `/portal/*`)? A real product-shape decision, not a technical detail.
  (d) **The `AuthModal`/`useAuth` naming collision**, also named above. Does the existing
      lead-capture context get renamed (e.g. `LeadCaptureProvider`/`useLeadCapture`) before
      real OAuth lands under `useAuth`, or does real auth take a different hook name
      (`useSession`?) to avoid touching working, shipping code? Master's call — this is a
      real refactor-vs-avoid tradeoff, not a naming bikeshed.
  (e) **Batching.** RULING-201 covers stack, domain, buyer/ICP, governance rules, auth,
      email, the Kit seam, day-one scope, and six engagement loops in priority order — far
      too much for one SOW. Phase 2 proceeds in batches; this charter proposes the batch
      order in "SUGGESTED PHASE 2 BATCHES" below, Master confirms or revises.
  (f) **The captures-table migration path for the existing Kit mechanism.** Given the
      measurement above (working client-side Kit POST exists today, RULING-201 §7 requires
      it become server-side), does Phase 2's first batch cut the client-side path over
      immediately, or does the new server-side captures endpoint launch alongside the
      existing one with a deprecation window? A real product-risk call (an outage in the lead
      -capture path costs the funnel this whole ruling is about), not a purely technical one.

**PHASE 2 - AUTHORING**, only after Phase 1 lands, in the batches Phase 1(e) confirms.

## SUGGESTED PHASE 2 BATCHES (draft, for Master to confirm/revise in Phase 1(e))

1. **Foundation.** Vercel adapter installed, `output` mode switched per Phase 1(b)'s ruling,
   `.env.example` authored for real (first one this repo will ever have), Supabase project
   provisioned, `supabase/migrations/` directory established with the first migration being
   the `make verify`-wired RLS gate itself (RULING-201 §4 R2) — the gate exists before any
   table that could violate it does.
2. **Captures + Kit seam.** The server-side captures endpoint (RULING-201 §7), replacing or
   sitting beside the existing client-side `submitToKit()` per Phase 1(f)'s ruling. This
   batch alone closes RULING-201 §8's "day-one scope" in full and de-risks the funnel change
   before anything auth-shaped is attempted.
3. **Auth.** GitHub + Google OAuth (RULING-201 §5), Resend wired for Supabase Auth email
   (RULING-201 §6), the naming-collision resolution from Phase 1(d) applied. This is the
   first batch that actually needs a real logged-in session to exist.
4. **The pilot course + resume loop.** RULING-201 §9's engagement loop (1) — "the room
   remembers where you were" — ships with whatever the first real cohort course is, per
   RULING-201's own sequencing ("AUTH ARRIVES WITH THE PILOT COURSE, not before" — §8).
5. **Remaining engagement loops**, in RULING-201 §9's own stated build order: misconception
   -routing checkpoints, report card, persistent character, lesson reply loop, completion
   cohort — each its own SOW, not batched together, since each is a real design surface RULING
   -201 §9 already fences against known bad patterns (streaks, decay, shame-copy) that a
   rushed combined SOW is more likely to violate by accident.

## WHAT THIS CHARTER DOES NOT DECIDE

Everything RULING-201 §10 already excludes (table DDL specifics, cohort price/dates, the
exact free-to-5k ladder product) stays excluded here too — this charter only adds the
Astro-mechanism and naming-collision questions RULING-201 itself flagged as out of its own
scope. Nothing here supersedes or reopens RULING-201 §0-§11's substance.

— filed by the profrodai Master, 2026-08-18, grounded in a direct repo measurement (see
above), not asserted from the ruling's own text alone.
