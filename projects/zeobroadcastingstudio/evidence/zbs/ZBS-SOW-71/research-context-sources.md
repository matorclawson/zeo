# How do AI agents manage context? Research brief

Agent Concepts series (Rasa x Prof Rod). The audience is practitioner AI product engineers who have prototyped chat or voice agents with tools.

- Prepared: 2026-09-30. Every source below was read on 2026-09-30.
- Raw notes: `/Volumes/ZeoWork/tmp/zbs/research/context-raw/` holds one `.md` per source, each with its URL, author, date and the full extracted text. The original downloads are in `context-raw/html/`.
- Quote rule: every quote in a blockquote below is copied exactly from the fetched page. The only changes are PDF line-break hyphens rejoined (Lost in the Middle, Shi et al.). Each quote is 40 words or fewer. Section 7 records the automated check.
- All pages were fetched successfully. One exception: Karpathy's original post on X was **not** fetched. His line appears here only as LangChain quotes it (C3).

---

## 0. Source register

| Key | Title | Author / org | Published | URL | Kind |
|---|---|---|---|---|---|
| ANT-CE | Effective context engineering for AI agents | Anthropic Applied AI team (P. Rajasekaran, E. Dixon, C. Ryan, J. Hadfield) | 2025-09-29 | https://www.anthropic.com/engineering/effective-context-engineering-for-ai-agents | Vendor engineering guidance (practice + opinion; no new measurements) |
| CHROMA | Context Rot: How Increasing Input Tokens Impacts LLM Performance | Kelly Hong, Anton Troynikov, Jeff Huber (Chroma) | 2025-07-14 | https://www.trychroma.com/research/context-rot (redirected from research.trychroma.com/context-rot) | Technical report, controlled measurements, 18 models |
| LC-4 | Context Engineering (for agents) | The LangChain Team | 2025-07-02 | https://www.langchain.com/blog/context-engineering-for-agents (redirected from blog.langchain.com) | Vendor blog, taxonomy (write/select/compress/isolate) |
| LC-RISE | The rise of "context engineering" | Harrison Chase (LangChain) | 2025-06-23 | https://www.langchain.com/blog/the-rise-of-context-engineering | Vendor blog, definition (opinion) |
| LITM | Lost in the Middle: How Language Models Use Long Contexts | N. F. Liu, K. Lin, J. Hewitt, A. Paranjape, M. Bevilacqua, F. Petroni, P. Liang | arXiv v3 2023-11-20; TACL vol. 12, 2024 | https://arxiv.org/abs/2307.03172 ; https://aclanthology.org/2024.tacl-1.9/ | Peer-reviewed paper, controlled measurements |
| SHI | Large Language Models Can Be Easily Distracted by Irrelevant Context | F. Shi, X. Chen, K. Misra, N. Scales, D. Dohan, E. Chi, N. Schärli, D. Zhou | ICML 2023 | https://arxiv.org/abs/2302.00093 | Peer-reviewed paper, measurements (GSM-IC) |
| NOLIMA | NoLiMa: Long-Context Evaluation Beyond Literal Matching | A. Modarressi et al. | ICML 2025 (arXiv v3 2025-07-09) | https://arxiv.org/abs/2502.05167 | Peer-reviewed paper, measurements |
| LABAN | LLMs Get Lost In Multi-Turn Conversation | P. Laban, H. Hayashi, Y. Zhou, J. Neville | arXiv 2025-05-09 | https://arxiv.org/abs/2505.06120 | Preprint, measurements (simulated conversations) |
| ANT-MA | How we built our multi-agent research system | Anthropic | 2025-06-13 | https://www.anthropic.com/engineering/multi-agent-research-system | Vendor engineering post; internal evals |
| ANT-CM | Managing context on the Claude Developer Platform | Anthropic | 2025-09-29 | https://claude.com/blog/context-management (redirected from anthropic.com/news/context-management) | Product announcement; internal evals |
| ANT-CW | Context windows (Claude API docs) | Anthropic | live docs, read 2026-09-30 | https://platform.claude.com/docs/en/build-with-claude/context-windows | Vendor docs |
| ANT-LC | Prompting best practices: Long context prompting | Anthropic | live docs | https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices#long-context-prompting | Vendor docs |
| OAI-41 | GPT-4.1 Prompting Guide (archived recipe) | OpenAI | 2025-04-14 | https://developers.openai.com/cookbook/examples/gpt4-1_prompting_guide | Vendor guidance; internal testing |
| GOOG-LC | Long context (Gemini API docs) | Google | last updated 2026-06-22 | https://ai.google.dev/gemini-api/docs/long-context | Vendor docs |
| COG | Don't Build Multi-Agents | Walden Yan (Cognition) | 2025-06-12 | https://cognition.com/blog/dont-build-multi-agents | Practitioner opinion (counterpoint) |
| BREUNIG | How Long Contexts Fail | Drew Breunig | 2025-06-22 | https://www.dbreunig.com/2025/06/22/how-contexts-fail-and-how-to-fix-them.html | Independent blog; secondary synthesis |
| M-CTX | Context Management | Rasa (Mantle docs) | undated live docs | https://mantle.rasa.com/mantle/context | Product docs |
| M-SYS | System Prompt | Rasa (Mantle docs) | undated live docs | https://mantle.rasa.com/reference/system-prompt | Product docs |
| M-LOOP | Execution Loop | Rasa (Mantle docs) | undated live docs | https://mantle.rasa.com/reference/execution-loop | Product docs |
| M-SCOPE | Scoped Instructions | Rasa (Mantle docs) | undated live docs | https://mantle.rasa.com/build-guide/scoped-instructions | Product docs |
| M-TPL | Prompt templates | Rasa (Mantle docs) | undated live docs | https://mantle.rasa.com/reference/prompt-templates | Product docs (verbatim templates) |
| M-FULL | Mantle llms-full.txt | Rasa | read 2026-09-30 | https://mantle.rasa.com/llms-full.txt | Used only to check what the docs do *not* say (history) |

