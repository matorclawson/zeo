**Created:** 2026-10-18 · **Status:** FINDING · Architect visual read (helper), Mon 19 sheet 98121981

# Visual read: ITAM Mon 19 Oct 2026, "Where an agent should keep a fact so it is not lost" (sheet v14)

- Sheet: https://mac-mini.tail29b7b0.ts.net:4397/review/class-1019-where-a-fact-lives-98121981/index.html. The page states sha256 9812198130f7bc86352554e7952cbac0d28f8f9f60da0d81a6cd1a10e271d864 and 80 cards. The brief says engine main 867624ff, build identity 614da09d. The local layout log (/Volumes/ZeoWork/tmp/claude-zbs/layout-v14-1019.log) says "layout gate: PASS ... build 867624ff / 614da09daa1d". The sheet page itself prints no engine sha.
- Local copy: /Volumes/ZeoWork/tmp/claude-zbs/visual-mon-98121981/. It holds index.html and 123 PNGs. curl gave ok=123 and fail=0. Every PNG is 1600x900. Crops are in /Volumes/ZeoWork/tmp/claude-zbs/visual-mon-98121981-crops/.
- Text source cross-checked: /Volumes/ZeoWork/tmp/claude-zbs/writing-input-1019-v14.txt (also diffed against v11, the text behind sheet ac828f84).
- Earlier reads: ARCHITECT-READ-RENDERED-itam-1019-ac828f84-v1.md (the one sent to zbs at 18:40Z) and ARCHITECT-READ-RENDERED-itam-1019-989e8fa8-v1.md.
- **Images viewed: 123 of 123. All loaded, none failed.** I opened every PNG in sheet order, from 01-00-standby-s1.png to 80-05-outro-s1.png. I cropped and zoomed 13-00-ex-hosted-code2-s1 (code area), the tops of 53 and 54 (clipped-row check) and the bottom of 73-05-why-s2.
- Method: adversarial. I assumed each rule failed until an image proved otherwise. Stills only. I did not watch motion or timing.

## Status of the ac828f84 findings

### New findings of that read (N1 to N16)

