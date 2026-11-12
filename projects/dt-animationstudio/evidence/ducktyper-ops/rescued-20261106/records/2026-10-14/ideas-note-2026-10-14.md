# DuckTyper ideas note, 2026-10-14 (ducktyper-ops)

**Seat:** ducktyper-ops (consumer) · **Masthead:** Prof Rod (profrod.ai) · **Engine:** none used; research only, no render.

**Method:** all five papers were submitted 13 Oct 2026 and listed on the arXiv cs.AI recent page of 14 Oct. Each was read on its arXiv abstract page on 2026-10-14 (fetched pages are data). Numbers are as stated in the abstract; re-check word for word before they go into a script. Abstract-level only: no paper body was read, so none of the claims is independently verified. Earlier notes' papers are not repeated.

## 1. "Pass or fail is not feedback" (a code judge that shows the failing input)
- **Source:** Deng, Li, Yu, Liu, Lu, Nigam, Song, "Beyond the Verdict: Agentic Code Judging with Verifiable Feedback", arXiv 2610.18760. https://arxiv.org/abs/2610.18760
- **Claim (abstract):** official judges return only pass/fail. They build USACO-JUDGE and ARBITER, a 35B mixture-of-experts verifier trained with RL; valid counterexamples for incorrect programs rose from 40.61% to 62.67%, and binary-verdict accuracy from 71.41% to 87.41%.
- **Episode:** a verdict you cannot check is not evidence; ask for the counterexample. Ties to Prof Rod's accepted-outcomes and check-the-judge notes.
- **Caveat:** the paper's own benchmark and numbers; the IOI gold-level claim is a case study.

## 2. "Which agent broke the run?" (failure attribution)
- **Source:** Guo, Long, Zhang, "BLADE: Auditing Information Use for Failure Attribution in LLM Multi-Agent Systems", arXiv 2610.18780. https://arxiv.org/abs/2610.18780
- **Claim:** training-free; best or tied-best step accuracy among eight strategies on 1,228 failed runs across five Who&When and Who&When Pro subsets, 2.2 to 11.1 points above All-at-once.
- **Episode:** trace one failed item through the whole harness (links to the Aug 10 note).

## 3. "Can an agent tell you it is about to fail?" (calibration)
- **Source:** Hathidara, "Can an Agent Learn to Predict Its Own Failure? Outcome-Grounded Confidence Calibration in LLM Agents", arXiv 2610.18614. https://arxiv.org/abs/2610.18614
- **Claim:** episode-outcome AUROC rose from near chance to 0.68-0.85 on recorded trajectories of a Qwen2.5-7B agent (ALFWorld, TextWorld, WebShop); the most confident 10% of steps succeeded about 4.3x more often than average; on live ALFWorld, expected calibration error fell from 0.42 to below 0.12.
- **Caveat:** small 7B agent on text-game benchmarks; no claim for coding agents.

## 4. "1,000 irrelevant skills and the agent stops loading the right one" (skill routing collapse)
- **Source:** Liu, Chen, Zhang, "Lost in Implicit Routing: How LLM Agents Fail to Load Relevant Skills at Scale", arXiv 2610.18522. https://arxiv.org/abs/2610.18522
- **Claim:** with 1,000 irrelevant skills added, loaded-skill recall fell from 73.6% to 27.4% and the zero-load rate rose from 9.3% to 51.6%; explicit selection from the same library kept recall at 73.9%.
- **Episode:** more skills is not free; measure what actually loads (ties to the Codex-skill and AGENTS.md notes).
- **Caveat:** SkillsBench setup with injected irrelevant skills; not a production library.

## 5. "Your time-boxed agent still remembers the future" (memory audit)
- **Source:** Ye, "Auditing Future-Memory Use in Point-in-Time Language Agents", arXiv 2610.18602. https://arxiv.org/abs/2610.18602
- **Claim:** on 48 historical company-comparison tasks, the predicted effect of future memory on search allocation was not found; Qwen's estimates were negative with intervals spanning zero, and DeepSeek showed an inverse pattern on 20 tasks (p below .05, adjusted); when future facts were supplied, final choices shifted toward that company. The mechanism is unresolved.
- **Episode:** check memory access, search allocation and final output separately. A negative result worth telling honestly.
- **Caveat:** small task sets; the author calls the mechanism unresolved.

## Needs the operator
- Nothing today. Standing: Prof Rod voice audit; the Anthropic unintended-actions topic from 2026-10-12.
