**Created:** 2026-10-19 · **Last-updated:** 2026-10-19 · **Status:** `FINDING` · **Reader:** read-only substance helper for the Architect (no mail, no repo edits, no studio, deploy or recording commands)

# ITAM Monday 19 class deck: substance read against the approved outline (v1)

## Inputs (sha256)

| Input | sha256 |
|---|---|
| /Volumes/ZeoWork/zbs/class-1019m/build/deck/episode.json (the deck, 131 cards) | 153f4b4ea5c0ee15b6c6bed87ba568b1a678e8faf83b0b0d015fd95e2839f8a9 |
| /Volumes/ZeoWork/zeo-evidence/architect/threads/stabilization/ITAM-1019-1020-OUTLINES-v1-2026-10-19.md (approved outline) | 70066b2af3c2653e682b3a3f696e9200877d023d872d1f287ef5f82fe4d7679d |
| /Volumes/AIPEMedia1/code/ducktyper-ai/quackslides/weeks/week04/slides.md | 3f52154a0fd2ed5eaccbf352eab59a1fa74d7d272d617ebcf26bd2257a0644b1 |
| /Volumes/AIPEMedia1/code/ducktyper-ai/quackslides/weeks/week05/slides.md | 3bb2de7bf2432cf016d17956a0ff79192f71fbd24e6e24ce24d12aeab77073a3 |
| build/agentrec.py | c93ccb31124baf47587f299109e9485a4575005e27c47b825f301541acd11424 |
| build/jevrec.py | ee180f790f5bdbd0f4227b6bb651c1e393c84d18c48973d3970138b60185579b |
| build/embedrec.py | 78e6d5f5b330afbaf9913898f64b34d3fb7577ea60c50dd976488d71a61e5e9d |
| build/agent_session.py | 2c59fae6c300d7683f44697f79ace678cb43e3078afc527eb4f86ed6a8113224 |
| build/sections/s01-kinds.py | 4e7bf4bcdf7e1d14d181edd590896b70c0f71ca994d590939d15ef32bda4ca4a |
| build/sections/s02-operations.py | f2f40d30207de3cc270bc1c031d1970286d0071881b18c2608648a261a5d7fb6 |
| build/sections/s03-retrieval.py | 3b3f2c815b6421090793675a69eac6e7484a9d75e191e6009cbc326ff23495d7 |
| build/sections/s04-sessions-poisoning.py | 5a7f0800f00c3672177fd866b637f30d14adfaa086ffbc4e4927016361532867 |
| build/deck/episode-meta.json | 233f272e11c4c37c2ff26a0ba125613197600d4c12f0ddfbcb3b9733b4cdb959 |

Method: every card's on-screen text, lines, code (last snapshot), captions, spoken notes and replay output was extracted with jq and read in full. The four section programs and the record and replay helpers were read. The recorded receipts in build/recorded/ were checked against the numbers on the cards. The named-system claims were compared with week04 by line.

## Summary

The rebuild fixes the operator's rejection. There is no generic SQL anywhere: a scan of all card text and code for SQL material found nothing, and SQLite appears only as the `SQLiteSession` backend. Every outline technique is taught as agentic memory: the four kinds, six storage designs, bi-temporal facts, the Mem0 ADD/UPDATE/DELETE/NOOP update phase, consolidation with tokens counted before and after, TTL decay, Letta, Mem0, Zep/Graphiti, Anthropic file memory, BM25 plus a real embedding plus RRF, the three-part score, contextual retrieval, cross-session memory and MINJA-style poisoning with the honest rewrite failure.

The Agents SDK and Jev use is real. There are 26 agent receipts from `Runner.run` with OpenAI response ids, model gpt-4.1-mini, and 22 Jev receipts with HTTP 200 from api.typesafe.ai/v1/systemone (typesafe-sdk 0.7.5, model jev-1.13.0). I spot-checked recorded answers against the response bodies by sha256 and they match. Every Jev number on the cards matches its receipt. The relevance and total scores recompute correctly from the recorded probabilities. Each section program imports `agents.Agent` and `function_tool`, and each named decision uses the typesafe_sdk type the outline names: Choice for the memory operation and the venue, Score for relevance, Noul for the injection guard.

The class airs in replay mode. The model's words come from the saved run, and the class's own tool code runs again on the saved arguments. The deck says so on card 00-run-code, and agentrec.py refuses a replay if the agent's instructions, model, tools or input differ from what was recorded. That is honest, but it hides the SDK call itself (P2-1).

One wrong fact blocks airing. It is a one-word fix.

## Findings

### P1 (blocks airing)

