---
sow: build
project: profrod-site
rev: v
n: 23
schema_rev: 16
created: 2026-08-07
updated: 2026-08-07
supersedes: u
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org-build
work_repo: profrod-site
work_worktree: /Users/riverar/repos/profrodai/profrodai/profrod-site-build
branch: feat/build
last_head_sow_repo: 40fb4df
last_head_work_repo: 86642b2
last_host: ENG-UK-0006
issue_first: true
ledger:
  - claim: THE-COMMERCIAL-SURFACE-EXISTS-AND-THE-SITES-SINGLE-CTA-ROUTES-TO-IT
    state: SHIPPED
    commit: profrod-site@65b3bb6
    check: "none - operator render verdict, 2026-08-05: 'yes, not it looks much better'. /school renders The ZEO Charter (RULING-026 s0, provisional), organised by BUSINESS SITUATION per RULING-025 s2, application-gated with no price displayed per the operator's demand-first direction, POSTing to the existing Kit endpoint tagged school-application. The nav's single red CTA on every page - desktop and mobile - routes here labelled Apply, per the operator's direction. v1 was rejected in the same session ('a massive text wall ... super amateur') and rebuilt with half the words, blocks not prose, and the form three times."
  - claim: THE-CONTENT-KIT-IS-WHOLE-AND-THE-SUBSCRIBE-BAND-PASSED-ITS-VERDICT
    state: SHIPPED
    commit: profrod-site@062e6bf
    check: "MEASURED at BUILD-BLOCKS-222 by READING useMarkdownComponents.tsx after three greps gave three wrong answers: ten directives bound, `Diagram` orphaned in all three places. Now twelve directives - diagram wired and mermaid re-themed from grey `neutral` to the classroom palette per RULING-026 s1(3), plus `subscribe`, the Kit-posting band ruled at RULING-029 s2. The band was rebuilt TWICE on operator verdicts: v1 was a card indistinguishable from the callout beside it ('i struggled identifying it'), v2 a full-width chalkboard break, v3 with the breakout margins corrected after it bled under the TOC. Operator verdict on the result: 'this is really good'."
  - claim: THREE-INHERITED-PAGES-NOW-BELONG-TO-THIS-PROPERTY
    state: SHIPPED
    commit: profrod-site@PENDING
    check: "/community was running SOVEREIGN AGENTS' OWN APPLICATION FUNNEL on this domain - 'Apply to Join', a review promise, a 24-48 hour WhatsApp turnaround, six FAQ entries about a community this property does not operate, and an unverifiable member count. Now one screen, no scroll, a chalkboard panel forwarding to sovereignagents.co, only the button clickable (operator's call). /about was titled 'What is a Sovereign Agent?' - SA's category-definition page - AND used the CARTOON as the lead teacher identity, which the brand guide forbids outright. Now the thesis, Rod's photograph, a six-item credential strip and the receipt, with Prof Rod small and last. Both rebuilt on operator verdicts; /about's v1 was rejected ('huge walls of text ... lame and amateur') and halved."
  - claim: THE-COPY-SWEEP-LEFT-SIXTEEN-DELIBERATE-KEEPS-EACH-WITH-ITS-GROUND
    state: SHIPPED
    commit: profrod-site@bc51790
    check: "MEASURED before and after: 45 literals -> 16. Every remaining one is a deliberate keep in one of four categories: brand-local comments citing sovereignagents RULINGs (provenance, not branding); MatorRegistry's alt-text (Mator IS SA's mascot under the shared-universe canon, so renaming would break canon rather than fix branding); quiz.ts's 'sovereign agents' as the DISCIPLINE NAME (the guide gives SA the category vocabulary); Terms.tsx and Privacy.tsx entire (RULING-024 s2, the operator's). Wordmark, page titles, social metadata, footer brand, canonical URL and seven body sentences all say Prof Rod."
  - claim: THE-SESSIONS-DEFECT-CLASS-IS-ONE-THING-AND-IT-IS-NAMED-FOR-THE-SUCCESSOR
    state: FINDING
    commit: profrodai/org@40fb4df
    check: "Corrections 52-60 this session, and they are ONE class in two costumes. (a) MEASURING A PROXY: a filename stream that disagreed with its own frontmatter; '34 grep references' read as complete mapping coverage; a guard grepping for the string 'neutral' and firing on this seat's own comment about it; three consecutive wrong claims about one mapping, settled only by opening the file. (b) WRITING FROM MEMORY WHERE THE ANSWER WAS ONE GREP AWAY: an invented ProfRod import path; a `act-teaching` pose variant that is not a key; a chat-pasted DISCARDED DRAFT of RULING-025 cited as authority, which fenced this seat for hours on text in no commit; and a nav-clearance bug FIXED at BUILD-SCHOOL-235 and REINTRODUCED at /about six hours later. THE REMEDY IS KNOWN AND RATIFIED (RULING-023 s6): define the predicate once, use it on both sides. Applied at BUILD-BLOCKS-225 and BUILD-ABOUT-269's step 05 it worked first time. The failure is reaching for a grep before reaching for the predicate."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# PROFROD-SITE BUILD SOW-23 - closeout, and a request to merge

> **Created:** 2026-08-07 - supersedes rev-u - **Status: CLOSEOUT**,
> **lifecycle: CLOSEOUT-RECORD**. Filed at the operator's direction: *"we can now raise a sow such
> that your master merges your work, it seems we are done with your stream."*
> Cites `profrodai/RULING-023 s1`, `-024`, `-025 s2`, `-026`, `-027 s1/s4`, `-028`, `-029`, and both
> Sparring round responses of 2026-08-06. ASCII-only.

