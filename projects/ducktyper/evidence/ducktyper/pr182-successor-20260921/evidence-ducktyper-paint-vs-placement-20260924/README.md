# Painted balloon vs placed box (R4 outline bound, org#730 Amendment 4 C2 / Amendment 5 D3)

**Method:** `measure-paint-vs-placement.test.ts`, run on main (`e6c59e33` tree).
- Each speaking line of 973, 975 and 999 is solved with the bridge's own solver. That gives the placement box, which the solver validated with the outline budget `BUBBLE_OUTLINE_INSET_PX` (27 px).
- That box is compared with the raster observer's painted bounding box for the same `bubble:<s>:<p>:<n>` primitive, from main's own render (C5 after set).
- The painted box includes the tail: it affects height, not width.

| Balloon | Placed w × h | Painted w × h | Ratio w / h |
|---|---|---|---|
| 973 S1 | 486 × 206 | 720 × 307 | 1.48 / 1.49 |
| 973 S2 L0 | 486 × 146 | 605 × 199 | 1.25 / 1.36 |
| 973 S2 L1 | 486 × 206 | 600 × 266 | 1.24 / 1.29 |
| 973 S3 | 356 × 328 | 462 × 408 | 1.30 / 1.24 |
| 973 S4 | 486 × 206 | 659 × 292 | 1.36 / 1.42 |
| 975 S1 | 486 × 146 | 621 × 192 | 1.28 / 1.32 |
| 975 S2 | 486 × 206 | 677 × 393 | 1.39 / 1.91 |
| 975 S3 P1 | 193 × 224 | 297 × 281 | 1.54 / 1.25 |
| 975 S3 P2 | 193 × 224 | 276 × 310 | 1.43 / 1.38 |
| 975 S4 | 562 × 85 | 682 × 149 | 1.21 / 1.75 |
| 975 S5 | 486 × 267 | 681 × 371 | 1.40 / 1.39 |
| 975 S6 | 626 × 146 | 744 × 224 | 1.19 / 1.53 |
| 975 S7 | 626 × 146 | 890 × 239 | 1.42 / 1.64 |
| 975 S8 | 350 × 85 | 497 × 114 | 1.42 / 1.34 |
| 999 S1 | 356 × 206 | 565 × 354 | 1.59 / 1.72 |

**Finding: every balloon paints 19–59% wider than the box it was placed and validated as.** The outline budget alone would allow about 11% for a 486 px box: (486 + 2 × 27) / 486.

**Consequences:**
- H1, H2, H3, H11, H16 and C1's margins are all computed on a box smaller than what is drawn.
- The C1 solver's layouts survive mostly because of frame-safe margins and position.
- The Comic Chat engine (R4 step 1), which places balloons as high as C1 allows and closer to the edges, overflows: 975 slide 3 painted to x = 1093 in a 1080 px panel (D1 1839).

**Probable mechanism, to confirm in R4.** `OrganicBubbleBody` draws the outline in an SVG whose viewBox is the estimated box. The SVG is stretched (`width:100%; height:100%; preserveAspectRatio="none"`) over the CSS container, whose size comes from the real DOM text and padding, not the estimate. When the real text wraps wider or taller than estimated, the outline scales with it. That is Comic Chat conformance row B1 (outline around the laid-out text), seen from the other side.

**R4 therefore starts at the renderer.** Make the painted balloon equal the placed one: size the body from the same laid-out text the solver used, and keep the drawn outline inside its budget. Only then wire the engine (R4 step 3a, held on branch `codex/comic-r4-wire-engine`). The acceptance measure is this table, with painted ÷ placed ≤ (w + 2·inset) / w.
