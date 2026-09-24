# Balloon-region headroom across the committed protocols (org#730 Amendment 5 D3)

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
