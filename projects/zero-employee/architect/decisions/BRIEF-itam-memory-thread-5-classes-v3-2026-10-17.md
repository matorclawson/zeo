**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** `ACTIVE` · **Supersedes:** BRIEF-itam-classes-2026-10-19-20-v2.md

# ITAM, five classes on agentic memory: 19, 20, 26, 27 and 29 October (v3)

**What changed from v2:** the operator, 2026-10-17 about 19:30 UTC: "let's do the 4 classes as you suggest, we will have classes on 19/10, 20/10, 26/10, 27/10, 29/10". So there are FIVE dates: the four classes as planned, plus a fifth on 29/10 that closes the thread (below).

**What changed from v1:** the operator, 2026-10-17 about 19:15 UTC. This week and next share ONE overarching thread: **agentic memory**, finally unified ("we have vaguely discussed it separately, as sqlite databases, as context memory, as parametric memory, but we haven't had a proper discussion and a way to unify all the theories"). Both classes this week use Jev and the **OpenAI Agents API**: https://developers.openai.com/api/docs/guides/agents-api/quickstart. It is the new hosted API, not the Agents SDK of v1. The thread connects to profrod-site's dark software factories course.

## What the Agents API is (read from the quickstart, 2026-10-17)
- The client is `openai` (`pip install --upgrade openai`) through the `client.beta.agents` namespace, with the header `OpenAI-Beta: agents=v1` and the endpoint `/v1/agents/sessions`.
- `client.beta.agents.sessions.create(agent={"model": ..., "instructions": ...}, environment={"type": "openai_hosted"}, input=..., stream=True)`, then `.with_result_collection()`, then `get_final_result()`, which returns `output_text` and `session_id`.
- **State lives in the session:** follow-up input goes to the same `session_id`. Saved items can be retrieved after a disconnect. **Sandbox files are lost when the session is deleted**, so save what you need first.
- Success is `agent.session.turn.completed`. `turn.failed`, `turn.cancelled` and `session.failed` are failures, and `agent.session.idle` alone is NOT success.
- The key needs `api.agents.read`, `api.agents.write` and `api.responses.write`, and is kept OUTSIDE the agent's sandbox.
- (The announcement page refused automated fetching; the class quotes only what the docs say, re-read at build time.)

## The unifying idea (the spine of all four classes)
**Memory is any state that outlives one model call. Every kind of memory is the same three questions, asked of a different store:**
1. **Write:** what gets kept, by whom, and when?
2. **Read:** how is it found, and how much does it cost in tokens, time and money?
3. **Forget:** what is removed or decays, and who may delete it?

Plus one question students never ask: **custody**. Whose machine holds it, and can you take it with you?

| Store | In the book | Write | Read | Forget | Custody |
|---|---|---|---|---|---|
| **Parametric** (weights) | Ch 1, model call | training, not at run time | free and implicit, but unverifiable | never (it goes stale) | the model vendor |
| **Context** (working memory) | Ch 21, context engineering | every turn | attention, paid per token | the window's end, or compaction | the request |
| **Records** (SQLite) | Ch 4 | explicit, typed rows | a query, exact | delete, with an audit | ours |
| **Episodic and semantic** | Ch 5 memory, Ch 6 embeddings | summaries and embeddings | similarity search, approximate | decay and pruning | ours |
| **Procedural** | Ch 7 skills, Ch 2 tools | humans and agents write skills | load on demand | versioning | ours |
| **Hosted session** | the Agents API | the vendor's session | by `session_id` | deleted with the session (files too) | **the vendor** |

## The four classes
**Monday 19: Ch 21, context engineering. "Lucy's memory map."** Never taught before.
- **Why:** every agent bug students have hit so far (forgetting the task, repeating work, an overflowing context, a stale fact) is a memory bug in one of these six stores.
- **Build:** the table above, live, from Lucy's code (Ch 4 SQLite, Ch 5 memory, Ch 6 embeddings, Ch 7 skills).
- **Jev decides the write policy:** for each candidate fact from a conversation, a typed Choice of keep in context, store in SQLite, summarize, or forget, with a probability; low confidence means ask.
- **Measure:** the tokens and the accuracy on a fixed task with three context policies (full history, compaction, retrieval).

**Tuesday 20: the hosted session, or someone else's memory. "Same task, two memories."**
- The same multi-step task twice: Lucy with her own SQLite memory, versus an Agents API session (`openai_hosted` sandbox, a follow-up by `session_id`, then delete the session and see what is gone).
- Compare write, read, forget and custody; cost and latency from the real run; what survives a disconnect.
- Close with the factory question from profrod-site's dark software factories course: when should a factory hold its own memory, and when may it rent one?
- **Jev:** a Score on whether each step's output can be trusted enough to persist.

**Next week (the thread continues), the dates:**
- **Monday 26: Ch 11, calibration and spending permission, as "when do you trust a memory?"** Jev's probabilities decide whether a recalled fact may drive an action or a spend.
- **Tuesday 27: Ch 18, bounded delegation, as "what may a helper remember?"** Shared versus private memory between agents, with Agents API sessions as delegates.
- **Thursday 29: Ch 12 and 13, idempotency, leases and crash recovery, as "memory that survives failure".** Never taught. The thread's capstone: an agent's memory is only as good as what it holds after a crash, a timeout or a retry. Lucy is killed mid-task and resumes exactly once: an idempotency key per side effect (note N5), a lease with fencing on her SQLite work queue, and the Agents API session's saved items after a disconnect, compared. The closing slide is the full table, with every row now taught.

Every class opens with the same table, and adds one row's depth.

## Production
As 10-15 and brief v1: zbs builds, profrod-ops runs the writing gate (the avoid-ai-writing pass plus the read-aloud), the council approves, and the operator looks at the contact sheet.
- Every number comes from a real recorded run.
- Each class goes to the operator's eye by 18:00 UTC the day before it (Sunday 18, Monday 19, Sunday 25, Monday 26, Wednesday 28).
- **Credentials (operator checkpoint):**
  - an OpenAI project API key with exactly `api.agents.read`, `api.agents.write` and `api.responses.write`, and a small spend limit on the project;
  - the Jev key, as on 10-13;
  - keys only from the Keychain or a named file, outside the agent's sandbox.

  This is one step on the operator's page if zbs doesn't have it.
- **Cost rule (the operator, 2026-10-17):** everything authored (scripts, prose, code) is written by the seats' own harness (Claude Code or Codex), not through paid API calls. Paid calls are only the subject of the lesson: the Agents API and Jev demo runs, capped.
