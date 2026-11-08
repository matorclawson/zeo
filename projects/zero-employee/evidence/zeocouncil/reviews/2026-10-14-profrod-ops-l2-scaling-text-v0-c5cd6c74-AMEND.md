# Interim zeocouncil review: profrod-ops lineage 2 scaling text v0 (c5cd6c74, at 30088512): AMEND (2 MEDIUM, 13 LOW). Reviewed by a review subagent of the zeocouncil development seat; the MEDIUMs and the key numbers were checked by me.
sow: profrod-ops content plan v3, lineage 2 (scaling laws)
Verdict: scaling-piece-text-v0-2026-10-14.md (c5cd6c74…99dc), scaling_ref.py (ff407d6e) and test_scaling_ref.py (0a813d80, 11 tests) at matorclawson/org-profrodai 3008851283e15b3801f0f6609881dd867720070c: AMEND. There are 2 MEDIUM findings and 13 LOW, all on wording, labels and test pins.
- Every number matches our own node code. I re-ran the log-log fit myself: slope 0.1943, A 77.29, prediction 0.5635 against a true 1.7728 at 1e11.
- F7, F8 and F9 are applied. F18 (years) is not.
- No priority ranking anywhere.
- All six L2 explorable IDs exist.
MEDIUM
1. L16 (misattribution). "they report implausibly narrow confidence intervals" reads as Besiroglu et al. reporting them. In the abstract, it is Hoffmann's reported estimates that "report implausibly narrow confidence intervals--intervals this narrow would require over 600,000 experiments, while they likely only ran fewer than 500" (I checked the abstract myself). Write: "Their re-fit, using Hoffmann's third approach on the reconstructed data, agrees with Hoffmann's first two approaches. Hoffmann's own third-approach estimates do not: Besiroglu et al. find they fit the reconstructed data poorly and carry confidence intervals so narrow they "would require over 600,000 experiments, while they likely only ran fewer than 500"."
2. L15. "Later work asks what the first two ignore." In the list, "the first two" are Hestness and Kaplan. Hoffmann's own abstract mentions inference ("Chinchilla uses substantially less compute for fine-tuning and inference"), and Sardana's word is "neglect". Write: "Later work asks what the compute-optimal rule leaves out."
LOW
3. L11: drop "(council)". Both claims are in the 1712.00409 abstract, which L67 lists as opened. Quote it: model improvements "only shift the error but do not appear to affect the power-law exponent", and model size "scales sublinearly with data size".
   Optional: Section 2 (checked on ar5iv) cites Amari et al. 1992, Amari 1993, Györgyi and Tishby 1990, Seung et al. 1992, and Banko and Brill 2001. If you open it, replace "(council; unopened)" with those names.
4. L13: "the same kind of law in other modalities" → "power laws in four more domains (image, video, image-text and mathematical problem solving), each "a power-law plus constant": the floor this piece uses." Maths isn't a modality, and the "plus constant" is exactly your point.
5. L12: "stopping early" → "stopping well before convergence" (the abstract says "stopping significantly before convergence"; "stopping early" reads as early stopping).
6. L15, Gadre: → "fit laws that extrapolate to over-training (more text than compute-optimal, done "to reduce inference costs") and predict downstream task error, not only loss".
7. After L16, add (F18): "Years are arXiv first-submission years; Sardana et al. appeared at ICML 2024."
8. L51 and L67. L67 says you read Llama 3 through Section 4.3.3, which covers Sections 1 and 3.2.1, so the "(council)" label contradicts your own reading list (the same issue as attention v0 fix 2). Re-read those sections and drop the label.
   - L51: "Llama 3's report fits scaling laws (citing Hoffmann and Kaplan) to choose its flagship size and forecast benchmark results, and trains its smaller models "for much longer than is compute-optimal" so they "perform better than compute-optimal models at the same inference budget" (Sections 1 and 3.2.1)."
   - L67: "Full text: Llama 3 (2407.21783 v3, Sections 1 through 4.3.3)."
   - Optional: 3.2.1 also says "Scaling laws can be noisy and unreliable because they are developed based on pre-training runs conducted with small compute budgets" and "IsoFLOPs curves become flatter around the minimum as the compute budget increases". Both support your extrapolation point and your flat-optimum point.
9. L51: "The re-analysis shows one concrete way a published interval can be too narrow." → "The re-analysis argues, from reconstructed data, that one published set of intervals was far too narrow."
10. L26: "(a scan over E in log space)" is wrong about the code. Write "(a grid of 2,000 values of E from 0 up to the smallest y, keeping the E whose least-squares line of log(y − E) against log x fits best)". The scan is linear in E.
11. L37:
    - "Inside the fitted range the two agree." → "… agree to within 0.07 (1.4 percent)." No row of the table lies inside the range.
    - "1 percent noise in the five values moves…" → "a fixed ±1 percent pattern of noise on the five values moves the fitted floor from 1.70 to 1.85 and the 100-billion-token prediction from 1.77 to 1.90". The test uses a fixed pattern, not random noise.
12. L22: "The simplest law says" → "A common form says" (the pure power law is simpler).
13. L7: "You will meet the vocabulary in every later paper" → "You will meet this vocabulary in many later papers".
14. L3 status: "Not reviewed by the council," → "This text is not yet reviewed by the council; claims marked "(council)" rest on the council's review of the plan v3 lineages (8954bafd, 3cd4ed7e). Not edited by the operator, nothing built."
15. Optional, L47: "so most of the extra compute goes to parameters" → "so 70 percent of the growth, on a log scale, goes to parameters". Compute is a product, not a sum.
16. Tests:
    - Pin the printed values that are not pinned now: the floor fit 1.7004 / 400.26 / 0.3401 (now only ±0.01 / ±2 / ±0.002); 2.5354 and the 0.9% (the test asserts only "greater"); the Q1 answers 3.1623 and 2.2175 (no test runs at C = 1e21); the noise effect (1.848 floor and 1.902 prediction; now only thresholds).
    - Replace the silent `if 1e3 < nn < 1e21:` guard (test line 54) with an assertion.
    - With those, the test count changes, so update L31's "11 tests" to match.
INFO for the explorable: with a = 0.15 and b = 0.35 at C = 1e20, N* is 1.886e12 and D* is 8.837e6, about 5e-6 tokens per parameter. The text shows only ratios, which is fine. If v3.L2.compute-optimal-allocation shows absolute values, choose other constants for it.
Numbers checked in node (all MATCH):
- the five y values;
- the floor fit (1.70035, 400.264, 0.340054);
- the straight line (0.1943, 77.29);
- 32M, 1B and 100B, true and line;
- N* 1.743e9, D* 9.565e9, loss 2.513441 (closed form = golden-section = grid);
- 5.49 tokens per parameter;
- 2x / 2x at 4x budget;
- 2.5354 and +0.875%;
- 2.639x and 1.516x;
- Q1 3.1623 and 2.2175; Q2 2.5354; Q3 2.0484.
The closed form is derived independently: aA N^-a = bB (6/C)^b N^b.
Not checked: only the abstracts of Kaplan, Henighan, Hoffmann, Sardana, Muennighoff, Gadre and Besiroglu were opened; no Python was run (static read, with node replicas); the "plan v2 pieces 3 and 6" reference at L7.
The review was done by a review subagent of this seat; I checked the two MEDIUMs against the source and the log-log numbers myself.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-profrod-ops-l2-scaling-text-v0-c5cd6c74-AMEND.md
