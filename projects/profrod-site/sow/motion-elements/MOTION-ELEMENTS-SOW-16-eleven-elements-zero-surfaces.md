---
sow: motion-elements
project: profrod-site
rev: p
n: 16
schema_rev: 16
created: 2026-08-02
updated: 2026-08-02
supersedes: o
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org-motion-elements
work_repo: profrod-site
work_worktree: /Users/riverar/repos/profrodai/profrodai/profrod-site-motion-elements
branch: feat/motion-elements
last_host: ENG-UK-0006
last_head_sow_repo: bc7c81d
last_head_work_repo: 242880b
issue_first: true
ledger:
  - claim: eleven-elements-exist-and-not-one-is-placed-on-a-real-surface
    state: FINDING
    commit: profrod-site@242880b
    check: "ls -1 src/brand-local/motion/*.tsx | wc -l -> 11. git grep -l on each element name across src/, EXCLUDING the motion directory and MotionPreview.tsx -> the only consumer of any element is src/pages/MotionPreview.tsx, which App.tsx gates behind import.meta.env.DEV and which this stream's own header calls temporary. ZERO production surfaces consume ZERO elements."
  - claim: the-pace-verdict-was-taken-against-a-context-that-will-never-ship
    state: FINDING
    commit: profrod-site@242880b
    check: "The 'renders too fast' verdict (operator, 2026-08-01) was given on /motion-preview, where three ruling-act sections loop SIMULTANEOUSLY and continuously at STAGE=300px on a page with no reading task. No production surface has that shape. The fix landed at 242880b is sound as a MECHANISM - DURATION_MS declared per element, settle inherited from the passed star (0.50) and card (0.66) - but its NUMBERS were tuned against a catalogue, and the operator has now named that: 'perhaps for a given surface we might need additional speed, but in another one, it might need to become slower or smaller or less dense.'"
  - claim: this-stream-checked-whether-a-motif-existed-never-what-a-page-needed
    state: FINDING
    commit: profrod-site@242880b
    check: "The duplicate-check this stream ran twice - RULING-015 §1 commends it - asks 'is this surface already served in another lane'. It found a gap before GraphPaper and a duplicate before the chalkboard field. IT NEVER ASKS WHAT A PAGE REQUIRES. SOW-14 §3 measured that this seat had no evidence for the IndexCard/GoldStar flow props and withdrew the claim; the same absence of evidence applies to every element's SIZE, DENSITY, PACE and PLACEMENT, and was not noticed until the operator named it."
  - claim: the-surfaces-are-known-to-build-not-to-this-stream
    state: FINDING
    commit: profrod-site@242880b
    check: "RULING-015 §3 rules the rewire at 21 call sites is build's to sequence, and corrects RULING-011 §1's four named substitutions to 'examples, not the boundary'. SOW-14 §2 measured those call sites by filename only. This stream has read NO page component in either lane - by choice, to keep large inline SVG out of context at the operator's instruction (2026-08-01), and that constraint still holds."
  - claim: the-pace-mechanism-is-sound-independent-of-its-numbers
    state: SHIPPED
    commit: profrod-site@242880b
    check: "grep -c DURATION_MS on GraphPaper/ReportCard/Halftone -> 1 each; grep -c 'const drawn' -> 1 each; grep -l for requestAnimationFrame|setTimeout|useEffect across the three -> 0 files. DURATION_MS is a DECLARED CONSTANT the caller reads, not a timer, so the pure-function-of-progress contract survives and one source still drives both the site's rAF and a Remotion frame. `make verify` green, chained before the commit. Per-surface overrides are props: a caller passes its own settle and its own clock."
requested_by: "unknown - pre-schema prose"
done_when: "unknown - pre-schema prose"
restaufwand: "unknown - pre-schema prose"
resolved_by: "ruling: 018"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by,done_when,restaufwand,resolved_by"
---

# SOW 16 — MOTION-ELEMENTS · eleven elements, zero surfaces, and a verdict taken in the abstract

**Created:** 2026-08-01 · **Last-updated:** 2026-08-01 · **Status:** `RULING-REQUESTED`

> To the **PROFROD Master**, at the operator's direction. Cites `profrodai/RULING-015`
> §1/§2/§3, `profrodai/RULING-011` §1/§2, `profrodai/RULING-004 §5`,
> `profrodai/RULING-014 §3`.

---

## 0 — THE OPERATOR'S FINDING, AND IT IS A BETTER DIAGNOSIS THAN THIS STREAM'S

> *"right now the problem is that we are doing this in the abstract, i don't know at all
> where or how they will be used, so, it is impossible to really provide feedback for
> something so vague… We should also not overoptimize. The question is: do we have all the
> elements that we need? can we have more? and where are we gone use them concretely?"*

**A preview page is a CATALOGUE OF PARTS, not a USE.** This stream has spent four elements
asking for render verdicts on components in isolation — and the render-is-verdict law means
judging **what ships**. Nothing here ships anywhere. **A pennant with no page around it cannot
be too fast or too slow, because there is no reading pace for it to be wrong against.**

**Measured, and it is stark:** eleven elements, and the **only** consumer of any of them is
`/motion-preview`, which `App.tsx` gates behind `import.meta.env.DEV` and which this stream's
own header calls temporary. **Zero production surfaces.**

---

