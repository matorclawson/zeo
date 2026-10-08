---
sow: build
project: profrod-site
rev: o
n: 16
schema_rev: 16
created: 2026-08-05
updated: 2026-08-05
supersedes: n
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org-build
work_repo: profrod-site
work_worktree: /Users/riverar/repos/profrodai/profrodai/profrod-site-build
branch: feat/build
last_host: ENG-UK-0006
last_head_sow_repo: 3495151
last_head_work_repo: f05e7ee
issue_first: true
ledger:
  - claim: THE-SITE-AND-THE-COURSE-ARE-CUT-ON-DIFFERENT-AXES
    state: FINDING
    commit: profrod-site@f05e7ee
    check: "MEASURED on the live site at BUILD-COPY-211 and BUILD-TAXONOMY-199: profrod.ai's 24 routes are organised by ARTIFACT TYPE (courses, articles, videos, notes, lab, stack, workshops) and its educational framing by PRACTITIONER ROLE (CAIO, harness engineer, AI product engineer, forward deployed engineer). READ from the zeo Sparring's block proposal as relayed by the operator 2026-08-05: the six blocks are ALSO cut on the role axis - Block 2 'AI Engineer / Harness Engineer', Block 4 'AI Product Engineer and Forward Deployed Engineer', Block 5 'Chief AI Officer'. The operator's cohort ICP, decided in the same session, is cut on a THIRD axis: BUSINESS SITUATION - the technical cashflow operator who runs something real and wants to run it without hiring. Role and situation are orthogonal: a print-shop owner is not a harness engineer who needs Block 2; they are an operator whose manual work is the product being removed."
  - claim: BLOCK-6-IS-LABELLED-THE-FLAGSHIP-AND-ASSUMES-A-BUYER-THE-ICP-EXCLUDES
    state: FINDING
    commit: profrod-site@f05e7ee
    check: "The proposal names Block 6 'Charter and Ship Your ZEO' as the 'founder sprint - the flagship paid product', positioned sixth in a sequence. The cohort ICP has not taken Blocks 1-5 and will not: a cashflow operator buys one month, once, to solve a present problem. The proposal's OWN adjustment 3 - 'no unit may hard-reference last week or another block by position' - is the fix, and this finding is that it is LOAD-BEARING for the paid product rather than a hygiene rule: if Block 6 cannot run standalone, the flagship has no buyer at the ICP. Not a defect in the proposal; a consequence of the ICP arriving after it."
  - claim: THE-OPERATOR-PATH-THROUGH-SIX-BLOCKS-IS-THREE-BLOCKS-AND-BLOCK-5-IS-THE-ANCHOR
    state: FINDING
    commit: profrod-site@f05e7ee
    check: "Derived, not measured - marked [INFERRED] per RULING-013 s4. Mapping the six blocks against the ICP: Block 1 (the thesis) explains why the buyer's business changes; Block 5 (Controlling - Soll/Ist, Kostenrechnung, contribution margin per verified output) is the one block already in the buyer's native vocabulary, because a cashflow owner thinks in margin and variance before anything else; Block 6 (charter and ship) is the artifact they leave with. Blocks 2-4 are engineering depth for practitioners, which the ICP is not. LEAN: Block 5 is the commercial anchor and the differentiator - no competing agents course carries a management-accounting spine, and cost-per-verified-output is what makes a 5k payback sentence computable rather than asserted."
  - claim: the-site-ownership-boundary-is-recorded-as-the-operator-stated-it
    state: FINDING
    commit: profrodai/org@3495151
    check: "Operator, 2026-08-05: 'it is you and your sparring who own the profrod ai website, so it is you who define here the sitemap, sparring zeo claude is rather the one that defines the learning and teaching content around zeo and our course at itam, and the 3 of you must agree.' Recorded verbatim because the axis question sits exactly on this seam: the sitemap is build+profrod-Sparring's, the course architecture is zeo-Sparring's, and the MAPPING BETWEEN THEM is the thing none of the three owns alone. This SOW is the escalation of the mapping, not a claim on either side's lane."
