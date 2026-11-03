**Created:** 2026-10-19 · **Status:** FINDING · Architect visual read (helper), Tue 20 sheet ee2ab846

# Visual read: ITAM Tue 20 Oct 2026, "What changes when your agent's memory lives on someone else's server" (sheet v20)

- Sheet: https://mac-mini.tail29b7b0.ts.net:4397/review/class-1020-memory-on-someone-elses-server-ee2ab846/index.html. The page states episode sha256 ee2ab846158759fbc05e960b47576aae62992b0dd88c123416758d3d851da81e and 79 cards.
- Text checked: /Volumes/ZeoWork/tmp/claude-zbs/writing-input-1020-v20.txt. Its sha256 is 23c72d83c514daaf3a40618b58e44b937b750a592b16b82c94abb9c85fe7c826, which matches the manifest.
- Local copy: /Volumes/ZeoWork/tmp/claude-zbs/visual-tue-ee2ab846/ (index.html, RELEASE-MANIFEST.md, 130 PNGs, all 1600x900). index.html sha256 8bf1a0f39446bd24d08270417c5bc4f3ffdf2bddf2e3868fd3c307bdd5ecdff1. Manifest sha256 9ebe6c318ef10f3211b34ad4fb832eda58e8974e77a3f246999a945907ff18c8.
- Downloads: ok=130, fail=0.
- Pixel diff against the v17 sheet (ea316013): 58 images identical, 71 changed, 1 new (60-05-bytes-s4), none gone.
- Source cross-checks in /Volumes/ZeoWork/zbs/class-1020/build: deck/codejobs.json, screen/sections/s01 to s06 (the files the terminals run), record_t05_receipts.py, recorded-tue/hosted-run-2/3/4 receipts and run-2 items, and the eight jev/receipts requests and responses. All eight scores and confidences on screen (2.56/0.57, 1.89/0.88, 2.91/0.92, 0.30/0.71, 0.00/1.00, 0.06/0.94, 1.30/0.50, 1.40/0.57) match the receipts.
- **Images viewed: 130 of 130.** I opened every PNG with the Read tool, in sheet order, and read cards 30, 38, 41, 44, 50, 53, 58, 59, 60, 70, 72 and 73 against their source and receipts.
- Method: adversarial. I assumed each rule failed until an image proved otherwise. Stills only. I did not check motion or timing. I sent no message and edited nothing.
- Not counted as new: soft-wrap continuation rows carry their own line numbers (21 to 24, 58, 59). This is the known post-class P2 (T-P2-9) that the Architect accepted.

## Status of the ea316013 findings

### The two P1s

| ID | Finding | Status | Evidence on ee2ab846 |
|---|---|---|---|
| T-P1-1 | 72/73: the checker's printed rule list did not match what it tests | **FIXED** | 72-06-naive-s1 prints rules 1 to 5 as "a hosted fact that is not exported", "a hosted fact about a person", "a fact about a person under the 2.5 bar", "a hosted fact that is read all day" and "any fact under the 2.0 bar". These match card 70 and s06 `breaks()`. NAIVE: price breaks 1, 4, 5; allergy 1, 2, 3, 4, 5; supplier rule 1, 5; 10 broken in all. REFERENCE (73): 0 broken. I recomputed every row, and all of them are correct. |
| T-P1-2 | 30: two hosted sessions mixed under one check; "Same run" spoken | **FIXED** (one P2 left, see U-T-P2-1) | screen/sections/s02 lines 108 to 126 now read one session (run 2): `RUN2` receipt, its events and `ITEMS`. `receipt task_verified: False`, `turn outcome: success`, `task check on saved items: True` and `trusted: True` all come from that session. The notes say "This is one earlier hosted session: its receipt, its events and its saved items." The false "Same run" line is gone. |

### The P2s

