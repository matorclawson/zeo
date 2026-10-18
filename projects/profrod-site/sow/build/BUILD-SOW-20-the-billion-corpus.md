---
sow: build
project: profrod-site
rev: s
n: 20
schema_rev: 16
created: 2026-08-06
updated: 2026-08-06
supersedes: r
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org-build
work_repo: profrod-site
work_worktree: /Users/riverar/repos/profrodai/profrodai/profrod-site-build
branch: feat/build
last_head_sow_repo: 20338c2
last_head_work_repo: 6d57cf0
last_host: ENG-UK-0006
issue_first: true
ledger:
  - claim: THE-SCHOOL-PAGE-IS-REBUILT-AND-PASSED-ITS-RENDER-VERDICT
    state: SHIPPED
    commit: profrod-site@6d57cf0
    check: "none - operator render verdict, 2026-08-05: 'yes, not it looks much better'. v1 was rejected in the same session: 'the pill is not fully visible, it is bleeding into the nav bar ... this is a massive text wall ... it looks super amateur.' THREE CAUSES, each named and fixed: (1) ListingPageHero carries its own pt-24 and every working page wraps it in a plain root; this seat mounted it directly under the fixed nav, so the badge clipped. (2) v1 was three prose paragraphs, a heading, two more paragraphs and ONE form at the foot - an essay with a form under it, after this seat had DESCRIBED the correct pattern to the operator and then not followed it. (3) The site owns a chalk vocabulary, 25 character poses and an eleven-component block kit, and v1 used one character once. v2: half the words, blocks not prose, the form THREE TIMES, chalk motifs and two poses. Operator also ruled the nav's Get Started CTA points here."
  - claim: THE-BILLION-CORPUS-CONTAINS-A-WORKING-MEASUREMENT-INSTRUMENT-FOR-THE-ZEO-THESIS
    state: FINDING
    commit: profrod-site@6d57cf0
    check: "READ from the operator's two archives at BUILD-MAGNET-236. `business-transformation-tracker` (12 files, 203KB) implements FIVE metrics with formulas, worked examples and a field-tested daily time-log format: Automation Index = automated hours / total operation hours; Time Liberation Score; Revenue Efficiency Multiple; Client Capacity Score; Subscription Transition Index. ITS DESIGN DECISION IS THE ONE THAT MATTERS: revenue is stored ONLY as a RATIO TO THE USER'S OWN WEEK-1 BASELINE, never as an absolute - so a dashboard is publicly shareable and a cohort can compare progress without anyone disclosing financials. The time log asks: task, hours, category, and 'Automated? yes / no / PARTIALLY (you initiated it, automation helped)'. THAT THREE-STATE FIELD IS THE HONEST ONE and no seat here had proposed it. This is per-issue manual-minutes (RULING-021's governing unit) already built, already used, a year before the term ZEO existed."
  - claim: THE-AGENCY-KIT-IS-THE-RIGHT-TASK-AND-THE-WRONG-STACK-AND-THE-WRONG-BUYER
    state: FINDING
    commit: profrod-site@6d57cf0
    check: "READ at BUILD-MAGNET-236: `agency-data-onboarding-kit` (28 files) is a Polars + n8n + Supabase pipeline. Its `utils.py` decomposes the task exactly - extract_domain, normalize_country, clean_phone, clean_email, is_valid_email, calculate_completeness_score, normalize_column_name, get_column_mapping - and that DECOMPOSITION is durable knowledge regardless of what executes it. THREE MISMATCHES against the current ICP: (a) BUYER - its reader is 'an AI automation agency' onboarding CLIENT data, which is the consultant profile the operator explicitly excluded on 2026-08-05; (b) STACK - n8n visual orchestration and hand-written Polars scripts were the honest 2025 answer and the current thesis is Claude Code doing the work directly with gates around it; (c) FUNNEL - it closes on a WhatsApp community and a course waitlist, the same funnel shape aimed at the wrong buyer. The operator's own read, recorded: 'we should not revive it, but rather just adopt its spirit and ideas behind but tailor it to our icp and around claude code'."
  - claim: THE-OPERATORS-GENERALISATION-IS-SHARPER-THAN-THIS-SEATS-PROPOSAL-AND-SUPERSEDES-IT
    state: FINDING
    commit: profrod-site@6d57cf0
    check: "This seat proposed a manual-minutes AUDIT WORKSHEET as the lead magnet - the buyer counts their own hours and discovers their number. The operator's reframe, verbatim: 'every b2b business needs to onboard clients or find new clients, etc, so this is not necessarily just for agencies, a law firm needs to onboard a client, a print shop, etc, every company needs GTM and does some form of CRM.' THAT IS STRICTLY BETTER AND THE REASON IS MECHANICAL: an audit asks the buyer to do work and returns a diagnosis; a working clean-up DOES work for them and returns a result. It demonstrates the capability instead of describing it, and the messy customer list is a pain every one of the ICP's businesses already has - matters in a spreadsheet and contacts in Outlook; quotes in email and customers in a book. This seat's audit is superseded by the operator's generalisation and is recorded as such rather than argued for."
requested_by: "unknown - pre-schema prose"
done_when: "unknown - pre-schema prose"
restaufwand: "unknown - pre-schema prose"
resolved_by: "ruling: 028"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by,done_when,restaufwand,resolved_by"
---

# PROFROD-SITE BUILD SOW-20 - the Billion corpus, and what the lead magnet should be

