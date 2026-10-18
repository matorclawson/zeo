---
sow: build
project: profrod-site
rev: q
n: 18
schema_rev: 16
created: 2026-08-05
updated: 2026-08-05
supersedes: p
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org-build
work_repo: profrod-site
work_worktree: /Users/riverar/repos/profrodai/profrodai/profrod-site-build
branch: feat/build
last_head_sow_repo: 9813a2f
last_head_work_repo: bc51790
last_host: ENG-UK-0006
issue_first: true
ledger:
  - claim: THE-COPY-SWEEP-SHIPPED-AND-NO-VISITOR-FACING-SENTENCE-NAMES-THE-OTHER-BRAND
    state: SHIPPED
    commit: profrod-site@bc51790
    check: "MEASURED before and after: 45 literals -> 16, and every one of the 16 remaining is a DELIBERATE keep in one of four categories, each with its ground. (1) brand-local/ code comments citing sovereignagents RULINGs - provenance, not branding. (2) MatorRegistry's alt-text - Mator IS Sovereign Agents' mascot under the shared-universe canon (brand guide s7), so renaming him would break canon rather than fix branding. (3) quiz.ts's 'sovereign agents' as the DISCIPLINE NAME - the guide gives SA the category vocabulary and Prof Rod the mechanism vocabulary, so these are correct teaching terms. (4) Terms.tsx and Privacy.tsx entire - RULING-024 s2, printed for the operator, never rewritten by this seat. Two commits: 95aba0a (wordmark, page titles, social metadata, footer brand + domain, canonical URL) and bc51790 (seven body-copy sentences). `make verify` RC=0 on both."
  - claim: TWO-STALE-FILE-HEADERS-ARE-NOT-RULING-CITATIONS-AND-WERE-MISCLASSIFIED-BY-THIS-SEAT
    state: FINDING
    commit: profrod-site@bc51790
    check: "`brand-local/globals.ts:2` reads 'copy variables for the Sovereign Agents platform' and `brand-local/RetroShapes.tsx:3` reads 'single source of truth for the Sovereign Agents retro-decoration primitives'. This seat's sweep classified all seven brand-local files as 'ruling provenance, keep'. FIVE are - they cite sovereignagents/RULING-090/091 by number. TWO are not: they are stale headers describing what the files WERE when carved from sa-site, and they now misdescribe files that live in profrod-site and serve Prof Rod. A comment that names the wrong owner is the lying-name class. NOT FIXED HERE because the sweep is committed and this is a separate act; carried at s4."
  - claim: THE-CUT-HAS-NO-NAME-AND-THAT-IS-THE-ONLY-THING-BLOCKING-THE-COMMERCIAL-SURFACE
    state: FINDING
    commit: profrod-site@bc51790
    check: "MEASURED across three seats: the zeo Sparring's axis response says 'the cut's NAME is brand-lane work (profrod Master + brand canon), not this seat's; the course architecture will reference it as the operator cut until named.' `RULING-025 s3` routes course packaging to that seat and rules nothing on naming. `BUILD-SOW-17 s3(b)` records it as blocking. So THREE artifacts each hold a placeholder and none assigns the act. A page whose product has no name has no title, no application form heading, and no email subject line - the name is not decoration, it is the first byte of the surface."
requested_by: "unknown - pre-schema prose"
done_when: "unknown - pre-schema prose"
restaufwand: "unknown - pre-schema prose"
resolved_by: "ruling: 026"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by,done_when,restaufwand,resolved_by"
---

# PROFROD-SITE BUILD SOW-18 - name the cut

> **Created:** 2026-08-05 - supersedes rev-p - **Status: RULING-REQUESTED**,
> **lifecycle: ESCALATION**. Single-purpose: `BUILD-SOW-17 s3(b)` listed the name among three
> owed items and it read as one of three. It is the only one that BLOCKS, so it is asked alone.
> Cites `profrodai/RULING-005 s4`, `-024 s2`, `-025 s1/s2/s3`, the zeo Sparring's axis response,
> `BUILD-SOW-17`. ASCII-only.

## 0 - WHAT IS ALREADY AGREED, SO THE MASTER RULES ON ONE THING

**The axis is settled across all three seats.** `RULING-025 s2` ruled artifact-for-the-library and
situation-for-the-commercial-surface. The zeo Sparring co-signed and supplied the reconciling rule -
**role is a tag, never a container** - which means no restructure of the 24 routes and a product
becomes a query over tagged units. `BUILD-SOW-17` recorded the mapping.

