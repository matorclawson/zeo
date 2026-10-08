# R4 step 3: the engine, planned tails and the K2 camera on the render path (org#730 Amendment 8, K4)

Branch `codex/comic-r4-camera` at `dc77c689`, from main `599f0eff`. `dt verify` exits 0 at that head.

## Method

- **Renders:** `c5-run.sh` renders 001, the 901 seed (001-S1 reply above prompt), 973, 974, 975 and 999, then runs `dt comic-slides-raster-observe` on each receipt.
- **Same observer on both sides:** main is rendered from a scratch worktree at `599f0eff` plus only the observer files from the branch, which are byte-identical to the branch's (`packages/image/src/observe/*`, `camera.ts` / `legibility.ts` for the shared constants, and the `package.json` export entries). Both columns below are therefore measured the same way.
- **Slide numbering:** slides are numbered S1… as authored. The render puts a synthesized cover at delivered index 0, so S*n* is delivered index *n*.

## What the observer measures that is new (K4)

The crop checks come from the **painted character masks against the panel's painted box**, not from the camera's claim. Each tagged character's unclipped isolated paint (alpha ≥ 128, so the 0.15-opacity ground shadow is excluded) is compared with its panel container's box:

| Check | From paint |
|---|---|
| `K2.sideCutPixels` | character pixels beyond the panel's left or right edge |
| `K2.neckCrops` | head box above the panel top, or the bottom edge above the shoulder line (0.5 head heights below the head box) |
| `K2.ankleBandCrops` | bottom edge inside the lowest 10% of the painted head-top-to-feet height |
| `K2.speakerHeadBox` | each speaker's head box height, delivery px (the face floor is 53.36) |
| `K2.speakerHeadVisible` | the share of the head-box rows' paint that reaches the delivered slide, so an occluded face is counted |

Positions come from pixels only. The art's anchors (`anchorsByKey` in the recorded request) supply just the proportion of the figure the paint cannot show, which is where the head box ends inside the painted figure.

The render also records the camera it chose, or why it refused, as `data-dt-camera` (`cameraClaims` in the report). This is reported beside the measurements; no check reads it.

## Observer table (main → branch)

| Deck | D3 inversions | Side cut px | Neck crops | Ankle-band crops | Min speaker head box (px, floor 53.36) | Min speaker head visible | D1 non-character px |
|---|---|---|---|---|---|---|---|
| 973 | 0 → **0** | 0 → 0 | 0 → 0 | 0 → 0 | 96.5 → 96.5 | 1.00 → 1.00 | 0 → 0 |
| 975 | 0 → **0** | 0 → 0 | 0 → 0 | 0 → 0 | 56.4 → 100.0 | 0.99 → 1.00 | 119 → **0** |
| 999 | 0 → **0** | 0 → 0 | 0 → 0 | 0 → 0 | 102.0 → 102.0 | 1.00 → 1.00 | 0 → 0 |

Other deltas:
- **D1 as a whole** rises: 973 0 → 50433, 975 119 → 93409, 999 0 → 0. All of it is character paint the camera crops below the panel edge, which the crop checks rule legal (shoulders in frame, crop above the ankle). Non-character D1 is 0, and 975's 119 px of balloon overflow on main is gone because of the outline font-size fix.
- **D5** (min visible share) drops, 973 0.36 → 0.30 and 975 0.74 → 0.71, for the same reason: cropped legs are paint that is not visible.
- **D2** is unchanged: 973 0.96, 975 0.56, 999 0.13 → 0.14. These are effect-text and CTA overlaps, on main too.

Full per-character rows: `k2-compare.json`. Full reports: `raster-*.{main,branch}.json`.

## Changed slides, with each panel's shot and binding constraint

Eleven slides changed bytes across the three rendered decks.

| Slide | Panel | Camera (render claim) | Painted crop |
|---|---|---|---|
| 973-S1 | P1 | s 2.71, **medium-close**, bound: shoulders | Rod: cut at 0.82 of height (above the ankle), head 159 px |
| 973-S2 | P1 | refused `camera:region` (C3), solver | unframed; differs only in the balloon area (bbox 64,122–1004,768) |
| 973-S4 | P1 | refused `cta-lockup-band`, solver | unframed; differs only in the balloon area (345,457–1068,784) |
| 975-S1 | P1 | refused `effect-text`, solver | differs only in the balloon area (64,166–688,368) |
| 975-S2 | P1 | s 3.00, **medium-close**, bound: max-scale | Rod: 0.82, head 160 px |
| 975-S3 | P1 | s 3.00, **medium-long**, bound: max-scale | Rod: 0.88, head 169 px |
| 975-S3 | P2 | s 2.48, **full**, bound: sides | Mator: feet in frame, head 238 px |
| 975-S4 | P1 | s 3.00, **medium**, bound: max-scale | Rod: 0.86, head 203 px |
| 975-S6 | P1 | s 2.79, **medium-close**, bound: shoulders | Rod: 0.79, head 139 px |
| 975-S7 | P1 | s 3.00, **medium-close**, bound: max-scale | Mator: 0.82, head 163 px |
| 975-S8 | P1 | refused `cta-lockup-band`, solver | differs only in the balloon area (181,345–676,469) |
| 999-S1 | P1 | refused `cta-lockup-band`, solver | differs only in the balloon area (61,514–646,873) |

