# How do AI agents remember? Sources for the opening model

Agent Concepts series. Audience: AI product engineers. Access date for every source: **2026-09-30**.

How the sources were collected: official docs were fetched as raw Markdown (`<url>.md`, the Mintlify or docs-site Markdown export) or as HTML converted with pandoc. Papers came from the arXiv PDFs, with text extracted by pypdf. The IBM video's captions came from yt-dlp (`en` subtitle track). help.openai.com blocks automated fetches (HTTP 403), so the ChatGPT Memory page was read through the r.jina.ai reader proxy; recheck it in a browser before quoting it on screen. Raw snapshots and `SHA256SUMS` are in `/Volumes/ZeoWork/tmp/zbs/research/memory-sources-raw/`.

The quotes are copied verbatim. PDF extraction dropped spaces around italic words, and those spaces have been put back; the word order is unchanged. None of these pages shows a "last updated" date unless one is noted.

Labels: **Official docs** means vendor or framework documentation. **Paper** means a peer-reviewed or arXiv paper. **Secondary** means explainer content.

---

## Claim 1: An LLM call is stateless, so the application resends the conversation every time

**1a. Anthropic, "Using the Messages API"** (Official docs)
URL: https://platform.claude.com/docs/en/build-with-claude/working-with-messages (docs.anthropic.com redirects here). Publisher: Anthropic.
> "The Messages API is stateless, which means that you always send the full conversational history to the API. You can use this pattern to build up a conversation over time. Earlier conversational turns don't necessarily need to actually originate from Claude. You can use synthetic `assistant` messages."

**1b. Anthropic, Messages API reference (POST /v1/messages)** (Official docs)
URL: https://platform.claude.com/docs/en/api/messages. Publisher: Anthropic.
> "The Messages API can be used for either single queries or stateless multi-turn conversations."

**1c. OpenAI, "Conversation state"** (Official docs)
URL: https://developers.openai.com/api/docs/guides/conversation-state (platform.openai.com/docs/guides/conversation-state returns a 301 redirect to this URL). Publisher: OpenAI.
> "While each text generation request is independent and stateless, you can still implement **multi-turn conversations** by providing additional messages as parameters to your text generation request."

> "To manually share context across generated responses, include the model's previous response output as input, and append that input to your next request."

