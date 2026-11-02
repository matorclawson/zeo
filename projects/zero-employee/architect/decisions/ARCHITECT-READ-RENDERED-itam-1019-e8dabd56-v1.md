**Created:** 2026-10-19 · **Status:** FINDING · Architect visual read (helper), Mon 19 sheet e8dabd56

# Visual read: ITAM Mon 19 Oct 2026, "Where an agent should keep a fact so it is not lost" (sheet v17)

- Sheet: https://mac-mini.tail29b7b0.ts.net:4397/review/class-1019-where-a-fact-lives-e8dabd56/index.html. The page states episode sha256 e8dabd56d1b8efba85af47cfb16fa35dcd3d8910bf464d9fbc79431416a0b0cc and 79 cards. That hash matches deck/episode.json in the class build.
- Text checked: /Volumes/ZeoWork/tmp/claude-zbs/writing-input-1019-v17.txt. Its sha256 is 6a23a0791f1196c4c55ae2accad3424ab42043137b5fe3827f7a5cb9cdf06717, which matches the manifest.
- Local copy: /Volumes/ZeoWork/tmp/claude-zbs/visual-mon-e8dabd56/ (index.html, RELEASE-MANIFEST.md, 123 PNGs, all 1600x900). index.html sha256 bdc0814047cfc202e870b8ba11e954645c87a8b70f0a7b07bd680bfcf92c3092. Manifest sha256 d74950b67a1003643d1deb1f8d194b5a7aa82a0d269b7791e6f95583e77ae09f.
- Downloads: ok=123, fail=0.
- Crops: /Volumes/ZeoWork/tmp/claude-zbs/visual-mon-e8dabd56-crops/ (13-code.png, 14-code.png, 53-term.png).
- Pixel diff against the v16 sheet (e7e71390), matched by content: 44 images identical, 79 differ. 14b is gone, so every card after 14 is numbered one lower than in the e7e71390 read (old 52 is now 51, old 76 is now 75).
- Source cross-checks in /Volumes/ZeoWork/zbs/class-1019/build: deck/codejobs.json (the code bodies the engine draws), screen/sections/s01 to s05 (the files the terminals run), record_s04_receipts.py, live_hosted_run.py, the hosted lab file itam_1020_hosted_lab.py (sha256 e9c188de...), and recorded/receipts/04-peanut request and response.
- **Images viewed: 123 of 123.** I opened every PNG with the Read tool, in sheet order. I zoomed cards 13, 14 and 53, and read cards 12, 50, 51, 54, 70 and 72 against their source line by line.
- Method: adversarial. I assumed each rule failed until an image proved otherwise. Stills only. I did not check motion or timing. I sent no message and edited nothing.
- Not counted as new: soft-wrap continuation rows carry their own line numbers (13, 14 and other wrapped rows). This is the known post-class P2 that the Architect accepted.

## Status of the e7e71390 findings

### The P1

| ID | Finding | Status | Evidence on e8dabd56 |
|---|---|---|---|
| M-P1-1 | 14/15: the follow-up call had an inserted empty line and was never closed | **FIXED** | 14-00-ex-hosted-code3-s1/s2 (window `itam_1020_hosted_lab.py`) shows 11 rows: `with client.beta.agents.sessions.events.stream(session_id) as` / `events:` / `client.beta.agents.sessions.events.create(` / `session_id, idempotency_key=submission_id,` / `events=[{"type": "agent.session.input.message", "input": [` / `{"role": "user", "content": [{"type": "input_text",` / `"text": message}]}` / `]}],` / `)` / `return consume(events, memory.checkpoint, session_id,` / `previous_turn)`. This is lines 100 to 107 of the lab file. No row is empty, and the call closes on row 9. 14b is gone, and 15 is now the delete card. |

### The P2s

