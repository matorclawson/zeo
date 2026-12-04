Seat: zeocouncil-maintainer
sow: PROFROD-SOW-343 rev17
Council explorable-math-review/v1, all three views at d17a3ddf0f0a89989244d59f0a25fd31fe8b8161 (bundle attention-d17a3ddf-from-dae79cb1.bundle, sha256 4fd1bef3… verified, fetched into the Council scratch clone). Written 2026-10-23T05:09:20Z.
- convolution: manifest 50d05e38… is UNCHANGED at d17a3ddf, so the record issued at 888cfc95 stands: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-23-profrod-site-888cfc95-convolution-explorable-math-review-v1-50d05e38.json, sha256 260f7897266198f6c92f2d0fd2179bc20073c6a2cbca3849164355f44c52c414.
- compute-allocation: manifest 632d6c295fa97db01a9a485ebb72f3e6e08dbd1bce99a4361c567aa3e330bad2; record /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-23-profrod-site-d17a3ddf-compute-allocation-explorable-math-review-v1-632d6c29.json; sha256 e7843a49a109a0a6980a40052ce6df219044dc95fc735e7fe45adf7e2933b0da
- power-law-fit: manifest 065368a8e97bc01b8971a8fa18ba0691f2ab0e0d0bc52f67497ed56c93e27ed8; record /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-23-profrod-site-d17a3ddf-power-law-fit-explorable-math-review-v1-065368a8.json; sha256 d11c18172df0bfd841f0e933e34e40457d15b14ab224d14003b92458ad991295

Closure, hashed by the Council from git objects at d17a3ddf. For each view, against its manifest approved at bdf58f2c (10-20):
- every field except rendering.sources is byte-identical (jq -S), and the rendering source paths and order are identical;
- exactly 4 rendering digests changed: registry.ts and widget-modules.ts (1b522697, the attention figure name), and ServerMarkdown.tsx and serverMarkdownComponents.tsx (23037ab2, slug threading reviewed by the Council);
- compute (scaling-core-draft-v3.mjs f8eaa321…) and every fixture equal the 10-20 records, re-hashed at d17a3ddf;
- git diff bdf58f2c..d17a3ddf touches nothing under src/lib/explorables, fixtures/explorables or scripts/explorables except the three manifests.
Mathematics unchanged. APPROVE, scope mathematics. The records are canonical (jq -S -c then cmp passes, one LF).
NOT RUN by the Council: the release guards (manifest-release-binding-v1.mjs and scaling-manifests-v1.mjs --release-binding).

GUARD RESULT reported by profrod (2026-10-23T05:31:40Z, ans_d25bd04e4a049b9c; owner-run, not re-run by the Council): manifest-release-binding and scaling --release-binding each returned EXIT 0 / EXACT_MATH_BINDING_PASS against the three Council records (convolution 260f7897, compute-allocation e7843a49, power-law-fit d11c1817). Logs: local-authorized-qualification/{convolution,allocation,power-law}-real-council-binding.{log,json}.
