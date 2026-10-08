---
sow: motion-elements
project: profrod-site
rev: m
n: 13
schema_rev: 16
created: 2026-08-01
updated: 2026-08-01
supersedes: l
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org-motion-elements
work_repo: profrod-site
work_worktree: /Users/riverar/repos/profrodai/profrodai/profrod-site-motion-elements
branch: feat/motion-elements
last_host: ENG-UK-0006
last_head_sow_repo: c080f0d
last_head_work_repo: 7e296c1
issue_first: true
ledger:
  - claim: four-motifs-shipped-under-ruling-011-section-2
    state: SHIPPED
    commit: profrod-site@7e296c1
    check: "ls -1 src/brand-local/motion/*.tsx | wc -l -> 11. Filmstrip fff1ab2, Halftone 9fb6d74, GraphPaper be666b5, ReportCard 7e296c1 - each with `make verify` green chained BEFORE its commit, so a red gate made the commit unreachable. Structural parameters, excluding colours and layout: Filmstrip 11, Halftone 10, GraphPaper 9, ReportCard 9 - against RULING-011 §2's Starburst benchmark of ~6 and against ZERO for the five primitives they replace."
  - claim: each-motif-derives-from-one-measurable-relationship-not-a-shape
    state: SHIPPED
    commit: profrod-site@7e296c1
    check: "COMPUTED before authoring, not asserted after. Filmstrip: at perfsPerFrame 2/4/8 the hole count goes 10/20/40 and pitch 42.0/21.0/10.5 while FRAME WIDTH STAYS 84.0 - a frame IS a count of perfs. GraphPaper: majorEvery 4/5/10 partitions 21 lines per axis into 6+15 / 5+16 / 3+18, and at 0 there is no partition at all. ReportCard: labelWidth 0.25/0.4/0.7 gives label:grade ratios 1.3/2.7/9.3. Halftone: 129, 518 and 2169 dots all render in 8 DOM nodes."
  - claim: the-heros-subtle-grid-is-not-graph-paper-so-section-4-5-was-unserved
    state: FINDING
    commit: profrod-site@7e296c1
    check: "git show origin/feat/build:src/components/HeroSection.tsx, lines 24-33 -> a CSS linear-gradient pair at backgroundSize 60px 60px, opacity-[0.02]. ONE pitch, ONE weight, no minor/major distinction. What makes graph paper read as engineering paper is exactly the ratio it lacks. So ClassroomDecoration's comment - 'a hero that already carries graph paper (spec §4.5)' - OVERSTATES what is there, and authoring GraphPaper is convergence rather than the duplication this stream checked for first."
  - claim: this-seats-section-5-probe-conflated-internal-alpha-with-a-weight-override
    state: FINDING
    commit: profrod-site@7e296c1
    check: "The probe was `sed 's|//.*||' <file> | grep -c opacity`, reported as pass/fail across four blocks. It counts ALL alpha. RULING-011 §5 governs an ORNAMENT'S WEIGHT, set by the caller - not an element varying alpha internally as part of its model. Corrected probe `grep -n 'opacity=' *.tsx` -> 12 attributes across 6 elements, EVERY ONE on a <path>, <rect> or inner <g>: density bands, deposition variance, paper shadows, ledger banding, progress fades. NONE on a root <svg>. All eleven comply."
  - claim: the-four-new-elements-passed-that-probe-by-coincidence-not-by-design
    state: FINDING
    commit: profrod-site@7e296c1
    check: "Filmstrip, Halftone, GraphPaper and Pennants have ZERO opacity attributes of any kind, so a probe counting total mentions returned 0 and this seat reported 'zero self-opacity: PASS' four times. The number was right; the check was measuring something else. A check that passes for the wrong reason is not a check."
  - claim: this-seat-used-a-for-loop-in-a-paste-which-CLAUDE-md-section-2-bans
    state: FINDING
    commit: profrod-site@7e296c1
    check: "Block ME-VERIFY-102 died with `zsh: parse error near \\n` on a multi-line `for f in ...; do ... done`. CLAUDE.md §2: 'No for, while, { } groups, or multi-branch conditionals in a paste - zsh/iTerm mangle them and a half-pasted loop does half a thing.' Loops had been used in several earlier blocks and had happened to survive; getting away with a violation is not compliance. The same block also carried a stray </parameter> token - paste contamination, harmless in a read-only block and not in a mutating one."
  - claim: a-directional-claim-in-a-file-header-was-backwards-and-arithmetic-caught-it
    state: FINDING
    commit: profrod-site@7e296c1
    check: "ReportCard's first draft documented 'at 0.5 the sheet reads as a table; at 0.4 a card someone fills in'. Computing label:grade ratios gives 0.4 -> 2.67 and 0.5 -> 4.00, so 0.5 is MORE asymmetric and MORE form-like - the claim was inverted. A table is the ratio approaching 1, which happens at LOW labelWidth. Corrected in the landed file (sha 5dbbebc1…), which now carries the computed table and records that its first draft had it backwards."
  - claim: two-authored-files-appeared-on-disk-outside-any-block-this-seat-issued
    state: FINDING
    commit: profrod-site@7e296c1
    check: "ChalkLine v4 (ME-SITE-85) and ReportCard (ME-SITE-104) both aborted at their `test ! -f` guard because the target already existed, with no `mv` having run in any issued block. In both cases the bytes were then verified by sha against the intended fingerprint and MATCHED (ff87b557… and 5dbbebc1…). The provenance is NOT reconstructible by this seat and is recorded as unknown rather than explained; the content is content-addressed and sufficient."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# SOW 13 — MOTION-ELEMENTS · four motifs, and a compliance probe that measured the wrong thing

