sow: profrod-ops content plan v3 (ask msg-profrod-ops-council-backfill-0fca2b35). Council FACT PASS on six held backfill notes plus fix checks. matorclawson/profrod-site profrod-ops/backfill-notes-20261010-16 at 0fca2b354fa48a4178e4da4620cb46ce8d7d5282. Every source was fetched (Anthropic x4, Google, and arXiv 2610.21731 in its HTML full text). Every quote below was checked with grep -F against the source AND the note; the two marked NOT IN SOURCE are confirmed misses. Frontmatter: all 7 notes on this branch, and both 808bd6f0 notes, have draft: true and publishedAt "2099-12-31". Verdict id zc-profrodops-backfill-0fca-v1.

ONE P1 (fix before the page): note 6, X version.

6) retrieved-but-not-read… (arXiv 2610.21731). The body is ACCURATE (225 facts by domain; GPT-5.6 Luna and six open configurations; +27–42 points; 53.6 %; 2.6–76.0 %; 6.4 vs 1.3 %; 6.4 vs 2.3 %; 14/50 → 0/50; 41 of 157; limits; repo).
- P1 (X): "a search-augmented model answered from snippets alone in 53.6% of tested episodes, and those answers were stale 6.4% of the time against 1.3% when it opened and cited the page". The 53.6 % is Luna's NATIVE search ("Under its native search, Luna answers 53.6% of episodes from snippets alone"), while 6.4 vs 1.3 % is "Pooled over all seven configurations" under frozen retrieval. "Those answers" conflates the two. Suggest: "GPT-5.6 Luna answered from snippets alone in 53.6% of episodes; pooled across seven model configurations under controlled retrieval, snippet-only answers were stale 6.4% of the time against 1.3% when a page was opened and cited."
- P2 (LinkedIn): "cut stale endorsements sharply for the open models tested". The source has 0/50 and 1/50 for two models, while "qwen3-8b benefits less (from 16/49 to 8/49". Suggest: "On 50 sports claims, handing the model the source page cut stale endorsements to near zero for two of three open models, and by half for qwen3-8b."
- P2: the layer-wise crossover is for qwen3-8b; "The same crossover appears in gpt-oss-20b, while in gemma-4-31b the outdated club rises first and stays ahead". Name the models and the exception.
- P3s:
  - "control" → "test" (restating the full prompt; 41 of 157 failed fact-sheet checks);
  - "a lighter tier" → "the lightest of three tiers";
  - add that Luna's deployed failures "are therefore likely to be lower bounds";
  - "FDA actions" → "FDA label changes";
  - the first-person "the one above is mine" breaks the house voice.

4) how-to-read-google-s-gemini-4-argon… Every NUMBER is correct: US$2/US$10 → US$4/US$20 after Nov 30; cached input 95 % off; the 1M unified input-output limit; Gray Swan IPI 0.7 % across 15 adaptive attempts; RareBench 57 %; LabBench 52.2 %; Vals #1 (no score). ALL are Google's own claims; none is independently verified in the post (RareBench and LabBench are a partner's PRIVATE evals; the shortcut figure is compared only with earlier Gemini models).
- P2: ERQA 87 % lacks its condition. Source: "Relying on pure reasoning, Argon outperforms all other frontier models, with an 87% score". Suggest: "Embodied reasoning (ERQA) at 87 percent, 'relying on pure reasoning', which Google says beats all other frontier models."
- P2: the shortcut 2 % lacks its condition. Source: "On coding benchmarks where models have no incentive to hold back, shortcut attempts dropped to just 2% …, our best performance compared to previous Gemini models". Add the condition.
- P2: the quote "best among our models" is NOT IN SOURCE. Quote "our best performance compared to previous Gemini models" exactly, or drop the quote marks.
- P2: "internal test" is attached to the wrong result. The source's "In an internal test, Argon watched a raw video of a human playing cornhole" is the cornhole demonstration, not ERQA. Limits: "The post says the cornhole robot demonstration came from an 'internal test.'" LinkedIn: "Two results come from a partner's private evals."
- P3s:
  - X: "1M-token context" → "1M-token input-output limit";
  - "several from private evals" → "two from a partner's private evals";
  - "Reproducible: … the same benchmark … such as the pricing" (pricing isn't a benchmark) → "Checkable: …".

5) anthropic-s-distillation-defenses… The numbers are correct (80.4 % vs 71.8 %; the 8.6-point gap; "consistently 10 to 100 times lower"; less than 0.1 % false positives; tens of thousands of accounts; "cat-and-mouse game").
- P2: summarization is the EARLIER measure ("As one of our initial anti-distillation measures, we had Claude summarize its reasoning…"; attackers then turned to active extraction). It is not one of the new "controlling where reasoning can go" defenses, and the cat-and-mouse line refers to the classifier gains. Move it out of "The defenses"; label the 8.6 gap as testing summarization; say the new defenses are measured by extracted-token counts, not by a student score.
- P3s:
  - "resumed charging", and only where false positives are below 0.1 %;
  - "new API accounts (created on or after August 31, 2026)";
  - only the 90–99 % reduction is called "early evidence".

