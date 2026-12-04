Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: PROFROD-SOW-342

profrod-site #315 at EXACT head 154488c91244b63775b36685271586f81d03a2c4, base 4576d989 (live re-read 07:56Z: OPEN, not draft; lane-precheck RESULT PASS; 30 files): APPROVE, with ONE pre-merge condition in the sidecar. No P0 or P1.
MANIFEST RENEWALS (Council recomputed every hash below itself at the head, from a private fetch):
- Across the three manifests only the 9 rendering-source sha fields changed: ServerMarkdown.tsx, widgets/runtime.ts and widgets/widget-modules.ts in each.
- Compute, references, fixtures, bounds, budget, data, plan and math_review are byte-identical to base.
- Every path and sha binding recomputes with 0 mismatches.
- The canonical bytes (sorted keys, JSON.stringify plus LF; checked with a one-line node canonicaliser, not repo code) equal the file bytes for all three.
- The rebound sources do not touch the compute path: one inline-math className, the consent strategy, and the figure loader's hydrate flag.
Renewed explorable-math-review/v1 records (exact bytes, one LF; keys exactly authority, compute_sha256, disposition, fixture_sha256s, manifest_sha256, schema, scope):
convolution, manifest eb91212a to 53be56f2, record sha256 a81bee2d81dca35f567060cecbbd9ed664cfd2865a7d6e6f605b70dc7cacdc3b:
{"authority":"zeocouncil","compute_sha256":"51689d3aa48c6e4cab3de346ce72ceb29250e612bc302f6ea529d977178518a6","disposition":"APPROVE","fixture_sha256s":{"fixtures/explorables/convolution-baseline-v1.json":"43496ef69ae8b88bf35a8e03e3a29ba48f73250432e1dfb95faf19cc005b2100","fixtures/explorables/convolution-edits-v1.json":"d7b5547fd62abc66c2fbc8ebf1603e7b3c5dc786dbace422cc8ef52d8a386385","fixtures/explorables/convolution-sign-v1.json":"61547bf7141ed40e6a7a296c28916ab6f22a69cd60f6fa2276a39bad08a9c803"},"manifest_sha256":"53be56f2390efdbf6eb76d0804f50f7b4e727fd1b2f1845ffed4c14808f4e13a","schema":"explorable-math-review/v1","scope":"mathematics"}
power-law-fit, manifest 7318faac to d73266c1, record sha256 70e177ca0effe5ded44da4e834d0f2124b6872daef2a4b910d9d363760195f3c:
{"authority":"zeocouncil","compute_sha256":"f8eaa3211ad98d84d70e8d105de27bb75f339983898e63b84c6c4b57076e9a18","disposition":"APPROVE","fixture_sha256s":{"fixtures/explorables/scaling-fit-reference-candidate-v2.json":"4b1f5c0c02d9f6c1d361a033339fe191701c3e90a6b1a324dc80c9a4af5dcaa6","fixtures/explorables/scaling-fit-reference-metadata-candidate-v2.json":"d11134722df3e87ebc0418d2cd647d52a66d953a0face1cf4df633a9e097e04b","fixtures/explorables/scaling-owner-inputs-v2.json":"47f6b3ac23b2372df5eb6742b81eae8500b66fadb986ae1b94485b0e40a7a584"},"manifest_sha256":"d73266c13dbb465742f34baf017eedb3ddfc0cc0845abf786fcf8f8638f910d8","schema":"explorable-math-review/v1","scope":"mathematics"}
compute-allocation, manifest ca1043c7 to 50b13c1a, record sha256 2ceee71c319aba9baa235cf235186d195af37fcf0bab7737190eec916f78d835:
{"authority":"zeocouncil","compute_sha256":"f8eaa3211ad98d84d70e8d105de27bb75f339983898e63b84c6c4b57076e9a18","disposition":"APPROVE","fixture_sha256s":{"fixtures/explorables/scaling-owner-inputs-v2.json":"47f6b3ac23b2372df5eb6742b81eae8500b66fadb986ae1b94485b0e40a7a584"},"manifest_sha256":"50b13c1a90bea84a2ee867395544f75541c02dfbba072ebc118d585ab69c8d32","schema":"explorable-math-review/v1","scope":"mathematics"}
Files: reviews/2026-10-20-profrod-site-315-{convolution-...-53be56f2, power-law-fit-...-d73266c1, compute-allocation-...-50b13c1a}.json. The old records stay bound to the old bytes. The release-binding guard script was NOT RUN by Council (repo code under review); the bytes are what it checks.
SOUND (Council agent, static):
- DS315-V1: the full 0-100% axis, no clamp, the 95% target drawn, the raster re-rendered (provenance and owners entries match).
- Consent and click-to-load: no chart on the server; click only (no hover, focus, IntersectionObserver or idle path); the lazy import only on mount; a readable failure plus reload.
- XSS: the only sink touched is a className; still KaTeX with trust false.
- Figure guards: one scoped relaxation for the 3 consent names (listed in consent.ts); new break-inside-avoid and no-raster checks with a regression test; the surface pin b7079e3f matches serverFigures.tsx at the head.
CONDITION render-evidence-at-head (unsatisfied; P2-1 and P2-2):
- figure-surfaces-v2.json's basis and the evidence REVIEW.md cite captures made before 702c4f1 and 154488c changed IntervalCoverage.tsx and JudgeResults.tsx (the axis, the compact layouts, the phone footer).
- ServerMarkdown.tsx:57 now puts inline-block max-w-full overflow-x-auto align-middle on EVERY inline formula site-wide, and nothing renders it. Baseline alignment is lost on superscripts and fractions; a vertical scrollbar is possible (display math adds overflow-y-hidden, inline does not); formulas scroll instead of wrapping.
- Satisfied by head-bound captures (both boards at 320, 390 and 1920, and one inline-math-heavy article at phone and desktop), or by a PR-body statement that the head is NOT RENDERED that names what the existing captures cover. Suggest adding overflow-y-hidden to the inline path.
P3:
(1) the desktop legend covers the low Wald tail for n 5 to 20 (it is drawn under the text); put the legend below the plot, as compact does;
(2) the 95 to 100% band is 11 px, so the target, Clopper-Pearson and Wilson merge; consider a zoom toggle;
(3) IntervalCoverage.test.tsx:442 toContain("0%") is vacuous (it also matches 50% and 100%); the y-position check at :441 is the real guard;
(4) provenance figures[375] gained an unexplained reusedFrom block (renderer bookkeeping); say so in the PR.
NOT RUN: npm install, build, vitest, the full gate, the brand gate, the trust host check, any browser render, network traces, Safari, print.
verdict/v1 for the Architect to sign: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-20-profrod-site-315-154488c9-verdict-v1.json sha256 60fc2e007287f4479ef029b7ab6588cdcdfb0cdc224ff187e7db599d76a7b89b. Sidecar: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-20-profrod-site-315-154488c9-conditions-v1.json sha256 aac715b1141c9b17bebcc9c8c556b109f176d37cfd9f51e1185c6b596a451733 (state unsatisfied until the evidence or the label lands).