---

## 1. What context engineering is, and how it differs from prompt engineering

### C1. Context engineering means curating everything the model sees on a call, not only the instructions you write.

> Context engineering refers to the set of strategies for curating and maintaining the optimal set of tokens (information) during LLM inference, including all the other information that may land there outside of the prompts.

Source: ANT-CE (Anthropic, 2025-09-29, read 2026-09-30).

> Prompt engineering refers to methods for writing and organizing LLM instructions for optimal outcomes

Source: ANT-CE.

> Context engineering is the art and science of curating what will go into the limited context window from that constantly evolving universe of possible information.

Source: ANT-CE.

- **Supports:** a working definition. It also supports the contrast that prompt engineering covers the instructions, while context engineering covers every token (system instructions, tools, MCP, external data, message history). ANT-CE lists these components in its own parenthetical.
- **Does NOT support:** any claim that prompt engineering is obsolete. Anthropic calls context engineering "the natural progression of prompt engineering." This is a definition and an opinion, not a measurement.
- **Safe narration:** "Prompt engineering is about how you write the instructions. Context engineering is the bigger job: deciding which tokens the model sees on each call. That includes instructions, tool definitions, retrieved data and conversation history."

### C2. For agents, context gets rebuilt on every step of the loop.

> An agent running in a loop generates more and more data that could be relevant for the next turn of inference, and this information must be cyclically refined.

Source: ANT-CE.

> Context engineering is the art and science of filling the context window with just the right information at each step of an agent’s trajectory.

Source: LC-4 (LangChain Team, 2025-07-02).

> Context engineering is building dynamic systems to provide the right information and tools in the right format such that the LLM can plausibly accomplish the task.

Source: LC-RISE (Harrison Chase, 2025-06-23).

- **Supports:** framing context engineering as a *system* that runs each step, not a static prompt.
- **Does NOT support:** a single canonical definition. Chase says his definition "builds upon recent takes on this from Tobi Lutke, Ankur Goyal, and Walden Yan." These are all opinions.
- **Safe narration:** "In an agent, the prompt isn't written once. It's assembled again before every model call, from everything that's happened so far."

### C3. The Karpathy line (secondary only)

LangChain quotes Karpathy as saying context engineering is the "…delicate art and science of filling the context window with just the right information for the next step." (LC-4). **The original post on X was not fetched or verified.** If this quote is used, attribute it as "as quoted by LangChain."

### C4. Mechanically, "context" is everything in the request, and a plain chat API resends the history.

> Everything in the request counts toward the context window: the system prompt, every message in messages (including tool results, images, and documents), and your tool definitions.

Source: ANT-CW (Anthropic docs, read 2026-09-30).

> Input phase: Contains all previous conversation history plus the current user message

Source: ANT-CW, describing the *standard* API behavior.

- **Supports:** tool definitions and tool results use the same budget as instructions. In the default API pattern, history accumulates.
- **Does NOT support:** the idea that every product sends full history. Anthropic's own footnote says chat interfaces such as claude.ai can manage the context window 'on a rolling "first in, first out" basis.'
- **Safe narration:** "The model has no memory between calls. Whatever you put in the request is all it knows: system prompt, tool definitions, tool results, history. By default, history just keeps piling up."

---

## 2. Why "send the model everything" fails

### C5. Context is a finite resource. More tokens bring diminishing returns, and "attention budget" is a metaphor.

> as the number of tokens in the context window increases, the model’s ability to accurately recall information from that context decreases.

Source: ANT-CE, describing needle-in-a-haystack findings it calls "context rot."

> Context, therefore, must be treated as a finite resource with diminishing marginal returns.