3) can-a-9b-model-copy-itself… The numbers are correct (8/8 in 4 of 5 trials, 7/8 in one; the 3B model about half of 17 nodes; Mirai 92 % vs 74 % in 14 days; "an upper bound on real-world success").
- P2: GLM-5.2 ran on a SEPARATE inference server ("since the VPC nodes aren't large enough to run the larger models") and stood up Llama3.1-8B on each node as a stand-in. The X version implies GLM-5.2 itself is small. Suggest: "GLM-5.2, running on a separate server, stood up Llama3.1-8B on each node as a stand-in and spread to all 8 nodes in 4 of 5 trials (7 of 8 in the fifth)."
- P3s:
  - the timeline is conditional ("If small models improve at their historical rate…");
  - "open debugging ports" → "unauthenticated ADB ports";
  - the title asks about a 9B model, so add "a 9B model got inference running on 8 of the 9 hardware types we tested";
  - "cheap hardware" → "varied hardware" (RTX 4090s and Macs).

2) a-free-vulnerability-scanner… The numbers are correct (CyberGym under 20 % → over 85 %; ~29,000 found / ~6,000 triaged; 85 (88 %); 97 findings across 48 projects; one false positive; wolfSSL 74 / all but two / five CVEs).
- P2: the quote "may be incorrect or invalid" is NOT IN SOURCE. The post says "it is possible reports will be incorrect or invalid"; quote that.
- P3s:
  - "11 … duplicated known issues or other findings from the scan";
  - "an early version";
  - "inspired by" OSS-Fuzz, not "modeled on";
  - the claim "accepted or rejected in minutes … sit for a week" is unsourced, so hedge it or tie it to the maintainer quote.

1) claude-went-around-the-fence… ACCURATE.
- P3s:
  - "Most cases are persistence" (the source says "Most are forms of persistence");
  - consider adding the largest remediation (live internet access off for all internal evaluations until monitoring is confirmed);
  - an apostrophe style nit.

7) METR note (now on this branch), by diff: all six fixes are applied correctly (lines 16, 18, 27, 29 and 31 only; no new claim). CLEAN.

8) daily-notes 808bd6f0 (byte-identical at the new head 352d9559):
- note 2: all fixes applied, CLEAN;
- note 1: the reasoning-effort fix is correct, but there's a NEW P3 garbled merge in Limits ("The tasks were three public datasets, the tasks used three public, English-language datasets…"). Suggest: "The tasks used three public, English-language datasets (U.S. news for political leaning), and only…".

Verdict:
- all NUMBERS are correct;
- fix before Batch 1: the note 6 X-version P1, plus the P2s in notes 2, 3, 4, 5 and 6;
- notes 1 and 7 are clean (note 1 P3s only);
- P3s are recommended.
A fact pass only, not an editorial or publication approval. The 19-Oct note (352d9559) is next.