| ID | Finding | Status | Evidence |
|---|---|---|---|
| T-P2-1 | 44-s2 `second session lookup after delete: False` | **PARTLY** | 44-03-cleanup-s2 now prints `second session not found on record: False`, `earlier session probe after delete: NotFoundError` and `physical erasure: NOT verified`. The say line explains it ("we ran no lookup after the hand delete, so there is no not-found answer on record"). The false claim is gone. The printed line is still a double negative that reads as "the second session was found". Now a P3 (U-T-P3-9). The title "The API confirmed the first delete, and deleted is still not erased" is now backed by the first session's row on s1. |
| T-P2-2 | 41-s1 "Turn two wrote exactly the same bytes" | FIXED | The red line is "Turn two's rebuilt bytes match turn one's, and we rebuilt them ourselves." The terminal shows `turn 2 bytes: 35523d8f8121 (rebuilt by us)` and `same bytes: True`. s2 shows "We do not know why turn two left no artifact." |
| T-P2-3 | 32/53 earlier session not named | FIXED | The 32 title is "An earlier session kept six items after two turns, and one is a command", and the terminal says `6 saved items (earlier session)`. 53 says `hosted: 6 saved items (earlier session)`. 52 says `(2 turns in session, earlier session)`. |
| T-P2-4 | 53 `sqlite: none` for cost | FIXED | 53-s2 prints `sqlite: no model tokens used` and `hosted: unknown, no usage was reported; the project spend limit was the cap`. |
| T-P2-5 | 60 byte cut stopped before the criteria | FIXED | 60-05-bytes s1 to s4 type each command: `jq -r .state q1.json` (STATEMENT / EVIDENCE, word for word as in the receipt), `jq '.questions.trust.criteria\|length' q1.json` → `4`, `jq .answers.trust.score a1.json` → `2.56`, `jq .answers.trust.confidence a1.json` → `0.57`. |
| T-P2-6 | 64 narration "the star marks them" | FIXED | The v20 text no longer mentions a star. |
| T-P2-7 | Manifest claimed "fresh prompts per terminal card" | FIXED (manifest) | Manifest line 60 now says that terminal cards do NOT each start on a fresh visible prompt, and that 14 and 30 continue the run. The screen behaviour is unchanged and now disclosed (P3, same as Monday M-P3-3). |
| T-P2-8 | 38 "names ... the step that failed" | FIXED | The 38 title is "The receipt of the second session carries its failure and its error", and the red line is "The receipt records a failure and its error message." The screen shows `["FileNotFoundError","No memory artifact from that completed turn"]`. |
| T-P2-9 | Wrapped rows numbered as code lines | KNOWN | This is the accepted post-class P2, so it is not counted. |

### The P3s

| ID | Item | Status | Evidence |
|---|---|---|---|
| T-P3-1 | 17 "milliseconds" vs "under a millisecond" | NOT FIXED | Title "Each local step took milliseconds, and we timed them once"; red "under a millisecond"; 0.156 to 0.675 ms. |
| T-P3-2 | `$` vs `lucy $` on receipt cards | NOT FIXED | 25, 38, 60. |
| T-P3-3 | `cap.clear()`, `httpx2`, `Tap()` unexplained | NOT FIXED | 59. |
| T-P3-4 | `**optional` not explained | NOT FIXED | 21. |
| T-P3-5 | Ligatures | NOT FIXED | `!=` as ≠ on 24 and 42; `==` on 27 and 29; `>=` on 63. |
| T-P3-6 | 67 does not name erased/mixed as the "people and safety" statements | NOT FIXED | 67. |
| T-P3-7 | Part-5 title is a question | NOT FIXED | 56. |
| T-P3-8 | Spoken-only leftovers | PARTLY | "nothing leaves this machine" and "run four" are gone. "cell four point five in the notebook" is still in the notes of card 53 (text line 553). |
| T-P3-9 | Hand delete of the second session not shown | NOT FIXED | 44 shows no command or output for it. |
| T-P3-10 | Stray red mark under the intro title | NOT FIXED (confirmed) | 03-00-intro-s1: a single small red period sits under the title, with nothing else. Monday 79 has the same mark. Monday 03 has a short red dash in that place, so this looks like an accent that has collapsed to a dot. |
| #24 | Code row reaching the panel edge | NOT FIXED | 22-s1 row 1 (`... as`) and 29 row 3 (`]`) touch the right edge, and the connector dot sits on the frame. |
| #26 | Dangling words | NOT FIXED | 15-s2 "mind.", 43 "True" and "exported", 75 "them". |
| #29 | "Parametric" vs "Weights" | PARTLY | 06 and 75 say "Weights". 05-s3's red line says "context, episodic, skills and weights", while the terminal prints `procedural` and `parametric`. Monday now says "Parametric" (U-T-P3-8). |

