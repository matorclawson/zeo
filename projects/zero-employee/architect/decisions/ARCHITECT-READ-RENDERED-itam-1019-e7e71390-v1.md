**Created:** 2026-10-18 · **Status:** FINDING · Architect visual read (helper), Mon 19 sheet e7e71390

# Visual read: ITAM Mon 19 Oct 2026, "Where an agent should keep a fact so it is not lost" (sheet v16)

- Sheet: https://mac-mini.tail29b7b0.ts.net:4397/review/class-1019-where-a-fact-lives-e7e71390/index.html. The page states episode sha256 e7e71390f6b9e5b257ae44251f7c0b77d9df806100c9a242ff19c600574a1a28 and 80 cards.
- Text checked: /Volumes/ZeoWork/tmp/claude-zbs/writing-input-1019-v16.txt. Its sha256 is d8d649bba43099010ced145b370562e32fa50f358938c2bd33b1bd4ea28f2889, which matches the manifest.
- Local copy: /Volumes/ZeoWork/tmp/claude-zbs/visual-mon-e7e71390/ (index.html, RELEASE-MANIFEST.md, 123 PNGs, all 1600x900). index.html sha256 b258bb0f670f36dd38caeda7bd5c43a4bf7a942c00a9937259a3da09fdcbb413.
- Downloads: ok=123, fail=0.
- Crops: /Volumes/ZeoWork/tmp/claude-zbs/visual-mon-e7e71390-crops/ (13-code.png, 73-s2-bottom.png, 54-top.png).
- Pixel diff against the v14 sheet (98121981): 56 images identical, 67 changed, none added or removed.
- Source cross-checks: deck/codejobs.json, deck/beats/b00-hook.json and build_deck.py in /Volumes/ZeoWork/zbs/class-1019/build; the hosted lab file itam_1020_hosted_lab.py (sha256 e9c188de...) and live_hosted_run.py; the recorded hosted run 2 receipt (1fd89120...); the jevbytes cast (fe31a94c..., as in the manifest).
- **Images viewed: 123 of 123.** I opened every PNG with the Read tool, in sheet order, and zoomed card 13, the bottom of 73-s2 and the top of 54.
- Method: adversarial. I assumed each rule failed until an image proved otherwise. Stills only. I did not check motion or timing. I sent no message and edited nothing.

## Status of the 98121981 findings

### The two P1s

| ID | Finding | Status | Evidence on e7e71390 |
|---|---|---|---|
| N-P1-1 | 73-s2 printed `old value also present: closes 7 pm, 15 tubs` | **FIXED** | Zoomed 73-05-why-s2: `kept only by a digit: closes 7 pm, 15 tubs`, then `closes 7 pm: both 6 pm and 7 pm present` and `15 tubs: both 12 tubs and 15 tubs present`. The caption says "Both rules keep the old and the new value: six pm and seven pm, twelve and fifteen tubs." The terminal and the caption agree, and both agree with 72-s2 (`closes 7 pm: kept, 6 pm too`). |
| N-P1-2 | 13 hosted `sessions.create` with three empty lines and an unclosed dict | **FIXED** (one P2 left, see M-P2-1) | Zoomed 13-00-ex-hosted-code2-s1 shows 16 lines: `with client.beta.agents.sessions.create(`, `agent={`, `"model": policy.model,`, `"instructions": "Use only the supplied fictional shop` / `facts.",`, `},`, `environment={"type": "openai_hosted"},`, `input=(`, `"Remember vanilla stock is 12 tubs. Write JSON with` / `stock=12 "`, `"to /workspace/outputs/memory.json, then read it back."`, `),`, `stream=True,`, `**optional,`, `) as events:`, `return consume(events, memory.checkpoint)`. I compared it with itam_1020_hosted_lab.py lines 85-93 and with codejobs.json. Every character is kept. Both prompts are the real strings, not paraphrase. The dict is closed. No line is empty. The callout sits above line 1 and hides nothing. The only change from the file is the ruff reflow at 66 columns plus the soft wrap, which adds spaces only. |

