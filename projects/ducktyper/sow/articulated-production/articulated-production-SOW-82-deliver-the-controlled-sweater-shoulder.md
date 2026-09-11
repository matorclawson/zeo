---
sow: articulated-production
n: 82
schema_rev: 17
project: ducktyper
status: SHIPPED
lifecycle: DESIGN-MEMO
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
done_when: The five construction review and videos are delivered with passing local
  mesh and browser checks and separate visual acceptance
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/org-zeroemployeeorg
requested_by: operator elders controlled shoulder construction experiment 2026-09-10
---

# SOW-82: Deliver the controlled sweater shoulder experiment

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** SHIPPED

Completes SOW81's controlled experiment, charter commit549f29cb, following the operator-relayed elders' diagnosis. SOW80 changed overlap ownership but retained rounded capsule shoulders. The new result is a review candidate, not approved production character artwork. Drawing and motion remain PENDING_OPERATOR; the assembled pose PNGs were never fitting targets.

## Delivered construction and comparison

Five variants share the character, two authored pose families and timeline: current, angle only, local shoulder span only, cap/outline only, and combined. Angle opens the upper arms7degrees. Span translates anchors12 canonical pixels outward and carries the hands with the arms; it does not globally widen the torso. Combined uses those same offsets plus the local transition. Cap-only preserves every original bone matrix, wrist behavior and drawing substitution time.

Each shoulder has eleven vertices and eleven triangles. Its torso-side anchors follow the chest, its distal weld follows the upper arm, and intermediate vertices blend their influence. The canonical reference supplies outer-shoulder landmarks and the connected sleeve cross-section. Source sleeve width is fixed per side across the two pose bindings; the distal authored drawings still have different widths and each binding meets its own drawing. This is explicitly not a claim that all rendered sleeve widths are identical.

The final shoulder surface is code-authored shaded mesh geometry, with red colors sampled from the existing torso/sleeves. The canonical shoulder raster remains a diagnostic and geometric source; it is not the final patch texture. Copying its entire stroke pattern retained inappropriate internal edges. The renderer therefore distinguishes the outer shoulder contour, the armpit boundary, a short clothing seam and hidden chest/distal construction edges. The torso alpha mask conceals boundary portions covered by the chest. Central lettering is outside the deformation region. Original head, neck, hands, lower-body and chest textures are unchanged.

The implementation follows the two-bone weighting mechanism described in https://esotericsoftware.com/spine-weights, inspected2026-09-10, using existing project tools. No Spine runtime, new dependency or full-character image generation was introduced. Source generation prompts from earlier approved anatomy remain in the package.

## Bounded fitting and failure corrections

The joint search evaluates891 combinations of three local weights, shared across both sides, both pose families, and cap-only/combined motion at eight times. It excludes area ratios below0.1, then minimizes mean squared log area change. There are109 feasible candidates. Selected weights: armpit0.85, upper interior0.75, lower interior0.4. This solves mechanical feasibility, not visual preference. It cannot approve a drawing through reconstruction error.

Two paid failures narrowed the method. The initial source-section scan took min/max over every painted hit and included detached torso paint across the armpit gap. The corrected probe retains the connected interval nearest the arm axis; canonical sleeve sections are98.50 and97.00 pixels, rather than the contaminated wider span. Independently bounded section checks cover this specific failure. Subdivision combined with nonlinear vertex weighting then folded triangles under some motions. The final eleven-triangle topology and joint weight fit avoid those folds. Earlier prepare/player/fit versions and the first candidate remain development history, not current supported entry points.

Verifier-v1 used a screen strip above y420 as a proxy for the head. It failed on323 channel differences belonging to changed shoulder backing outside the head, at screen x618–638/y416–419; lower-body differences were zero. Verifier-v2 checks the actual opaque head-paint footprint and an independently specified neck region. It records1490886 head-pixel samples with zero changes, zero neck errors and zero lower-body errors. The failed report remains preserved. This is an instrument correction, not a relaxation of head preservation.

## Verification and diagnostic limits

All44 current implementation checks pass. The772 cap/combined, paper/smooth motion states include unfit intermediate times: no inverted or collapsed triangles, area ratios0.209655–1.529504, all transition vertices in frame. The chest/lettering region and designated transition interiors pass independent raster checks. The current column actually reproduces the previous renderer. Every live variant selector, both hold controls, mobile layout, twelve browser/native frame comparisons, source links and all eight complete24fps/192-frame/eight-second video decodes pass.

The wider raise adds up to55degrees and is labeled as an unapproved stress test. It has zero inverted triangles and minimum area ratio0.322298, but no approved raised-arm drawing exists. Noninversion does not certify convincing folds, width transitions or material behavior.

Shoulder crops are scored explicitly. Construction-pose silhouette IoU is0.97845 for current capsules and0.96655 for cap-only: the undesired construction scores slightly higher, demonstrating why overlap is not the aesthetic verdict. The posed dark-stroke ROI counts242 pixels for the current presentation shoulder and zero for cap-only. That fixed ROI misses some relaxed cap outlines and cannot replace labeled edge semantics. Contour second differences and interior coverage are likewise diagnostics. The operator must judge the continuous shoulder drawing, reconstruction fidelity and moving contour separately; no aggregate score silently selects a visual winner.

The configured org gate and all JavaScript syntax checks pass; full log and file list are recorded in evidence. Proof machinery stays in the private org under RULING-049. Current entry points are prepare-v6.mjs, fit-v2.mjs, player-v7.mjs, export-v2.mjs, verify-v2.mjs and verify-delivery-v1.mjs under tools/stream-instruments/shoulder-transition-v1. README revision1 documents reproduction and rejected prototypes.

## Delivery and resting state

Local review: /Users/rodbot/Documents/SA_Media/rigging/profrod-shoulder-transition-20260910-v1/candidate-v2/index.html. Five shoulder choices feed two synchronized live views. Both-pose thumbnails, paper/smooth controls, the canonical source, measurements and eight downloadable videos are included. The stable consumer-review-v1.html leads with the new study and six working links; backup is consumer-review-before-shoulder-constructions-v1.html. The actual browser ZIP download matches local bytes and hub navigation reaches the running study.

Archive: profrod-shoulder-constructions-v1.zip,96 members,36989794bytes, SHA256 d1fb076ad3f2a7e77212f0f33936b688a5db06f4269165502200e68bccb39d89. Every archived member and CRC were checked. It includes source artwork/prompts, transparent parts, reviewed baseline kit, local shoulder model, reusable runtime, fitting evidence, measurements and all videos. Private review release: https://github.com/rodriveracom/ducktyper/releases/tag/profrod-shoulder-constructions-2026-09-10-v1, targeting existing product main77c33d406d41c08457dfac52d5f1313bcc1b0781. Authenticated re-download byte verification accompanies this SOW.

The corrected two-pose rig and experiment remain on draft PR675. Own-branch durability push follows standing RULING-007. No main merge, production deployment or visual approval is asserted. The next operator review is whether cap-only or combined has the desired continuous sweater drawing and whether its armpit/shoulder transition remains convincing in motion. All decisions and findings this session are filed in the SOW chain: yes.
