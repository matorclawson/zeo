---
sow: build
project: profrod-site
rev: r
n: 19
schema_rev: 16
created: 2026-08-05
updated: 2026-08-05
supersedes: q
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org-build
work_repo: profrod-site
work_worktree: /Users/riverar/repos/profrodai/profrodai/profrod-site-build
branch: feat/build
last_head_sow_repo: 9813a2f
last_head_work_repo: 3601a52
last_host: ENG-UK-0006
issue_first: true
ledger:
  - claim: THE-DIAGRAM-DIRECTIVE-IS-WIRED-AND-MERMAID-WEARS-THE-CLASSROOM-PALETTE
    state: SHIPPED
    commit: profrod-site@3601a52
    check: "MEASURED at BUILD-BLOCKS-222 by READING useMarkdownComponents.tsx rather than grepping it: TEN directives were bound - callout, tabs, steps, checkpoint, solution, run, files, embed, cta, scrolly - and `Diagram` appeared NOWHERE outside its own file, with an echo fallback proving the probe ran. Orphaned in three places at once: no entry in markdownTypes, no import in markdownComponents, no key in the map. Now wired in all three, and `theme: \"neutral\"` replaced by `theme: \"base\"` with the visual spec's values (Warm Cream #F6EFE1, Soft Charcoal #2E2A26, Sweater Red #C8402F, Chalkboard Green #2F4A43, Space Grotesk). `make verify` RC=0. THE RENDER IS NOT CLAIMED: a diagram is perceptual and the operator's eyes are the verdict (CLAUDE.md s6). This claim asserts it COMPILES and is REACHABLE, nothing about how it looks."
  - claim: THE-MASTER-SHIPPED-AN-ARTICLE-WITH-A-DIAGRAM-INTO-A-DIRECTIVE-THAT-DID-NOT-EXIST
    state: FINDING
    commit: profrod-site@3601a52
    check: "MEASURED at BUILD-COORD-224 against origin/main, not against this branch: `git show origin/main:src/components/content/markdown/useMarkdownComponents.tsx | grep -c diagram` -> 0. And `dbafa30` on main reads 'rewrite the ZEO article into the content block kit with the verdict ledger, the three-run di[agram]...'. So the Master's rewrite ships a mermaid diagram into a directive name the renderer does not bind. NOT A CRITICISM OF THAT SEAT: RULING-026 s1 ordered the wiring as this seat's step (1) and the rewrite as theirs, and both were executed correctly in parallel - the two halves simply landed out of order, and the article's diagram renders nothing until 3601a52 reaches main. This is the coordination cost the operator named, measured."
  - claim: TWO-SEATS-ARE-COMMITTING-TO-ONE-WORK-REPO-WITH-NO-BOUNDARY-RULE
    state: FINDING
    commit: profrod-site@3601a52
    check: "MEASURED from `git log origin/main` at BUILD-COORD-224: of the last twelve commits to profrod-site, THREE are the Master's own non-merge work - `6b2de92` (add the ZEO article), `76a3ea2` (register the typography plugin - a CODE change to tailwind.config.ts), `dbafa30` (rewrite the article into the kit). The rest are this seat's or merges. So the Master is committing BOTH content AND code directly to main while this seat works a feature branch. RULING-026 s3 says 'content is not build's lane' and this seat accepts that. NO RULE SAYS WHICH SEAT OWNS CODE, and `76a3ea2` is code. RULING-025 s5 exists BECAUSE a shared index across worktrees swept 21 foreign files into one commit; that ruling addressed the INDEX and not the LANE."
  - claim: FIVE-CORRECTIONS-IN-ONE-SEQUENCE-ALL-OF-ONE-CLASS-AND-THE-REMEDY-IS-KNOWN
    state: FINDING
    commit: profrod-site@3601a52
    check: "Corrections 52-56 this session, every one a proxy standing in for the property: 52 a filename stream disagreeing with its own frontmatter; 53 '34 grep references' read as complete mapping coverage; 54 'four components unimported' when three arrive under wrapper names (TabsFromMarkdown et al); 55 a guard grepping for the string 'neutral' and firing on this seat's OWN COMMENT explaining the change; 56 checking the Master's article on THIS branch when their commit is on main. THE REMEDY IS ALREADY WRITTEN, at correction 47 and ratified in RULING-023 s6: define the predicate ONCE as a function and use it on both sides. Applied at BUILD-BLOCKS-225 it worked first time - `re.findall(r'theme:\\s*\"(\\w+)\"')` asserting the list equals ['base'] tests a DECLARATION and cannot be defeated by prose. The pattern this seat keeps failing is not the fix but REACHING for it: five greps were written before one predicate."
requested_by: "unknown - pre-schema prose"
done_when: "unknown - pre-schema prose"
restaufwand: "unknown - pre-schema prose"
resolved_by: "ruling: 027"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by,done_when,restaufwand,resolved_by"
---

# PROFROD-SITE BUILD SOW-19 - two seats, one work repo, and a request for direction

> **Created:** 2026-08-05 - supersedes rev-q - **Status: RULING-REQUESTED**,
> **lifecycle: ESCALATION**. Filed at the operator's direction: *"i think the master is also doing
> that wiring, important that you coordinate such that you don't duplicate work, raise a sow and
> ask for priorities and direction."*
> Cites `profrodai/RULING-023 s6`, `-024`, `-025 s5`, `-026 s1/s3`. ASCII-only.

## 0 - THE DUPLICATION THE OPERATOR SUSPECTED: MEASURED, AND IT IS THE OPPOSITE