| ID | Finding | Status | Evidence |
|---|---|---|---|
| M-P2-1 | Wrapped rows numbered as code lines; window label `hosted_session.py` | Numbering: KNOWN (accepted, not counted). Label: **PARTLY** | 12 says `live_hosted_run.py`, 13 and 14 say `itam_1020_hosted_lab.py`, and 50 and 51 say `record_s04_receipts.py`. These are real files. Ten other windows still carry names that do not exist anywhere in the class folder: `layers.py` (19), `pessimistic.py` (22), `clear.py` (27), `pin.py` (30), `retrieval.py` (37), `pinned.py` (41), `write_policy.py` (54), `decide.py` (58), `two_bars.py` (64) and `placement.py` (70). Their code is real and comes from screen/sections/s01 to s05. See U-M-P3-1. |
| M-P2-2 | 53/54: no command; confidence 0.8 next to 0.85 | **PARTLY** | 52 now types `lucy $ cd data/receipts` and `lucy $ python -m json.tool *peanut.req* \| head -7`, then shows exactly 7 lines. 53 types `python -m json.tool *peanut.resp* \| head -10` and shows 10 lines. The command problem is fixed. The 0.8 / 0.85 issue is still open: 53 shows `"confidence": 0.8` and `"store_in_sqlite": 0.85`, and the sub-line says "The peanut sentence is stored in the database at 0.85." Both values match the 04-peanut response. Now a P3 (U-M-P3-3). |
| M-P2-3 | Manifest said the Thursday caveat was "on the last Thursday card"; "Architect recommends" | **FIXED** | The manifest now says the caveat is spoken, not on screen, and the word "recommend" appears nowhere in it. A small imprecision remains (U-M-P3-11): the caveat is the say line of 45-03-thu-retr s2 (text line 462), not the notes, and 46 (thu-decide) is the last Thursday card. |
| N-P2-4 | 12 `lab.DemoPolicy` | Kept on purpose | It is still the real class name. `key`, `MODEL` and `CAP_CENTS` are still never shown being set. |

### The P3s and the older open items (old card numbers in brackets)

| ID | Item | Status | Evidence |
|---|---|---|---|
| M-P3-1 | 06 "Parametric" vs 76 "Weights" | FIXED | 06 and 75 both say "Parametric". Across days it is still split: Tuesday 06 and 75 say "Weights" (U-M-P3-6). |
| M-P3-2 | Ligatures (`!=` as ≠, `>=` as ≥, `==` as one sign) | NOT FIXED | 15, 27, 58-s2/s3, 70. |
| M-P3-3 | After a code-fix card the output continues the old scrollback with no new command | NOT FIXED | 23, 31 and 42 continue without a new prompt. |
| M-P3-4 | 08 `3 Jev calls, 3 receipts saved` | NOT FIXED | Unchanged. |
| M-P3-5 | 32 (33) error message wraps | NOT FIXED | `system and pinned records alone exceed` / `the budget`. |
| N-P3-1 | 05-s4 hides the command | NOT FIXED | About three empty rows at the top. The command and the `parametric` row have scrolled off. |
| N-P3-3 | 16 (17) prompt cut with "..." | Acceptable | Unchanged. The full prompt is on 13. |
| N-P3-4 | "layers" vs "fields" on 19 (20) | FIXED | "Each layer is counted on its own." |
| N-P3-5 | Part 2 counts 9 facts, Part 3 counts 6 | NOT FIXED | 28 "3 of 9 facts"; 36, 40 and 42 "6 of 6". |
| N-P3-7 | 44-s2 (45) sub-line before its row | NOT FIXED | "Compaction keeps two, as on the first day." The compaction row first prints on s3. |
| N-P3-10 | `Tap()` and `httpx2` unexplained | NOT FIXED | 51. |
| N-P3-11 | Red line repeats the title | NOT FIXED | Word for word on 08, 11, 16 and 65-s2. Title, step and callout repeat on 15. The red and grey lines say the same thing on 42-s1. |
| N-P3-12 | `(4-char estimate)` | Acceptable | Unchanged. |
| N14 | "6 of 8" under a nine-row table | NOT FIXED | 59-s3 lists nine rows (with `peanut_low`) and prints `asked a person on 6 of 8 answers`. |
| N16 | "PROF / ROD" badge wraps | NOT FIXED | 75. |
| #20 | Map rows are fragments | Acceptable | 75. |
| #21 | Eyebrow keyword tags | NOT FIXED | "Starting soon", "Prof Rod", "Opening", "Join us", "See you tomorrow". |
| #23 | Comma splice | NOT FIXED | 65 title: "Two bars send seven of eight sentences to a person, one bar sends six". |
| #24 | Titles state counts before the still shows them | NOT FIXED | 28-s1 ("only 3 of 9" over 9 of 9), 36-s1 ("all six facts at 2386" over 144 tokens), 39 ("loses four ... two"; the counts print on 40). |
| #28 | Callout connector strikes through code | NOT FIXED | 70-s1 cuts "rec\|ord"; 70-s2 runs down through rows 1 to 7. |
| #29 | The reference result shows before its card | NOT FIXED | 72-s1 already shows `four pinned`, `budget 400, now 131 tokens` and `inspector: LOST`, because the script prints 5.M before 5.N. 73 then presents it. |
| #31 | Outro eyebrow repeats the title | NOT FIXED | 79. |
| #32 | Same table header twice in one scrollback | NOT FIXED | 42-s3, 57 and 59. |