Slides that did not change: 973-S0 and S3, 975-S0 and S5, 999-S0. 975-S5 is refused with `baked-outside-frame-safe`: the outline outgrows its budget even after three feedback passes, so the solver runs.

Contact sheet: `contact-sheet.jpg` (main left, branch right, labelled per slide).

## The seeds

The decks 001, 901 and 974 refuse on main and on the branch. In each, a panel the camera cannot frame (C3) or that is out of step-3 scope falls to the C1 solver, which finds no legal layout. The table gives each seed's outcome from the render's own bridge (`bridge-outcomes.json`), and for C3 panels the split that frames it (`zz-k2-splits.test.ts`).

| Seed | Outcome | Named split, verified by the bridge |
|---|---|---|
| **974-S2** (two speakers, one exchange) | C3, `camera:region`. At R1 the two balloons need an 890 px region. One line alone still needs the head top at or below 502 px, so s ≥ 1.64. Keeping both characters inside the side edges caps s at 1.58. | **Panel split by speaker, each centred:** Quackster s 3.00 medium-close; Rod s 3.00 medium. Split by speaker at their authored x, Quackster still fails (region), because the camera scales about the panel centre and does not pan. |
| **001-S1-P1** (split-h, two small characters) | C3, `camera:face-floor` | **Own slide per speaker:** s 3.00 medium and s 3.00 medium-long. Within the same split-h cell, one speaker still fails the face floor. |
| **901 seed** (001-S1 reply above prompt) | C3, `camera:face-floor` | same as 001-S1-P1 |
| **001-S3-P1** (feature) | C3, `camera:face-floor` | own slide: still `camera:region`. It also needs the text split: `dt comic-slides-balloon-budget` splits its 10-line line into six ellipsis pieces |
| **001-S3-P2** (feature) | C3, `camera:face-floor` | own slide: `camera:region`. The budget reports Mator's line as `tooWide`, so it needs a re-script |
| **001-S3-P3** (feature) | C3, `camera:face-floor` | **own slide:** s 3.00 medium |
| **001-S1-P2** (shout, then narrator) | not framed: `shout-or-thought` | out of step-3 scope, see below |
| **001-S2** (speech, thought, speech) | not framed: `shout-or-thought` | out of step-3 scope, see below. Separately, Rod's first line is 4 lines at R1; the budget splits it into 2 pieces |

The C3 panel split itself is not built. The splits above are computed by running the bridge on the split panels; nothing is re-authored.

## Named interims and open items

1. **Shout and thought panels are not on the planned-tail path.** Their renderers draw their own tails: the shout's default down-tail, and the thought's fixed trail dots. The bake models only the speech outline, so the camera and plan would be unverified for them. 001-S1-P2 had a camera in the feasibility record (s 2.66); on the render path it keeps the solver until those tails take the plan.
2. **CTA slides keep the solver** (`cta-lockup-band`). The lockup band is laid out by the image entry from its own text, over the panel's bottom. The first branch run framed those panels to the panel edge, and the band covered the speaker's face on 973-S4 and 975-S8, and Mator's torso on 999-S1 (D2 0.13 → 0.64). Framing above the band needs its geometry shared with the panel code, which RULING-337 §3 chose not to do. The observer now counts this case (`K2.speakerHeadVisible`).
3. **Bake feedback.** The organic outline outgrows the engine's outline budget by 27–84 px, against 27.25 px. The bridge narrows the region by the measured overshoot and lays out again, up to three passes. This stands until the outline-parity ruling (N-ii glyph table).
4. **Painted extent for the side edges.** The observer found a 2 px side cut on 975-S3-P2, where the camera was bound by the sides. The camera had cleared the art's tight box, but the render paints a sticker outline and a ≤ 1° tilt around it (5.5–7.4 px measured, `zz-paint-margin.test.ts`), and may mirror the art about the sprite centre. The camera now clears the tight box made symmetric about that centre and grown by 8 px. The side cut is 0 after the fix.
5. **The 3× scale cap binds four of the eight framed panels.** On those panels the tightest shot is set by art resolution, not by the camera rules.
6. **Tail tips follow the paper:** at a common height below the lowest balloon, and at least in the region's lowest third. The region is sized at R1 (57 px) while the panel sets 45 px type, so at s = 3 the tips stop well above the head (about 165 px on 975-S3-P1). This is visible on the contact sheet.
7. **The outline font-size fix** (`8348cf8a`, from the held parity branch) is included. The speech balloon's organic outline is now sized at its own type size, not the 18 px default, on every path. The changed slides that are not camera-framed differ only inside their balloon areas (pixel-diff bounding boxes above, threshold 24), which is consistent with that fix. Two solver speech slides, 973-S3 and 975-S5, are byte-identical to main; I have not traced why. The border-box contract and the glyph recalibration stay held on N-ii.

## Files

- `k2-compare.mjs`, `k2-compare.json`: the tables above.
- `bridge-outcomes.json`, `zz-k2-bridge.test.ts`: the bridge on every authored panel.
- `zz-k2-splits.test.ts`: the named splits.
- `zz-paint-margin.test.ts`: the paint margin.
- `k2-sheet.py`, `contact-sheet.jpg`: the contact sheet.
- `c5-run.sh`: the render and observe harness.
- `raster-*.main.json`, `raster-*.branch.json`: the observer reports. Run IDs are in each report's `runId`.