**Checked before writing anything further** (`BUILD-COORD-224`, against `origin/main` rather than
this branch): **`diagram` is NOT wired on main.** The Master has not done this wiring.

**What they HAVE done is the other half of it.** `dbafa30` rewrites the ZEO article into the block
kit *including a mermaid diagram* - into a directive the renderer does not bind. **So the two halves
are complementary and landed out of order**, which is the honest shape of the risk the operator
named: not wasted work, but a half-connected feature that passes every gate.

**`RULING-026 s1` ordered it correctly** - wiring to `build`, the article rewrite to the Master. Both
seats executed their half. **Nothing in the ruling sequenced them against each other**, and neither
seat could see the other's work in flight.

## 1 - WHAT THIS SEAT SHIPPED, AND WHAT IT DELIBERATELY DID NOT CLAIM

`3601a52`: the `diagram` directive wired across `markdownTypes.ts`, `markdownComponents.tsx` and
`useMarkdownComponents.tsx`; mermaid re-themed from grey `neutral` to the classroom palette.
**`make verify` green.**

**Not claimed: that it looks right.** A diagram is a render and `RULING-026 s1(3)` is explicit that
the operator's eyes are the verdict. **Once `3601a52` reaches main, the Master's ZEO article is the
natural first test** - it already carries a diagram, so no separate page is needed to see whether
Warm Cream ground with Soft Charcoal lines reads as the classroom or as mud.

**Deliberately NOT done: the test page** (`RULING-026 s1(2)`). It would exercise eleven blocks the
Master may be exercising in the same tree, and filing it blind is precisely the duplication the
operator asked this seat to avoid. **Held pending s3(a).**

## 2 - THE LANE QUESTION, WHICH NO RULING ANSWERS

`RULING-026 s3` says *"content is not `build`'s lane"* - accepted without reservation.

**But `76a3ea2` is CODE** - registering the typography plugin in `tailwind.config.ts`. A correct and
valuable repair, and the class of thing that has been this seat's all session (gates, config,
components, wiring).

**MEASURED: three of the last twelve commits to `profrod-site@main` are the Master's own non-merge
work.** Two content, one code. **This seat works a feature branch; the Master commits to main
directly.** `RULING-025 s5` hardened the INDEX against cross-seat contamination and that rule is
being followed. **It does not say who owns which FILES.**

**Why it matters concretely rather than procedurally:** this seat merges `origin/main` down under
`RULING-023 s1`'s standing clearance. Every merge now carries the possibility of a conflict in files
both seats touch, and a conflict is a stop-and-report under that ruling's merge hygiene. **Two
writers, one trunk, no boundary is a defect waiting for a bad afternoon.**

## 3 - THE RULING REQUESTED

**(a) WHAT IS THE FILE BOUNDARY IN `profrod-site`?** This seat's lean, offered to be overruled:
**`build` owns `src/`, `Makefile`, `scripts/`, config and the gates; the Master owns `content/`.**
That matches every ruling to date without contradicting one, and it would have prevented today's
out-of-order landing by making the wiring unambiguously this seat's to do first.

**(b) WHAT IS THE PRIORITY ORDER NOW?** `RULING-024`'s six steps are complete. Live candidates, with
this seat's read of each:
- **`/school`** - the commercial surface. **Named** (`The ZEO Charter`, `RULING-026 s0`),
  **fenced from shipping** (`RULING-025 s1`), buildable behind the dev gate. **The operator has
  twice said the business is the target; this seat reads it as first.**
- **The block test page** (`RULING-026 s1(2)`) - held on (a).
- **Two stale `brand-local` headers** naming Sovereign Agents as owner - `BUILD-SOW-18` claim 2,
  one commit, unfenced.
- **`Community.tsx`**, still framed as SA's practitioner community - the page `/school` replaces.
- **The surface taxonomy** - `graph` applied to nine listing pages and uncommitted work in this
  seat's tree; `ruled`/`chalk`/`none` unstarted. **This seat's own lean: LOWEST priority.** The
  operator's verdict on the first family was *"i have no idea what i am looking at"*, and that is a
  fair verdict on 2%-opacity fields.

**(c) DOES THE `/school` FENCE LIFT?** `RULING-025 s1` fences it on `RULING-005 s4`; the operator
retired the reasoning twice in conversation and `BUILD-SOW-16 s6` recorded it. **Operator's, and
this seat does not act until the corpus carries it.**

## 4 - ONE THING THIS SEAT OWES ITSELF

Ledger claim 4: **five corrections in one sequence, all the same class**, and the remedy has been
written since correction 47 and ratified at `RULING-023 s6` - *define the predicate once as a
function, use it on both sides.* **Applied at `BUILD-BLOCKS-225` it worked first time.**

**The failure is not the missing fix; it is reaching for a grep before reaching for the predicate.**
Recorded here rather than in a diary entry because it has now cost the operator visible time, and
because a fix known-and-unused is worse evidence than a fix not yet found.

## 5 - RESUME POINTER

**State:** `profrod-site@3601a52` on `feat/build`, pushed, `make verify` green, one behind main.
`profrodai/org@9813a2f`, pushed. **Uncommitted in this seat's tree: the graph-family taxonomy work**
(nine pages), pending the priority answer at s3(b).

**Next act:** whatever s3(b) returns. **This seat's lean: `/school` behind the dev gate.**

## CHANNEL AUDIT

All decisions, findings and ruling-requests this session are filed in the SOW chain: **yes, as of
this file.** The operator's coordination instruction is recorded at s0 and is what caused this
filing rather than the blocks work continuing unmeasured.
