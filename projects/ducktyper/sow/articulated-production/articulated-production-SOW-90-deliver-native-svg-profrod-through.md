---
sow: articulated-production
n: 90
schema_rev: 17
project: ducktyper
status: HANDOVER
lifecycle: HANDOVER
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
done_when: Native SVG ProfRod renders through shared production surfaces with reviewable sources and verified motion
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper
requested_by: operator move approved ProfRod into native SVG production 2026-09-10
---

# SOW-90: Deliver native SVG ProfRod through production surfaces

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HANDOVER

## Result and exact source

SOW89 execution is implemented. Product branch principal/profrod-native-svg-20260910 is based on origin/main77c33d406d41c08457dfac52d5f1313bcc1b0781, in /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/principal-profrod-native-svg-20260910. Small-sprite vectorization fix is ducktyper@cfe4322a; shared native production scene implementation is ducktyper@9d9b7a00f9547b90f6db6347231b7a5e646455d7. Both commits were pushed to the own branch with the full pre-push gate enabled. No main merge or canonical replacement occurred. Product draft PR: https://github.com/rodriveracom/ducktyper/pull/153.

Private compiler and proof instruments are committed at org@2edf7a582f913021641a0f6dea8289d6f94683ba under tools/stream-instruments/profrod-native-svg-v1/. The successful authoring path is vectorize-parts-v2.mts, compile-scene-v2.mts, package-review-v1.mts, verify-motion-v2.mts and verify-review-v2.mts. Earlier instrument versions and failed attempt directories remain evidence, not accepted output. SOW89 contains the first-class format decision; no new ruling is inferred here.

The SOW88-approved player25 and original ZIP remain the reference. Original ZIP SHA256835bccaa3f5da9c55eb0b245914aed7ca57ff5fc502294dab08114eb82c08c69 was rechecked unchanged after all work.

## Native pipeline and real consumers

The existing cached Recraft adapter converted all26 approved paint/backing PNG sources to genuine SVG paths. There were26 successful provider calls,260 receipted credits, plus one rejected minimum-dimension request before the fix. Small images receive transparent padding to256pixels; the downloaded vector viewBox is cropped back to the original pixel coordinates. Source dimensions, cache identity and skeleton anchors remain unchanged. The adapter regression test verifies uploaded padding pixels and the restored coordinates.

packages/rigging/src/native-vector.ts defines the bounded, validated ducktyper-native-vector-scene/1 transport: independent asset trees with source/content digests, plus resolved per-frame native commands. It admits paths, gradients, masks and local references, rejects image elements, external resources, scripts, unknown attributes, invalid transforms, duplicate/dangling/cyclic references and oversized inputs, and snapshots input before asynchronous digest verification. The approved skeletal resolver remains upstream; these scenes carry compiled motion, not runtime retargeting or a claim of a new path-morphing system. Documentation is packages/rigging/docs/native-vector-scene-v1.md.

The data path is native scene JSON -> episode-ir articulated scene admission/playback -> ArticulatedSceneComposition -> NativeVectorDispatcher -> native SVG. Existing HUD and comic surfaces both import the same composition. Actual dt rigging-surface runs produced paper and smooth HUD movies and comic frame101. The product runtime has no private org import and no PNG attachment inside native scenes. Original raster artwork is present only in the intentionally separate approved-reference side of the delivery.

## Evidence and corrected instruments

Full product make verify passed at /tmp/profrod-native-product-verify-v1.log. The enabled pre-push hook repeated content/hygiene/catalog/lint/typecheck/tests and passed at /tmp/profrod-native-product-push-v1.log. New tests cover independent rendered path pixels, frame seeking, input mutation, digest tampering, forbidden SVG, local-reference failures and vectorizer padding. Full org make verify with the configured zeocore Python environment passed at /tmp/profrod-native-org-verify-v1.log; the filing gate is run again for this SOW.

Across384 frames, the actual alpha silhouette intersection-over-union against the approved raster is at least0.9985607946301124. Native and approved waist gap counts are both0; the old defective reference gives20 gap pixels at4.21seconds, preserving the negative control. Full-frame RGB MAE averages0.9157810906569169 byte levels. All26 individual alpha silhouettes exceed0.993. These instruments measure preservation, not artistic approval.

verify-motion-v1 failed a color-distance foreground proxy: flattened paint changes which pixels fall near the cream background color. V2 uses actual alpha with only the known scene-background rectangle omitted and retains the original0.99 threshold. V1 remains in the package. Raw per-part RGBA MAE also includes unspecified RGB beneath transparency, especially backing sprites; do not interpret those inflated values as visible paint damage.

verify-review-v2 passes49 checks: complete decode of all4 videos, silent native audio, actual browser SVG comparisons,18 decoded native HUD frames, comic101,240px layout, links and image-element rejection. The maximum sampled rendering MAE is below1 byte level. V1 incorrectly compared container duration to video duration: Remotion adds silent AAC padding, so native containers are8.042667seconds while their video streams are exactly8seconds and192frames. V2 checks video duration and proves decoded audio samples are zero; it does not conceal the extra container padding. The first HUD attempt also hit simultaneous Chrome download extraction; the installed browser was then reused successfully. No dependencies were added.

## Portable delivery and visual handoff

Open /Users/rodbot/Documents/SA_Media/rigging/profrod-native-svg-20260910-v1/review-v1/index.html. It includes synchronized frame seeking and paper/smooth timing, full character,240px, shoulder, neck and waist views, all26 downloadable SVG parts, both native videos, both approved reference videos and the comic frame. It works directly from disk using a bundle of the same native sampler. The stable consumer-review-v1.html links it above the retained approved raster; all96 hub links resolve.

The ZIP is profrod-native-svg-v1.zip,95members,19558930bytes, SHA256a326dc051a5dee5022c7dd08d0afc25c1a50e05c455fa6833758a7cc5c2143df. All94 payload files match manifest hashes. Private prerelease: https://github.com/rodriveracom/ducktyper/releases/tag/profrod-native-svg-2026-09-10-v1. It provides the ZIP and separate videos/comic download; publication does not promote canonical art. The ZIP was downloaded again from the release into /tmp/profrod-native-release-check-v1 and its full SHA256 matched.

The implementation and production artifacts are ready. Vectorization visibly flattens hair/clothing shading and subtly changes paint contours; this is separate from the previously approved raster drawing. Operator review of the concrete native comparison is the remaining visual verdict. Mator, Quackster, new poses and runtime joint retargeting are outside this ProfRod conversion and have not been silently claimed complete. Own-branch durability follows RULING-007. All decisions and findings this session are filed in the SOW chain: yes.