Source: ANT-CE.

> LLMs have an “attention budget” that they draw on when parsing large volumes of context.

Source: ANT-CE.

> These factors create a performance gradient rather than a hard cliff: models remain highly capable at longer contexts but may show reduced precision for information retrieval and long-range reasoning

Source: ANT-CE.

> more context isn't automatically better. As token count grows, accuracy and recall degrade, a phenomenon known as context rot.

Source: ANT-CW.

- **Supports:** the "finite resource" framing, and degradation as a *gradient*. Anthropic's architectural explanation covers n² pairwise attention, training on mostly shorter sequences, and position-encoding interpolation.
- **Does NOT support:**
  - a hard threshold ("after N tokens it forgets");
  - any specific percentage;
  - treating "attention budget" as a literal quantity.

  Anthropic's architectural explanation is its own reasoning, not a measurement reported in the post.
- **Safe narration:** "Context is a budget. Every extra token has a cost. It isn't a cliff where the model suddenly forgets. It's a slope: the more you pile in, the less reliably it finds and uses the piece that matters."

### C6. Chroma's measurements show degradation with input length even on simple, fixed-difficulty tasks.

> We observe that model performance varies significantly as input length changes, even on simple tasks.

Source: CHROMA (Hong, Troynikov, Huber, 2025-07-14).

> In this report, we evaluate 18 LLMs, including the state-of-the-art GPT-4.1, Claude 4, Gemini 2.5, and Qwen3 models.

Source: CHROMA.

> our experiments hold task complexity constant while varying only the input length—allowing us to directly measure the effect of input length alone.

Source: CHROMA.

> Across all experiments, model performance consistently degrades with increasing input length.

Source: CHROMA.

**Measurement conditions (from the report):**
- Tasks: needle-in-a-haystack extensions (Paul Graham essays and arXiv haystacks), LongMemEval conversational QA, and a repeated-words copy task.
- 8 input lengths × 11 needle positions per NIAH configuration. Temperature 0 where allowed.
- A GPT-4.1 judge aligned to more than 0.99 agreement with human labels. 194,480 total LLM calls in the NIAH work.
- Models: the 2025 generation (Claude Opus 4 / Sonnet 4 / 3.7 / 3.5 / Haiku 3.5, o3, GPT-4.1 family, GPT-4o, GPT-4 Turbo, GPT-3.5 Turbo, Gemini 2.5 Pro / Flash, 2.0 Flash, Qwen3 235B / 32B / 8B). Not every model ran in every experiment.
- **Explicit limits:**
  - "We also do not explain the mechanisms behind this performance degradation."
  - The tasks are deliberately simple. Chroma *expects* (does not show) stronger effects on real tasks.
  - The report is from a retrieval-infrastructure vendor.
- **Position nuance.** Chroma does *not* reproduce a middle-position effect in its setup:

> Testing across 11 needle positions, we find no notable variation in performance for this specific NIAH task.

Source: CHROMA.

- **Does NOT support:**
  - a specific token count where failure begins;
  - rankings of today's (2026) models, since all tested models are from 2025 or earlier;
  - claims about mechanisms.
- **Safe narration:** "Chroma tested 18 models from 2025 on deliberately simple tasks. The only thing they changed was how much text the model had to read. Performance still slipped as the input grew, and it slipped unevenly."

### C7. Focused inputs beat full chat history (the closest Chroma test to a chat agent).

> Across all models, we see significantly higher performance on focused prompts compared to full prompts.

Source: CHROMA, LongMemEval section.

**Conditions:**
- 306 LongMemEval_s prompts (knowledge-update, temporal-reasoning and multi-session categories).
- **Full** prompts averaged ~113k tokens of chat history, mostly irrelevant. **Focused** prompts averaged ~300 tokens, holding only the relevant parts.
- Thinking modes narrowed the gap but did not close it.
- Claude models' gap was driven largely by *abstentions* under ambiguity (saying "I cannot determine"), not only by wrong answers.

- **Supports:** handing the model only the relevant slice of history beats handing it the whole history, on this benchmark.
- **Does NOT support:**
  - a single percentage to quote on screen, since the report presents per-model charts;
  - the claim that the full history is *always* worse in production.
- **Safe narration:** "When Chroma gave models only the relevant few hundred tokens of a chat history instead of the whole hundred-thousand-token transcript, every model did better."

### C8. Lost in the Middle: position matters, measured on 2023 models at 2K–6K tokens.

> performance is often highest when relevant information occurs at the beginning or end of the input context, and significantly degrades when models must access relevant information in the middle of long contexts, even for explicitly long-context models.

Source: LITM abstract (Liu et al., arXiv v3 2023-11-20; TACL 2024).

> GPT-3.5-Turbo’s multi-document QA performance can drop by more than 20%—in the worst case, performance in 20- and 30-document settings is lower than performance without any input documents

