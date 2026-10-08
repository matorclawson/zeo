# The K2 camera across the committed protocols (org#730 Amendment 8)

> **SUPERSEDED** (org#730 Amendment 11 Q5, P2.4). The numbers below were measured on the **derived** head boxes (the top slice of the art), valid until ducktyper #207's merge (`f6be5fb1`, 2026-09-25), which landed hand-authored head boxes. They are kept as measured, not overwritten. The re-derivation on the hand boxes is `evidence-ducktyper-p24-rederived-20260925`.

## Model

The model is `camera.ts`, to be part of R4 step 3. Each panel's camera is a scale `s` plus a vertical offset `dy` over the unchanged world: panel point = (cx + s·(x − cx), s·y + dy). It takes the tightest `s` for which some `dy` satisfies all of the following:

| Constraint | Source |
|---|---|
| The region above the tallest head ≥ `requiredRegion()` for the dialogue at the given font (seeded widths, the Comic Chat engine) | K2 1 |
| Every speaker's head box ≥ 53.36 px delivered (14.3 px at 0.268×) | K2 2 |
| Shoulders in frame: the bottom edge at least 0.5 head heights below the head box. There is no shoulder anchor, so this is a proportion, named. | K2 3 |
| No declared character's box cut by a side edge | K2 4 |
| The bottom edge outside every character's ankle band: the feet in frame, or the crop above the lowest 10% of head-to-feet height | K2 5 |
| **World limit (implicit in the ruling; named):** s ≥ 1 and H − s·H ≤ dy ≤ 0, so the camera never shows past the world's edges | — |
| **Scale cap, 3×:** past it, character art is upscaled beyond its source resolution | — |

## Result, 24 dialogue panels

| Font | Camera | C3: face floor | C3: region |
|---|---|---|---|
| R1 floor (57 px) | **17** (full 2, medium-long 1, medium 7, medium-close 7) | 4 | 3 |
| Today's (32–45 px) | 20 (full 3, medium-long 1, medium 15, medium-close 1) | 1 | 3 |

- **C3, region.** The two-speaker exchanges 001 S2 (A-B-A), 973 S2 and 974 S2. Their stacked balloons do not fit above the heads at any scale that keeps the shoulders in frame.
- **C3, face floor.** 001 S1 panel 1 (split-h, two characters) and 001 S3's three feature panels, at R1. Keeping both characters inside the side edges shrinks faces below the floor.
- **Camera for 001 S1 panel 2** (narrator after shout): s = 2.66, medium-close, bound by the shoulders.
- **Many single-speaker panels reach the 3× cap** with a medium or medium-close shot. The tightest shot in the paper's sense is then set by the art-resolution cap, not by the rules.
