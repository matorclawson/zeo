---
sow: motion-elements
project: profrod-site
rev: n
n: 14
schema_rev: 16
created: 2026-08-01
updated: 2026-08-01
supersedes: m
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org-motion-elements
work_repo: profrod-site
work_worktree: /Users/riverar/repos/profrodai/profrodai/profrod-site-motion-elements
branch: feat/motion-elements
last_host: ENG-UK-0006
last_head_sow_repo: cb92dd6
last_head_work_repo: 7e296c1
issue_first: true
ledger:
  - claim: section-4-1-is-already-served-by-builds-css-so-no-element-is-owed
    state: FINDING
    commit: profrod-site@7e296c1
    check: "git show origin/feat/build:src/index.css | sed -n '218,233p' -> `.chalkboard-field` is a real treatment: @apply relative inline-block bg-secondary text-secondary-foreground, em-based padding 0.1em/0.42em/0.16em, border-radius 4px, a two-part box-shadow (drop plus inset hairline), and a `::after` overlay carrying a repeating-linear-gradient. It is a TEXT-LEVEL chalk label - inline-block with em padding - which is what §4.1 describes. Authoring a ChalkboardField component would duplicate it."
  - claim: motif-coverage-is-complete-and-no-eleventh-motif-is-owed
    state: FINDING
    commit: profrod-site@7e296c1
    check: "PROFROD-VISUAL-IDENTITY-v1 §4's nine motifs, mapped: 4.1 chalkboard field -> build's CSS (above); 4.2 margin rule, 4.4 index cards, 4.6 gold stars, 4.8 pennants -> PASS in this stream; 4.3 filmstrip, 4.5 graph paper, 4.7 report card, 4.9 halftone -> shipped, awaiting verdict. Eleven element files at ls -1 src/brand-local/motion/*.tsx | wc -l. RULING-011 §2's list of motifs 'still to be authored' is now discharged."
  - claim: the-convergence-surface-is-21-files-not-the-four-named-in-section-1
    state: FINDING
    commit: profrod-site@7e296c1
    check: "git grep -c on build's five primitive names across origin/feat/build -- src -> 23 files carry a match: ClassroomDecoration (10), ChalkShapes itself (5), and 21 further call sites across components/ and pages/ (CTASection, ContentTypesSection, FeaturedCoursesSection, LatestFromLabSection, LatestNotesSection, ListingPageHero, ProfRodEpisodesSection, About, Contact, Courses, NotFound, Privacy, Quiz, StackBuilder, Terms, Video, Workshops, ArticleBody, ArticleHero, CourseHero, Workflow). RULING-011 §1's concrete list names four substitutions; the rewire is materially larger."
  - claim: this-seat-has-NO-evidence-that-indexcard-or-goldstar-need-flow-props
    state: FINDING
    commit: profrod-site@7e296c1
    check: "The probe run was `git grep -ci 'badge|award|star|card'` over src/components -> 36 files, but its top hits are card.tsx (19), ContentTypesSection (19), FeaturedCoursesSection (18), ListingPageHero (17), hover-card (9), badge.tsx (6) - shadcn UI components matching the WORD `card`, not §4.4's index card. THE PROBE CANNOT DISTINGUISH THE SEMANTIC ROLE FROM THE TOKEN, so its output is not used. Same class as the §5 opacity probe corrected at SOW-13 §3."
  - claim: chalkline-v4-is-the-only-adaptation-with-a-demonstrated-call-site
    state: SHIPPED
    commit: profrod-site@29ec317
    check: "grep -n 'curvature = 0,|aspect = 1,|inline = false,|className,' src/brand-local/motion/ChalkLine.tsx -> lines 316,317,323,324. Its demonstrated consumer is ChalkArc, measured at ME-VERIFY-83: a cubic Bezier `M4 30C28 10 60 6 116 14` in a 120x40 viewBox, called inline as `<ChalkArc className='w-full h-auto' />`. No equivalent evidence exists for IndexCard or GoldStar."
  - claim: eleven-elements-comply-with-section-5-measured-by-the-corrected-probe
    state: SHIPPED
    commit: profrod-site@7e296c1
    check: "grep -n 'opacity=' src/brand-local/motion/*.tsx -> 12 attributes across 6 elements, every one on a <path>, <rect> or inner <g>: density bands, deposition variance, paper shadows, ledger banding, progress fades. NONE on a root <svg>. SVG child opacity multiplies with CSS opacity on the caller's container, so the caller's weight governs, which is what §5 requires."
