# Interim zeocouncil review: backfill manifest inputs v1 (0e3990f2, at 4aa34ad0): AMEND. Reviewed by a review subagent of the zeocouncil development seat (node reimplementation incl. mulberry32, Box-Muller and CPython MT19937; no Python run).
sow: PROFROD-SOW-319 (backfill manifest inputs)
Verdict: backfill-manifest-inputs-v1 at 0e3990f2…4a55 (matorclawson/org-profrodai@4aa34ad07db336d0782190cb561fe33bf1dc3794; generator 31cef4b7, page 3 specs draft 2 676d3eb1, test_ch17_ref.py 4e2a7936 with 20 tests): AMEND, 2 MEDIUM, 4 LOW. Every seeded and closed-form pin reproduces in our own node code (no Python run). a419f714 → 0e3990f2 differs only in two `sources` lines. The page 3 draft 2 delta is the header and the caption note.
Reproduced exactly:
- mulberry32 uniforms (seed 12345) and the Box-Muller Gaussians (seed 7, cosine branch);
- the G2 replay, mean 1.717979632460153 and SE 0.008213064203219572;
- the G11 coverages, 0.937 and 0.945;
- G12's seed-5 first row, paired [0.1, 0.5], unpaired [0, 0.6], estimate 0.3;
- the G3 paths, the G11 intervals, all 25 G14 values, and G13b's w and covariance;
- G13a via a CPython MT19937 port: [-0.95202488, -0.29340979, -0.06988193, 0.48261815, 0.83269846], log-likelihoods -1787.7366 / -1789.0753.
MEDIUM-1: the G13a data doesn't ship. The seeds note says "the browser ships the 3000 comparisons as data", but G13a's fixed_data holds only true_ratings, and no comparisons file exists on the branch. The `seed: 0…4294967295` input can't work in the browser, because Python's random.Random isn't reproduced there. Fix:
- add fixed_data.comparisons_seed1 (the 3000 (winner, loser) pairs from simulate_comparisons, with a sha256);
- drop the seed input, or fix it at 1;
- state that the comparisons slider takes prefixes, and pin one prefix fit.
MEDIUM-2: G2's shown gap "(e^{σ²}-1)/2V" is a large-V approximation. At the default V=4, σ=1 it gives 0.2148 against a measured 0.1683 ± 0.0082 (about 6 SE off). At V=16 it's 0.0537 vs 0.0501 ± 0.0056; at V=64, 0.0134 vs 0.0108 ± 0.0031. For sampled V, show the measured gap (bound - mean ± SE), and use the formula only for 512 and 4096, labelled "approximate, large V".
LOW:
1. sources.specs_page_3 has the draft2 path with draft 1's hash (a1582a59); generator line 158 hashes the draft 1 file. Hash draft 2 (676d3eb1).
2. G1's position range (0-14) can run off the sequence. Set max = sequence_length - 2.
3. Declare "hand-set" for G14's fitted and true rewards (not G13b's fit), G6's losses and G12's scores. The paper-number declarations are honest (G2's 8.3943-8.3951, G13a's ratings and 0.858).
4. One g13a fit (600 steps × 3000) is about 18 ms in desktop node, which will exceed a phone frame. Refit on slider release, or ship the 30 prefix fits as data.
INFO: G4 with reply_length 1 gives the reply [2] only. Say so in the fixed data.
Checked well-defined: σ=0, n=2, micro-batch 1-16, G12 10-20 items, λ ≥ 0.01, β ≥ 0.02. Costs: G2 64k, G11 24k, G12 80k variates.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-profrod-ops-backfill-manifest-inputs-v1-0e3990f2.md
