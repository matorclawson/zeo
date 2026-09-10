---
sow: articulated-production
n: 71
schema_rev: 17
project: ducktyper
status: SHIPPED
lifecycle: DESIGN-MEMO
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
done_when: Stage0 and stage1 implementation and measured review delivered with explicit
  calibration limits
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/org-zeroemployeeorg
requested_by: operator directive 2026-09-09
---

# SOW71 — Issue672 stages0 and1 delivered

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** DONE

Closes the first commission in issue672 comment5609265174, continuing SOW68–70. Engineering and review delivery are complete. Artistic acceptance remains with the operator; motion calibration remains unvalidated. The commission explicitly sequences additional-pose calibration and generalization after this milestone.

Implementation: private tools/stream-instruments/rigfit-v4 at commit6866393063958d54586eea148ea27001175533f9. It provides immutable RGBA preparation, source/crop/output maps, independent dimensions and variant frames, required-link validation, feature/template candidates, bounded assembly and variant/order search, feasible and Powell refinement, best-valid retention, atomic checkpoints, fingerprint-checked resume, native SVG/Sharp rendering, local attachment and residual evidence, controlled interventions and portable review exports. Older prototypes remain under SA_Media/rigging/issue672-20260909-v1/prototype-sources-v1 and earlier run directories remain inspectable.

The exact supplied torso.png was a neck sticker. The original bundle is untouched. A distinct sweater source from the existing authored kit repairs the input; the original fitter was run both before and after that repair. Each old solution was independently rendered through Sharp using its own prepared artwork and fitted matrices. Native IoU is0.9027 for the raw malformed baseline and0.8693 after the torso-only input repair. This prevents crediting input correction alone as algorithmic success.

All six equal-limit comparisons completed at exit0 with native reports. Each had ceilings of6000 search/objective evaluations and300 seconds, seed672 and the same prior. Feature, template and combined pools all retained identical prior-derived geometry: native IoU0.9312405, RGBA error0.0770887, all declared geometry checks passing. The normalized transparent previous assembly measures IoU0.7983182 and RGBA error0.1053691. Template search added runtime without measurable quality benefit on this reference.

Disabling joints during search yields IoU0.9678379 but fails the full head/neck attachment contract. Disabling minimum-visible-support checks yields IoU0.9544997 but hides the neck and fails the complete contract. The separately declared assembled-outline profile measures native IoU0.9534438 and RGBA error0.0606350 with valid geometry. Its inferred masks remain unapproved, and border artifacts remain visible. Native/fitting RGBA disagreement is0.000672 for preserved stickers and0.001601 for the outline experiment. None of these numbers establishes artistic equivalence or motion readiness.

Evidence:27 distinct numerical/process tests pass under the instrument Makefile, including independent two-part occluded recovery, native alpha/crop/rotation/outline checks, clipped templates, white-material safeguards, topology/bounds validation, wrong-end contact, checkpoint preservation and resume fingerprint rejection. The org make verify passes all111 existing tests and configured corpus gates. Desktop1440x1150 and mobile390x844 browser review checks pass for all six candidates, images and downloads, with no page errors or horizontal overflow. All297 archived file hashes pass. A relocated extraction resolves and hash-checks120 texture/original-source references across six rigs.

Review: /Users/rodbot/Documents/SA_Media/rigging/issue672-20260909-v1/review-v1/review.html. The fixed consumer-review-v1.html hub now links this study and ZIP while retaining every earlier motion source download. The review contains canonical/previous/fitted comparison, opacity overlay, both original-fitter baselines, attachment crops, local width/gap/contour evidence, residual legends, alternative search outcomes and downloadable PNG/SVG/JSON. No private fitter code is included in the public archive.

Published prerelease: https://github.com/rodriveracom/ducktyper/releases/tag/profrod-reference-fit-2026-09-10-v1 . Asset553748742 is profrod-reference-fit-v1.zip,58337524 bytes. Local and GitHub-reported SHA256 both equal669d9af18bb471ffcd2dfb33ebbab18993ef1957d4061357b6a942912d644bd1. Public product main remains77c33d406d41c08457dfac52d5f1313bcc1b0781; this is a review artifact, not promotion of new canonical artwork.

Next bounded decision: operator visual review of proportions, neck/shoulder continuity, cuffs/trousers and the two border policies. The preserved and assembled-outline variants are both shown; higher image scores never override geometry failures. Additional reference poses are needed to calibrate hidden pivots and validate connected motion. No GPU, mesh, generalization-rate or universal-optimum claim is made. PR669 carries the private implementation and the earlier authored-kit work.
