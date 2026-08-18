---
ruling: "201"
title: "The school backend and the cohort buyer: Astro-SSR + Supabase Cloud, OAuth-only, Resend, Kit list-of-record; and the 5k-discretionary-authority ICP that reconciles the magnet/cohort seam"
authority: operator
scope: program:profrod-site
status: ACTIVE
supersedes:
requested_by: "operator directive 2026-08-18: relay and confirm-to-mint of a Sparring session's
  drafted ruling (see §12 closeout note below — the originally-named intake file does not exist
  on disk as of landing and is a known gap, not silently cited as if verified)"
created: 2026-08-16
updated: 2026-08-18
landing_commit: self
binds: [school-backend, course-migration]
binds-class: stream
genre: ruling
---

# RULING - the school backend, and the buyer the whole funnel is aimed at

## 0 - What this rules, and its ground
Two decisions the operator made across sessions 2026-08, filed together because
the second changes how the first is built. (A) the persistence-layer shape for
school.profrod.ai; (B) the cohort BUYER, corrected from "executive" to
"discretionary 5k authority." (B) reconciles the F3 seam open since the ZEO-frame
brand review. Grounds, filed to the diary: the SPA->Astro migration (a shape
mismatch, patched, cost weeks); a peer CTO's ungoverned Lovable+Supabase chaos
(section 4); the procurement reality of large-company spend (section 3a).

