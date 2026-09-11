---
sow: articulated-production
n: 79
schema_rev: 17
project: ducktyper
status: SHIPPED
lifecycle: DESIGN-MEMO
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
done_when: The two pose rig and source videos are delivered with verified playback
  and honest visual review status
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/org-zeroemployeeorg
requested_by: operator rig the accepted open pose and two authored poses 2026-09-10
---

# SOW-79: Deliver the frontal ProfRod rig with two authored poses

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** SHIPPED

Completes SOW78's rigging trial. The operator accepted SOW77's frontal open-pose reference as the construction basis and agreed to paper movement with two authored poses. Implementation is committed at `ce9ed13dae6b90efd0056fb57b7e88ab205e0218`; charter at `c6456a25`. SHIPPED means the moving review candidate is delivered, not production visual approval.

## Result

Nine articulated slots use thirteen painted drawings: five shared body pieces and two variants of each sleeve and hand. The two families are a relaxed stance and a presentation gesture. The latter uses genuinely bent sleeve drawings and open hands, not distortion of the straight sleeve. Relaxed hands counter-rotate to keep their finger axes vertical alongside the feet. Both hands stay behind their own cuffs.

The frontal source is unchanged, SHA256 `dbdbf5bded643abfc58561d178b3fba60b737a4d5f5092995704a65c4d7820cc`. The head and lower-body paint come from that source; the torso, complete shoulder surfaces, sleeves and hands are authored using built-in imagegen. This is not a full-character pixel-identity claim. The two final generated source hashes and all prompts are retained. The initial sheet's extra red cuffs on the hands were corrected in a second generation; earlier source versions remain in the package.

The source-to-canonical mappings in the kit fit shoulder and cuff anchors to compact arm geometry. Torso placement exposes a neck and retains the waist. Lower-body textures move14 source pixels upward to hide the original sweater hem behind the new torso. The first builds' exterior-border remnants, neck contamination and double hem are preserved as development history and corrected in build-v3.

Paper geometry advances in eight held steps per second. The pose family changes at2seconds and returns at5.75seconds. Presentation shoulder excursions reach12degrees and wrists8degrees, with independent head, torso and leg motion and two blinks. A smooth timing comparison interpolates the same small motions while retaining discrete drawing substitutions. This is our authored timing, not a universal Paper Mario timing claim.

The current private entry points are `tools/stream-instruments/open-pose-rig-v1/build-v3.mjs`, `player-v3.mjs`, `export-v3.mjs`, `verify-v2.mjs`, and `verify-delivery-v1.mjs`. The final clips in candidate-v2 were rendered by export-v2; export-v3 preserves that renderer and replaces the machine-specific previous-video path with an explicit argument. The builder's fixed-pose stills use player-v2's unchanged fixed-pose definitions. README revision2 documents this lineage and reproduction. The scope is an authored ProfRod rig; general automatic character segmentation is not asserted.

## Evidence

`evidence/profrod-open-rig-verification-v2.json` contains59 passing checks. All three input hashes are checked. The independently specified face rectangle contains82500 fully opaque pixels with zero RGB changes. This is checked against the accepted source image, not a renderer-generated expected face.

Two different texture families are both imported and invoked during playback. Parent anchor error remains below1e-8 across386 sampled poses; the minimum painted overlap in the joint disk is446 pixels. Both relaxed finger axes stay vertical, cuff order is fixed, and all moving texture bounds stay in frame. The proof covers the broader-motion player-v3, not only candidate-v1's smaller sway. There are49 distinct paper transforms and177 smooth transforms in the sample set. Wrong source and existing-output refusal pass.

Twenty browser/native frame comparisons pass, including immediately before/after the2.00 and5.75-second drawing changes, blinks and2.85/4.60/6.19-second wrist cases. Real hold-pose controls switch every relevant drawing; browser playback has no uncaught errors. All three new H264 videos fully decode:192frames at24fps, eight seconds. The decoded frame sheet is `candidate-v2/motion-contact-sheet-v1.png`. Agent inspection of this sheet is not an operator acceptance verdict.

`make verify` passes every configured org gate, including111 tests. All12 authored JavaScript modules pass Node syntax checks. Full gate log: `evidence/profrod-open-rig-org-gate-v1.json`. The existing product dependencies are pinned to DuckTyper `fbc2086f55cc7efe76b067ad34861c4a75099f07`; no new package was installed. Proof machinery follows org RULING-049.

## Delivery

Local review: `/Users/rodbot/Documents/SA_Media/rigging/profrod-open-pose-rig-20260910-v1/candidate-v2/index.html`. It provides the accepted reference beside paper and smooth motion, a timeline, two hold-pose controls, every painted part and backing, source videos and the earlier rejected movie for comparison. The existing `dtp4-20260909/consumer-review-v1.html` leads with this new rig and all three MP4 downloads; prior reviews remain. Backup: `consumer-review-before-two-pose-rig-v1.html`.

The ZIP is `candidate-v2/profrod-two-pose-rig-v1.zip`:60 members,18074145bytes, SHA256 `560bae50923a99416e111fe35d7d9921fdecf059f036f1f72860e92dd821bec9`. Every member matches its original bytes and the archive CRC passes. A real browser download of this ZIP matches its hash, and navigating from the consumer hub reaches the running rig. Proof: `evidence/profrod-open-rig-bundle-receipt-v1.json` and `evidence/profrod-open-rig-delivery-verification-v1.json`.

The package includes the generated sources, prompts, thirteen transparent paint images, thirteen backing images, kit/player, videos, stills and diagnostic evidence. It works offline after extraction. The ZIP itself is not recursively included; README explains that its download button applies to the local host directory.

Private prerelease: https://github.com/rodriveracom/ducktyper/releases/tag/profrod-open-pose-rig-2026-09-10-v1. It carries the complete ZIP and three new videos. It targets existing product main `77c33d406d41c08457dfac52d5f1313bcc1b0781`; the release is a review artifact, not a production-code deployment. Reviewers without repository access can receive the ZIP directly. Publication byte verification is recorded alongside this SOW.

## Resting state

The requested rigging trial is delivered. Source acceptance is the operator's latest instruction; motion acceptance remains PENDING_OPERATOR. Connected pixels and matching renderers do not determine whether moving contours look convincing. Review attention belongs on shoulder/cuff continuity and character proportions through the two poses, especially at2.00/5.75-second substitutions. There is no remaining operator setup or technical debugging required to view or download the trial.

Future corrections take new numbered artifacts and retain source hashes, both pose families, fixed cuff ownership and the held-out visual distinction. Do not replace this trial with a static image while describing it as a rig, or treat this ProfRod result as approval of the other cast members. The existing draft PR675 is the code-review vehicle; no main merge or production visual approval is asserted.
