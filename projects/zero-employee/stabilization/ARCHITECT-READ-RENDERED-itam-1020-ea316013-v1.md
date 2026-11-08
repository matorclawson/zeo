**Created:** 2026-10-18 · **Status:** FINDING · Architect visual read (helper), Tue 20 sheet ea316013

# Visual read: ITAM Tue 20 Oct 2026, "What changes when your agent's memory lives on someone else's server" (sheet v17)

- Sheet: https://mac-mini.tail29b7b0.ts.net:4397/review/class-1020-memory-on-someone-elses-server-ea316013/index.html. The page states episode sha256 ea316013f628f8ab911c19e418a3aedc3e725ee2085a97ba896f41994647df25 and 79 cards.
- Text checked: /Volumes/ZeoWork/tmp/claude-zbs/writing-input-1020-v17.txt. Its sha256 is e94c52e9aa737fb164ea9c33376004c955dd34b1f486ef1d5a039598b4722261, which matches the manifest.
- Local copy: /Volumes/ZeoWork/tmp/claude-zbs/visual-tue-ea316013/ (index.html, RELEASE-MANIFEST.md, 129 PNGs, all 1600x900). index.html sha256 bd3c2e9902a614347f0c952e99002cd5faccf7ccdf3b0faff474b03693bdbb84.
- Downloads: ok=129, fail=0.
- Pixel diff against the 38a7ac74 sheet: 2 images identical, 32 changed, 95 new. 84 old images are gone, because cards from 21 onward were rebuilt and renumbered.
- Source cross-checks in /Volumes/ZeoWork/zbs/class-1020/build: screen/sections/s01 to s06, screen/REMOVED-LINES.txt, record_t05_receipts.py, recorded-tue/hosted-run-2/3/4 receipts and run-2 items, and the eight jev/receipts responses. All eight saved scores and confidences match the screen.
- **Images viewed: 129 of 129.** I opened every PNG with the Read tool, in sheet order.
- Method: adversarial. I assumed each rule failed until an image proved otherwise. Stills only. I sent no message and edited nothing.

## Status of the 38a7ac74 findings