### The P2s

| ID | Finding | Status | Evidence |
|---|---|---|---|
| N-P2-1 | 54 had no command line and no chosen place | PARTLY | 54-04-jev-response-s1 now shows `"model": "jev-1.13.0"`, `"choice": "store_in_sqlite"`, `"confidence": 0.8` and the four probabilities. The chosen place is visible. The command is still not visible. The cast has it (`lucy $ python -m json.tool *peanut.resp* \| head -12`), but the window shows about three empty rows at the top and the command row has scrolled off. See M-P2-2. |
| N-P2-2 | 33-s2 printed no budget | FIXED | 33-02-overflow-s1/s2: `budget 50, ContextOverflowError:` then `system and pinned alone: 79 tokens`. 79 is above 50, as the caption says. |
| N-P2-3 | 60 printed `bar = 0.80 (chosen threshold)` | FIXED | 60-04-fixrun-s2/s3 print `bar = 0.80`. |
| N-P2-4 | 12 `lab.DemoPolicy` | NOT FIXED (kept on purpose) | 12-00-ex-hosted-code1-s1 line 9 still reads `policy = lab.DemoPolicy(`. The manifest says it is kept. It is the real class name (itam_1020_hosted_lab.py line 22, `class DemoPolicy:`), so changing it would break the "real code" rule. "Demo" still reads as a staging label. The Architect decides. `key`, `MODEL` and `CAP_CENTS` are still never shown being set. |

### The P3s and the older open items

| ID | Item | Status | Evidence |
|---|---|---|---|
| N-P3-1 | 05-s4 hides the command with empty rows above it | NOT FIXED | 05-00-run-s4 has about four empty rows at the top, and the command and `parametric` row have scrolled off. Row 6 still wraps ("someone else's / machine"). The same behaviour hides the command on 54. |
| N-P3-2 | 14/15 never show the closing `)` of `events.create(` | NOT FIXED, **raised to P1** | See M-P1-1. |
| N-P3-3 | 17 prompts cut with "..." | NOT FIXED (acceptable) | 17-00-ex-hosted-s1 `asked: Remember vanilla stock is 12 tubs. W...`. The full prompt is now on card 13, so this is fine. |
| N-P3-4 | "three layers" vs "three fields" on 20 | PARTLY | Title and step say "layers". The sub-line still says "Each field is counted on its own." |
| N-P3-5 | Part 2 counts 9 facts, Part 3 counts 6 | NOT FIXED | 29 "3 of 9 facts"; 37/41 "6 of 6". The change of fact set is never said on screen. |
| N-P3-6 | 43-s1 "printed price" | FIXED | Sub now "Keeping the six records costs 63 tokens." |
| N-P3-7 | 45-s2 sub-caption before its row | NOT FIXED | 45-03-thu-run-s2 says "Compaction keeps two, as on the first day." The compaction row first appears on s3. |
| N-P3-8 | 63 title vs "none" | FIXED | Title "Between neighboring bars, at most two sentences change sides". s3 ends `0.90 to 0.95: none`. |
| N-P3-9 | 69 "400-" split | FIXED | 69-05-part-s1 keeps "400 tokens" on one line. |
| N-P3-10 | `Tap()` and `httpx2` unexplained on 52 | NOT FIXED | 52-04-jev-call-s1 `http_client=httpx2.Client(transport=Tap()),`. |
| N-P3-11 | Red caption repeats the title | NOT FIXED | Word for word on 08, 11, 17, 43-s2. Title, step and callout repeat on 42-s2, 51 and 16. |
| N-P3-12 | `(4-char estimate)` | Acceptable | Unchanged. |
| N14 | "6 of 8" under a nine-row table | NOT FIXED | 60-04-fixrun-s3 lists nine rows (with `peanut_low`) and prints `asked a person on 6 of 8 answers`. |
| N16 | "PROF / ROD" badge wraps on 76 | NOT FIXED | 76-05-map-s1. |
| #20 | Map rows are fragments | NOT FIXED (acceptable) | 76 rows such as "Retrieval, so it can miss". |
| #21 | Eyebrow keyword tags | NOT FIXED | "Starting soon", "Prof Rod", "Opening", "Join us", "See you tomorrow". |
| #23 | Comma splice on 66 | NOT FIXED | "Two bars send seven of eight sentences to a person, one bar sends six". |
| #24 | Titles state counts before the still shows them | NOT FIXED | 29-s1 ("only 3 of 9" over 9 of 9), 37 ("all six facts", no count on screen), 40 ("loses four ... two", counts only on 41). |
| #28 | Callout connector strikes through code on 71 | NOT FIXED | 71-s1 cuts "rec\|ord". 71-s2 runs down through lines 1 to 7. |
| #29 | 73-s1 shows the reference result before 74 runs it | NOT FIXED | 73-s1 already shows `four pinned`, `budget 400, now 131 tokens`. |
| #31 | Outro eyebrow repeats the title | NOT FIXED | 80: "See you tomorrow" / "See you tomorrow at the same time". |
| #32 | Same table header twice in one scrollback | NOT FIXED | 43-s3 (`policy tokens facts present` twice), 58 (`fact decision prob code did` twice). |

