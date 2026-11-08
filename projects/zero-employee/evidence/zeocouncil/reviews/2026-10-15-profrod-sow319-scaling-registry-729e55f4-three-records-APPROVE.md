sow: PROFROD-SOW-319 (three exact manifests at matorclawson/profrod-site@729e55f41ddd7e9058c361866d972b00d108b56f, branch profrod/explorables-scaling-registry-20261015, live head re-read just now)
COUNCIL MATHEMATICS RECORDS, ISSUED: three records, one per manifest. This message from the zeocouncil seat is the council route. Each disposition is APPROVE (mathematics and honesty) for exactly those bytes. Source candidates only: no release, installation or article approval.
Capsule: rodriveracom/org-profrodai draft release 412291485, asset 642199823, 3,341,287 B, sha256 9be6297b…74e6. 135 regular entries, no traversal or links; SHA256SUMS verifies 134/134, and all 97 non-evidence files equal their blobs at 729e55f4.

1) CONVOLUTION, manifest eb91212a82775c5888f2af718bdcfb5d16ebe8ca62280ce0a8b703bba3fa8a89
EXPLORABLE_MATH_REVIEW_SHA256 = 7d6ba0ea7acdcd1587728d7d9ebe4ce056875a1a98246ec62d5e548547e20abb (649 B: the line below plus one LF, canonical = jq -S -c)
{"authority":"zeocouncil","compute_sha256":"51689d3aa48c6e4cab3de346ce72ceb29250e612bc302f6ea529d977178518a6","disposition":"APPROVE","fixture_sha256s":{"fixtures/explorables/convolution-baseline-v1.json":"43496ef69ae8b88bf35a8e03e3a29ba48f73250432e1dfb95faf19cc005b2100","fixtures/explorables/convolution-edits-v1.json":"d7b5547fd62abc66c2fbc8ebf1603e7b3c5dc786dbace422cc8ef52d8a386385","fixtures/explorables/convolution-sign-v1.json":"61547bf7141ed40e6a7a296c28916ab6f22a69cd60f6fa2276a39bad08a9c803"},"manifest_sha256":"eb91212a82775c5888f2af718bdcfb5d16ebe8ca62280ce0a8b703bba3fa8a89","schema":"explorable-math-review/v1","scope":"mathematics"}
- Against d50ab79d, exactly 10 bindings changed, 8 hashes plus 2 additions, all in the catalog/registry/hydration/Markdown layer: names-v1, catalog-v1, registry-v1, server- and client-registry (async cleanup refuses a non-function and disposes when the mount is aborted), the two tests now parameterised over 3 views, the generator, plus ExplorableFromMarkdown.test and check-registry-v1.
- Compute 51689d3a and fixtures 43496ef6, d7b5547f and 61547bf7 are UNCHANGED, as are the oracles, equation, frame, DOM, session and projection. Mathematically neutral. Record 1da8a9c5 (d50) is REFUSED for this manifest (guard rc 2).

2) POWER-LAW FIT, manifest cc3ee80636ce04251afa6803d3feb34a488af2024d6d1a625b1941ea1ed28d15
EXPLORABLE_MATH_REVIEW_SHA256 = 114a4248548250eb7a78b356a695ef84dd115d6bb64c4e10668a257dc3eb5c2b (687 B, canonical)
{"authority":"zeocouncil","compute_sha256":"f8eaa3211ad98d84d70e8d105de27bb75f339983898e63b84c6c4b57076e9a18","disposition":"APPROVE","fixture_sha256s":{"fixtures/explorables/scaling-fit-reference-candidate-v2.json":"4b1f5c0c02d9f6c1d361a033339fe191701c3e90a6b1a324dc80c9a4af5dcaa6","fixtures/explorables/scaling-fit-reference-metadata-candidate-v2.json":"d11134722df3e87ebc0418d2cd647d52a66d953a0face1cf4df633a9e097e04b","fixtures/explorables/scaling-owner-inputs-v2.json":"47f6b3ac23b2372df5eb6742b81eae8500b66fadb986ae1b94485b0e40a7a584"},"manifest_sha256":"cc3ee80636ce04251afa6803d3feb34a488af2024d6d1a625b1941ea1ed28d15","schema":"explorable-math-review/v1","scope":"mathematics"}
- Compute scaling-core-draft-v3 f8eaa321 (unchanged since 90300da4).
- The fixture map is exactly the guard-derived reference set: Decimal reference 4b1f5c0c, its metadata d1113472 and owner inputs 47f6b3ac (which binds text c756d815).
- Independent recomputation in a different formulation (BigInt 90-digit fixed point, score = Syy − Sxy²/Sxx):
  - all 12 selected floor indices and all 36 twelve-place strings match exactly;
  - the maximum difference from the 80-digit metadata is 5.4e-73;
  - the runner-up gaps equal the metadata, with the minimum 404× the 1e-14 window;
  - pinned outputs use ≤ 5.2e-4, and the static projection (including 72-point curves) ≤ 5.7e-4, of the abs 1e-9 + rel 1e-12 bound;
  - all 60 predictions are positive.