Source: LITM §2.3.

> Extended-context models are not necessarily better at using input context.

Source: LITM §2.3.

> using 50 documents instead of 20 retrieved documents only marginally improves performance (∼1.5% for GPT-3.5-Turbo and ∼1% for claude-1.3).

Source: LITM §1.

**Measurement conditions:**
- Multi-document QA on NaturalQuestions-Open (2,655 queries). Wikipedia passages of at most 100 tokens.
- One answer document plus k−1 retrieved distractors. k = 10 / 20 / 30, about 2K / 4K / 6K tokens. Greedy decoding.
- A synthetic key-value retrieval task.
- Models: MPT-30B-Instruct, LongChat-13B (16K), GPT-3.5-Turbo (0613) and its 16K variant, Claude-1.3 and Claude-1.3 (100K). GPT-4 (8K) on a subset only (Appendix D), where the paper reports "similar results and trends."
- The closed-book baseline for GPT-3.5-Turbo is 56.1%.
- Query-aware contextualization (the question before *and* after the data) gave near-perfect key-value retrieval but "minimally changes trends in multi-document QA."

- **Supports:** relevant information in the middle of a moderately long context can be used less reliably than information at the edges (a U-shaped curve), for these models and tasks. Adding more retrieved documents has diminishing returns.
- **Does NOT support:**
  - claims about 2026 models;
  - claims about 100K+ contexts;
  - "models ignore the middle";
  - a universal rule.

  Chroma (C6) saw no position effect in its own NIAH setup.
- **Safe narration:** "A well-known 2023 study found a U-shape. Models used facts near the start or end of the input better than facts buried in the middle. In the worst case, GPT-3.5 did worse than with no documents at all. That was older models and short-ish contexts, but it's a reason to care about *where* things sit, not just *whether* they're there."

### C9. Other measured evidence of degradation with length

> At 32K, for instance, 11 models drop below 50% of their strong short-length baselines.

Source: NOLIMA (Modarressi et al., ICML 2025, arXiv v3 2025-07-09). Conditions: 13 models that claim at least 128K context; needle and question have minimal word overlap. GPT-4o fell from 99.3% to 69.7%. The authors attribute the drop to attention difficulty "when literal matches are absent."

> long context performance can degrade as more items are required to be retrieved, or perform complex reasoning that requires knowledge of the state of the entire context

Source: OAI-41 (OpenAI, 2025-04-14). A vendor statement from internal testing. The same paragraph reports "very good performance on needle-in-a-haystack evaluations up to our full 1M token context."

> In cases where you might have multiple "needles" or specific pieces of information you are looking for, the model does not perform with the same accuracy.

Source: GOOG-LC (Google, last updated 2026-06-22).

- **Safe narration:** "Even the vendors say it. Finding one fact in a huge context is the easy case. Finding several, or reasoning across the whole thing, is where long context gets shaky."

### C10. Bigger windows alone are not the fix (forecast and opinion).

> But it's likely that for the foreseeable future, context windows of all sizes will be subject to context pollution and information relevance concerns

Source: ANT-CE.

> Generally, if you don't need tokens to be passed to the model, it is best to avoid passing them.

Source: GOOG-LC.

- **Supports:** two major vendors advise against passing unneeded tokens.
- **Does NOT support:** a claim that bigger windows are useless. Google's same page says models are "highly capable" at extraction from large inputs, "up to 99% accuracy in many cases." Anthropic's line is a forecast.
- **Safe narration:** "A bigger window gives you more room. It doesn't give you more focus."

### C11. Multi-turn: an early wrong turn stays in the context.

> all the top open- and closed-weight LLMs we test exhibit significantly lower performance in multi-turn conversations than single-turn, with an average drop of 39% across six generation tasks.

Source: LABAN (Laban et al., arXiv 2025-05-09).

**Conditions:** more than 200,000 simulated conversations in which a fully specified instruction is "sharded" across turns. This measures *underspecified information arriving over turns*, not raw length.

The paper says models "make assumptions in early turns and prematurely attempt to generate final solutions, on which they overly rely."

- **Safe narration:** "In a big simulation study, models did markedly worse when the same request arrived piece by piece over several turns. Their early guesses stayed in the history and anchored them."
- Breunig (BREUNIG) calls this "Context Clash." Use his taxonomy (poisoning, distraction, confusion, clash) only as a blogger's framing, not as a finding.

---

## 3. The main strategies

### 3a. Taxonomy (LangChain): write, select, compress, isolate

> Writing context means saving it outside the context window to help an agent perform a task.

> Selecting context means pulling it into the context window to help an agent perform a task.

> Compressing context involves retaining only the tokens required to perform a task.

> Isolating context involves splitting it up to help an agent perform a task.

Source: LC-4 (LangChain Team, 2025-07-02).

