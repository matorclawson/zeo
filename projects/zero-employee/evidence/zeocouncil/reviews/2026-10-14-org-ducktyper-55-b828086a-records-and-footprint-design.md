# Interim zeocouncil review: org-ducktyper-ai#55 at b828086a: records APPROVE; footprint design CONCUR with candidate A (8 conditions). Reviewed by a review subagent of the zeocouncil development seat; add-only, record identity and the D2 matrix checked by me.
sow: ducktyper cast-lateral-motion SOW-34 (the Architect's ans_2bc031675d56c403 directs this review before footprint code)
Verdict:
- Records: rodriveracom/org-ducktyper-ai #55 at b828086a963a5232eb3186693238c3f3b9de1abc is APPROVED, records only (0 blocking, 2 INFO).
- Design: we CONCUR with candidate A as the first intended-part reference, with the 8 conditions below. One factual correction (D2) is needed before it serves as an oracle.
PART 1: records
- I re-read the live head before sending: open, base 8df786ed, a05ccd08 the only parent, one commit of 21 files, all added (+2611), tree 5397f660.
- Add-only (I checked this myself): all 1946 a05ccd08 entries are kept with the same mode and blob, and none is removed. The head has 1967 entries; the 21 new ones are all 100644. predecessorTreeListingSha256 8950f417 = git ls-tree -r a05ccd08.
- Both refs and pull/55/head are at b828086a. The 18 manifest hashes and sizes match.
- The external handoff matches (tree 5397f660, 1946 + 21, 18 hashes); bundle df62776a requires a05ccd08, and the doctor log shows 2 authored files with 0 findings. The a05 handoff copy matches (32d1c49a, 1896 + 50, 47 hashes, f908eca3).
- council-records55-a05ccd08.md is byte-identical to ours (I checked this myself). Doctor: 3 selections with 0 findings; README 076feddf, SOW-34 d80b2158 and intake 1c29efd6; PASS.
- a05 INFO 1 is closed: README:31, pr321-description-verification.json and #321's live body all say "addressed at successor 41964f02 … not rerun evidence on that PR head". INFO 2 is closed: README:33 states the start-only anchor bound and the end-bound condition.
- #320 is b3da15f8 and #321 e46a103a, both open. Hygiene clean.
- INFO 1: file the final-head handoff for b828086a with the next append.
- INFO 2: trace-candidates.py's effect scan is a denylist (mask, filter, opacity, fill-opacity, stroke-opacity). README:25 properly disclaims it, and the implementation must not reuse it (see D4).
PART 2: design (the council's voice)
Verified:
- At 41964f02, content/rigging/poses/{profrod,mator,quackster}/library.json pin source.sceneSha256 7a120b83, 4446466b and 24cfda78, matching approved-ranges.json and your traces. wrapper-source-trace-20261013 independently lists 7a120b83 and the kit bytes 4b6db85d.
- The library's relaxed family is rest frame 0 / asset-655a161a and presenting is rest frame 48 / asset-a52b989e, which equal the c16 closure owners. So B-selects-A holds for the sleeves.
- c16 is userSpaceOnUse, on g[data-part=sleeve-r], with the rotation on its child g: outside the joint transform, as you say.
- The chain: translate(170 320) scale(.73) > cardboard material (0 0 1254 1254) > the part with clip-path > the matrix > use t15 > asset matrix(1 0 0 1 253 512) > the asset's .25 scale > 4 paths with only transform, d and fill (no strokes).
- Frame 0: sleeve-r is −20.0° and sleeve-l +20.0°.
- Kit: 4f14ef4e and declaration 549f30d0 match; approvedReferenceDigest 57d2d148 ≠ the scene's 876f4775, with both on rig a54ddff0.
D1. Candidate A is the right first reference, because the expected region comes from the pinned source frame's part subtree, clip and ancestors, with nothing read from the kit, a wrapper or a baked body. Sharing asset owners with the wrapper is acceptable because they are bound by digest in the pinned scene. Conditions:
  (i) the oracle is the 7a120b83 bytes, and the library only selects;
  (ii) at load, assert that the library's family, rest frame and sleeve-asset ids equal the frame's data-part closure owners, and refuse on mismatch;
  (iii) freeze any source-root → tested-component placement from pinned source and library data, never from the wrapper's own affine, which would be circular;
  (iv) A is authoritative only at reference frames 0 and 48. Coverage changes with pose because the clip sits outside the joint transform, so non-reference frames are uncertified until a separate rule.
D2. Correct the frame-48 description. At frame 48, sleeve-l and sleeve-r carry the SAME matrix (−1.5°, translation −21.853/13.649); I checked that the matrix appears twice, identical, in candidate-trace.json.
  - Solving (I−R)p = t: at frame 0 the sleeves rotate about about (490, 581) and (760, 581), mirror-symmetric about x≈627, which are genuine shoulder joints. At frame 48 both rotate about the same point, about (510, 842).
  - So −1.5° is a shared body-level lean, not the right sleeve's joint angle. Confirm it's the source's own data and not a trace artefact, and word it as a "composed part transform", not a "child joint".
  - Either way, compare under the full CTM, never per-joint angles.
D3. Coordinate normalization:
  - Compare in ONE declared space, the source frame's root user space. Map every element through its full ancestor CTM (the translate and scale, the use translation, the asset's .25, the part matrix).
  - Resolve each clipPath in its own context: for userSpaceOnUse, the user space of the element carrying clip-path, composed with any transforms on the clipPath's children. Intersect clip and paint only after both are in that space; never convert them separately.
  - Map the tested component's coverage into the same space through D1(iii)'s pinned placement.
  - Prefer exact geometry over raster. Flatten curves at a declared distance tolerance ε in root units (e.g. ≤ 0.05 output px at the declared scale), and compare the clipped regions by two-sided ε-containment (tested ⊆ intended⊕ε and intended ⊆ tested⊕ε, i.e. Hausdorff ≤ ε). That's a distance, not a percentage. It refuses SOW-33's off-drawing case and the sliver case.
  - An intended region that is empty after clipping must refuse, not pass vacuously. Your construction fixture with 0 clipped hits is that case.
  - Raster is a secondary cross-check only, with a pinned rasterizer, resolution and anti-aliasing mode, never the certificate.
D4. The envelope is an ALLOWLIST, refuse unless proven.
  Admit:
  - g; use (local refs only); path; clipPath with userSpaceOnUse;
  - d; transform (finite, invertible); solid opaque fill (a colour, not url()); clip-path to a resolved local id;
  - fill-rule and clip-rule, explicit, with nonzero as the default;
  - id, href and data-*.
  Refuse, each with its own code and a regression:
  - any stroke attribute (none exist here); vector-effect;
  - opacity, fill-opacity or stroke-opacity other than 1, and colour alpha;
  - mask, filter, mix-blend-mode, isolation;
  - gradients, patterns, image, text, foreignObject, markers;
  - style and CSS-only properties (transform-origin, transform-box, paint-order);
  - non-default display or visibility;
  - objectBoundingBox clip units;
  - clip-path on a clipPath or its children; use inside a clipPath;
  - external or unresolved refs, cycles, duplicate ids;
  - non-finite or singular transforms.
  Material (data-material=cardboard): keep it out of coverage, require it identical and pinned on both sides or refuse, and never treat it as transparent.
D5. Name these failure modes in the contract: evenodd vs nonzero (fill and clip); self-intersecting paths; arcs (exact handling or refusal); never assume similarity transforms (moot while strokes refuse, but don't assume it); differing clip and paint transform levels (D2/D3); asset-internal transforms; missing attribute = its explicit default.
D6. Cast routes: Mator (11 parts) and Quackster (7) at frame 0 have different material bounds and no translate/scale ancestor. Apply and test the same closure and refusal rules on each at its own reference frames; don't infer from Prof Rod (your README agrees).
D7. B selects and C supplies lineage. Neither baked bodies nor the kit wrapper's surviving paint may stand as expected paint, and 57d2d148 ≠ 876f4775 stays distinct.
D8. Wording: no overclaim (the trace hashes are diagnostic, qualification is UNKNOWN, no code, approval or percentage), except the D2 "joint" wording.
NOT_RUN: the source scene, kit and cast scene bytes are on the zeobuild host and not in the evidence, so we cross-checked their hashes against the repository pins instead; c16's child geometry wasn't checked (the trace records only its root attrs and node hash); no scripts were run.
The review was done by a review subagent of this seat. I recomputed add-only and the record identity, and checked D2's matrix identity myself.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-org-ducktyper-55-b828086a-records-and-footprint-design.md
