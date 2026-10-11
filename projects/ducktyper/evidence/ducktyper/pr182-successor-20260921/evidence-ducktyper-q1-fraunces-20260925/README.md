# Q1: Fraunces measured at the instance it renders (org#730 Amendments 11 Q1 and 15 V2–V4)

Branch `codex/comic-fraunces-grid` at `d4640afb`, on main `aace3646`. `dt verify` passes, including the gate newly wired as step 4d.

## Dependency checkpoint (V2)

| | |
|---|---|
| Package | `harfbuzzjs`: https://www.npmjs.com/package/harfbuzzjs |
| Source, license | github.com/harfbuzz/harfbuzzjs, MIT |
| Maintainers | ebraminio, khaledhosny (a HarfBuzz maintainer) |
| Version | **1.6.2**, pinned exactly; the registry's latest (1.6.0 and 1.6.1 precede it) |
| Lockfile | `integrity sha512-95c1vWuzoHjM19d5fQgPbz1wcv1pTa0UM9dZrdPgSMUEVuSwuzeVPkq6UhHHw3jLOkE9AYzzTP8XQkRBpPYpEg==`, `dev: true` |
| Scope | `devDependencies` of `@sa/comic-primitives` only; imported by `scripts/generate-font-metrics.mjs` alone |

- **Proven dev-only:** `fontToolDependency.test.ts` checks the exact pin, that it is dev-only in the lockfile, and that no `src/` under `packages/`, `apps/` or `brands/` imports it.
- **Procedure:** the checkpoint came after the install. It is recorded here, and the seat now presents a new dependency before installing it.

## The table (V3)

**Generator.** HarfBuzz evaluates the variable font (avar and HVAR) on a (wght × opsz) grid refined to the design's breakpoints.
- The grid is `wght [100, 160, 300, 400, 600, 700, 800, 900] × opsz [9, 47, 72, 79, 86, 101, 102, 115, 130, 144]`.
- Its maximum interpolation error is **0.496 per 1000 em**, measured on an independent, offset sample.
- The default-instance table is unchanged, and cross-checked against opentype.js.

**Closed weight set:** `content/fonts/registry.yaml` declares `weights: [400, 600, 700, 800, 900]` for Fraunces, with the roles that use each.
- Each weight is an exact grid stop.
- `instanceMetrics()` refuses any other weight.
- `runWeights.test.ts` checks every Fraunces run weight against the set.

**Never narrower than the page.** Each piece was found by the Chromium binding check.
1. **Pairs.** 27 glyph pairs shape **wider** than their two advances: tall-letter pairs such as `ll`, `db`, `dl` and `lk`, `f` or `g` before quotes, and capital pairs such as `YV` and `RA`, up to 5% of an em. They are recorded per grid point and taken at the widest of the four surrounding grid points. Pairs that tighten are omitted, which keeps the estimate on the safe side.
2. **The middle dot `·`** was missing from the glyph set, so it fell back to the space advance (8.9 px short at 100 px). It is now in every family's table.
3. **Safe-side margin per glyph:** the grid's bound plus one 1/64 px layout unit. That covers the residual layout rounding (at most 0.033 px, at 12–18 px).

**Binding to the real page** (`image/src/renderer/variableFaceInstance.test.ts`, per V2):
- **Inputs:** every corpus Fraunces string (all protocols' titles and slide captions, plus a glyph sample), at every registered weight and 11 sizes (12–200 px, including the caption's 26.66 px), laid out in Chromium with the page's own `@font-face`.
- **Asserts:**
  - the estimate is **never narrower** than the laid-out width;
  - it is **within 1.5% + 1 px** of it;
  - `font-optical-sizing: auto`, with no variation settings.
- A scan in the N1 binding test fails if the render path ever sets either property.
- **Per string over the corpus** (`q1-face-report.txt`): under-estimates **0**. The widest over-estimate is **1.175%** ("Local Tools, Global Tools, and the Memory That Doesn't Forget"), which is the tightening kerning the table omits.

## Consumer 1: the cover legal plan

- **Weights at their source.** Each run passes its weight from `designs/runWeights.ts`, which the components paint with, and `fitTierFontSize` instances the metrics at every trial size.
- **The ensemble title band, schematic treatment (profrod).** It used to reach beneath the cast slots on tall frames, and the widest-corner metrics had kept titles small enough to hide that. There are now two clear bands:
  - one narrowed beside the slots, one shortened above them;
  - the gap is the collision gate's own dilation plus 1 px, and a slot within that clearance counts;
  - the plan takes whichever band fits the title largest.
- **Painted ≤ placed** (`coverPaintedWithinPlan.test.ts`): every fixture protocol × design × 1:1, 4:5 and 9:16 under profrod. **103 Fraunces lines** are laid out in Chromium at their planned size and weight; the tightest has **0.10 px** to spare, and none is over.
- **Plan and gate agree** (`planGateAgreement.test.ts`): a plan called legal must also pass the collision gate.
  - On main this test finds 2 title collisions (001 and 974, ensemble, 9:16). On this branch it finds none.
  - **Named exceptions** (both on main too, outside the text layout): the **4:5 ensemble cast slots run past the frame edge** (`SUBJECT_EDGE_CLIPPING`) for 973, 974 and 975. The gate refuses these at render.

**Renders:** profrod covers, 5 protocols × 3 designs × Instagram post (4:5) and story (9:16). See `covers-*-INDEX.txt` and `q1-covers-sheet-{1..4}.jpg` (main on the left, branch on the right).

| | Main | Branch |
|---|---|---|
| Legal covers | 13 / 30 | **16 / 30** |
| Newly legal | — | 973, 974 and 001 ensemble 9:16 |
| Newly refused | — | none |
| Changed pixels | — | 11 of the 13 legal on both: titles set at their true width (for example, 974's hero title now takes 2 lines instead of 3) |

**Seen, not Q1 (named):** on the hero 9:16 covers, the issue number sits beneath the pillar ribbon on main and branch alike, and no gate catches it.

## Consumer 2: the caption/CTA overflow gate (V4)

- **Measures the rendered instance:** weight, the unrounded size, tracking and case.
- **Reads everything from source:**
  - caption type and bottom-chrome geometry from `captionChromeStyle.ts`, CTA type from `ctaLockupStyle.ts`, both now painted from by the components;
  - the frame from the format table;
  - the CTA strings through the render's own brand resolution.
  - The old copies were stale: CTA text at 30 px against 17 painted, URL at 19 px against 48.
- **Wired:** `make caption-cta-overflow-check`, step 4d of `verify-ci`, runs every protocol × both production brands. `captionCtaGate.test.ts` proves it goes red on a caption that doesn't fit.
- **First run: 7 reds, all attributed to the gate's box model.** The old box subtracted the row padding and an 8-tick budget from the caption span's own 70% max-width, but the ticks sit beside the span.
  - DOM-measured, every flagged caption lays out on **one line inside its 70% max-width** (widest 680.0 px of 756).
  - The box is now the span's max-width, or the room the padded row leaves beside this deck's tick row, whichever is smaller.
  - All green (`gate-before.txt` → `gate-after.txt`).
  - The gate's estimate is at or above the painted width on every one (for example, 683.9 against 680.0 px).

## Carousel R5 (`q1-r5.json`, run `q1` against `main-aace`)

- **Changes:** the only change is the top chrome's FILE № badge outline, which moves a pixel or two now that `·` has a real advance in its width estimate. All observer checks are identical, except 975's D4 contrast (4.14 → 4.26).
- **Refusals match main:** 001 and 901 refuse, as on main. 974 refuses, as on main at `aace3646`; #212's restoration is not in this branch.
