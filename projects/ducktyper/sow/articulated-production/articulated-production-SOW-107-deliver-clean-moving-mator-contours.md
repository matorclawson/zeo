---
sow: articulated-production
n: 107
schema_rev: 17
project: ducktyper
status: HANDOVER
lifecycle: HANDOVER
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
done_when: Deliver Mator local joint contour cleanup and a newly drawn Quackster canonical
  with motion review and native source downloads
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper
requested_by: operator directive 2026-09-10 Mator contour fragments and new Quackster
  canonical
---

# SOW-107: Deliver clean moving Mator contours and newly drawn Quackster

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HANDOVER

## Delivered work and source

Supersedes SOW106 implementation plan. Final media root: /Users/rodbot/Documents/SA_Media/rigging/cast-joint-cleanup-20260910-v1. Mator source is mator-v5, Quackster is quackster-v1, final review is review-v1/index-v2.html. Mator keeps the accepted frontal direction, mechanical shutter, shared master artwork and exactly the prior joint/motion definitions. Its upper-arm masks no longer carry chassis slivers; thigh masks no longer carry pelvis or boot fragments. The torso hip boundaries, knee backing and local thigh contours finish the clean joins. The continuous three-layer material is unchanged.

Quackster is newly drawn from the original illustration, replacing the old assembly approach as the operator directed. One built-in image generation call produced quackster-canonical-v1.png; its prompt and reference are preserved. One call through the existing Recraft vectorizer produced892 native paths. The rig uses one shared SVG master, complete newly drawn sleeve/wrist/hand units, fixed torso/head and tail/feet, plus a separately mounted staff. Shoulder motion exercises the new anatomy without old glove tabs. The drawn fingers remain in front of the shaft. This is a new canonical and shoulder-motion candidate, not a claim of independent elbow or wrist articulation or canonical approval.

## Grounded diagnosis and iteration

Isolated native layers showed the foreign contour paint before cardboard compositing. The old upper-arm layer contained a cream/black chassis sliver below the orange shoulder housing. Old thigh layers included pelvis paint above their caps and boot panels below. New masks assign those surfaces locally. Coarse silhouette scores had missed these small but visible errors.

Historical clean-mator-v1 through v4 remain. A broader upper-arm cut removed too much of the housing; v5 retains it and removes only the foreign sliver. A temporary overlapping circle in the clip caused a missing cap in Sharp inspection; the unnecessary overlapping clip was removed. No general SVG-renderer bug is asserted from that diagnostic. The first hip probe included the legitimate thigh cap; the corrected probe lies entirely in the foreign pelvis region. No green result is claimed for those historical candidates or the first probe.

## Verification

Verify-mator-cuts-v2 measures six independently located foreign-paint regions. Both armpit regions go from10555/8819 opaque pixels at8x probe resolution to0; both pelvis regions go from5758/5751 to0; both boot regions carried on thighs go from71680 each to0. The unchanged shared master, all drawing transforms, all view/action definitions and384 sampled resolved poses are asserted equal to the previous rig. These checks prove the identified foreign paint was removed without reducing motion; they do not certify aesthetic perfection of every edge.

Final live browser verification passes37 checks, including32 comparisons across characters, timings and timestamps, specifically5.125seconds as the nearest24fps frame to the reported5.13. Staff removal, playback advance, pose controls, mobile layout and absence of embedded raster images are also checked. Four actual production videos decode fully at1024square,24fps,192frames. Twenty production checks include16 native/decoded comparisons at frames0,63,123,129 with explicit paper background probes. Product runtime is unchanged at fb4b2b0016d899b5d609c1a5ed6c6414d063d997.

The first org make verify ran alongside exports and failed one10-second Git-test subprocess timeout;110 tests passed. The unchanged full gate reran after exports and passed111 tests. No test timeout, dependency or unrelated source was changed. Logs retain both attempts. The final delivery step checks the two synchronized before/after closeup movies, source links, the5.13second jump button and archive hashes before publication.

## Delivery and remaining visual decision

The review includes separate Mator armpit and hip/knee before/after movies, the new Quackster drawing against its original identity reference, four timing movies, source SVG masters, native character/scenes, prompts and verification receipts. Open index-v2.html after extracting cast-joint-cleanup-v1.zip. Publication target: https://github.com/rodriveracom/ducktyper/releases/tag/cast-joint-cleanup-2026-09-10-v1. The stable consumer hub is updated after the archive and delivery gate complete. Standing RULING-007 covers own-branch durability; no trunk merge or canonical illustration registry replacement.

Operator eyes are the next decision: inspect Mator at5.13seconds and the two joint closeups; judge the new Quackster canonical and raised-arm test before further wrist subdivision or broader actions. One remaining acceptance/continuation phase is explicit. The wider walking, side-view, facial and equipment program remains from the prior chain; it is not silently declared complete by this local correction. ProfRod remains unchanged.
