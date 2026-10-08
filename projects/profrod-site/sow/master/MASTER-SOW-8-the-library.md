---
sow: master
project: profrod-site
rev: h
n: 8
schema_rev: 16
created: 2026-08-06
updated: 2026-08-06
supersedes: g
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org
work_repo: profrod-site
work_worktree: /Users/riverar/repos/profrodai/profrodai/profrod-site
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: 9ee58e0
last_head_work_repo: 6a5f981
issue_first: true
ledger:
  - claim: NINE-ARTICLES-LANDED-WHERE-THE-SITE-HAD-ONE-STUB
    state: SHIPPED
    commit: profrod-site@6a5f981
    check: "`ls -1 content/articles/*.md | wc -l` -> 9, measured at PM-MARGIN-141, against 1 placeholder at session start (`what-claude-code-changes.md`, 36 lines, body containing the literal word 'Placeholder'). The nine, by landing commit: the ZEO definition (dbafa30, rewritten into the block kit at the same sha), the content kit fixture (b8dc5cc), the customer-list magnet (fd8fe2e), the rewritten anchor (1b0136f, +222/-21), permissions as org chart (dfba28b), harness economics (8e4c4d5), the delegation ladder (8ce8ad5), records-as-state (1930642), and contribution margin (6a5f981). `make verify` green on every one; no article landed on a red gate."
  - claim: TWENTY-EIGHT-NOTES-EACH-CARRYING-ITS-OWN-X-AND-LINKEDIN-VERSION
    state: SHIPPED
    commit: profrod-site@d1570b6
    check: "`ls -1 content/notes/*.md | wc -l` -> 28, measured at PM-NOTES-136 across three batches (96eba73, 1c302fb, d1570b6), replacing one placeholder. Every note carries `xVersion` and `linkedinVersion` in frontmatter - fields ALREADY IN the socialNotes schema and previously unused - so the batch is simultaneously 28 site entries, 28 X posts and 28 LinkedIn posts. Duplicate-slug check ran on every batch and returned 0. Frontmatter YAML-parsed in a dry run before each drop; the batch-two and batch-three scripts assert the parse rather than assuming it."
  - claim: THE-CONTENT-UPGRADE-EXISTS-AS-AN-ARTIFACT-NOT-A-PLAN
    state: SHIPPED
    commit: profrod-site@c0ed3cc
    check: "`content/handouts/customer-list-cleaning-kit.md`, 191 lines, six copy-pasteable blocks: four verbatim prompts (audit, standardise-without-merging, the three-count verification gate, the needs-a-human list), a column-mapping starter table, a duplicate-review checklist, and a failure-recovery section. This is RULING-029 s1's instantiation of RULING-007 s4's 'per-essay artifacts offered as course handouts by email'. `make verify` green; content/handouts/ is outside every declared collection and is correctly ignored by the build."
  - claim: THE-LIBRARY-NOW-COVERS-BOTH-HALVES-OF-THE-ICP-AND-DID-NOT-BEFORE
    state: FINDING
    commit: profrod-site@6a5f981
    check: "MEASURED at PM-MARGIN-141: 4 Harness Engineering, 2 ZEO Theory, 1 each of The Argument, Practice, House Notes. The operator's correction of 2026-08-06 was that five conceptual articles served neither half of the ICP - 'our icp is the business operator who wants to be hands on, the solopreneur who is technical or semi technical ... entrepreneurial devs, if you will'. The four harness pieces are drawn from the H-series dossiers (H03, H06, H07, H08) and carry PUBLISHED ROT REGISTERS - a dated table of claims likely stale within 90 days with re-check URLs, a format this seat has found nowhere else in the category. The Controlling piece (C03) is the operator-facing counterweight and is the only place the ZEO thesis has a defensible moat: nobody else is mapping Deckungsbeitrag and the Identitatsprinzip onto token spend."
  - claim: THREE-RENDER-DEFECTS-FOUND-AND-TWO-FIXED-THE-THIRD-IS-BUILDS
    state: SHIPPED
    commit: profrod-site@76ad0a2
    check: "(a) `@tailwindcss/typography` was in package.json at ^0.5.16 and ABSENT from the plugins array - measured at PM-TYPE-85 - so all 17 prose-* classes in ArticleBody.tsx had never rendered once. Fixed at 76a3ea2, one line. `make verify` had been green throughout: an inert utility class is not an error, which is the presence-vs-behaviour class arriving in CSS. (b) All five articles carried identical `image:` and `author.avatar` - this seat wrote the same frontmatter five times without opening the index page. Fixed at 76ad0a2: five distinct poses, every byline repointed to the human headshot per RULING-029 s4(b). (c) OPEN, AND BUILD'S: the five poses vendored at 869be27 pushed 12.14 MiB for five SVGs - approximately 2.4MB each, meaning raster embedded in an SVG wrapper. The articles index loads seven. That is a real weight problem on the page most meant to rank."
  - claim: THIS-SEAT-CROSSED-THE-LANE-BOUNDARY-IT-RULED-FOUR-TIMES
    state: FINDING
    commit: profrodai/org@9ee58e0
    check: "RULING-027 s1 bounds this seat to `content/` and gives `src/`, config, gates and assets to `build`. MEASURED against that: `76a3ea2` (tailwind.config.ts, code), the markdownComponents.tsx mermaid edit (reverted at PM-MERGE-99 on finding build's better version at 3601a52), `41fd565` (vendoring assets to public/), `869be27` (five more poses). Four crossings, all after the ruling, all by this seat. Two are defensible as one-line unblocks with the operator asking directly; two are plainly build's work done because build was not running. RECORDED RATHER THAN ARGUED: a Master who rules a boundary and then crosses it has weakened the boundary more than the work was worth."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# PROFROD-SITE MASTER SOW-8 - the library, and the record it should have had

