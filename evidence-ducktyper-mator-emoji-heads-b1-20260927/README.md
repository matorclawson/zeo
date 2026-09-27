# Mator emoji heads, batch 1: face-only (org#730, operator 2026-09-27)

These are 10 candidate heads: 🙂 😊 😉 😆 😐 🙄 😕 😞 😮 😬.

😆 (reworked) and 😬 (new) are procedural 1950s mechanisms; see the **Advice 31** section at the end.

**Qualification: UNKNOWN until the operator reviews.** Nothing here is approved.

## Method

It is the same method as Prof Rod's approved heads (`profrod-expression-heads-20260926-v1`, `profrod-emoji-heads-20260926-b1`).

- **Approved head, verbatim.** His head slot is his torso piece `asset-torso`, digest `sha256:0e7339eb…`. It is the approved scene's asset and `content/rigging/heads/mator/canonical.native.json` (origin/main 4f01657f). Both digests are checked. The piece is a clip of `asset-master`, release mator-wrist-join-2026-09-11-v1.
- **One group is appended.** Each head adds a single group to the approved tree: the generated face features, shown only through a mask. `tools/verify.mjs` checks that the tree is otherwise the approved tree, byte for byte.
- **Face region: inside his face ring.** It is built from the master drawing's own paths (indices into `asset-master`'s paths):
  - it starts as the cream head sphere (path 98), inset 12 units;
  - it excludes the glass dome and its rim (132, 126) and everything above the rim's ends (y < 226);
  - it excludes the ear pods and their sockets (127–130, 459–463), each also inset 12 units.
  - The dome, ring, pods, outline and body stay the approved pixels. `source/mator-face-mask-preview.png` shows the region.
- **Registration.** The fit matches scale and translation on what stays verbatim: dark outline, ring orange, dome and pod teal, outside the face region grown by 20 units. Every result registers at s = 0.5000, the transport's own geometry, with a residual of about 5%.
- **Palette.** Every generated fill is snapped to the master's fills and gradient stops (tolerance 20). No colour was left unsnapped. Recraft gradients are flattened to their mean colour, then snapped.

## Measured

All renders use the engine's native-vector player on the approved scene `mator-v3/smooth-scene.json` (sha 4446466b…), frame 0 (rest), with its cardboard material. The host is macOS with headless Chromium. A second render path is the comic's own composition: `composeRigFigure(loadRigPoseBody('mator','rest'), head)`.

| Check | Result |
|---|---|
| Pixels changed per head | 599–6,545 |
| Pixels changed outside the face region | 0, in both render paths, for every head |
| Holes (face pixels the drawing leaves uncovered) | 0 |
| Proportions | Unchanged, because the head is verbatim outside the face |

The per-head figures are in `report.json`, and the figures themselves are in `figures/`.

The face region is found by painting it magenta through the same mask. As a control, doing that also changes 0 px outside the region.

**Rasterisation matters for the 0-px check.** The measurement rasterises the SVG as an `<img>` data URL, as the comic does (`renderFigure.ts`).

- Chromium's inline-DOM SVG painting is not local. Adding even an invisible 1×1 rect to the torso asset moves antialiasing on edges across the figure: 45 px, and up to 15k px for a filled rect.
- The `<img>` path and librsvg both change only the drawn pixels. `tools/raster-locality-probe.mjs` shows this.

## Generation and billing

The generator is `runExpressionSet.ts`, run from a fresh read-only worktree of origin/main 4f01657f (`ducktyper-worktrees/emoji-b1-main-4f01657f`).

- **Source:** `source/mator-head-source.svg`, the master's own paths cropped to the head. It is genuine vector.
- **Rejected rasters** were moved to each run's `rejected-raster/` before vectorizing, so they cost no Recraft calls.

| Run (`SA_Media/tmp/expression-set/`) | What | Kept |
|---|---|---|
| `20260927191534` | 10 faces | 🙂 😆 😐 🙄 |
| `20260927191856` | 6 redos with a face-plate lock | 😊 |
| `20260927192718` | 5 redos (plain face, no lip or under-eye lines) | 😉 😕 |
| `20260927192859` | 3 redos, fully reworded | 😞 😮 |

**Mator:** 24 Nano Banana calls and 9 Recraft images.

**Both characters, total:** 39 Nano Banana calls and 17 Recraft images, within the 40 + 40 budget. Each Recraft image is one remove-background call plus one vectorize call (34 HTTP calls in all). The ledger is `tools/billing.json`.

Prompts are in `tools/batch1*-prompts.json`, and each head's own prompt is in `report.json`.

## Rejected (15 rasters)