## Required demos

| Demo | Verdict | Where |
|---|---|---|
| Real Jev code and call, with output | PASS | 58 the import and `WRITE = {"trust": Score(...)}`. 59 the loop, contiguous, lines 30 to 35 of record_t05_receipts.py including `cap.clear()`. 60 the saved request and answer via typed `jq` commands. 61 the eight scores, each `request matches receipt: True`. 62 to 67 bars and decisions. |
| Real hosted OpenAI Agents API code and call, with output | PASS | 21 create (lines 85 to 94), 22 follow-up (lines 100 to 107, closed), 23 read items, 24 delete. 25 ids and events from the run-3 receipt. 28 to 33 checks and items. 38 to 44 the failed run, the export check and the delete rows. |
| Memory types | PASS for this class | The map (06, 75) names all six stores. Records and hosted are run. The other four are carried from Monday. |

## New findings on ee2ab846

### P1 (blocks airing)

None found.

### P2 (should fix)

| ID | Card | What I see |
|---|---|---|
| U-T-P2-1 | 30-02-trusted-s1/s2 (with 28 and 31) | The data is now one session, but nothing on screen says it is a different session from the rows around it. 28 prints run 3's `first turn: success` and its full/cut/failed rows. 30 then prints `receipt task_verified: False ... trusted: True` from the earlier session (run 2). 31 goes back to run 3's `follow-up session_id sess_0279599448d3f768006ad407c14b048193b0cfde6cf039a459`. The title and red line ("A completed turn passes the check...") do not name the session. Only the notes say "one earlier hosted session". 32 and 53 now print "(earlier session)", so 30 is the one switch left unlabelled. Fix: print a one-line header such as `earlier session:` before the receipt line, or say it in the sub-line. |
| U-T-P2-2 | RELEASE-MANIFEST.md, change list | "window labels are real file names (v18)". Six of the nine code windows carry names that exist nowhere in the class folder: `lucy.py` (09), `forget.py` (13), `rule.py` (27), `trusted.py` (29), `may_delete.py` (42) and `persist_bar.py` (63). Only `itam_1020_hosted_lab.py` (21 to 24) and `record_t05_receipts.py` (58, 59) are real. The code in the six is real and contiguous (screen/sections/s01 to s05). Either correct the claim or use the real file names. Monday's manifest scopes the same claim to its three real names. |

### P3 (nits)