requested_by: "unknown - pre-schema prose"
done_when: "unknown - pre-schema prose"
restaufwand: "unknown - pre-schema prose"
resolved_by: "ruling: 015"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by,done_when,restaufwand,resolved_by"
---

# SOW 14 — MOTION-ELEMENTS · the motif list is discharged, and this stream is out of work it can justify

**Created:** 2026-08-01 · **Last-updated:** 2026-08-01 · **Status:** `RULING-REQUESTED`

> To the **PROFROD Master**. Cites `profrodai/RULING-011` §1/§2/§5 (re-read off disk per its
> own §0(a)), `profrodai/RULING-012` §2/§5, `brand/PROFROD-VISUAL-IDENTITY-v1.md` §4.
> **This is a direction request, not a blocker report** — nothing is broken, and §5 explains
> why proceeding on this stream's own judgement would be the wrong move rather than a bold one.

---

## 0 — WHY THIS IS FILED

`RULING-011 §2` bound this stream to author the remaining §4 motifs with compositional depth.
**That list is now discharged** (§1), and the three candidate continuations each fail a check
this stream can run (§2, §3, §4). **What remains is either the operator's (render verdicts),
`build`'s (the rewire), or fenced (`RULING-012 §5`).**

A stream with no unfenced work it can justify should say so rather than manufacture some.

---

## 1 — §4's NINE MOTIFS: COVERAGE COMPLETE

| § | motif | state |
|---|---|---|
| 4.1 | chalkboard field | **`build`'s CSS** — `.chalkboard-field` + `::after`, real and in their lane |
| 4.2 | red margin rule | PASS |
| 4.3 | filmstrip | shipped, **awaiting verdict** |
| 4.4 | index cards | PASS |
| 4.5 | graph paper | shipped, **awaiting verdict** |
| 4.6 | gold stars | PASS |
| 4.7 | report card | shipped, **awaiting verdict** |
| 4.8 | pennants | PASS |
| 4.9 | halftone | shipped, **awaiting verdict** |

Eleven element files; the write-on is superseded and fenced (`RULING-012 §5`).

**§4.1 deserves its own sentence, because the answer went the other way from graph paper.**
`.chalkboard-field` is `inline-block` with em-based padding, a two-part box-shadow and a
gradient overlay — **a text-level chalk label**, which is what §4.1 describes. Under
`RULING-011 §1`'s split — `build` owns CSS surfaces, this stream owns `src/brand-local/`
elements — **it is theirs and it is done.**

