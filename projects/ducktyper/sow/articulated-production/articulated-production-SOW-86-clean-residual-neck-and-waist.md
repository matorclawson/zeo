---
sow: articulated-production
n: 86
schema_rev: 17
project: ducktyper
status: SHIPPED
lifecycle: DESIGN-MEMO
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
done_when: Local neck and waist motion checks and browser video review pass with source
  downloads
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/org-zeroemployeeorg
requested_by: operator screen right neck and moving sweater pants border cleanup 2026-09-10
---

# SOW-86: Clean residual neck and waist border pixels


**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** SHIPPED

Follows SOW85 and the operator's approval of the screen-left neck. Scope is the residual screen-right chin/neck/collar pixels and dangling sweater-to-pants borders on both sides during motion. SHIPPED means the local correction and its review bundle are delivered; aesthetic approval remains with the operator.

## Grounded diagnosis and implementation

The head source has a rectangular neck stub below the jaw. Player16's curved mask retained a small black corner around canonical695–705/523–529 on screen-right. Player22 preserves that established mask and adds a local exclusion bounded by the jaw curve. The neck surface, collar and screen-left geometry are unchanged. The input pelvis source also contains the former reference sweater hem at canonical y829–855, including lateral tips beyond the trouser silhouette. The torso rotates separately, exposing those tips at alternating sides.

Player17 trimmed only the pelvis and produced steps where the leg cutouts started. Player18 introduced the shared trouser-side contour on pelvis and both legs, including backings. Its boundaries follow the measured trouser sides around x471/781 at y840 and widen toward x467/784 at y890. Player19 adds a separate right-neck exclusion. Player20 tests texture-space exclusion and21 tests an even-odd hole in the existing path; neither resolves all antialias rounding differences. Player22 retains19 and exposes trimNeck=false as a diagnostic control. options.waist=false disables the shared trouser trim. Source: tools/stream-instruments/shoulder-transition-v1/player-v17.mjs through player-v22.mjs. Only22 is the delivered player.

The construction hypothesis was falsifiable by inspecting the isolated source layers and removing their relevant edges while preserving pose matrices. Removing the head backing did not remove the corner. The pelvis source visibly contains the old red/black sweater hem; the leg sources begin at y852 and have a different initial cut boundary. The shared contour removes the observed side protrusions without narrowing or repositioning the torso. Original kit, reference and26 PNG parts remain byte-identical. No generated artwork, new dependency or credential use was needed.

## Verification and explicit limits

Verify-seams-v4 sweeps384 frames covering the complete8-second paper and smooth cycles at24fps. All bone matrices and arm draw commands remain exactly identical to player16. Four interior trouser columns with54 samples each produce82944 probes, with no exposed light background. Differences are confined to the right-neck and trouser-side crops apart from small edge antialias rounding. Both timing styles and pose-family changes are included.

The initial exact-pixel gate failed. One- and two-level tolerances also failed at a small number of old jaw-edge pixels. Final gating explicitly allows at most5/255 per channel outside the edit crops, including the approved screen-left neck. The observed maximum is5 and4235 changed channels fall within this tolerance across the full sweep. This is bounded raster similarity, not exact byte preservation. A no-op clip experiment also changes edge rounding but does not explain every byte; it is diagnostic, not an independent proof that the drawing is correct. Failed reports v1–v3 remain in evidence. The left-neck geometry, original skin surface and all arm geometry are retained; operator eyes remain the drawing verdict.

All34 browser/video checks pass: three complete192-frame video decodes, automatic neck playback, waist/full selectors,24 browser-native frame comparisons, actual240px figure width, no mobile overflow, existing download/report links and no browser errors. Decoded neck and waist contact sheets across six times were inspected. The stable consumer hub opens the running review; a real browser download matches the ZIP byte-for-byte. All28 original source identities and14 module syntax checks pass. Configured make verify passes; the full log is retained. The verification does not certify a broader arm-motion range, full native SVG migration or production promotion.

## Delivery and durability

Review: /Users/rodbot/Documents/SA_Media/rigging/profrod-seam-cleanup-20260910-v1/candidate-v2/index.html. Use the Neck or Waist close-up selector; full and240px views share the same timeline. The consumer hub leads with this review and retains earlier cards. Its original bytes are backed up as consumer-review-before-seam-cleanup-v1.html.

Archive profrod-seam-cleanup-v1.zip contains64 verified members and19822589bytes. SHA256:7aad80bf9e55ab707717b0233ff72ae87a5068f2f395a3c692e52feeff1a4c4b. It contains current/previous players, original parts and sources, reference, neck SVGs, reports, stills, paper/smooth corrected videos and the exact preceding neck-refined movie. Private review release: https://github.com/rodriveracom/ducktyper/releases/tag/profrod-seam-cleanup-2026-09-10-v1. Draft PR675 is the source delivery. Own-branch durability follows standing RULING-007; proof instruments remain private under RULING-049. No main merge is performed.

The latest supported commands are documented in the instrument README: export-seams-v2, verify-seams-v4 and verify-seam-review-v2. Candidate-v1 and players17–21 are retained experimental history. All decisions and findings this session are filed in the SOW chain: yes.