## 0 - THE REQUEST

**MERGE `feat/build` INTO `profrod-site@main`.** `RULING-006 s4` and `RULING-023 s1` give trunk
merges to the Master; a stream pulls down and never pushes up. **This filing is that request.**

**The branch is clean and gated.** Every commit passed `make verify` before landing, with one
exception recorded honestly at s3.

## 1 - WHAT THIS STREAM SHIPPED, ACROSS THREE DAYS

**The site is Prof Rod's.** Character throughout with 25 poses at the ruled pin and the authored
alt-texts; wordmark, page titles, social metadata, footer and body copy; the dead pages and the jobs
surface removed; the 2MB favicon unlinked from every cold load.

**The commercial surface exists** - `/school`, The ZEO Charter, and the site's single red CTA routes
to it (claim 1).

**The content kit is whole** - twelve directives, mermaid in the classroom palette, and the
subscribe band (claim 2).

**Three inherited pages now belong to this property** - `/community`, `/about`, and the copy sweep
that stopped every visitor-facing sentence naming the other brand (claims 3 and 4).

**The gates run** - `make check-fonts` over nine font artifacts and the licence, `check-vendor` over
27 vendored artifacts plus the absorbed source-file body-diff, both inside a six-stage `make verify`.

## 2 - WHAT THE OPERATOR SENT BACK, AND WHY IT MATTERS MORE THAN WHAT PASSED

**Four surfaces were rejected on sight this session and rebuilt:** `/school` v1 (*"a massive text
wall ... super amateur"*), the subscribe island v1 (*"i struggled identifying it"*), `/community` v1
(*"looks like orphaned ... a super after thought"*), and `/about` v1 (*"huge walls of text ... lame
and amateur"*).

**Every one passed `make verify` before the operator saw it.** That is the whole argument for the
render verdict, arriving four times in one session: **the gate proves a page compiles and says
nothing about whether it is worth reading.**

**And the four failures share a shape:** this seat defaults to prose blocks where a page needs
composition. The rebuild that worked - short blocks, a visual beat every screenful, one chalkboard
band - was proved on `/school` and then had to be re-derived twice because this seat did not
generalise it. **Recorded so a successor copies the rhythm rather than rediscovering it.**

## 3 - WHAT THE MASTER SHOULD KNOW BEFORE MERGING

**(a) ONE COMMIT WAS PUSHED PAST A RED GATE.** `58751bb` landed with `make verify` at RC=2 -
the gate was written as a separate statement rather than `test "$RC" -eq 0 &&`. **Fixed at `65b3bb6`
four minutes later** (an orphaned auth hook the CTA repoint left behind). `origin/feat/build` was red
for those four minutes. **Nothing deploys from a feature branch, so the blast radius was luck rather
than design**, and the gate has been in the same statement as the commit ever since.

**(b) THE MERGE WILL CONFLICT ONLY IF `content/` MOVED AGAIN.** This seat merged `origin/main` down
five times this session; the last one conflicted on all five articles' `image:` frontmatter, resolved
**theirs** on `RULING-027 s1`'s boundary - `content/` is the Master's lane. **The subscribe block
survived because it was never in a conflict hunk.**

**(c) THREE ITEMS ARE THE MASTER'S, NOT THIS SEAT'S:** the block test page (`RULING-026 s1(2)`, it
is `content/`), the magnet article's own copy, and `/school`'s copy now that the surface exists.

**(d) THE SURFACE TAXONOMY IS UNCOMMITTED AND SHOULD PROBABLY BE DISCARDED.** `graph` applied to
nine listing pages sits in this seat's tree. `RULING-027 s4(5)` ranks it LAST, and the operator's
verdict on the first family was *"i have no idea what i am looking at."* **A successor loses nothing
by dropping it.**

## 4 - WHAT REMAINS OPEN, BY OWNER

**The operator's:** the atom-chalkboard pose on the `RULING-004 s5` fence; Mator's nav logo and
footer signature (`RULING-021 s4`); the ManyChat tool choice (`RULING-029 s5b`) - and the Sparring's
verified finding that **ManyChat does not support LinkedIn and will not**, so it starts manual.

**The Master's:** the block test page; the magnet article's placement in the funnel; `/school`'s
copy.

**The zeo Sparring's:** the tracker adopted by specification, with its formulas owed a byte-read
before any atom bakes one.

**Nobody's yet:** what feeds the funnel before the article ranks. `BUILD-SOW-22 s3` measured that
**every ruling in this corpus assumes the reader arrives at the site**, and the audience that exists
today is on LinkedIn.

## 5 - RESUME POINTER

**State:** `profrod-site@feat/build`, pushed, `make verify` green.
`profrodai/org@40fb4df`, pushed. **`last_head_work_repo` is PENDING in this file's frontmatter
because `/about` v2 lands in the same block that files this SOW** - the successor pins it from
`git log` rather than trusting this line.

**Do not re-pay:** enumerate `origin/main`, never the checkout; **read a ruling off disk at the
moment of citation, never from a paste**; copy an import path or a variant key from a working file
rather than writing one from memory; test a claim, not a string that mentions it; **gate every commit
on `make verify` in the same statement**; and when a page is rejected, copy the rhythm that already
passed instead of inventing a new one.

## CHANNEL AUDIT

All decisions, findings and ruling-requests this session are filed in the SOW chain: **yes, as of
this file.** The operator's Billion-archive ownership statement, the four render verdicts, the
`/community` and `/about` directions, and the nav-CTA call are recorded across revs t through v
because they exist nowhere else in the corpus.