| # | Finding in 38a7ac74 | Status | Evidence on ea316013 |
|---|---|---|---|
| 1 | P1: 21 hosted call shown as a `SHAPE = '''...'''` string | FIXED | 21-02-call-s1/s2 shows the real `with client.beta.agents.sessions.create(` block from the hosted lab file, with `agent={"model": policy.model, "instructions": ...}`, `environment={"type": "openai_hosted"}`, the real input text, `stream=True`, `**optional`, `) as events:` and `return consume(events, memory.checkpoint)`. |
| 2 | P1: 22 call text printed as output, no command | FIXED | 25-02-turn-s1..s4 runs real commands on the saved receipt: `$ jq '.hosted_rows[0].result.session_id' r3.json`, then `turn_id`, `events[0]` (`agent.session.created`) and `events[-1]` (`agent.session.turn.completed`). The ids match hosted-run-3.receipt.json. |
| 3 | P1: no Jev code or call in Part 5 | FIXED | 58-05-call `from typesafe_sdk import Score, TypeSafeClient`, `WRITE = {"trust": Score(...)}`. 59-05-call2 the loop with `TypeSafeClient(model="jev-latest", ...)` and `r = c.system_one(state=msg, questions=WRITE)`. These match record_t05_receipts.py lines 6, 12 and 31-35. 60 shows the saved request (`cut -c1-250 q1.json`) and answer (`jq .answers.trust.score a1.json` → `2.56`, confidence `0.57`). |
| 4 | P1: no code for follow-up, items read, delete | FIXED (code) | 22-02-followcode (`events.stream(session_id)` then `events.create(session_id, idempotency_key=..., events=[...])`, closed). 23-02-readcode (`sessions.retrieve`, `sessions.items.list(...)`). 24-02-deletecode (`sessions.delete(session_id)` with the deleted check). The hand delete of the second session is still only narrated (P3). |
| 5 | P1: 17 "recorded export sha256..." and "one run, local operations, not a benchmark" | FIXED | 17-01-replay-s2 `export sha256 equals ours: True`. |
| 6 | P1: "recorded first turn", "our construction on a recorded sequence", "recorded naive True" | FIXED | 28-02-break: `first turn: success`, `full naive True rule success`, `cut naive True rule unfinished`, `failed naive True rule FAILED turn.failed`. |
| 7 | P1: 40 "run 4 lookup after delete recorded: False" | PARTLY | The label is gone. The line is now `second session lookup after delete: False` (44-03-cleanup-s2). That reads as the result of a lookup. The code prints `"not_found" in raw` (s03 lines 132-133), which means "no not-found answer is on record". See T-P2-1. |
| 8 | P1: "local SQLite run; fictional shop data; no model" on 10 to 16 | FIXED | Gone from every frame. |
| 9 | P1: `mode local_sql live_hosted` row | FIXED | 49-04-times shows step times, `elapsed_scope` and tokens only. |
| 10 | P2: "our run", "our construction", "* = our construction" | FIXED on screen | 61, 64, 65 and 67 print plain rows. The narration of 64 still says "the star marks them" (T-P2-6). |
| 11 | P2: 07 "on this machine", "nothing leaves this computer" | FIXED on screen | 07 sub: "The file holds one fact: a key, a value and a source." The narration still says "nothing leaves this machine" (P3). |
| 12 | P2: 05 "definitions, nothing measured" | FIXED | Gone. |
| 13 | P2: run numbers in titles and output | FIXED on screen | Titles say "first session" and "second session". Narration 72 still says "run four" (P3). |
| 14 | P1: per-step key messages missing on terminal cards | FIXED | Every press now carries its own red message and sub-line above the terminal (for example 49-s1/s2/s3, 43-s1..s4). |
| 15 | P2: card title inside the terminal frame | FIXED | The title, red message and sub-line now sit in the light card above a separate terminal window. This is the same layout as Monday. |
| 16 | P2: rerun after a code fix with no new command | NOT FIXED | 14-01-rerun continues 13's scrollback (`read after forget(): None` with no new prompt). 30-02-trusted continues after 29-02-fix. The manifest claims "fresh prompts per terminal card" (T-P2-7). |
| 17 | P2: 54 opened on prose with no command | PARTLY | 61-05-replay and 62-05-same show only output; the command has scrolled off. The prose on 62 is now the evidence string from the request, which is data. |
| 18 | P2: NOTES.md prose printed as output | FIXED | Gone (it is in REMOVED-LINES.txt). |
| 19 | P2: 55 explanatory sentences printed as output | FIXED | 62 prints `sqlite_row score 2.56 confidence 0.57` and the two evidence strings. "confidence is Jev's own field" is now the sub-line, outside the terminal. |
| 20 | P2: 35 command wraps mid-word | FIXED | 39-03-receipt-s1 `lucy $ python s03.py`. |
| 21 | P2: 37 title claims more than the screen | PARTLY | The title is now "The rebuilt bytes match, but the missing artifact stays unexplained". The s1 red message still says "Turn two wrote exactly the same bytes as turn one." The terminal says `turn 2 bytes: 35523d8f8121 (rebuilt by us)` (T-P2-2). |
| 22 | P2: 63 bare digits and fragments | FIXED | 70-06-rules: "First rule" to "Fifth rule", each a full sentence such as "A hosted fact that is not exported breaks it". |
| 23 | P2: 38-s2 connector strikes code | FIXED | 42-03-rule-s1..s3: the callouts sit to the right, and nothing is struck through. |
| 24 | P3: 26-s1 code line at the panel edge | NOT FIXED | 29-02-fix-s1 line 3 (`runs = [i for i in items if i["type"] == "command_execution"]`) still reaches the right edge. 22-02-followcode-s1 line 1 does too. |
| 25 | P3: "cell 4.5" in output | FIXED on screen | Narration 53 still says "cell four point five" (P3). |
| 26 | P3: dangling words | PARTLY | 15-s2 "mind." remains. New ones: 43 "True", 43 "exported", 75 "them". |
| 27 | P3: all-caps class-title banner on terminal cards | NOT FIXED | Same banner as Monday. Likely the design. |
| 28 | P3: "?" on an imperative | FIXED | 66 is now a real question. |
| 29 | P3: "Parametric" vs "Weights" | PARTLY | 06 and 75 both say "Weights". The terminal on 05 still prints `parametric`. |
| 30 | P3: URL printed twice | FIXED | 78 prints profrod.ai/community once. |
| 31 | P3: "Next Monday" on a Tuesday | FIXED | 79: "On Monday 26 October we ask when you can trust a memory". 26 Oct 2026 is a Monday. |
| A | Assumption: white left half is the camera area | Unchanged | Same as Monday's layout. Not a finding. |

## Required demos

