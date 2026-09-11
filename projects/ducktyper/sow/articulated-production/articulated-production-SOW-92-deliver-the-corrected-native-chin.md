---
sow: articulated-production
n: 92
schema_rev: 17
project: ducktyper
status: HANDOVER
lifecycle: HANDOVER
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
done_when: Corrected native chin artwork and actual production comparisons are delivered with preservation evidence
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/org-zeroemployeeorg
requested_by: operator reports screen-right chin fringe at 2.88 seconds in native SVG review
---

# SOW-92: Deliver the corrected native chin contour

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HANDOVER

## Delivered correction

The operator accepts the native direction and points to black fringe on the screen-right chin near the D at2.88seconds. Source and native head inspection confirms the traced lower contour contains small projections and a plateau. The final correction changes one exact command sequence in the first black path of head.svg. Other30 head paths,25 other asset files, all frame commands, and motion are identical. Independent JSON/file comparison is recorded in geometry-preservation-v1.json. No provider call or product code change occurred.

The correction and instruments are committed at org@07155c54c757362a401f01105f89bf758550d7b0. The successful path is tools/stream-instruments/profrod-native-svg-v1/refine-chin-v3.mts, verify-chin-v4.mts, package-chin-review-v3.mts and verify-chin-review-v1.mts. Product renderer remains ducktyper@9d9b7a00f9547b90f6db6347231b7a5e646455d7 on principal/profrod-native-svg-20260910, clean and identical to its pushed head. Existing draft product PR153 owns that renderer; this follow-up supplies new media assets rather than another product-code change.

## Diagnosis corrections and limits

SOW91's first location hypothesis was too narrow: the source fringe extends left of the old x718 concealment boundary. Candidate-v1 left the reported projection. Candidate-v2's wider clipping curve removed it, but whole-head clipping introduced compositing differences. Those attempts remain on disk and are not delivered. Candidate-v3 edits the actual outer path instead, removing the short projection/plateau sequence and replacing it with a cubic curve joined to the existing contour.

The strict local pixel equality hypothesis also failed and is NOT silently promoted to PASS. Across384 states,1386 pixel occurrences outside the small local crop differ by at most16 byte levels; they lie elsewhere within the moving head, on antialiased chin edges. All pixels outside the moving head remain byte-identical. A neutral full-rectangle clip did not establish an exact A/A match and was discarded, not used to excuse the failure. verify-chin-v4 reports localExactPixelPass=false, outsideHeadChangedPixels=0 and the maximum difference explicitly. The original stricter report remains included. This is a bounded geometry correction with disclosed rasterization differences, not a claim of exact outside-chin pixel preservation.

The geometric scope has independent proof: the unchanged first-path prefix/suffix plus the exact old/new segment, all other head paths, other assets and frame command trees match. Four source fringe probes had original alpha255,255,109,2 and now have alpha0. Partially transparent fringe matters; the first probe instrument incorrectly required all original fringe pixels to be opaque. The new drawing's final perceptual verdict remains with the operator.

## Production and checks

Actual dt rigging-surface renders used candidate-v3/paper-scene.json and smooth-scene.json. Outputs are hud-paper-v2, hud-smooth-v2 and comic-frame69-v2 under /Users/rodbot/Documents/SA_Media/rigging/profrod-native-chin-20260910-v1. Both video streams contain192frames at24fps; silent AAC container padding remains the known SOW90 behavior. Comic frame69 corresponds to2.875seconds, displayed as2.88seconds.

The delivered review passes53 checks: complete decode of revised and previous videos, silent native audio, browser rendering and20 decoded HUD frame comparisons against the actual native sampler, comic69,240px layout, local download links and no image elements in native output. Review report is chin-review-verification-v1.json. Motion/geometry preservation evidence is chin-verification-v4.json, chin-edit-v3.json and geometry-preservation-v1.json. The native source path is visibly smoother in the sampled neck comparison, but automated qualification stays UNKNOWN.

Full org make verify passed with the configured zeocore Python environment at /tmp/profrod-chin-org-verify-v1.log. The SOW filing gate runs before commit. Product code is unchanged from SOW90's full make verify and enabled pre-push gates; rerunning those code gates adds no new evidence for this media-only edit. Actual new production renders and asset verification were run instead.

## Review and durable delivery

Open /Users/rodbot/Documents/SA_Media/rigging/profrod-native-chin-20260910-v1/review-v1/index.html. It starts in the neck close-up at frame69 and synchronizes previous/refined native art. Both timing variants, full/mobile/shoulder/waist views, all SVG parts and individual movie downloads remain available. The stable consumer-review-v1.html now leads with this revision and retains earlier reviews; its previous version is consumer-review-before-native-chin-v1.html. All hub links resolve.

The package is profrod-native-chin-v1.zip:58members,16033877bytes, SHA256876f4775254ea086d3d22635c60cf44f414fd91771adca376cc34bb07dd98448. Its payload hashes and ZIP CRCs were verified. A fresh download from the release into /tmp/profrod-native-chin-release-check-v1 has the identical SHA256. Private prerelease: https://github.com/rodriveracom/ducktyper/releases/tag/profrod-native-chin-2026-09-10-v1. It supplies the ZIP and separate revised videos, previous paper movie and comic frame. The complete ZIP also contains the previous smooth movie.

The previous native ZIP remains the comparison reference with SHA256a326dc051a5dee5022c7dd08d0afc25c1a50e05c455fa6833758a7cc5c2143df. No main merge or canonical replacement occurs. Own-branch reporting and proof durability follows RULING-007. All decisions and findings this session are filed in the SOW chain: yes.
