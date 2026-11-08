**Created:** 2026-10-18 · **Status:** FINDING · Architect visual read (helper), Tue 20 sheet 38a7ac74

# Visual read: ITAM Tue 20 Oct 2026, "What changes when your agent's memory lives on someone else's server"

- Sheet: https://mac-mini.tail29b7b0.ts.net:4397/review/class-1020-memory-on-someone-elses-server-38a7ac74/index.html
- Episode: profrod/2026-10-20-same-task-two-memories, sha256 38a7ac74bf99f83c257443c8c88528dc5a923e794a173a98b403dd084e7bc70f (as the sheet states)
- Local copy: /Volumes/ZeoWork/tmp/claude-zbs/visual-tue-38a7ac74/ (index.html plus 118 PNGs, all 1600x900)
- Text source checked: /Volumes/ZeoWork/tmp/claude-zbs/writing-input-1020-v11.txt
- Reviewer stance: adversarial. I opened every image with the Read tool, in sheet order. I did not edit anything or send any message.

## Count

- 72 cards, 118 images (cards with several presses have s1..sN). I opened all 118.
- Failed to load: none. Every curl returned 0 and every file is a 1600x900 PNG.

## Verdict per rule

| Rule | Verdict | Evidence (card files) |
|---|---|---|
| 1 Terminal fidelity | **FAIL** | The text is readable at classroom size: the monospace is about 22 px on a 1600x900 frame, and no terminal text is tiny. Every terminal card has a large card title in the dark frame around the terminal, just above the traffic-light bar (05-00-run-s1 through 66-06-reference-s2). In 22-02-turn-s1 the hosted call appears as printed output, with no prompt and no command. Card 54-05-replay-s1 opens on prose output with no command anywhere. After a code-fix card, output carries on with no new invocation (13-01-fix then 14-01-rerun; 26-02-fix then 27-02-trusted). A NOTES.md prose paragraph prints as shell output (40-03-cleanup-s1..s3). A command line wraps mid-word (35-03-receipt-s2). |
| 2 No provenance labels | **FAIL** | "recorded" appears on 17-01-replay-s2, 25-02-break-s1/s2, 27-02-trusted-s1/s2, 28-02-followup-s1/s2 and 40-03-cleanup-s3. "local SQLite run" appears on 10-01-reopen-s2 through 16-01-task-s1. "one run, local operations, not a benchmark" is on 17-01-replay-s2. "live_hosted" is on 45-04-times-s3, 46-04-ratio-s1/s2 and 47-04-local-s1/s2. "our run" / "our construction" / "* = our construction" appear on 54, 55, 57, 58 and 60. "on this machine" and "nothing leaves this computer" are on 07-01-part-s1. "definitions, nothing measured" is on 05-00-run-s1..s4. Run numbers are used as labels ("run 3 model", "Run 4's export...", "run 3/run 4 delete") on 22, 35, 39 and 40. |
| 3 Titles as one full takeaway sentence | **FAIL (minor)** | Almost every card title and question is one natural full sentence. The exceptions are below. 63-06-rules-s1: the rule headings are bare digits "1".."5" that repeat the 01..05 numerals, which looks like an empty title slot. Its items are fragments ("Hosted, and export is no"). The class-title banner on every terminal card is a clause, not a sentence. 59-05-bars-decide-s1 puts a "?" glyph on an imperative sentence. 37-03-bytes title states something the on-screen output only half supports. |
| 4 Key messages large, outside the terminal | **FAIL** | The source gives every terminal step its own key message as a title: plus text: pair. Example for card 35: "Run 4 stopped with a FileNotFoundError at the export step." / "No memory artifact came from that completed turn." None of these per-step messages render on any terminal card. The left 50 percent of every terminal card is empty white (05, 10-12, 14-17, 22, 25, 27-30, 35-37, 39-40, 45-49, 54-55, 57-58, 60, 65-66). The only message is the card title, about 38 px, inside the dark terminal frame. The code cards do carry a left-column title and step text, and they pass (09, 13, 21, 24, 26, 38, 56). |
| 5 Jev and the OpenAI Agents API visible as real code and real calls | **FAIL** | **Hosted API:** the call appears only as a string literal: `SHAPE = '''client.beta.agents.sessions.create(` on 21-02-shape-s1/s2, with the whole body in string colour. It is also echoed as text on 22-02-turn-s1. 20-02-part-s1 says "No key, no network, and no SDK in the notebook." The source, line 208, says "we show it as text only. We never import anything and we never call it." There is no code for the follow-up turn call, the items read or the session delete. Card 38's source note says "the hosted call left out", and card 40 only narrates "deleted it by hand through the public API". **Visible results (output only):** session_id and turn_id on 22-02-turn-s1, 28-02-followup-s1/s2 and 36-03-items-s1. The 66 events in 13 types, including turn.completed, are on 22-02-turn-s2. Event names appear as code constants in rule.py on 24-02-rule-s1/s2. **Jev:** absent as code and as a call on every card. Jev appears only in prose and labels: 52-05-part-s1, the 54-05-replay-s1 title, 55-05-same-s3 ("confidence is Jev's own field"), 60-05-bars-run-s1 ("not a Jev measure"), 61-05-takeaway-s1 and 65-06-naive ("Jev's scale"). The scores on 54-60 have no visible call that produced them. |
| 6 Layout | **FAIL (minor)** | No text is cut off at a frame edge and no title overflows its card. 38-03-rule-s2: the callout's vertical connector runs through "True" (code line 3) and "exported" (line 5), and the callout sits on line 2 while it points at line 6. 26-02-fix-s1: code line 3 runs to the right edge of the panel and the callout connector exits at the edge. Soft-wrapped single words dangle on several cards: "mind." (15-17), "true)" (40), "store" and "first" (65-66). 71-06-community-s1 prints the URL twice. |

