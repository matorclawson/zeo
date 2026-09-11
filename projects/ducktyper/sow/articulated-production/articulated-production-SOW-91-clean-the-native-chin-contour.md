---
sow: articulated-production
n: 91
schema_rev: 17
project: ducktyper
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
done_when: Local native chin fringe is removed with smooth contour continuity and full motion preservation evidence
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/org-zeroemployeeorg
requested_by: operator reports screen-right chin fringe at 2.88 seconds in native SVG review
---

# SOW-91: Clean the native chin contour at the collar

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** DESIGN

The operator calls the native conversion perfect and identifies one remaining local defect: black fringe on the screen-right chin near the D at2.88seconds. Treat this as acceptance of the broader native direction, with this contour correction still requested. Existing org worktree is clean at aadef901; product dependency checkout is clean at ducktyper@9d9b7a00. Continue the same own branches and preserve every previously delivered artifact.

Direct inspection of frame69 and isolated original/vector head crops shows lower-right black projections in the source alpha edge and corresponding traced projections in head.svg. Hypothesis: source fringe is retained outside the currently concealed neck region, not a motion timing defect. It would be falsified if removing that local head edge leaves the projection in the assembled frame; backing and head/collar occlusion are the blind spot. The existing head clip reaches canonical x718,y517 and then drops vertically, exposing the source fringe immediately outside it.

Author a small smooth extension of the chin contour inside the native head asset, aligned with the existing contour endpoint and tangent. Keep other assets and all compiled frame commands byte-identical. No provider call, raster blur, whole-character regeneration or generic renderer change is needed. Compare the precise reported frame plus both full motion cycles; assert changes remain within the transformed head-edge region and that the waist retains its proven gap coverage.

Deliver a new native kit, actual HUD videos and comic frame69 through the existing production path, plus a synchronized previous/corrected neck comparison starting at2.88seconds and source downloads. File exact changes and evidence in the next SOW, run the org gate and use RULING-007 own-branch durability. The approved original native ZIP remains immutable as the comparison reference.