| Demo | Verdict | Where |
|---|---|---|
| Real Jev code and call, with output | PASS | 58, 59 (code), 60 (saved request and answer bytes), 61 (eight scores, each `request matches receipt: True`), 62 to 67. |
| Real hosted OpenAI Agents API code and call, with output | PASS | 21 create, 22 follow-up, 23 read items, 24 delete. 25 ids and events from the run-3 receipt via `jq`. 31 follow-up ids. 38 to 44 the failed run and the delete rows. |
| Memory types | PASS for this class | The map (06, 75) names all six stores. Records and hosted are run. The other four are carried from Monday. |

## New findings on ea316013

### P1 (blocks airing)

| ID | Card | What I see |
|---|---|---|
| T-P1-1 | 72-06-naive-s1/s2, 73-06-reference-s1 | The checker prints its own rule list, and that list does not match what the checker tests. On screen: `2. physical erasure is not verified for either store` and `4. a hosted run's cost is unknown`. The code in s06 `breaks()` tests rule 2 as "hosted and about a person" and rule 4 as "hosted and read all day". Card 70 shows those real tests ("A hosted fact about a person breaks it", "A hosted fact that is read all day breaks it"). Rules 1, 3 and 5 are worded differently too. So `price: hosted, bar 1.0, export no` / `breaks 1, 4, 5`, printed under that list, says the price broke "a hosted run's cost is unknown". The terminal contradicts card 70, and students are asked to predict breaks by number. Fix: make the printed RULES strings say what `breaks()` tests (the card-70 sentences). |
| T-P1-2 | 30-02-trusted-s1/s2 | The card mixes two hosted sessions under one check. `receipt task_verified: False` comes from run 3 (WRITE). `turn outcome`, `task check on saved items: True` and `trusted: True` come from run 2's events and items (s02 lines 108-124: `RUN2 = load("hosted-run-2.receipt.json")`, `ITEMS = load("hosted-run-2.items.json")`). The screen gives no sign of the switch, and the spoken line says "Same run, now with both checks." That is false. It is the same defect class as dt-proofreader R12-01, which superseded Monday v13 ("file from run 3, answer from run 2 attributed to one session"). It also undercuts the lesson itself: a run-3 turn is shown trusted because of another session's evidence. Fix: run the check on one session's events and items, or print which session each line comes from and correct the spoken line. |

### P2 (should fix)

| ID | Card | What I see |
|---|---|---|
| T-P2-1 | 44-03-cleanup-s2 | `second session lookup after delete: False` is the value of `"not_found" in raw`. It means no lookup answer is on record, not that a lookup ran and failed. The spoken line says so ("For the second session we have no lookup after the hand delete"). The screen says the opposite. The title "We deleted the second session by hand" is also not backed by any line on screen: only the first session's delete row is printed. |
| T-P2-2 | 41-03-bytes-s1 | The red message "Turn two wrote exactly the same bytes as turn one." asserts what turn two wrote. The terminal right below says the turn-2 bytes were `(rebuilt by us)`, and the s2 line says `why no artifact for turn 2: we do not know`. |
| T-P2-3 | 32-02-items, 53-04-survives-s1 | The six items (`1 message user` ... `answer: The vanilla stock is 12 tubs.`) are from run 2, an earlier session. They follow run 3's ids in the same scrollback, under the title "After two turns the session keeps six items". 53-s1 then gives the hosted column as `6 saved items after the turn` and `a lookup says NotFoundError`, both from run 2. Only the narration of 32 says "a different run". The screen should say "earlier session" where it switches. |
| T-P2-4 | 53-04-survives-s2 | The terminal prints `COST` / `sqlite: none`. The sub-line on the same still says "We did not measure computing or storage cost". Unmeasured is printed as none, which is the null-is-not-zero mistake the class warns against on 33 and 49. |
| T-P2-5 | 60-05-bytes-s1 | The sub-line says "The question and its four criteria travel with it." `cut -c1-250 q1.json` stops at `{"trust": {"type":"score"`, before the instructions and criteria. The cut is by bytes, mid-JSON, like the `head -c 330` that Monday dropped. Show the criteria, or cut at a line boundary with a pretty-printer as Monday 53 does. |
| T-P2-6 | 64-05-barrun (spoken) | The narration says "Four of these eight are ours, and the star marks them." No star is on screen any more. |
| T-P2-7 | 14-01-rerun, 30-02-trusted; manifest | After the code-fix cards 13 and 29, the output continues with no new command. The manifest's change list claims "fresh prompts per terminal card". That is not true for these cards. |
| T-P2-8 | 38-03-failed | The red message says "The receipt names the error and the step that failed." The screen shows `["FileNotFoundError","No memory artifact from that completed turn"]`. The run-4 receipt has `failed`, `error` and `trace_tail` fields, but no step name, and no step is printed. |
| T-P2-9 | 21-02-call, 22-02-followcode, 23-02-readcode | Soft-wrap continuations get their own line numbers and syntax colours, as on Monday 13. On 21, lines 3 and 4 read `"instructions": "Use only the supplied fictional` / `shop facts."},`. Lines 6 and 7 read `input=("Remember vanilla stock is 12 tubs. Write JSON` / `with stock=12 "`, and `with` shows in keyword colour. On 22, line 1 `...events.stream(session_id) as` is followed by line 2 `events:`. As drawn, these look like broken Python, even though every character is kept. |

