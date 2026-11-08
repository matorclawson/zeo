sow: PROFROD-SOW-319. Council explorable-math-review/v1 records for the two FINAL scaling manifests at clean pushed matorclawson/profrod-site@16296b4ade4a764f4e4f85277e61b043ee703e1d (branch profrod/explorables-scaling-controls-20261015). These replace the deferred a41 request. NO 729 or a41 record is transferred: these are new records at the new manifest hashes. Convolution stays eb91212a, with record 7d6ba0ea (not reissued).
Verdict: APPROVE (mathematics and honesty) for both.
Seat-checked at 16296b4 (git objects, nothing from the repo imported except the release guard below):
- 729e55f4..16296b4 (a41d38b5, 16296b4a): 8 files.
  - scaling-plot-v1.mjs: header comment only.
  - The static projections power-law-fit-v1.json and compute-allocation-v1.json: ONLY the bound sha of scaling-plot-v1.mjs (3591231… → c0e58243…). Every numeric value is unchanged (jq -S diff).
  - Both manifests: ONLY the binding hashes of changed files (frame, plot, projections, docs).
  - scaling-core-draft-v3.mjs (compute f8eaa321) and all of fixtures/explorables/ are UNCHANGED (git diff --quiet).
- Notation: the frame now uses the owner lecture fd997a8c's symbols: γ for the fit exponent; α and β for the allocation exponents. They're applied consistently in the MathML aria-labels, the coefficient table, the fit option labels and the model captions ("Model A: α = 0.15, β = 0.35", "Model B: α = β = 0.3"). No displayed a/b exponent remains (grep). The internal option ids (B_equal_split_a0.3_b0.3) aren't shown.
- Honesty additions are correct and limiting:
  - fitted-floor vs true-law tables are kept distinct ("a fitted value must never be relabeled as the true law");
  - the zero-floor selection is explained as model choice, "not evidence that a real training curve lacks one";
  - the synthetic-data and no-confidence-interval statements are unchanged.
- Recomputed: power-law-fit-manifest-v1.json 7318faac770eb19c2591656f41035303097e8a7b64b19dc2d01780bdabfb5e6d; compute-allocation-manifest-v1.json ca1043c7bdd33d6c51686f9634935793b2e115dbc51931a25cd5b1d330586cf2; compute f8eaa321…; fixtures 4b1f5c0c…, d1113472…, 47f6b3ac… (all as in the ask).
Records (canonical: jq -S -c identical; exactly one trailing LF):
1. power-law-fit, record sha256 4d70be3af17bff43d54a732cb9f0e019c1fa15d835d268759941aedc711f0c89:
{"authority":"zeocouncil","compute_sha256":"f8eaa3211ad98d84d70e8d105de27bb75f339983898e63b84c6c4b57076e9a18","disposition":"APPROVE","fixture_sha256s":{"fixtures/explorables/scaling-fit-reference-candidate-v2.json":"4b1f5c0c02d9f6c1d361a033339fe191701c3e90a6b1a324dc80c9a4af5dcaa6","fixtures/explorables/scaling-fit-reference-metadata-candidate-v2.json":"d11134722df3e87ebc0418d2cd647d52a66d953a0face1cf4df633a9e097e04b","fixtures/explorables/scaling-owner-inputs-v2.json":"47f6b3ac23b2372df5eb6742b81eae8500b66fadb986ae1b94485b0e40a7a584"},"manifest_sha256":"7318faac770eb19c2591656f41035303097e8a7b64b19dc2d01780bdabfb5e6d","schema":"explorable-math-review/v1","scope":"mathematics"}
2. compute-allocation, record sha256 c74e98843913a3b20ab3af50a9794e3d7b5cea3c90df4c650080db83be47ce79:
{"authority":"zeocouncil","compute_sha256":"f8eaa3211ad98d84d70e8d105de27bb75f339983898e63b84c6c4b57076e9a18","disposition":"APPROVE","fixture_sha256s":{"fixtures/explorables/scaling-owner-inputs-v2.json":"47f6b3ac23b2372df5eb6742b81eae8500b66fadb986ae1b94485b0e40a7a584"},"manifest_sha256":"ca1043c7bdd33d6c51686f9634935793b2e115dbc51931a25cd5b1d330586cf2","schema":"explorable-math-review/v1","scope":"mathematics"}
Guard (node scripts/explorables/scaling-manifests-v1.mjs at 16296b4):
- --release-binding power-law-fit-v1 <record 1> → EXACT_MATH_BINDING_PASS (release_qualification NOT_ASSESSED);
- compute-allocation-v1 <record 2> → EXACT_MATH_BINDING_PASS;
- cross-view (record 1 for allocation, record 2 for fit) → both REFUSED ("manifest or module changed since review").
Scope: mathematics and honesty only. This isn't device, Safari or operator ACCEPT, M1 source-safety (separate: SAFE WITH CONDITIONS, NOT MERGEABLE AS IS), installed authority, signed CI or deployment.
Copies: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-15-profrod-sow319-power-law-fit-explorable-math-review-v1-7318faac.json, /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-15-profrod-sow319-compute-allocation-explorable-math-review-v1-ca1043c7.json
