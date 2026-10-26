# ITAM 10-19 (Ch 21) and 10-20 (hosted session): the arc on brief v2, DRAFT 2026-10-17 ~19:30Z

Brief v2: BRIEF-itam-classes-2026-10-19-20-v2.md (sha256 d8b598c2...), ACTIVE. Class SOWs: zeo-rt has RESERVED zbs-SOW-137 (Monday) and zbs-SOW-138 (Tuesday) from corpus da69c5f0; content work is NOT admitted and no commit carries these ids until zeo-rt returns the canonical refs. The v1 arc (Ch 11 / Ch 18) moved to ARC-NEXT-WEEK-ch11-ch18.md (next week: "when do you trust a memory", "what may a helper remember"). Gates as 10-15: motivation first; at most 76 planned minutes plus a 10-minute break at an unannounced point; every on-screen output from a recorded run with a sha256 manifest; code cells at most 66 wide and 28 lines, markdown cells at most 80 words; make verify; every cue and reveal rendered; profrod-ops writing gate; council on the notebook PR; the operator's eye on the contact sheet. Cost rule: authoring by our own harness only; paid calls are only the capped Jev and Agents API demo runs.

## The spine (opens every class)
Memory is any state that outlives one model call. Each store gets the same four questions: write, read, forget, custody.
Six stores: parametric, context, records (SQLite, Ch 4), episodic and semantic (Ch 5, 6), procedural (Ch 7, Ch 2), hosted session (Agents API). Each class adds depth to one row.

## Monday: Ch 21, "Lucy's memory map"
| Min | Beat | The morning that goes wrong | What we write and run (real) | Break, then fix | The decision |
|---|---|---|---|---|---|
| 0:00 | 0 The why | Lucy's rule "never order mango from Frostline" is gone by Thursday | the six-store table, empty | - | where a rule must live |
| 0:07 | 1 Layers and a budget | the prompt is 9,000 tokens and nobody knows why | split a request into layers, stable first; tokens per layer (tokenizer, not 4 chars) | the 4-chars estimate undercounts numbers and JSON | count pessimistically |
| 0:20 | 2 Clear, then compact | the window fills and the oldest turns are cut silently | clear_old_tool_results, compact (raises rather than cut silently, pinned records untouched) | the rule kept only in the transcript disappears; as a pinned record it survives | records beat transcript |
| 0:36 | 3 Three policies, measured | which policy is best? | one fixed task, three policies (full history, compaction, retrieval): tokens and accuracy | full history grows each turn; retrieval misses a fact | cost vs recall |
| 0:50 | 4 Jev decides the write policy | every fact goes everywhere | per candidate fact, a typed Jev Choice: keep in context, store in SQLite, summarize, forget, with a probability; below the bar, ask | no bar: a peanut-allergy fact is "summarized" away; with the bar it goes to a person | who owns the bar |
| 1:02 | 5 Back to the map | | fill the six-store table from what we ran | | what is missing (hosted session: Tuesday) |
Planned 76 minutes with a 10-minute break after beat 3 (unannounced).

## Tuesday: "Same task, two memories"
| Min | Beat | What we write and run (real) | Break, then fix | The decision |
|---|---|---|---|---|
| 0:00 | 0 The why and the table again | the same multi-step task, announced | - | whose memory? |
| 0:08 | 1 Lucy's memory | the task on SQLite plus pinned records; tokens, seconds, dollars (Jev only where it decides) | a crash mid-task: the rows survive | custody is ours |
| 0:24 | 2 A hosted session | the same task through client.beta.agents.sessions, openai_hosted; turn.completed is success; idle alone is not | an idle stream treated as success: wrong; the right check | success is an event |
| 0:40 | 3 Continuity | a follow-up by session_id; a disconnect; retrieve saved items | - | what survives |
| 0:50 | 4 Delete the session | files in the sandbox are lost; save what you need first | delete, then ask for the file | custody is the vendor's |
| 1:00 | 5 Compare | write, read, forget, custody, cost, latency from the two real runs; Jev Score: may this output be persisted | | rent or hold a memory (dark software factories) |
Planned 76 minutes with a 10-minute break after beat 2.

## Real vs simulated (said on screen)
- Real: Ch 21 cells run offline from the book's frozen notebooks (stdlib only); Jev calls need the TypeSafe key (as 10-13/10-15); the Agents API runs need an OpenAI project key with exactly api.agents.read, api.agents.write, api.responses.write and a small spend limit. The docs page refused automated fetching: cells are written from the quickstart text and re-read at build time; a run decides what is true.
- If the OpenAI key does not exist by Sunday noon UTC, Tuesday's hosted-session beats cannot show recorded output and the card says so (the beat falls back to the documented flow, labelled not run).
- Colab-only cells are labelled untested in Colab until the operator runs them there.

## Work without keys (started)
ARC, Ch 21 notes, the three-policy token counter, Lucy's memory map code (SQLite, memory, skills), the Agents API cells against the quickstart (not run). ProfRod's offline SDK slice and my calib.py/spend rule carry to next week.
## Waiting for
class SOW refs (zeo-rt), the OpenAI key (operator step), Jev key re-check, publish of #135/#136 fixes.
