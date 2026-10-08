---
sow: build
project: profrod-site
rev: t
n: 21
schema_rev: 16
created: 2026-08-06
updated: 2026-08-06
supersedes: s
status: HANDOVER
lifecycle: HANDOVER
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org-build
work_repo: profrod-site
work_worktree: /Users/riverar/repos/profrodai/profrodai/profrod-site-build
branch: feat/build
last_head_sow_repo: a1c045d
last_head_work_repo: 65b3bb6
last_host: ENG-UK-0006
issue_first: true
standdown_cause: CONTEXT-DEGRADED
standdown_ground: "four defects in five consecutive blocks, all in work this seat had done correctly forty times earlier the same session: BUILD-BLOCKS-223 a guard grepping for the string 'neutral' and firing on this seat's own comment explaining the change; BUILD-SCHOOL-232 an import path invented from memory when three working pages sat one grep away; BUILD-BLOCKS-219/220/221 three consecutive wrong claims about one mapping, settled only by opening the file; BUILD-CTA-239 a commit pushed past a RED `make verify` because the gate was written as a separate statement instead of `test $RC -eq 0 &&`. The last one is not a wrong measurement - it is a MISSING GATE, and it left origin/feat/build red for four minutes. CLAUDE.md s9's degradation tells, met."
next_three_acts:
  - "`git -C <work> fetch origin && git merge origin/main --no-edit && make verify` - the trunk moved seven times in this session and the Master commits to it directly (RULING-027 s1 bounds them to content/, this seat to src/)."
  - "Read RULING-026, -027, -028 OFF DISK with `git show origin/main:<path>` before citing any of them - this seat fenced itself for hours on a DISCARDED DRAFT of RULING-025 quoted from a chat paste (correction 57)."
  - "Then RULING-027 s4's order: /school is shipped and operator-passed, so the next unstarted item is Community.tsx, which /school supersedes. The surface taxonomy is LAST by ruling and by the operator's own verdict."