Spot checks that stay correct: 16 is one hosted session (25.9, 1.2, 9.1, 2.3 and 2.6 s; `{"stock":12}`; `deleted through the API: True`; `physical cleanup verified: False`). 20 to 23 add up (16 + 63 = 79; 2449 to 5519). 21's c/t and percentages agree with est and act. 28 shows six LOST rows, so 3 of 9 is right. 55 has eight rows, and only peanut (0.85) and joke (1.00) are above 0.80. 61's sweep (1, 3, 5, 6, 7, 7 of 8) agrees with the eight probabilities. 62's flips are correct. 65's 7 of 8 (one bar: 6) is correct. 71 to 73 values are consistent.

## Required demos

| Demo | Verdict | Where |
|---|---|---|
| Real Jev code and call, with output | **FAIL on 51 only** | 50 the import and the typed `WRITE` question. 51 the call loop (defect, see U-M-P1-1). 52 the real request and 53 the real response, each with its typed command. 54 to 59 the policy code and runs on the eight answers. |
| Real hosted OpenAI Agents API code and call, with output | PASS | 12 client and policy. 13 `sessions.create`, complete. 14 the follow-up, complete and closed. 15 delete. 16 the session's steps, file, follow-up answer and delete result. |
| One example of every memory type | PASS | 07 weights, 08 context, 09 records, 10 episodic, 11 procedural, 12 to 16 hosted. |

## New findings on e8dabd56

### P1 (blocks airing)

| ID | Card | What I see |
|---|---|---|
| U-M-P1-1 | 51-04-jev-call-s1 | The Jev call loop shows the defect class the operator rejected on 13 and 14: a real line is dropped and two empty rows are inserted. In record_s04_receipts.py, lines 30 to 35 are `for ...:` / `cap.clear()` / `with TypeSafeClient(...) as c:` / `r = c.system_one(...)` / `(q, a), = r.answers.items()` / `out[fid] = dict(a.probabilities)`. The card shows `for ...:`, then an **empty row 2 where `cap.clear()` should be** (the callout sits over it), then the `with` block on rows 3 to 8, then an **empty row 9 between lines 33 and 34, which are adjacent in the file**, then `((q, a),) = r.answers.items()` and `out[fid] = ...`. The cause is in codejobs.json: three slices ([30], [32-33], [34-35]) joined with `"\n\n"`. The code is still valid Python, but the loop body as shown is not the file's loop body. Fix: one contiguous slice of lines 30 to 35. Tuesday 59-05-call2 already shows the same loop from record_t05_receipts.py correctly, with `cap.clear()` and no empty row. |
| U-M-P1-2 | 70-05-build-s1/s2 | `def build(place):` is shown without its last line. The card shows lines 182 to 196 of screen/sections/s05-map.py (15 rows). Line 197, `return Layers(SYSTEM, pinned, head + lucy_day())`, is missing. It is the only line that uses `pinned` and `head`. The 16th row was free. As shown, the function builds two lists and returns nothing, while the title says "The checker builds Lucy's day for your placement". This is incomplete code. I rate it P1 under the operator's complete-code rule. It is valid Python, so the Architect may rate it P2. Fix: add line 197. |

### P2 (should fix)

| ID | Card | What I see |
|---|---|---|
| U-M-P2-1 | 12-00-ex-hosted-code1-s1 | This card has the same slice-join problem as 51, though milder. codejobs.json joins three slices with `"\n\n"`. live_hosted_run.py lines 31 and 32 (`from openai import OpenAI`, `client = OpenAI(...)`) are adjacent in the file, but the card puts an empty row 2 between them. Line 46 (`policy = lab.DemoPolicy(...)`) sits inside a `try:` block in the file and is shown at column 0. The two trailing comments are dropped (`# noqa: E402`, and `# unverified_spend_control stays False`, which explains the spend cap). The card has looked like this since before e7e71390, so it is not a regression of this round. The code shown is valid and every statement is real. |

### P3 (nits)

