# Quackster emoji heads, batch 1: face-only, rest tilt (org#730, operator 2026-09-27)

Quackster is she/her. These are 8 candidate heads on her rest tilt (`torso-5-open`, 0°, eyes open): 🙂 😊 😉 😐 😏 😕 😞 😮.

**Qualification: UNKNOWN until the operator reviews.** Nothing here is approved.

## Method

It is the same method as Prof Rod's approved heads (`profrod-expression-heads-20260926-v1`, `profrod-emoji-heads-20260926-b1`).

- **Approved head, verbatim.** Her approved rest head is `asset-torso-5-open`, digest `sha256:edab1849…`, from release quackster-expression-2026-09-11-v1.
  - It is the approved scene's asset and `content/rigging/heads/quackster/torso-5-open.native.json` (slot `asset-torso-head`, origin/main 4f01657f). Both digests are checked.
  - It draws the tilt-5 master `asset-tilt-5`, clipped to her torso, plus her eye overlays (pupils and lashes).
- **One group is appended.** Each head adds a single group to the approved tree: the generated face features, shown only through a mask. `tools/verify.mjs` checks that the tree is otherwise the approved tree, byte for byte.
- **Face region: white face, bill and eyes.** It is built from the tilt-5 drawing's own paths:
  - her white face (path 564), cut below the chin at y 690 so the neck and collar stay approved;
  - her bill (778 upper, 852 lower), plus the bill's outline where it borders the face, so that bill and face are one region;
  - all inset 12 units from the hood, the collar and the bill's outer outline.
  - The face's inset stops under the bill, and the bill's inset stops inside the face.
  - Her hood, pompom, robe, collar and outer outline stay the approved pixels. `source/quackster-face-mask-preview.png` shows the region.
- **Registration.** The fit matches scale and translation on the black outline and the hood blue-grey, outside the face region grown by 20 units. The residual drops from 3.7–4.0% to 1.3–1.7%, at s = 0.4930–0.4934.
- **Palette.** Fills are snapped to the tilt-5 drawing's fills, gradient stops and overlay fills (tolerance 30: her bill highlights came back 20–27 off).
  - Bill oranges that the generator darkened (about 50 off) are force-snapped to her approved lower-bill orange (254,155,4). This affects 😏 😞 😮.
  - The dark red inside 😮's mouth, (65,5,10), has no approved counterpart and is kept, as Prof Rod's open-mouth red was.

## Measured

All renders use the engine's native-vector player on the approved scene `quackster-v4/smooth-scene.json` (sha 24cfda78…), frame 0 (rest), with its cardboard material. The host is macOS with headless Chromium, rasterising the SVG as an `<img>` data URL as the comic does. A second render path is the comic's composition: `composeRigFigure(loadRigPoseBody('quackster','rest'), head)`.

| Check | Result |
|---|---|
| Pixels changed per head | 2,465–3,945 |
| Pixels changed outside the face region | 0, in both render paths, for every head |
| Holes | 0 |
| Control (magenta paint through the mask) | 0 px outside the region |

The per-head figures are in `report.json`, and the figures themselves are in `figures/`.

## Generation and billing

The generator is `runExpressionSet.ts`, run from a fresh read-only worktree of origin/main 4f01657f.

- **Source:** `source/quackster-head-source.svg`, her approved rest drawing (tilt-5 master and eye overlays) cropped to the head. It is genuine vector.

| Run (`SA_Media/tmp/expression-set/`) | What | Kept |
|---|---|---|
| `20260927192321` | 10 faces | 🙂 😊 😉 😕 |
| `20260927192626` | 5 redos with an eye lock (solid black ovals: no highlights, whites or grey lid shading) and a bill-outline lock | 😐 😏 😞 😮 |

**Quackster:** 15 Nano Banana calls and 8 Recraft images.

**Both characters, total:** 39 Nano Banana calls and 17 Recraft images, within the 40 + 40 budget. Each Recraft image is one remove-background call plus one vectorize call. The ledger is `tools/billing.json`.

Rejected rasters were set aside before vectorizing, in each run's `rejected-raster/`.

## Rejected (7 rasters)

| Emoji | Why |
|---|---|
| 😐, 😮 | Eyes restyled with white highlights. |
| 😏 | Grey crescent lid shapes added. |
| 😞 | Grey eye-shadow shapes added. |
| 🙄 | Eyes redesigned as big outlined eyeballs. |
| 😆 ×2 | The lower bill dropped below its approved outline, so the face mask would cut the laughing mouth. |

## Skipped for Quackster

| Emoji | Why |
|---|---|
| 🙄 | Her eyes are solid black ovals with no whites, so an eye-roll means redesigning them. |
| 😆 😀 😃 😄 😁 | An open-mouthed laugh needs the lower bill to drop, which is outside her approved bill outline. A face-only head can't do it; it needs a bill-open drawing. |
| 😬 | A duck has no teeth to clench. |
| 😳 | A blush needs a colour she doesn't have. |
| 🤨 😟 | These need brows. She has none; her lashes carry the eyes, and the prompts say "no eyebrows". |

## Other tilts and eye states

These are not built in this batch. Her other 10 tilts are the same drawing under the approved head warp: rigid above y 380, smoothstep to zero at y 480, about (600, 443), with curves subdivided before mapping (`head-warp-v1.mts`).

- The face region spans master y 252–690, which is scene units 154–422. It is mostly in the rigid zone, but the bill bottom and chin fall in the blend zone.
- So a tilt-*i* emoji head is this head's appended face group, with its paths (face features and mask paths alike) mapped through the same warp at angle *i*. It references `asset-tilt-<i>` exactly as `torso-<i>-open` does.
- It can't be made with an affine alone. Each tilted head needs the same checks: 0 px outside the face, and holes.

Blink or half-lid states for an emoji face would also be new drawings, one per expression. Her approved `half` and `closed` overlays belong to the neutral face.

## Legibility (face floor: head box 22 px)

The head box is the pose anchor (`rest.anchors.json` `head`: hood top to chin).

- **Sheets:** `legibility-22px.png`, `legibility-pairs-22-33-44.png`, and `legibility-pairs.json`.
- **Nearest pairs**, counted as pixels differing by more than 40 grey levels at 22 px:

| Pair | Pixels over 40 |
|---|---|
| canonical / 🙂 | 0 |
| canonical / 😐 | 1 |
| 🙂 / 😐 | 1 |
| 🙂 / 😕 | 6 |
| 😕 / 😞 | 6 |

Her canonical face already smiles faintly. At the floor, 🙂, 😐 and the canonical read the same, so they are likely aliases. **The operator decides at display size.**

## Files

- **Sheets:**
  - `batch-sheet.png`: final, cardboard;
  - `legibility-22px.png`;
  - `legibility-pairs-22-33-44.png`.
- **Heads:** `heads/head-<id>.native.json`, in repo shape (`{id: asset-torso-head, sourceAssetId: asset-torso-5-open, sourceDigest, digest, tree}`).
  - `heads/index.json` holds each file's sha256, digest and emoji, plus `requires` (the tilt-5 master def sha, as `torso-5-open`), `tiltDeg` 0 and `status: candidate`.
- **Report:** `report.json`.
- **Rebuild:** run these from this directory:
  - `node tools/prep.mjs ./quackster.mjs $PWD/source`
  - `node tools/batch.mjs ./quackster.mjs $PWD/tools/batch1.json $PWD "<title>"`
  - `node tools/legibility.mjs ./quackster.mjs $PWD`
  - `node tools/verify.mjs ./quackster.mjs $PWD`
