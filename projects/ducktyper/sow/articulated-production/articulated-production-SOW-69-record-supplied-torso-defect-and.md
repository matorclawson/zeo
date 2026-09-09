---
sow: articulated-production
n: 69
schema_rev: 17
project: ducktyper
status: PROGRESS
lifecycle: SELF-CORRECTION
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
done_when: Complete stage0 and stage1 comparative fits with native reports, equal-budget
  ablations, independent acceptance fixtures and reproducible delivery
restaufwand: 5
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/org-zeroemployeeorg
requested_by: operator directive 2026-09-09
---

# SOW69 — Grounded input repair and fitting corrections

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** ACTIVE

Continues SOW68. The exact supplied rigfit.zip has an additional defect omitted from the elders audit: kit/torso.png, hash 6e1e33e119cf5e96d369fae9b74a02983ae4060e9a590ccbfdc78c203e243dcd, is the new neck sticker. Direct image inspection confirms it; the red sweater is absent from the attachment. Keep the bundle unchanged. case/package.json introduces a separately named torso-sweater-v1.png copied from the already-authored sleeve-free torso, hash f70fd102857b891ed92dae2c331da7f6386cdaf30398af00c4250efb746343ea, and models the neck and belt as distinct slots. input-repair.json records provenance. No reference pixels changed and no new art generated.

The unmodified baseline completed on the actual supplied reference. Its reported silhouette loss about 0.098 coexists with a visibly malformed body built from oversized legs. This demonstrates the failure of whole-image silhouette alone; raw baseline remains inspectable under original-baseline. The first corrected prototype also admitted a hand at the shoulder because its painted-contact test did not localize the attachment. Its result remains explicitly no_valid_candidate, not accepted.

Stage-zero tests pass alpha source-over at fractional edges, preservation of white/disconnected support, crop transforms, nonredundant scales, missing anchors, cycles, hash mismatch, empty targets and censored template search. Native SVG/Sharp parity on the first fit measures premultiplied RGBA MAE 0.000720 and silhouette overlap 0.99967. This validates renderer parity for that sample, not fitted anatomy.

Version2 imports the existing assembly through exact source hashes as a declared uncertain prior, preserves per-variant coordinate frames, adds local attachment-region validity, and keeps prior calibration distinct from image evidence. All parts receive bounded per-slot Powell blocks; the prior global fifty-parameter call exhausted its local budget before reaching later wrists. Complete valid candidates are retained separately from lower-loss invalid alternatives. Existing prior geometry passes all declared joint/visibility/shape gates before fitting.

Remaining: inspect version2 search results, recover independent known-transform fixtures, compare feature/template/combined and visibility/joint ablations under equal limits, render through native backend, quantify original and repaired baseline effects, export matrices/diagnostics/review, run repository gate, commit and publish. Multiview calibration, deformation meshes and GPU throughput remain later stages under the adopted issue sequence, not claims of this milestone. All decisions and findings to this point are filed in this chain.