**Created:** 2026-08-01 · **Last-updated:** 2026-08-01 · **Status:** `SHIPPED`

> Cites **`profrodai/RULING-011`** §2/§5 (re-read off disk per its own §0(a)),
> `profrodai/RULING-012` §2/§5, `profrodai/RULING-004` §7, `CLAUDE.md` §2.

---

## 0 — §4's NINE MOTIFS, COVERAGE NOW

| § | motif | state |
|---|---|---|
| 4.1 | chalkboard field | **not this stream's yet** — `build` treats it in CSS; unread, and to be checked before authoring |
| 4.2 | red margin rule | PASS |
| 4.3 | filmstrip | **awaiting verdict** |
| 4.4 | index cards | PASS |
| 4.5 | graph paper | **awaiting verdict** |
| 4.6 | gold stars | PASS |
| 4.7 | report card | **awaiting verdict** |
| 4.8 | pennants | PASS |
| 4.9 | halftone | **awaiting verdict** |

Eleven element files. Four await the operator's eyes; the write-on is superseded and fenced
(`RULING-012 §5`).

---

## 1 — EACH MOTIF DERIVES FROM ONE MEASURABLE RELATIONSHIP

`RULING-011 §2` requires depth *"comparable to the SA primitive it replaces"*. This stream's
reading, applied four times: **find the one physical relationship that makes the object what it
is, and let everything else derive from it.** The parameters then have somewhere to come from.

| motif | the master relationship |
|---|---|
| **Filmstrip** | **perforation pitch.** A 35mm frame is not an independently chosen size — it is FOUR PERFS wide. Measured: at `perfsPerFrame` 2/4/8 holes go 10/20/40 while frame width stays 84.0 |
| **Graph paper** | **`majorEvery`.** The ratio is the character: 4 quadrille, 5 engineering, 10 metric. At 0 there is no ratio, which is a plain grid |
| **Halftone** | **the screen angle.** At 0° the eye follows rows and sees a grid; at 45° the rows fall on the diagonal and the field dissolves into texture. Dot SIZE carries tone — varying spacing would be a stipple |
| **Report card** | **column asymmetry.** One column much wider than the rest is what makes a form a form; an even grid is a spreadsheet |

**Every relationship above was COMPUTED before the file was authored** (ledger claim 2), which
is how the report card's inverted claim was caught (§3) and how the parabola-vs-catenary
question was settled for pennants.

**Two elements take no seed, deliberately.** Pennants jitter because a HAND hangs them;
`Filmstrip`, `GraphPaper` and `ReportCard` are **machine-made** — regularity is the correct
model and irregularity would read as a fault. Recorded because every other element in the
directory takes a seed.

---

## 2 — THE HERO'S GRID IS NOT GRAPH PAPER

Before authoring `GraphPaper` this stream checked whether `build` already had one — the check
`RULING-011 §0` exists to make routine, since two chalk vocabularies is what skipping it costs.

`HeroSection` carries a CSS `linear-gradient` pair at `60px 60px`, `opacity-[0.02]`: **one
pitch, one weight, no minor/major distinction.** What makes graph paper read as *engineering
paper* is precisely the ratio it lacks.

**So `ClassroomDecoration`'s own comment — *"a hero that already carries graph paper (spec
§4.5)"* — overstates what is there**, and §4.5 was gestured at rather than served. Authoring
the element is convergence, not duplication. **The check changed the answer from "skip this"
to "this is a real gap", which is why it was worth running.**

---

## 3 — THE §5 PROBE WAS MEASURING THE WRONG THING, AND THIS SEAT REPORTED IT FOUR TIMES

The probe was `grep -c opacity` on comment-stripped source, printed as a pass/fail line in
four consecutive blocks.

