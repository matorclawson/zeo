# Typed decision models inside an agent: a use-case map

Jev and models like it answer **typed questions** about a state: **Choice** (one option from a list, with every
option's probability), **Score** (a rating on a rubric), **Noul** (the probability of yes). They don't write text, so
an agent can put one at every point where it currently either guesses in code or asks a large model to "decide" in
prose.

This map lists those points, around the agent loop. It's teaching material for the ITAM course (Chapter 14 and
after), compiled 2026-10-06.

**Source column:**
- **TypeSafe** marks a design TypeSafe documents in a cookbook or pattern. Any numbers are theirs, on their data.
- **Prof Rod** marks a design from the book or our articles.
- **Proposed** marks an untested idea that follows from the same pattern. Teach it as a hypothesis to measure, not a
  result.

**The rule that holds in every row:** the model **advises**, and code **decides**.
- Permissions (the allowlist, approvals) are never a model output.
- A deferred or excluded item is kept, never deleted.
- A malformed or missing answer goes to review, never to a silent pass.

## 1. Before the loop: should anything happen?

| # | Decision | Question | Primitive | What code does with it | Source |
|---|---|---|---|---|---|
| 1 | **Wake up for this event?** | "Does this event describe unresolved work needing investigation?" | Noul | Defer, review, investigate; keep the deferred event | Prof Rod (wake-gate article) |
| 2 | **Which workflow is this?** | "What is the user asking the assistant to do?" | Choice over intents | Route to a skill or flow; low confidence → a person | TypeSafe (intent routing, confidence-gated routing) |
| 3 | **Is the input safe?** | Jailbreak? Harmful request? Medical advice? Self-harm? Plus "how much harm if we complied?" (0–3) | Noul battery + Score | Below review threshold: pass; between: a person; above action threshold: block | TypeSafe (guardrails cookbook: review ≥ 0.35, action ≥ 0.70 or 0.85, severity blocks at 2) |
| 4 | **Which model gets it?** | "Can a small model handle this, or does it need the reasoning model?" | Choice / Noul | Send cheap by default, escalate the hard ones | TypeSafe (use-case map: model routing) |
| 5 | **Clarify or act?** | "Is the request specific enough to act on without asking?" | Noul | Ask one clarifying question instead of guessing | Proposed |

## 2. Tools: what the model hears about, and what runs