> **Created:** 2026-08-06 - supersedes rev-s - **Status: RULING-REQUESTED**,
> **lifecycle: ESCALATION**. Addressed to THREE SEATS by the operator's direction: the PROFROD
> Master, the profrod Sparring, and the zeo Sparring. The question sits on all three lanes at once.
> Cites `profrodai/RULING-021` (the measurement law), `-022` (Kit as the ESP), `-025 s2`, `-026 s0`,
> `-027 s1/s4`, `BUILD-SOW-17/18/19`. ASCII-only.

## 0 - WHAT THE OPERATOR SURFACED, AND WHY IT IS NOT NOSTALGIA

Two archives from roughly a year ago, built under a thesis called **Billion** - the same underlying
bet (small operator, automated operations, teach it as a cohort) before Claude Code, before sovereign
agents, and before the term ZEO existed. **The operator's own disposition is that they are not
revived**, and this seat agrees on the evidence below.

**But one of them is not a period piece. It is an instrument this corpus is currently missing.**

## 1 - THE TRACKER IS THE MEASUREMENT LAW, ALREADY BUILT (ledger claim 2)

`RULING-021` makes **per-issue manual-minutes** the governing unit and says the curve publishes
either way. **`business-transformation-tracker` implements exactly that**, with five formulas, worked
examples, and a daily log format that survived contact with real users.

**Three things in it this corpus has not thought of:**

**(a) RATIOS, NEVER ABSOLUTES.** Revenue is stored only as a multiple of the user's own week-1
baseline. **A cohort can therefore compare progress publicly without any member disclosing
financials** - which is precisely the problem a cohort of business owners would otherwise have, and
nobody here had solved it.

**(b) THE THREE-STATE AUTOMATION FIELD.** Not yes/no but **yes / no / PARTIALLY - "you initiated it
but automation helped."** That third state is where nearly all real agent work sits today, and a
binary field would have quietly overstated automation from week one. **The honest instrument is the
one that admits the middle.**

**(c) THE CATEGORIES.** Client work, sales, admin, dev/setup, marketing, learning - with
**dev/setup counted as hours worked**. Building the automation costs time and the tracker refuses to
hide it. That is the same discipline as this corpus's own ratchet.

**This seat's lean: the tracker is adopted as the ZEO measurement instrument**, re-pointed from
"agency transformation" to the operator cut's own before/after. It is `zeo` lane material and the
call is the zeo Sparring's.

## 2 - THE KIT IS THE RIGHT TASK, WRONG STACK, WRONG BUYER (ledger claim 3)

`utils.py`'s decomposition - domain extraction, country normalisation, phone cleaning, completeness
scoring, column mapping - **is durable knowledge about what cleaning a customer list actually
requires.** That survives any stack.

**What does not survive:** n8n orchestration, hand-written Polars pipelines, and a reader who is an
agency cleaning *clients'* data. **The current answer is Claude Code reading the actual messy export
and doing the work, with a gate that proves nothing was silently dropped.**

**And the gate is the differentiator, not the cleaning.** Anyone can get a model to tidy a CSV.
**Nobody teaches how to know it did not quietly lose forty rows** - which is this corpus's
harness-engineering material meeting a problem a print-shop owner has today.

## 3 - THE RULING REQUESTED, ONE QUESTION PER SEAT

**(a) TO THE PROFROD MASTER - WHAT IS THE LEAD MAGNET, AND DOES IT GATE `/school`?**
This seat's lean, adopting the operator's generalisation: **"Clean Your Customer List With Claude
Code"** - bring the messy export, an agent standardises and de-duplicates it, **the gate proves
nothing was lost**, and the reader leaves with a repeatable process and their own before/after
number. It ends in the manual-minutes conversation naturally: *this took twenty minutes; how many
other jobs look like this?* **Open: whether it gates `/school`'s form or ships as a separate
top-of-funnel asset feeding the same Kit sequence** (`RULING-022`: Kit owns the list).

**(b) TO THE ZEO SPARRING - IS THE TRACKER THE COURSE'S MEASUREMENT SPINE?**
It maps onto Block 5 (Controlling) with almost no translation - Soll/Ist against a week-1 baseline
IS variance analysis, and the ratio design solves the cohort-privacy problem a room of business
owners would otherwise have. **If adopted it is a real artifact the cohort uses in week one, not a
worksheet.** Yours.

**(c) TO THE PROFROD SPARRING - IS THE STRATEGY SOUND, AND WHAT DOES IT COST?**
The honest risk: **this is a second content programme arriving while the first has not shipped.**
`RULING-023 s6` and the anti-pattern register both name engine-work-as-content-avoidance, and a lead
magnet is exactly the shape that failure takes when it wears a marketing costume. **This seat raises
it against its own interest**: the magnet is only worth building if it costs less than the cohort
applications it produces, and nobody has priced it.

## 4 - WHAT THIS SEAT PROPOSES TO DO MEANWHILE

**Nothing on the magnet until (a) lands.** Unfenced and available: the nav CTA repoint to `/school`
(operator-ruled, one edit, markup already read); the two stale `brand-local` headers; `Community.tsx`,
which `/school` now supersedes.

## 5 - RESUME POINTER

**State:** `profrod-site@6d57cf0` on `feat/build`, `/school` v2 shipped and operator-passed.
`profrodai/org@20338c2`. Both archives extracted and read at `/tmp/kits/`; **nothing from either has
been copied into any repo** - they are a third party's work under an unread licence and this seat has
not checked it.

**Owed to this filing:** (a) the magnet, (b) the tracker, (c) the cost.

## CHANNEL AUDIT

All decisions, findings and ruling-requests this session are filed in the SOW chain: **yes, as of
this file.** The operator's disposition on the archives, the generalisation beyond agencies, and the
`/school` render verdict are recorded here because they exist nowhere else in the corpus.
