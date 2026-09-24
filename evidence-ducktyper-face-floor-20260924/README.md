# Face sizes at the narrowest column: F2's interim face floor (org#730 Amendment 7 F2)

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

- **Next smallest,** single layout: 975 slides 6 and 7 (Profrod `act-teaching`, Mator `celebrating`, far/centre/md), with heads of 15.4–15.8 px and head_hard of 31.4–31.7 px displayed.
- **Typical:** mid/md in a single panel shows the head at ≈ 26 px (head_hard ≈ 42 px).

**Interim face floor, per F2: head_hard ≥ 22.9 px at 0.268×** (head ≥ 14.3 px), set by 975 slide 3, panel 1.

## Notes

- **head_hard includes a gutter that scales with the panel** (3% of the short side), so it is not a pure face size. The head-box figure is the anatomical one. Which of the two the floor binds on is for the pilot calibration to settle. Both are recorded.
- **001 (not in use) would fall below the floor in 4 of 8 speaker placements.** For example, the feature-layout side panels show Quackster's head_hard at 16.3 px and Mator's at 18.9 px. So several of 001's panels would need C3 even before any headroom repair.