- **Supports:** a clean four-bucket teaching frame. LangChain groups strategies it saw across agent products and papers.
- **Does NOT support:** the idea that this is an industry standard or an exhaustive taxonomy. It is one vendor's grouping. Anthropic's post uses different names: just-in-time retrieval, compaction, structured note-taking, sub-agents.
- **Safe narration:** "LangChain sorts the techniques into four verbs: write it down outside the window, select what comes back in, compress what stays, and isolate work into separate contexts."

### C12. Write: keep a record outside the prompt (structured note-taking, memory).

> Structured note-taking, or agentic memory, is a technique where the agent regularly writes notes persisted to memory outside of the context window. These notes get pulled back into the context window at later times.

Source: ANT-CE.

- **Examples in the source:** a to-do list, a `NOTES.md` file, and Claude playing Pokémon keeping tallies across "thousands of game steps."
- **Measured support (vendor internal eval):**

> combining the memory tool with context editing improved performance by 39% over baseline. Context editing alone delivered a 29% improvement.

Source: ANT-CM (Anthropic, 2025-09-29). Condition: "an internal evaluation set for agentic search." Not independently reproducible.

- **Safe narration:** "Write it down outside the window. The agent keeps notes, or the runtime keeps a log, and only the relevant pieces come back in."

### C13. Select: load what the current step needs, just in time.

> agents built with the “just in time” approach maintain lightweight identifiers (file paths, stored queries, web links, etc.) and use these references to dynamically load data into context at runtime using tools.

Source: ANT-CE.

- **Trade-off, stated by the same source:** "runtime exploration is slower than retrieving pre-computed data." Anthropic also describes a *hybrid* approach, where some context is loaded up front and the rest just in time.
- **On tool selection:**

> If a human engineer can’t definitively say which tool should be used in a given situation, an AI agent can’t be expected to do better.

Source: ANT-CE. This is opinion. LC-4 also says agents "can become overloaded" with too many tools.

- **Does NOT support:** LC-4's line that RAG over tool descriptions improves tool selection accuracy "by 3-fold." That is attributed to unnamed "recent papers" and was not verified. Avoid it.
- **Safe narration:** "Select: instead of preloading everything, keep pointers and pull in what this step needs, including only the tools that make sense right now."

### C14. Compress: summarize or clear what's no longer needed.

> Compaction is the practice of taking a conversation nearing the context window limit, summarizing its contents, and reinitiating a new context window with the summary.

Source: ANT-CE.

> overly aggressive compaction can result in the loss of subtle but critical context whose importance only becomes apparent later.

Source: ANT-CE.

- **A lighter form:** Anthropic says "One of the safest lightest touch forms of compaction is tool result clearing".
- **Measured support (vendor internal eval):**

> In a 100-turn web search evaluation, context editing enabled agents to complete workflows that would otherwise fail due to context exhaustion—while reducing token consumption by 84%.

Source: ANT-CM.

- **Does NOT support:**
  - "summaries are lossless";
  - the "95% auto-compact" figure for Claude Code in LC-4, which is a dated product detail from July 2025. Avoid it.
- **Safe narration:** "Compress: summarize or drop what's stale, like old tool outputs. The risk is throwing away the detail that turns out to matter later."

### C15. Isolate: sub-agents or separate contexts.

> Each subagent might explore extensively, using tens of thousands of tokens or more, but returns only a condensed, distilled summary of its work (often 1,000-2,000 tokens).

Source: ANT-CE.

**Measured (vendor internal eval) and its cost:** ANT-MA (2025-06-13) reports that a multi-agent setup "outperformed single-agent Claude Opus 4 by 90.2% on our internal research eval." In that setup, Claude Opus 4 was the lead agent and Claude Sonnet 4 ran the subagents. The same post adds:

> multi-agent systems use about 15× more tokens than chats.

Source: ANT-MA.

ANT-MA also says domains "that require all agents to share the same context or involve many dependencies between agents are not a good fit."

**Counterpoint (opinion):**

> Share context, and share full agent traces, not just individual messages

Source: COG (Walden Yan, Cognition, 2025-06-12). Cognition argues parallel sub-agents are "fragile" because they make conflicting implicit decisions.

- **Safe narration:** "Isolate: give a focused sub-task its own clean context and bring back only the summary. It can pay off for broad research, but it burns tokens, and sub-agents that don't share context can make conflicting assumptions."

### C16. The guiding principle

> find the smallest set of high-signal tokens that maximize the likelihood of your desired outcome.

Source: ANT-CE, conclusion.

This is guidance, not a measurement. Anthropic also warns that "minimal does not necessarily mean short."

---

## 4. Distractors and irrelevant context (measured)

### C17. Irrelevant or near-miss content can lower accuracy. The size of the effect depends on the content.

> Even a single distractor reduces performance relative to the baseline (needle only), and adding four distractors compounds this degradation further.

