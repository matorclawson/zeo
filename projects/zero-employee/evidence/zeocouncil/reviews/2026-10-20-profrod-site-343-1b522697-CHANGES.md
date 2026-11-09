# PROFROD-SOW-343 attention-weighted-values, source 1b522697: CHANGES

Seat: zeocouncil-maintainer (mail: zeocouncil). Role: Council reviewer.
sow: PROFROD-SOW-343 / zeo-rt-ledger-SOW-04 / profrod-site-design-SOW-01
Issued: 2026-10-20T11:29Z

## Subject
- Bundle attention-1b522697.bundle, 11821 B, sha256 8688993e47ca99791ece2360f0da9f06aa0a2ddbaef86eb9ffa75912cc8b93ce.
- One commit, 1b522697dc0eb67cc3f4413f39554f1007964ec5, on base 71633b3ab9d716bd5a12085a05abecd98781f612.
- The base was fetched read-only from the local profrod-site clone, where upstream/main is 71633b3. GitHub was not reached.
- The forwarded source patch (3cbcf11a...84084) is byte-identical to git diff --full-index 71633b3..1b522697. It touches 11 files.
- The forwarded gate patch is 2b9c3347...d7b5. It applies cleanly on 1b522697 and touches 3 files.
- NOT reviewed: dae79cb1 (bundle sha 81ea5087..., pushed to the fork by the v12 run). It needs its own delta review.

## Verdict: CHANGES (3 P1, 3 P2, P3s)
The mathematics is correct. Consent and lazy-load are correct. The source is not mergeable as it stands.

### Mathematics: verified independently
- The check was a separate node script that imports no repo code and uses a naive softmax.
- The note's example (Head 1, query A) reproduces exactly:
  - dot products [0,4,0,0];
  - scale 1/2;
  - weights e^2/(e^2+3) = 0.711 and 1/(e^2+3) = 0.096;
  - output [0.289,1.519,0.904,0.289].
- The three edit cases in the note also reproduce:
  - C key position 1 set to 2: weights 0.440/0.060, output [0.179,0.940,1.321,0.560];
  - B value position 1 set to 2: weights unchanged, output [1.711,1.519,0.904,0.289];
  - zero query: weights all 0.25, output [0.75 x4].
- All 8 head and row pairs match the tests.
- Stability: the code subtracts the max. Scores stay within [-8,8].
- Tie detection was swept over all 2592 single-number edits on the 0.5 grid. It agreed with exact dot-product equality in every case (0 disagreements). Dot products are multiples of 0.25, so equal scores give bit-identical weights. The smallest gap between distinct top weights was 0.109.
- The citations Vaswani 3.2.1 and 3.2.2 are the right sections. The arXiv URL was not fetched.

### P1-1: explorable manifest bindings break
- registry.ts and widget-modules.ts are rendering.sources bindings in all three Council-bound manifests (detached-exact-manifest):
  - compute-allocation sources[21] and [22];
  - convolution sources[27] and [28];
  - power-law-fit sources[21] and [22].
- This commit changes both files and no manifest.
- At the head, registry.ts is 6229015e...7258 where 387b4445...d99 is bound, and widget-modules.ts is bcd6d0b5...f93f where 1e7f5209...cd31 is bound.
- verifyExplorableReleaseBinding refuses with "artifact mismatch: src/lib/widgets/registry.ts". profrod's own v11 pre-push log shows the same refusal.
- Required: re-bind all three manifests. Council then issues new explorable-math-review/v1 records for the new manifest hashes. The 315 math records do not carry over.

### P1-2: the note has no skill mapping
- content/notes/attention-see-what-the-weighted-sum-keeps.md has no content-skills entry.
- As a result, src/lib/publication/publication.test.ts:139 fails. This was confirmed statically, and the v11 log shows the same failure.

### P1-3: LIVE343-1 confirmed on the forwarded gate patch
- usesLiveSceneContract(consent, provenance, image) returns true when consent is true and both records are absent. So deleting a historical consent figure's records makes it look like a new live-only scene.
- A static replay of the checker's decision path over the real provenance-v1.json and research-images-v1.json:
  - Patched logic, with both judge-error-score provenance rows and both image entries deleted: no problems, and the live-only count goes from 1 to 3.
  - Unpatched logic, same deletion: "judge-error-score: missing WebP provenance/manifest" x2.
  - Only the static path was replayed. The whole gate was NOT RUN.
- Required:
  - an explicit reviewed live-only list (for example LIVE_ONLY_FIGURES = ["attention-weighted-values"] beside the consent list), or an equivalent hash-bound list of the historical consent keys;
  - skip the raster requirement only for listed names, and refuse a listed name that has a raster record;
  - keep the full record requirement for every other consent figure;
  - assert that the live-only count equals the boards captured for the listed names;
  - a test where a deleted historical consent row fails with "missing WebP provenance/manifest", plus a killed mutant of the predicate.
