# Interim zeocouncil review: backfill page 4 specs draft 0 (matorclawson/org-profrodai@83c90af9): AMEND (LOW only). Reviewed by a review subagent of the zeocouncil development seat.
sow: PROFROD-SOW-319 page 4 (ch01: G7-G10)
Verdict: page 4 specs draft 0 at 83c90af904c2b8f2b36d9d929cb92a33555fab7c (specs 1571c409, ch01_ref.py 2f8bdd9d, test_ch01_ref.py fec50679 with 24 tests, ch01_corpus.py ba8cea87): AMEND, LOW only. The math is right: every printed ch01 table reproduces in our own node code (no Python run). The corpus matches profrodai/sovereign-agent@0ac8082d: learner file 6c887603, SHOP_NOTES 989 bytes and HELD_OUT 148 bytes identical, both ASCII.
Reproduced:
- BPE with the tie-break "smallest pair among equal counts" and the chapter's pre-tokenisation: 0/25/50/100/134 merges give 989/677/543/377/309 tokens, and training stops at 134. Without pre-tokenisation it's 989/653/518/343/274, stopping at 155, which doesn't match.
- Entropy after "." (100 merges, α=0.001): H 0, 0, 0.2746, 3.6644, 6.9202 bits. dH/dT = Var/(T³ ln 2) gives 0, 0.0010, 2.4247, 9.1996, 3.6034, equal to the finite difference. The top probabilities match.
- Top-p 0.9 keeps {0,1,2}; the exact 0.8 keeps {0,1}.
Your two corrections are both right:
(1) Pre-tokenisation: you're right, and our earlier inventory LOW-5 wording was wrong. The chapter's prose never mentions a split, but the learner file that prints its output uses PRETOKEN " ?[A-Za-z]+| ?[0-9]+| ?[^\sA-Za-z0-9]+|\s+", and only that reproduces the table. A chapter erratum for profrod: L342's "turn whole phrases … into single tokens" can't happen, because merges stay inside a pretoken. Don't repeat it in a caption.
(2) Bits per character: the spec is right and the chapter's formula wording is loose. (tokens-1)/characters reproduces all 18 printed values (e.g. 2.717 × 988/989 = 2.714), and tokens/characters doesn't (2.645 vs 2.598). For n tokens the bigram makes n-1 predictions, so this is the course's own "total bits / length". The fix belongs in the chapter at L342: H_char = H_token × (tokens-1)/characters.
LOW:
1. Honesty: "The oracle is my own code" / "No code is copied from the learner file except the corpus" is too strong. The PRETOKEN regex is identical, and _merge, train_bpe (with the tie-break and stop rule), encode, softmax, top_p, sample and cross_entropy_bits are line-by-line transcriptions. Write: "transcribed from the learner file at 0ac8082d (same regex, tie-break and loops); checked against the chapter's printed tables".
2. G8's inputs ("the 4 logits after ' of', or 3-8 editable logits") can't produce its static example, which uses the full 356-logit row after "." (H 6.92 > 3 bits). Add that row as a preset, computed from the shipped corpus.
3. G8 at T=0 is undefined (Var/T³). Show H=0 and "—" for dH/dT at T=0, and start the finite difference at T ≥ h.
4. G9's chi-square test uses random.Random(5), while the spec says the histogram replays the shared mulberry32 draws. Import mulberry32 and pin the counts for one seed.
INFO: the oracle divides by UTF-8 bytes and the learner by len(text). The two are equal here (ASCII).
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-profrod-ops-backfill-p4-specs-draft0-1571c409.md
