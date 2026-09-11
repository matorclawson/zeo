---
sow: articulated-production
n: 83
schema_rev: 17
project: ducktyper
status: SHIPPED
lifecycle: DESIGN-MEMO
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
done_when: Shoulder fill and browser regression checks pass with downloadable review
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/org-zeroemployeeorg
requested_by: operator shoulder fill correction and FTP-SC assessment 2026-09-10
---

# SOW-83: Preserve sweater fill and audit combined motion

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** SHIPPED

Follows SOW82 and operator feedback preferring cap/outline, identifying white pullover slits and requesting a concrete combined comparison. Delivery is a corrected review candidate; remaining contour quality and mobile acceptability are not self-approved. The operator also proposed FTP-SC; the assessment below is part of this record, not a claim of implementation.

## Cause, correction and falsification

Player-v7 clipped the torso outside its central chest strip down to canonical y690. Moving shoulder geometry could uncover that clipped region. At 2.85 seconds the visible slits include original dark armpit outline pixels, not only red cloth: for example screen398,537 changed from background244,240,231 to the original black contour when retained. Player-v8 changes only the clip cutoff to620. It restores existing torso paint below the shoulder; all mesh geometry, weights, shaders, bone matrices, lettering and source textures remain unchanged. Source: tools/stream-instruments/shoulder-transition-v1/player-v8.mjs:24.

The falsifier is missing original torso paint during intended motion. Verify-fill-v1 initially used an eroded red-only source mask; it reported zero for BOTH old and new output and therefore correctly failed its required negative control. The slits occupy dark original contour too. Verify-fill-v2 includes opaque red or dark original paint in canonical y630–800, erodes one pixel, and checks near-white loss. Its mask derives from the original uncut torso texture, not fitted mesh vertices or the corrected clip. Across768 cap/combined, paper/smooth states at24fps,21625498 eligible pixel observations contain16721 missing-paint observations in the prior renderer and zero in the correction. These are accumulated observations, not16721 unique pixels. The original narrow mesh-interior test missed this failure. Scope remains torso paint loss; this detector does not certify every sleeve edge or artistic quality.

## Combined difference and review

Combined actually adds7degrees outward upper-arm rotation and12 canonical pixels outward translation per shoulder, carrying the hands. Measured shoulder/wrist positions come from each resolved node's pose-specific pivot and matrix. The initial audit incorrectly favored the part-level wrist pivot in presentation; review-fill-v2 corrects that instrument. Relaxed wrist displacement is43.76 canonical pixels; held-presentation wrists move36.97 and37.02 pixels. At240px canvas width, shoulder translation is2.30px and wrist displacement about7.1–8.4px. Held-pose rasters have42566 relaxed and40985 presentation pixels differing by more than8 color levels. Both anchor overlays and actual raster differences are downloadable.

The new primary fill-review-v2.html synchronizes preceding cap versus corrected cap, or corrected cap versus combined, with shared scrubbing and paper/smooth timing. A240px display option exposes the real small-view condition. It preserves all-five-constructions index.html and source/reference links. Eight new motion exports plus the preceding cap video are bundled. The stable consumer-review-v1.html now leads with this correction; its prior bytes are backed up as consumer-review-before-shoulder-fill-v1.html.

## FTP-SC assessment

Read Yang et al., FTP-SC,2018, sections2–4 and6 from the operator-linked PDF and author-hosted copy: https://dcgi.fel.cvut.cz/~sykorad/Yang18-SCA.pdf. FTP-SC matches vector strokes using tolerant connectivity, followed by guided matching. Its workflow still needs hidden strokes and ambiguous correspondence authored or corrected. Section4 uses salient-point correspondence and context-aware interpolation; it removes context connections with unusually inconsistent endpoint motion. This is relevant to pose interpolation, not a replacement for missing raster material.

Application inference: our local shoulder strokes already have known identities, so automatic matching offers less immediate value than explicit contour interpolation with silhouette, fold, cuff and hidden-edge semantics. A next experiment can hold the rest of the rig fixed and interpolate those corresponding curves between authored shoulder poses. Do not apply the paper's statistical edge-removal threshold blindly to eleven mesh vertices or remove an actual clothing attachment. A full FTP-SC implementation needs vector-stroke input and separate occlusion handling; it is not implemented or benchmarked here. The clipping correction remains independently necessary. More natural interpolation still needs operator judgment and an approved wider-raise drawing if that range is required.

## Verification and delivery

All44 existing rig/browser checks pass with player-v8, including772 noninverting mesh states, protected artwork, browser/native parity and complete decoding of eight new videos. All29 dedicated review checks pass, including24 actual before/after browser-native comparisons across pose transitions, live animation,240px width, no overflow and evidence links. The actual browser hub navigation reaches the running review and downloads byte-identical ZIP content. The configured make verify gate and new-module syntax checks pass; evidence is in the adjacent evidence directory. The gate is rerun after SOW filing to include doctrine checks.

Local primary review: /Users/rodbot/Documents/SA_Media/rigging/profrod-shoulder-fill-20260910-v1/candidate-v1/fill-review-v2.html. ZIP profrod-shoulder-fill-v1.zip:94members,36210110bytes, SHA256662073f3372cf54ed9d4a7f0bc58573a3b55e88de6318db59f015e81efa41707. Every member and CRC checked. Rejected initial audit/report remain in SA_Media and private evidence, excluded from the reviewer package. Private review release: https://github.com/rodriveracom/ducktyper/releases/tag/profrod-shoulder-fill-2026-09-10-v1. Product target remains77c33d406d41c08457dfac52d5f1313bcc1b0781. Draft PR675 carries the source and findings; own-branch push follows standing RULING-007. No production deployment or main merge is asserted.

This delivery closes the targeted fill fix and comparative audit. Remaining shoulder refinement is a perceptual review, with FTP-SC-inspired local interpolation documented as a subsequent experiment rather than silently claimed done. All decisions and findings this session are filed in the SOW chain: yes.
