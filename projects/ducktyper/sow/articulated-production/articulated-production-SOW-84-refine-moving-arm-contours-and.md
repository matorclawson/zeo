---
sow: articulated-production
n: 84
schema_rev: 17
project: ducktyper
status: SHIPPED
lifecycle: DESIGN-MEMO
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
done_when: Contour and fill sweeps and browser checks pass with separately reviewable
  collar and explicit format audit
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/org-zeroemployeeorg
requested_by: operator inner arm contour sleeve join collar and SVG pipeline feedback
  2026-09-10
---

# SOW-84: Refine moving arm contours and expose the SVG pipeline gap

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** SHIPPED

Follows SOW83 and operator feedback: corrected cap/outline is a massive improvement, but the moving inner-arm border disappears into red, the sleeve/shoulder width has a small mismatch, and the neck/collar needs refinement. The operator also asked why this experiment uses PNGs when production uses SVG. This delivery fixes the targeted contours, offers a separate collar candidate, and records the real format boundary. It does not claim complete native-vector migration or aesthetic approval.

## Cause and local correction

Player-v8 applied a torso alpha mask to the entire E–F–G armpit/fold path. As the arm entered the torso footprint, this hid a visible arm contour together with the construction edge. The red mesh could then conceal the original sleeve line. The first unmasked E–F test, player-v9, left the short line detached from the distal sleeve border. Preparation now measures black-border centers on both sides of each sleeve at depths100,108,116,124,132,140 in both authored drawings. Player-v12 connects the visible inner-arm contour into that measured border; the hidden F–G construction edge remains occluded.

The outer curve now ends at the measured sleeve-border center, with its final control point aligned to the outgoing sleeve tangent. This replaces the former arbitrary3canonical-pixel inward endpoint shift. Held-pose endpoint corrections measure1.75–2.25canonical pixels, or1.43–1.84pixels at1024 output. It removes the small contour mismatch without resizing the arm, hand or character. All bone matrices and source paint remain unchanged. Source: prepare-contours-v1.mjs:7 and player-v12.mjs under tools/stream-instruments/shoulder-transition-v1.

## Collar as an independent candidate

The torso PNG contains its own neck and rounded collar while the head source overlaps it. The optional vector collar replaces that local rim and provides a neck surface following the head, with the outer rim following the torso. Four native SVG paths describe cover, band, rim and neck. It sits before the original head paint, preserving every opaque face/head pixel. The lettering is below the edited region. A preliminary collar left the old lower brown stroke visible; player-v12 covers that old rim and removes the doubled contour. Players9–11 remain development history.

The primary contour-review.html defaults to arm-contour and sleeve-join refinement with options.collar=false. The separate collar selector enables the new rim. The old neck preservation test runs with the option disabled because enabled mode intentionally changes that drawing. Actual revised head, lettering and lower-body preservation remain tested with the collar enabled. The collar is not presented as approved or required to accept the arm correction.

## SVG pipeline answer and boundary

Direct XML inspection: production profrod/default.svg contains203 path elements; profrod-act-ready-to-work.svg contains585. Neither has image elements. In contrast, the new frontal build-v3.mjs:78 and88 bakes and crops generated PNG sources into textures, and player-v12 embeds them in SVG image elements. The assembled pose contains20 image elements. It therefore remains a hybrid PNG/SVG experiment. Keeping the newly accepted raster drawing during rig development bypassed the existing vectorization stage; this was an implementation choice, not a requirement of the product pipeline, and should have been stated earlier.

The existing production route is cast-art-pipeline/core/vectorizeCache.ts and adapters/recraftVectorizeAdapter.ts, with verifyGenuineVector rejecting image elements. No replacement vectorizer is needed. A complete native-vector migration must use that cached adapter on approved source parts, preserve source-to-canonical transforms, and compare both poses and full motion before promotion. Merely renaming/exporting SVG cannot meet that contract. No batch provider call or production promotion is performed in this contour-refinement scope. The new arm-contour and collar exports each contain four genuine paths and no images; they do not turn the underlying character paint into vectors. format-audit-v1.json records all inspected files and their actual element counts.

## Verification, delivery and resting state

Verify-contours-v2 tests85772 dark-line samples over768 paper/smooth, cap/combined motion states:36765 missing observations in player-v8 and zero in player-v12. These are repeated observations, not distinct pixels. Its endpoint/tangent checks parse the actual rendered cubic command against independently measured sleeve profiles: endpoint errors zero; normalized tangent cross products below2e-15. The first verifier assumed zero endpoint error analytically; v2 replaces that assumption with actual output inspection. The actual raster sweep is a visibility invariant, not an aesthetic score.

Verify-fill-v3 preserves the original torso paint regression:21625498 samples over768 states,16721 prior missing observations and zero current. All44 rig checks and29 dedicated actual-browser comparison checks pass. Nine newly rendered videos fully decode to192frames,24fps,eight seconds; the tenth video is the byte-identical preceding cap movie. Browser hub navigation reaches the running review, every link exists, and the complete ZIP downloads byte-identically. Twelve new-module syntax checks and the configured make verify gate pass. Evidence lives beside this SOW.

Primary review: /Users/rodbot/Documents/SA_Media/rigging/profrod-contour-refinement-20260910-v1/candidate-v1/contour-review.html. consumer-review-v1.html leads with it, retaining consumer-review-before-contour-refinement-v1.html. ZIP profrod-contour-refinement-v1.zip has102members,38444522bytes, SHA2561d5d64fa9fb01b864d0b5763a565c3b05ea7d44522ee371e8f416400e7e44acf; every archived byte and CRC checked. Release: https://github.com/rodriveracom/ducktyper/releases/tag/profrod-contour-refinement-2026-09-10-v1. Four released assets are independently downloaded and byte-checked. Draft PR675 carries the private source and findings. Own-branch durability push follows RULING-007; main and production assets are not promoted.

Next review is the moving inner-arm contour and separately the collar. Full native-vector conversion is an explicitly exposed integration step, not silently claimed complete by the SVG renderer. All decisions and findings this session are filed in the SOW chain: yes.
