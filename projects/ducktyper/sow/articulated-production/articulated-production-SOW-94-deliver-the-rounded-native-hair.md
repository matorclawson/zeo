---
sow: articulated-production
n: 94
schema_rev: 17
project: ducktyper
status: HANDOVER
lifecycle: HANDOVER
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
done_when: Rounded native lower-left hair artwork and actual production comparison delivered with geometry and motion evidence
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/org-zeroemployeeorg
requested_by: operator reports lower-left hair cutoff and pointed source fringe at 5.75 seconds
---

# SOW-94: Deliver the rounded native hair contour

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HANDOVER

## Delivered correction

SOW93 is implemented at org@ad7686e4. At frame138 the previous native head had a black horizontal ledge, a small spike and an abrupt cut beside the neck on the screen-left side. The final candidate changes bounded command sequences in three SVG paths: the black outline and its two adjoining brown fills. The last curl is rounded and the source outline extends behind the existing neck concealment boundary, keeping that attachment covered. The preceding right-chin correction remains exact. Other28 head paths,25 other parts and all384 frame commands are unchanged. No provider call, dependency, renderer change or main merge occurred.

The final script is tools/stream-instruments/profrod-native-svg-v1/refine-hair-v3.mts. Candidate-v1 rounded the curl but exposed a small tan corner at the top of the neck; candidate-v2 restored coverage but left a short black notch. Candidate-v3 preserves hidden source coverage through that junction while ending the exposed curl smoothly. Earlier candidates and renders remain on disk; only candidate-v3 is delivered. Existing source head clipping and motion commands are unchanged.

## Evidence and limits

Independent verify-hair-geometry-v1.py passes171 checks: exact unchanged parts and frame commands, source XML and compiled scene path equality, exact retained right-chin segment and reverse-edit equality for the entire head tree. Both complete192-frame motions pass the outside-head pixel guard,384states total. The three predefined opaque source ledge samples change from alpha255 to0.

LocalExactPixelPass remains false and is not relabeled PASS:23068 changed pixel occurrences fall outside the small local rectangle but within the moving head, with maximum byte difference23. The bounded edits to three filled paths alter antialias values elsewhere on those paths. Outside-head changed pixels are0. The final report is hair-verification-v2.json; v2 corrects v1's overly narrow proof heading and inherited partial-alpha probe description without changing the measured result. These three probes sample opaque ledge pixels, not partially transparent fringe. Geometry locality is proven separately; drawing acceptance remains with operator eyes.

Actual production uses unchanged ducktyper@9d9b7a00f9547b90f6db6347231b7a5e646455d7, native HUD paper/smooth and comic138. Both movies contain192 video frames at24fps and8seconds; the existing silent AAC padding extends only the container to8.042667seconds. verify-hair-review-v1.mts passes53 checks, including full decode, silent audio,20 browser and20 decoded video comparisons, comic138, offline startup at5.75seconds,240px layout, no overflow and native output containing no image elements. High-resolution crops at138 and191 and the browser side-by-side were inspected. The final delivered drawing still awaits the operator's perceptual verdict.

The HTML link check initially used a text regex and mistakenly interpreted the inline JavaScript href-scoping string as a download. A real HTML parser verified all40 review sources and108 hub sources. The rejected regex output was not counted as a pass. Full org make verify passed at /tmp/profrod-hair-org-verify-v2.log. Product code remains unchanged from the previously gated native renderer; fresh real production renders verify the new media.

## Review and durable delivery

Media root: /Users/rodbot/Documents/SA_Media/rigging/profrod-native-hair-20260910-v1. Final sources are candidate-v3; real renders are hud-paper-v3, hud-smooth-v3 and comic-frame138-v3. Open review-v2/index.html: it starts at5.75seconds in the neck close-up and synchronizes the preceding native chin version with the rounded curl. Both timing variants, full/mobile/shoulder/waist views, all SVG parts and individual downloads remain available.

The stable consumer-review-v1.html leads with this review and preserves prior cards; its backup is consumer-review-before-native-hair-v1.html. Final package: review-v2/profrod-native-hair-v1.zip,60members,16741973bytes, SHA2562d84c327d1b6f751431d1500e8f30c08acfc3e66fb5ff1311c5818c2b36408ba. All payload hashes and ZIP CRCs pass. A fresh release download into /tmp/profrod-native-hair-release-check-v1 has the identical hash. Private prerelease: https://github.com/rodriveracom/ducktyper/releases/tag/profrod-native-hair-2026-09-10-v1, with the complete ZIP and separate revised/previous videos and comic138.

Reports are copied into this chain's evidence directory with profrod-native-hair prefixes. Product draft PR153 retains the renderer; org draft PR675 retains private instruments and the SOW chain. Their descriptions link this delivery. Own-branch durability follows RULING-007; no trunk merge or canonical replacement occurs. All findings and decisions are filed in this SOW chain: yes.