**P1-1. Letta's edit tools are named wrongly on card 03-letta.** The "Edits" line reads "The agent calls core_memory_replace and insert". week04 names the pair `core_memory_replace(label, old, new)` and `core_memory_append(label, content)` (week04 slides.md:2185; also :938 and :1792). The next card, 03-letta-tiers, says "core_memory_replace and core_memory_append", so the two cards contradict each other on screen within 30 seconds. ("insert" is the Anthropic memory tool's verb, and Letta's archival tool is `archival_memory_insert`.) Fix: change "insert" to "core_memory_append" on 03-letta.

### P2 (should fix)

**P2-1. The SDK's agent loop call never appears on screen.** No card shows `Runner` or `Runner.run(agent, input, session=SQLiteSession(...))`; a grep of episode.json for "Runner" returns 0. Every run goes through the class's own `run_agent(...)` wrapper. The wrapper does call `Runner.run(agent, text, session=sess)` when recording (agentrec.py), and the receipts prove that it did. The cards do show `Agent`, `function_tool` and `SQLiteSession`. The operator's complaint was that nothing used the Agents API, so the one line that runs the loop with a session should appear once, for example on 00-session-code. As built, a student never sees how a session is handed to the runner.

**P2-2. No receipt is shown on screen.** The outline says "Every call is real, with its receipt kept on screen". No card shows a response id, receipt hash or receipt line (a grep for `resp_` in episode.json returns 0). The receipts exist on disk (recorded/receipts-agent, receipts-jev, receipts-embed), so the calls are not fake. They are just invisible. Add a receipt footer or a receipt line to at least the D1, D2, D5, D6 and D7 replays.

**P2-3. Section 2's demo argues against its own takeaway.** The outline says the window "costs on every turn, degrades in the middle, and ends with the session", and cites w4 Context Budget Model and Prompt Caching. Card 00-budget counts hand-built strings, including a made-up tool schema `'{"name": "venue_lookup", "args": ["name"]}'`. It concludes "space isn't the problem" at 239 estimated tokens. The real receipts tell a stronger story: the session run s01-sess-2 sent 476 input tokens in one model call, against 135 for the first call without a session. That is the per-turn re-send cost the section claims. Prompt caching and the three-zone layout appear nowhere in this section; they come up only as rule 4 at the end. Lost-in-the-middle is one line. Section 2 is about 3.8 minutes. Use the receipt usage numbers, and add the cached-prefix point from week04:1649-1690.

**P2-4. Tuesday's material is on Monday, off-outline (about 5 minutes).** Cards 01-lock, 01-locked-write, 01-two-agents, 01-race and 01-race-out (305 s) run "two Agents SDK agents share one store with a lock, a race without and with it". That is Tuesday section 3's demo, word for word in the outline. It is agentic-memory content, not generic, but it is not in Monday's table, and it takes Tuesday's demo. Either cut it from Monday, or rule that Tuesday section 3 gets a new demo, such as the contagious-jailbreak spread through shared memory (week04:1539).

**P2-5. The same demos air two or three times (padding, about 6.5 minutes).**
- The file-memory demo appears three times: 01-remember to 01-fresh-out (185 s, in the kinds part), 03-file-code and 03-file-run (115 s, the same s01 recording again), and 05-file to 05-session2 (270 s, rebuilt for section 8).
- Part 3's three other "run" cards replay earlier outputs unchanged: 03-letta-run replays 02-merged, 03-mem0-run replays 02-second, and 03-zep-run replays 01-graph-out (155 s in all).
- 02-jevcall and 05-jevcall show the same jevrec.py lines.

Keep one forward reference per system in Part 3, and give the minutes to section 2 (P2-3) or section 10 (P2-7).

**P2-6. The episode's evidence metadata contradicts the deck.** `editorial.evidence[0].limitation`, in both episode.json and episode-meta.json, says "the vector retriever is word counts, not an embedding model". Card 04-embed-code, embedrec.py and recorded/receipts-embed (3 calls, text-embedding-3-small, 1536 dimensions) show a real embedding model. episode-meta.json (02:37) predates the embedding rebuild. Fix the limitation text in both files.

**P2-7. Section 10 is too thin to read.** Six dense tables (05-lessons, 05-fail1, 05-fail2, 05-not, 05-rules1, 05-rules2) get 20 to 25 s each, 125 s in total. The ten engineering rules and eight failure modes cannot be read aloud and understood at 20 s per five-row card. Double the time, or cut to the rows the class demonstrated.