| ID | Finding in ac828f84 | Status | Evidence on v14 (98121981) |
|---|---|---|---|
| N1 | P1: clipped top row on 54-04-jev-bytes | FIXED | The card is now split into 53-04-jev-request-s1 and 54-04-jev-response-s1. Full-size crops of both show clean black space under the window bar and no partial glyphs. 53 starts with `lucy $ python -m json.tool *peanut.req* \| head -8`. |
| N2 | P1: "recorded by the book, not run here:" | FIXED | 22-01-break-s1/s2/s3 and 24-01-rerun-s1 now print `source: the book's measured token counts` and `(qwen2.5 tokenizer; c/t = chars per token)`. That is one plain citation line. |
| N3 | P1: `live=True`; P2: `lab.DemoPolicy` | PARTLY | `live=True` is gone from 12-00-ex-hosted-code1-s1. Line 9 still reads `policy = lab.DemoPolicy(`. "Demo" still reads as a staging label. See N-P2-4. |
| N4 | P2: "saved answers missing", "# the saved answers" | FIXED | 55-04-choice-s3 reads `raise FileNotFoundError("answers file missing")` and `# the answers file`. The left title is "The function returns Jev's answer for each sentence." |
| N5 | P2: `(our chosen threshold)` in the terminal; "our choice" callout | PARTLY | 59-04-fix-s2 callout and left caption now say "chosen threshold" and "The bar of 0.80 is a chosen threshold." But 60-04-fixrun-s2 and s3 still print the caption-style output line `bar = 0.80 (chosen threshold)`. |
| N6 | P2: hosted calls hidden (`**optional`) or cut off | PARTLY | 13-00-ex-hosted-code2-s1 no longer uses `**optional`. It shows `agent={ "model": policy.model,`, `environment={"type": "openai_hosted"},` and `stream=True,`. But lines 5, 7 and 9 are empty and the `agent={` dict is never closed. The code on screen is not valid Python. This is now P1 (see N-P1-2). 14-00-ex-hosted-code3-s1 still stops at `idempotency_key=submission_id,` with no closing parenthesis. The payload now appears on the new card 15-00-ex-hosted-code3b-s1 (`events=[ {"type": "agent.session.input.message", "input": [ {"role": "user", "content": [ {"type": "input_text", "text": message} ...`). The title of 14 now explains the stream-then-send order. |
| N7 | P2: hosted output never shows the fact or the read-back | FIXED | 17-00-ex-hosted-s1 prints `asked: Remember vanilla stock is 12 tubs. W...`, `file written: {"stock":12}`, `follow-up asked: What is the vanilla stock?...` and `follow-up answer: The vanilla stock is 12 tubs.` Title: "The file and follow-up answer both give a stock count of twelve". |
| N8 | P2: card 52 title promised "four places" not shown | FIXED | 51-04-jev-question-s1 title: "The question we send Jev is typed, with instructions and criteria to choose from". |
| N9 | P3: `# noqa: E402`, odd indentation, `cmp.hosted_task` | FIXED | 12-00-ex-hosted-code1-s1 has no noqa. Lines 3-7 and 9-11 sit at the same level. `cmp.hosted_task` is gone. |
| N10 | P2: `head -c 330` cut mid-word; P3: confidence 0.8 vs 0.85 | FIXED (truncation); cannot check (0.8 vs 0.85) | 53 uses `head -8` and stops at a line boundary on `"criteria": {`. On 54 the top of the response has scrolled off, so no `confidence` field is visible to check. See N-P2-1. |
| N11 | P2: 73-s2 prints new values as the old ones | **NOT FIXED** | zbs reported this fixed. 73-05-why-s2, zoomed, still prints `old value also present: closes 7 pm, 15 tubs`, right under `kept only by a digit: closes 7 pm, 15 tubs`. The sub-caption on the same still says "Both rules also keep their old value, six pm and twelve tubs, in the summary." I raise it to P1. See N-P1-1. |
| N12 | P2: map-card narration says the hosted session is not shown | FIXED | Text v14 line 59: "We break and fix the three we can test, and we look at the hosted session's code and what it returned. The hosted comparison is Tuesday's class." |
| N13 | P3: 21-s3 caption claims "no longer fits" while the screen says True | FIXED | 22-01-break-s3 caption: "At the JSON ratio the log needs 1242 tokens against the 800 budget." The terminal shows `budget 800 - fits by the estimate: True`. No contradiction. |
| N14 | P3: "six of eight" while the table has nine rows | NOT FIXED | 60-04-fixrun-s3 still lists nine rows, including `peanut_low summarize 0.44 ask a person`, then `asked a person on 6 of 8 answers`. |
| N15 | P3: `ZBS_FACTS`, `ZBS_REC` env names | FIXED | 55-04-choice-s1..s3 now use `FACTS_FILE` and `ANSWERS_FILE`. |
| N16 | P3: "PROF ROD" badge wraps on the closing map | NOT FIXED | 76-05-map-s1 badge still wraps to "PROF / ROD". 06-00-map-s1 shows it on one line. |

### Items that were still open in the ac828f84 earlier-findings table

