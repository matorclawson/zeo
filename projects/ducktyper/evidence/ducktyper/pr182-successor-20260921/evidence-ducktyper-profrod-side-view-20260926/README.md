# Prof Rod side view, for walking (operator direction 2026-09-26)

"What we are missing is how they will walk from point a to point b… we don't have side variants to allow for walking movement, we need to generate those variants and rig them."

| File | What |
|---|---|
| [`side-views-sheet.png`](side-views-sheet.png) | The canonical front, then Nano Banana side views facing right: a stand, a walk contact pose, and a walk passing pose. On-model: same hair, glasses, sweater, trousers and outline. The walk poses serve as angle references; `passing` reads too close to `contact` and needs a redo. |
| [`side-parts-sheet.jpeg`](side-parts-sheet.jpeg) | An exploded parts sheet made from the side stand: head, torso, near arm, far arm, and two legs, with rounded joint ends. |
| [`side-parts-sheet.svg`](side-parts-sheet.svg) | The same, vectorized by Recraft (background removed first). |
| [`parts/pieces-sheet.png`](parts/pieces-sheet.png) | The sheet split into six part SVGs (`parts/piece-0..5.svg`, with boxes in `pieces.json`) by `split-parts.mjs`. |

**Limits, so far.** The arms are one piece each, in a slight bend, so they swing from the shoulder, with no elbow. The legs are one piece each, with no knee, so the first walk swings from the hip, as Mator's does. A knee and an elbow need a second parts pass. The arms' shoulder caps lose some outline at the top, but that edge sits behind the torso.

**Next.** Rig these as a `profile-right` view in Prof Rod's native kit (neck, shoulder and hip joints), with a walk-cycle action and a root move from A to B, and render it for review.

**Spend:** 4 Nano Banana calls (3 views + 1 parts sheet) and 20 Recraft credits.
