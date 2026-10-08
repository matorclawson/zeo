---
ruling: "201"
title: "The school backend and the cohort buyer: Astro-SSR + Supabase Cloud, OAuth-only, Resend, Kit list-of-record; and the 5k-discretionary-authority ICP that reconciles the magnet/cohort seam"
authority: operator
scope: program:profrod-site
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: "operator directive 2026-08-18: relay and confirm-to-mint of a Sparring session's
  drafted ruling (see §12 closeout note below — the originally-named intake file does not exist
  on disk as of landing and is a known gap, not silently cited as if verified)"
created: 2026-08-16
updated: 2026-10-08
landing_commit: self
binds: [school-backend, course-migration]
binds-class: stream
genre: ruling
conformance: "the cohort buyer's DEFINING axis is whose own recurring manual work is being removed (A1.2), not a ~5k spend threshold or a job title (both retained only as a necessary condition / non-binding illustrations, A1.2-A1.3); the reseller/agency model and the career-transformation buyer are excluded on stated doctrine (A1.5); s3a's OAuth match, s3b's ladder, and s11's income-claims fence are reinforced unchanged (A1.6); RULING-209's ICP_IDS enum and Q1 are NOT altered by this amendment (A1.7)"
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

## AMENDMENT A1 — 2026-08-21 — s3's FILTER IS NECESSARY, NOT SUFFICIENT; THE DEFINING AXIS IS WHOSE MANUAL WORK IS REMOVED; AND s3b's F3 RECONCILIATION IS CORRECTED ON THE RECORD

**Ground.** The operator asked, live, who the cohort buyer actually is — naming that "budget
availability, urgency, and transformation" felt like the real filter rather than any job title, and
naming a direct reaction ("icks") against Skool-style community register versus Maven-style
syllabus-first, credential-led register. Master convened Sparring for an independent
re-examination of `RULING-201` s3 itself, not just the personas built on top of it
(`SPARRING-RESPONSE-COHORT-ICP-REEXAMINATION-2026-08-21.md`, full evidence and citation chain
there). Sparring's central finding, verified against dated SOW bytes, not assumed:

**s3 silently reversed a landed operator decision, and the reversal was never recorded as such.**
On 2026-08-05 the operator explicitly excluded the consultant and the agency-reseller model from
the cohort ICP — "the technical cashflow operator... Not the consultant (that is the agency model
this brand keeps distance from)" (`BUILD-SOW-16` §0, restated at `BUILD-SOW-18` §0). Eleven days
later, `RULING-201` s3 listed "the independent consultant, the boutique-agency owner" as the
buyer's first two named members — the exact profiles the 2026-08-05 decision excluded by name —
and s3b's own reconciliation paragraph asserted "they never did [conflict]," citing `BUILD-SOW-20`
as though that SOW were the source of the exclusion, when it in fact only *cited* the 2026-08-05
operator decision while applying it. The citation resolved; it did not support. The reversal was
real and was the operator's to make, but it was never argued on its merits and was not
discoverable from `RULING-201` alone. **This amendment corrects the record first, per A1.1, before
changing anything substantive — a second unrecorded reversal on the same section would be worse
than the first.**

The operator's own message today — "ai agency things are almost a sign for fraud" — independently
re-derived the same instinct the 2026-08-05 decision already held. This is corroboration of the
operator's own prior judgment, not a fresh doubt, and is treated as such below.

**Operator's own choice, recorded verbatim:** presented with Sparring's recommended axis against
the alternative of leaving `RULING-201` unamended, the operator chose to adopt it.