**P2-8. Keys come from .env files, not ZEOconnect.** The outline says "Keys come through ZEOconnect, never from an .env file". agentrec.py and embedrec.py read `~/.config/zbs/openai.env`, and keyload.py reads `~/.config/zbs/jev.env`. Card 02-jevcall says aloud "The key is read from a file at run time". The keys are never printed: agentrec and embedrec assert this, and jevrec strips the secret headers. This does not affect substance, but it contradicts the approved spec, and the spoken line repeats the contradiction.

### P3 (nice to fix)

- **P3-1. Section structure.** The outline's 11 sections are folded into an Opening and five Parts. Sections 2, 4, 8, 9 and 10 have no section card of their own; their takeaway shows up as a cheat-card title (01-stores-map, 05-surface, 05-fail1) or not at all (section 2). Every card title is a full sentence, so the takeaway-title rule holds at card level. Section 11's "three lines" is one line (05-takeaway).
- **P3-2. An update keeps the old memory's confidence and TTL.** In s02-operations.py:20-23, `update` changes `source` to a chat source but keeps the old `conf` 0.7 and `ttl` 30 of a scraped fact. So the refitted Bow Bar fact that Rod just stated expires at day 70 (card 02-decay). That is inconsistent with 02-write's "scraped 0.7, chat 0.9", in the section that teaches provenance.
- **P3-3. Reflect is the one operation of the seven that is described but never run** (02-ops says so). Conflict resolution is shown only as "newest source wins" plus the question on 02-newest. week04's arbitration and trust ranking (around :1868-1889) is not shown.
- **P3-4. The 84 percent figure is attributed differently from week04.** Card 03-files attributes the 84 percent token reduction to context editing. week04:2503 says it comes from the memory tool and context editing combined, on 100-turn web-search evals. Anthropic's own announcement, as I recall it (not verified here), ties the 84 percent to context editing in a 100-turn web-search eval, so the deck may be right and week04 loose. Either way, say "100-turn web-search eval" rather than "one search eval".
- **P3-5. Card 02-tidy calls its pass "the sleep-time idea... while no one is chatting".** The keeper actually runs on demand from a "Please tidy up" message, and no model writes the merged text. 03-letta-run is more careful. Say "a small on-demand version of sleep-time consolidation".
- **P3-6. Card 03-mem0-run says "Jev picked Mem0's four actions".** Delete was never chosen in the run. Say "chose among Mem0's four actions".
- **P3-7. Card 04-rel-run's caption "Jev advises, but it can't tell which memory matters most" is unclear.** The point is that relevance alone barely separates the top three (0.69 to 0.72), so recency and importance decide.
- **P3-8. The outline says 12 Edinburgh venue notes; the deck uses 8.** The outline also lists Noul for "is this worth storing?", which is not used. The outline's "w5 When NOT to use memory" source is really week05's "When NOT to use an agent" (week05:4011); card 05-not's content is sound.
- **P3-9. The planned run time is 5535 s, about 92.3 minutes, against 90.** The overrun is about 2 minutes; recover it with P2-5.
- **P3-10. The 00-agent-code instructions say "unless this conversation already shows its facts".** That nudges the 8-to-0 lookup drop. It is fair, but say aloud that the instruction plus the session cause the skip.

## Factual check of the named systems against week04

