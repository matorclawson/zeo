---
sow: articulated-production
n: 70
schema_rev: 17
project: ducktyper
status: PROGRESS
lifecycle: DESIGN-MEMO
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
done_when: Complete comparative runs, native evidence, portable review and gated delivery
restaufwand: 3
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/org-zeroemployeeorg
requested_by: operator directive 2026-09-09
---

# SOW70 — Measured constrained fitting and remaining delivery

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** ACTIVE

Continues SOW69 under issue672 stages0 and1. The interrupted version2 run left no result or live process. Version3 adds atomic intermediate checkpoints and retains valid candidates separately through beam pruning. The complete existing assembly prior is saved before registration. Every retained hypothesis is evaluated in a common coordinate frame, with final native-resolution evaluation. Budget exhaustion retains the best valid candidate; local Powell exhaustion is recorded separately from completion of the search schedule.

The first completed constrained run used 5228 evaluations and 121.94 seconds under limits of 6000 evaluations and300 seconds. Native silhouette IoU is0.9312405; premultiplied RGBA error is0.0770887. Native-versus-fitting error is0.00067215 and silhouette overlap0.999696. All declared connection, visibility, clipping and shape gates pass. These are geometry and raster evidence; no image is artistically accepted and no motion pivot is calibrated.

Twenty-three stage-zero tests now pass. Independent array-slice targets recover a two-part partly occluded assembly without construction priors. Native SVG verifies fractional source-over, large rotation and crop mapping, and a union outline without an internal overlap seam. Separate probes cover equal-canvas clipped templates, interrupted-budget prior retention, white-material protection and rejection of a hand touching the wrong end of its sleeve. One test originally requested removal of over35percent of a sticker; the guard correctly refused it. The corrected fixture uses a thin decorative border and separately asserts refusal for a white body.

Version4 adds an explicit experimental assembled-outline policy with fixed inferred exterior-border masks and a declared internal-hole rule. It remains separate from the preserved-sticker baseline and does not mutate source artwork. Local joint measurements describe cross-section width mismatch and contour error; they do not infer hidden pivots. The raw supplied baseline and a torso-only repaired baseline are retained separately to distinguish input repair from fitting improvements.

The equal-limit benchmark is running feature, template and combined candidates, removal of joint constraints during search, removal of minimum-visible-support constraints during search, and a separate outline-policy experiment. Every ablation is assessed afterward using the full original acceptance contract. Feature and combined runs so far reach exactly the same native geometry, from the declared construction prior; template registration has not yet demonstrated additional value on this reference. Each run records seed, commands, limits, actual evaluations, runtime, optimizer exits and diagnostic alternatives.

Remaining three acts: finish and enumerate benchmark outcomes; assemble portable native transforms, joint crops, residuals, transparent and opaque preview comparisons and review downloads; run numerical and repository gates, commit code and publish the reviewable candidate. No production canonical art is replaced. SOW71 will record the final resting disposition and publication hashes.
