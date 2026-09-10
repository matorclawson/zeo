---
sow: articulated-production
n: 85
schema_rev: 17
project: ducktyper
status: SHIPPED
lifecycle: DESIGN-MEMO
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
done_when: Neck color and pixel isolation sweep and browser checks pass with before
  after motion delivery
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/org-zeroemployeeorg
requested_by: operator unified neck skin tone and rounded collar corners 2026-09-10
---

# SOW-85: Unify neck skin and round the head collar join

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** SHIPPED

Follows the operator's approval of SOW84's Refined arm border and sleeve join, with one remaining defect: the head-neck skin differs from the neck in the sweater and square black ends touch the rounded collar. Scope is that local neck join. The comparison baseline is player-v12 with collar=false, matching the approved review default. This delivery retains the arm refinement and original sweater rim; it does not adopt the optional SOW84 collar drawing.

## Observed cause and correction

The head PNG contains a short shaded neck stub with vertical cut ends. The torso PNG contains another neck and collar. At canonical568/516–580/524, the head stub is darker than the torso neck below. Direct head sampling near the jaw at600/500,625/508,650/510 and675/507 yields RGB around252/184/110. Player-v16 clips the stub under a curved jaw boundary and inserts one native SVG neck in that sampled color before drawing the head. The neck's upper anchors follow the head and its lower anchors follow the torso. Three cubic sections form the rounded sides and lower contour; adjacent tangents align. The original raster sources and kit are not rewritten. The head backing is retained unchanged.

Draft13 exposed a left-side opening because the replacement did not reach the clipped head boundary. Draft14 extends the surface beneath that boundary. Draft15 removes the remaining abrupt bend through aligned cubic tangents. Its isolation test then caught eight single-channel antialias changes at the distant hair edge caused by clipping the backing too. Draft16 clips head paint only and preserves the backing, fixing that failure without relaxing the exact-pixel gate. Drafts and failed evidence remain append-only history. Source: tools/stream-instruments/shoulder-transition-v1/player-v16.mjs and verify-neck-v2.mjs.

The previous optional collar remains explicitly opt-in through options.collar=true. The ordinary corrected neck uses the original sweater rim; options.neck=false disables the new neck. The review calls the preceding renderer with collar=false, so the comparison does not sneak in the earlier optional collar change.

## Verification

Across384 cap-only paper/smooth motion states at24fps, every pixel outside a head/torso-transformed neck box matches the approved arm renderer exactly: zero channel differences. This covers the arms, lettering, upper face and lower body in actual output, not merely source-file presence. Five interior neck probes produce5760 color-channel observations; all match the jaw-derived RGB within3 levels. The preceding two-tone neck fails2304 observations. Actual path tangent cross products stay below1e-9 at the two visible cubic joins. This establishes color consistency, locality and tangent continuity; it does not self-approve the perceptual result or certify unrelated motion ranges.

All33 browser/video checks pass: three full eight-second192-frame video decodes; automatic neck close-up playback; full-view selector;24 previous/corrected browser-native comparisons across both timing styles and pose changes; actual240px figure width; mobile overflow; source links; no browser errors. The decoded neck contact sheet was inspected across six times. The input kit, reference and26 part PNGs are independently byte-identical in delivery. Browser hub navigation reaches the running neck review and downloads the exact ZIP bytes. Eight module syntax checks and configured make verify pass; reports and full gate log are filed in adjacent evidence.

## Delivery and resting state

Primary review: /Users/rodbot/Documents/SA_Media/rigging/profrod-neck-refinement-20260910-v1/candidate-v1/index.html. It starts at a synchronized neck close-up and offers full/240px figure views plus shared time and paper/smooth controls. The stable consumer-review-v1.html leads with this review; its prior bytes are retained as consumer-review-before-neck-refinement-v1.html. The package includes both corrected movies, the approved-arm baseline movie, current/previous runtime, original parts and sources, native neck SVGs and evidence.

Archive profrod-neck-refinement-v1.zip:58members,18324694bytes, SHA2561d4fd63b7977c330c919fab5bcf63923a80a947c78b33e96b6d9bbe871ce105f. Every member and CRC checked. Private review release: https://github.com/rodriveracom/ducktyper/releases/tag/profrod-neck-refinement-2026-09-10-v1. Four release assets are independently re-downloaded and byte-verified. Draft PR675 carries the source and findings; own-branch durability push follows standing RULING-007. The neck is native SVG geometry; the whole character remains the already-disclosed hybrid review rig. No production promotion or full vector migration is claimed.

This closes the targeted neck correction and its review delivery. The operator judges the new neck join perceptually; the approved arms are preserved mechanically and pixel-for-pixel outside the neck region. All decisions and findings this session are filed in the SOW chain: yes.
