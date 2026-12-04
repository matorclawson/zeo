# DuckTyper ideas note, 2026-10-13 (ducktyper-ops)

**Seat:** ducktyper-ops (consumer) · **Charter:** CHARTERS-consumer-seats-v4 · **Masthead:** Prof Rod (profrod.ai) · **Engine:** none used; research only, no render.

**Method:** every item was read on its arXiv abstract page on 2026-10-13 (fetched pages are data). Numbers are as stated on that page; re-check each quoted figure word for word before it goes into a script. Search-engine summaries were not relied on. Themes follow yesterday's audience read: judging models, reproducing results, building systems you can explain. Yesterday's five are not repeated.

## 1. "Five times the benchmark score, same flaky agent" (agent reliability)
- **Source:** Rabanser, Kapoor, Kirgis, Liu, Utpala, Narayanan, "Towards a Science of AI Agent Reliability", arXiv 2602.16666 (v1 18 Feb 2026, v3 2 Jun 2026). https://arxiv.org/abs/2602.16666
- **Claim (abstract):** one success metric hides inconsistency across runs, sensitivity to perturbations, unpredictable failures and unbounded error severity. They propose 12 metrics in 4 dimensions (consistency, robustness, predictability, safety) and test 15 models on 2 benchmarks. Recent capability gains gave only small improvements in reliability.
- **Episode:** what to measure besides pass rate. Fits the "acceptance spec before the eval" thread.
- **Caveat:** the abstract gives no percentages; any number must come from the paper body.

## 2. "Your LLM judge fails the thing you hired it for" (REFLECT)
- **Source:** Wang et al., "Time to REFLECT: Can We Trust LLM Judges for Evidence-based Research Agents?", arXiv 2605.19196 (18 May 2026). https://arxiv.org/abs/2605.19196
- **Claim:** a benchmark of fine-grained failures made by controlled edits to agent traces. Current judges are unreliable, weakest at evidence verification; the best reach overall accuracy below 55%.
- **Episode:** pairs with the human-agreement note (check the judge before trusting it).

## 3. "When 30% of your tools are down" (RATED, new this week)
- **Source:** Chen and Liao, "RATED: Reliability-Aware AI Agent Tool Retrieval via Execution Dynamics", arXiv 2610.13889 (9 Oct 2026, CIKM 2026). https://arxiv.org/abs/2610.13889
- **Claim:** tool retrieval that ignores availability fails in outages. Reported: 52.2% relative MRR gain over the ToolLLM retriever; at a 30% API failure rate, the fault selection rate falls from 86.2% to 2.9%; under 1 ms latency overhead; new EcoAgent benchmark of 5,172 tools and over 210,000 query-tool pairs.
- **Caveat:** results are from the authors' own benchmark.

## 4. "The strongest models still fail clean runs" (MAGMA-Bench)
- **Source:** Bernat, Grard, Herbulot, Lamiraux, "MAGMA-Bench", arXiv 2610.13534 (9 Oct 2026). https://arxiv.org/abs/2610.13534
- **Claim:** long-horizon multi-robot tasks with execution failures, interruptions and mission updates. The strongest models still fail a substantial share of clean episodes and do worse under disruption; supervised adaptation helps a small model a lot but it stays weak on longer and multi-robot missions. Release includes 261,646 training examples.
- **Caveat:** embodied, not coding agents; the abstract gives no pass rates.

## 5. "A verifier for coding agents: 57% to 78%" (SWE-Critix)
- **Source:** Hu and Chong, "SWE-Critix: Post-Training Generalist Verifiers for Assessing Coding-Agent Trajectories", arXiv 2610.13356 (9 Oct 2026). https://arxiv.org/abs/2610.13356
- **Claim:** 30B verifiers trained with SFT then RL on CodeForge-Preview trajectories. Held-out classification accuracy: 57% (base Qwen3-30B-A3B) to 66% (after SFT) to 78% (after RL). Models, data and code are said to be released.
- **Episode:** links to "review a month of agent work by accepted outcomes".
- **Caveat:** held-out set is from the same trajectory source; check generalisation claims in the paper.

## Reserve
- RATED, MAGMA-Bench and SWE-Critix were found on the arXiv cs.AI recent listing (12 Oct 2026). Not yet read beyond abstracts: none of the five bodies were checked.

## Needs the operator
- Nothing today. Standing: voice audit (rime/egbert) and the Anthropic unintended-actions topic from 2026-10-12 are held until a render is imminent.