## Findings table

| Card | Rule | What I see | Severity |
|---|---|---|---|
| 21-02-shape-s1, s2 | 5 | The hosted-session call is a triple-quoted string (`SHAPE = '''client.beta.agents.sessions.create(`), shown as text, not as a call. The source confirms it is never imported or called. | P1 |
| 22-02-turn-s1 | 1, 5 | The call text prints as terminal output with no prompt and no command that ran it, then "run 3 model gpt-6-astra". It reads as a staged printout, not a shell session. | P1 |
| 52 to 61 (Part 5) | 5 | No Jev call on any card. Only prose mentions and score tables. | P1 |
| 28, 38, 40 | 5 | The follow-up turn, the items read and the session delete have no code or command. Only ids and narration are shown. | P1 |
| 17-01-replay-s2 | 2 | "recorded export sha256 equals ours: True" and "one run, local operations, not a benchmark". | P1 |
| 25-02-break-s1, s2; 27-02-trusted-s1, s2; 28-02-followup-s1, s2 | 2 | "recorded first turn: success", "our construction on a recorded sequence", "recorded naive True". | P1 |
| 40-03-cleanup-s3 | 2 | "run 4 lookup after delete recorded: False". | P1 |
| 10-01-reopen-s2 to 16-01-task-s1 | 2 | Every frame shows "local SQLite run; fictional shop data; no model". | P1 |
| 45-04-times-s3, 46-04-ratio-s1, s2, 47-04-local-s1, s2 | 2 | A "mode local_sql live_hosted" row. This is a "live" provenance label, and it is inaccurate for a replayed run. | P1 |
| 54, 55, 57, 58, 60 | 2 | "our run" and "our construction" tags on each score row, plus "* = our construction". | P2 |
| 07-01-part-s1 | 2 | Title "...Lucy's own SQLite file on this machine" and subtitle "nothing leaves this computer". This is close to the banned "on this Mac". | P2 |
| 05-00-run-s1 to s4 | 2 | The output line "definitions, nothing measured" is a status note about the run. | P2 |
| 35, 39, 40 (titles), 22 (output) | 2 | Run numbers ("Run 4's export step...", "run 3 delete and stops run 4") point at specific recorded runs. | P2 |
| All terminal cards (05 ... 66) | 4 | The per-step key messages in the source (title: and text: under each "title: zsh") are missing. The left half of the frame is empty white. | P1 |
| All terminal cards (05 ... 66) | 1, 4 | The card title sits inside the dark terminal frame, directly above the traffic-light bar, so it reads as a header of the terminal window. It needs to move outside as large type. | P2 |
| 14-01-rerun-s1, s2; 27-02-trusted-s1, s2 | 1 | After a code-fix card, the "rerun" output appends to the old scrollback with no new prompt or command. A real terminal would show a fresh invocation. | P2 |
| 54-05-replay-s1 | 1 | The terminal opens on prose ("Supported by a tool output and by a second, independent read...") with no command shown on the card. | P2 |
| 40-03-cleanup-s1, s2, s3 | 1, 2 | "NOTES.md: so the hosted session stayed behind; we read its saved items... and deleted it by hand" prints as shell output. This is narration dressed as output. | P2 |
| 55-05-same-s2, s3 | 1 | Full explanatory sentences print as program output ("The agent's own reply after a command ran: it read..."). The source's planned title "Jev also returns a confidence, but we do not use it." appears only as an output line. | P2 |
| 35-03-receipt-s2 | 1, 6 | The command line wraps mid-word, "sections/s03-export-that-did-not-" / "come", and has no .py, unlike every other command. | P2 |
| 37-03-bytes-s1, s2 | 3 | The title says "Turn two wrote exactly the same bytes that turn one had written". The output says turn 2's bytes were "rebuilt by us" and "why no artifact for turn 2: we do not know". The title claims more than the screen shows. | P2 |
| 63-06-rules-s1 | 3 | The rule headings are just "1".."5" next to the big "01".."05". The rule texts are fragments ("Hosted, and export is no"). | P2 |
| 38-03-rule-s2 | 6 | The callout connector strikes through "True" and "exported", and the callout is placed on line 2 for a line 6 target. | P2 |
| 26-02-fix-s1 | 6 | Code line 3 reaches the panel's right edge, and the callout connector leaves the frame edge. | P3 |
| 49-04-survives-s1, s2 | 1 | "cell 4.5" (a notebook cell reference) appears in shell output. | P3 |
| 15-01-crash-s2 to 17-01-replay-s2; 40; 65; 66 | 6 | Single words dangle after soft wraps ("mind.", "true)", "store", "first"). | P3 |
| Terminal cards, top-right banner | 3 | The class title "WHAT CHANGES WHEN YOUR AGENT'S MEMORY LIVES ON SOMEONE ELSE'S SERVER" repeats as an all-caps clause on every terminal card. | P3 |
| 59-05-bars-decide-s1 | 3 | A "?" glyph on an imperative ("Pick a stricter bar for people and safety and a looser one for stock"). | P3 |
| 06-00-map-s1 vs 68-06-map-s1 | 3 | Store 01 is "Parametric" on 06 and "Weights" on 68. Map items on 68 are terse fragments ("Lucy's file survived reopen, ours"). | P3 |
| 71-06-community-s1 | 6 | The URL "profrod.ai/community" prints twice on one line. | P3 |
| 72-06-outro-s1 | 3 | "Next Monday we ask when you can trust a memory" on a Tuesday class. Please confirm the next session date. | P3 |

Assumption, not verified: the pure-white areas (the upper part of the lower-third cards, and the left half of the terminal cards) are probably where the camera video is composited. If they are not keyed over video, the cards are mostly empty white space, and that would be a further P1 under rule 4.

## Verdict

**FAIL. Not ready for the operator's look.** Three things must be fixed first. Neither Jev nor the OpenAI Agents API is shown as real code or real calls (the hosted call is a string literal and there is no Jev call). "recorded", "local ... run" and "live_hosted" provenance labels appear across Parts 1, 2, 4 and 5. The per-step key messages are missing from every terminal card.
