# Canonical ProfRod paper parts

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Revision:** 2 — clarified private-release access · **Doctrine:** CLAUDE.md Rev 17

Executes articulated-production SOW74 and SOW75 after the operator rejected the previous fitting benchmark. The original face, lettering, clothing paint and proportions are retained in nine separately movable pieces. Shoulders, wrists, neck, waist and hips share a parent transform graph. The same graph drives smooth timing and whole-pose sampling at six steps per second.

Current entry points are `build-v12.mjs`, `player-v12.mjs`, `export-v3.mjs` and `verify-v3.mjs`. Earlier numbered files and media builds are retained experiment history. They contain known defects or narrower checks and are not the current recipe.

## Inputs and reproduction

The canonical PNG is pinned to SHA256 `319525b6559db28ec8b55bacc1b1b2ae05e6368b59d5fb5c6b70cb450d202070`. A different source is refused before output creation. Output directories and reports must be new; an existing build is refused without changing it.

Run with Node 24 and the existing product checkout's Sharp and Playwright dependencies. The checked product state is `rodriveracom/ducktyper@fbc2086f55cc7efe76b067ad34861c4a75099f07`. The exporter uses the existing `/opt/homebrew/bin/ffmpeg`; verification also uses `ffprobe`. No dependency installation is needed. The verification report records the actual runtime versions and external input hashes.

```sh
node tools/stream-instruments/canonical-parts-v1/build-v12.mjs PRODUCT_CHECKOUT CANONICAL_PNG NEW_BUILD_DIRECTORY
node tools/stream-instruments/canonical-parts-v1/export-v3.mjs PRODUCT_CHECKOUT BUILD_DIRECTORY NEW_DELIVERY_DIRECTORY
node tools/stream-instruments/canonical-parts-v1/verify-v3.mjs PRODUCT_CHECKOUT BUILD_DIRECTORY DELIVERY_DIRECTORY NEW_REPORT_JSON
```

The current media root on matormini is `/Users/rodbot/Documents/SA_Media/rigging/profrod-canonical-parts-20260910-v1`, using `build-v12` and `candidate-v3`. `index.html` is self-contained for playback and opens from disk. Relative downloads resolve within the complete delivery folder. The three MP4s are eight seconds at 24 fps: two 1024-square source clips and a 1536-by-576 comparison. `parts/` contains nine PNGs and nine SVGs; `kit.json` retains pivots, parents, layer order, visible source clips, concealed SVG surfaces and texture provenance.

## Construction and boundaries

The original file remains byte-identical. A derived paint image removes the old connected exterior cream/purple fringe while retaining enclosed eye whites and lettering. Ownership is authored in original 1024-square coordinates. Complete concealed surfaces are separately declared SVG shapes; they are not inferred unseen anatomy. Textures are baked before rotation, avoiding per-scanline clipping cracks. Paper backings render behind the assembly's painted layers so concealed joints do not gain white stripes; each exported standalone part also includes its own backing.

The kit supports the declared front-view pose envelope. It is not a recovered 3D rig or evidence of unseen views. Whole sleeves rotate at shoulders, hands rotate at wrists, and head/neck, torso and legs move through the same parent graph. No whole reference image sits behind the moving parts. Blinks are explicit eye overlays and do not change the neutral face.

Two diagnoses matter when extending this code. A simple red threshold classified shaded neck skin as cloth; the hue ratio and local median corrected that. Sharp's morphology operators use a foreground polarity that requires `erode` to expand a white alpha mask; verification checks a known 5-by-5 fixture instead of trusting the method name.

## Evidence and limits

Verification compares the full canonical matte and silhouette, plus independently specified face, lettering and trouser paint rectangles. The retained-paint mask is derived, so its zero-error result is supplemented by those independent regions and a minimum source coverage check. Removing the embedded whole images leaves playback unchanged; removing the head actually removes its visible output. The verifier samples actual overlapping opaque pixels at every connection over 386 poses, checks bounds and fixed cuff order, distinguishes smooth from stepped timing, compares browser and native rasters during holds and transitions, and fully decodes every video.

The initial verifier produced two false reds: its trouser rectangle crossed the intentionally changed backing between the legs, and its browser screenshot was 1022 by 1023 instead of 1024 square. Version 2 splits the trouser paint regions and fixes screenshot coordinates. Version 3 additionally checks transitions, full video decoding, mask polarity, source refusal and repeat-run preservation. Prior reports remain available; no failure is silently overwritten.

The private repository owns build and proof machinery under org RULING-049. The delivery contains artwork, manifests and the reusable runtime player. The GitHub release is in the private DuckTyper repository; reviewers without repository access should receive the complete ZIP directly. Instrument success is construction and behavioral evidence. The operator's visual verdict remains separate.
