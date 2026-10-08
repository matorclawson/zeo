# Face sizes at the narrowest column: F2's interim face floor (org#730 Amendment 7 F2)

> **SUPERSEDED** (org#730 Amendment 11 Q5, P2.4). The numbers below were measured on the **derived** head boxes (the top slice of the art), valid until ducktyper #207's merge (`f6be5fb1`, 2026-09-25), which landed hand-authored head boxes. They are kept as measured, not overwritten. The re-derivation on the hand boxes is `evidence-ducktyper-p24-rederived-20260925`.

> **Corrected 2026-09-24 (elders, org#730 comment 5807127315).** The floor is on the **head box**, not head_hard: **head box ≥ 14.3 px displayed at 0.268× (53 px delivered)**, set by 975 slide 3, panel 1. head_hard stays a solver collision region only. Every figure below names its box. Seeds and the rule are recorded in PRC SOW-03.

## Method

The measurement is `measure-faces.test.ts`, run in `packages/comic-slides` on ducktyper main (`8bcb4bda` tree = `3facc125`).

- **Speakers only.** Every character with a speaking line, in every panel of 001, 973, 974, 975 and 999.
- **Placement.** Where the panel solves, the placement is the **solver's** (resolved lane, x and scale), which is what renders. Where it refuses, the authored placement is used, marked `refused`.
- **Face.** `@sa/core/staging` `resolve()` with the real anchors gives:
  - the **head** box (the anchors' head region);
  - **head_hard** = head plus H1's gutter on each side (3% of the panel's short side). This is the protected face region D5 declares.
- **Displayed size** = delivery px × **0.268**, the 1080 slide at the 289 px lesson column.
- Per-speaker data: `faces.json`.

## Decks in use (973, 974, 975, 999; 20 speakers, all solved)

| | Smallest displayed | Where | Delivered |
|---|---|---|---|
| **head_hard** | **22.9 px** | 975 slide 3, panel 1: Profrod `default`, mid/right/md, split-v panel 537×992 | 86 px |
| head box | 14.3 px | the same panel | 53 px |

- **Next smallest,** single layout: 975 slides 6 and 7, far/centre/md. Profrod `act-teaching` has a **head box** of 15.4 px (head_hard 31.4 px), and Mator `celebrating` a **head box** of 15.8 px (head_hard 31.7 px), displayed.
- **Typical:** mid/md in a single panel shows a **head box** of ≈ 26 px (head_hard ≈ 42 px) displayed.

**Interim face floor, as corrected: head box ≥ 14.3 px at 0.268×**, set by 975 slide 3, panel 1. Superseded: the draft "head_hard ≥ 22.9 px".

## Notes

- **head_hard includes a gutter that scales with the panel** (3% of the short side), so it is not a face size. That is why the floor is on the head box (corrected ruling).
- **001 (not in use) falls below the head-box floor in 4 of 8 speaker placements.** On the head box, displayed:
  - slide 1, panel 1, Quackster: 9.8 px;
  - slide 1, panel 2, Mator: 14.2 px (marginal);
  - slide 3, panel 2, Mator: 11.6 px;
  - slide 3, panel 3, Quackster: 9.1 px.

  They are the face-floor seeds in PRC SOW-03.