| Card | Claim | week04 | Result |
|---|---|---|---|
| 03-letta | MemGPT paper October 2023 | :245, :2132 | correct |
| 03-letta | core_memory_replace and **insert** | :2185 replace and **append** | **wrong (P1-1)** |
| 03-letta | sleep-time second agent; about 5x fewer live tokens | :2196, :2205, :4366 | correct |
| 03-letta-tiers | core, recall, archival; character-limited blocks | :938, :2185 | correct |
| 03-mem0 | paper April 2025; LLM extract; four actions; vector plus optional graph; Zep rebuttal | :2247, :2284-2286 | correct |
| 03-zep | paper January 2025; Graphiti open core; t_created, t_expired, t_valid, t_invalid; episode, entity and community subgraphs; cosine, BM25 and graph walk then rerank | :2318-2353 | correct |
| 03-files | client-side /memories; view, create, (str_)replace, insert, delete, rename; CLAUDE.md; context editing | :2438-2503 | correct (see P3-4 on the 84 percent) |
| 03-three | dozens of frameworks, three patterns, variants A-MEM, Cognee, LangMem, Memori | :2122, :2411-2424 | correct |
| 03-same | five places converged on markdown | :290-297 | correct |
| 05-surface | MINJA above 95 percent in idealized conditions | :3811, :4049 | correct |
| 05-rewrite and 05-passes | the descriptive rewrite passes the classifier | :4043 | correct, and reproduced live (Noul 0.22, kept) |
| 05-rules1 and 05-rules2 | the ten rules | :4376-4390 | correct |
| 04-score-code | 0.6 relevance, 0.3 recency exp(-age/30), 0.1 third term | week05:2571-2574 | matches (importance takes the place of week05's half bonus) |

## Section by section: cards, minutes, verdict

| # | Outline section | Cards (ids) | Cards | Seconds | Technique taught | SDK / Jev | Verdict |
|---|---|---|---|---|---|---|---|
| - | Utility (standby, title, intro) | 00-standby, 00-title, 00-intro | 3 | 55 | - | - | ok |
| 1 | Without memory the agent repeats work | 00-morning to 00-memory | 8 | 450 | D1: 8,8 lookups without a session, 8,0 with a SQLiteSession | Agent, function_tool, SQLiteSession (6 receipts) | strong |
| 2 | A bigger window is not memory | 00-window, 00-budget-code, 00-budget, 00-fresh-code, 00-fresh, 00-takeaway | 6 | 230 | zones by estimate; new process reads 20 session items | SQLiteSession.get_items in a subprocess | **thin, demo undercuts the thesis (P2-3)** |
| - | Bridge question and agenda | 00-decide, 00-map | 2 | 110 | - | - | ok |
| 3 | Four kinds of memory | 01-part to 01-files-out | 8 | 375 | turn; Session items; fact file with source and confidence; skill file with version and 17/20 | get_items | strong, on-outline |
| 4 | Six storage designs | 01-stores-map, 01-graph-code, 01-graph-out, 01-which-store | 4 | 150 | six designs; bi-temporal graph as code | - | ok |
| (4) | File memory, early | 01-remember to 01-fresh-out | 4 | 185 | file memory read and write through a function_tool | Agent, function_tool | belongs to section 6 or 8 (P2-5) |
| (4) | Shared store with a lock | 01-lock to 01-race-out | 5 | 305 | lock race; trust filter | two SDK agents | **Tuesday's section 3 demo (P2-4)** |
| 5 | Seven operations, typed write choice | 02-part to 02-takeaway | 20 | 920 | D2 Mem0 pattern with Jev Choice and a 0.70 guard (8 real calls); decay; D3 consolidation 97 to 45 tokens | Choice; keeper agent with function_tool | strong; reflect not run (P3-3) |
| 6 | Four real systems | 03-part to 03-takeaway | 16 | 670 | Letta, Mem0, Zep/Graphiti, Anthropic files; correct except P1-1 | file agent (re-aired) | **P1-1**; 4 of the run cards are re-airs (P2-5) |
| 7 | Retrieval: three-part score and hybrid | 04-part to 04-takeaway | 18 | 835 | BM25, real embedding, RRF on exact, typo, synonym and shared-word queries; metadata filter; agent with search_memory; D5 Jev Score relevance plus recency plus importance; contextual retrieval 4 to 1 | Score (5 receipts); Agent with search_memory; embeddings (3 receipts) | strong |
| 8 | Memory across sessions avoids a past failure | 05-part to 05-q-missing | 13 | 515 | D6: fresh process, same SQLiteSession id (10 items) plus the memory file; Jev Choice Bow Bar 0.15 to 0.01 | SQLiteSession, Choice | strong |
| 9 | Poisoning: the write path is untrusted | 05-surface to 05-q-trust | 14 | 525 | D7: naive store goes to The Dome 0.88; Noul guard refuses 0.94; rewrite kept at 0.22 and The Dome wins 0.55; six defenses | Noul, Choice | strong, honest limit shown |
| 10 | Failure modes; sometimes no memory | 05-lessons, 05-fail1, 05-fail2, 05-not, 05-rules1, 05-rules2 | 6 | 125 | eight failure modes, when not to use memory, ten rules | - | **thin, 20 s per dense card (P2-7)** |
| 11 | Close | 05-takeaway, 05-homework, 05-community, 05-outro | 4 | 85 | one line, homework (beat the guard, add a defense), community | - | ok (P3-1) |
| | **Total** | | **131** | **5535 (92.3 min)** | | | |

## Verdict

**NOT READY, with one P1: P1-1, Letta's edit tools named "core_memory_replace and insert" on 03-letta (should be core_memory_append, per week04:2185 and the next card).** It is a one-word fix. With it applied, the class meets the outline on substance: it is specific to agentic memory, has no generic SQL, uses the SDK and Jev for real with receipts, and its named-system facts match week04. The P2s (the Runner call and receipts not on screen, section 2's weak demo, Tuesday's lock demo on Monday, about 6.5 minutes of repeated demos, the stale evidence text, section 10's pace, the .env keys) should be fixed before the operator's sheet if time allows. Most of them are edits to the cards, not new recordings.
