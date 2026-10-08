# DuckTyper balloons vs Microsoft Comic Chat §5.2–§5.4: conformance table (org#730 Amendment 4 C2)

- **Source:** Kurlander, Skelly & Salesin, *Comic Chat*, SIGGRAPH 1996, https://kurlander.net/DJ/Pubs/SIGGRAPH96.pdf. Downloaded 2026-09-24, sha256 `0304ca4eebe0ebeed835cb26024018eed72bb0f8a539fa376a2a2cfa6cfe0759`. Quotations are from its text. The paper is treated as data, the source of truth for the balloon mechanics it covers.
- **Ours:** DuckTyper `main` `3facc125`, plus ducktyper#196 for reading order.
  - Body: `packages/comic-primitives/src/organicBubbleGeometry.ts`.
  - Solver tail: `bubble/index.ts` `computeTail`.
  - Renderer tail: `organicBubbleGeometry.ts`, in-contour tail.
  - Layout: `layout/solver.ts`.
- **Verdicts:** "conforms"; "diverges: paper's own limit" (we keep ours); or "diverges: ours, fix" (belongs to R4 or C3).

## Layout (§5.2)

| # | Paper | Ours | Verdict |
|---|---|---|---|
| L1 | "all balloons appear above the tallest character's head" (the style being emulated) | Bubbles go in an upper band (cost w7) or side bands, and in practice hug each speaker's own head, because the tail may reach only 88 px + 4 (H14 ceiling). | **Diverges: ours, fix (R4).** It is the root cause of C1's infeasible panels (974-S2, 001-S2): a low speaker's balloon sits low. |
| L2 | "some part of each balloon float at least partially over the center of the speaker's face" | No such constraint. The tail length (H14) and cost w1 (tail-to-mouth) stand in for it. | **Diverges: ours, fix (R4).** It is the paper's horizontal constraint, and replaces the tail-reach ceiling as what ties a balloon to its speaker. |
| L3 | "a greedy algorithm for placing the bodies … the tail placement is not greedy … defers placing the tails until all the bodies have been placed" | Each candidate is a body **and** tail pair, from a ring anchor around the head, solved line by line. | **Diverges: ours, fix (R4).** |
| L4 | Routing channels: disjoint intervals, one per balloon, trimmed so earlier tails keep ≥ *t* of width (`PlaceBalloons`, `MaxAllowable`, `ReduceChannel`) | No channels. Crossings are rejected after the fact (pass2's fused outline, H3). | **Diverges: ours, fix (R4).** |
| L5 | Width: "randomly select a width between this minimum and the width of the panel", the minimum being the wider of the widest word and area ÷ allowable height | A fixed enumeration of three text-width fractions (narrow/medium/wide). | **Diverges, kept for now.** Deterministic output is a requirement here. A seeded choice from the same interval could follow. |
| L6 | Vertical: "no higher than the bottom of any balloons already placed to its right, and no higher than the top of any balloons already placed to its left … as high as possible" | #196, C1 on both sides. | **Conforms** (#196). Horizontal overlap takes the stricter case: the paper is silent there. |
| L7 | On failure: "break up the text of the balloon into smaller balloons … and add ellipses", and start a new panel (§6.1) | `LayoutError`. There is a 2-bubble split only for text > 220 characters (`shouldOfferSplit`), without ellipses. | **Diverges: ours, fix (C3).** |

## Body (§5.3)

| # | Paper | Ours | Verdict |
|---|---|---|---|
| B1 | "bodies of our balloons flow around the text" (per-line layout) | "box-organic": an organic ring around the **estimated text box**, not around the lines. | **Diverges, to decide in R4.** It also avoids B3's failure modes by construction. |
| B2 | Text centred on each line | `textAlign: "center"` | **Conforms.** |
| B3 | "never dips the balloon inwards towards the text on one line, just to move outwards again on the next"; no small inward or outward shifts | No per-line contour, so neither can happen. | **Conforms** (by construction). |
| B4 | "B-splines … a high B-spline tension of 5.0" | Closed-loop Catmull-Rom turned into cubic Béziers, with damped shoulder handles. | **Diverges.** The look differs (Catmull passes through its anchors; a tensioned B-spline approximates them). To weigh in R4 against our golden stills. |
| B5 | A margin between text and outline | `ORGANIC_RING_MARGIN_PX` = 14, plus box padding | **Conforms.** |
| B6 | "small, low frequency waves" on long segments, control points "alternately move towards and away from the text" | Per-seed random anchor wobble, up to `WOBBLE_MAX_PX` = 12 (not alternating, not only on long segments). | **Diverges.** The paper's alternating waves on long segments only are a bounded construction. Ours is random jitter, and the outline bound it breaks is R4's other known defect (corner repair past `BUBBLE_OUTLINE_INSET_PX`). |

## Tail (§5.4)

| # | Paper | Ours | Verdict |
|---|---|---|---|
| T1 | "tails emanating from under the bottom line of text"; failing that, attached "within the routing channel, at a small horizontal distance from the center of the speaking character's head" | Down tails leave the bottom edge at a base slid toward the speaker. **Side tails** leave a left or right edge at mid-height and aim at the head. | **Diverges: ours, fix (R4).** Side tails don't exist in the paper. |
| T2 | "come to a point at roughly the same height … below the lowest balloon … in the lowest third of the region reserved for balloons" | The tip is where base→mouth crosses head_hard's boundary. The renderer reaches 18–88 px past the base. | **Diverges: ours, fix (R4).** This is the measured defect "tails overshooting into head_hard (36/36 survivors)". |
| T3 | "end above the center of the speaker's face"; "not … cross over the head of the character responsible" | The tail ends **at** the head box, not above the face centre. | **Diverges: ours, fix (R4).** |
| T4 | Left of the speaker, "curve counterclockwise"; right of the speaker, "clockwise" | A "gentle S" (`gentleSControls`), plus a renderer lean of 0.3. There is no rule tying curvature direction to side. | **Diverges: ours, fix (R4).** |
| T5 | Tails occupy disjoint routing channels, so they never cross | Crossings are rejected by pass2's fused-outline H3 (pinned by test in #196). | **Partly conforms.** The outcome holds; the construction differs (see L4). |
| T6 | Thought balloons: "ovals forming either an arc or a line" | Thought-trail dots. | Not audited in detail. **To check in R4.** |

## What R4 should build, in the paper's order

1. **Balloon region above the tallest head** (L1), with each body over its speaker's face centre (L2).
2. **Bodies placed greedily** under C1 (L6, done in #196), with horizontal placement by routing channels (L4).
3. **Tails routed after all bodies,** from under the last text line, inside each balloon's channel (T1). Each ends at a common height above its speaker's face centre (T2, T3), with a counterclockwise or clockwise arc by side (T4).
4. **Retire the 88 px reach ceiling and the side tails** that the construction above replaces. Re-derive `BUBBLE_OUTLINE_INSET_PX` from the actual construction, which is R4's original outline-bound item.
5. **Then C3's repair ladder** (L7).