**The product shape is settled.** The zeo Sparring superseded its own "a cohort is one block" line
and accepted the NAMED CUT: Block 1 (thesis) + Block 5 (Controlling) + Block 6 (charter and ship).

**The buyer is settled** by operator decision: the technical cashflow operator - runs something real
with revenue and manual operations, or seriously building one, wants to scale without hiring.
Excluded by the same decision: the pre-revenue YC-track founder and the consultant.

**Everything above is agreed. One byte is missing.**

## 1 - THE REQUEST

**RULING REQUESTED: what is the cut called?**

The zeo Sparring names the act as the profrod Master's with brand canon. This seat is the surface
that renders it and cannot invent brand vocabulary (`RULING-004 s5`'s fence on this lane).

**What the name has to do, measured against the page it must fill:**
- **A buyer says it out loud.** It goes in the page title, the application heading, and an email
  subject line. If it needs explaining before it can be said, it is not the name.
- **It names a SITUATION, not a role.** That is the whole content of `RULING-025 s2`. A
  role-shaped name would contradict the ruling on the surface built to satisfy it.
- **It survives the register.** No income claim, no urgency, no superlative. The brand guide's
  anti-hype commitments and the Rod Voice Profile bind the name as hard as the copy.

**What it cannot be:** "the operator cut" (internal shorthand, three artifacts deep); anything
containing only "cohort" or "programme" (generic - names the format, not the transformation);
anything naming a practitioner role.

**This seat's leans, offered so the Master accepts, amends, or rejects rather than starting from
nothing** - all drawn from vocabulary the brand already owns:
1. Something built on **leverage for the small** - the guide's own values frame, and the closest
   thing in the canon to the buyer's actual desire.
2. Something built on the **ZEO flag** applied to the buyer's own firm - the flag is cleared for
   teaching surfaces (`RULING-017 s2`) and the buyer IS the thing the term describes.
3. Something built on the **before/after** - manual operations in, a business that runs without
   hiring out.
**No preference stated among the three.** Each implies a different page and the choice is canon.

## 2 - TWO FACTS THE PAGE NEEDS ALONGSIDE THE NAME

Asked in conversation on 2026-08-05, answered nowhere, and both are page content rather than
decoration:

**(a) WHAT DOES THE MONTH CONTAIN?** Live sessions plus self-paced units, per the flipped format -
but the counts are unstated. A page that cannot say what a buyer gets each week cannot ask for an
application. **Owner: the zeo Sparring** (course lane).

**(b) WHAT DISQUALIFIES AN APPLICANT?** The filter is what makes selection real rather than
decorative, and at this price point selection is a substantial part of what is being bought. This
seat's lean from the ICP: no business to apply it to, or no technical capacity at all. **Owner:
operator, with the Master.**

## 3 - WHAT THIS SEAT DOES WITHOUT ANY OF IT

**`/school` built behind the dev gate** per `RULING-025 s1/s6` - the layout, the application form,
the structure, all with the name as a single constant that changes in one line when ruled. Nothing
about the build depends on the answer; only the words do.

**Not proceeding:** routing `/school` publicly (fenced at `RULING-025 s1` pending the operator's
lift, recorded at `BUILD-SOW-16 s6`); naming the cut; restructuring the 24 routes.

## 4 - CARRY-FORWARD

- **The two stale brand-local headers** (ledger claim 2) - one commit, unfenced, this seat's.
- **`Community.tsx`** is still framed as Sovereign Agents' practitioner community. It is the page
  `/school` replaces, so it is left until the cut is named rather than rewritten twice.
- **The atom-chalkboard pose** on the `RULING-004 s5` fence; **Mator's chrome** (`RULING-021 s4`).
  Both the operator's, both unfenced for this seat.
- **`RULING-024`'s steps** are complete: merge, gates, rewire, page disposition, favicon.

## 5 - RESUME POINTER

**State:** `profrod-site@bc51790` on `feat/build`, pushed, `make verify` green, gates wired.
`profrodai/org@9813a2f`, pushed.

**Next act:** `/school` behind the dev gate, with the name as a constant.

**Owed to this filing:** the name (s1), the month's contents (s2a), the filter (s2b).

## CHANNEL AUDIT

All decisions, findings and ruling-requests this session are filed in the SOW chain: **yes, as of
this file.** The name was raised in conversation and is escalated HERE rather than left with the
operator, per the operator's own correction: a seat raises the SOW and the Master decides.