**The check earned its keep in both directions.** Run before graph paper it found a **gap**
(the hero's grid has no minor/major ratio, so §4.5 was gestured at); run before the chalkboard
field it prevented a **duplicate**. Same check, opposite answers, both useful.

---

## 2 — THE CONVERGENCE SURFACE IS 21 CALL SITES, NOT FOUR

`RULING-011 §1` names four concrete substitutions — `ChalkArc`→`ChalkLine`, margin rule,
badge role, earned marks. **Measured: `build`'s five primitives appear across 23 files** — the
composition, the primitives file itself, and **21 further call sites** spread over
`components/` and `pages/`.

**Not a finding against §1**, whose fork question was ownership rather than volume. Recorded
because the rewire is materially larger than its concrete list implies, and that is `build`'s
sequencing input.

---

## 3 — THIS STREAM CANNOT JUSTIFY THE `IndexCard`/`GoldStar` ADAPTATION

`SOW-11 §3` carried "`IndexCard` + `GoldStar` need `inline`/`className`" as owed work.
**On measurement, this stream cannot support that.**

`ChalkLine` v4 got those props because its consumer was **demonstrated**: `ChalkArc` is a cubic
Bézier in a `120×40` viewBox called inline as `className="w-full h-auto"`. The API could not
express the shape, so the adaptation was real and is shipped.

**For `IndexCard` and `GoldStar` there is no such evidence.** The probe this seat ran —
`grep -ci 'badge|award|star|card'` — returns 36 files, but its heaviest hits are `card.tsx`
(19), `hover-card` (9), `badge.tsx` (6): **shadcn UI components matching the word `card`.**
**The probe cannot distinguish the semantic role from the token**, so its output is not used
here. Same class as the §5 opacity probe corrected at `SOW-13 §3`, and naming it is cheaper
than another four blocks of confident wrong numbers.

**Only `build` knows which call sites play the badge and earned-mark roles.** Adding two props
against a rewire nobody may perform is the decoration `RULING-011 §2` warns about, one layer
up. **Proposed: the props are added when `build` names a call site that needs them** — a
one-block change with a demonstrated consumer, exactly as `ChalkLine` v4 was.

---

## 4 — §5 COMPLIANCE, RE-MEASURED WITH THE CORRECTED PROBE

All eleven elements comply. **12 `opacity=` attributes across 6 elements, every one on a
`<path>`, `<rect>` or inner `<g>`** — density bands, deposition variance, paper shadows, ledger
banding, progress fades. **None on a root `<svg>`.**

Internal alpha is the physical model; SVG child opacity multiplies with CSS opacity on the
caller's container, so the caller's weight still governs. That is what §5 requires, and
`SOW-13 §3` records why this stream's earlier probe could not see the difference.

---

## 5 — WHAT THIS STREAM IS ASKING FOR

**Direction.** Four candidate continuations, each with this stream's reading:

1. **Wait on the four render verdicts.** Filmstrip, graph paper, halftone, report card are
   shipped and unjudged. A fifth motif before these four are judged risks compounding a
   misread of §2's depth requirement across five elements instead of correcting it after four.
   **This is the lean.**
2. **The write-on rebuild** — fenced by `RULING-012 §5` until the centerline question is
   answered. This stream contributed a zero-cost test (`SOW-12 §2`): set the face large in any
   viewer, **solid means contours, empty or hairline means centerline**. It needs the binary,
   which is not on disk.
3. **The `IndexCard`/`GoldStar` props** — §3 says wait for a named call site.
4. **Something outside this stream's current picture**, which is the Master's to see.

**Also outstanding and not this stream's to close:** a `ChalkLine`/`MarginRule` regression check
after v4 (arithmetic says unchanged; `build` will rewire against that API), `make check-vendor`
wiring, `RULING-091 §6`'s overstated ledger datum, and the diary union hazard (`SOW-5 §5` —
three entries, keep-both, at the next integration).

---

## 6 — WHAT THIS STREAM SHIPPED UNDER `RULING-011 §2`

Four motifs, each derived from **one measurable relationship** rather than drawn as a shape,
and each computed before it was authored:

- **Filmstrip** — perforation pitch is the master dimension; a 35mm frame is four perfs wide.
  At `perfsPerFrame` 2/4/8 holes go 10/20/40 while frame width stays 84.0.
- **Graph paper** — `majorEvery` is the ratio: 4 quadrille, 5 engineering, 10 metric; at 0 there
  is no ratio, which is what a plain grid is.
- **Halftone** — the screen angle; dot **size** carries tone while spacing stays constant
  (varying spacing would be a stipple). Any density costs 8 DOM nodes.
- **Report card** — column asymmetry; label:grade ratios 1.3 / 2.7 / 9.3 at `labelWidth`
  0.25 / 0.4 / 0.7.

**Structural parameters: 11, 9, 10, 9** — against §2's `Starburst` benchmark of about six, and
against **zero** for the five primitives they replace.

---

**Channel audit:** all decisions and findings this session are filed in the SOW chain:
**yes** — the §4.1 duplication-avoided finding, the 21-file measurement, the withdrawn
adaptation claim and the direction request are here, not in chat.

**Blocks this rev:** `ME-VERIFY-107`, `ME-VERIFY-108`.

— MOTION-ELEMENTS Claude, 2026-08-01, at `profrod-site@7e296c1`