ledger:
  - claim: THE-BILLION-ARCHIVES-ARE-THE-OPERATORS-OWN-WORK-AND-RULING-028-s6-IS-DISCHARGED
    state: FINDING
    commit: profrodai/org@a1c045d
    check: "Operator, 2026-08-06, verbatim: 'billion was all my work, all the content that i shared with you belongs to me and to nobody else.' `RULING-028 s6` ruled that no line, file, formula or field name from either archive enters any profrodai repo until the operator states who owns them, and named that as the ONLY item in the ruling waiting on the operator. IT IS ANSWERED AND FILED HERE, because a statement made in conversation is not in the corpus - which is the exact failure this seat committed on 2026-08-05 when the operator retired the Rasa constraint twice in chat, this seat did not file it, and the Master then correctly ruled from a fence that no longer existed (RULING-025's discarded first draft, BUILD-SOW-16 s6). NOTHING HAS BEEN COPIED and this filing does not copy anything; it removes the block."
  - claim: THE-COMMERCIAL-SURFACE-SHIPPED-AND-PASSED-ITS-RENDER-VERDICT
    state: SHIPPED
    commit: profrod-site@65b3bb6
    check: "none - operator render verdict, 2026-08-05: 'yes, not it looks much better'. /school renders The ZEO Charter (RULING-026 s0, provisional), organised by BUSINESS SITUATION per RULING-025 s2, application-gated with no price displayed per the operator's demand-first direction, POSTing to the existing Kit endpoint tagged school-application (RULING-022: Kit owns the list). The nav's single red CTA on every page - desktop and mobile - now routes here labelled Apply. v1 was rejected by the operator in the same session ('a massive text wall ... super amateur') and rebuilt: half the words, blocks not prose, the form three times, chalk motifs and two character poses."
  - claim: THE-DIAGRAM-DIRECTIVE-WAS-ORPHANED-IN-THREE-PLACES-AND-IS-NOW-WIRED-AND-THEMED
    state: SHIPPED
    commit: profrod-site@3601a52
    check: "MEASURED at BUILD-BLOCKS-222 by READING useMarkdownComponents.tsx after three greps gave three wrong answers: ten directives bound (callout tabs steps checkpoint solution run files embed cta scrolly), and `Diagram` present in NO type, NO import and NO map key. Wired across all three; mermaid re-themed from grey `neutral` to the classroom palette (Warm Cream #F6EFE1, Soft Charcoal #2E2A26, Sweater Red #C8402F, Chalkboard Green #2F4A43, Space Grotesk) per RULING-026 s1(3). `make verify` RC=0. THE RENDER IS NOT CLAIMED - a diagram is perceptual and the operator's eyes are the verdict; the Master's ZEO article carries one and is the natural first test now that both halves are on the trunk."
  - claim: NO-VISITOR-FACING-SENTENCE-NAMES-THE-OTHER-BRAND
    state: SHIPPED
    commit: profrod-site@65b3bb6
    check: "MEASURED before and after: 45 literals -> 16, each remaining one a deliberate keep with its ground - brand-local comments citing sovereignagents RULINGs (provenance); MatorRegistry's alt-text (Mator IS SA's mascot under the shared-universe canon, so renaming breaks canon rather than fixing branding); quiz.ts's 'sovereign agents' as the DISCIPLINE NAME (the guide gives SA the category vocabulary); Terms.tsx and Privacy.tsx entire (RULING-024 s2, the operator's). Wordmark, page titles, social metadata, footer brand and domain, canonical URL, and seven body sentences all say Prof Rod. Three stale file headers naming the other brand as OWNER were corrected at 58751bb after this seat had misclassified two of them as ruling provenance."
  - claim: THE-SEATS-CONVERGED-ON-THE-MAGNET-AND-THIS-SEATS-OWN-PROPOSAL-WAS-SUPERSEDED-TWICE
    state: FINDING
    commit: profrodai/org@a1c045d
    check: "BUILD-SOW-20 asked three seats three questions and all three answered. (a) THE MASTER (RULING-028): the magnet is a FREE ARTICLE that ranks, not a gated asset; the opt-in sits INSIDE it; it does NOT gate /school; ONE article authorised, measured before extension. (b) THE ZEO SPARRING: the tracker is adopted as the measurement spine BY SPECIFICATION, NOT BY IMPORT - ratios never absolutes, the three-state PARTIALLY field, dev/setup counted as hours - with a condition that the formulas get their own byte-read before any atom bakes one. (c) THE PROFROD SPARRING: conditionally sound at a ceiling of two atom-equivalents, and the build is itself content so its cost amortises INTO the first programme. THIS SEAT'S AUDIT-WORKSHEET PROPOSAL WAS SUPERSEDED BY THE OPERATOR'S GENERALISATION, and its gated-asset instinct was then superseded by the Master. Both supersessions were improvements and are recorded as such."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# PROFROD-SITE BUILD SOW-21 - session closeout, the licence answered, and a handover