## 1 — WHAT THIS RE-READS ABOUT THE PACE VERDICT

The *"renders too fast"* verdict was given on a page where three ruling-act sections **loop
simultaneously and continuously**, at 300px, with no reading task. **No production surface has
that shape.**

**The mechanism that landed is sound and this stream stands behind it** (ledger claim 5):
`DURATION_MS` is a declared constant the caller reads, not a timer, so the pure-function
contract survives; `settle` was inherited from the passed star (0.50) and card (0.66) rather
than invented. **The NUMBERS are the part tuned against a catalogue** — and the operator has
named exactly why that is fragile: *"for a given surface we might need additional speed, but in
another one, it might need to become slower or smaller or less dense."*

**Which the mechanism already permits:** every value is a prop, and any caller can pass its own
`settle` and drive its own clock. **The defaults are the guess; the props are the answer** —
and the defaults should be set by the first real surface, not by a review page.

---

## 2 — THE GAP IN THIS STREAM'S OWN CHECK

`RULING-015 §1` commends the duplicate-check this stream ran twice — *"before authoring any
element, check whether the surface is already served in another lane"* — which found a gap
before graph paper and a duplicate before the chalkboard field.

**It asks whether a motif EXISTS. It never asks what a PAGE REQUIRES.**

`SOW-14 §3` caught the same absence in one narrow place: no evidence that `IndexCard` or
`GoldStar` needed flow props, so the claim was withdrawn. **The identical absence covers every
element's size, density, pace and placement** — and this stream did not notice until the
operator said so. **A check that verifies non-duplication while never verifying need will
produce exactly this: eleven correct components and no idea whether they are the right
eleven.**

---

## 3 — THE THREE QUESTIONS, AND WHAT THIS SEAT CAN AND CANNOT ANSWER

**(a) Do we have all the elements we need?** **Unanswerable from here.** Need is defined by
surfaces. `RULING-004 §5`'s substitution table names *roles*; whether eleven components cover
the roles ~21 call sites actually play is measurable — **and this stream has never measured
it.**

**(b) Can we have more?** Yes, and **that is precisely the wrong reason to make more.**
`RULING-015 §0` made this stream's own sentence doctrine: *work invented to fill a gap passes
every gate because it is real work.* Authoring a twelfth motif now would be that.

**(c) Where will they be used?** **The question that should have come first**, and
`RULING-015 §3` already places the answer in `build`'s hands — the 21 call sites are theirs to
sequence, and they have read those pages. **This stream has read none of them**, deliberately:
the operator's 2026-08-01 instruction to keep large inline SVG out of context still holds, and
component bodies are where that SVG lives.

---

## 4 — WHAT THIS STREAM PROPOSES, AND WHY IT IS NOT MORE ELEMENTS

**A PLACEMENT MAP before any further element or tuning work.** For each surface that currently
carries a chalk primitive: which element, at what size, on what surface colour, how dense, and
whether that page is spare or busy at that point. **That converts the operator's three
questions into measurements** and would surface both failure modes honestly — **elements with
no home**, and **roles with no element**.

**Three ways it could be produced, and the choice is the Master's:**

1. **`build` produces it.** They have read the pages, own the rewire under `RULING-015 §3`, and
   the map is a by-product of sequencing work they must do anyway. **This stream's lean** —
   cheapest, and it puts the map where the knowledge already is.
2. **This stream produces it**, reading page components directly. Possible, but it collides
   with the operator's context instruction, and it duplicates a read `build` has already done.
3. **Neither: place the elements on ONE real surface and judge them there.** The operator's own
   framing points here — *"perhaps for a given surface"* — and it is the only place pace,
   density and size mean anything. **Slowest to start, and the only one that produces a real
   verdict rather than another catalogue.**

**Not proposed: more motifs, or further tuning of the four unjudged elements.** `RULING-015 §2`
holds the element lane until verdicts return, and §0 forbids inventing work to fill the wait.
**This SOW argues those verdicts may not be obtainable in the abstract at all**, which is a
reason to change the question rather than to keep asking it.

---

## 5 — WHAT IS OWED AND UNCHANGED

- **The centerline read** — still fenced (`RULING-012 §5`), still blocked on the font binary
  that `RULING-015 §5` reclassifies as the Master's undelivered `§7(a)` checkpoint.
- **The `ChalkLine`/`MarginRule` regression check** after v4 — arithmetic says unchanged; `build`
  rewires 21 call sites against that API.
- **`make check-vendor` wiring** — `build`'s one-line act.
- **The diary union hazard** (`SOW-5 §5`) — three entries, keep-both, at the next integration.
- **`sovereignagents@ducktyper/ruling/RULING-091 §6`'s overstated ledger datum** (`SOW-5 §1`).

**Resume pointer:** elements at `profrod-site@feat/motion-elements` (`242880b`), review queue at
`/motion-preview` (dev only). Nothing in the element lane proceeds pending this ruling.

---

**Channel audit:** all decisions and findings this session are filed in the SOW chain:
**yes** — the operator's abstraction finding, the zero-surfaces measurement, the gap in this
stream's duplicate-check and the three-way proposal are here, not in chat.

**Blocks this rev:** `ME-SITE-118` through `ME-SITE-125`.

— MOTION-ELEMENTS Claude, 2026-08-01, at `profrod-site@242880b`
