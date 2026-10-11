# Balloon parity (org#730 Amendment 9 N1–N2): fixes 1–3, and a fourth cause

Branch `codex/comic-balloon-parity` at `a8897f8e`, from main `c0108a15` (which already carries fix 1, the speech balloon's `fontSize`, via #203).

## What the branch does

- **Fix 2, border-box:** the speech, thought and whisper containers are border-box, and their outline is estimated at `maxW − 32`. The legacy bake follows the same contract.
- **Fix 3, N1:** the estimators read the generated metrics of the registered bubble face (`space-grotesk.json`, from `SpaceGrotesk-Regular.ttf`, sha256 `637578d4`) instead of the frozen table. This holds in the solver and the renderer, from one module.
- **The binding test** (`brand/bubbleFaceMetrics.test.ts`) checks three things:
  - the metrics' file and sha256 are the registry entry the page's `@font-face` is built from;
  - the vault file hashes to that sha256 where linked;
  - each production brand's bubble face resolves to that family. Both `zero-employee` and `profrod` set `sans: "Space Grotesk"`.

## N1 calibration, measured on the render page

Method: `zz-glyph-calibration.ts`. For each text, the DOM width of a nowrap span in the brand's bubble stack, weight 600, at the size it renders. The sample is 26 texts: the six fixture strings plus 20 dialogue lines from 973/974/975/999.

| Model | Mean error | Worst |
|---|---|---|
| Generated metrics (Regular) | +0.88% | 4.5% ("Yes." at 18 px: 1.55 px) |
| Frozen table (main) | −2.73% | 7.9% |

An earlier run over 23 texts (three fixture strings, not six) gave +0.96% and −2.76%; the ducktyper commit message cites that run.

Data: `glyph-calibration.json`.

## The acceptance table

Method: `zz-parity-table.ts`, run on main's renders and on the branch's renders.
- **Painted:** the raster observer's tail-free body box.
- **Placed:** recomputed Node-side as `PanelCore` does, on the recorded request.
- **Lines:** the ghost `<p>`'s distinct line tops.
- **Bound:** painted ≤ placed + 2 × 27.25 px (`BUBBLE_OUTLINE_INSET_PX`), in both axes.

| | Balloons within the bound | Placed lines = rendered lines |
|---|---|---|
| main | **0 / 15** | 12 / 15 |
| branch | **2 / 15** | **15 / 15** |

Per-balloon rows: `parity-main.json`, `parity-branch.json`.

**Line parity is met.** The placed line count equals the rendered one for every balloon.

**The body box is met, but the outline is not.** In the DOM (`zz-outline-vs-box.ts`), each balloon's SVG viewBox now equals its placed rect exactly. The **outline path**, however, extends past its own viewBox by far more than the 27.25 px budget:

| Balloon | Box (= placed) | Outline bbox, relative to the box | Past the box: left / top / right / bottom |
|---|---|---|---|
| 975-S3 P1 | 245 × 224 | x −14…258, y −22…255 | 14 / 22 / 13 / 31 |
| 975-S3 P2 | 289 × 174 | x −29…315, y −25…236 | 29 / 25 / 26 / 62 (tail) |
| 975-S7 | 340 × 267 | x −64…413, y −64…360 | 64 / 64 / 73 / 93 |
| 975-S8 | 376 × 85 | x −53…434, y −30…113 | 53 / 30 / 58 / 28 |
| 999-S1 | 356 × 206 | x −90…439, y −82…270 | 90 / 82 / 83 / 64 |

**The fourth cause:** the organic ring grows with the box. That fits the enclosure reflow scaling the ring's body anchors until the box's corners are enclosed. The budget the solver reserves is a constant 27.25 px, so larger balloons overshoot more. Fixes 1–3 made the placed box true; the drawn outline around it is still wider than its budget.