| ID | Card | What I see |
|---|---|---|
| U-M-P3-1 | 19, 22, 27, 30, 37, 41, 54, 58, 64, 70 | Window names that are not real files: `layers.py`, `pessimistic.py`, `clear.py`, `pin.py`, `retrieval.py`, `pinned.py`, `write_policy.py`, `decide.py`, `two_bars.py`, `placement.py`. The code in each is real and contiguous (screen/sections/s01 to s05). The terminal cards run `sections/s0X-....py`, so a student who looks for `pin.py` finds nothing. |
| U-M-P3-2 | 50-04-jev-question | Row 2 is empty. It stands for lines 7 to 11 of record_s04_receipts.py, which are skipped (row 1 is line 6, rows 3 to 8 are line 12). The gap is not marked. Tuesday 58 does the same. |
| U-M-P3-3 | 52, 53 | The confidence 0.8 next to `store_in_sqlite` 0.85 remains (from M-P2-2). On 53, `\| head` and `-10` split across two rows. `head -10` shows only 2 of the 4 probabilities. On 52, the wrapped JSON rows (`peanuts.",`, `her shop's agent...`) start at column 0. |
| U-M-P3-4 | 54-04-choice-s3 | The diff strikes lines 11 to 16 (`FIN`, `SPEC`, `WRITE`, `print`) as removed, but they stay in the file. Lines 27 to 34 are added below them. |
| U-M-P3-5 | 13 | `**optional` is shown, but where it is built is not (lab file lines 83 and 84). Tuesday has the same issue (T-P3-4). |
| U-M-P3-6 | 06, 75 vs Tuesday 06, 75 | Store 01 is "Parametric" on Monday and "Weights" on Tuesday. |
| U-M-P3-7 | 75 | "We cannot inspect them, only ask the model". Nothing on the card says what "them" is, because the word "weights" is gone from this row. |
| U-M-P3-8 | 79-05-outro | A single small red period sits under the title, with nothing else. It is the same mark as Tuesday 03 (T-P3-10). |
| U-M-P3-9 | 01 | "Starting soon" in mixed case. Tuesday 01 says "STARTING SOON". |
| U-M-P3-10 | 12 | `key`, `MODEL` and `CAP_CENTS` are never shown being set (carried from N-P2-4). |
| U-M-P3-11 | RELEASE-MANIFEST.md | (a) "Card 54 (04-jev-request / 04-jev-response)": on this sheet those are cards 52 and 53. (b) The Thursday caveat is "SPOKEN on the last Thursday card (in its notes)". It is the say line of 45-s2, and 46 is the last Thursday card. (c) Line 74 says v17 is "not FINAL until the read-aloud delta passes", but line 9 says the v17 delta PASSED (ans_23a41d47a4c53ce0). |

## Manifest check (RELEASE-MANIFEST.md, same folder)

| Required item | Present | Note |
|---|---|---|
| CANDIDATE wording | Yes | Line 4 says "CANDIDATE (the text passed both reads; the Architect re-read of the changed cards and the operator approval are pending)". Line 74 marks v17 as CANDIDATE, "not FINAL". Nothing calls it FINAL. |
| Final text and episode sha | Yes | v17 6a23a079... matches the local file. Episode e8dabd56... matches the sheet and deck/episode.json. |
| Sheet link | Yes | Correct URL. |
| Gates | Yes | Layout PASS (246 states, 0 findings, self-attested). Writing PASS v17. Guard dry-run ALLOW. dt-proofreader v17 delta PASS. |
| Recorded receipts | Yes | Spot-checked in the class build: 04-peanut.response 54fa3273, s04-jev-write-policy 8ccede55 and hosted-run-2 receipt 1fd89120 (found at recorded/hosted-run-2.receipt.json) all match their prefixes. |
| Empty approval field | Yes | `words:`, `time (UTC):` and `recorded by:` are all blank. |
| Accurate change list | Yes, with small errors | Card 14 (lines 100 to 107, no empty line, 14b gone), card 19 caption, map row 'Parametric', the card 52/53 commands, and the three real window names: all of these are true on screen. The errors are listed in U-M-P3-11. The ten remaining invented window names are not claimed as real, so that claim is narrow but not false. |
| Thursday caveat described as spoken | Yes | "it is SPOKEN on the last Thursday card ... it is not on any card's screen text." That is true. The card reference is slightly off (U-M-P3-11b). |
| No "Architect recommends" | Yes | Neither "recommend" nor any approval claim appears. The sheet header says "Approval binds this hash; any edit makes a new one." |
| No approval claim or Plan B | Yes | None found in the manifest or on the sheet. |

## Verdict

**NOT READY for the operator's look.** P1s to fix first:
1. U-M-P1-1, card 51: the Jev call loop drops `cap.clear()` and shows two empty rows that are not in the file. Show lines 30 to 35 as one slice, as Tuesday 59 does.
2. U-M-P1-2, card 70: `build()` is shown without its `return Layers(SYSTEM, pinned, head + lucy_day())` (line 197).

The e7e71390 P1 is fixed: card 14 shows the whole follow-up call, closed, with no inserted line. Both fixes above are code-slice changes in codejobs.json and need no new recording. In the same pass, fix card 12's slice join (U-M-P2-1) and the manifest's small errors (U-M-P3-11).
