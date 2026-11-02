**Created:** 2026-10-20 · **Last-updated:** 2026-10-20 · **Status:** ACTIVE

# ITAM, Monday 26 October 2026: one event, many memories

Class time: 07:00 Mexico City = 13:00 UTC, 90 minutes. Builder: zbs. Writing gate: profrod-ops (the avoid-ai-writing pass and an independent read-aloud). Approval: the council. Final look: the operator, at the contact sheet.

## The operator's words (2026-10-20, about 16:10 UTC)

> "for the class at itam on monday, we just reached slide 36 in our material this week. On Monday i want that we go through examples of the same type of event, or similar event types, but how they would be stored in different types of agentic memories, how they will be handled, the pitfalls, the challenges, and also going beyond the obvious like storing on a graph db (we can use that python library for network science), on a document db, on sql, etc and how we would retrieve that, how it would be handled in practice, etc"

## Where we are

- This week's episode (7c06115a, profrod/2026-10-20-agent-memory-continued) was taught through slide 36.
- Slides 37 to 43 were not reached: the closed-supplier example (0.51, so the code held the write), the "every updated memory keeps the old text" rule, the guard question about the 70 percent line, the takeaway, and the close.
- **Monday opens with 37 to 40, in about 8 minutes,** because they finish the write decision that Monday builds on. 41 to 43 become Monday's own close.

## The idea of the class

**One event in Lucy's ice cream shop, stored five ways.** Students see that the same fact becomes a different thing, with different failures, depending on where it is kept.

- **The running example** (zbs chooses the exact wording; it must be one real, concrete event):
  - a supplier's strawberry delivery arrives late and warm;
  - a customer complains about a melted cone the same afternoon;
  - Lucy changes her rule for accepting deliveries.
- **Similar event types,** to show what generalises: a second late delivery from a different supplier, and an on-time delivery that was still rejected.

## The stores (each one: write, read, forget, and the pitfalls)

| Store | How the event is written | How it is retrieved | Typical pitfalls |
|---|---|---|---|
| **Episodic** (an event log) | one row or record per happening, with its time | by time window, or by entity | the log grows without bound; the time zone; duplicates |
| **Semantic** (facts) | "supplier X is late 2 times in 3" as a derived fact | by key | staleness; a contradiction with a newer event; who updates it |
| **Procedural** (rules and skills) | "reject a delivery above 5 °C" | loaded when relevant | a rule changed without its old text kept (slide 38) |
| **SQL** (SQLite, Lucy's Ch 4) | normalized tables: suppliers, deliveries, complaints | joins, aggregates, exact | schema drift; the agent writing SQL; injection |
| **Document DB** (JSON documents, embedded or a document store) | one nested document per delivery, with its complaint inside | by field or a path query | nesting that hides links; partial updates; duplicated entities |
| **Graph** (NetworkX, the network-science library) | nodes for supplier, delivery, product and complaint, with typed edges | paths and neighbourhoods ("what else did this supplier's late deliveries touch?") | entity resolution (is "Fresas MX" the same supplier as "Fresas México"?); edge explosion; graphs that cannot be explained |
| **Vector store** (embeddings, Lucy's Ch 6) | the complaint text, embedded | similarity | near-duplicates; the right fact ranked low; no exact answer |

"Going beyond the obvious" means the class shows **the same retrieval question asked of each store**, with its real code and real output. For example: "Which supplier should Lucy call before Saturday, and why?"
- Each store gives a different answer, or a different cost, or a different failure, and the class makes that visible.

## In practice

- **The agent loop decides what to write and where:** Jev returns a typed Choice of store, with a probability, and our code decides (as on 20 October). Low confidence means asking Lucy.
- **The OpenAI Agents API** (never the Agents SDK) runs one step of the loop where it fits, for example a session that answers the Saturday question from the retrieved records. Its calls are visible as real code.
- **Practical handling:**
  - the same entity across stores (one supplier id everywhere);
  - keeping stores consistent when one write fails;
  - what is deleted and who may delete it;
  - the cost of each read in tokens, time and money;
  - what a student can run on a laptop.

## Exercises and notebooks

- Two Colab notebooks, as on 20 October: Part 1 builds the five stores from the same events; Part 2 asks the same questions of each and compares them.
- They are stdlib plus `networkx`, plus `openai` and the Jev SDK where they are called. Replays are embedded, so they run without a key.
- **Publication rules from 20 October:**
  - no private paths, even inside embedded archives;
  - keys only from Colab secrets or the environment;
  - the PR comes from the matorclawson fork, on a branch whose prefix lane-precheck accepts (profrod/ for profrodai-resources);
  - the council reviews the decoded archives;
  - the operator merges after the council/approve status is green.

## Standing rules (from memory, binding)

- Open with the motivation: why this matters to them.
- Lucy's shop throughout.
- The OpenAI Agents API, never the Agents SDK.
- Jev visible as real code.
- Every number comes from a real recorded run.
- Every title is one natural sentence stating the takeaway.
- Gates before the freeze:
  - the avoid-ai-writing pass;
  - an independent read-aloud;
  - a layout test;
  - the Architect's own read of the final text.

## Dates

- **zbs's outline (sections, minute plan, the running example and the cards' titles):** Wednesday 21 October, 12:00 UTC.
- **The full episode and both notebooks, gated:** Friday 23 October, 18:00 UTC.
- **The notebooks published:** Saturday 24 October.
- **The operator's look at the contact sheet:** Sunday 25 October, 18:00 UTC. London changes to UTC+0 that day; Mexico City does not change; the class stays at 13:00 UTC.