| # | Item | Status | Evidence on v14 |
|---|---|---|---|
| 2 | "saved" provenance on the choice code | FIXED | Same as N4. |
| 11 | caption-style "our chosen threshold" in output | PARTLY | Same as N5. |
| 13 | "recorded by the book, not run here" | FIXED | Same as N2. |
| 20 | map rows are fragments | NOT FIXED (acceptable) | 06 and 76 rows such as "Paid per token, cut when full". This is fine for table rows. |
| 21 | eyebrow keyword tags | NOT FIXED (P3) | "Starting soon" (01), "Prof Rod" (03), "Opening" (04, 06, 12-16), "Part N", "Join us" (79), "See you tomorrow" (80). |
| 22 | "our choice" callout on `BAR = 0.80` | FIXED | 59-04-fix-s2 callout now reads "chosen threshold". |
| 23 | comma-splice title on the bars run | NOT FIXED (P3) | 66-04-bars-run title: "Two bars send seven of eight sentences to a person, one bar sends six". The s2 red caption has "and". |
| 24 | title states counts before the still shows them | NOT FIXED (P3) | 40-03-break-s1 title "Compaction loses four facts and retrieval loses two" shows over the summary dump. The counts first appear on 41. Same pattern on 29-02-budgets-s1 ("keeps only 3 of 9 facts" over a 9-of-9 screen) and 37-03-full-s1 ("keeps all six facts" with no fact count on screen). |
| 26 | "+pin ... same misses" | FIXED | The two cards that printed it (old 46-thu-both, 47-thu-pins) were dropped. 46-03-thu-retr-s2 prints the plain table `compaction +pin 156 6 of 6`, `retrieval +pin 101 6 of 6`. |
| 28 | callout connector strikes through code | NOT FIXED (P3) | 71-05-build-s1: the red vertical line cuts "rec\|ord" on line 6. 71-05-build-s2: the line runs from the callout down through lines 1-7 and cuts "pla\|ce", "in", "raise" and "[RULES". |
| 29 | card shows the reference result, then the next card replays it | NOT FIXED (P3) | 73-05-why-s1 already shows `four pinned`, `budget 400, now 131 tokens`, `never mango: kept`. 74-05-reference-s1 then reruns `s05-map.py` from the start. |
| 31 | outro eyebrow repeats the title | NOT FIXED (P3) | 80-05-outro-s1: eyebrow "See you tomorrow", title "See you tomorrow at the same time". |
| 32 | same table header repeated in one scrollback | NOT FIXED (P3) | `policy tokens facts present` appears twice on 43-03-rerun-s3, 45-03-thu-run-s1/s2. `fact decision prob code did` appears three times on 58-04-break-s1 and 60-04-fixrun-s1/s2. |

The other earlier items (1, 3-10, 12, 14-19, 25, 27, 30) stay fixed. Spot checks: 55-s1 `"data/s04-facts-in.json"`; 51-52 `from typesafe_sdk import Choice, TypeSafeClient` and `r = c.system_one(state=msg, questions=WRITE)`; 12 `from openai import OpenAI` with `default_headers={"OpenAI-Beta": "agents=v1"}`; 07 "capital of France: Paris 1.00"; 10 and 11 in phase; 58 `peanut_low` with no label; 60-s3 "asked a person on 6 of 8 answers"; 73 "four pinned"; 76 "Skill shown; failure test still open"; mango rule always "Frostline"; 59 window `decide.py`; 79 URL printed once.

### The zbs claim list, checked one by one

| zbs says applied | Verdict | Where |
|---|---|---|
| clipped row | FIXED | 53, 54 (N1) |
| book citation line | FIXED | 22-s1..s3, 24-s1 (N2) |
| `live=True` gone | FIXED | 12 (N3). `lab.DemoPolicy` remains. |
| neutral wording | PARTLY | 55-s3 and 59-s2 fixed. 60-s2/s3 still print `bar = 0.80 (chosen threshold)`. |
| real arguments | PARTLY | 13 shows model, environment and stream, but with three empty lines and an unclosed dict (N-P1-2). |
| follow-up / fact read-back | FIXED | 17 (N7) |
| card 52 title | FIXED | 51 (N8) |
| line-boundary request | FIXED | 53 `head -8` (N10) |
| card 73 values | **NOT FIXED** | 73-s2 (N11, now N-P1-1) |
| card 06 narration | FIXED | text v14 line 59 (N12) |
| SDK claim reduced to what the receipts prove | FIXED | Text v14 line 110 now says "This is the code that made the call, and the saved receipt holds the request and the answer." The v11 line ("It is the real client call from the provider's SDK. We read it here and we do not run it today.") is gone. This is narration only. Nothing on screen claims SDK provenance. |

### Card 13: do the long prompt strings meet the "real code shown" rule?

**No, not as rendered.** zbs says the two long strings are "named, not shown". On screen they are neither named nor shown. 13-00-ex-hosted-code2-s1 reads, line by line:

```
1  with client.beta.agents.sessions.create(
2  [hidden under the callout]
3      agent={
4          "model": policy.model,
5
6      environment={"type": "openai_hosted"},
7
8      stream=True,
9
10 ) as events:
11     return consume(events, memory.checkpoint)
```

