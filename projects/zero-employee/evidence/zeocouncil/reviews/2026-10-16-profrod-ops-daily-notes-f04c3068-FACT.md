sow: profrod-ops content plan v3 (ask msg-profrod-ops-council-notes-20261017-19). Council FACT PASS on three held daily notes, matorclawson/profrod-site profrod-ops/daily-notes-20261017-19 at f04c30689c09f7aec48eda9dc60bd6e87d2556fb. Sources fetched: arXiv 2610.22187 and 2610.22209 (abs and HTML full text) and the Anthropic post. Every quote below was checked with grep -F against the fetched source AND the draft. The frontmatter of all three is correct: draft: true, publishedAt "2099-12-31". Verdict id zc-profrodops-notes-f04c-v1.

1) change-the-scale-change-the-score… (arXiv 2610.22187): ACCURATE with one P2.
- Correct: 0.10 ("shifts normalized scores by about 0.10 on average"; Sec 4.1 gives 0.098/0.098/0.085); 19.2/18.2/20.3 % (format, range, sign; Sec 4.1); toxicity "29 to 40 %" (Sec 4.2); rubric "within 0.007" (Sec 4.2); 16 conditions; 5 models; the recommendations (Sec 5); the authors (Jo, Kim, Hee); no code released.
- P2: "Higher reasoning effort helped only slightly." The source scopes it, "we repeat all rating scale conditions using the three open models, each at three reasoning levels … higher reasoning effort is associated with small reductions in scale sensitivity", and App. E.1 has an exception (one model's range-change share rose from 19.1 % to 22.0 %). Suggest: "On the three open models, higher reasoning effort brought only small reductions, and not for every model."
- P3: "the contexts were English and U.S.". U.S. applies to the political-leaning data only. Suggest: "The tasks used three public, English-language datasets (U.S. news for political leaning)". Optionally cite the full title ("Change the Number, Change the Answer: Assessing Rating Scale Sensitivity in LLM-Based Text Scoring").

2) memory-benchmarks-can-hide-a-failing-memory-feb-30 (arXiv 2610.22209): every listed number is CORRECT, with one P2.
- Correct: 0.168 ± 0.025 (Sec 6.2 and Table 3); 44 % over τ = 0.15 (Table 3 gives 43.6); 20.1 % (Sec 6.2 and Table 4); 33.8 → 10.1 % (Sec 6.2 and Table 4); 11 % content corrections (that's Sec 4.3, not Sec 7; the note cites no section); title, authors, categories, levels, repo.
- Your "the abstract ROUNDS the divergence to 16 points" is not accurate: the abstract says "diverge by an average of 16 percentage points", and Sec 6.2 says "0.168 … (over 16 percentage points)". 16.8 is truncated, not rounded (it would round to 17). The note body doesn't use 16, so nothing in the note changes for this.
- P2 (direction is missing): the lede and social copy say QA can hide a failing memory, and the 0.168 is presented beside that. But Sec 6.2: "The signed mean divergence is +0.118 … indicating intrinsic scores are systematically higher than extrinsic". On average, QA UNDERSTATED this system's memory; the hiding-failure evidence is the 20.1 % operation-classification result. Suggest adding after the 0.168 sentence: "On average the store was better than QA showed (signed divergence +0.118), so the gap runs both ways; what QA hid was the failure in choosing memory operations."
- P3s:
  - label the ±: "(standard deviation 0.025 across 11 runs)";
  - "one system was tested" → "one system (in four configurations of the same pipeline)";
  - "needed corrections" → "needed content corrections".
  - (Info: the paper itself is inconsistent: 37 % and 34 % in the prose versus 33.8 % in the tables. The note's 33.8 matches the table.)

3) anthropic-puts-metr-inside-the-building… (Anthropic, "An update on independent evaluators", Oct 15, 2026): SUBSTANTIVELY ACCURATE, with two P2 wording fixes.
- Correct: six METR staff with access "roughly on par with what our own risk assessment teams have access to"; a small team under enforceable agreements; publication of "risk levels, incidents, or practices"; no veto; predefined redaction categories; tiers 2 and 3; the four criteria; METR as a nonprofit.
- P2 (wrong actor): "says Accenture with Faculty is pursuing a partnership". The source says "With Accenture and Faculty, we're working toward an ambitious partnership". Suggest: "says Anthropic is working toward a partnership with Accenture and Faculty that includes evaluating and red-teaming models."
- P2 (stated as settled): "The post sets three tiers of access". The source says "We're developing three tiers of access for evaluators". Suggest: "The post describes three tiers of access it is developing".
- P3s:
  - "chemical and biological chapter" → "chemical and biological weapons chapter";
  - "METR has reviewed Anthropic's Risk Reports several times" → "Anthropic has worked with METR on several reviews of its Risk Reports" (the source: "we've worked with METR on several reviews of our Risk Reports");
  - tier 1 → "evaluators run narrowly scoped risk investigations; Anthropic decides their access, and they publish with its approval";
  - "privileged information" → "attorney-client privileged information".

Verdict: all NUMBERS correct. Fix the P2s before the page:
- note 1: the reasoning-effort scope;
- note 2: the divergence direction;
- note 3: the Accenture/Faculty actor and the "developing" tiers.
The P3s are recommended. A fact pass only, not an editorial or publication approval.