### P3 (nits)

| ID | Card | What I see |
|---|---|---|
| T-P3-1 | 17-01-replay-s1 | The title says "Each local step took milliseconds". The red message says "under a millisecond", and the times are 0.156 to 0.675 ms. |
| T-P3-2 | 25, 38, 60 vs the rest | The prompt changes from `lucy $` to a bare `$` on the receipt cards. Programs are `s00.py` to `s06.py`, while Monday uses `sections/s0X-name.py`. |
| T-P3-3 | 59-05-call2 | `cap.clear()`, `httpx2` and `Tap()` are never explained. The left text only says "a client that taps the request". Monday 52 has the same issue. |
| T-P3-4 | 21-02-call | `**optional` is shown, but where it is built is not (the `spend_control` dict just above in the lab file). Students will ask. |
| T-P3-5 | 24, 27, 42, 63 | Ligatures draw `!=` as `≠`, `>=` as `≥` and `==` as one wide sign. |
| T-P3-6 | 67-05-bars-run | Nothing on screen says that `erased` and `mixed` are the "people and safety" statements the question on 66 asked about. |
| T-P3-7 | 56-05-part-s1 | The part title is a question ("...so can we trust the result enough to keep it?"), not a takeaway sentence. |
| T-P3-8 | spoken only | 07 "nothing leaves this machine", 53 "cell four point five in the notebook", 72 "run four is why the export rule exists". |
| T-P3-9 | 44 | The hand delete of the second session has no command or output, only narration. |
| T-P3-10 | 03-00-intro-s1 | There may be a small stray red mark under the intro title. It is low confidence; worth a look at full size. |

## Manifest check (RELEASE-MANIFEST.md, same folder)

| Required item | Present | Note |
|---|---|---|
| Final text and episode sha | Yes | v17 e94c52e9... (matches the local file) and episode ea316013... (matches the sheet). |
| Sheet link | Yes | Correct URL. |
| Gates | Yes, one open | Layout PASS (258 states, 0 findings, self-attested). Writing PASS v17. Guard dry-run ALLOW. dt-proofreader passed v16. **The dt-proofreader delta read of v17 is PENDING.** |
| Recorded demonstration receipts | Yes | 34 files with sha prefixes, and the casts are listed. I spot-checked four in the class build: hosted-run-4 39ff6a57, hosted-run-2.items 9b5f47b1, jev 01 response 6bfaf541 and jev MANIFEST 1aeaf19a all match. |
| Empty approval field | Yes | `words:`, `time (UTC):` and `recorded by:` are all blank. |
| Changed-since-last-read list | Yes, with one false claim | It lists the hosted code cards, the Jev request and loop code, the receipt sessions, the removed labels, titles, the read-aloud fixes and the row fixes. It marks the Architect re-read PENDING. The claim "fresh prompts per terminal card" does not hold for 14 and 30 (T-P2-7). |
| Hash reconciliation | Yes | v11, v13, v14, v15 and v16 are SUPERSEDED with reasons, and v17 is FINAL. v12 and v16b are not listed, but they are byte-identical to v11 (7a60432d) and v16 (68700482), so nothing is missing. |
| Approval claims or Plan B | None found | Nothing in the manifest or on the sheet claims approval. Nothing says a Plan B may air without approval. |

## Verdict

**NOT READY for the operator's look.** P1s to fix first:
1. T-P1-1, cards 72 and 73: the checker's printed rule list (rules 2 and 4 especially) does not match what it tests or what card 70 shows, so "breaks 1, 4, 5" reads false.
2. T-P1-2, card 30: the trust check mixes run 3's receipt with run 2's events and items, and the spoken line "Same run" is false (the R12-01 defect class).

The three P1s of the 38a7ac74 read are fixed: the hosted call is now real code and real receipt reads, Jev is real code with saved bytes, and the provenance labels are gone. The per-step key messages are fixed too. Fix T-P2-1 to T-P2-5 in the same pass. The dt-proofreader delta read of v17 is still pending.