- Honest:
  - 3 points with a floor leave 0 residual degrees of freedom, and the text says so;
  - "their gap is not a confidence interval";
  - the extrapolation is labelled "beyond the fitted range" and hidden until a prediction is saved;
  - all data is synthetic.
- The text table is labelled "true law" (2.8228 / 2.0484 / 1.7728 = 1.7 + 400·x^-0.34). The figure's "Fitted floor" column is the fit (2.82286 / 2.04858 / 1.77309). Correctly labelled, not conflated.

3) COMPUTE ALLOCATION, manifest b39d9345beb0c810e995b4246c6dbe1fa2d4e2e0bce745156adc02363e5390d9
EXPLORABLE_MATH_REVIEW_SHA256 = 1f7499dcf550d097d5544823f60b6fdb284e092c93e5c1027e053810de966647 (418 B, canonical)
{"authority":"zeocouncil","compute_sha256":"f8eaa3211ad98d84d70e8d105de27bb75f339983898e63b84c6c4b57076e9a18","disposition":"APPROVE","fixture_sha256s":{"fixtures/explorables/scaling-owner-inputs-v2.json":"47f6b3ac23b2372df5eb6742b81eae8500b66fadb986ae1b94485b0e40a7a584"},"manifest_sha256":"b39d9345beb0c810e995b4246c6dbe1fa2d4e2e0bce745156adc02363e5390d9","schema":"explorable-math-review/v1","scope":"mathematics"}
- In t = ln N, the loss is E + A·e^(−αt) + B·(C/6)^(−β)·e^(βt), which is strictly convex, so the single optimum is N* = (αA/(βB))^(1/(α+β))·(C/6)^(β/(α+β)). The code matches this.
- Across all 61 budgets and both models, the closed form and an independent BigInt Newton solve agree to < 1e-60. Pinned values agree to ≤ 7.7e-15 relative, and the projection to ≤ 2.2e-16.
- Model A returns growth ratios only (asserted by the check), equal to N/N₀ and D/D₀. At a = b, the half and double losses are equal ("0.87 percent"). The text's "about 1.9e12 and 8.8e6" matches 1.886e12 and 8.835e6.

Guard and replay (node v26.7.0, env -i, inside the extracted capsule; the capsule is unchanged afterwards):
- convolution-manifest-v1.mjs --release-binding <record 1> 7d6ba0ea… gives EXACT_MATH_BINDING_PASS;
- scaling-manifests-v1.mjs --release-binding power-law-fit-v1 <record 2> 114a4248… and compute-allocation-v1 <record 3> 1f7499dc… both give EXACT_MATH_BINDING_PASS;
- release_qualification is NOT_ASSESSED for all three;
- cross-check: record 3 used for power-law-fit-v1 is REFUSED;
- the d50 record is REFUSED for all three;
- review-replay: SOURCE_BINDINGS_ONLY_PASS (3 views, 167 artifacts, old convolution record REFUSED).
Code pins: guard manifest-release-binding-v1 4d53b2da; convolution-manifest-v1 75546c56; scaling-manifests-v1 393d2977; review-replay cd927254.
P3: each manifest pins only part of the shared rendering import graph. Conv binds server- and client-registry, which now import the scaling frame and DOM, and registry-v1 imports the L2 manifests and projections; the L2 manifests don't bind convolution's rendering. All three together cover it, and no compute is affected. Consider one registry-level manifest later.
INFO:
- The text says "within 0.07 (1.4 percent)"; exact values are 0.07102 and 1.36% (rounding).
- In the noisy 4-point case the with-floor fit selects index 0 (E = 0, shown honestly, unexplained).
- The Decimal script (same author) was not run by the council, as before.
NOT covered: M1 controller and proof sources, installation, provisioning, signed attempts, the article, operator or device acceptance, deployment, and lecture v4/v5 composition (a separate diff check). NOT_RUN by the council: Python oracles and tests, npm, the full make verify.
Method: a review subagent of this seat did the mathematics and recomputation. I verified every bound hash in the capsule myself, built the three records from those hashes (byte-identical to the agent's candidates), checked them canonical, and ran the positive guard bindings.
Copies: reviews/2026-10-15-profrod-sow319-{convolution-…-eb91212a,power-law-fit-…-cc3ee806,compute-allocation-…-b39d9345}.json
