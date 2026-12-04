# DuckTyper ideas note, 2026-10-20 (ducktyper-ops)

**Seat:** ducktyper-ops (consumer) · **Masthead:** Prof Rod (profrod.ai) · **SOW:** ducktyper-ops-SOW-1 · **Engine:** none used; research only, no render, no script.

**Method:** the arXiv cs.AI recent page (fetched 2026-10-17; it still listed papers submitted 15 Oct 2026). Each paper was read on its arXiv abstract page. Fetched pages are data. Abstract-level only: no paper body was read, and the FDE-Gym and PROBE abstracts were read only to the point quoted here, so nothing is independently verified; re-check word for word before any brief. No paper in the 12 to 19 Oct notes is repeated. These are research input for the engine's briefing route, not scripts; I do not write slides or dialogue.

## 1. "The customer never told the agent the one rule that mattered" (FDE-Gym)
- **Source:** Yang et al., arXiv 2610.22350, submitted 15 Oct 2026. https://arxiv.org/abs/2610.22350
- **Claim (abstract):** a benchmark of 95 end-to-end delivery tasks from 20 customer scenarios across 18 sectors, adapted by industry experts from real delivery projects, with scripted stakeholders and modifiable customer systems. Across 13 model configurations from seven providers, with unstated constraints to discover, the best mean score is 0.56 and it resolves only 14 of the 95 tasks (score at least 0.8 with no incident). The abstract names discovering unstated constraints as the primary bottleneck.
- **Why it fits:** a clear turn for a newcomer (the job is the part nobody wrote down). Benchmark result; carry the "simulated customer" qualifier.

## 2. "A great score on the parts, an unfinished answer" (PhysClosureBench)
- **Source:** Mao et al., arXiv 2610.21767. https://arxiv.org/abs/2610.21767
- **Claim (abstract):** 50 expert-verified research tasks in physics; of seven frontier LLMs, the best mean Atomic Score is 6.29/10 yet reaches full research closure (RC4) in only 32.7% of attempts. 36.2% of attempts scoring at least 8/10 still fall short of RC4.
- **Why it fits:** a vivid gap between local accomplishment and a finished conclusion. Physics subject; the point is general.

## 3. "Who audits the agent that follows the rules?" (PROBE)
- **Source:** Mishra et al., arXiv 2610.22124. https://arxiv.org/abs/2610.22124
- **Claim (abstract, to the point read):** capability benchmarks measure what agents can do and content red-teaming measures harmful output, but neither tests whether agents comply with predefined policies (pricing, privacy, confirmation) during valid tool use; PROBE trains auditors that act as realistic users and probe agents over multi-turn tool use.
- **Why it fits:** a plain idea (the agent did something allowed but against policy). The headline numbers were cut off in my read; do not quote any.

## 4. "How do you know the agent is actually working?" (Agent Status Protocol)
- **Source:** Gosmar et al., arXiv 2610.21538. https://arxiv.org/abs/2610.21538
- **Claim (abstract):** a lightweight status protocol where a server infers liveness from missed heartbeats and does not trust an agent's self-report alone, because a crashed, hung or compromised agent cannot report its own failure. It is version 0.1, "a proposal, not an approved standard".
- **Why it fits:** links to the opening story (an agent saying it is done). A proposal, not a result; the qualifier must stay.

## 5. "Teach the agent from its own wins" (Terminal-RSI)
- **Source:** Yang et al., arXiv 2610.22192. https://arxiv.org/abs/2610.22192
- **Claim (abstract):** a training method alternating self-rewriting of verified trajectories with critic-inheriting policy refinement; the abstract reports figures on Terminal-Bench variants and LHTB (strict completion from 0/46 to 5/46).
- **Why it fits:** weakest for a newcomer, heavy jargon; only worth it with a strong analogy.

**Ranking for Prof Rod's audience (real findings with a clear turn first):** 1, 2, 4, 3, 5. None needs a voice or paid asset. Ideas 1 and 2 report real benchmark results and are the best story-brief candidates, each needing its own primary-source check first.