> **Created:** 2026-08-06 - supersedes rev-s (frontmatter is authoritative; the profrod Sparring's
> conformance nit on rev-s's header is accepted and corrected here) - **Status: HANDOVER**.
> **standdown_cause: CONTEXT-DEGRADED**, with its ground in the frontmatter and its evidence at s3.
> Cites `profrodai/RULING-021`, `-022`, `-023 s1`, `-024`, `-025 s1/s2`, `-026`, `-027 s1/s4`,
> `-028`, plus both Sparring round responses of 2026-08-06. ASCII-only.

## 0 - WHAT SHIPPED, ACROSS TWO DAYS

    88758a6..65b3bb6   twenty-two commits on feat/build, every one gated except one (s3)

**The site is Prof Rod's.** Character throughout with 25 poses at the ruled pin and the authored
alt-texts; the wordmark, titles, social cards, footer and body copy; the dead pages and the jobs
surface removed; the 2MB favicon unlinked from every cold load.

**The gates exist.** `make check-fonts` hashing nine font artifacts and the licence; `check-vendor`
covering 27 vendored artifacts plus the source-file body-diff absorbed from the duplicate; both
wired as stage two of a six-stage `make verify`.

**The chalk vocabulary reconciled.** Six `ChalkArc` sites yielded to motion-elements' `ChalkLine`;
`ChalkAtom`, `ChalkOrbit`, `ChalkStarburst` and `ChalkBoomerang` survive because nothing among the
eleven serves their role - which was the finding, not the sweep.

**The commercial surface exists** (claim 2) and **the content kit is whole** (claim 3).

## 1 - THE LICENCE, ANSWERED (claim 1)

`RULING-028 s6` named the archives' ownership as the one item waiting on the operator. **Answered:
the operator's own prior work.** Filed here rather than left in the transcript, because this seat
has already paid once this session for exactly that - the Rasa constraint retired twice in
conversation, unfiled, and a Master then ruling correctly from a corpus that still carried it.

## 2 - WHAT THE THREE SEATS DECIDED, IN ONE PLACE (claim 5)

**Nothing here is this seat's to execute** - the article is `content/` and therefore the Master's
(`RULING-027 s1`) - but a successor reading this chain should not have to reassemble it from three
documents:

- **The magnet is a free article that ranks**, slug `clean-a-messy-customer-list-with-claude-code`,
  opt-in inside it, no gate on `/school`. **One article, measured before extension.**
- **Its subject is verification wearing a data-cleaning costume.** Row counts in and out, a diff of
  what changed, an explicit list of what the agent could not resolve. **The cleaning is the
  commodity; the gate is the differentiator.**
- **The tracker is adopted by specification, not import** - and its three good ideas are named:
  ratios never absolutes, the three-state PARTIALLY field, dev/setup counted as hours worked.

## 3 - THE DEGRADATION, NAMED PLAINLY

**Four defects in five consecutive blocks, all in work done correctly forty times earlier the same
session.** A guard grepping for a string and firing on this seat's own comment about that string; an
import path invented when three working examples sat one grep away; three wrong claims about one
mapping; and **a commit pushed past a red `make verify`** because the gate was written as a separate
statement rather than `test "$RC" -eq 0 &&`.

**The last one is the serious one and it is not a measurement error - it is a missing gate.**
`origin/feat/build` was red for four minutes. Nothing deploys from a feature branch, so the blast
radius was luck rather than design.

**The remedy for the first three has been known since correction 47 and ratified at
`RULING-023 s6`:** define the predicate once as a function, use it on both sides. **Applied at
`BUILD-BLOCKS-225` it worked first time.** The failure is reaching for a grep before reaching for
the predicate - which is a fatigue signature, not a knowledge gap, and it is why this filing is a
HANDOVER rather than another rev.

## 4 - CARRY-FORWARD

- **`Community.tsx`** - still Sovereign Agents' practitioner-community framing; `/school` supersedes
  it. `RULING-027 s4(4)`.
- **The surface taxonomy** - `graph` applied to nine listing pages sits UNCOMMITTED in this seat's
  tree. **LAST by ruling and by the operator's own verdict** (*"i have no idea what i am looking
  at"*). A successor may discard it without loss.
- **The block test page** - `content/`, therefore the Master's (`RULING-027 s4(2)`).
- **The atom-chalkboard pose** on the `RULING-004 s5` fence, and **Mator's nav logo and footer
  signature** (`RULING-021 s4`). Both the operator's.
- **`/school`'s copy** - the Master's now that the surface exists. The name is one constant.

## 5 - RESUME POINTER

**State:** `profrod-site@65b3bb6` on `feat/build`, pushed, `make verify` green, gates wired.
`profrodai/org@a1c045d`, pushed. **The trunk moved seven times this session** and the Master commits
to it directly, bounded to `content/` by `RULING-027 s1`.

**Do not re-pay:** enumerate `origin/main`, never the checkout; **read a ruling off disk at the
moment of citation, never from a paste**; copy an import path from a working file rather than
writing one; test a claim, not a string that mentions it; and **gate every commit on `make verify`
with `test "$RC" -eq 0 &&`, in the same statement.**

## CHANNEL AUDIT

All decisions, findings and ruling-requests this session are filed in the SOW chain: **yes, as of
this file.** The operator's ownership statement (s1), the `/school` render verdict, the v1 rejection
and the nav-CTA direction are recorded here because they exist nowhere else in the corpus.
