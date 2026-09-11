# ProfRod open-pose rig

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Doctrine:** CLAUDE.md Rev17 · **Revision:** 3 — sleeve caps paint in front of the torso; matched motion review and preservation checks added.

The operator accepted SOW77's frontal open-pose reference for this trial. This kit uses nine articulated slots and thirteen painted drawings: five shared body parts, plus relaxed and presenting variants of both sleeves and hands. The presenting sleeves are complete bent drawings; an elbow is not simulated by distorting a straight sleeve. Hands and cuffs retain a fixed paint order.

Current entry points are `build-v3.mjs`, `player-v3.mjs`, `export-v3.mjs`, and `verify-v2.mjs`. Previous numbered artifacts remain as development evidence. The builder's two fixed pose stills use the unchanged fixed-pose definitions in player-v2; export-v3 uses player-v3's wider shoulder and wrist motion for the actual clips and browser. Delivered candidate-v2 was rendered by export-v2; export-v3 has identical rendering and replaces its machine-specific previous-video path with an explicit argument.

Run with Node24 and the existing DuckTyper dependency checkout, which supplies Sharp and Playwright. No packages are installed by these scripts. Every build/export output must be a fresh directory. All three input image hashes are pinned. This is a ProfRod-specific authored rig, not a general automatic character segmentation system.

```sh
node build-v3.mjs PRODUCT_CHECKOUT INPUT_DIRECTORY NEW_BUILD_DIRECTORY
node export-v3.mjs PRODUCT_CHECKOUT BUILD_DIRECTORY NEW_DELIVERY_DIRECTORY PREVIOUS_CUTOUT_MP4
node verify-v2.mjs PRODUCT_CHECKOUT INPUT_DIRECTORY BUILD_DIRECTORY DELIVERY_DIRECTORY NEW_REPORT_JSON
```

The verifier creates `refusal-fixture-v2` inside its input directory and diagnostic frames inside delivery. For a repeat verification, use a copied input/delivery directory or a new numbered verifier artifact. It refuses collisions rather than overwriting earlier evidence.

Inputs: `reference.png`, `parts-source-v2.png`, `presentation-source-v1.png`. The source master is1254square, SHA256 `dbdbf5bded643abfc58561d178b3fba60b737a4d5f5092995704a65c4d7820cc`. Generated sources and prompts live in `/Users/rodbot/Documents/SA_Media/rigging/profrod-open-pose-rig-20260910-v1`. Read SOW78 for the charter and the next resting SOW for the delivered candidate and test result.

The builder removes exterior-connected light matte, then retains the largest contiguous painted component in each declared slot. This explicitly assumes one connected piece per slot. Interior eye whites, skin and lettering remain. Source rectangles and similarity transforms are stored in `kit.json`; the head retains original RGB in an independently checked facial region. The torso and arm drawings are newly authored. Lower-body textures move14 source pixels upward to conceal the old sweater hem beneath the new torso.

Relaxed shoulder geometry is fitted between shoulder and cuff anchors and opens less than the construction pose. The hands counter-rotate so their finger axes stay vertical. The presentation family changes at2seconds and returns at5.75seconds. It adds shoulder excursions up to12degrees and independent wrist excursions up to8degrees. Paper geometry advances at8steps per second; the comparison interpolates the same small motions. Drawing replacements remain discrete in both styles. These are project-authored timings, not a claim about Paper Mario's universal frame rate.

Verification covers immutable sources, real drawing substitutions, independent face pixels, parent transforms, painted contact over386 sampled poses, bounds, hand orientation, fixed cuff order, overwrite/source refusal, full video decoding, actual offline browser controls and20 browser/native comparisons. A decoded contact sheet includes pose switches, blinks and the operator's2.85/4.60/6.19-second cases. Contact and raster parity are necessary technical evidence; they do not certify the visual success of moving contours or proportions.

Delivery packaging adds original generated sources and prompts, the reusable player/kit/PNGs, three new MP4s and the previous rejected cutout movie for comparison. The consumer hub retains all older downloads. Visual approval of the new rig is a separate operator verdict.

Shoulder correction, SOW80: the operator approved the overall rig but identified sleeves behind the torso as the remaining weak join. The new revision changes only paint order. It pins the exact SOW79 kit SHA256 and keeps every image byte, pivot, parent and motion unchanged. Sleeve caps cover the torso shoulder contour; hands still paint behind cuffs. A visible rounded paper seam is intentional and remains subject to operator review.

```sh
node revise-shoulders-v1.mjs PRODUCT_CHECKOUT PREVIOUS_DELIVERY NEW_BUILD
node export-v4.mjs PRODUCT_CHECKOUT NEW_BUILD NEW_DELIVERY PREVIOUS_PAPER_MP4
node compare-shoulders-v1.mjs PRODUCT_CHECKOUT PREVIOUS_DELIVERY NEW_BUILD NEW_DELIVERY NEW_SHOULDER_REPORT
node verify-v3.mjs PRODUCT_CHECKOUT INPUT_DIRECTORY NEW_BUILD NEW_DELIVERY NEW_REPORT
```

Run the comparison after export: it creates the close-up movie referenced by the review page, alongside a labeled before/after sheet. It verifies the pinned baseline, exact non-order metadata, all386 unchanged transforms, unchanged rendered pixels outside the upper-body region, actual sleeve-over-torso occlusion in20 shoulder samples, revision refusal cases and complete comparison-video decoding. The legacy general verifier still checks the original builder's refusal cases; the comparison verifier checks the new revision's own refusals. Verifier-v3 uses a fresh refusal-fixture-v3; repeated runs require copied input and delivery paths. Packaging then supplies profrod-shoulder-joins-v1.zip; verify-delivery-v2 checks its actual browser download and six links from the stable consumer hub. Sources, prompts and the previous kit accompany the archive.
