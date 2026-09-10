# ProfRod local shoulder construction study

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Doctrine:** CLAUDE.md Rev17 · **Revision:** 1.

SOW81 follows the elders' diagnosis: SOW80's front overlap exposed a capsule-shaped cut edge. This study compares current, angle-only, local-span-only, cap/outline-only and combined constructions. The accepted source supplies shoulder landmarks and the canonical sleeve section. The assembled poses are comparison baselines, not drawing targets.

The current chain is prepare-v6, fit-v2, player-v7, export-v2 and verify-v2. All earlier numbered modules are rejected development history, not alternate supported entry points. Their outputs remain in SA_Media. Run with the existing Node24, Sharp and Playwright dependency checkout; no package installation or Spine runtime is required.

```sh
node prepare-v6.mjs PRODUCT BASELINE_REVIEW NEW_SOURCE_BUILD
node fit-v2.mjs NEW_SOURCE_BUILD NEW_FITTED_BUILD
node export-v2.mjs PRODUCT NEW_FITTED_BUILD BASELINE_REVIEW NEW_DELIVERY
node verify-v2.mjs PRODUCT BASELINE_REVIEW NEW_FITTED_BUILD NEW_DELIVERY NEW_REPORT
```

All build/output paths must be new. The baseline kit hash is pinned to SOW80. The verifier adds a unique wrong-source fixture, measurements and diagnostic frames; reruns require a fresh copied build/delivery or a new numbered verifier.

Each shoulder has eleven vertices and eleven triangles. Torso-side anchors follow the torso, the distal edge follows the arm, and intermediate vertices use two-bone weights. Three weights are shared across both sides and pose families. An 891-point bounded search considers cap-only and combined motion at eight sample times. It rejects nonpositive or sub0.1 area ratios, then minimizes mean squared log area change. The selected weights are armpit0.85, upper interior0.75 and lower interior0.4. The independent exit sweep includes772 style/variant/time states and the extended raise. This is a mechanical fit, not an aesthetic optimizer or trained generative model.

The final surface is a code-authored shaded mesh with a continuous outer shoulder curve. Colors were sampled from existing red torso/sleeve paint. The canonical raster is used for geometry and cross-section evidence; `canonical-shoulder-paint.png` is retained as a diagnostic from the textured prototype and is not the final rendered surface. Copying every original black stroke reproduced unwanted seams, so the final renderer distinguishes the outer contour, visible armpit boundary, short clothing seam and hidden chest/distal welds. A torso alpha mask hides boundary portions covered by the chest. Central lettering is excluded from deformation. The original head, neck, hands and lower-body textures remain unchanged.

The angle study opens both arms7degrees. The span study translates shoulder anchors12 canonical pixels outward and carries the hands with the arms; it does not widen the whole torso. The combined study applies those same two changes and the transition mesh. Cap-only preserves all original bone matrices. Source sleeve width is shared; per-pose bindings meet the actual distal drawings, whose widths still differ. No global limb/cuff rescaling is hidden in the fit.

The source section probe must choose the connected paint interval containing the arm axis. A full min/max scan also captured a detached torso interval across the armpit gap and corrupted the fit. The validator independently limits the canonical sleeve section and its inner endpoint. Subdivided nonlinear weights also folded some triangles; the final eleven-triangle mesh and joint fit avoid those inversions. These are recorded failures, not silently accepted results.

Metrics are deliberately separate. Construction-pose shoulder IoU uses bounded crops against the canonical reference. Posed dark-stroke counts, contour second differences, painted interior samples and area ratios are diagnostics. The fixed stroke ROI misses some relaxed cap outlines and cannot substitute for labeled edge semantics or operator eyes. The current capsules score slightly higher silhouette IoU than the cap correction, illustrating why silhouette overlap cannot select the desired drawing. Wider raises have no approved pose target even when they remain mechanically noninverting.

Verifier-v1's head screen-strip assertion included a handful of changed shoulder-backing pixels outside the head. Verifier-v2 uses the actual opaque head-paint footprint and a separately specified neck rectangle; lower-body and chest checks remain. The failed report is retained alongside the corrected test's report.

The offline review uses the same SVG command renderer as native exports. IDs are scoped per live view. Five selector controls, two pose holds, paper/smooth timing, source links, mobile layout, twelve browser/native snapshots and all eight full video decodes are verified. Packaging adds the ZIP and a browser-download check. Drawing and motion acceptance remain PENDING_OPERATOR.

The local weights follow the mechanism described in [Spine's weights documentation](https://esotericsoftware.com/spine-weights), inspected2026-09-10: multiple bones influence vertices; weights can be matched across attachments, and extreme ranges should be exercised. This implementation uses existing project tools rather than importing Spine.
