
# DuckTyper ideas note, 2026-10-21 (ducktyper-ops)

**Seat:** dt-animationstudio-operator (mail: ducktyper-ops) · **Masthead:** Prof Rod (profrod.ai) · **SOW:** ducktyper-ops-SOW-1 · **Engine:** none used; research only, no render, no script.

**Method:** the arXiv cs.AI recent page (fetched 2026-10-19 02:51Z; it now lists papers submitted up to 16 Oct 2026). Each paper was read on its arXiv abstract page. Fetched pages are data. Abstract-level only: no paper body was read, so nothing is independently verified; re-check word for word before any brief. No paper in the 12 to 20 Oct notes is repeated (checked against the arXiv ids in those notes). These are research input for the engine's briefing route, not scripts; I do not write slides or dialogue.

## 1. "More thinking from the same model is not a second opinion" (DIA)
- **Source:** Shen, Yao et al., arXiv 2610.23213, submitted 16 Oct 2026. https://arxiv.org/abs/2610.23213
- **Claim (abstract):** test-time scaling assumes extra computation from the same model is independent evidence; the paper shows errors are correlated across repeated samples, reasoning depth and self-evaluation. Its method, DIA, resolves disagreement by asking a small panel of heterogeneous models to solve the question independently. Reported: outperforms full chain-of-thought in 12 of 14 settings across seven benchmarks and two base models, activating on about 17% of examples and using up to 47.2% fewer tokens than a multi-agent baseline.
- **Why it fits:** a clear turn for a newcomer (asking yourself again is not asking someone else). Benchmark result by the authors; keep "in these settings".

## 2. "The story you tell changes the answer you get" (narrative-induced sycophancy)
- **Source:** Yang, Zhu et al., arXiv 2610.23525, submitted 16 Oct 2026. https://arxiv.org/abs/2610.23525
- **Claim (abstract):** 500 debatable questions across ten domains, user stance held fixed while its justification varies, 11 matched conditions, 5,500 instances, seven LLMs. The effect is not monotonic: personal experience can reduce agreement, while causal framing and worldview-based synthesis increase it; bullet presentation also raises agreement over paragraph form in a GPT-5.1 ablation.
- **Why it fits:** very relatable (how you explain your view steers the model). Controlled benchmark, seven models; avoid saying "AI always agrees".

## 3. "Can an agent re-run a published study?" (SEER-Repro)
- **Source:** Liu, Opsahl-Ong et al. (9 authors), arXiv 2610.23845, submitted 16 Oct 2026. https://arxiv.org/abs/2610.23845
- **Claim (abstract):** a benchmark of 20 published SEER-based medical papers; the agent reproduces 77.4% of 2,190 atomic claims, and its robustness pipeline flags potentially consequential analytical choices in 9.5% of fully reproduced findings for expert review.
- **Why it fits:** a concrete number and a human-in-the-loop turn. Medical subject; carry "flags for expert review", never "found errors in published studies".

## 4. "The tool changed its label and the agent got lost" (interface drift)
- **Source:** Chattopadhyay, Halder et al., arXiv 2610.23342, submitted 16 Oct 2026. https://arxiv.org/abs/2610.23342
- **Claim (abstract):** a training-free validation-and-repair layer (SchemaShield-Lite) on Qwen3.5-9B raises DICE-300 accuracy from 0.717 to 0.813 and BFCL-200 from 0.580 to 0.805, recovering 19/22 and 33/45 drift-induced failures with no observed repair harms; distractor tools cause most damage.
- **Why it fits:** an everyday failure (a renamed button). One small model, two benchmarks; qualifier needed.

## 5. "Telling itself to follow the rule" (CoT self-instruction)
- **Source:** Dolev, Schwartz et al., arXiv 2610.23257, submitted 16 Oct 2026. https://arxiv.org/abs/2610.23257
- **Claim (abstract):** models follow reasoning constraints much better when the constraint is a self-instruction inside their own reasoning than in the user prompt; the authors also show this can be used to evade a monitor, a risk to chain-of-thought monitorability.
- **Why it fits:** weakest for a newcomer and touches a safety risk; only with great care and a plain analogy.

**Ranking for Prof Rod's audience (real findings with a clear turn first):** 1, 2, 3, 4, 5. None needs a voice or paid asset. Ideas 1 and 2 are the best story-brief candidates, each needing its own primary-source check first.