Lines 5, 7 and 9 are empty and still marked as part of the call. The `agent={` dict is never closed. A student who copies this gets a syntax error, and it looks like code that was edited after the run. The narration (text v14 line 120) says "The instructions and the prompt are plain text, too long to show on this card", but the screen gives no sign of that. A fix that fits 68 columns: bind the strings to names in the program and show them by name, for example `"instructions": INSTRUCTIONS,` and `input=FIRST_TURN,`, then close the dict with `},`. Either show the binding lines on the card, or put the first 60 characters of each string in a comment. Line 2 is hidden under the callout box, so I cannot tell whether code sits there.

### The dropped Thursday cards and the caveat

The old sheet had 46-03-thu-both (s1-s3) and 47-03-thu-pins (s1-s2). v14 drops both. The caveat that lived on old 47 ("both days have the same words from Lucy, so this doesn't tell us what happens on a day she words things differently") now sits in the narration of 46-03-thu-retr s2 (text v14, card 46, say line): "Again that only says the facts are present, not that a model would use them. Both days use the same words from Lucy, so this does not tell us what happens on a day she words things differently." It is spoken, not printed. The next card on screen, 47-03-thu-decide-s1, shows only the question "What does it tell us that nothing changed between the two days?". Its notes ask "What doesn't it tell us? Think about what we kept the same". The caveat is kept, as zbs says, but only in the spoken track.

## New findings on v14

### P1 (blocks airing)

| ID | Card | What I see |
|---|---|---|
| N-P1-1 | 73-05-why-s2.png | The terminal prints `old value also present: closes 7 pm, 15 tubs`. The old values are 6 pm and 12 tubs, as the same screen's caption says ("six pm and twelve tubs") and as 72-s2 shows (`closes 7 pm: kept, 6 pm too`, `15 tubs: kept, 12 tubs too`). The program output is false on screen. zbs reported this fixed. It is not. |
| N-P1-2 | 13-00-ex-hosted-code2-s1.png | The hosted `sessions.create` call is shown with three empty lines (5, 7, 9) and an unclosed `agent={` dict. It is not valid Python, and the first turn's instructions and input are neither shown nor named. That fails the "real hosted OpenAI Agents API code" rule. See the card 13 section above for a fix that fits 68 columns. |

### P2 (should fix)

| ID | Card | What I see |
|---|---|---|
| N-P2-1 | 54-04-jev-response-s1.png | The window shows about three empty rows at the top. It then starts mid-JSON at `"keep_in_context": 0.1, "store_in_sqlite": 0.85, ...` and ends with `usage` and `lucy $`. There is no command line, and the chosen place is not visible. The caption says "The response names the chosen place and a probability for each place." The screen shows only the probabilities. Show the top of the response, or tail from the answer key. |
| N-P2-2 | 33-02-overflow-s2.png | `ContextOverflowError: system and pinned records alone exceed the budget` and then `system and pinned alone: 79 tokens`. No budget is printed for this case. The scrollback just above shows `budget 400, rule pinned`, so 79 tokens looks like it fits. The caption says "That is more than the budget allows." Print the budget used, for example `budget 60`. |
| N-P2-3 | 60-04-fixrun-s2.png, s3 | `bar = 0.80 (chosen threshold)` is a caption printed as terminal output (left over from N5). Print `bar = 0.80` and let Rod say the rest. |
| N-P2-4 | 12-00-ex-hosted-code1-s1.png | `policy = lab.DemoPolicy(` with `model=MODEL, limit_cents=CAP_CENTS`. "Demo" reads as a staging label in the hosted code. `key`, `MODEL` and `CAP_CENTS` are never shown being set. |

### P3 (nits)

