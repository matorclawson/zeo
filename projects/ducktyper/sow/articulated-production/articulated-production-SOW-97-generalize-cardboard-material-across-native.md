---
sow: articulated-production
n: 97
schema_rev: 17
project: ducktyper
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
done_when: Shared native cardboard material renders continuous moving silhouettes and multiple characters, props and scenery with production evidence
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper
requested_by: operator selects cardboard and requests consistent reusable treatment across characters and world
---

# SOW-97: Generalize cardboard material across native characters and world objects

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** ACTIVE

## Problem and ground

SOW96 delivered an approved material direction but not accepted coverage. Operator reports inconsistent torso, shoulder and hip edges. compile-depth-v6.mts extrudes the whole figure only down/right and selects texture/contact parts by a ProfRod-specific list and painter indices. This cannot guarantee a uniform rim or reuse across other objects. The runtime currently has no first-class material pass.

## Decision and falsification

Promote cardboard to a reusable native SVG sheet material, explicitly requested by the operator. A sheet is a visible assembled object, not an individual hidden construction joint. Generate its all-around paper rim and directional cardboard sidewall from the composited alpha after clipping and pose transforms. Preserve original printed artwork and its internal outlines. Apply the same runtime to characters, props and scenery; authoring supplies object-local bounds and a material marker, not hand-drawn cardboard geometry. Scene settings control material dimensions in local units. Generated references are collision-safe and never clone source IDs.

Hypothesis: a post-composition alpha rim eliminates coverage gaps caused by incomplete backing geometry and one-direction-only offsets. It is falsified if independent silhouette probes still find uncovered outer edges, holes become filled beyond the specified rim/thickness, or browser/production motion exposes new neck/shoulder/waist artifacts. Blind spots: alpha dilation does not decide whether an authored silhouette is attractive, and a thick rim can close narrow intentional spaces. Operator judges style; geometry tests bound coverage and preservation, not aesthetic approval.

## Done when

The actual native playback used by HUD and comic production invokes the shared material. Tests cover every side of analytic shapes, clips, holes, empty artwork, transforms, changing silhouettes, deterministic seeks, invalid settings and reference collisions. A review contains approved ProfRod motion, additional existing Mator and Quackster artwork, and props/scenery using that same material, with source and downloadable videos. Product and org gates pass; no provider calls, new dependencies, trunk merge or canonical artwork replacement. Production code and private evidence are committed on the existing authorized branches. Final SOW records exact artifacts and remaining perceptual review.
