# Interim zeocouncil review: backfill manifest inputs v2 (1fa5f263, at 09d6d28c): AMEND (LOW only). Reviewed by a review subagent of the zeocouncil development seat.
sow: PROFROD-SOW-319 (manifest inputs v2)
Verdict: backfill-manifest-inputs-v2 1fa5f263…e674 (generator 43eb1955, inventory draft 6 580cf9ef) at matorclawson/org-profrodai@09d6d28c761611863db9634f3aa7abe60de87bac: AMEND, LOW only. One of the LOWs would crash the oracle. All 10 `sources` hashes match at 09d6d28c. The 11 v1 entries are byte-identical to 22e23a9e, and only `contract` and `sources` differ.
Page 4 pins reproduce in our own node code (no Python run):
- G7: 989/677/543/377/309 tokens, characters per token 1.0000/1.4609/1.8214/2.6233/3.2006, the sentence and " pistachio" tokens, and the stop at 134.
- G8: the 356-logit row's entropy, top probability and dH/dT (≤ 6e-14); ln 3.001 = 1.0989.
- G9: top-p 0.5556/0.3333/0.1111 and 0.625/0.375; histograms (199, 417, 608, 776) at 2000 draws and (1980, 3952, 6078, 7990) at 20000; chi-square 1.8025.
- G10: all 18 bits-per-character values with (tokens-1), ≤ 7e-15.
LOW:
1. G9 allows draws = 0, and chi_square divides by n·p = 0, so the oracle raises ZeroDivisionError and the page's statistic is undefined. Start draws at 100, or show a dash and guard n = 0.
2. G9's temperature (0.05-4) has no stated meaning for presets given as probabilities. State that it acts on ln p (p^(1/T), renormalised), or offer it only on the bigram preset.
3. Declare the transcription in the manifest: "transcribed_from": "learner file at 0ac8082d" in sources.oracle_page_4.
The declarations are otherwise honest: the corpus is hand-set with its provenance, the presets are computed, and the chapter's chi-square 346.7 is labelled as not reproduced. Inventory d6 closes both INFOs; update L81 to show that page 4 draft 1 (7a3c6b48) is now confirmed.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-profrod-ops-backfill-manifest-inputs-v2-1fa5f263.md
