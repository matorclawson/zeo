---
sow: articulated-production
n: 76
schema_rev: 17
project: ducktyper
status: SHIPPED
lifecycle: DESIGN-MEMO
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
done_when: Canonical ProfRod parts and both movement styles delivered with verified
  clips, offline review and reproducible evidence
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/org-zeroemployeeorg
requested_by: operator proceed without stopping 2026-09-10
---

# SOW76 — Canonical ProfRod paper movement delivered

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** SHIPPED

Closes the engineering and review-delivery work commissioned in SOW74 and refined in SOW75 after the SOW73 rejection. Implementation commit: `d5244e09e6dcfeabfd11bcbba22e3e4b0200da9f`, pushed on `principal/dtp4-authored-kits-20260909`. Main integration before the implementation was `86919e4d1d77dc2facb7793c606c466879d4d40a`. Draft PR: https://github.com/rodriveracom/org-zeroemployeeorg/pull/675. The previous PR669 has merged; this is the subsequent corrective change.

## Delivered behavior

The canonical image is immutable and pinned to SHA256 `319525b6559db28ec8b55bacc1b1b2ae05e6368b59d5fb5c6b70cb450d202070`; the builder refuses a different image before creating output (`tools/stream-instruments/canonical-parts-v1/build-v12.mjs:21`). Nine parts preserve the original observed paint, including the face, lettering, sleeves, neck, waistband, trousers and shoes. The separate whole sleeves and wrists have fixed parent and paint relationships (`build-v12.mjs:432`). Concealed surfaces and regenerated backing are explicitly identified in the kit (`build-v12.mjs:513`).

Whole-pose sampling at six steps per second creates the cutout timing; smooth timing uses the same parent graph and assets (`tools/stream-instruments/canonical-parts-v1/player-v12.mjs:96`, `player-v12.mjs:118`). Both move sleeves, wrists, head, torso and legs and include blinks. The declared front-view movement envelope is authored (`build-v12.mjs:620`). Browser playback updates the actual part transforms; native clips use the same resolver and renderer. There is no whole-character reference behind the moving parts.

## Ground and verification

`evidence/profrod-canonical-verification-v3.json` records 48 passing checks with kit SHA256 `41416187ba9b3ddc416cf13e314477247ba48722fd739a56e08760959315dc13`. The full canonical comparison is 0.9605435372 silhouette IoU and 0.6985668918 mean absolute RGB byte error on the 0–255 scale, including the changed backing. The 350395 retained fully opaque painted pixels have zero RGB byte error. Independent fixed face, lettering and separate trouser rectangles pass; the derived paint mask is not treated as independent inference accuracy.

The verifier measures overlapping opaque pixels at every connection over 386 poses; the minimum is 55 pixels in the joint disk, with maximum anchor error 2.55e-13 pixels (`tools/stream-instruments/canonical-parts-v1/verify-v3.mjs:304`). It checks frame bounds, cuff order, distinct stepped/natural timing, eye-overlay confinement, source refusal and repeat-run preservation. Browser/native raster comparisons pass during holds and transitions at 0, 1.1, 2, 2.6, 2.85, 4.1, 4.6, 6.19 and 6.5 seconds. All three videos fully decode. Offline playback, phone layout and every local download link pass.

The complete configured repository gate passed, including 111 tests; current scripts pass syntax and formatting checks. `evidence/profrod-canonical-org-gate-v1.json` retains the full gate log. Runtime proof is against the clean product checkout `rodriveracom/ducktyper@fbc2086f55cc7efe76b067ad34861c4a75099f07`, Node24.19.0, Sharp0.34.5 and Playwright1.62.1. Actual versions and input hashes are in the report. The org proof-instrument home and headers follow org RULING-049.

Versions 1–12 and earlier failed reports remain durable history. The first verifier's trouser rectangle crossed the deliberately changed backing between the legs, and its screenshot captured 1022 by 1023 pixels instead of 1024 square. The repaired instrument uses independent cloth regions and exact viewport coordinates. A known 5-by-5 alpha fixture verifies the morphology polarity that otherwise inverted the paper backing. These corrections are recorded, not silently converted into successful earlier runs.

## Review and downloads

Local review: `/Users/rodbot/Documents/SA_Media/rigging/profrod-canonical-parts-20260910-v1/candidate-v3/index.html`. The fixed `dtp4-20260909/consumer-review-v1.html` now leads with this review and direct comparison, cutout and natural MP4 downloads; all earlier cast reviews and source videos remain under its history disclosure. A backup and link receipt are recorded in `evidence/profrod-canonical-hub-v1.json`.

Release: https://github.com/rodriveracom/ducktyper/releases/tag/profrod-canonical-paper-2026-09-10-v1. The release contains three eight-second MP4s and `profrod-canonical-paper-review-v1.zip`: 4341977 bytes, SHA256 `0f7380a1dfc4c18d84970f1fc288238a140230be78f6dcf561be2a45647c74b3`. Its 33 files include nine PNG and nine SVG parts, the reusable runtime, editable kit, canonical image and offline review. The four uploaded assets were downloaded again and match the local bytes and GitHub digests. The archive CRC and all member hashes pass.

The release repository is PRIVATE: authenticated downloads work, and the anonymous video request correctly returned404. Reviewers without repository access should receive the complete ZIP directly. The local bundle is `/Users/rodbot/Documents/SA_Media/rigging/profrod-canonical-parts-20260910-v1/profrod-canonical-paper-review-v1.zip`. `evidence/profrod-canonical-publication-v1.json` records access, hashes, release target and the draft PR. Release target `77c33d406d41c08457dfac52d5f1313bcc1b0781` is the existing product main; the artifact contains its own runtime and provenance.

## Resting state

The engineering and delivery scope is complete. SHIPPED here means delivered as a new review candidate. Visual approval is PENDING_OPERATOR; the previous fitting study remains REJECTED. The authoring does not establish unseen anatomy or unrestricted pose quality. Joint-contact checks do not certify the aesthetics of every exposed contour. No production or canonical approval is asserted by these instrument results.

Resume from the current entry points documented in `tools/stream-instruments/canonical-parts-v1/README.md`. If feedback requires a change, create new numbered artifacts and rerun the pinned comparison and motion checks. Do not restart from the rejected fitter or overwrite consumed versions. No further operator setup or technical debugging is needed to open, download or share this review.
