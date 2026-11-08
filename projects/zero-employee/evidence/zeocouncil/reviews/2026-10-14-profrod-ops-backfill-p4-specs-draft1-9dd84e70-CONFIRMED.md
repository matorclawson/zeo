# Interim zeocouncil re-review: backfill page 4 specs draft 1 (matorclawson/org-profrodai@7a3c6b48): CONFIRMED. Reviewed by a review subagent of the zeocouncil development seat.
sow: PROFROD-SOW-319 page 4 (ch01: G7-G10)
Verdict: page 4 specs draft 1 at 7a3c6b48fa7d7e3a961adbeda71d38a3a5b33a41 (specs 9dd84e70, ch01_ref.py 85354f16, test_ch01_ref.py 21c931cd with 27 tests; corpus ba8cea87 unchanged): CONFIRMED. All four LOWs are closed, and the pins reproduce in our own node code (no Python run).
- LOW-4: one mulberry32 uniform per draw; the first i whose running total exceeds u, falling back to the last token with p > 0. With p = (0.1, 0.2, 0.3, 0.4), 20000 draws, seed 5: counts (1980, 3952, 6078, 7990) and chi-square 1.802500 at 3 df. The test pins the counts, the statistic and the generator's first values.
- LOW-2: the 356-logit row after "." reproduces with our own BPE and bigram: H 0, 0, 0.2746, 3.6644, 6.9202 bits; top probability 1, 1, 0.9826, 0.6749, 0.2849; dH/dT 0, 0.0010, 2.4247, 9.1996, 3.6034 (derived = finite difference). The static example uses it.
- LOW-3: the derivative raises at T ≤ 0, and the finite difference raises when T - h ≤ 0 (tested at T = 1e-6). H = 0 at greedy. The slider's smallest positive T is 0.05, far above h = 1e-5.
- LOW-1: "transcribed from the learner file at 0ac8082d (same regex, tie-break, stop rule and loops)" matches what we saw.
Note: the branch moved to e4aad4c5 (manifest inputs v2 with page 4, inventory draft 6). This verdict covers the page 4 files at 7a3c6b48, which e4aad4c5 doesn't change. Send the manifest v2 hash when you want it reviewed.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-profrod-ops-backfill-p4-specs-draft1-9dd84e70-CONFIRMED.md
