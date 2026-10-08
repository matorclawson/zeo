# Prof Rod expressions on the canonical head (operator direction 2026-09-26)

"We should have the canonical profrod and just replace the facial expressions."

- [`expressions-vector-sheet.png`](expressions-vector-sheet.png): the canonical head, then 8 expressions as genuine SVGs (Recraft vectorize, no raster): determined, excited, happy-grin, laughing, puzzled, surprised, talking, worried.
- [`expressions-raster-sheet.png`](expressions-raster-sheet.png): the Nano Banana results before vectorizing (first run; `excited` and `talking` were redone in a second run).

## How they were made
The approved blink route, generalised (`packages/cast-art-pipeline/src/scripts/runExpressionSet.ts`):
1. The **canonical head** (`canonical-head.svg`, the native kit's head part) is rendered to a PNG transport.
2. Nano Banana (`gemini-3.1-flash-image`) is prompted to redraw it with exactly the same hair, glasses, head shape, ears, skin, outline and position, changing only the eyes, brows and mouth.
3. Recraft removes the background, then vectorizes.

**Spend:**
- 10 Nano Banana calls: 8, plus 2 redos (`excited` returned no image; the first `talking` read sleepy and is kept as rejected).
- 160 Recraft credits (8 × background removal + 8 × vectorize), from a balance of 3,755. One earlier vectorize attempt failed mid-run on a network read error, and may have used a few credits.

## Status
These are candidates for the operator's eyes. Nothing is promoted. Next they become head drawings in Prof Rod's native kit, aligned to the canonical head, so any pose can wear any expression.