- **Face plate removed:** 😉, and 😬 the first time.
- **Lip, chin or under-eye lines** (the robot analogue of Prof Rod's wrinkles): 😞 ×3, 😮 ×2, 😬 ×3, 😕 ×2, 😉 ×1.
- **Added eyebrows:** 😞.
- **Star on the dome:** 😬.
- **Eye band recoloured and lids removed:** 😬 (the third try).
- **Lower-half lids that read as a squint, not smiling eyes:** 😊.

Per-raster reasons are in `report.json` (`generation.rejected`).

## Skipped for Mator

| Emoji | Why |
|---|---|
| 😬 | Failed 3 generated tries (under-eye and lip lines, redrawn eye band). Now built procedurally instead (see the end). |
| 😳 | A robot blush has no approved colour, and the wide eyes alias with 😮. |
| 😀 😃 😄 😁 | These four open-grin variants differ only by eye shape and teeth. On a lens face they would alias with 😆 / 😬. They are left for batch 2. |
| 😏 🤨 | These need a brow or a one-sided look. He has no brows, and the lids could carry it in batch 2. |
| 😟 | Aliases 😞 / 😕 with his lid vocabulary. |

**Winking works:** his teal lid shutters over one lens.

**Note on 😊:** it closes the lenses under the teal lids, drawn as `^ ^`. This reads well, but the yellow lenses are hidden. That is for the operator to judge. (Batch 1's `> <` 😆 is superseded; see the end.)

## Legibility (face floor: head box 22 px)

The head box is the pose anchor (`rest.anchors.json` `head`: dome top to the face ring's bottom).

- **Sheets:** `legibility-22px.png`, `legibility-pairs-22-33-44.png`, and `legibility-pairs.json`.
- **Nearest pairs**, counted as pixels differing by more than 40 grey levels at 22 px:

| Pair | Pixels over 40 |
|---|---|
| canonical / 🙂 | 4 |
| 😐 / 😞 | 6 |
| 🙂 / 😉 | 7 |
| 🙂 / 😐 | 8 |
| 😊 / 😐 | 8 |

Mator's face features are small inside his ring, so at the floor several pairs are near-aliases. **No alias is applied: the operator decides at display size.**

## Files

- **Sheets:**
  - `batch-sheet.png`: final, cardboard;
  - `legibility-22px.png`;
  - `legibility-pairs-22-33-44.png`.
- **Heads:** `heads/head-<id>.native.json`, in repo shape (`{id: asset-torso, sourceDigest, digest, tree}`). `heads/index.json` holds each file's sha256, digest, emoji, and `status: candidate`, ready for `scripts/import-rig-head-assets.ts` later.
- **Report:** `report.json` (fit, palette, pixel counts, digests, verify, generation, rejections).
- **Rebuild:** run these from this directory:
  - `node tools/prep.mjs ./mator.mjs $PWD/source`
  - `node tools/batch.mjs ./mator.mjs $PWD/tools/batch1.json $PWD "<title>"`
  - `node tools/legibility.mjs ./mator.mjs $PWD`
  - `node tools/verify.mjs ./mator.mjs $PWD`
  - `tools/selftest.mjs` checks the fit and mask on the approved drawing itself, with no billed call.

## Advice 31 and the 1950s-mechanism direction (2026-09-27): procedural 😆 and 😬

Mator comes from an atomic-optimistic 1950s alternative future. The engineer who built him would have made expressions out of mechanisms, not human features: no brows, no lips.

His expressions here are his parts moving. They are drawn **procedurally** in code (`tools/mator.mjs` `proc`), with **no generation**. They use his palette and his line weight (his lens ring, ~8 units).

### The mechanisms

- **Shutters (😆):** hinged shutter halves snap nearly shut over each lens, one upper and one lower.
  - Upper blade: teal (92,216,212). Lower blade: deep teal (66,197,199).
  - The halves meet along an up-bowed slit that shows a sliver of the lit yellow lens, with ink edges. The bow reads as a laugh.
  - This follows batch 1's rule: teal lids slide over the yellow lenses, and closed means full teal.
- **Iris diaphragm (😬):** the lens's iris is stopped down to a small pupil, which reads as tension.
- **Speaker grille (his face plate):**
  - *Grin* (😆): the grille opens into a wide D-shaped grin, with cream slats over dark-teal speaker cloth.
  - *Clench* (😬): the grille is a flat bar, with cream slats split by ink bars (a clenched pattern).

### Where they are drawn

- **Masks:** his batch 1 face region (`closed`), and `plate`, which is `closed` below y 445 (his eye band stays approved there).
- **Measured:** 0 px changed outside the face region in both render paths, and 0 px outline change.
- **Replaced:** batch 1's 😆 (the `> <` glyphs) is superseded and kept as `heads/superseded-head-u1f606-grinning-squinting.native.json`.
- **Sheets:** `before-after.png` shows before and after, and `batch-sheet.png` has the full set.

### What the other mechanisms could carry (batch 2 ideas, not built)

- A magic-eye tuning indicator as a pupil.
- An oscilloscope trace as the mouth line.

Batch 1's generated faces (lids and simple mouth lines) already fit the shutter-and-plate reading.

**Billing:** Mator used no extra calls. The ledger for both characters is in `tools/billing.json`: 45 Nano Banana calls and 19 Recraft images, against the extended 52 + 52.

**Rebuild:**
- `node tools/layers.mjs ./mator.mjs $PWD/tools/procedural-spec.json $PWD`
- then `sheets.mjs`, `legibility.mjs` and `verify.mjs`.

The pre-rework report is `tools/report-batch1-before-advice31.json`.

**Qualification: UNKNOWN until the operator reviews.**