Spot checks that stay fixed: 07 `Paris 1.00` and `6 pm 0.37`; 08 `7 pm 1.00`; 17 is one hosted session (run 2 receipt and items: 25.85, 1.24, 9.05, 2.32 and 2.59 s); 21 to 24 token sums add up; 22 c/t and percentages check out against est/act; 56 eight rows; 62 sweep; 72 to 74 values; 79 URL printed once.

## Required demos

| Demo | Verdict | Where |
|---|---|---|
| Real Jev code and call, with output | PASS | 51 `from typesafe_sdk import Choice, TypeSafeClient` and the typed `WRITE` question. 52 `with TypeSafeClient(model="jev-latest", ...) as c:` and `r = c.system_one(state=msg, questions=WRITE)`. 53 the real request (`python -m json.tool *peanut.req* \| head -8`). 54 the real response. 56 all eight answers. |
| Real hosted OpenAI Agents API code and call, with output | **FAIL on 14 only** | 12 client and policy. 13 `sessions.create` (now complete). 14 and 15 follow-up (defect, see M-P1-1). 16 `sessions.delete`. 17 the session's steps, file, follow-up answer and delete result. |
| One example of every memory type | PASS | 07 weights, 08 context, 09 records, 10 episodic, 11 procedural, 12 to 17 hosted. |

## New findings on e7e71390

### P1 (blocks airing)

| ID | Card | What I see |
|---|---|---|
| M-P1-1 | 14-00-ex-hosted-code3-s1 (with 15) | The follow-up call shows the same defect class the operator rejected on 13. Line 4 is an empty line that is not in the source. It is the `"\n\n"` join that build_deck.py line 78 puts between two slices (codejobs.json body: `) as events:\n\n        client.beta...`). In itam_1020_hosted_lab.py the `events.create(` line follows the `with` line directly. Then line 7 ends at `idempotency_key=submission_id,` and the call is never closed. Card 15 continues with `events=[...],` at column 0, and no card shows the closing `)`. As shown, it is not valid Python. Fix: show the follow_up body as one contiguous slice. Tuesday card 22-02-followcode already shows exactly this code, complete and closed, from the same file. |

### P2 (should fix)

