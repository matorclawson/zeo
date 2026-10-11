# Balloon-region headroom across the committed protocols (org#730 Amendment 5 D3)

> **SUPERSEDED** (org#730 Amendment 11 Q5, P2.4). The numbers below were measured on the **derived** head boxes (the top slice of the art), valid until ducktyper #207's merge (`f6be5fb1`, 2026-09-25), which landed hand-authored head boxes. They are kept as measured, not overwritten. The re-derivation on the hand boxes is `evidence-ducktyper-p24-rederived-20260925`.

**The question (D3):** Comic Chat puts every balloon in a region above the tallest head. How many of our authored panels leave room for that region at the R1 type floor?

## Method

The measurement is `measure-headroom.test.ts`, run in `packages/comic-slides` on ducktyper `b9ec0ebd` (#196). It reads the committed protocols 001, 973, 974, 975 and 999 (972 is quarantined).

- **Head position.** Each character is placed at its authored lane, x and size (`@sa/core/staging` `resolve`, with the real anchor files). The tallest head is the lowest `head.y`.
- **Headroom H.** H = tallest head top − frame-safe top (4% of the short side) − any top-edge caption or narrator boxes (`edgeReadingBox`). The panel's background caption badge is not subtracted.
- **Balloon height.** `bubbleRectForText` at the panel's safe width, plus the outline budget (`BUBBLE_OUTLINE_INSET_PX`) on both sides.
- **Tail gap.** H14's floor, 0.035 W, is added once.
- **Fonts.**
  - Today's: `baseFontPx` × (1.05 for single layouts, 0.9 otherwise), which gives 32–45 px.
  - R1: an x-height of 30 px at 1080. The x-height/font ratio is **0.533**, the median of 22 speech bubbles the raster observer measured on main, so the R1 font is **57 px**.
- **Classes.**
  - *Fits all stacked*: H ≥ the sum of every balloon's height + the tail gap.
  - *Fits tallest only*: H ≥ the tallest balloon's height + the gap.
  - *No headroom*: otherwise.

## Result (24 panels with balloons; 001 slide 4 has none)

| Font | Fits all stacked | Fits tallest only | No headroom |
|---|---|---|---|
| Today's (32–45 px) | 12 | 4 | 8 |
| **R1 floor (57 px)** | **6** | 0 | **18** |

- **At the R1 floor, only six panels have room:** 975 slides 1, 3 (both panels), 4 and 8, and 999 slide 1. Their heads sit at y ≥ 306 in a 992 px panel, or they have a single short line.
- **The single-layout template's heads sit at y ≈ 224 or 306 of 992**, which leaves 185–266 px above the heads. A 57 px, one-line balloon needs 193–270 px with its outline budget and tail gap, so most single-balloon panels already fail on one line of text.
- **Split-h panels (493 px tall) leave 172–189 px.**

## Reading

**Under the paper's construction, the templates need a headroom rule.** The heads have to sit lower (≈ y ≥ 35% of the panel height) or the characters smaller (lane `far`) whenever a panel carries dialogue. Otherwise most panels fall to C3 (split the panel or the text) as soon as type reaches the R1 floor.

That is a template and authoring change, not a solver one, so it is a finding for the elders, not assumed.

## Caveats

- **Authored placement is used, not the solver's.** The solver can move a speaker to a smaller scale, or to a farther lane, which lowers the head and gives more headroom. This count is therefore the authored-template baseline.
- **Stacking is the worst case.** Balloons that fit side by side need less height. "Fits tallest only" is the lower bound for that case.

## H1 re-measure: C1's own greedy placement (org#730 Amendment 6 H1)

**Method:**
- Lines are placed in reading order, as §5.2 describes. Each body has part of it over its speaker's face centre, at the authored placement.
- Each body goes as high as C1 allows: level with an earlier balloon wholly to its left, otherwise below it. On ties, the lowest bottom wins. So balloons sit side by side wherever they fit.
- **Region needed** = the lowest outline bottom − the region top, plus the tail gap.
- **Widths.** Two runs:
  - (a) the solver's width options, 30/42/55% of W;
  - (b) the paper's range, the same plus 75% and the full safe width. This is the best case, and the one used below.
- Scripts: `measure-headroom-greedy*.test.ts`. Per-panel data: `headroom-greedy-*.json`.

**Result, over 24 panels with balloons:**

| Font | Fits (greedy) | Fits its tallest only | No headroom |
|---|---|---|---|
| Today's (32–45 px), paper widths | 12 | 4 | 8 |
| **R1 floor (57 px), paper widths** | **5** | 1 | **18** |
| R1 floor, solver widths only | 4 | 2 | 18 |

- **Fits at R1:** 975 slide 1, slide 3 (both panels), slide 4 and slide 8.
- **No multi-speaker panel fits side by side at R1.** Every two- or three-line panel needs its balloons stacked:

  | Panel | Needs | Has |
  |---|---|---|
  | 001 slide 1, panel 1 | 426 px | 172 px |
  | 001 slide 2 | 735 px | 347 px |
  | 973 slide 2 | 503 px | 266 px |
  | 974 slide 2 | 503 px | 266 px |

  At 57 px, two lines that must each sit over their own speaker's face don't fit side by side within the safe width. So the greedy placement stacks them, and needs about 2× the headroom the panel has.
- **The stacked measure was not pessimistic at the floor:** greedy with the paper's widths gives the same 18 panels with no headroom.

**Sizing (H2):**
- At the floor, **a dialogue panel's region needs ≈ 193–270 px per line.** That is one 57 px line with its outline budget and the tail gap; multi-line balloons need more.
- **A two-line exchange needs ≈ 430–500 px of region above the heads.** That is about half a 992 px single panel, or all of a 493 px split panel.
- This supports H2's expectation of **1–2 dialogue panels per slide**, with multi-speaker exchanges needing a full-height panel.

## H2 feasibility: where the ground plane lets a head sit (2026-09-24)

`measure-lanes.test.ts` computes head top, head-box height and feet for Profrod, Quackster and Mator (`default`), at every lane × size, with x = centre, using the real anchors and `content/staging/ground-plane.yaml` (`DEFAULT_GROUND_PLANE`).

**Profrod, 1080×992 panel** (Mator follows the same head tops, with a larger head box):

| Lane | Size | Head top | Head box (delivered) | Head box at 0.268× | Feet |
|---|---|---|---|---|---|
| near | lg | 93 | 201 | 53.8 | 843 |
| near | md | 228 | 164 | 44.1 | 843 |
| near | sm | 363 | 128 | 34.4 | 843 |
| mid | lg | 224 | 120 | 32.3 | 675 |
| mid | md | 306 | 99 | 26.4 | 675 |
| mid | sm | **387** | 77 | 20.6 | 675 |
| far | lg | 283 | 70 | 18.8 | 546 |
| far | md | 330 | 58 | 15.4 | 546 |
| far | sm | 378 | 45 | **12.0** (below the 14.3 floor) | 546 |

**In a split panel (1080×493), the lowest head top is ≈ 192**, at 39% of the height (mid/sm, or far/sm).

## Finding

- **The ground plane caps how low a head can sit at about 39% of the panel height**, because feet stand on the plane (at most 843 of 992).
- **A farther lane does not lower the head.** It raises the feet toward the horizon and shrinks the face.
- So **H2's repair ladder cannot create the region C1 needs.**
  - At the R1 floor, the multi-line seeds need heads at y ≥ 562–1048 (992 panel) or ≥ 562 (493 panel). Single-line split panels need ≥ 328.
  - The deepest reachable head top is about 387 (992 panel) or 192 (493 panel).

What would work is a **framing rule**: characters may be cropped by the panel's bottom edge (a waist-up medium shot), so a head can sit below the computed region with the body running out of frame. That is the standard comic answer. It is a staging/template decision (`ground-plane.yaml` and the templates), and it interacts with D5 (the protected face region must stay visible, the body need not). It is for the elders to rule.

Without it, most dialogue panels at the R1 floor go to C3. Even single-line panels do: 18 of 24 have no headroom.