Source: CHROMA.

- **Conditions:** distractors are *topically related* sentences that do not answer the question. Example: "The best writing tip I received from my college professor was to write everyday."
- Chroma found the impact "non-uniform," growing with input length and differing by model family. The model-family behavior (Claude abstaining more, GPT hallucinating more) applies to 2025 models only. Avoid naming winners.

> among the original problems that can be solved by baseline prompts with greedy decoding, no more than 18% of them can be consistently solved for all types of irrelevant information

Source: SHI (Shi et al., ICML 2023).

- **Conditions:** grade-school math with one added irrelevant sentence (GSM-IC). Models: code-davinci-002 and text-davinci-003 (2022-era).
- **Mitigations measured in the same paper:** adding an instruction to ignore irrelevant information, and adding irrelevant-context examples, "consistently boosts the performance."
- **Chroma adds:** its haystack-content results were mixed ("Needle-haystack similarity does not have a uniform effect on model performance"). Coherent haystacks hurt more than shuffled ones, and Chroma cannot explain why.
- **Does NOT support:** "irrelevant context always hurts" or a stable size of effect. OpenAI (OAI-41) reports "very strong performance at complex tasks with a mix of both relevant and irrelevant code and other documents" for GPT-4.1.
- **Safe narration:** "Irrelevant text isn't free. The worst kind is the near-miss: something that looks like the answer but isn't. In controlled tests, even one of those lowered accuracy."

### C18. Placement advice from the vendors

> Queries at the end can improve response quality by up to 30 percent in tests, especially with complex, multidocument inputs.

Source: ANT-LC. Condition: "large documents or data-rich inputs (20k+ tokens)." The tests behind this are unpublished.

> ideally place your instructions at both the beginning and end of the provided context

Source: OAI-41, for GPT-4.1 long context.

- **Safe narration:** "Where things sit matters too. Vendors recommend putting the long material first and the question or instructions at the end."

---

## 5. How Rasa Mantle builds the prompt each turn (docs only)

All quotes below are from the Mantle docs, read 2026-09-30. The docs are undated live pages. They describe *design*, not measured outcomes.

### M1. Rasa states the goal.

> Mantle’s job is to stay coherent across all of it while giving the LLM only what it needs on any given turn.

Source: M-CTX.

### M2. The tracker holds the full record (the "write" side). It survives across turns and sessions.

> Everything that happens (messages, replies, tool calls, results, and every change to what the agent knows) is written to an append-only log called the tracker.

Source: M-CTX.

> It survives across turns and sessions; if the same user returns, the history is still there.

Source: M-CTX.

> The tracker is complete but large, which is exactly why it is not what the LLM sees each turn.

Source: M-CTX.

- **Tracker event types listed in M-LOOP include:**
  - `skill_activated` / `completed` / `cancelled` / `interrupted` / `resumed`
  - `ordered_block_*`
  - `tool_executed` (tool name, arguments, source, result, error)
  - `memory_set`, `memory_cleared`
- **Safe narration:** "Mantle writes everything to a log called the tracker: messages, tool calls, results, every memory change. That's the complete record, and it's exactly what the model does *not* get handed each turn."

### M3. Scoped context: a focused view built from live state (the "select" side)

> Mantle does not dump the full log into the LLM.

Source: M-CTX.

> it builds a focused view: the active skill’s instructions, only the tools that are relevant right now, and the memory values that actually matter.

Source: M-CTX.

> Build a scoped prompt from live state: the active skill’s instructions filtered by if: markers, the tools whose requires: conditions currently hold, and the memory values readable in scope.

Source: M-LOOP, step 3.

> One user message can go around this loop several times.

Source: M-LOOP.

- **Step-number inconsistency in the docs.** M-CTX says the focused view is built "at step 2 of the runtime loop." The Runtime Loop explainer (/mantle/runtime-loop, seen in M-FULL) also numbers it step 2. The Execution Loop reference (M-LOOP) numbers it **step 3**, because it splits "Apply inbound set: button taps" into its own step 1. On screen, say "before each model call" rather than a step number.
- **Rasa's claim, not a measurement:** "Keeping the context tight is what keeps the agent fast and on-topic." (M-CTX). Present it as Rasa's design rationale.

### M4. Branches the model shouldn't follow are removed from the prompt (if: markers).

> The LLM can’t follow the wrong branch because it isn’t in context.

Source: M-SCOPE.

> Scoping is re-evaluated on every prompt build, so a corrected value re-scopes the branch on the next turn.

Source: M-SCOPE.

- **Condition from the same page:** before the value is set, "The LLM reads all instructions (every paragraph is visible while the entry is unset)." An if: marker scopes only the paragraph directly beneath it. Unmarked paragraphs are always visible.
- The example is Card Replace (lost / stolen / damaged / not received). Once `replacement_reason = "stolen"` is set, the other branch paragraphs are stripped.
- **Safe narration:** "Once the customer says 'it was stolen,' the instructions for lost and damaged cards are taken out of the prompt. The model can't wander down a branch it can't see."