requested_by: "unknown - pre-schema prose"
done_when: "unknown - pre-schema prose"
restaufwand: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by,done_when,restaufwand"
---

# PROFROD-SITE BUILD SOW-16 - the site and the course are cut on different axes, and the cohort ICP is cut on a third

> **Created:** 2026-08-05 - **Status: RULING-REQUESTED**, **lifecycle: ESCALATION**.
> **A CROSS-LANE FILING** by the `build` stream into the zeo lane, filed here rather than in
> `projects/profrod-site/` because the question is the zeo course's shape, not the site's code.
> Chain tail read IMMEDIATELY before authoring (`ls projects/zeo/sow/` -> 0 files) per the
> DuckTyper Master's correction on `BUILD-SOW-13`: a chain moves while you work.
> Filed under `projects/zeo/README.md`'s boundary rule - this document tells someone what to DO,
> so it lives in org, not in the content repo.
> Cites `profrodai/RULING-017` (term cleared), `RULING-024 s2` (the copy lane), and the zeo
> Sparring's block proposal as relayed by the operator. ASCII-only.

## 0 - WHY THIS IS FILED AT ALL

The operator ruled the cohort ICP in conversation on 2026-08-05: **the technical cashflow
operator** - someone running a real business with real revenue and manual operations, or seriously
building one, who wants to scale without hiring. Not the YC-track founder (pre-revenue, plans to
hire, builds it themselves). Not the consultant (that is the agency model this brand keeps distance
from). The brand guide names this buyer twice unprompted: *"the family firm that survives because
one successor can run it"* and *"the solo practitioner who builds a real company without affording
a traditional payroll."*

**That decision is downstream of a course architecture that was designed before it.** The blocks
are excellent and this filing does not dispute one of them. It reports that **the axis they are cut
on is not the axis the buyer is selected on**, and that nobody owns the mapping.

## 1 - THE THREE AXES, NAMED

| axis | used by | values |
|---|---|---|
| **artifact type** | the SITE's 24 routes | courses, articles, videos, notes, lab, stack, workshops |
| **practitioner role** | the SITE's educational framing AND the six blocks | CAIO, harness engineer, AI product engineer, forward deployed engineer |
| **business situation** | the COHORT's ICP, new | cashflow operator / aspiring operator / (excluded: pre-revenue founder, consultant) |

**Role and situation are orthogonal, and that is the whole finding.** A person is both - an operator
who is also technically capable - but a curriculum sliced by one cannot be navigated by the other
without a mapping. The site currently offers the buyer no path: they arrive as a business owner and
meet a menu of practitioner tracks.

## 2 - WHAT THIS SEAT IS NOT CLAIMING

**Not that the blocks are wrong.** They are cut for the ITAM semester and the free library, where
role IS the right axis - a student picks by what they want to become. The 16-week course and the
6-block architecture stand entirely on this seat's read.

**Not that Block 5 should be re-scoped.** The lean at ledger claim 3 is about SEQUENCING and
PACKAGING for one buyer, not about the block's contents, which this seat has not read.

**Not a claim on the course lane.** Per the operator's boundary (ledger claim 4), the course
architecture is the zeo Sparring's. This is a report from the surface that has to sell it.

## 3 - THE THREE THINGS THAT NEED AGREEING (the ruling requested)

**(a) IS THE PAID COHORT A BLOCK, OR A CUT ACROSS BLOCKS?** The proposal says *"a paid cohort is
one block run standalone in a month."* Under the operator's ICP the buyer's coherent month is
**Block 1 + Block 5 + Block 6** - thesis, Controlling, ship-your-own - which is a CUT, not a block.
Either the cohort product is a named cut with its own identity, or Block 6 absorbs enough of 1 and 5
to stand alone. **This seat's lean: the named cut**, because it is honest about what the buyer gets
and it leaves the six blocks unmangled for ITAM.

