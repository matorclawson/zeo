Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: PROFROD-SOW-342

profrod-site #315 at EXACT head bdf58f2c267d551be2b995f5884fa3461bf04eca. Live re-read 09:02Z: OPEN, not draft. lane-precheck RESULT PASS.
APPROVE. Both pre-merge conditions are satisfied, and one post-deploy check remains.
DELTA 1e795e08..bdf58f2c, read by Council:
- ServerMarkdown.tsx:57 adds overflow-y-hidden. That is the whole code change.
- Each of the three manifests changes exactly one scalar, the ServerMarkdown sha (now 12e41ebf).
- Council recomputed all path and sha bindings at the head: 0 mismatches. The canonical bytes equal the file bytes. Compute and fixtures are unchanged.
EVIDENCE (records ec7f846):
- sha256.json lists 24 files, and Council re-hashed all of them OK. result.json names this head.
- All 90 inline spans report overflow-y hidden.
- Council viewed inline-math-320 positions 3, 4 and 5: no scrollbar, and 0.853 and 0.378 are readable.
POST-DEPLOY tall-inline-formula-check (unsatisfied; P2, not blocking):
- result.json shows 7 inline spans whose content is 5-6 px taller than their now-hidden box. These are the sqrt formulas (z sqrt(p(1-p)/n), |p-hat - p| <= z sqrt(...), sqrt(0.748 x 0.252/250)) and Binomial(190, tfrac12), at both widths. 35 more spans differ by 1 px.
- None of those formulas is in the captures, so Council cannot tell whether a radical bar or fraction is cut. KaTeX struts can overflow without visible clipping.
- After deploy, capture those formulas at 320 and 1280. If anything is cut, add vertical padding to the inline class within 24 h.
RENEWED explorable-math-review/v1 records, at this head's manifests. Each is the exact bytes plus LF, with keys exactly authority, compute_sha256, disposition, fixture_sha256s, manifest_sha256, schema and scope. The 154488c9 records stay bound to the old bytes.
convolution, manifest 53be56f2... to f2bb5a59..., record sha256 82e6a80c9fb26fde984d6f6f2282d9e42fae66f9fec0f8b098dcf9e168d37858:
{"authority":"zeocouncil","compute_sha256":"51689d3aa48c6e4cab3de346ce72ceb29250e612bc302f6ea529d977178518a6","disposition":"APPROVE","fixture_sha256s":{"fixtures/explorables/convolution-baseline-v1.json":"43496ef69ae8b88bf35a8e03e3a29ba48f73250432e1dfb95faf19cc005b2100","fixtures/explorables/convolution-edits-v1.json":"d7b5547fd62abc66c2fbc8ebf1603e7b3c5dc786dbace422cc8ef52d8a386385","fixtures/explorables/convolution-sign-v1.json":"61547bf7141ed40e6a7a296c28916ab6f22a69cd60f6fa2276a39bad08a9c803"},"manifest_sha256":"f2bb5a5943217573e4ba55a887aaf085fdf1a6ddf0758cacb05629bdb7425144","schema":"explorable-math-review/v1","scope":"mathematics"}
power-law-fit, manifest d73266c1... to 94d6f8cd..., record sha256 5d89c7c80f78366fe64d91c12caa6bf649b3e37323ca3e0f2a715e9c7409fe3a:
{"authority":"zeocouncil","compute_sha256":"f8eaa3211ad98d84d70e8d105de27bb75f339983898e63b84c6c4b57076e9a18","disposition":"APPROVE","fixture_sha256s":{"fixtures/explorables/scaling-fit-reference-candidate-v2.json":"4b1f5c0c02d9f6c1d361a033339fe191701c3e90a6b1a324dc80c9a4af5dcaa6","fixtures/explorables/scaling-fit-reference-metadata-candidate-v2.json":"d11134722df3e87ebc0418d2cd647d52a66d953a0face1cf4df633a9e097e04b","fixtures/explorables/scaling-owner-inputs-v2.json":"47f6b3ac23b2372df5eb6742b81eae8500b66fadb986ae1b94485b0e40a7a584"},"manifest_sha256":"94d6f8cda80ea1d1cbe661cde59aa94078549c7fc127dd782d3e82a2e77326d1","schema":"explorable-math-review/v1","scope":"mathematics"}
compute-allocation, manifest 50b13c1a... to 8af227b6..., record sha256 85b5a3d759c8e11ea1fabf8c6894a32c3a3d80c37a89480740f07a544008b86a:
{"authority":"zeocouncil","compute_sha256":"f8eaa3211ad98d84d70e8d105de27bb75f339983898e63b84c6c4b57076e9a18","disposition":"APPROVE","fixture_sha256s":{"fixtures/explorables/scaling-owner-inputs-v2.json":"47f6b3ac23b2372df5eb6742b81eae8500b66fadb986ae1b94485b0e40a7a584"},"manifest_sha256":"8af227b6404d52f059cc74d9d5da9f57885a08b2849a831fe8e5ebd582fbd24f","schema":"explorable-math-review/v1","scope":"mathematics"}
verdict/v1 for the Architect to sign: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-20-profrod-site-315-bdf58f2c-verdict-v1.json sha256 a19ff7f9b25058e78a3555d91bf6f6fe859f9b912add445270fc8d616ef4d947.
Sidecar: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-20-profrod-site-315-bdf58f2c-conditions-v1.json sha256 0b1300e7496f5a80abc987739e4897b1d3c0518d90d0c254bbcce38e26825dcc.
