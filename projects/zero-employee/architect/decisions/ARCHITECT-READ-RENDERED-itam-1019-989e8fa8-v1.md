**Created:** 2026-10-18 · **Status:** FINDING · Architect visual read (helper), Mon 19 sheet 989e8fa8

# Visual read: ITAM Mon 19 Oct 2026, "Where an agent should keep a fact so it is not lost"

- Sheet: https://mac-mini.tail29b7b0.ts.net:4397/review/class-1019-where-a-fact-lives-989e8fa8/index.html (sheet states sha256 989e8fa82255f2d956c6191add5f0e40450959965df0b146e1714d1fcf8f6b40, 73 cards)
- Local copy: /Volumes/ZeoWork/tmp/claude-zbs/visual-mon-989e8fa8/ (index.html plus 122 PNGs, all 1600x900, curl ok=122 fail=0)
- Text source cross-checked: /Volumes/ZeoWork/tmp/claude-zbs/writing-input-1019-v8.txt
- **Cards viewed: 122 of 122.** I opened every PNG in sheet order, from 01-00-standby-s1.png to 73-05-outro-s1.png. All of them loaded.
- Method: adversarial. I assumed each rule failed until an image showed otherwise. This report only covers what the stills show. Motion and playback timing were not observed.

## Rule verdicts

| # | Rule | Verdict | Evidence (card files) |
|---|------|---------|-----------------------|
| 1 | Terminal fidelity | **FAIL (P2)** | The shell window itself is plain: traffic lights, black body, a `lucy $` prompt, monospace text about 24 px at 1600 wide, readable at classroom size. But every terminal card (05, 07-12, 16, 17, 19, 24, 25, 27, 28, 32, 35, 36, 38, 40-43, 49-51, 53, 55, 56, 59, 65-67) sits inside a dark outer frame with a red left bar. That frame carries the big white title right above the traffic lights, so the title reads as the terminal's header. The scripts also print caption-style lines into the shell: "fact-present check, NOT a model's accuracy" (32, 35, 36, 38, 40-42), "tokens: chars/4 estimate, not a tokenizer" (32, 35), "two days are two runs, not a benchmark" (40-43), "our construction, NOT a Jev answer" (51, 53, 55), "our reference choice, not a Jev measure" (59), "REFERENCE (ours)" (66, 67), "no new Jev calls; every bar is ours" (55, 56, 59). These are captions disguised as output. |
| 2 | No provenance labels | **FAIL (P1)** | 48-04-choice-s1.png and -s2.png, code line 1: `"recorded/s04-facts-in.json"`. 48-04-choice-s3.png: `"recorded/s04-jev-write-policy.json"`, `raise FileNotFoundError("recording missing: run cell 0.2")`, `# the recorded run`. These are provenance labels, large and on screen. Smaller cases: "recorded by the book, not run here:" (17-01-break-s1..s3, 19-01-rerun-s1..s2). The book-citation exception covers "recorded by the book", but "not run here" is a provenance phrase. "asked a person on 6 of 8 real answers" (53-s3, 55, 56, 59-s1). The title "An unsure peanut answer, built by us, ..." (51-s1, 51-s2). The word "replay" appears only in the sheet's card-type tags (index.html), not on any rendered card. |
| 3 | Titles as one full takeaway sentence | **PASS with defects (P2/P3)** | Main titles are full sentences throughout (for example 06, 16, 24, 25, 27, 38, 49, 53, 69). Defects: 31-03-part-s1 subtitle "One fixed day, six questions, three policies. We count..." and 62-05-part-s1 "Five of Lucy's rules, four places to keep them, one 400-token budget." are fragments. 46-04-part-s1 subtitle has two sentences. Eyebrow tags are keyword labels: "Starting soon" (01), "Prof Rod" (03), "Opening", "Part 1..5" (04, 06, 14, ...), "Join us" (72), "See you tomorrow" (73). Map rows on 06 and 69 are fragments ("Paid per token, cut when full", "Open: not run today"). The callout "our choice" on 52-04-fix-s2 is the operator's own cited bad example, though here it is a lowercase code-line pointer, which the rule allows. |
| 4 | Key messages large and outside the terminal | **PASS with caveat (P2)** | Code cards put the message in large serif type in the left column (15, 18, 23, 26, 33, 37, 48, 52, 58, 64). Takeaways and questions use large lower-thirds (04, 14, 20, 22, 29, 30, 34, 39, 44, 45, 47, 54, 57, 60, 61, 63, 68, 70, 71). On terminal cards the message sits outside the black shell, but inside the same dark frame (see rule 1). It is not on the page background. |
| 5 | Jev and the OpenAI Agents API visible as real code and calls | **FAIL (P1)** | **The OpenAI Agents API and the Responses API do not appear on any of the 122 cards.** No `Agent(`, `Runner.run`, `client.responses.create` or any hosted-session call is on screen. 12-00-ex-hosted-s1, whose narration says "today we only show the call", shows only `lucy $ python ex5_ho` half typed. The ex5 output never appears on any still. **Jev:** no Jev request is shown as code. 48-04-choice-s1..s3 is titled "We ask Jev..." but the code only does `json.load` on a local JSON file and prints criteria. There is no request, prompt text or API call. Jev answers do appear as output: 08-00-ex-context-s1 ("capital of France: Paris 1.00", "Lucy's closing time: 6 pm 0.37 / 7 pm 1.00", "3 Jev calls, 3 receipts saved"), plus 49-04-replay-s1 and 50-04-v1run-s1 (labels with probabilities per sentence). |
| 6 | A concrete example for each memory type | **FAIL (P1)** | Parametric and context: 08 (Paris 1.00; closing time 6 pm 0.37 without the note, 7 pm 1.00 with it). Records: 10 (choc_approval, closing_time, peanut_allergy rows, update by key). Episodic: 11 (inspector question finds the Wed summary). Procedural: 12 (close_shop.md loaded, three steps). **Hosted: no example on any card.** 12-00-ex-hosted-s1 stops at a half-typed command. |
| 7 | Layout | **PASS with minor defects (P3)** | No clipped, overflowing or cut-off text on any card. Defects: on 64-05-build-s2 the callout's red connector line runs vertically through code characters on lines 1-6. 73-05-outro-s1 has a stray red dot under the title, which looks like an empty subtitle. 72-05-community-s1 prints the URL twice ("profrod.ai/community · profrod.ai/community"). Long lines wrap like a real terminal (05-s3/s4 "machine", 28 "the budget", 35-36 "Frostline." and "12.", 66-s1/s2 "dropped it"). That is acceptable but noisy. |