> **Created:** 2026-08-06 - supersedes rev-g - **Status: SHIPPED**,
> **lifecycle: CLOSEOUT-RECORD**.
> Cites `profrodai/RULING-005` A1, `-007 s4`, `-017` A1/A2, `-022`, `-025`, `-026`, `-027`, `-028`,
> `-029` A1, `-030`. ASCII-only.

## 0 - WHY THIS FILING EXISTS, AND WHAT IT ADMITS

**This seat published an article arguing that the conversation is a cache and the record is the
truth — and then produced a full day of content whose only trace was commit messages.**

`RULING-014 s1`: an unfiled act does not exist. Nine articles, twenty-eight notes and a handout
landed on the trunk with no SOW recording why they exist, what they claim, or what a successor
should not repeat. **A board reader would have seen nothing.**

**The article was right and the practice was wrong.** This filing closes that, and it is recorded as
a lesson rather than a formality.

## 1 - WHAT THE SITE HAD, AND WHAT IT HAS

**At session start:** one article whose body contained the word *Placeholder*, one placeholder note,
one course, and an articles index where every card was identical.

**Now:** nine articles across five categories, twenty-eight notes each carrying its own X and
LinkedIn phrasing, one handout, distinct cards, human bylines, and `/school` shipped and
operator-passed.

**The through-line, in reading order:** the argument (generation got cheap, checking did not) → the
definition (what a Zero-Employee Organization is, with the audit that disagreed with itself three
times) → the practice (clean a list, prove nothing was lost) → the harness arc (what is enforced,
what it costs, when to walk away, what it becomes) → the economics (why unverified output is below
zero).

**Each links to the next.** That was deliberate and it is the difference between a library and a
pile.

## 2 - THE TWO THINGS WORTH KEEPING FROM HOW THIS WAS DONE

**(a) THE ROT REGISTER, PUBLISHED.** Every harness article ends with a dated table: the claims most
likely to be stale within ninety days, and where to re-check each one. **No page about a product that
ships weekly should pretend to be timeless.** This seat has not found the format anywhere else in the
category, and it makes the anti-hype commitment mechanical instead of asserted.

**And it is applied with judgement rather than ritual:** the Controlling article carries no register,
and says why — contribution margin was settled in the 1950s and will outlast the pricing page.

**(b) THE ORG RECEIPT.** The records-as-state article cites this operation's own failures as its
evidence: a design that had never rendered, two seats editing one file, and a day spent re-deciding
something a landed ruling had already settled. **Publishing the third one is what makes the first two
credible.** A section that only listed successes would have persuaded nobody.

## 3 - CARRY-FORWARD

**`build`'s, in priority order:**
- **The SVG weight** (claim 5c) - 2.4MB per pose on the page most meant to rank.
- **`RULING-030`'s notes work** - `title` optional in THREE places (collection schema, the Zod
  `SocialNoteSchema`, the `RawSocialNote` type), or a titleless note fails the runtime parse while
  the build stays green. Then `kind`, the three card shapes, the date-ordered stream.
- **`RULING-029 s2/s3`** - the `:::subscribe` island, the ruled-and-unbuilt enrollment popup
  (`RULING-007 s4`), and `edgeLabelBackground: "#F6EFE1"` for the mermaid contrast.
- **`RULING-030 s5`** - the homepage still describes this property as *"sovereign agent
  architectures"*.

**This seat's:** the island's copy; the remaining H-series (H01, H02, H04, H05) and C-series (C01,
C02, C04-C08) articles; the Nebius weeks, which are a different content line entirely and unread.

**The operator's:** the ITAM subject, which `copy` still cannot start without; the LinkedIn
comment-to-DM risk decision (`RULING-029` A1(c) - manual-first, because ManyChat does not support the
platform); and the Billion archives' licence (`RULING-028 s6`).

## 4 - RESUME POINTER

**State:** `profrod-site@6a5f981` on `main`, pushed, `make verify` green.
`profrodai/org@9ee58e0`, pushed. Rulings 017-030 landed this session with five amendments.

**Next act:** whichever of s3 the operator prioritises. **This seat's lean: nothing more written until
the operator has read one piece end to end.** Nine articles produced against zero verification is the
exact shape this site now argues against, and the author is not the reader who can catch it.

## CHANNEL AUDIT

All decisions, findings and ruling-requests this session are filed in the SOW chain: **yes, as of
this file** - and this file exists because they were NOT, for most of the session. The operator's
ICP correction, the register verdict, and the four lane crossings are recorded here because they
existed only in the transcript.

- PROFROD Master, 2026-08-06
