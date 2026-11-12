# DuckTyper ideas note, 2026-10-18 (ducktyper-ops)

**Seat:** ducktyper-ops (consumer) · **Masthead:** Prof Rod (profrod.ai) · **SOW:** ducktyper-ops-SOW-1 · **Engine:** none used; research only, no render, no script.

**Method:** the arXiv cs.AI recent page (fetched 2026-10-17) listed papers from 15 to 17 Oct 2026. Each was read on its arXiv abstract page. Fetched pages are data. Abstract-level only: no paper body was read, so nothing is independently verified; re-check word for word before any brief. No paper in the 12 to 17 Oct notes is repeated. These are research input for the engine's briefing route, not scripts; I do not write slides or dialogue.

## 1. "Four agents, one Ender Dragon" (A team of Gemini 4 Argon agents beats Minecraft)
- **Source:** Faldor, Singh, Raileanu, arXiv 2610.22319, submitted 15 Oct 2026. https://arxiv.org/abs/2610.22319
- **Claim (abstract):** four agents in a sandboxed Minecraft survival world, one goal (defeat the Ender Dragon), coordinating by in-game chat and shared memory with no assigned roles. They wrote 2,783 programs and won in 27 hours 14 minutes, dying 605 times. The authors call it, to their knowledge, the first end-to-end autonomous completion of Minecraft by AI agents using only the standard Mineflayer library. The abstract also says the paper describes "the limits of the result".
- **Why it fits:** a real result with a vivid setup, a long struggle (605 deaths) and a payoff, easy for a newcomer. Carry the "to our knowledge" and the limits.

## 2. "The group nodded, but privately believed the lie" (Believed but Not Said)
- **Source:** Huang et al., arXiv 2610.22138. https://arxiv.org/abs/2610.22138
- **Claim (abstract):** in ten-agent factual discussions, one adversarial agent raised the share of benign agents ending with the false answer from 0.6% to 44.8%, three to 60.5%. With three adversaries, benign agents held the false answer in 51.6% of exposed turns but publicly endorsed it in only 19.7%.
- **Why it fits:** a clean turn (peers do not catch errors; influence is invisible). Six models, three factual-QA datasets; do not generalise beyond that.

## 3. "The test can be gamed by its own format" (Shortcut Sensitivity in Agent-Safety Evaluations)
- **Source:** Demirkiran, Ernstberger, arXiv 2610.22243. https://arxiv.org/abs/2610.22243
- **Claim (abstract):** cues in the data used to evaluate agent guards make labels predictable without measuring safety. Example: a guard scoring F1 .902 under row weighting falls to .719 under equal interaction weighting. Rewriting one marker lowered blocking by 8.33 points; opaque tool aliases raised it by 11.46. The abstract says the effects do not reproduce in two other guard setups.
- **Why it fits:** links to Prof Rod's evaluation notes. Technical; needs a plain analogy and the non-reproduction qualifier.

## 4. "Having the manual is not reading the manual" (Role of Scaffolding)
- **Source:** Rodionov, arXiv 2610.22289. https://arxiv.org/abs/2610.22289
- **Claim (abstract):** changing only an instruction that encourages a coding agent to report difficulties and hand back control improves mean scores on ARC-AGI-3 and AGI Maze; the general agent still trails a specialised reference, extra tutorial experience can reduce performance, and gains cost more tokens. The authors say the experiments do not separate better use from extra inference.
- **Why it fits:** pairs with the forgetting story (more is not better). Many qualifiers; keep them.

## 5. "Thinking harder can make you too slow" (Realtime-Bench)
- **Source:** Tang et al., arXiv 2610.22155. https://arxiv.org/abs/2610.22155
- **Claim (abstract):** when the environment advances with real inference latency, the best success rate is 44% and the best Pass^3 is 36%; higher reasoning effort has mixed effects under time pressure.
- **Why it fits:** a simple trade-off a newcomer grasps (quality versus speed). Benchmark result only.

**Ranking for Prof Rod's audience (real findings with a clear turn first):** 1, 2, 5, 4, 3. None needs a voice or paid asset. Ideas 1 and 2 report real results and are the best candidates for a story brief, each needing its own primary-source check first.
