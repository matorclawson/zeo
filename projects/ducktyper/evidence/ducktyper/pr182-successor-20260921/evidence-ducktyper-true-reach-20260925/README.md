# The true outline reach (org#730 Amendment 10 P1)

Branch `codex/comic-outline-true-reach` at `38afe987`, stacked on #204 (`codex/comic-balloon-parity`, `a8897f8e`).
- **Decks:** 973, 975, 999, and **973 under `profrod`** (Amendment 10 P3).
- **Base:** #204's head (`parity3`, with 973@profrod rendered at the same head).
- **Harness:** `c5-run2.sh`.

## What changed

- **`BUBBLE_OUTLINE_INSET_PX` (27.25 px) is retired.** A test asserts it is gone from the solver.
- **`outlineReach`** measures a balloon's reach per side from the renderer-exact bake: the same seed and `boxOrganicPath`, with the tail spliced in, since the splice reshapes the ring. It reads the body the way the raster observer reads a painted body (dense rows and columns, so the tail is not body), and adds half the stroke.
- **The C1 solver:**
  - pass1's AABB checks use the tailless true reach. They never gate;
  - pass2's reading-order bounds use the exact tailed reach;
  - the gate is still pass2's baked polygon.
- **The Comic Chat engine** takes `outline` as a per-balloon reach function. The bridge gives it the bound over any down-tail position, since tails are planned after the bodies, and the exact-bake feedback still judges the layout.
- **The balloon budget** uses the widest width whose own reach fits.
- **A bake fix found while validating:** the legacy bake re-classified the tail's direction from base→tip, while the renderer draws the placement's direction as given. 999-S1's right side tail, whose anchor lay up and to the left, was baked as a left tail, 18–20 px off on two sides. The bake now draws the given direction. A test pins it to the path the render page drew (`M 435.9951 103`).

## Acceptance (Amendment 10 P1)

| | Result |
|---|---|
| Painted ≤ placed + true reach, per side (tolerance 2 px for the delivery-pixel mask) | **20 / 20** balloons, worst excess **0.8 px** |
| Placed lines = rendered lines | **20 / 20** |
| D3 inversions | 0 on all four decks |
| K2 side cut / neck / ankle band | 0 / 0 / 0 on all four decks |
| Non-character D1 | 0 on all four decks |

Per balloon: `truereach-reach-vs-paint.json` has reach against painted, left/top/right/bottom, for every balloon. `truereach-parity.json` has the line counts.

For reference, #204's own table, with a constant 27.25 px budget, had 2 / 15 balloons within the bound.

## Changed slides (R5)

`truereach-r5.json`; contact sheet: `contact-sheet.jpg` (base on the left, branch on the right).

| Slide | Base | Branch |
|---|---|---|
| 973-S1 (and 973-S1 @profrod) | s 2.71, medium-close, bound: shoulders | s 2.45, medium-close, bound: region |
| 975-S2 | s 3.00, medium-close, bound: max-scale | s 2.65, medium-close, bound: shoulders |
| 975-S3 | unchanged shots | balloon positions only |
| 975-S4 | unchanged shot | balloon position only |
| 975-S6 | s 2.79, medium-close | s 2.54, medium-close |
| 975-S7 | s 2.21, medium-close | **refused `camera:region`**, solver path |

The true reach claims more region, so the camera's shots loosen slightly, and 975-S7 no longer fits under the camera.
- 975's smallest speaker head box moves from 100.0 to 58.9 px. That is 975-S7's unframed Mator. It is still above 53.36, but it is measured on a derived head box, which Amendment 10 P2 marks as untrustworthy.
- 999 is byte-identical.

## Still constant, named

| Constant | Why it stays for now |
|---|---|
| `TAIL_TIP_HEAD_HARD_MARGIN_PX` | It guards the **tail**'s curve past its tip vertex, not the body outline. Measuring it from the tail's own bake is its own item. |
| The legacy episode fit's viewport inset and body box (`bakeBubble.ts`) | Same formula. They serve the comic-episodes placer, which this evidence set does not render, so they are converted with episode evidence of their own. |
| Effect text's footprint | Renamed `EFFECT_TEXT_FOOTPRINT_PX`. Effect text has no drawn outline to measure. |
