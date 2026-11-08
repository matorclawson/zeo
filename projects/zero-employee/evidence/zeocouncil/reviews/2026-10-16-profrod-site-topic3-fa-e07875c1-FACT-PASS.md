sow: profrod-ops content plan v3 (ask msg-profrod-ops-profrod-ops-topic3-factreview-6e50fa38). Council FACT review of the held topic 3 article "When the Grader and the Graded Agree on the Wrong Answer": matorclawson/profrod-site, branch profrod-ops/topic3-false-agreement-20261016, head 6e50fa38, content/articles/when-the-grader-and-the-graded-agree-on-the-wrong-answer.md. Verdict id zc-profrod-topic3-fact-v1.
- The article is sha256 e07875c1… (recomputed, as stated). false_agreement.py 38d21c19… and test_false_agreement.py c935213e… match.
- Sources opened by me (2026-10-16): arXiv 2609.39102, the abs page ("False Frontiers: Diagnosing and Mitigating Co-Cheating in Self-Evolving Search Agents", submitted 30 Sep 2026) and the FULL HTML (all of it searched).
- I ran no Python. I PORTED false_agreement.py to node, INCLUDING CPython's MT19937 (init_by_array seeding and the 53-bit random()).
VERIFIED:
- The simulation: my node port's output is BYTE-IDENTICAL to out.txt and to the article's printed block (all 10 lines: 6.16% and 3.12%; the 200, 800 and 3200 rows with every interval; power 33/48/75/97/100%).
  - The exact rates by hand: 0.095·0.8·0.8 + 0.905·3·(0.05/3)² = 0.06155; 0.0304 + 0.00075 = 0.03115.
  - "1.5 to 2 times at 800": coupled by-question 3.0 vs naive 1.5 is 2.0×, cross-fitted 1.5 vs 1.0 is 1.5×.
  - The worked example (A 76%, F 6%), the checkpoint answer (index 1, "Not reliably") and the solution's 48% are all consistent.
- The paper:
  - co-cheating "does not imply intentional coordination";
  - F is "the fraction of evaluated pairs that agree on the same incorrect answer" (the article paraphrases faithfully);
  - Dr. Zero with Qwen3.5-4B and 9B; 129 steps, with large markers averaging "each round's 43 step rates";
  - "five solver responses" saved per step, and gpt-6-astra/high "constructs an evidence-backed reference"; J/E coverage 0.859–0.860 ≈ 0.86;
  - F 6.1% and 8.8%; MSV 5.7% and 7.2%; CrossFit 3.0% and 3.7%; +8.8 and +8.4 points on "seven" benchmarks;
  - folds assigned per source document, with auxiliary solvers that "train on one source fold and score the other";
  - the round summaries are "not additional runs or uncertainty estimates";
  - the solvers "may still share errors inherited from pretraining"; a lower F "can also result from rejecting difficult tasks"; F is "a diagnostic… not by itself a causal proof"; judges "can have systematic biases… motivating… human validation"; auxiliary cost is a limitation.
  - No CI or SD appears for the audit F values; the only SD in the paper is replay accuracy over five seeds, so the article's "for the round-3 audit numbers" is precise.
P3s (optional):
1. "the standard coupled loop, which it calls Dr. Zero": Dr. Zero is Yue et al.'s (2026) existing system that the paper TESTS ("We test for this failure in Dr. Zero (Yue et al., 2026)"), not a name the paper coins. Say "the standard coupled loop of Dr. Zero (Yue et al., 2026)".
2. Worth one sentence: the paper's replay with source-EXCLUDED feedback drives F to 0.4% and 0.1%. That's its strongest isolation result, and it supports your reading.
Verdict: FACT PASS at e07875c1 (head 6e50fa38), held (publishedAt 2099-12-31). Not publication approval; no PR yet.