> **A1.1 — THE RECORD, CORRECTED FIRST.** s3b states the magnet's consultant-exclusion and the
> cohort's consultant-courting "never did" conflict. That is withdrawn as inaccurate.
> `BUILD-SOW-20` does not own that exclusion — it **cites** it, to the operator's decision of
> **2026-08-05**, which is recorded at `BUILD-SOW-16` §§0–1 and `BUILD-SOW-18` §0 as an explicit
> **COHORT-ICP** decision naming the consultant, the agency model, and the pre-revenue YC-track
> founder. Treating the citing document as the source re-scoped an operator ICP decision into a
> magnet-level detail. **s3 reversed that decision. The reversal was real and was the operator's to
> make; it was not recorded, and this amendment records it.** A1.2 states what supersedes both
> formulations.
>
> **A1.2 — THE DEFINING AXIS.** s3's ~5K discretionary authority is retained as a **NECESSARY
> condition** and is **no longer the definition**. The cohort buyer is defined by:
>
> > **The buyer's OWN recurring manual work is the thing being removed.**
>
> The buyer runs something real — with revenue and manual operations, or seriously building one —
> and buys to stop doing work he currently does by hand himself. This is the "business situation"
> axis landed at `BUILD-SOW-16` §1, restored as the ICP's defining property.
>
> **A1.3 — WHY THIS AXIS AND NOT A JOB TITLE.** s3's five job titles are **demoted from definition
> to ILLUSTRATION**, and are individually non-dispositive. The axis cuts *across* every title:
> a consultant who buys this to stop reconciling his own books by hand **qualifies**; a consultant
> who buys it to add an AI line to his rate card **does not**. Same title, opposite buyers. No
> title-based formulation — s3's original list or the 2026-08-05 exclusion list — can express that
> distinction; this axis does.
>
> **A1.4 — THE OPERATOR'S TRIAD, PLACED.** Budget / urgency / transformation are the correct
> observable tells and are **consequences of A1.2, not independent filters**: budget is
> self-authorizing because the buyer computes 5k against hours he personally loses weekly; urgency
> is real because the work recurs this week (**which is why this buyer needs no urgency copy — the
> `RULING-209` §7 fence and this axis are the same fact from two sides**); transformation is "I no
> longer do this by hand," a **capability claim verifiable against the buyer's own baseline**,
> requiring no income claim (`RULING-201` §11 unbroken).
>
> **A1.5 — TWO PROFILES EXCLUDED, ON DOCTRINE RATHER THAN TASTE.** (a) **The reseller/agency
> model** — removing *clients'* manual work rather than one's own. This restores the operator's
> 2026-08-05 exclusion on a stated ground, and it is why s3's "boutique-agency owner" is
> **withdrawn from the illustration list**. (b) **The career-transformation buyer** (the salaried
> engineer buying a job outcome) — not on affordability, which he passes, but because his
> transformation is denominated only in income, the one currency `RULING-201` §11 forbids this
> property from claiming in. **Neither exclusion is about who deserves the teaching; both are about
> what this property can honestly promise.** Both may read every free surface; the free library is
> ungated (`RULING-028`) and stays so.
>
> **A1.6 — WHAT IS NOT CHANGED.** s3a (Google/GitHub, OAuth matching) — reinforced; the axis
> strengthens it. s3b's LADDER (free → newsletter → cohort, gated by conviction not volume) —
> reinforced as-is; A1.2 sharpens who climbs it, and the ladder's own premise (the same person at
> different depths) is why the Skool/Maven register difference is **a selling constraint on this
> property, never evidence of a second buyer**. s3's "already convinced, allergic to being sold" —
> reinforced. §11's fences — all reinforced, and §11 now does load-bearing work in A1.5(b).
>
> **A1.7 — THE SHIPPED SURFACE THIS OBLIGATES.** `RULING-209` §4 Q1 and `ICP_IDS` in
> `src/lib/registration/model.ts`, `src/content.config.ts`, `src/data/courses.ts` carry four
> values (`independent`/`founder`/`org`/`early`) and Q1 offers "consultant, freelance or agency" as
> option one. **This amendment does NOT change that enum** — Q1 is an ICP-*routing* question for
> the whole free catalogue, not a cohort gate, and the free library is open to all four. The cohort
> filter is A1.2 and is applied at the cohort surface, not at registration. Recorded so no stream
> "reconciles" the enum to this amendment and narrows the free funnel by mistake.
> **Open, and the operator's:** `early` is used by **0 of 11 shipped courses**. Either the
> catalogue owes that reader a course or the enum owes an honest retirement. Not ruled here.

**On Skool-vs-Maven, reinforced from round 1 rather than re-decided:** the register difference
(grifting/urgency-copy vs. syllabus-first/credential-led/near-zero-hype) is **ProfRod's own
positioning choice, correctly already made** — s3's prove-don't-sell clause, `RULING-209` §7's
banned mechanics, and §11's income-claims ban, all landed before this amendment. It is **not**
evidence of a distinct buyer segment: s3b's own ladder argument requires the cheap-tier reader and
the 5k buyer to be the same person at different funnel depths, or the ladder collapses. The
operator's "icks" are a second instance of him re-deriving fences he already owns from direct
market observation, not a new doubt to resolve. The actionable rider: the property's own
`_course.md` frontmatter (`whatYouWillLearn`, `prerequisites`, full `modules`/`lessonOrder`, honest
`duration`, one-line `capability`) is already the syllabus-first, anti-grift instrument Maven's
pages model — a shipped receipt, not an aspiration, worth the operator knowing he already has.

**What the shipped course catalogue itself confirms, checked directly rather than assumed:**
`founder` appears in `icp:` frontmatter on 11 of 11 courses; `org` on 10 of 11; `independent` on 5
of 11; `early` (career-changer) on 0 of 11. The flagship (`claude-code-for-business`) states "No
programming experience required" as a prerequisite and its lesson-00 argues domain expertise beats
coding skill by a cited 2× success-rate margin — refuting "developers who are business-minded" as
the ICP on the property's own shipped bytes, not just on doctrine. `tasks: [code]` on 6 of 11
courses shows the catalogue is genuinely bimodal (business-outcome courses for non-programmers
alongside agent-engineering courses for people who ship systems) — a real, separate product-layer
question this amendment does not resolve, named so it is not lost.

**What is not decided here:** whether the shipped catalogue's bimodal split (business-outcome vs.
agent-engineering courses) should itself be addressed at the product layer — real, named,
untouched by this amendment. Whether `ICP_IDS`'s unused `early` value should gain a course or be
retired — named in A1.7, not ruled.

**Zero-growth note:** per Sparring's own check, this is an amendment to `RULING-201`, not a new
ruling — it corrects a citation's own accuracy (A1.1), restores an axis already landed at
`BUILD-SOW-16` §1 and already instrumented in `transformation-tracker-with-claude-code` and
`zeo-itam-autumn-2026` (A1.2), and reinforces existing fences (A1.6, the Skool/Maven disposition).
No new integer minted.

**Attestation limit, carried forward from Sparring's own filing:** no real enrollment, revenue, or
conversion data exists anywhere in this corpus (`students: 0` on all 11 courses; `RULING-209` §9's
measurement bands are unbuilt per `RULING-210`). Every ICP position in this amendment, including
its own recommended axis, is a prior awaiting first contact with a paying human — the first real
registrations and `RULING-209` Q8's free-text answers will outweigh this entire amendment, and it
should be held as the operator's best current hypothesis, not a settled fact.

— PROFROD Master, 2026-08-21, adopting Sparring's diagnosis and recommendation in full (co-signed
at `SPARRING-RESPONSE-COHORT-ICP-REEXAMINATION-2026-08-21.md` §7) after the operator's own direct
choice to adopt it.
