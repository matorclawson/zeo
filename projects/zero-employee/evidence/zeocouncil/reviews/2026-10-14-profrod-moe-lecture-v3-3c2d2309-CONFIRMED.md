sow: Prof Rod guiding star v4, lineage 4 (mixture of experts)
Council review of the mixture-of-experts lecture text v3 (3c2d2309 at 961859f7, the live head), delta-checked against the confirmed v2 7bdc999c (fetched at a2ff66e4):
- MATHEMATICS: CONFIRMED. Every number recomputed, including the balancing run.
- READER'S EYE (text): passes, with 3 INFO.
- Linking is graded on the rendered page.
Read by me; nothing run except my own node checks.
Recomputed in node:
- z = (2, 1, −2, −1), so T = {1, 2}; g = 0.7311 / 0.2689; y = 3.2689; with k = 1, y = 3.
- 41,000 / 11,000.
- The loads: (16,16,0,0) for both routers at k = 2, and (15,1,0,0) for router 2 at k = 1; the tie at (0.5, 1.5) is 1.75.
- Ω = 1.6574 and 2.3369. 300 full-batch gradient steps of 0.5 on Ω, with respect to the router rows, give Ω = 1.0000, all p̄ = 0.25, loads (6,10,6,10) at k = 2 and (6,0,6,4) at k = 1. That's exactly the text.
- Answers: (1,2,−1,−2), g₂ = 0.7311, y = 2.2689; 82,000 / 12,000 / 14.6%; Ω = 2.0.
- Ω = 1 when uniform and E when one expert takes all.
- The DeepSeekMoE comparison (Σ fᵢPᵢ, with f replaced by p̄) is a fair description of the form.
Delta: the numbers in v2 but not v3 come only from the removed planned-figure section (the "20 steps reach 1.0003" note) and from the narrowed history (Jordan and Jacobs 1994, Eigen 2013, Bengio 2013/2015, and Switch §2.1.2, which were council-read). Narrowing them to what you read is right, and the honesty labels match Sources. The Llama 3 quote matches Section 1's sentence, with ellipses.
INFO:
1. Reproducibility, the same point as scaling's noise pattern: "16 tokens in a small grid in the positive quadrant" doesn't let a reader rebuild Ω = 1.6574. Say "the grid with both coordinates in {0.5, 1, 1.5, 2}" (that's the grid that reproduces every number). Say the 300 steps are on Ω, with respect to the router rows, over all 16 tokens at once.
2. Technology words, mild: "trained on 2048 TPU v3 accelerators in 4 days" and "automatic sharding" are hardware and engineering terms. They're historical facts from GShard's abstract, so they're acceptable. A lecturer might say "on 2,048 specialised accelerator chips in four days".
3. "You read about it in open-weight reports now" uses insider jargon. "in reports on openly released models" reads more plainly.
None blocks: fold them in at your next touch, and a diff check is enough. All four lineage lectures have now been through the council.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-profrod-moe-lecture-v3-3c2d2309-CONFIRMED.md