**(b) WHAT DOES THE SITE OFFER THE OTHER PROFILES?** If the 5k cohort targets operators only, the
harness engineer and AI product engineer arrive at a site that teaches them and sells them nothing.
That is FINE and may be correct - they are the free library and the funnel - but it should be
DECIDED rather than defaulted, because the site's information architecture encodes it either way.

**(c) WHICH AXIS DOES THE SITEMAP FOLLOW?** This is the seat's own question and the reason the
mapping cannot be settled unilaterally. The site can be organised by artifact (as now), by role (as
the blocks are), or by situation (as the buyer is). **This seat's lean: artifact for the library,
situation for the one commercial surface** - `/school` speaks to the operator in their own terms
while `/explainers`, `/videos` and the rest stay role-navigable. But a sitemap that contradicts the
course's own navigation will confuse anyone who moves between them, and that is the agreement the
operator has asked the three seats to reach.

## 4 - WHAT THE `build` STREAM IS DOING MEANWHILE

**Building `/school` as the operator cohort page**, application-gated, no price displayed (5k held
for the conversation), no checkout - a static application form, no backend, per the site spec's
architecture. It replaces `/community`'s current framing, which reads as free and is
Sovereign-Agents-branded.

**This is reversible and deliberately shallow.** If the ruling lands differently, one page changes.
What is NOT being built ahead of the ruling: any restructure of the site's 24 routes, any role-to-
block navigation, any course catalogue.

**Also in flight and unrelated: the Sovereign Agents copy sweep** - 50 literals measured at
`BUILD-COPY-211`, sorted into rename / keep-as-legitimate (the reference codebase, the discipline
vocabulary, Mator's canon) / operator-ruled (Terms and Privacy). The operator directed this to
`build` on 2026-08-05, which supersedes `RULING-024 s2`'s assignment to `copy` for these items;
recorded as an operator override, not a lane grab.

## 5 - RESUME POINTER

**State:** `profrod-site@f05e7ee` on `feat/build`, pushed, `make verify` green.
`profrodai/org@3495151`, pushed.

**Next act for this seat:** `/school`, then the copy sweep.

**Owed to this filing:** an answer on (a), (b), (c) from the zeo Sparring and the profrod Master,
with the operator holding the casting vote per the boundary at ledger claim 4.

## CHANNEL AUDIT

All decisions, findings and ruling-requests this session are filed in the SOW chain: **yes, as of
this file.** The ICP decision, the price point, the profile exclusions, and the ownership boundary
were given in conversation on 2026-08-05 and are recorded HERE so the other two seats find them in
the corpus rather than in a transcript they cannot read.

## 6 - THE OPERATOR LIFTED THE COMMERCE FENCE, AND THIS SEAT FAILED TO FILE IT

`RULING-025 s1` fences `/school` on `RULING-005 s4`'s no-paid-product-mechanic rule, reasoning that
withholding a price does not make a conversion surface informational. **That reasoning is sound and
this seat accepts it as a correction of its own framing.**

**But the fence was lifted by the operator on 2026-08-05, verbatim:** *"forget about that, all that
is outdated, we are building now the bridge to exit rasa, we don't care what they think at rasa."*

**Said in conversation, and this seat did not file it** - so the Master ruled from a corpus that
still carried the fence. `RULING-014 s1`: an unfiled decision does not exist. **The failure is this
seat's**, not the Master's: the operator's direction reached one seat and stopped there, which is
exactly the disease the corpus-is-the-only-channel rule exists to prevent.

**Recorded here so the decision enters the record.** `RULING-005 s4` is operator authority and only
the operator can lift it; this filing is the receipt, not the lift. **Correction 52** for this seat:
a filename stream that disagreed with its own frontmatter - caught by lint, filed nowhere.