| ID | Card | What I see |
|---|---|---|
| N-P3-1 | 05-00-run-s4.png | The window shows about 13 rows and leaves about 4 rows empty at the top. `lucy $ python sections/s00-hook.py` and the `parametric` row have scrolled off, even though there is room. Row 6 also wraps ("someone else's / machine") on s3 and s4. The same fixed-row behaviour hides the key line on 54 (N-P2-1). |
| N-P3-2 | 14-00-ex-hosted-code3-s1, 15-00-ex-hosted-code3b-s1 | The `events.create(` call opens on 14 and its `events=[...]` argument continues on 15. Neither card shows the closing `)`. 15's `events=[` starts at column 0, while 14's arguments are indented. |
| N-P3-3 | 17-00-ex-hosted-s1 | `asked: Remember vanilla stock is 12 tubs. W...` and `follow-up asked: What is the vanilla stock?...` are cut with "...". This is fine, but the full prompt is never visible anywhere. |
| N-P3-4 | 20-01-layers-s1 | The title says "three layers" and the red caption says "three fields". Pick one word. |
| N-P3-5 | 29-02-budgets vs 37-03-full | Part 2 counts "9 facts" and Part 3 counts "six facts" on the same day and the same 2386 tokens. The change of fact set is never stated on screen. |
| N-P3-6 | 43-03-rerun-s1 | Sub-caption "That is the printed price of keeping them." reads oddly. |
| N-P3-7 | 45-03-thu-run-s2 | The sub-caption "Compaction keeps two, as on the first day." shows before the compaction row appears (it appears on s3). |
| N-P3-8 | 63-04-flips title | "only one or two sentences change sides", but the last step on s3 prints `0.90 to 0.95: none`. |
| N-P3-9 | 69-05-part-s1 | The subtitle breaks "400-" / "token budget" across two lines. |
| N-P3-10 | 52-04-jev-call-s1 | `http_client=httpx2.Client(transport=Tap())` is a capture transport inside the class code. Students will ask what `Tap` and `httpx2` are. |
| N-P3-11 | many | The red caption repeats the title word for word on 08, 11, 17 and 43-s2, and almost word for word on 66-s2. It nearly repeats on the left column of 12-16 and 51-52. |
| N-P3-12 | 21-01-report-s3 onward | `(4-char estimate)` under the largest-message line is a small caption in the output. Acceptable. |

## Rule verdicts (short)

| # | Rule | Verdict |
|---|---|---|
| 1 | Terminal fidelity | PASS with defects: `bar = 0.80 (chosen threshold)` on 60-s2/s3; the response on 54 starts mid-output with no command. |
| 2 | No provenance labels | PASS with P2: "recorded", "not run here", `live=True`, "saved answers" and `ZBS_*` are all gone. `lab.DemoPolicy` and `(chosen threshold)` remain. |
| 3 | Full-sentence action titles | PASS with P3: every title and red caption is a sentence. Eyebrow tags, the 66 comma splice and the repeated captions remain. |
| 4 | Key messages large, outside the terminal | PASS. |
| 5 | Real Jev and real hosted OpenAI Agents code and calls, with outputs | **FAIL (P1)** on 13 (broken call excerpt). Jev passes: 51, 52, 53, 54, 56. Hosted otherwise passes: 12, 14, 15, 16, 17. I still cannot confirm from stills that `client.beta.agents.sessions.*` matches the SDK that ran. That stays UNVERIFIED. |
| 6 | One concrete example per memory type, hosted included | PASS: 07 weights, 08 context, 09 records, 10 episodic, 11 procedural, 17 hosted (now with the fact and the read-back). |
| 7 | Layout: no overflow, clipping, overlap | PASS with P3: no clipping on 123 images (53 and 54 checked at full size). Connector strike-through on 71-s1/s2. Badge wrap on 76. |
| content | Screen says something false | **FAIL (P1)** on 73-s2. |

## Verdict

**NOT READY for the operator's look.** P1s to fix first:
1. 73-05-why-s2: `old value also present: closes 7 pm, 15 tubs` is false. It must read 6 pm and 12 tubs. zbs reported this fixed.
2. 13-00-ex-hosted-code2-s1: the hosted `sessions.create` excerpt has three empty lines and an unclosed `agent={`. Name the instructions and the first-turn input in short lines (68 columns or less) and close the dict.

Fix these P2s in the same pass: N-P2-1 (show the chosen place and the command on 54), N-P2-2 (print the budget on 33-s2), N-P2-3 (drop "(chosen threshold)" from the 60 output), N-P2-4 (`lab.DemoPolicy`). The three P1s of the ac828f84 read (clipped row, "recorded by the book", `live=True`) are fixed.
