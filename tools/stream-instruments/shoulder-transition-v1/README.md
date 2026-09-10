# ProfRod local shoulder construction study

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Doctrine:** CLAUDE.md Rev17 · **Revision:** 2.

SOW81 follows the elders' diagnosis: SOW80's front overlap exposed a capsule-shaped cut edge. This study compares current, angle-only, local-span-only, cap/outline-only and combined constructions. The accepted source supplies shoulder landmarks and the canonical sleeve section. The assembled poses are comparison baselines, not drawing targets.

The current chain is prepare-v6, fit-v2, player-v8, export-v3 and verify-v3. SOW83 adds verify-fill-v2, review-fill-v2 and verify-fill-review-v1. All earlier numbered modules are rejected development history, not alternate supported entry points. Their outputs remain in SA_Media. Run with the existing Node24, Sharp and Playwright dependency checkout; no package installation or Spine runtime is required.

```sh
node prepare-v6.mjs PRODUCT BASELINE_REVIEW NEW_SOURCE_BUILD
node fit-v2.mjs NEW_SOURCE_BUILD NEW_FITTED_BUILD
node export-v3.mjs PRODUCT NEW_FITTED_BUILD BASELINE_REVIEW NEW_DELIVERY
node verify-v3.mjs PRODUCT BASELINE_REVIEW NEW_FITTED_BUILD NEW_DELIVERY NEW_REPORT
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

SOW83 preserves the operator-preferred cap/outline drawing and fixes excessive torso clipping: player-v8 retains the original torso below canonical y620, previously y690. The shader, mesh weights and bone matrices are unchanged. The original dark armpit outline as well as cloth paint must be retained; a red-only material detector missed the old white slits. Verify-fill-v2 uses eroded original opaque red OR dark paint in canonical y630–800, sweeps768 frames across cap/combined and paper/smooth, and requires the previous renderer to fail while the correction passes. Verify-fill-v1 is retained as a failed negative-control experiment.

Review-fill-v1 first copies the preceding cap movie; review-fill-v2 verifies that copy and emits the current fill-review-v2.html plus corrected per-family pivot measurements. It uses node.pivot rather than the part-level fallback, which differs for presentation wrists. The earlier review and coordinates remain history. The current review offers synchronized prior/corrected motion, corrected cap/combined, actual240px width, source MP4s, and measured anchor/pixel-difference overlays. Verify-fill-review-v1 checks both browser columns against native rendering at pose transitions and held-out times.

FTP-SC was evaluated from Yang et al.2018, sections2–4 and6, following the operator's pointer. It operates on vector strokes, establishes correspondence and supports interpolation; hidden artwork and ambiguous topology still require authoring. Our shoulder landmarks already have identities. A future local contour interpolation experiment can use that correspondence directly, with explicit silhouette, fold and visibility semantics. This renderer does not implement FTP-SC, and its torso coverage fix does not depend on it. Research and limits are filed in SOW83.
