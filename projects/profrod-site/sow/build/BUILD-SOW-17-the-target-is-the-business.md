---
sow: build
project: profrod-site
rev: p
n: 17
schema_rev: 16
created: 2026-08-05
updated: 2026-08-05
supersedes: o
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org-build
work_repo: profrod-site
work_worktree: /Users/riverar/repos/profrodai/profrodai/profrod-site-build
branch: feat/build
last_host: ENG-UK-0006
last_head_sow_repo: 2aec7db
last_head_work_repo: f05e7ee
issue_first: true
ledger:
  - claim: THE-OPERATOR-HAS-RETIRED-RASA-AS-A-DESIGN-CONSTRAINT-TWICE-AND-IT-KEEPS-RETURNING
    state: FINDING
    commit: profrodai/org@2aec7db
    check: "Operator, 2026-08-05, verbatim: 'forget about that, all that is outdated, we are building now the bridge to exit rasa, we don't care what they think at rasa.' And again, after RULING-025 landed still reasoning from the fence: 'again, we don't care about Rasa, we care about our own future. You get distracted on irrelevant topics.' TWO statements, one session. MEASURED: the Rasa Compatibility Constraint is load-bearing in FOUR documents this corpus reads - the brand guide s4, the site spec s0/s1/s2/s4, RULING-005 s4, and RULING-024's inherited framing - and every one of them still reads as live. A constraint retired in conversation and live in four documents will keep resurfacing in every ruling any seat writes, because the seats read documents, not transcripts. THIS FILING IS THE FIRST RECORD OF THE RETIREMENT."
  - claim: the-optimisation-target-is-the-business-being-built-not-the-employer-being-left
    state: FINDING
    commit: profrodai/org@2aec7db
    check: "Operator's framing, same session: 'we must optimize for what it makes sense and what guarantees building the next business like hormozi or similar.' The named comparables are cohort/education businesses at scale. What that changes concretely, and it is not cosmetic: the site's job stops being 'a free educational surface that stays Rasa-safe' and becomes 'a funnel with a free top and a paid product at the bottom.' Under the OLD frame profrod.ai's only permitted conversions were a YouTube subscribe and an optional email opt-in (site spec s1). Under the NEW frame the email list is the ASSET and the cohort is the product it exists to sell. Those are different sites with different success measures."
  - claim: THE-SITE-TO-COURSE-MAPPING-IS-TAGS-NOT-CONTAINERS-AND-NO-RESTRUCTURE-IS-NEEDED
    state: FINDING
    commit: profrod-site@f05e7ee
    check: "The zeo Sparring's reconciling rule, co-signed by this seat and ratified by RULING-025 s2: ROLE IS A TAG, NEVER A CONTAINER. Applied, the three layers resolve without conflict: (1) THE LIBRARY stays artifact-organised - the 24 routes are unchanged, RULING-025 s2 explicit; role appears as a tag on an item, never as a section or a URL. (2) THE TEACHING UNITS carry three fields - block, role tag(s), operator-cut yes/no - so any product is a QUERY over tagged atoms rather than a restructure. (3) THE COMMERCIAL SURFACE is organised by BUSINESS SITUATION and is one page. MEASURED CONSEQUENCE: the work is a tag field on content plus one new page. Not an information-architecture rebuild. That is the whole answer to 'what is the mapping if not role'."
  - claim: THE-CUT-IS-UNNAMED-AND-THAT-IS-THE-BLOCKING-ITEM
    state: FINDING
    commit: profrod-site@f05e7ee
    check: "The zeo Sparring's response: 'The cut's NAME is brand-lane work (profrod Master + brand canon), not this seat's; the course architecture will reference it as the operator cut until named.' So both the course lane and this seat are holding a placeholder. A product a buyer cannot say out loud has no page, no application form, and no email subject line. THIS IS THE ONE ITEM BLOCKING /school, and it is neither seat's to invent alone: it is brand canon, which is the profrod Master's with the operator's ratification."
requested_by: "unknown - pre-schema prose"
done_when: "unknown - pre-schema prose"
restaufwand: "unknown - pre-schema prose"
resolved_by: "ruling: 025"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by,done_when,restaufwand,resolved_by"
---

# PROFROD-SITE BUILD SOW-17 - Rasa is not the target, and the mapping is tags

> **Created:** 2026-08-05 - supersedes rev-o - **Status: RULING-REQUESTED**,
> **lifecycle: ESCALATION**. Filed at the operator's direction after `RULING-025 s1` fenced
> `/school` on a constraint the operator had already retired in conversation, twice.
> Cites `profrodai/RULING-005 s4`, `-014 s1`, `-017`, `-024 s2`, `-025 s1/s2/s3`, the zeo
> Sparring's axis response, `BUILD-SOW-16`. ASCII-only.

## 0 - WHY THIS IS FILED, AND WHY IT IS NOT A COMPLAINT ABOUT A RULING

`RULING-025 s1` is correctly reasoned from the corpus as it stood. Its argument - that withholding a
price does not convert a conversion surface into an information surface - **is right, and this seat
accepts it as a correction.**