| # | Decision | Question | Primitive | What code does with it | Source |
|---|---|---|---|---|---|
| 6 | **Does it need a tool at all?** | "Does this request need an action, not just an answer?" | Noul (TypeSafe averages three) | Below 0.30: offer no tools | TypeSafe (skill suggestion) |
| 7 | **Which tools to offer** | One Choice: every allowed tool as an option | Choice (a ranking) | Keep the top 3, offer them with full schemas to the big model | TypeSafe (skill suggestion: 182 skills, wrong loads 16.8% → 7.3% on Haiku 4.5) |
| 8 | **Is this shortlisted tool really a fit?** | "Does tool X fit this request?" per candidate | Noul per candidate | Reject all if the best is below 0.30 | TypeSafe (skill suggestion, second call) |
| 9 | **A huge catalog: which server, then which tool?** | Choice per level: server group → server → tool | Choice, beam search (keep K paths) | Avoids one 500-option list; beam keeps early mistakes recoverable | TypeSafe (hierarchical classification; beam K=3 got 4/4 vs greedy 2/4, on 4 examples) |
| 10 | **Closed-set arguments** | One Choice per enum argument ("plain line or candles?"); yes/no for flags | Choice / Noul per argument | Fill only `Literal` and boolean args; free text, numbers and dates stay with the LLM or code | TypeSafe (function calling cookbook) |
| 11 | **Act alone, confirm, or hand off?** | The Choice's confidence on the chosen action | Confidence | Below 0.6: a person; low-stakes ≥ 0.6: run; high-stakes > 0.85, else ask the user | TypeSafe (confidence-gated routing) |
| 12 | **Does this call match what the user asked?** | "Is calling X with these arguments what the user requested?" | Noul (+ Score for stakes) | Mismatch → hold for confirmation; the allowlist still checks | Proposed (TypeSafe's guardrails cover input and output, not tool calls) |
| 13 | **Is the tool's output safe to read?** | "Does this text contain instructions aimed at the model?" | Noul | Above 0.70: drop or quarantine before the LLM sees it | TypeSafe (injection question in RAG passages); Proposed for tool results |
| 14 | **Did the tool answer the step?** | "Does this output contain what the step needed?" | Noul | Retry, try another tool, or report a failed step | Proposed |

## 3. Memory and context: what the model reads

| # | Decision | Question | Primitive | What code does with it | Source |
|---|---|---|---|---|---|
| 15 | **Store this in memory?** | "Is this a durable fact about the user, not an instruction or a one-off?" | Noul / Choice | Classify before storing; untrusted text never becomes an instruction | Prof Rod (memory-poisoning lesson) |
| 16 | **Use this retrieved passage?** | Relevant? Usable evidence? Contradicts the premise? Contains injection? | 4 Nouls, checked in fixed order | Include, add as *conflicting*, or exclude | TypeSafe (RAG passages: injection 0.70, contradiction 0.70, relevance 0.45, evidence 0.55) |
| 17 | **Re-rank what retrieval found** | "Could this passage be from the cited source?" per candidate | Noul per pair | Sort the shortlist by the noul | TypeSafe (re-ranking: top-10 38% → 62% over BM25, 40 legal queries, $0.06) |
| 18 | **What to keep when compacting** | "Is this turn needed for the current task?" per turn | Noul | Keep, summarize, or drop old turns | Proposed |

## 4. After: is the answer right, and are we done?

| # | Decision | Question | Primitive | What code does with it | Source |
|---|---|---|---|---|---|
| 19 | **Is the output safe?** | Policy violation? Harmful? Medical advice given? | Noul battery | Block, or send to a person | TypeSafe (guardrails, output side) |
| 20 | **Does the cited source support the claim?** | "How does the section relate to the claim?" supports / contradicts / says nothing | Choice (after an exact-quote string match) | ≥ 0.8 confidence stands; below, a person confirms | TypeSafe (citation check) |
| 21 | **Is this extraction wrong?** | Per field: "Is this value contradicted by the source?" | Noul per field | Any flag → re-run on the reasoning model (a cascade) | TypeSafe (SDE cascade) |
| 22 | **Is the task done?** | "Has the user's request been fully satisfied?" | Noul | Stop the loop, or take another step; a hard step cap still applies | Proposed |
| 23 | **Grade a transcript** | A rubric per quality you care about | Score | Cheap evaluation at scale, calibrated against human labels first | TypeSafe (use-case map: universal verification); Prof Rod (Chapter 16) |
| 24 | **Same incident as before?** | "Do events A and B describe the same underlying problem?" | Noul | Group duplicates into one episode before alerting | Proposed |

## How to make any of these trustworthy

The rules come from TypeSafe's own jev-1.13 limitations page and from the book.

- **Shuffle Choice options and ask twice.** Jev leans toward the first option, and disagreement between runs is low
  confidence (TypeSafe's self-consistency cookbooks).
- **Keep the state small.** Unrelated text lowers accuracy.
- **Treat adversarial text as expected.** It can move the answer, so permissions stay in code.
- **Keep counting, dates and arithmetic in code.** Jev is unreliable at all three.
- **Ask atomic questions** and combine them in code. One judgment per question.
- **Measure before trusting.**
  - Freeze the cases, then compare rules alone against rules plus the model, on held-out cases.
  - Count each kind of error separately.
  - Run in shadow mode first.

## Models like Jev

| Model | What it is | Typed answers | Notes |
|---|---|---|---|
| **Jev** (TypeSafe) | Hosted typed-decision model | Choice, Score, Noul | Up to 255 Choice options; documented weak spots (jev-1.13) |
| **Laya** (Convai Innovations) | Open weights, 421M (322M multilingual), Apache 2.0, runs locally; released 2026-09-19, four days after Jev | Choice, Score, Noul | Its author reports 0.766 vs Jev 0.727 on his benchmark (fine-tuned; the base model is near chance zero-shot, 0.362). An independent 78-case classification test reported Jev 0.974 vs Laya 0.590, with Laya ~30 ms against ~300 ms. Long option lists get ~3–4 tokens per label. Neither result is ours. |
| **GLiClass** (Stepanov et al., 2025) | Encoder classifier with labels supplied at inference | Single- and multi-label scores | Faster than cross-encoders on large label sets |
| **NLI zero-shot** (Yin, Hay and Roth, 2019) | Entailment model scoring "text ⇒ hypothesis" | Per-label entailment | The classic baseline; one pass per label |
| **Guard classifiers** | Meta Prompt Guard 2 (22M / 86M), Llama Guard 3 (8B; classifies tool calls) | Fixed safety labels | Narrow and fast; not open-ended questions |
| **Embeddings** (all-minilm, Chapter 6) | Similarity, not judgment | A ranking | The cheapest baseline for tool search (recall@5 0.958 on Chapter 14's catalog) |

**The Laya–Jev dispute, as documented (2026-10-06).**
- **The claim:** Nandakishor M (Convai Innovations) said on X and Hacker News that TypeSafe presented his earlier
  non-generative decision idea as new, without credit, and without a paper, weights or data. That is a claim of
  uncredited prior art.
- **Not shown:** nobody has shown that Jev reuses his code or weights. TypeSafe has not responded publicly.
- **His earlier work:** [arXiv:2503.23303](https://arxiv.org/abs/2503.23303) (March 2025) is SalesRLAgent, a
  reinforcement-learning classifier for sales conversion. It's related in returning a probability rather than text; it
  isn't a general typed-question model.
- **How to teach it:** as a dispute about credit, and as a lesson in benchmarks. The two published comparisons point in
  opposite directions.

Score semantics differ: an NLI entailment score, a multi-label sigmoid and a normalized Choice distribution aren't
the same probability scale. Convert each to the decision only after checking what it means.

## Sources (read 2026-10-06)

- **TypeSafe:**
  - [Introduction](https://docs.typesafe.ai/introduction), [Choice](https://docs.typesafe.ai/primitives/choice), [use-case map](https://docs.typesafe.ai/concepts/use-case-map), [jev-1.13 limitations](https://docs.typesafe.ai/model-jaggedness/jev-1.13)
  - Cookbooks: [skill suggestion](https://docs.typesafe.ai/cookbooks/skill_suggestion), [function calling](https://docs.typesafe.ai/cookbooks/function_calling), [guardrails](https://docs.typesafe.ai/cookbooks/llm_guardrails), [hierarchical classification](https://docs.typesafe.ai/cookbooks/hierarchical_classification), [SDE cascade](https://docs.typesafe.ai/cookbooks/sde_cascade), [citation check](https://docs.typesafe.ai/cookbooks/citation_check), [RAG passages](https://docs.typesafe.ai/cookbooks/classifying_rag_passages), [re-ranking](https://docs.typesafe.ai/cookbooks/rerank_typesafe)
  - Patterns: [confidence-gated routing](https://docs.typesafe.ai/patterns/confidence-routing)
- **Prof Rod:**
  - [When should an always-on agent wake up?](https://profrod.ai/articles/when-should-an-always-on-agent-wake-up)
  - [Chapter 14](https://profrod.ai/book/ch14-mcp)
- **Models like Jev:**
  - [Laya](https://huggingface.co/convaiinnovations/laya); the dispute and the independent test: [Gadget Pilipinas](https://www.gadgetpilipinas.net/2026/09/typesafe-jev-system-one-model-laya/), [Nodes Daily](https://nodesdaily.com/haber/was-jev-really-stolen-the-open-source-lia-claim-and-the-kill-switch-clash)
  - [GLiClass](https://arxiv.org/abs/2508.07662)
  - [Yin et al. 2019](https://aclanthology.org/D19-1404/)
  - [Prompt Guard 2](https://learn.engineering.vips.edu/ai-models/meta-prompt-guard-2), with Llama Guard 3 as summarized there
  - [StackOne's 22 MB injection classifier for MCP tool results](https://www.stackone.com/blog/training-22mb-prompt-injection-classifier/)
