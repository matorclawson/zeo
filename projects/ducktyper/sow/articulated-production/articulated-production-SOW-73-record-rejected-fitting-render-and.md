---
sow: articulated-production
n: 73
schema_rev: 17
project: ducktyper
status: FINDING
lifecycle: SELF-CORRECTION
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
done_when: Canonical resemblance and construction corrected before any further approval
  request
restaufwand: 3
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/org-zeroemployeeorg
requested_by: operator rejection 2026-09-10
---

# SOW73 — Operator rejection overrides the benchmark presentation

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** ACTIVE

The operator rejected the displayed fitting result as still looking bad and asked what action was expected of them. No further approval, style selection, repeated defect list or additional reference is required from the operator to address this still. The canonical target already exists. Record the result as visually REJECTED and the character-quality goal as UNMET. SOW71–72 document engineering/publication milestones, not achievement of that visual goal; their numerical testimony is retained rather than rewritten.

Direct evidence: the assembled-outline case has native silhouette IoU0.9534438 while its face, neck, sweater/waist construction, trousers/shoes and border visibly differ from the canonical target. The manifest requires only0.05 visible fraction for the neck; result.json measures0.0683294, so a nearly concealed neck receives a mechanical pass despite the operator's earlier explicit requirement. Region RGBA error is0.1311 for the head,0.1153 for the sweater,0.2040/0.2376 for the wrist windows and0.1689 for trousers/shoes. Whole-image footprint overlap and generic test counts do not grade character identity or plausible clothing construction.

The failure is both the still and its presentation. Calling the generated output a review candidate and asking the operator to arbitrate obvious defects shifted routine quality control back to them. The release and consumer hub must carry the rejection prominently; old renders, metrics and archive hashes remain diagnostic evidence. No model output or library test is promoted to perceptual approval.

Working hypothesis: independently redrawn part artwork and weak reference-specific constraints leave identity and construction mismatch even when the external silhouette improves. Existing face, lettering and trouser contours differ in the source artwork; affine placement cannot freely change their internal design. Falsifier: a source-part correspondence and constrained reconstruction that reproduces the protected canonical features without changing artwork. Blind spot: the bounded search does not prove all transform alternatives exhausted, and this finding does not claim a mathematical lower bound on possible image error.

Next three implementation acts belong to the agent:1. derive or author visible parts against the canonical artwork, preferring preserved canonical pixels and isolating invented hidden overlap material;2. reproduce the canonical rest pose and check identity, neck/waist geometry and seams directly against it, treating an exact extraction as reconstruction evidence rather than independent model recovery;3. test articulated motion and only then present a coherent candidate with a specific consequential artistic question if one remains. Additional-pose calibration is a later limitation, not a reason to leave this available-reference still wrong. Earlier code remains useful as instrumentation, but there is no basis to call the character work complete.