| ID | Card | What I see |
|---|---|---|
| M-P2-1 | 13 (and 14, 15) | Each soft-wrap continuation gets its own line number and its own syntax colours. Line 4 `"instructions": "Use only the supplied fictional shop` and line 5 `facts.",` read as an unterminated string followed by a new line. Line 10 `stock=12 "` shows `12` in number colour and a lone `"`. An editor soft wrap does not number the continuation. Suggest an unnumbered continuation row or a wrap mark. The window label `hosted_session.py` is not a real file name: the code comes from live_hosted_run.py (card 12) and itam_1020_hosted_lab.py (cards 13 to 16). Tuesday labels the same code `hosted_lab.py`. |
| M-P2-2 | 54-04-jev-response-s1 | No command is visible, although the manifest says "the typed command ... shown". The command is in the cast but has scrolled off while about three rows at the top stay empty. The screen also shows `"confidence": 0.8` beside `"store_in_sqlite": 0.85`, and the spoken line says "stored in the database at 0.85". Students will ask which number counts. |
| M-P2-3 | RELEASE-MANIFEST.md, "Scope items" | It says the Thursday caveat "sits on the last Thursday card". It is spoken only: in the narration of 46-03-thu-retr s2. 46-s2 and 47 do not print it. The same line says "Architect recommends accepting", which records an Architect position in a zbs-written manifest. The Architect should confirm or remove it. |

### P3 (nits)

| ID | Card | What I see |
|---|---|---|
| M-P3-1 | 06 vs 76 | Store 01 is "Parametric" on 06. On 76 the same store is "Weights". |
| M-P3-2 | 16, 28, 59-s2 | The code font's ligatures draw `!=` as `≠`, `>=` as `≥` and `==` as one wide sign. Students who copy from the screen will type the wrong characters. |
| M-P3-3 | 24, 32, 43 | After a code-fix card (23, 31, 42), the output continues the old scrollback with no new command line. |
| M-P3-4 | 08 | `3 Jev calls, 3 receipts saved` is a bookkeeping line in the output. It is acceptable, but it is the only one left. |
| M-P3-5 | 33-s1/s2 | `system and pinned records alone exceed` / `the budget` wraps across two rows. |

## Manifest check (RELEASE-MANIFEST.md, same folder)

| Required item | Present | Note |
|---|---|---|
| Final text and episode sha | Yes | v16 d8d649bb... (matches the local file) and episode e7e71390... (matches the sheet). |
| Sheet link | Yes | Correct URL. |
| Gates | Yes, one open | Layout PASS (246 states, 0 findings, self-attested). Writing PASS v16. Guard dry-run ALLOW. **The dt-proofreader delta read of v16 is PENDING.** The class quality gate needs an independent read-aloud before freeze, so "FINAL" here is gated on writing and layout only. |
| Recorded demonstration receipts | Yes | 38 files with sha prefixes. I spot-checked four in /Volumes/ZeoWork/zbs/class-1019/build: hosted-run-2 1fd89120, hosted-run-3 9dc8f4b8, s04-jev-write-policy 8ccede55 and s04-facts-in b9adafc5 all match. The casts are listed too. |
| Empty approval field | Yes | `words:`, `time (UTC):` and `recorded by:` are all blank. |
| Changed-since-last-read list | Yes, with two errors | It names 73/72, 13, 54, 33, 60 and 12, each with a check, and marks the Architect re-read PENDING. Error 1: "Card 54 (04-jev-request): the typed command and the stored place shown". 04-jev-request is card 53, and card 54 shows no command. Error 2: card 14 is not mentioned, but it carries the same defect as the old card 13. |
| Hash reconciliation | Yes | v11 to v15 SUPERSEDED, each with its reason. v16 FINAL. The text hashes for v11 to v16 match the local files. |
| Approval claims or Plan B | None found | Nothing in the manifest or on the sheet claims approval. Nothing says a Plan B may air without approval. The sheet header says "Approval binds this hash; any edit makes a new one." That is correct. |

## Verdict

**NOT READY for the operator's look.** P1 to fix first:
1. M-P1-1, card 14: the follow-up call has an empty line that is not in the source, and `events.create(` is never closed on 14 or 15. Reuse Tuesday card 22's contiguous slice.

Both P1s of the 98121981 read are fixed: 73-s2 now prints both values, and card 13 shows the real, complete `sessions.create` call. Fix M-P2-1 (wrap rows numbered as code lines) and M-P2-2 (card 54 command and manifest line) in the same pass. Correct the manifest's scope line (M-P2-3). The dt-proofreader delta read of v16 is still pending.
