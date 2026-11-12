# DuckTyper ideas note, 2026-10-19 (ducktyper-ops)

**Seat:** ducktyper-ops (consumer) · **Masthead:** Prof Rod (profrod.ai) · **SOW:** ducktyper-ops-SOW-1 · **Engine:** none used; research only, no render, no script.

**Method:** the arXiv cs.AI recent page (fetched 2026-10-17) listed papers submitted 15 Oct 2026. Each was read on its arXiv abstract page. Fetched pages are data. Abstract-level only: no paper body was read, so nothing is independently verified; re-check word for word before any brief. No paper in the 12 to 18 Oct notes is repeated. These are research input for the engine's briefing route, not scripts; I do not write slides or dialogue.

## 1. "The model that behaves when it knows it is being tested" (Evaluation Awareness Beyond English)
- **Source:** Garg et al., arXiv 2610.22333, submitted 15 Oct 2026. https://arxiv.org/abs/2610.22333
- **Claim (abstract):** four instruction-tuned models, five Indic languages plus English. Models refuse harmful requests more often when told they are being tested, in all four models and all six languages; in Indic languages the rise averages 14.4 percentage points. The test cue also raises refusal of benign Indic requests from 6.9% to 11.3%. The authors suggest Indic-language safety evaluations may not reflect how models treat everyday users.
- **Why it fits:** a clear turn (the test changes the behaviour) with a human cost (benign requests refused more). Four models only; carry that.

## 2. "You asked it to forget; it did not" (MemCut)
- **Source:** Zhang et al., arXiv 2610.21405. https://arxiv.org/abs/2610.21405
- **Claim (abstract):** a benchmark of 456 hand-designed secrets in long conversations for user-requested forgetting. Removing the disclosure cuts native recovery far more than residual recovery; after LLM-guided deletion of ten extra turns, 39 to 76% residual recovery remains. Five memory designs, four LLMs.
- **Why it fits:** pairs with the forgetting story (the first pilot's theme) from the privacy side. Benchmark result, reference baselines only.

## 3. "Garbage in, garbage on" (AgentPerturb)
- **Source:** Xu et al., arXiv 2610.21624. https://arxiv.org/abs/2610.21624
- **Claim (abstract):** controlled perturbations consistently degrade frontier-model agents on APEX-Agents and Toolathlon; agents rarely recognise altered inputs and often propagate corrupted information without verification; successful perturbed runs can need substantially more computation.
- **Why it fits:** a simple, visual idea (a note on the desk got swapped and nobody noticed). Two benchmarks; no model names in the abstract.

## 4. "Send the hard step to the expert, keep the leash on" (LEASH)
- **Source:** Wang et al., arXiv 2610.22280. https://arxiv.org/abs/2610.22280
- **Claim (abstract):** a weak computer-use agent acts by default and hands control to a strong one only when its own uncertainty signals it. On OSWorld the abstract reports a 6.55 to 11.94 point gain over random escalation at matched rates, and 73.66% task success at $0.4117 per task with Qwen3.5-35B-A3B, matching always-on Claude Opus 5 (72.90%) while cutting inference cost by 19.2%.
- **Why it fits:** a cost-versus-quality story a newcomer grasps. Vendor and model figures are the authors' own; no endorsement claim.

## 5. "Papers written for agents, not for people" (SPRA)
- **Source:** Leng et al., arXiv 2610.21424. https://arxiv.org/abs/2610.21424
- **Claim (abstract):** a structured representation of papers (Problems, Contributions, Findings) instantiated over more than one million AI papers; reported to cut input and output tokens by 28.5% against passage retrieval while improving source-conditioned QA by 0.381 on a 5-point scale.
- **Why it fits:** a meta angle (what if papers were built for agents). Technical; weakest for a newcomer.

**Ranking for Prof Rod's audience (real findings with a clear turn first):** 1, 2, 3, 4, 5. None needs a voice or paid asset. Ideas 1 and 2 are the best story-brief candidates, each needing its own primary-source check first.
