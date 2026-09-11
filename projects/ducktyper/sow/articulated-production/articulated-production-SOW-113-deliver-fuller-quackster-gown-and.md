---
sow: articulated-production
n: 113
schema_rev: 17
project: ducktyper
status: HANDOVER
lifecycle: HANDOVER
created: '2026-09-11'
updated: '2026-09-11'
genre: sow
done_when: Deliver fuller native Quackster gown and verified motion comparison with
  byte-identical approved Mator
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper
requested_by: operator 2026-09-11 looser Quackster gown and approved Mator
---

# SOW-113: Deliver fuller Quackster gown and retain approved Mator

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HANDOVER

## Delivered drawing

Supersedes SOW112. The operator explicitly accepted Mator from SOW111 as perfect; preserve that source and both movies. Final Quackster source is /Users/rodbot/Documents/SA_Media/rigging/quackster-gown-volume-20260911-v1/quackster-v3. Final review is review-v2/index.html in that root. New production exports are hud-quackster-smooth-v2 and hud-quackster-paper-v2.

The upper gown now has additional volume below the shoulders and lower sleeve drape. A smooth bounded mapping is baked into native SVG paths and matching clip geometry. Maximum displacement is48 source pixels horizontally at each side and22 vertically in the sleeve. At source rows575,650and725, the isolated torso width grows from286,313and350to329,408and431pixels. The center, collar, wrists and lower hem remain outside the deformation; motion, socket positions, staff and cardboard material remain the same. Original vector paint and cut contours are retained outside the local garment rectangle. Two pixels of concealed overlap prevent antialias seams along its boundary.

## Falsification and refinement

V1 made the gown fuller but the strict protected-pixel check found unintended differences in collar/hand regions. V2 retained original layers outside the bounded region but coincident clip edges produced visible horizontal antialias seams. V3 adds the concealed overlap and is the delivered construction. Prior attempts remain under unique names and are not the linked candidate.

The final protected-vector trees are identical to the previous source. A separate unchanged-artwork control uses the same clipping/compositing structure; the final protected crops match that control exactly. Against the old unwrapped raster,9,13and21channels differ around antialiased edges, with maxima5,4and10of255. This is explicitly measured compositing behavior, not a claim of old/new pixel identity. The whole deformation grid has positive Jacobian with minimum0.1057. Both arms, torso and tail each form one connected opaque component. All384 resolved smooth/paper poses retain identical part matrices and sockets.

Final geometry verifier is verify-garment-v5.mts. Earlier verifier versions exposed the strict raster issue and then two control-construction errors: duplicated clip IDs and a stale asset digest. Both are corrected in the control itself; no native validation is bypassed. An early packaging attempt ran before the verification report existed and refused; review-v2 is the completed fresh package.

## Verification and delivery record

Native/live browser verification passes49 checks across both characters, both timing styles, equipment removal, held actions, playback and mobile layout. Production verification passes28 checks: four full movie decodes plus24 sampled comparisons against native SVG. Quackster has two new1024-square24fps192-frame movies. Mator uses the exact approved source and previously rendered movies. Product runtime remains fb4b2b0016d899b5d609c1a5ed6c6414d063d997.

The focused comparison crops the real previous and final production movies, side by side, for the same8seconds. Inspect2.60and4.00seconds. The package includes original reference art, final native character/scene sources, a revised SVG at rest, all production movies, comparison and verification reports. The stable consumer hub is consumer-review-v1.html under dtp4-20260909. The portable archive and direct movies are published at the quackster-gown-volume-2026-09-11-v1 release in rodriveracom/ducktyper. Final delivery, archive round-trip, remote download, hub and full-gate evidence is retained before the implementation commit.

RULING-007 covers own-branch durability. No trunk merge, runtime change or new dependency. ProfRod and approved Mator remain retained. The operator supplies the perceptual acceptance decision for the looser garment. The broader side-view, walking, facial and equipment program retains its prior disposition; one acceptance/continuation phase remains.
