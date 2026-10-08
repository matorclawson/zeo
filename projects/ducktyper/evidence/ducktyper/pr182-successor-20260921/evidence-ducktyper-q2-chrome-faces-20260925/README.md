# Q2: each chrome text role measured in its own face (org#730 Amendment 11 Q2, ordered by Amendment 17 X2)

Branch `codex/comic-q2-caption-faces` at `366aa9af`, stacked on #213 (Q1, `d4640afb`). `dt verify` passes (`verify-tail.txt`).

## What Q2 asked for, and where it is

| Acceptance | Where |
|---|---|
| Each role's estimator takes its own face metrics, from Q1's table | `chromeTextStyle.ts`: `chromeRun(style, font, …)`, instanced at the role's weight and painted size, with its case and letter-spacing. Used by `captionBadgeReadingBox`, `edgeReadingBox`, `solveEffectText` and ComicFrame's `InkedBadge`. |
| The ×1.24 factor and the spare-line padding are retired, and a test asserts it | `chromeTextStyle.test.ts`: no `WEIGHT_WIDTH_CORRECTION` or `1.24`, no `+ 1` and no `/ 1.35` in the reading boxes. The boxes equal exactly the measured lines, under both brands. |
| Painted ≤ placed for every caption, narrator and badge in the evidence decks, including 973@profrod | `image/src/renderer/chromePaintedWithinPlaced.test.ts` (Chromium, the real components, both brands); passes. |

**How the probe works.** It renders the real components under each brand (BubbleRenderer's edge boxes, `CaptionBadge`, SfxNode, ComicFrame's FILE № and slide-type badges) and lays them out in Chromium with the page's registered faces.
- **Strings:** every caption, narrator, background caption and effect text of the five decks in `content/protocols`, which include 973. Each is also doubled and tripled, so the boxes wrap.
- **Geometries:** every panel geometry the decks use, at 1080×1080 and 1080×1350.
- **Badges:** ComicFrame's two badges on every slide, with and without the cover's role tag.

**Mutation check.**

| Mutation | Result |
|---|---|
| Line measure widened by 8% | red: boxes paint 35–116 px past their placement |
| Widths under-measured by 3% | red: badges paint 2–3.5 px past, effect text 2–3.3 px |

## What the probe found (all fixed on the branch)

1. **Edge boxes sized as content-box.** At `maxWidth: 100%` a long caption's box ran 37 px past the panel, and the typed line wrapped on a different measure than its sizing copy. The boxes are now border-box and `position: relative`.
2. **An overlong word overflowed the edge boxes.** `zeroemployee.org/courses/memory` in a narrow panel ran past the box. The edge boxes now break such a word (`overflow-wrap: anywhere`, as the badge already did), and the estimator counts the lines it fills.
3. **Routed Gothic has no `№` or `…`.** The metrics recorded `.notdef`'s width for both, while Chromium painted `№` from the machine's system monospace, so profrod's FILE № badge painted up to 2.5 px wider than it measured.
   - The generator now records missing glyphs; only `routed-gothic.json` changed.
   - A glyph the lead face lacks is measured in the stack's next registered family, and a glyph that no registered family covers is refused.
   - Profrod's `mono` and `annotation` stacks now put JetBrains Mono second, so `№` paints in a face the page ships. **This is a look change, for the operator to approve or overrule** (the alternative is "No." in Routed Gothic): see the first two rows of the badge sheet below.
4. **Effect text** is now centred in a box sized for its −8° tilt and its shadow. Before, it was sized as a padded speech balloon.

## Evidence run (c5-run3, all fixture decks `--legacy-layout`), Q1 → Q2

- [`q2-badges-sheet.jpg`](q2-badges-sheet.jpg): the masthead band, Q1 on the left, Q2 on the right, at 2×.
  - In Q1 the over-measured slide-type badges ran into the frame's right edge, and their right stroke was cut off.
  - In Q2 each box fits its text plus 10 px of padding and shows whole.
  - Rows 1–2 (profrod) show the `№` change.
- [`q2-slides-sheet.jpg`](q2-slides-sheet.jpg): every changed slide, Q1 | Q2.
- [`q2-r5.json`](q2-r5.json): the changed slides with their camera claims and the observer checks on both sides.

| Deck | Slides | Changed | Camera claims | Observer checks |
|---|---|---|---|---|
| 973 | 6 | 5 | identical | identical |
| 973@profrod | 6 | 5 | identical | identical |
| 975 | 10 | 9 | identical | D2 overlap 0.09 → 0.02, D4 contrast 4.26 → 4.39 |
| 999 | 3 | 2 | identical | identical |

Every story slide changed because the masthead badges were re-measured; the unchanged slide in each deck is the outro. 001, 901, 974 and 974@profrod refuse on both sides, with the same solver `LayoutError`s (`run-q1.txt`, `run-q2.txt`). That failure predates Q2, which does not change it.
