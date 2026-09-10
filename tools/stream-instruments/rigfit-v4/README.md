<!-- Doctrine: CLAUDE.md Rev17 · Created 2026-09-10 · Stage0/1 delivery -->
# Reference-conditioned cutout fitting

Private instrument for [issue672](https://github.com/rodriveracom/org-zeroemployeeorg/issues/672), implementing the final discussion's first commission: corrected inputs/rendering and an actual ProfRod image fit. The solver returns image geometry, measured failures and portable transforms. It does not calibrate a motion rig from one still.

The supplied `torso.png` is a neck sticker. Input preparation preserves the original bundle and introduces the existing sleeveless sweater under a separate filename. The earlier assembly is imported through exact artwork hashes as an uncertain construction prior. It is never called ground-truth annotation.

## Run and verify

The tested isolated environment is `/Users/rodbot/Documents/SA_Media/rigging/issue672-20260909-v1/.venv`. Numerical dependencies are pinned in `requirements-v1.txt`; Sharp and Playwright come from the existing DuckTyper checkout. The native adapter currently uses the provisioned matormini Node24 path. Exported SVGs and transforms are portable and do not need that environment.

```sh
make -C tools/stream-instruments/rigfit-v4 verify PYTHON=/path/to/rigfit-venv/bin/python
/path/to/rigfit-venv/bin/python tools/stream-instruments/rigfit-v4/cli-v3.py PACKAGE_JSON KIT_DIRECTORY REFERENCE_PNG NEW_OUTPUT_DIRECTORY --mode combined --evaluations 6000 --seconds 300
/path/to/rigfit-venv/bin/python tools/stream-instruments/rigfit-v4/report-v2.py OUTPUT_DIRECTORY DUCKTYPER_CHECKOUT
```

Use `--resume PREVIOUS_OUTPUT/checkpoint.json` with the same immutable inputs to continue from a saved candidate. Source, target and package fingerprints must match. A new output directory is required; earlier results are never overwritten. `cli-v3.py` adds resume validation, finite/bounded priors, implementation hashes and a typed target record. The equal-budget experiment used `cli-v2.py`; both call the same version4 numerical search. Version3 conservatively reports `insufficient_evidence` when artistic thresholds are unavailable; older experiment records use `outside_tolerance` with an explicit acceptance-withheld explanation. Neither accepts the image.

`benchmark-v1.py MEDIA_ROOT DUCKTYPER_CHECKOUT` reproduces the six comparisons after input preparation. `evidence-v1.py` re-renders both original-fitter solutions independently and measures attachment regions. `package-review-v1.py` exports the offline review, artwork, manifests and matrices; it excludes private instrument source. The input case builders are purpose-specific recon adapters, not general anatomy inference. Their prior/source paths are recorded in the media input manifests.

The root org gate additionally runs with the existing corpus Python environment. The numerical gate is separate because the org corpus otherwise uses stdlib tooling and its existing pytest environment.

## Measurements

See `measured-profrod-v1.json` for full native metrics, runtime and peak resident memory. All six runs completed with exit0, under the same 6000-evaluation / 300-second limits, seed672, and the same construction prior. Reporting is outside the optimization budget. Actual search use was4275–5568 evaluations and90.5–131.1 seconds. The512MiB setting bounds the estimated template workspace, not the entire Python process; measured peak RSS was566–597MB including interpreter, decoded artwork and native-resolution evaluation.

| Result | Native silhouette IoU | Native RGBA error | Full geometry contract |
|---|---:|---:|---|
| Existing transparent assembly, normalized |0.7983|0.1054|Construction prior|
| Original fitter, supplied kit |0.9027|0.0777|Not certified; malformed input|
| Original fitter, torso file repaired |0.8693|0.0739|Not certified|
| Feature, template, or combined |0.9312|0.0771|Pass|
| Joint constraints removed during search |0.9678|0.0600|Fail: head and neck attachment regions|
| Minimum visibility removed during search |0.9545|0.0656|Fail: neck hidden|
| Separate assembled-outline profile |0.9534|0.0606|Pass; inferred masks remain unapproved|

Feature, template and combined search retained exactly the same prior-derived geometry. Template search costs more on this reference and demonstrated no quality benefit here. This is evidence for keeping its contribution optional, not evidence that it never helps other characters. Ablations are scored against the original complete contract after fitting. Better silhouette scores do not rescue failed joints or invisible required parts.

The raw opaque preview includes a floor shadow. Its corner-background normalization is reported separately from the transparent construction prior; the latter gives the cleaner geometry comparison. Original-fitter transforms and its prepared masks are re-rendered through Sharp with correct alpha. This independently measures the original solution, not a rerun under a corrected objective.

## Contracts and limits

- RGBA source bytes remain immutable. Default preprocessing preserves white material, holes, disconnected support and crop translations. Optional exterior-connected white-border inference is a frozen, separately versioned hypothesis. It refuses large material erasure. The union-outline profile has a declared hole policy and native parity tests; actual inferred masks still show border artifacts and require visual review.
- Canonical units use reference foreground height. Independent log-width/log-height remove redundant scale degrees of freedom. Every variant has its own source/crop/frame maps and attachment hints. SVG transforms include the pixel-center conversion; exports retain original-image transforms as well as prepared texture transforms.
- SIFT proposals require inliers, spread and bounded geometry. Padded contour/color templates permit clipping and equal-canvas cases. Diverse candidates, a bounded assembly beam, legal variant/order changes and geometry refits keep early proposals revisable.
- Continuous search uses bounded per-slot Powell and feasible local/subtree trials. Visibility is recomputed after each render. Best valid candidates survive pruning and budget exhaustion; checkpoints are atomic. The schedule can finish without numerical convergence. Every optimizer exit and actual budget is retained.
- Painted contact is necessary but insufficient: attachment-region error uses local joint widths. Required missing metadata fails explicitly. Shape and slot-specific visibility checks remain independent of image loss. Attachment reports include local gaps, cross-section width mismatch and contour discrepancy with uncertainty; these are not calibrated hinge locations.
- Residuals locate disagreement. Controlled small geometric and discrete trials report measured effects. A plateau does not prove an asset is irreparable. Remaining facial, neck, sweater, trouser and border discrepancies are visible in the review; no global optimum or artistic equivalence is claimed.
- Independent fixtures cover white/disconnected material, half-alpha source-over, large rotations, original/crop maps, clipped templates, a two-part occluded recovery without priors, missing anchors, invalid graphs, bounds, wrong-end contact, checkpoint recovery and fingerprint rejection. Synthetic tests have separate analytic or Sharp generation paths. The current corpus has one real character and no held-out real pose set.

Shared multi-pose calibration, forward-kinematic pose fitting, deformation meshes, character-separated evaluation and GPU throughput are the specification's later stages. They remain gated by additional pose evidence and are not implied by this milestone's geometry pass.

Earlier experimental source directories1–3 remain under `MEDIA_ROOT/prototype-sources-v1`; their failed and interrupted output directories remain in place. Version4 is the maintained private source for this benchmark. [PROVEN-v1.md](PROVEN-v1.md), verification-v1.json and SOW71 record the tested commit and artifact hashes.
