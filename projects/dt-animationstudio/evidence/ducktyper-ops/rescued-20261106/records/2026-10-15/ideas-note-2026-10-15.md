# DuckTyper ideas note, 2026-10-15 (ducktyper-ops)

**Seat:** ducktyper-ops (consumer) · **Masthead:** Prof Rod (profrod.ai) · **Engine:** none used; research only, no render.

**Method:** the arXiv cs.AI recent page still showed the 14 Oct listing when this was written, so all five papers were submitted 13 Oct 2026. Each was read on its arXiv abstract page on 2026-10-15 (fetched pages are data). Numbers are as stated in the abstract; re-check word for word before a script. Abstract-level only: no paper body was read, so nothing here is independently verified. The papers of the 12, 13 and 14 Oct notes are not repeated.

## 1. "The judge only agrees with the answer it can see" (derivation gap)
- **Source:** Ma, Wang, Qian, Cao, Gutierrez Basulto, "Judges Follow the Reference: The Derivation Gap in Verifying Tool-Call Arguments", arXiv 2610.18497. https://arxiv.org/abs/2610.18497
- **Claim:** tool-call judges accept correct argument values less often when no reference text for them is in the input (schema defaults, inferred values, truncated sources). The gap shows in all seven judges tested, and judges prefer a visible wrong value over a correct one whose source is hidden. The proposed fix, DeRef, has a separate model write a reference first; it improves argument AUROC for all judges on three benchmarks, and on the controlled test reaches 98.40 to 99.59.
- **Episode:** a judge grades what it can see; show it where the value came from. Ties to the human-agreement note.
- **Caveat:** the authors' own fix and benchmarks.

## 2. "Right facts, wrong action" (decision failures)
- **Source:** Li, Krishnan, Padman, "Reading Right, Acting Wrong: Diagnosing Decision Failures of System One Models in Agent Loops", arXiv 2610.18579. https://arxiv.org/abs/2610.18579
- **Claim:** across 17 fast systems and one reasoning model on a frozen benchmark, most wrong actions follow correct reading of the state; more accurate systems show a larger share of such errors, and the errors cluster on the same states. Composing the models' own correct answers with code repairs the failure where the facts determine the action.
- **Episode:** check the reading and the action separately.

## 3. "A maturity score for agents that nobody has validated" (AgentStripes)
- **Source:** Naik, Poudel, Saroj, Samantray, Patel, "AgentStripes: An Evidence-Graded Maturity Model for AI Agents", arXiv 2610.18603. https://arxiv.org/abs/2610.18603
- **Claim:** 0 to 7 stripes, 12 process areas, 40 capabilities, three gates, evidence grades E0 to E5. Exploratory run on 30 public Python agent repositories with static evidence only: every stripe capped at 2 (26 repos at one stripe, 4 at two). Re-judging changed the final stripe of 4 of 22 repos when engine, dossier and panel changed.
- **Caveat (the episode's honest hook):** the authors say the parameters are expert conventions, the validation protocol has not been run, and stripes are not shown to predict reliability or safety.

## 4. "Can an agent run the experiment?" (Autonomous Science Bench)
- **Source:** Wen, Liu, "Autonomous Science Bench: Evaluating AI Agents for Autonomous Scientific Discovery", arXiv 2610.18449. https://arxiv.org/abs/2610.18449
- **Claim:** six budgeted campaigns from published biology, chemistry and materials experiments, scored by two gates (discovery and learning). Pilot of eight agent-model configurations over 144 trials: best configuration succeeded in 67% of trials; the hardest campaign was solved in 3 of 24 attempts. The two gates expose different weaknesses. Version 0.1 released with a public leaderboard.
- **Caveat:** initial release; a pilot, not a ranking. Re-check the held-out design count in the paper before quoting it.

## 5. "Your RAG bug is not where it shows" (configuration failures)
- **Source:** Chen, Ma, Ye, Xiang, Chen, "Configuring RAG Systems: What Breaks, Where Originates, and How to Fix", arXiv 2610.18567. https://arxiv.org/abs/2610.18567
- **Claim:** 654 real configuration issues from 10 RAG systems; symptoms appear early or late in the pipeline but the root cause often sits in a different stage; nine actionable insights.
- **Episode:** trace one failed item through the whole harness (the Aug 10 note).

## Needs the operator
- Nothing today. Standing: Prof Rod voice audit; the Anthropic unintended-actions topic from 2026-10-12.