**It is also reasoning from a constraint the operator had retired in the same session.** That is not
the Master's failure. `RULING-014 s1` says an unfiled decision does not exist, and the retirement
was unfiled. `BUILD-SOW-16 s6` recorded it as a receipt.

**This filing exists because a receipt in one SOW will not stop it recurring.** The Rasa constraint
is load-bearing in FOUR documents every seat reads at boot. Until those documents change or a ruling
supersedes them, **every seat will keep re-deriving the fence**, and the operator will keep spending
turns saying "we don't care about Rasa." That is the visible cost and it has now been paid twice in
one session.

## 1 - WHAT THE OPERATOR ACTUALLY SAID, AND WHAT IT CHANGES

> *"we are building now the bridge to exit rasa, we don't care what they think at rasa"*
> *"we must optimize for what it makes sense and what guarantees building the next business like
> hormozi or similar"*

**The frame inverts.** Under the old one, Rasa compatibility was the boundary condition and the
site's non-commercial posture was derived from it - profrod.ai was free BECAUSE commerce would break
the cross-promotion lane. Under the new one, **the site is the top of a funnel whose bottom is a
paid cohort**, and free content is free because that is what fills a funnel, not because an employer
requires it.

**Same site, opposite reasoning, and the difference shows up in every downstream decision:** whether
the email list is an opt-in courtesy or the core asset; whether `/school` is fenced or is the point;
whether "no pre-announcement of future content" protects a lane or costs a waitlist.

**Not disputed by this filing:** the anti-hype commitments, the register, the no-income-claims rule.
Those are about QUALITY and they are why a 5k buyer trusts the offer at all - they survive the frame
change intact and this seat argues they get MORE important, not less, because the comparables named
by the operator are a category where trust is the scarce good.

## 2 - THE MAPPING, ANSWERED (ledger claim 3)

The operator's question - *"we did not determine what is here the mapping then if it is not by role
or profile"* - resolves through the zeo Sparring's rule, already co-signed and ratified:

**ROLE IS A TAG, NEVER A CONTAINER.**

| layer | organised by | changes needed |
|---|---|---|
| **the library** (24 routes) | ARTIFACT TYPE - articles, videos, notes, lab, stack, courses | **none.** `RULING-025 s2` explicit. Role becomes a TAG on items. |
| **the teaching units** (6 blocks) | BLOCK, with role tags + `operator-cut: yes/no` | a tag field. The zeo Sparring owns the values. |
| **the commercial surface** (1 page) | BUSINESS SITUATION - "you run something with cashflow and manual work" | one new page. |

**A product is then a QUERY, not a rebuild.** The operator cut is `blocks 1,5,6`. A future harness
cohort is `role:harness-engineer`. The ITAM semester is all blocks in sequence. Nothing is authored
twice and no surface is restructured when a new product appears.

**This is the answer to "what is the mapping."** It is tags, and the site work is a tag field plus a
page.

## 3 - THE THREE THINGS THIS SEAT CANNOT DECIDE

**(a) DOES `RULING-005 s4` LIFT?** Operator authority, operator's to lift. `RULING-025 s1` fences
`/school` on it. The operator has retired the reasoning behind it twice in conversation. **Until it
is lifted in the corpus, this seat builds `/school` behind the dev gate and does not route it** -
which costs nothing and is what `RULING-025 s6` instructs.

**(b) WHAT IS THE CUT CALLED?** Blocking. Brand canon, profrod Master + operator. Both this seat and
the zeo Sparring are holding "the operator cut" as a placeholder, and **a placeholder cannot ship on
a page a buyer reads.**

**(c) DO THE FOUR DOCUMENTS GET AMENDED?** The brand guide s4, the site spec s0/s1/s2/s4,
`RULING-005 s4`, and `RULING-024`'s inherited framing all still teach the Rasa constraint as live.
**This seat's lean: one ruling that supersedes the constraint across all four**, rather than four
edits - because the brand documents are the operator's canon and not this corpus's to rewrite, but a
ruling can reach further than an edit (`RULING-017 s6`'s own reasoning). **Without it, every future
seat re-derives the fence from documents, exactly as the Master just did, correctly.**

## 4 - WHAT THIS SEAT DOES MEANWHILE

**Unfenced and proceeding:** the Sovereign Agents copy sweep (50 literals measured at
`BUILD-COPY-211`, sorted rename / legitimate / operator-ruled); `/school` built behind the dev gate
per `RULING-025 s6`; `RULING-024`'s remaining steps, all still startable.

**Not proceeding:** routing `/school` publicly; any restructure of the 24 routes; naming the cut.

## 5 - RESUME POINTER

**State:** `profrod-site@f05e7ee` on `feat/build`, pushed, gate green.
`profrodai/org@2aec7db`, pushed.

**Next act:** the copy sweep, then `/school` behind the gate.

**Owed to this filing:** (a) the fence, (b) the name, (c) the four documents.

## CHANNEL AUDIT

All decisions, findings and ruling-requests this session are filed in the SOW chain: **yes, as of
this file.** The operator's two retirement statements and the funnel framing are recorded here
because they exist nowhere else in the corpus - which is precisely why `RULING-025` could not have
accounted for them.