## 1 - THE STACK
Astro SSR on Vercel is frontend AND app - no second framework. Two zones, one
repo: STATIC (articles, essays, course pages - ranked, ungated, canonical,
never behind login) and SERVER (/school/*, /api/* - per-request, session-gated,
stateful). Supabase Cloud behind both: Postgres, Auth, Storage, RLS. The
Supabase JS client with GENERATED TYPES is the only layer to Postgres - NO ORM
until a named query proves one, then Drizzle over Prisma as its own trigger.
Migrations in supabase/migrations/, versioned, rebuildable off disk.

## 2 - THE DOMAIN
school.profrod.ai OR profrod.ai/school is a DNS choice, not an architecture
split - the SAME Astro repo, SERVER zone. A separate Next.js app is REJECTED at
launch (it duplicates the directive kit in a second framework - the SPA-ghost
one level up - and splits design, deploy, session origin). EXTRACTION TRIGGER:
extract as its own app ONLY when islands genuinely fight the need (heavy
cross-component client state, app-shell nav, real-time collaboration). Content
static + state in Supabase means extraction is MOVING VIEWS, never migrating
data or logic.

## 3 - THE COHORT BUYER (the correction, and the filter it sets)
The paid-cohort buyer is defined by DISCRETIONARY AUTHORITY OVER A ~5K SPEND,
not by seniority. A salaried executive at a large company routes 5k through
procurement and a learning budget and dies there; the buyer who signs off the
same afternoon spends their OWN P&L or money they alone command: the independent
consultant, the boutique-agency owner, the technical founder, the fractional
CxO, the solo operator scaling with agents. "Senior engineer with employer
budget" survives ONLY where the engineer can expense 5k without a committee -
otherwise it is the procurement death this section names. The buyer is
already CONVINCED of value and allergic to being sold; the free content's job is
to PROVE capability to a skeptic who can pay, not to reach the widest audience.

### 3a - THE PROVIDER GAP SOFTENS (consequence for section 5 auth)
The earlier watched gap - OAuth-only underserving Microsoft/Outlook executives -
INVERTS under this buyer. Independent operators live in Google/GitHub, not
Microsoft shops. So GitHub+Google is WELL-MATCHED to the real buyer; the
Microsoft-OAuth trigger drops from "watch" to "only if enrollment data
surprises us." The positioning correction removed a worry rather than adding one.

## 3b - THE MAGNET/COHORT RECONCILIATION (closes ZEO-frame F3)
Two ICPs, one funnel, different depths - NOT a contradiction:
  MAGNET (top-of-funnel, free, broad): anyone with a messy customer list - every
    B2B that onboards clients or runs a CRM. Wide by design.
  COHORT (top-of-ladder, 5k, narrow): the slice of those who ALSO hold 5k
    discretionary authority AND are already convinced. Gated by CONVICTION, not
    volume.
The ladder between them is load-bearing and must not be a canyon: free proves
capability -> newsletter/lesson builds the relationship -> the cohort converts
the convinced. A person who pays 5k almost always pays something smaller first
to derisk it; the magnet and the newsletter ARE that rung. This reconciliation
supersedes any reading where the magnet's consultant-exclusion (BUILD-SOW-20)
and the cohort's consultant-courting (channel directive) appear to conflict -
they never did; they name different funnel depths.

## 4 - THE THREE GOVERNANCE RULES (mechanized, the Jens ground)
R1 DATABASE IS DATA AND ACCESS, NEVER BEHAVIOR. No business logic in Postgres
  triggers/functions; logic is TypeScript in Astro server code, in the repo.
R2 SECURITY IS A GATE, NOT AN OPTION. Every table carries an RLS policy in the
  SAME migration that creates it; make verify FAILS on any table without one
  (Supabase advisors wired into the gate). Opt-in security is banned.
R3 THE STACK IS GOVERNED. This ruling is the architecture Vorgaben; no seat
  adopts a dependency, provider, or table unless ruled or charter-scoped.

## 5 - AUTH (social-only)
GitHub and Google OAuth ONLY. No email/password (anti-spam, anti-maintenance:
no resets, no credential storage, no bot signups). Supabase Auth issues the
session; middleware sets user/session on Astro.locals; RLS keys on auth.uid().
Provider gap per 3a: matched to the buyer; Microsoft added only on data.

## 6 - SYSTEM EMAIL (Resend, required)
Resend is custom SMTP for ALL Supabase Auth email - a DELIVERABILITY requirement
(the default sender rate-limits and spams), not polish. Domain verified
(SPF/DKIM) under profrod.ai; sender identity per RULING-007 s3. Transactional
ONLY - never a second newsletter.

## 7 - HOW IT FEEDS KIT (Kit stays list-of-record, RULING-022 unbroken)
Kit owns the list; Supabase owns session+progress. One seam, server-side only:
on signup an Astro endpoint writes the capture to Supabase (source, mechanic,
door, essay-slug, ts) AND mirrors the email to Kit with its door tag; course
events (enrolled, completed, cohort-eligible) fire a server-side Kit tag update.
THE SEAM RULE: the client never writes Kit or a trusted table directly - every
such write goes through a service-role server endpoint, so RLS and register hold.
Supabase captures are site logic + conversion instrument, NOT an audience to
email from. Marketing=Kit; system=Resend; they never merge.

## 8 - DAY-ONE SCOPE (no auth yet)
Captures table (mirrored to Kit - the conversion instrument the read-wall debate
waits on); content-upgrade delivery via signed Storage URLs; newsletter
reply-button answers; the public receipts curve in ratio form from a table.
AUTH ARRIVES WITH THE PILOT COURSE, not before.

## 9 - ENGAGEMENT LOOPS (alive, never coercive)
BUILT in order: (1) RESUME - the room remembers where you were; ships with the
pilot, it is what login is FOR. (2) misconception-routing checkpoints - a wrong
answer routes to the fix, never costs points; ships with the pilot. (3) REPORT
CARD - capabilities lit as checkpoints prove them, ratio-to-own-baseline, no
days-missed, no decay. (4) persistent CHARACTER - remembers you, never
wilts/guilts/shames. (5) lesson REPLY loop. (6) completion cohort.
BANNED BY NAME: streaks/streak-shame, state decay, "falling behind" copy,
re-engagement notification cadences, time-in-app badges, any metric optimized as
a goal. Calibration constitution: these tune FORM; register and pedagogy are not
for sale to a retention curve.

## 10 - WHAT THIS DOES NOT RULE
Table DDL (course-migration/school-backend SOWs); the subdomain-vs-path DNS
choice (operator, build time); Microsoft OAuth (3a trigger); the ORM question
(s1 trigger); any read-wall on articles (RULING-028 stands); cohort PRICE and
dates (operator); the exact ladder product between free and 5k (a later fork).

## 11 - FENCES BY POINTER
RULING-007 s3 register - RULING-022 Kit list-of-record - RULING-028 no read-wall
- ZEO telemetry bound (capability claims, never income) - the D19 term on no
surface - the operate-a-second-thing test (managed passes; orchestrator,
self-hosted auth, message bus, second API service do not).

## 12 - CLOSEOUT NOTE: CITATIONS FIXED AT LANDING, NOT SILENTLY INHERITED
Sparring's original draft cited `binds: [build, course-migration, daily-grid,
all-profrod-site-streams]` and `requested_by: intake/ARCH-persistence-and-
cohort-buyer.md`. At mint time, `sow-lint` flagged all four `binds` tokens and
the `requested_by` path as real citation defects, not noise: `build` collides
with an existing, unrelated stream (site reskin/character-swap work, unrelated
to this ruling's subject) rather than naming a stream for THIS work; `daily-
grid` resolves to no known stream anywhere in the corpus; `all-profrod-site-
streams` is a roster/role, not a stream id, and does not compose with a single
`binds-class` value alongside real stream ids; and the named intake file does
not exist on disk. Resolved with the operator directly rather than guessed:
the school-backend build work gets its own new stream, `school-backend`
(operator's naming choice over `school-platform`), and `daily-grid` is dropped
from `binds` rather than invented a resolution, since neither the operator nor
this seat could ground what it was meant to reference. `requested_by` now
names the relay honestly instead of citing a ghost. Nothing in sections 0-11
above was changed from Sparring's substance — this note only fixes the
citation layer so the ruling doesn't render OPEN forever or falsely ANSWER a
SOW that was never filed, the exact `RULING-014`-class failure the linter
exists to catch.

RULING filed 2026-08-16 by the operator's relay; drafted by the profrodai
Sparring seat; citations corrected at landing 2026-08-18 per §12; INTEGER
BOUND OFF DISK AT MINT (201, 2026-08-18, `sow-lint --mint ruling`, 68-69
existing ruling files scanned across 3 ruling homes, re-confirmed free
immediately before landing).