| ID | Card | What I see |
|---|---|---|
| U-T-P3-1 | 38-03-failed | Before the run-4 read, the screen prints `$ jq -c '.hosted_rows[3].result' r3.json` → `{"public_api_deleted":true,"physical_cleanup_verif` / `ied":false,...,"session_av` / `ailable_after_delete":false}`. That is the first session's delete row, shown on the second session's card with no caption. Its keys wrap mid-word. |
| U-T-P3-2 | 53-04-survives-s1 | `hosted: nothing the API returns; a lookup says NotFoundError` is the earlier session's probe, and that row is unlabelled. The row above it says "(earlier session)". |
| U-T-P3-3 | 33 | `usage in turn results [None, None]` and `'usage' in saved items False` read the earlier session's items. This is true for both sessions, but it is unlabelled. |
| U-T-P3-4 | 50-04-ratio (notes) | The notes say "here it is, with its warning printed first", but the terminal prints no warning. screen/sections/s04-comparison.py drops the three print lines ("one run, the harnesses differ: this compares" / "custody and lifecycle, not model quality or" / "a fair speed ranking") that sections/s04-comparison.py still has. The card title carries the caveat ("The ratio is arithmetic on one run, and it does not rank the two"), so this is wording, not a missing caveat. |
| U-T-P3-5 | 60-s3 | The sub-line "The score sits between a plain read and a second read" refers to criteria levels that are never shown. |
| U-T-P3-6 | 58-05-call | Row 2 is empty. It stands for the skipped lines 7 to 11 of record_t05_receipts.py, and the gap is not marked. Monday 50 does the same. |
| U-T-P3-7 | 09, 13, 27, 29, 42, 63 | The window names are not real files (see U-T-P2-2 for the manifest side). |
| U-T-P3-8 | 06, 75 vs Monday 06, 75 | Store 01 is "Weights" on Tuesday and "Parametric" on Monday. On 75, "them" is alone on its row. |
| U-T-P3-9 | 44-03-cleanup-s2 | `second session not found on record: False` is a double negative, and only the say line makes it clear. Three session names (first, second, earlier) share one scrollback. |
| U-T-P3-10 | 23, 25, 15, 43 | 23-s1: the "lookup" connector runs across row 1 to the right edge. 25: the ids wrap mid-string. 15-s2 and 43 from s3 on: the window fills to its top edge with no padding. 02: the eyebrow "PROF ROD ITAM" is a keyword tag. |

## Manifest check (RELEASE-MANIFEST.md, same folder)

| Required item | Present | Note |
|---|---|---|
| CANDIDATE wording | Yes | Line 4: "CANDIDATE (not final: the read-aloud delta and the Architect's re-read are pending)". Line 72 marks v20 as CANDIDATE. Nothing calls it FINAL. |
| Final text and episode sha | Yes | v20 23c72d83... matches the local file. Episode ee2ab846... matches the sheet. |
| Sheet link | Yes | Correct URL. |
| Gates | Yes, one open | Layout PASS (260 states, 0 findings, self-attested). Writing PASS v20. Guard dry-run ALLOW. dt-proofreader v16 PASS. R18-01 and the card 36 note are applied in v20. **The dt-proofreader delta read of v20 is PENDING.** |
| Recorded receipts | Yes | Spot-checked in the class build: hosted-run-2.items 9b5f47b1, hosted-run-2.receipt 1fd89120 and jev MANIFEST 1aeaf19a all match. All eight Jev scores and confidences match the screen. |
| Empty approval field | Yes | `words:`, `time (UTC):` and `recorded by:` are all blank. |
| Accurate change list | Yes, with one false claim | The rule list equal to the tests and card 70, card 30 one session, 32/53 "earlier session", and 44, 41, 38, 53, 60 and 64 are all true on screen. The new correction (no fresh prompt per card) is true. "window labels are real file names (v18)" is false for six windows (U-T-P2-2). |
| Thursday caveat | Not applicable | That is a Monday item. |
| No "Architect recommends" | Yes | The word "recommend" does not appear. |
| No approval claim or Plan B | Yes | None found. The sheet header says "Approval binds this hash; any edit makes a new one." |

## Verdict

**READY FOR THE OPERATOR'S LOOK.** No P1 is open.

Both ea316013 P1s are fixed. The checker's printed rules now equal its tests and card 70. Card 30 now checks one session's receipt, events and items, and the false "Same run" line is gone. Two P2s remain, and both are quick to fix before freeze:
1. U-T-P2-1, card 30: label the earlier session on screen.
2. U-T-P2-2, manifest: the claim "window labels are real file names" is false for six windows.

The dt-proofreader delta read of v20 is still pending, and the class cannot freeze without it.
