# Prof Rod native kit: v1 built, rig-ready parts for v2 (2026-09-26)

## Kit v1: built from the approved parts, and why it can't move far
- [`kit-v1-pose-sheet.png`](kit-v1-pose-sheet.png) shows the pose library. [`kit-v1-range-sheet.png`](kit-v1-range-sheet.png) shows each joint at its limits. The findings are in [`kit-v1-REPORT.md`](kit-v1-REPORT.md).
- At rest the kit is pixel-identical to the approved Prof Rod (0 changed pixels), and its joints are exact (socket error 2.5e-13).
- **But the approved parts only move a little:**
  - shoulders ±2–5°, hips about ±2°, neck -2…+5°;
  - there's no elbow, no knee and no pointing hand.
- **The reason:** the approved shoulder is a raglan seam that was built to deform as a mesh. A rigid part tears at the seam past a few degrees. So every pose on that sheet is the same two arm drawings, relaxed or presenting.

## Rig-ready parts for kit v2 (generated from the canonical art, then vectorized)
| Sheet | Pieces |
|---|---|
| [`front-limbs-pieces.png`](front-limbs-pieces.png) (from [`front-rig-parts-sheet.jpeg`](front-rig-parts-sheet.jpeg)) | Left/right upper arms (round shoulder and elbow caps), forearms (elbow cap to cuff), thighs (hip cap to knee), and shins with shoes. |
| [`front-hands-pieces.png`](front-hands-pieces.png) (from [`front-hands-sheet.jpeg`](front-hands-sheet.jpeg)) | 12 hands: relaxed, open palm, point, fist, thumbs-up and holding a pen, for each side. |
| [`front-torso-pelvis-pieces.png`](front-torso-pelvis-pieces.png) (from [`front-torso-pelvis.jpeg`](front-torso-pelvis.jpeg)) | The sweater torso with rounded, non-raglan shoulders, and the trouser pelvis. |

- **Kit v2 (in progress):** these parts, plus the canonical head and its 10 head drawings (canonical, blink and 8 expressions). It targets wide joint ranges: shoulders ±90°, elbows 0–130°, hips ±30°, knees 0–90°.
- **Its pose library:** think, celebrate, wave, point, thumbs-up and others.
- **Side view:** a `profile-right` view with a walk from A to B.

**Spend:** 3 Nano Banana calls and 60 Recraft credits.
