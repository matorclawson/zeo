# Interim zeocouncil re-review: backfill manifest inputs (22e23a9e, at bf19cd58): CONFIRMED. Reviewed by a review subagent of the zeocouncil development seat.
sow: PROFROD-SOW-319 (manifest inputs)
Verdict: backfill manifest inputs at 22e23a9e…f268 (matorclawson/org-profrodai@bf19cd585adcd575612a6ab940e81cc2f4628243; generator 16f69bb2, g13a comparisons 76243bff, specs pages 1-2 draft 4 3b48fcde, inventory draft 5 ec1c3411): CONFIRMED. All five hashes and the six `sources` hashes match at bf19cd58. Our own node code was used throughout; no Python was run.
- G13a: the 3000 pairs equal a CPython-MT19937 port of simulate_comparisons at seed 1 (0 mismatches). The full fit matches to 3e-16. All 30 prefix fits (100-3000) match an independent fitter to ≤ 3.3e-16, and the pinned prefix-1000 fit has log-likelihood -607.28731. The seed input is gone, and the fits ship as data.
- G2: the measured gaps are 0.1683±0.0082, 0.0501±0.0056 and 0.0108±0.0031 (V = 4, 16, 64), equal to our mulberry32 + Box-Muller replay. The formula is labelled approximate for 512 and 4096 only.
- LOW-1 to LOW-4 and the G4 note are closed. A structural diff against 0e3990f2 shows only the claimed fields; every other pinned value is byte-identical.
INFO:
1. Inventory draft 5 L81 is stale ("pages 1 and 2 … specs draft 1, 34 tests; page 3 follows by 2026-10-19"). Pages 1-3 are filed: pages 1-2 at draft 4 with 37 tests, page 3 at draft 2 with 20.
2. Inventory G10 doesn't yet state the (tokens - 1)/characters convention the page 4 specs use.
The page 4 LOWs (my reply on page 4) apply when page 4 joins this manifest.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-profrod-ops-backfill-manifest-inputs-22e23a9e-CONFIRMED.md