> "If you're using the Chat Completions endpoint, you'll need to either manually manage state, as documented above." (The page's wording, reproduced as published.)

**Nuance you must not skip.** OpenAI also offers state that the server keeps for you:
> "Our APIs make it easier to manage conversation state automatically, so you don't have to pass inputs manually with each turn of a conversation."

> "We recommend using the Responses API instead. Because it's stateful, managing context across conversations is a simple parameter." (This sentence is in the rendered HTML page but not in the `.md` export.)

> "The [Conversations API] works with the [Responses API] to persist conversation state as a long-running object with its own durable identifier."

> "Even when using `previous_response_id`, all previous input tokens for responses in the chain are billed as input tokens in the API."

So "the application must send the conversation every time" holds for the Anthropic Messages API and for OpenAI Chat Completions. With OpenAI's Responses and Conversations APIs, the platform stores the conversation and resends it for you, and you are still billed for it as input. The accurate general statement is: **the model doesn't remember between calls, so something (your app or the platform) has to put the earlier conversation back into every request.**

**1d. CoALA paper** (Paper; full citation under Claim 5)
> "Language models are *stateless*: they do not persist information across calls."

**1e. Rasa Mantle, "Context Management"** (Official docs)
URL: https://mantle.rasa.com/mantle/context. Publisher: Rasa.
Mantle's docs never use the word "stateless." They describe the framework rebuilding what the LLM sees on every turn:
> "Everything that happens (messages, replies, tool calls, results, and every change to what the agent knows) is written to an append-only log called the **tracker**. This is the source of truth. It survives across turns and sessions; if the same user returns, the history is still there."

> "The tracker is complete but large, which is exactly why it is *not* what the LLM sees each turn."

> "Mantle does not dump the full log into the LLM. Each turn, at step 2 of the runtime loop, it builds a **focused view**: the active skill's instructions, only the tools that are relevant right now, and the memory values that actually matter."

---

## Claim 2: Short-term memory is the conversation history, trimmed or summarized to fit

**2a. LangChain, "Short-term memory"** (Official docs)
URL: https://docs.langchain.com/oss/python/langchain/short-term-memory. Publisher: LangChain.
> "Short term memory lets your application remember previous interactions within a single thread or conversation."

> "Conversation history is the most common form of short-term memory. Long conversations pose a challenge to today's LLMs; a full history may not fit inside an LLM's context window, resulting in a context loss or errors."

> "Even if your model supports the full context length, most LLMs still perform poorly over long contexts. They get "distracted" by stale or off-topic content, all while suffering from slower response times and higher costs."

> "With short-term memory enabled, long conversations can exceed the LLM's context window. Common solutions are:" The cards that follow are "Trim messages: Remove first or last N messages (before calling LLM)", "Delete messages: Delete messages from LangGraph state permanently", "Summarize messages: Summarize earlier messages in the history and replace them with a summary", and "Custom strategies (e.g., message filtering, etc.)".

> "The problem with trimming or removing messages, as shown above, is that you may lose information from culling of the message queue. Because of this, some applications benefit from a more sophisticated approach of summarizing the message history using a chat model."

**2b. LangGraph, "Memory overview"** (Official docs)
URL: https://docs.langchain.com/oss/python/langgraph/memory (the same content is served at /oss/python/concepts/memory). Publisher: LangChain.
> "Short-term memory, or thread-scoped memory, tracks the ongoing conversation by maintaining message history within a session. LangGraph manages short-term memory as a part of your agent's state. State is persisted to a database using a checkpointer so the thread can be resumed at any time."

**2c. Anthropic, "Compaction overview"** (Official docs)
URL: https://platform.claude.com/docs/en/build-with-claude/compaction. Publisher: Anthropic.
> "Compaction replaces the older turns of a conversation with a summary that Claude writes on the server, so you need no summarization code of your own. It keeps a long conversation or agent task inside the context window, and it keeps the active context small, because response quality degrades as a conversation grows."

**2d. Anthropic, "Context windows"** (Official docs)
URL: https://platform.claude.com/docs/en/build-with-claude/context-windows.
> "The "context window" refers to all the text a language model can reference when generating a response, including the response itself. This is different from the large corpus of data the language model was trained on, and instead represents a "working memory" for the model."

> "As token count grows, accuracy and recall degrade, a phenomenon known as *context rot*."

> "Input phase: Contains all previous conversation history plus the current user message"

**2e. OpenAI, "Compaction"** (Official docs)
URL: https://developers.openai.com/api/docs/guides/compaction.
> "To support long-running interactions, you can use compaction to reduce context size while preserving state needed for subsequent turns."

**2f. MemGPT paper** (Paper; full citation under Claim 4). Rolling history plus a recursive summary:
> "The FIFO queue stores a rolling history of messages, including messages between the agent and user, as well as system messages (e.g. memory warnings) and function call inputs and outputs. The first index in the FIFO queue stores a system message containing a recursive summary of messages that have been evicted from the queue."

---

## Claim 3: Working state is structured, named, typed values kept apart from the transcript

**3a. Rasa Mantle, "Memory" (concept)** (Official docs)
URL: https://mantle.rasa.com/concepts/memory. Publisher: Rasa.
> "Memory is what a skill remembers as the conversation unfolds: the selected card, the reason for a replacement, whether the user is authenticated. Tools write to it, the framework checks it, and instructions branch on it."

> "A memory entry has to exist in a schema before anything can write to it. A tool that writes an undeclared key fails `rasa train` with `undeclared_memory_write`."

> "Mark the customer's decisions settable, such as the replacement reason or the shipping choice. Leave engine-derived values such as eligibility results, lock state, and computed flags unflagged, so the model can neither invent them nor "correct" them later."

**3b. Rasa Mantle, "memory.yml" reference** (Official docs)
URL: https://mantle.rasa.com/reference/memory-yml.
> "memory.yml declares what a skill remembers. Every value a tool writes must be declared here (or in the project-level file): rasa train rejects an undeclared write."

Types: the page's table lists `text`, `bool`, `int`, `float`, `list`, `categorical`, `json`, `any`.

> "A categorical field with enum_values gets an enum constraint in the set_fields schema, so the LLM can only record one of the listed values."

> "Skill public and private memory is **working state for the current run**, not session-long truth."

> "When the same skill starts again in the session (it is no longer on the stack), the engine resets that skill's public and private fields to initial_value (or null if unset). Tracker history still holds the old values."

That last sentence is the clearest official line separating memory from the transcript (the tracker).

**3c. Rasa Mantle, "System Prompt"** (Official docs)
URL: https://mantle.rasa.com/reference/system-prompt.
> "When at least one `project.*` field is set, section 8 renders under `### Project Memory` (routing and active skill). Each line is `project.<entry>: value`."

> "Skill working state stays under `### Memory:` on the active-skill prompt only."

This shows the stored memory values being written into the prompt on each turn.

**3d. LangGraph, "Graph API", State** (Official docs)
URL: https://docs.langchain.com/oss/python/langgraph/graph-api.
> "`State`: A shared data structure that represents the current snapshot of your application. It can be any data type, but is typically defined using a shared state schema."

> "The schema of the `State` will be the input schema to all `Nodes` and `Edges` in the graph, and can be either a `TypedDict` or a `Pydantic` model."

**3e. LangChain, "Short-term memory", Customizing agent memory** (Official docs)
URL: https://docs.langchain.com/oss/python/langchain/short-term-memory.
> "By default, agents use `AgentState` to manage short term memory, specifically the conversation history via a `messages` key."

> "You can extend `AgentState` to add additional fields."

**3f. LangGraph "Memory overview"** (Official docs)
> "This state can normally include the conversation history along with other stateful data, such as uploaded files, retrieved documents, or generated artifacts."

**3g. CoALA** (Paper): working memory as "symbolic variables". The quotes are under Claim 5.

---

## Claim 4: Long-term memory is facts stored outside the conversation and retrieved when relevant

**4a. LangGraph, "Memory overview"** (Official docs)
URL: https://docs.langchain.com/oss/python/langgraph/memory.
> "Long-term memory stores user-specific or application-level data across sessions and is shared *across* conversational threads. It can be recalled *at any time* and *in any thread*. Memories are scoped to any custom namespace, not just within a single thread ID. LangGraph provides stores (…) to let you save and recall long-term memories." (reference-doc link elided)

> "LangGraph stores long-term memories as JSON documents in a store. Each memory is organized under a custom `namespace` (similar to a folder) and a distinct `key` (like a file name)."

> "Memory can be updated as part of an agent's application logic (e.g., "on the hot path"). In this case, the agent typically decides to remember facts before responding to a user. Alternatively, memory can be updated as a background task (logic that runs in the background / asynchronously and generates memories)."

> "Regardless of memory management approach, the central point is that the agent will use the semantic memories to ground its responses, which often leads to more personalized and relevant interactions."

**4b. LangChain, "Long-term memory"** (Official docs)
URL: https://docs.langchain.com/oss/python/langchain/long-term-memory.
> "Long-term memory lets your agent store and recall information across different conversations and sessions. Unlike short-term memory, which is scoped to a single thread, long-term memory persists across threads and can be recalled at any time."

**4c. LangGraph, "Memory" (how-to)** (Official docs)
URL: https://docs.langchain.com/oss/python/langgraph/add-memory. The code sample retrieves memories and then uses them in the model call:
> `# Search for relevant memories` / `memories = await runtime.store.asearch(namespace, query=state["messages"][-1].content, limit=3)` / `# ... Use memories in model call` (code joined onto one line; the original spans several lines)

**4d. OpenAI Help Center, "Memory in ChatGPT"** (Official docs, product help)
URL: https://help.openai.com/en/articles/8590148-memory-faq. Publisher: OpenAI. The page embeds screenshots dated 2026-06-04. It was fetched through the r.jina.ai proxy because direct fetches return 403.
> "When Memory is enabled, ChatGPT can remember relevant preferences and details from your chats and other available sources. This can help you pick up where you left off and spend less time repeating yourself."

> "Memory does not retain every detail from every conversation. ChatGPT decides which available information is relevant to a response, and Memory can change as your context changes."

> "Saved memories are details that you explicitly ask ChatGPT to remember or that ChatGPT saves as useful context when that behavior is available."

> "Saved memories are stored separately from chat history. Deleting the original chat does not automatically delete a separate saved memory."

> "If your settings include Reference chat history, turning it on lets ChatGPT use relevant information from past conversations to personalize future responses."

This page does not describe the mechanism, for example that memories are inserted into the prompt. It supports "stored separately" and "relevant information is used." It does not support "retrieved into the prompt."

**4e. Anthropic, "Memory tool"** (Official docs)
URL: https://platform.claude.com/docs/en/agents-and-tools/tool-use/memory-tool.
> "The memory tool lets Claude store and retrieve information across conversations in a directory of memory files. Claude can create, read, update, and delete files that persist between sessions, building up knowledge over time without keeping everything in the context window."

> "The memory tool operates client-side: Claude requests file operations, and your application executes them. You control where and how the data is stored through your own infrastructure."

**4f. MemGPT: Towards LLMs as Operating Systems** (Paper)
Charles Packer, Sarah Wooders, Kevin Lin, Vivian Fang, Shishir G. Patil, Ion Stoica, Joseph E. Gonzalez. arXiv:2310.08560, v1 dated 12 Oct 2023, v2 dated 12 Feb 2024. URL: https://arxiv.org/abs/2310.08560
> "MemGPT's OS-inspired multi-level memory architecture delineates between two primary memory types: main context (analogous to main memory/physical memory/RAM) and external context (analogous to disk memory/disk storage). Main context consists of the LLM prompt tokens— anything in main context is considered in-context and can be accessed by the LLM processor during inference. External context refers to any information that is held outside of the LLMs fixed context window. This out-of-context data must always be explicitly moved into main context in order for it to be passed to the LLM processor during inference."

> "Working context is a fixed-size read/write block of unstructured text, writeable only via MemGPT function calls. In conversational settings, working context is intended to be used to store key facts, preferences, and other important information about the user and the persona the agent is adopting"

Figure 2 caption: > "MemGPT (left) can search out-of-context data to bring relevant information into the current context window."

**4g. Rasa Mantle scope caveat** (Official docs)
Mantle's documented memory is **session-scoped**. It is not long-term memory that carries across conversations:
> "Project memory is shared across skills for the rest of the session. After the first write it cannot be changed." (memory.yml reference)

The tracker "survives across turns and sessions" (Context page), but the docs don't say that past-session tracker content is retrieved into a later session's prompt. Don't present Mantle as the example of long-term memory.

---

## Claim 5: The CoALA taxonomy

**Cognitive Architectures for Language Agents** (Paper, peer-reviewed)
Theodore R. Sumers\*, Shunyu Yao\*, Karthik Narasimhan, Thomas L. Griffiths (Princeton). *Transactions on Machine Learning Research* (02/2024). arXiv:2309.02427, v1 dated 5 Sep 2023, v3 dated 15 Mar 2024. URL: https://arxiv.org/abs/2309.02427. The quotes below come from Section 4.1, "Memory".

> "Language models are *stateless*: they do not persist information across calls. In contrast, language agents may store and maintain information internally for multi-step interaction with the world. Under the CoALA framework, language agents explicitly organize information (mainly textural, but other modalities also allowed) into multiple memory modules, each containing a different form of information. These include short-term working memory and several long-term memories: episodic, semantic, and procedural."

**Working memory:**
> "Working memory maintains active and readily available information as symbolic variables for the current decision cycle (Section 4.6). This includes perceptual inputs, active knowledge (generated by reasoning or retrieved from long-term memory), and other core information carried over from the previous decision cycle (e.g., agent's active goals). Previous methods encourage the LLM to generate intermediate reasoning (Wei et al., 2022b; Nye et al., 2021), using the LLM's own context as a form of working memory. CoALA's notion of working memory is more general: it is a data structure that persists across LLM calls. On each LLM call, the LLM input is synthesized from a subset of working memory (e.g., a prompt template and relevant variables)."

**Long-term: episodic.**
> "Episodic memory stores experience from earlier decision cycles."

**Long-term: semantic.**
> "Semantic memory stores an agent's knowledge about the world and itself."

**Long-term: procedural.**
> "Language agents contain two forms of procedural memory: implicit knowledge stored in the LLM weights, and explicit knowledge written in the agent's code."

**Retrieval (Section 4.3):**
> "In CoALA, a retrieval procedure (Li et al., 2022a; Gu et al., 2018) reads information from long-term memories into working memory."

Note: in CoALA, working memory is **not** just the context window. The paper says it is "more general" and is "a data structure that persists across LLM calls", and the prompt is built from a subset of it. That definition matches the "working state" layer (Claim 3) better than the "transcript" layer.

---

## Claim 6 (optional): what IBM Technology's video already taught viewers

**"The Four Types of Memory Every AI Agent Needs"** (Secondary)
Channel: IBM Technology. Uploaded 2026-05-26 (yt-dlp `upload_date`). Length 10:40. URL: https://www.youtube.com/watch?v=BacJ6sEhqMo. The presenter is Martin Keen according to a web-search snippet; this was not verified from the video itself. Quotes come from the uploaded English captions.

The four types are **working, semantic, procedural, episodic**, framed through CoALA:
- 00:01:47: "it's from a Princeton research team and they gave it the name of CoALA."
- 00:02:09 to 00:02:17: "So type one, that is working memory. This is the agent's context window. It's everything the agent can see right now, the current conversation," then at 00:02:44, "When the session ends, it's gone."
- 00:03:25 to 00:03:33: "number two semantic memory and this is the agent's knowledge base, so semantic memory stores facts and rules and conventions," with CLAUDE.md-style Markdown files as the example (00:03:59 to 00:04:31).
- 00:04:51 to 00:04:55: "number three, that is procedural memory. Now procedural memory is how the agent knows how to do things." The example is Agent Skills (`skill.md`) with progressive disclosure.
- 00:06:36 to 00:06:40: "number four is episodic memory. Episodic memory is the agent's record of what happened in past interactions and past decisions and what it learned from them." The emphasis is on distilled notes rather than raw transcripts.
- 00:08:22: "four types of memory, working, semantic, procedural, episodic, but not every agent necessarily needs all four."

What this means for our script:
- Viewers have seen the CoALA "four types" framing, with working memory taught as the context window.
- They have not seen the difference between the transcript and structured working state (CoALA's "more general" working memory, Mantle's typed `memory.yml`).
- They have not seen the "the model is stateless, so the app rebuilds the prompt every turn" framing, or trimming, summarizing, and compaction.

Our model adds to what they saw. It does not repeat it.

---

## Rasa Mantle: transcript vs. memory vs. project memory, in Mantle's own words

Sources: https://mantle.rasa.com/mantle/context, https://mantle.rasa.com/concepts/memory, https://mantle.rasa.com/reference/memory-yml, and https://mantle.rasa.com/reference/system-prompt (Official docs, Rasa). Mantle's docs never use the word "transcript." Their term for the complete record is the **tracker**.

| Layer | Mantle's words |
|---|---|
| **Tracker (the transcript/log)** | "Everything that happens (messages, replies, tool calls, results, and every change to what the agent knows) is written to an append-only log called the **tracker**. This is the source of truth." / "The tracker is complete but large, which is exactly why it is *not* what the LLM sees each turn." |
| **What the LLM sees** | "Each turn … it builds a **focused view**: the active skill's instructions, only the tools that are relevant right now, and the memory values that actually matter." |
| **Skill memory (working state)** | "Memory is what a skill remembers as the conversation unfolds: the selected card, the reason for a replacement, whether the user is authenticated." / "Skill public and private are working state for the current run." / "Tracker history still holds the old values." (after a reset) |
| **Project memory (session facts)** | "Values shared across skills go in a project-level memory.yml at the agent root." / "Put session-wide facts in project memory; keep collectable labels and working state on the skill. The engine refuses a second write to a set project field." / "Project memory is shared across skills for the rest of the session. After the first write it cannot be changed." |
| **Who may write** | "The LLM may only write entries flagged llm_settable: true, or entries owned by a collect: step." / "The LLM never writes project memory." |
| **In the prompt** | "`### Project Memory` … Each line is `project.<entry>: value`." / "Skill working state stays under `### Memory:` on the active-skill prompt only." |
| **Audit trail** | "When Mantle persists a write, the tracker records memory_set or memory_cleared and a matching slot_set (same key and value)" |

The System Prompt page also lists a "Memory discovery" LLM call that runs "After the reply has been sent, on turns that changed which skill is active". The page doesn't say what that call does, so leave it out of the script.

---

## Safe to say on camera

A language model doesn't remember anything between calls. Each request stands alone, so the earlier conversation has to be sent again every time, either by your app or, with some APIs, by the platform on your behalf. The simplest memory is that conversation history, often called short-term memory. Because context windows are limited and quality drops as they fill, frameworks trim old messages or replace them with a summary, which vendors call compaction. Many agents also keep structured working state beside the transcript: named, typed values such as a selected card or whether the user is verified. The framework holds these values and writes them into the prompt on each turn. Rasa Mantle makes this explicit: every value has to be declared in `memory.yml`, and the complete log, the tracker, is deliberately not what the model sees. Long-term memory stores facts outside any single conversation, for example in a database or a set of files, and brings the relevant ones back when they're needed. The CoALA paper from Princeton gives this a vocabulary: a working memory that persists across LLM calls, plus episodic, semantic and procedural long-term memory.

## Claims NOT supported by these sources (avoid)

- **"Every API makes you resend the conversation."** OpenAI's Responses API (`previous_response_id`) and Conversations API store the state for you. Say "the model is stateless" rather than "every API is stateless."
- **"Working memory is the context window."** The IBM video says this, but CoALA explicitly calls its working memory "more general … a data structure that persists across LLM calls." Anthropic calls the context window "a 'working memory' for the model," in quotes, as an analogy. Pick one definition and attribute it.
- **"Mantle has long-term, cross-conversation memory."** Its documented memory is session-scoped. Only the tracker "survives across turns and sessions," and the docs don't say it is recalled into later sessions.
- **"Mantle calls it the transcript."** Its term is the "tracker."
- **"ChatGPT inserts saved memories into the prompt" or "ChatGPT uses a vector database."** The help page doesn't describe the mechanism. LangChain's docs claim ChatGPT uses a `save_memories` tool, citing OpenAI's 2024 blog, but that is secondhand and possibly out of date.
- **"Summarization never loses information."** LangChain says trimming "may lose information." No source claims summaries are lossless.
- **"CoALA defines exactly four memory types."** CoALA describes working memory plus three long-term types. "Four types" is the IBM video's framing, which is fair, but attribute it to IBM.
- **"The model learns from your conversations."** Nothing here supports weight updates from chats. CoALA lists writing to procedural memory as possible but "significantly riskier." LangGraph says agents rarely "modify their model weights."
- **Specific context-window sizes.** Anthropic says "up to 1M tokens, depending on the model." Don't quote other figures without checking them.
- **Any statement about how Mantle's "Memory discovery" call works.** It isn't documented on the pages reviewed.