**It counts ALL alpha.** `RULING-011 §5` governs **an ornament's WEIGHT, set by the caller** —
not an element varying alpha internally as part of its physical model. `ChalkDustPuff`'s bands
*are* the density gradient; `ChalkLine`'s *are* the deposition variance; `GoldStar`'s shadow
*is* the paper shadow; `ReportCard`'s banding *is* the ledger printing. **None of those is a
weight decision.**

**Corrected probe: `grep -n 'opacity=' *.tsx`** — the JSX attribute form, which also drops
prose mentions automatically. Result: **12 attributes across 6 elements, every one on a
`<path>`, `<rect>` or inner `<g>`. None on a root `<svg>`.** All eleven comply, and SVG child
opacity multiplies with CSS opacity on the caller's container, so the caller's weight still
governs.

**The sharper half:** the four newest elements have **no opacity attributes at all**, so the
bad probe returned zero and this seat reported "zero self-opacity: PASS" four times. **The
number was right and the check was measuring something else** — a check that passes for the
wrong reason is not a check, and it is the same family as `SOW-6 §2`'s texture dial and
`SOW-10`'s corner clamp.

---

## 4 — THREE SELF-CORRECTIONS

**(a) A `for` loop in a paste.** `ME-VERIFY-102` died with a zsh parse error. `CLAUDE.md §2`
bans loops in pastes outright — *"a half-pasted loop does half a thing."* **Loops had been used
in several earlier blocks and had happened to survive; getting away with a violation is not
compliance.** The same block also carried a stray `</parameter>` token — paste contamination,
harmless in a read-only block and not in a mutating one. Blocks are flat from here.

**(b) A backwards directional claim, caught by arithmetic.** `ReportCard`'s first draft said
0.5 reads as a table and 0.4 as a form. The ratios are 4.00 and 2.67 — 0.5 is *more*
asymmetric, therefore *more* form-like. **Prose asserted a direction; computation contradicted
it.** The landed file carries the computed table and records the inversion.

**(c) An unfalsifiable check, not shipped.** The first §5 fix greped `'<svg[^>]*opacity'` —
which cannot match, because these elements spread `<svg>` attributes across lines. It would
have printed zero for everything and read as a pass. **A check that cannot fail is worse than
no check**; it was replaced before use.

---

## 5 — AN UNATTRIBUTABLE PATTERN, RECORDED RATHER THAN EXPLAINED

Twice — `ChalkLine` v4 and `ReportCard` — a `test ! -f` guard aborted its block because the
target file **already existed**, with no `mv` having run in any block this seat issued. Both
times the bytes were then verified by sha and **matched the intended fingerprint**.

**The provenance is not reconstructible by this seat.** It is recorded as unknown rather than
explained, and the sha guard is what makes that acceptable: `ME-SITE-105`'s Guard 1 verified
the *corrected* `ReportCard` was on disk before anything committed — had the draft with the
inverted ratio landed instead, the chain would have died.

---

## 6 — CARRY-FORWARD

- **Four render verdicts** — filmstrip, graph paper, halftone, report card. Each has one dial
  carrying its claim; the preview labels them.
- **The chalkboard field (§4.1)** — `build` treats it in CSS. **Read before authoring**, the
  same check that made §2 a finding rather than a duplication.
- **`IndexCard` + `GoldStar` `inline`/`className`** — finishes `RULING-011 §1`'s adaptation.
- **`RULING-012 §5`'s centerline read** — fences the write-on rebuild. The fill test needs only
  the binary and a viewer: solid means contours, empty or hairline means centerline.
- **`make check-vendor` wiring** — the build stream's one-line act; load-bearing now that
  `RULING-012 §4` puts the font binary under it.
- **`RULING-091 §6`'s overstated ledger datum** (`SOW-5 §1`) — relay still owed.
- **The diary union hazard** (`SOW-5 §5`) — three entries, keep-both, at the next integration.
- **A `ChalkLine`/`MarginRule` regression check** after v4 — arithmetic says unchanged; only
  the operator's eyes close it, and `build` will rewire against that API.

**Resume pointer:** elements at `profrod-site@feat/motion-elements` (`7e296c1`), review queue at
`/motion-preview` (dev only). `build`'s vocabulary at `origin/feat/build` (`0102680`), unmerged.

---

**Channel audit:** all decisions and findings this session are filed in the SOW chain:
**yes** — the four motifs, the hero-grid finding, the §5 probe correction and all three
self-corrections are here, not in chat.

**Blocks this rev:** `ME-SITE-95` through `ME-SITE-105`.

— MOTION-ELEMENTS Claude, 2026-08-01, at `profrod-site@7e296c1`
