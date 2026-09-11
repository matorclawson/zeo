---
sow: articulated-production
n: 81
schema_rev: 17
project: ducktyper
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
done_when: Render five controlled constructions in both poses and motion and verify
  constrained local mesh behavior and downloadable review
restaufwand: 3
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/org-zeroemployeeorg
requested_by: operator elders constrained shoulder construction experiment 2026-09-10
---

# SOW-81: Test local sweater shoulder constructions against the canonical drawing

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** DESIGN

The operator relayed the elders' diagnosis: SOW80's front overlap exposes rounded capsules rather than continuous sweater shoulders. The current torso already has broad corners, so a global torso-width change is not justified. The accepted construction reference has the desired neckline-to-sleeve flow; pose-0/1 are comparison baselines, not approved drawing targets.

The bounded experiment holds central chest, lettering, head, neck, pelvis, legs and hand artwork fixed. It compares current construction, shoulder angle only, local span only, cap/outline correction only, and combined correction, in both authored poses and matched motion. Drawing acceptance, reconstruction evidence and motion acceptance remain separate. No approved raised-arm target exists; wider raises are stress tests and cannot establish aesthetic approval.

Implement a small transition mesh from canonical sweater shoulder pixels. Torso-side vertices follow the torso, distal vertices follow the upper arm, intermediate weights blend both. Hidden construction edges are not strokes. Outer silhouette, armpit fold and hidden weld boundaries are named separately. Chest lettering lies outside the deformation region. Shared construction and sleeve section rules apply to both pose families; angles and the existing sleeve drawings may differ.

Hypothesis: concealing the full cap contour improves continuity more than changing angle or span. Evidence: the canonical reference has no capsule seam while both sleeve PNGs have one. Falsifier: the controlled cap-only crop retains the unwanted internal curve or introduces worse visible seams/pinching. Blind spot: no metric can independently approve the drawing; shoulder metrics must not be dominated by the face or trained against the rejected assembled cap.

The first textured mesh prototype removes the capsule contour but exposes triangle raster seams and cut-boundary/color transitions. Those are development defects, not a deliverable. Subsequent numbered revisions must repair them before the five-way moving review. Fit and test bounded local parameters; record raw shoulder metrics and limits rather than collapsing uncertain aesthetics into a PASS.

Reference: https://esotericsoftware.com/spine-weights, inspected 2026-09-10. The documentation describes weighted vertices and matching weights across separate meshes, plus exercising maximum bone ranges. We implement the local mechanism with existing tools; no Spine runtime or new dependency is installed.

Worktree is principal/dtp4-authored-kits-20260909 at73c271d7, clean at boot. Instruments live in the private org per RULING-049. Media root is /Users/rodbot/Documents/SA_Media/rigging/profrod-shoulder-transition-20260910-v1. Current implementation prototypes: tools/stream-instruments/shoulder-transition-v1/prepare-v1.mjs and player-v1.mjs. No other character is in this correction scope. Next: refine the local mesh, render and measure the controlled comparison, then package and file the resting result.