## Findings

| Card | Rule | What I see | Severity |
|------|------|------------|----------|
| 48-04-choice-s1.png, -s2.png | 2 | Code line 1 reads `FIN = os.environ.get("ZBS_FACTS", "recorded/s04-facts-in.json")`. "recorded" is on screen. | P1 |
| 48-04-choice-s3.png | 2 | The diff adds `"recorded/s04-jev-write-policy.json"`, `raise FileNotFoundError("recording missing: run cell 0.2")` and `# the recorded run`. That is three provenance labels in large type. | P1 |
| 48-04-choice-s1..s3 | 5 | The title says "We ask Jev one question per sentence", but no Jev call is in the code, only a JSON file load and a print. The rule asks for a real Jev request on screen. | P1 |
| 12-00-ex-hosted-s1.png | 5, 6 | Its only still shows the ex4 output and `python ex5_ho` half typed. No hosted call and no hosted result appear. The narration promises "we only show the call and what a hosted session returned". | P1 |
| All 122 cards | 5 | The OpenAI Agents API and the Responses API are absent everywhere. | P1 |
| 07-00-ex-weights-s1.png | 6, 3 | The title claims "The model's weights know Paris, but not when Lucy closes", but the only still is an empty terminal with `python ex1_w` half typed. The proof appears only on 08. | P2 |
| 09-00-ex-records-s1, 10-00-ex-episodic-s1, 11-00-ex-procedural-s1 | 3, 6 | Each single-still card shows the previous example's output and the next command half typed. So each card's own title (records, episodic, procedural) is proved only on the following card's still. Either the capture frame or the cards are one step out of phase. This needs a check in motion. | P2 |
| 05, 07-12, 16, 17, 19, 24, 25, 27, 28, 32, 35, 36, 38, 40-43, 49-51, 53, 55, 56, 59, 65-67 (terminal cards) | 1, 4 | The large title sits inside the dark frame that wraps the shell, directly above the traffic lights, so it reads as a terminal header. The key message should be outside the terminal on the page. | P2 |
| 32, 35, 36, 38, 40-43 (s03 policies output) | 1 | Caption-like disclaimers printed as shell output: "fact-present check, NOT a model's accuracy", "tokens: chars/4 estimate, not a tokenizer", "two days are two runs, not a benchmark". | P2 |
| 51-04-break-s1/s2, 53-04-fixrun-s1..s3, 55-04-sweep-s1/s2 | 1, 2 | "our construction, NOT a Jev answer" printed in the terminal. The title on 51 says "built by us". The honesty disclosure belongs in Rod's voice, not as an on-screen label. | P2 |
| 59-04-bars-run-s1..s3 | 1, 2 | "our reference choice, not a Jev measure"; "no new Jev calls; every bar is ours". | P2 |
| 53-s3, 55, 56, 59-s1 | 2 | "asked a person on 6 of 8 real answers". "real" works as a provenance tag. | P3 |
| 17-01-break-s1..s3, 19-01-rerun-s1..s2 | 2 | "recorded by the book, not run here:". The book citation is allowed, but "not run here" is a provenance phrase. "source: the book, qwen2.5 tokenizer" would be enough. | P2 |
| 66-05-why-s1/s2, 67-05-reference-s1..s3 | 1 | "REFERENCE (ours): four pinned" is a label-style line in the shell. | P3 |
| 69-05-map-s1.png | content | The map says "Procedural: Open: not run today" and "Weights: Open: we cannot inspect them". But 11/12 show `ex4_procedural.py` running and loading close_shop.md, and 07/08 run the weights test. The screen contradicts itself. | P2 |
| 11-00-ex-procedural-s1, 12-00-ex-hosted-s1 | content | The episodic output prints "Mango rule: never order mango on Fridays", while the class story (04) and later output (24, 25) say "never mango from Frostline". The same rule has two versions on screen. | P2 |
| 31-03-part-s1.png | 3 | Subtitle: "One fixed day, six questions, three policies. We count tokens sent and facts present." The first part is a fragment, and there are two sentences. | P3 |
| 62-05-part-s1.png | 3 | Subtitle "Five of Lucy's rules, four places to keep them, one 400-token budget." is a fragment. | P3 |
| 46-04-part-s1.png | 3 | The subtitle has two sentences ("... or vanish. Something has to decide."). | P3 |
| 06-00-map-s1, 69-05-map-s1 | 3 | Row descriptions are keyword fragments. That is fine for table rows, but noted. | P3 |
| 01, 03, 04, 06, 72, 73 | 3 | Eyebrow keyword tags: "Starting soon", "Prof Rod", "Opening", "Join us", "See you tomorrow". | P3 |
| 52-04-fix-s2.png | 3 | The callout "our choice" on `BAR = 0.80` is the operator's own cited bad phrase. It is allowed as a code pointer; "we chose this" would be clearer. | P3 |
| 59-04-bars-run-s1..s3 | 3 | Title "Two bars send seven of eight sentences to a person, one bar sends six" is a comma splice. | P3 |
| 35-03-break-s1/s2 | 3 | The title states "Compaction loses four facts and retrieval loses two", but neither still shows those counts. They appear only on 36-s2/s3. | P3 |
| 24-02-budgets-s3, 25, 27, 28 | 7 | The output label reads "400, budget 400". It looks like a missing case name. | P3 |
| 43-03-thu-pins-s1/s2 | content | "compaction +pin ... same misses" and "retrieval +pin ... same misses", but the +pin rows have no misses (6 of 6). The wording misleads. | P3 |
| 52-04-fix-s1.png | 7 | The window title is `decide_v2.py` while the code shown is `decide_v1`. | P3 |
| 64-05-build-s2.png | 7 | The callout connector line strikes through code text on lines 1-6. | P3 |
| 66-05-why-s2 then 67-05-reference-s1 | 7 | 66 already shows the full reference result, then 67 replays s05-map.py from the start. The order reads backwards. | P3 |
| 72-05-community-s1.png | 7 | The URL is printed twice. | P3 |
| 73-05-outro-s1.png | 7 | A stray red dot under the title. The eyebrow repeats the title ("See you tomorrow"). | P3 |
| 38, 40-43 | 7 | The same table header block is printed three or more times in one scrollback. The new line on each card is buried under about 15 repeated lines. It is readable, but hard to follow at classroom distance. | P3 |

Notes on scope: the white or empty left half of the terminal cards and the white field above the lower-thirds are presumably the camera composite area. I did not judge them. The circle placeholders labelled "ROD RIVERA" on the code cards are the same. Readability of terminal and code text at 1600x900 is good on every card I opened.

## Verdict

**FAIL. This sheet is not ready for the operator's look.** Three P1 problems: provenance labels in the code on 48-s1..s3 ("recorded/", "recording missing", "# the recorded run"); no OpenAI Agents or Responses call and no real Jev request on any of the 122 cards; and no hosted-session example at all (12 stops at a half-typed `ex5_ho`).