### M5. Tools are gated before the model ever sees them.

M-LOOP says tool constraints are checked "when the tool schema is built, deciding whether the LLM sees the tool at all" and "again at dispatch, before the function runs," and "Both fail closed."

After a knowledge search, the tool list for the rest of that turn "collapses to activate, search_knowledge, and cannot_help." The skill's own tools "return on the next turn."

M-TPL: "Prompt text and tool availability are kept in step, so a prompt never advertises a tool the model was not given."

### M6. The system prompt is assembled from fixed sections in a fixed order, with stable parts first.

> Mantle builds the system prompt from a fixed set of sections, in a fixed order, on every turn.

Source: M-SYS.

> The order is chosen so the sections that rarely change come first and the turn-varying ones come last.

Source: M-SYS.

> Keeping the stable text as a common prefix is what lets a provider’s prompt-prefix cache stay warm across turns

Source: M-SYS.

> Anything conditional is skipped entirely rather than rendered empty.

Source: M-SYS.

**Assembly order (M-SYS table):**

| # | Section | Included when |
|---|---|---|
| 1 | Agent header (persona, rules) | Always |
| 2 | Skills within this agent | Always |
| 3 | Channel rules | Always, voice or text |
| 4 | Tool-call acknowledgement | Only on the first LLM iteration of a turn, when ack is enabled |
| 5 | Framework lifecycle tools | Always |
| 6 | Out-of-scope handling | Conditional |
| 7 | Current date and time | Always |
| 8 | Project Memory | At least one project.* field is set |
| 9 | Exactly one of: active skill / knowledge answering / routing catalogue | Always |
| 10 | Pending tool confirmation | Conditional |

**What varies with live state (M-SYS "Sections that carry runtime data"):**
- skill instructions and step text;
- project memory and skill memory names and current values;
- routing catalogue entries;
- paused work: paused parent skill, paused ordered blocks, interrupted tasks;
- the confirmation question.

**Voice-relevant detail:** the acknowledgement section renders only on the first LLM iteration of a turn. "later iterations of the same turn omit the section (and its examples) rather than re-sending guidance the agent has already acted on." (M-SYS)

**Separate smaller calls (M-SYS, M-TPL):**
- Rephrase calls get "no tools at all."
- Memory discovery runs after the reply is sent, as "This task text alone, appended after the conversation so far." It is "best-effort" and "never adds to the customer’s wait."

### M7. Memory lifetimes: skill-scoped versus project-scoped

- M-CTX: "Memory is scoped per skill." Public values stay readable by other skills after a skill ends, and "reset when that same skill starts again." Also: "Facts that must last the whole conversation belong in project memory."
- M-TPL (verbatim prompt text for Project Memory): "These facts are already set for this session and will remain so throughout this session."
- M-SYS: unset project fields are omitted, and `pii: true` values show as `[set]`, not the value.

### M8. Answering from references (select on demand)

> When a user asks something no skill covers, Mantle searches your references and answers from what it found.

Source: M-CTX.

If there's no answer, the model "declines through the built-in cannot_help tool rather than guessing." M-LOOP adds that `cannot_help` "is withheld until a search has run whenever a knowledge base is configured."

### M9. Mapping to the four verbs (our framing, not Rasa's terms)

| Strategy | Mantle mechanism the docs describe | Careful wording |
|---|---|---|
| Write | Tracker (append-only log); skill and project memory; post-turn memory discovery | Docs say it's written; they don't call it "write context" |
| Select | Scoped prompt from live state; if: stripping; requires: tool gating; knowledge search on demand | Strongest match to the docs |
| Compress | **Not described.** Memory values are stored facts, not summaries of history. The docs describe no summarization or compaction of conversation history. | Do not say Mantle "compresses" or "summarizes" history |
| Isolate | Per-skill memory scope; separate smaller LLM calls (rephrase with no tools, memory discovery with its own template) | Not sub-agents; don't imply multi-agent |

### M10. What the Mantle docs do NOT state

These were checked across the five pages and the full `llms-full.txt` export.

- **How much conversation history goes into each main LLM call.** The templates confirm history *is* present. Messages are placed "after history / in-turn tool results," the rephrase call includes "the history and user turn," and memory discovery is "appended after the conversation so far." No page states whether this is the full transcript, the last N turns, or a token-bounded window.
- **Whether older history is truncated, summarized, or compacted.** Nothing is described.
- **Whether tool results from earlier turns stay in the history sent to the model.** Unstated.
- **What "Mantle does not dump the full log into the LLM" covers.** It refers to the *tracker log*, meaning events and state changes. It does not say the conversation transcript is excluded. Do not narrate it as "Mantle never sends the full conversation."
- **Any token budget, context-window limit, or model-specific sizing.**
- **Any measured effect** on accuracy, latency or cost from scoping. The "keeps the agent fast and on-topic" line is a design claim.
- **Whether prefix caching actually hits for a given provider.** The docs say the order "lets" the cache stay warm. They don't report hit rates.