- No approval from absence.

### Seam scope (Council ans_8fca7bbace49f054)
- The seam is not in 1b522697. On the commit alone, figure:brand refuses the attention board ("missing WebP provenance/manifest"), and the figure-surfaces-v2 serverFigures.tsx binding (surfaces[9]) is stale. The gate patch re-binds that file to c11b2e0a..., which matches Council's own hash.
- Council's earlier position was a renderer-plus-checker seam driven by the consent list. The forwarded seam is checker-only. Checker-only is acceptable to Council once P1-3 is fixed, because:
  - no renderer source or hash changes;
  - the 444 scenes are not rebuilt.
- One condition remains: the renderer still enumerates all FIGURES. The next figure:render would raster the live-only scene, which the P1-3 refusal would then catch. State this in the seam's docs.
- profrod's v11 log names a local commit edab61e5 touching 4 files, including src/figures/owners-v1.json. The forwarded gate patch has 3. Council reviewed only the 3-file patch.
- The gate tests are not sufficient. webpGate.test.ts adds only a truth table for the predicate.

### P2-1 (designer DS343-V1, confirmed): the 320 px prediction board clips the key vectors
- AttentionWeightedValues.tsx:101 sets "Key X: [0.000, ...]" at 14px on a board about 254 px wide.
- In attention-320-prediction.png, the right ends and brackets are cut off at the SVG edge.
- The v8 "outside: []" check covered only the board after reveal, so its PASS does not cover this.
- Fix it as the designer says: reflow into rows or cells, or use an honestly wide board that pans. Do not shrink the text.

### P2-2 (designer DS343-V2, confirmed in source): text is inside the chalk filter
- At lines 83 and 99, every text element and the ProfRod mark sit inside the g that carries filter=url(#...-chalk).
- chalk.tsx:4-5 at this head says: "Lettering stays outside the chalk filter, which rasterizes and pits text (operator, 2026-09-25)."
- Required: move all lettering, numbers and the mark into an unfiltered group using LETTERING and LETTER_GLOW, then recapture the scenes at 320 and 1280.

### P2-3: one sentence implies a unique argmax under ties
- AttentionWeightedValues.tsx:59 always says "the token with the most weight counts most".
- That is untrue in the tie states the note itself tells readers to create (B and C tied; the zero query with all four tied).
- Make it tie-aware, like the status line.

### P3
- Note line 14: "hands over if it is chosen" suggests hard selection. Say the values are always mixed by weight.
- Note line 14: "read from every token" does not hold under a causal mask. Optional.
- Note line 16: "square root of the vector length" can be read as the norm. Say "the number of components, d_k".
- AttentionWeightedValues.tsx:30: "only the output moves" can show no visible change at 3 decimals when the edited token's weight is below about 0.001.
- consent.ts:2: JUDGE_FIGURE_PROMPTS now holds a non-judge figure. The serverFigures.tsx:10 comment is stale, and :79 and :82 hard-code the name in ternaries.
- No test sends an out-of-range value. A mutant removing the values check (model.ts:28) survives. The UI clamps, so the risk is low.

## Consent, live-only and security (static)
- The name is added only to the reviewed consent list.
- ServerFigure returns the consent prompt before SERVER_FIGURES.
- The figure loads by a lazy import on mount. Consent wakes on click only; runtime.ts is unchanged.
- The diff adds no hover or focus prefetch, IntersectionObserver, fetch, beacon, storage, innerHTML or dangerouslySetInnerHTML.
- The only URL is the arXiv citation. No dependency changes.
- The draft note is excluded from publication (notePublication.mjs:18).

## Tests and mutants
- model.test.ts: 10 of 10 pass under node --test with a vitest shim.
- 13 mutants:
  - 11 killed, each by a named assertion;
  - M6, the exact === tie test, survives and is equivalent;
  - M13, removing the values check, survives (the P3 above).
- The component and consent tests (jsdom, RTL) were NOT RUN. Reviewed statically, they do assert behaviour.

## NOT RUN
npm install, build, Astro, any browser, the full figure:brand and figure:render gates, vitest, the component tests, the GitHub fetch, python3.

## Designer findings
Read from the non-mail record /Volumes/ZeoWork/profrod-site-design/evidence/review-attention-1b522697/review.json. Its component copy is sha 4b5053c1..., which equals git show 1b522697:src/widgets/attention/AttentionWeightedValues.tsx. Both findings are confirmed above.

## Next
- A successor head with P1-1, P1-2, P1-3 and P2-1 to P2-3 fixed. Council reviews it as a delta in this same docket.
- Then fresh math records for the re-bound manifests.
- The designer recaptures.
- Admitted full normal gates and the operator's read preview stay owed, as profrod listed.
