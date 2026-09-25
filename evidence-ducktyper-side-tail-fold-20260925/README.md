# Side tails that folded back through the balloon (org#730, operator review 2026-09-25)

Branch `codex/comic-side-tail-aim` at `28d4c9e4` (two commits), on main `f6be5fb1`.
- **Decks:** 973, 975, 999, and **973 under `profrod`** (Amendment 10 P3).
- **Base:** main (`handbox` run).
- **Harness:** `c5-run2.sh`, run `sidetail2`. An earlier run, `sidetail`, at `4b3638e4`, is superseded by the second commit.

## The defect

The operator called 975-S6's balloon on main "super ugly": it does not read as a balloon, and its tail doesn't point at the speaker. The same shape appears on 973-S3 and S4, and on every balloon the solver fallback places to the **right** of its speaker.

A side tail's three vertices (top shoulder, tip, bottom shoulder) were spliced **top-then-bottom** in place of the ring anchor nearest the tail's centre by y. Three separate faults followed:

1. **Order.** The ring runs clockwise on screen, so it travels its **left** edge upward. A top-then-bottom splice there draws a bow-tie: the outline goes up past the tail, back down to the lower shoulder, then up again. The tip folds back into the text.
2. **Handles.** The damped handles into and out of the shoulders pointed *against* the ring's travel, so right-edge tails looped too.
3. **Picker.** The nearest-by-y anchor could be a top-edge anchor near the middle, which put the shoulders inside the body. Replacing an anchor that held a corner in let the corner fall outside, and the reflow scaled the whole body by 1.06 per pass. 999-S1's balloon on main is 1.06² too big for this reason.

## The fix

- **Insertion.** The side tail is **inserted** where the ring's chord crosses the tail's centre line on its side, rather than replacing an anchor. No corner is exposed, and the count stays 3k+1.
- **Order and handles.** The shoulders go in the chord's travel order, and their damped handles run along that travel. A body anchor behind a shoulder (inside the base span, or within the handle's 4 px floor) is dropped.
- **Tangents.** The body curves either side of the tail take the **tailless ring's tangents**, which the corner repair already proved enclose.
- **The down tail is untouched** (its census is 0 before and after).

This is the one named divergence from the "mirror, not generalize" structure. The section header in `organicBubbleGeometry.ts` states it.

## Geometry census (`zz-side-fold.test.ts`)

40 seeds × 3 boxes × 3 tipFracs, tail reach 60. The last column is the tailless baseline.

| | Left | Right | Down | Tailless |
|---|---|---|---|---|
| Self-crossing outlines, main | **356 / 360** | **324 / 360** | 0 / 360 | 0 / 360 |
| Self-crossing outlines, branch | **0 / 360** | **0 / 360** | 0 / 360 | 0 / 360 |
| Mean overhang past the box, branch (px) | 32.6 | 35.6 | n/a | 36.5 |

Side-tailed bodies now overhang the box no more than tailless ones, so the reflow's bloat is gone. A committed test (`organicBubbleBody.test.tsx`) pins both properties.

## A limit that stays (named, not fixed)

The wide census (`zz-side-fold3.test.ts`: 22,050 outlines, 7 box shapes, centres along the whole edge, tipFrac −2 / 0.3 / 3, reach 18 / 50 / 88) still crosses in **8 of 7,350** outlines at the renderer's default tipFrac 0.3. It crosses in about **3,500** where the tip is extrapolated well above or below its base (RULING-322's tipFrac) with a short horizontal reach.
- That is a tail rising almost parallel to its edge, cutting across the body's corner curve. It is a limit of a horizontal side tail aimed steeply, not an ordering bug.
- The paper has no side tails: its balloons sit above the speakers. This is a C1-fallback-only shape.

## Changed slides (R5)

`sidetail2-r5.json`; `contact-sheet.jpg` (main on the left, branch on the right).

| Deck | Changed | Observer checks |
|---|---|---|
| 973 (and 973@profrod) | S1–S4 | **D2 overlap 0.67 → 0.50**, **D5 visible 0.33 → 0.51**; D1 non-character 0, D3 0 |
| 975 | S3, S4, S5, S6 | camera claims identical; D1 total 59,223 → 59,027 (character crop), non-character 0 |
| 999 | S1 | identical |

- **975-S6:** a proper balloon, 3 lines instead of 5, with its tail out of the left edge toward Prof Rod.
- **973-S3 and S4:** no fold. On S4 the solver now picks a larger scale for Rod.
- **973-S2:** the second balloon moves beside the duck.
- **The fallback's side tails are still short.** The solver places the balloon against the body and caps reach at the real gap, so a longer tail would need a different placement, which is a solver-placement change, not a geometry fix.

## Tests

- `bakeBubble.test.ts`: the bake-vs-page pin is re-read from the **live page** for 999-S1's current placement (now a left tail; `M 404.8637 103`, DOM probe on the `sidetail` run, bake identical). The old right-tail fixture keeps a direction check: the tip leaves the given edge.
- `dt verify` passes.