---

## 6. Phrasings to AVOID

| Avoid | Why | Say instead |
|---|---|---|
| "The model forgets after N tokens." / "past 32K it breaks" | No source gives a universal threshold. Anthropic says "a performance gradient rather than a hard cliff." NoLiMa's 32K figure is one benchmark with specific conditions. | "Reliability slopes down as input grows; how fast depends on the model and the task." |
| "Models ignore the middle of the prompt." | LITM measured a U-shape on 2023 models at ~2–6K tokens. Chroma found no position effect in its NIAH setup. | "In a 2023 study, facts buried in the middle were used less reliably than facts at the edges." |
| "Performance drops X% with long context" (any bare number) | Every number is tied to a task, model set and date. | Quote the number *with* its condition, or don't quote one. |
| "Bigger context windows solve this." / "New models have fixed context rot." | Not supported. Anthropic's forecast says the opposite, and we have no 2026 measurements. | "A bigger window gives room, not focus." |
| "Irrelevant context always hurts." | Effects are non-uniform (Chroma). Instructions and examples mitigate them (Shi). GPT-4.1 did well on mixed inputs (OpenAI). | "Irrelevant text isn't free, and near-miss text is the worst kind." |
| "Multi-agent is better." / "Sub-agents are 90% better." | The 90.2% figure is one internal Anthropic research eval, with ~15× token cost, and Cognition argues the opposite. | "Sub-agents can help on broad research, at a real token cost." |
| "Claude Code compacts at 95%." / "Tool RAG triples accuracy." | Dated product detail and an unverified secondary claim (LC-4). | Omit. |
| "Attention budget" as a literal quantity | It's Anthropic's metaphor. | "Anthropic describes it as an attention budget." |
| "n² attention means quality drops quadratically" | Anthropic's point is about stretched attention, not a quadratic accuracy law. | Omit, or "the architecture makes long-range focus harder." |
| "Karpathy/Anthropic coined context engineering." | The origin is diffuse. Chase credits Lutke, Goyal and Yan. The Karpathy quote was not verified at source. | "The term took off in 2025." |
| "Mantle only sends the last few messages." / "Mantle summarizes the conversation." / "Mantle never sends the full history." | The docs don't say how much history is sent, and describe no summarization. | "Mantle rebuilds the instructions, tools and memory it sends from live state each turn; the full record stays in the tracker." |
| "Mantle makes agents faster/more accurate by X." | No measurement is published. | "Rasa designs it this way so the agent stays focused." |
| "Chroma showed GPT hallucinates more than Claude." | This is a 2025 model-family observation on a narrow test and invites a vendor fight. | Omit. |

---

## 7. Quote verification

Every blockquote in sections 1–5 was checked by script against the downloaded text in `context-raw/`, with whitespace normalized and PDF hyphens rejoined. The check ran on 2026-09-30:

- **All 63 blockquotes** in sections 1–5 match the source text exactly.
- **Inline quoted fragments** from sources also match. The inline strings that don't match are this brief's own wording, used as examples of phrasings to avoid or as narration cues (for example "after N tokens it forgets").

The check script normalizes whitespace, rejoins PDF hyphens, and splits on "…" so elided quotes are matched in parts.

---

## 8. Answer first (host, first 30 seconds)

> The model inside an agent doesn't carry your conversation from one call to the next on its own. Every call, it works from what you send it: the instructions, the tool definitions, the conversation so far and the tool results, and more isn't better. Controlled tests on 18 models found that performance slips as the input gets longer, even on simple tasks, and look-alike wrong answers make it worse. So managing context means deciding, every single call, what the model should see. The common moves come down to four verbs: write things down outside the window, select only what this step needs, compress what's gone stale, and isolate side-work in a separate context. Rasa's Mantle keeps the full record in a log called the tracker. Before each model call it rebuilds a focused prompt from live state: the active skill's instructions, only the tools allowed right now, and the memory values in scope. The branches that no longer apply are simply taken out.

Sentence-level sourcing:
1. ANT-CW (standard API behavior: each turn's input "Contains all previous conversation history plus the current user message").
2. ANT-CW "Everything in the request counts…" (C4). "More isn't better" is ANT-CW's own wording ("more context isn't automatically better").
3. CHROMA (C6, C17).
4. ANT-CE / LC-4 definitions.
5. LC-4 taxonomy (C12–C15).
6. M-CTX (M2).
7. M-LOOP step 3, M-CTX (M3).
8. M-SCOPE (M4).
