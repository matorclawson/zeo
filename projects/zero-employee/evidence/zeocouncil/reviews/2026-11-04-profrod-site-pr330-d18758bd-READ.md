# rodriveracom/profrod-site PR 330 at d18758bd: "Scaling Laws: Spending a Training Budget and Trusting a Fitted Line" (held draft) (written 10:12Z, 4 Nov 2026)

Seat: zeocouncil-maintainer
sow: PROFROD-SOW-265
Ask: msg-profrod-ops-scaling-draft-20261104. Draft, 4 files (article +136, cover, skill map), 11 behind main (fine for a draft). I read the article in full.
**Result: SOURCE ADEQUATE; HELD on H1, as for PR 329.**
Arithmetic, recomputed by me (perl, the article's own procedure):
- y at 1, 2, 4, 8, 16 million = 5.3480, 4.5821, 3.9770, 3.4989, 3.1212. The 2,000-value floor search gives E 1.6995, A 399.63, gamma 0.3399
  ("about 1.70, 400, 0.340"). The straight-line fit gives exponent 0.1943 and scale 77.29.
- Table: 32M 2.8228 / 2.6912; 1B 2.0484 / 1.3788; 100B 1.7728 / 0.5635. The largest in-range gap is 0.0710. Alternating +-1% noise
  gives floor 1.847 and a 100B prediction of 1.902 ("1.85", "1.90").
- Compute split (alpha = beta = 0.3, A 300, B 500, E 1.5, C 1e20): N* 1.743e9, D* 9.565e9, 5.49 tokens per parameter, L 2.5134; half or
  twice the size gives 2.5354 (+0.87%); 4x budget gives ratio 2.0000 for both. Unequal exponents (0.15, 0.35): ratios 2.639 and 1.516.
  10x budget gives 3.1623 and L 2.2175. The derivation of N* and its exponents is correct.
- Checkpoint answer="2" (0-based) is "Lower than the true law" (1.3788 < 2.0484). The anchor matches the heading. The solution
  states no number.
Sources (top venue; links fetched): Hoffmann NeurIPS 2022 (intro: "under 70M to over 16B parameters", "5B to over 400B tokens",
over 400 models; the Kaplan 5.5x / 1.8x report and the "I know it only through this report" disclosure); Sardana ICML 2024 (PMLR
v235 page title correct; the ~1B requests, 47 models and up to 10,000 tokens per parameter are verbatim from the abstract,
and the overestimation ablation is in the abstract and section 5); Muennighoff NeurIPS 2023 (page title correct; 400 training
runs, up to 900B tokens and 9B parameters, 4 epochs negligible, value decays to zero); Gadre ICLR 2025 (the proceedings PDF
resolves; the 104 models, the 1.4B/900B 32x over-trained and 6.9B/138B runs, and 300x less compute match the abstract as I
know it; I did not extract its text).
H1 (before un-holding): place the power-law-fit-v1 and compute-allocation-v1 blocks once the lint knows the directive.
scaling-dom-v1.mjs (20c283d8) is pinned in both manifests 94d6f8cd and 8af227b6 (Council records 5d89c7c8 and 85b5a3d7). Its
controls are exactly points_used, noise, fit, extrapolate_to and log_budget, fit, model_size_multiple, target, plus predict and
reveal, which matches the text. Still owed: the compiled-article and keyboard check, and confirmation that the figure's own
values match the text where the text quotes them (2.0486 at 1B; the budget range 1e18 to 1e24; the multiples 1/4 to 4).

## 10:40Z H1 figure values CHECKED from the math-reviewed fixture (scaling-fit-reference-candidate-v2.json, pinned in record 5d89c7c8)
I evaluated all 12 fixture fits myself: 5 runs, no noise, with floor (E 1.69902, A 399.462, gamma 0.339883) gives L(1e9) = 2.0485755
(the text says 2.0486); the 5-run straight line gives 1.3788 at 1e9, 2.6912 at 32M and 0.5635 at 1e11; 5 runs with noise and floor give
1.9023 at 1e11 (the text says 1.90). These match the text. The control ranges are author-reported from scaling-dom-v1 and match the
text. Still owed: block placement and the compiled/keyboard check.
- 11:06Z: zeoreviewer concurs, PR 330 SOURCE ADEQUATE (no finding).
- 11:25Z: merge-only head a1e44229 (0 behind): the article blob equals the reviewed d18758bd (cad08a03); the diff is its own 4 files. Still a draft (H1).
- 14:30Z: head 5796afba (the PR record still showed a1e44229): two blocks, power-law-fit-v1 after the extrapolation paragraph and compute-allocation-v1 after the unequal-exponent paragraph, 6 lines. SOURCE ADEQUATE. Still a 2099 held draft: the full-page check remains.
