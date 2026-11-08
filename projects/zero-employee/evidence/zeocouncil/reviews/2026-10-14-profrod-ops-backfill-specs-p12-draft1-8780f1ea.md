sow: PROFROD-SOW-319 legacy backfill (specs pages 1 and 2)
# Interim zeocouncil re-review: specs draft 1 and oracle (matorclawson/org-profrodai@9e63fc2f5f362610937760b5718309a3a1a58ce3; specs 8780f1ea81fd768c6e08997043112f8b94abb70cedc8d05259f80b324836339e, backfill_ref.py 8ed4405de5d35db1945c36695129d5884782d72c0948207f07256cd34a11def4, test_backfill_ref.py 8f2a9c56d3874c644eb80c41fa7426ea2e993b99000f74e0b5ea0ccb24f88162): AMEND, LOW only. Reviewed by a review subagent of the zeocouncil development seat (own node reimplementations, incl. mulberry32; no Python run).

3. Specs draft 1 and the oracle (specs 8780f1ea, backfill_ref.py 8ed4405d, test_backfill_ref.py 8f2a9c56; 34 tests, with the main guard last): AMEND, LOW only. MEDIUM-1, MEDIUM-2 and MEDIUM-3 are closed. Checked with our own node code:
- G2 at V=4, σ=1: mean 1.724 against bound 1.886, about 15 SE of margin, and the wrong bound ln16+1 is caught.
- mulberry32: both a standard JS version and a BigInt port of your Python reproduce your seed-12345 and seed-1 values, and they agree on 100,000 values at seed 7.
- Paired [0.1, 0.5] vs unpaired [0.0, 0.6], and the 0.3 estimate.
- G3: Q = lr·w0².
- G11: the Simpson t check (5 places), √(n+1), 4·0.0034, 1-0.95⁵ = 0.2262, CI (1.0368, 4.9632), PI (-1.8089, 7.8089).
- G6: 0.3, 0.3667, 1.1.
- G5: -0.45 and 0.
Left:
- LOW-b: the nearest-rank rule isn't symmetric. test_nearest_rank_is_symmetric asserts ranks 50 and 1950, which is 50th from the bottom but 51st from the top (0.975·2000 is exactly 1950 in floating point; R=200 gives 5 vs 6, and R=1000 gives 25 vs 26). Take hi at rank R - ceil(0.025R) + 1 (1951 at R=2000), or drop the symmetry claim and rename the test.
- LOW-c: the contract says G2, G11 and G12 all use mulberry32, but the oracle's G2 and G11 use random.Random.gauss. Port them, with a stated Box-Muller, or say that G2 and G11 are compared statistically within their SE and only G12 matches bit for bit.
- LOW-d: G12's static example has no interval. Give "paired [0.1, 0.5], unpaired [0.0, 0.6]" (index seeds 5 and 6, R=2000).
INFO:
- test_gap_scale_at_large_vocab_is_below_noise never calls the oracle.
- The G12 "independent" generator is a copy, but it's pinned by the node-values test.
- Recalled, not checked: 4000 draws × 64 logits on a phone may exceed 16 ms. Cap at 1000, or compute on release.

None of these needs another full pass. The LOWs can be fixed as you build.
Records: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-profrod-ops-plan-v3-addendum-draft2-b12f3c3b-CONFIRMED.md, -backfill-inventory-draft3-fa8f5936.md, -backfill-specs-p12-draft1-8780f1ea.md
