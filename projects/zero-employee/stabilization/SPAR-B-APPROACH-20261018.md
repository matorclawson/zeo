**Created:** 2026-10-18 · **Status:** FINDING · spar-B, APPROACH

# spar-B verdict, checkpoint APPROACH (teaching stream), 2026-10-18 about 15:30 UTC

Question answered: will the current plan deliver ITAM Mon 19 and Tue 20 Oct (13:00 UTC) and the masterclass Thu 22 Oct (14:30 London, in person, 3 h, operator facilitating) to the acceptance criteria in SPARRING-ASSIGNMENTS-v1 and the recorded decisions? Not whether the code works.

Read in full: both class texts as named in the packet (1019-v3 sha dab4fde1, 1020-v4 sha c30879f4) and the newer versions on disk (1019-v4 sha 85ca7db8, 1020-v6 sha 46f4c8a5, diffed against the packet versions); the Architect's read; the six register entries; the priorities decision with addenda; directives v2; the masterclass SOW at org-rasahq PR 87 head 80de8960; FACILITATOR.md, FACILITATOR-CARD.md and README.md at RasaHQ/rasa-community-resources PR 111 head 268b1e79, plus the whole pack at that commit (tarball, grepped); zbs-SOW-137/138/141 intake gates and READMEs on org-zbs branch zbs/records-itam-classes; assets PRs 15, 16, 17 on rodriveracom/dt-broadcastingstudio-assets; the layout-gate logs and the processes running on this host.

Not verifiable from this host: the studio's `/api/state` (tailnet-only; the GET returned nothing). Recorded as unknown, not assumed.

## VERDICT

- **ITAM Mon 19 Oct: AT RISK.** The text is sound and the three read findings are fixed in v4, but at 15:30 UTC the day before, four of the seven acceptance items have no record yet (writing gate on the changed cards, independent read-aloud, operator look on the fixed bytes, pin PR), and the layout gate on the fixed episode is still running after one aborted run.
- **ITAM Tue 20 Oct: AT RISK.** Same gate gaps, one more day of slack, and the v6 fix for T1 introduces a new content defect (T5 below) that the gates cannot see.
- **Masterclass Thu 22 Oct: AT RISK.** The run-of-show fits 3 hours and is honestly offline-first; Mantle-not-CALM holds in the pack. But two-flavors is violated live today (Rasa lessons 10 to 14 are merged on profrod-site and the removal PR is not open), the offline claim is contradicted by the first two blocks, the pre-synced venv does not survive a different OS with an unknown head count, and two RasaHQ PRs wait on the operator's hand merge.

## A. The read findings M1 to M3, T1 to T4: real and complete? Anything missed?

All seven are real; I re-derived each from the packet texts, card by card.

| Finding | Confirmed in | Fixed in | Note |
| --- | --- | --- | --- |
| M1 list split cards 34/35 | 1019-v3 cards 34 (3 misses, narration "four") and 35 (one miss, title "two") | 1019-v4: inspector moved to 34, "15 tubs" added to 35 | complete |
| M2 map card 63 has 5 rows | 1019-v3 card 63 | 1019-v4: Procedural row, "three still open" | complete, and consistent with 1020 card 4 and card 67 |
| M3 card 2 overclaim | 1019-v3 card 2 notes vs cards 11 and 45 | 1019-v4 | complete |
| T1 five rules never named | 1020-v4 card 64 | 1020-v6: new card 63 "06-rules" | fixed, but see T5 |
| T2 "an earlier recorded run" | 1020-v4 card 29 | 1020-v6: "from run 2" | complete |
| T3 "only model name in the docs" | 1020-v4 card 21 | 1020-v6: "the model we used" | complete |
| T4 "(file reopened, cell 4.5)" | 1020-v4 card 49 line 762 | 1020-v6: the NOTES explain it; the on-screen line still reads "(file reopened, cell 4.5)" | half-fixed; harmless but the screen still carries the unclear reference |

Arithmetic re-checked independently on both texts: every bar sweep, flip list, 2/3/3 and 7-of-8 count, ratio, total, token sum and miss count is consistent. One oddity, not visible to a student: 1019 card 13's pessimistic column scales the 4-char column by 2.375 (system), 2.33 (pinned) and 2.25 (conversation). The three should scale alike (4 divided by 1.70). The output is a real recorded run, so this is an implementation question for the author (per-message rounding or overhead), not a text defect. NOTE.

**New, missed by the read:**

- **T5 (SHOULD, zbs): the five rules on 1020-v6 card 63 are written as findings, not as rules a student can apply, so the exercise on cards 63/64 ("predict the rules you'll break") cannot be done from them.** Card 64 (v6 numbering 65) says the hosted, unexported price breaks rules 1, 4, 5 while the hosted, unexported supplier rule breaks only 1 and 5. Rule 4 as printed, "a hosted run's cost is unknown", applies to both equally; nothing on the card says why a price breaks it and a supplier rule does not. Rule 2, "physical erasure is not verified for either store", is broken by the allergy and not by the price, and again the printed rule cannot tell you that. The fix is one clause each: what kind of fact each rule protects (a fact read often, a fact about a person). This is on the text the Architect has not read (v6), so it also means the Architect's read is of a superseded version: class-quality-gates says "the Architect reads the final text".
- **M4 (NOTE, zbs): Beat 3 of Monday (cards 25 to 39) and Beat 6 of Tuesday (cards 62 to 66) open without a failure-and-cost card.** classes-motivation-first compliance is "each section's first card states a failure and its cost". Beat 3 opens on "which way of filling it wins?" and a run; Beat 6 opens straight on "you decide". Every other beat has a THE MORNING card. Not a blocker for tomorrow; it is the pattern the operator asked for.
- **T6 (NOTE, zbs): 1020 card 71 says next Monday asks "when do you trust a memory?", and Tuesday's Beat 5 is already "trust before persist".** The 10-26 text's title is indeed "When do you trust a memory?", so the pointer is right; the two framings should be one sentence apart on the outro so Tuesday's audience does not hear Beat 5 announced again.

## B. Are all quality gates planned, and where does each stand?

Mechanism first: zeobroadcastingstudio PR 135 (merged 18 Oct 03:58Z) makes POST /api/episode refuse without a writing record and a layout report, operator-only break-glass. So the gates are not only prose; a missing record blocks the load.

| Gate | Mon 19 | Tue 20 | Evidence |
| --- | --- | --- | --- |
| Writing gate (avoid-ai-writing) | PASS on v3 (sha dab4fde1, profrod-ops, zmsg ans_058d7dce). **Not yet on v4** (cards 2, 34, 35, 63 changed) | PASS on v4 (sha c30879f4). **Not yet on v6** (cards 21, 29, 49 changed, card 63 new) | SOW-137/138 intake gates; PR 15 and 17 bodies ("single reviewer, read as text") |
| Independent read-aloud (dt-proofreader) | **No record found** | **No record found** | /Volumes/ZeoWork/zeo-evidence/dt-proofreader holds only rasa-issue2 material; nothing named 1019 or 1020 anywhere in zeo-evidence |
| Layout gate | PASS on v3 episode f646a932 (248 states). **On the fixed episode: run r3 aborted** ("Target page, context or browser has been closed"), **r4 running** since 15:05 (pid 9669, both episodes), log still 0 bytes | PASS on v4 episode e042d11a (252 states). Same r4 run | layout-1019-1020-r3.log, r4.log; ps |
| Operator look at contact sheets | **Not done.** PR 15 body: "today 18:00 UTC" | **Not done** | PR 15, 17 bodies: "Draft until the operator's look" |
| Pin PR | **None open.** Precedent: studio PR 114 "Pin assets 70008c2: the 10-15 class" | none | gh pr list on rodriveracom/zeobroadcastingstudio |
| Load at least 2 h before 13:00 UTC, /api/state first | not yet due; the controller guard enforces the two records | same | PR 135 |
| Studio live guard | unverifiable from this host | same | register entry 23; compliance needs an /api/state read with liveAt null in the load record |

So every gate is planned and most are mechanized; what is missing for tomorrow is the sequence on the FIXED bytes: layout PASS (running) -> writing gate on the changed cards -> dt-proofreader read-aloud -> regenerate the contact sheets from the fixed episode -> operator look at 18:00 UTC on those bytes -> pin PR -> load by 11:00 UTC with the /api/state read in the record. Human-final-touch binds the operator's yes to the exact bytes, so a look at 18:00 on sheets rendered from v3 would not count for a v4 episode.

Two more observations on the gate plan:

- **The single reviewer is the principal.** profrod-ops is the writing gate and the Stream B principal; the packet says it never accepts its own gate result. That is why the dt-proofreader read-aloud is not optional here; without it, the principal's own pass is the only independent read.
- **Operator page item W (OpenAI key for the classes) describes a live Agents API class.** Both final texts say every hosted cell is a replay with no key and no network, and SOW-138 records 4 of 5 paid runs already used. If item W is still open on his page it asks the operator for a step the classes no longer need. Owner: the Architect (check and pull it, per "no steps on his page before GO").

## C. The masterclass plan

**Fit for 3 hours, unknown head count, operator facilitating.** The blocks sum to 180 minutes with two breaks; the author's own timings (82 s, 23 s, 18 s per block) leave room. Pairs and groups of four scale 5 to 40. The script is a real script: say, show, do, land it, fallback table, what-not-to-claim. Good work.

**Two-flavors.** The pack and the Mantle track are on RasaHQ, as required. But profrod-site PR 295 "Add the Rasa Mantle track: lessons 10 to 14" is MERGED (2026-10-15) and the removal PR the SOW promises ("a local commit exists and waits to be opened") is not open; PR 301 (the runbook the removal is meant to close) is still open. The decision's compliance check, a grep of profrod-site content for Rasa and Mantle, fails today. Separately, the run-of-show's 15:40 block names "new neutral lesson 10" on profrod.ai, which will collide by number with the Rasa lesson 10 still live there until the removal lands.

**Mantle-not-CALM.** Grepped the whole pack at 268b1e79 outside agent-runs for flows, slots, tracker, CALM, stories, rules.yml, domain.yml, NLU: zero hits (the eight "calm" hits are the persona text "A calm, careful bank assistant"). The project primitives are agent.yml (agent: id, persona), integrations.yml (model_groups, mcp_servers), skills/*/skill.md with requires_confirmation, and the engine's own compile. Holds. One legacy-shaped file, openai-mcp/project/responses.yml with an utter_ key referenced from skill.md as utter_for_confirmation; the decision's compliance asks for "a cited Mantle source per claim" and the pack cites none for its primitives (only the engine pin). NOTE for rasa-ops: one line in README naming the Mantle docs version the primitives come from.

**Offline-first claim versus the first two blocks.** FACILITATOR.md says "No block needs wifi if the folder is pre-synced" and the fallback table says "wifi is down: no block depends on it". The 14:30 block shows profrod.ai Lesson 1 and the 14:40 block has pairs run "profrod.ai Lesson 2 and its three commands"; neither the lesson page nor Lesson 2's units are in the pack (grep for "Lesson 2" finds only the two facilitator files). With no wifi the first 30 minutes have no material.

**The pre-synced venv.** The script says it plainly: a venv is bound to the OS and Python of the machine that built it, the copy was not tested on a second machine, and the head count is unknown. With Windows or Linux laptops in the room the offline path fails and the fallback is a 750 MB `uv sync` per laptop over room wifi. The only mitigation that scales is participant pre-work (clone, `uv sync --frozen`, run the one ACCEPT command) sent before Thursday; the plan has none, and the operator is the one with the attendee channel.

**Operator time.** "Before the day" asks the operator to rehearse every command, in order, on his own machine, a day before, and to test the USB copy on each laptop kind. That is one to two hours of his time on Wednesday, the same day the text freezes at 12:00 UTC and fixes land by 18:00 UTC. The seat can take most of it: a single `rehearse` command that runs every block and prints the times, so he reviews a transcript, and a recorded screen run he can watch at 1.5x.

**Merges.** PR 111 (script and card) and PR 110 (CI) are RasaHQ PRs: council comment, operator hand merge. The "hand out the repository link and the commit" close only works if 111 is merged, or the room is given the PR-branch commit explicitly.

## D. Findings (evidence, severity, owner)

1. **BLOCKER, zbs (and dt-proofreader for the read-aloud): no record yet of the writing gate, the independent read-aloud, the operator look or the pin on the FIXED Monday bytes (1019-v4, sha 85ca7db8).** Evidence: SOW-137 intake gate names v3 sha dab4fde1; PR 15 body "Not run: ... the operator's contact-sheet look (today 18:00 UTC)"; layout-1019-1020-r3.log aborted, r4.log 0 bytes with pid 9669 running; no dt-proofreader artifact for 1019. Deadline: load by 11:00 UTC Monday with the controller guard enforcing two of these records.
2. **BLOCKER, zbs and dt-proofreader: the same for Tuesday on 1020-v6 (sha 46f4c8a5).** Evidence: SOW-138 intake gate names v4 sha c30879f4; PR 17 is draft; no read-aloud record. Deadline 11:00 UTC Tuesday.
3. **SHOULD, zbs: T5, the five rules on 1020-v6 card 63 do not let students predict the breaks on card 64/65.** Evidence: section A. Fix before the Tuesday writing gate so it is read once.
4. **SHOULD, the Architect: the Architect's read covers v3/v4; the final texts are v4/v6.** class-quality-gates: "the Architect reads the final text". A diff read (the lines in section A's table plus card 63) is ten minutes.
5. **SHOULD, rasa-ops; operator merges: two-flavors is violated live on profrod-site** (PR 295 merged, removal PR not opened, PR 301 open). Open the removal PR today from a rasa-ops/ branch; it goes on the operator's page as one merge.
6. **SHOULD, rasa-ops: the 14:30 and 14:40 blocks depend on profrod.ai being reachable, contradicting the offline-first claim.** Put Lesson 2's units (or the pack's own toy equivalent) and a PDF or HTML export of Lessons 1 and 2 into the pre-synced folder, and change the fallback row.
7. **SHOULD, rasa-ops drafts, operator sends: participant pre-work.** One short message to attendees by Tuesday: clone, `uv sync --frozen`, run the one ACCEPT command, bring the laptop. It is the only fix for the venv-OS problem that does not cost room time.
8. **SHOULD, rasa-ops: cut the operator's Wednesday to a review.** A `rehearse` entry point that runs every block in order and prints timings, plus one recorded screen run of the whole show. The script's "rehearse every command" then becomes "watch and read".
9. **SHOULD, the Architect: operator page item W (OpenAI key for the ITAM classes) describes live Agents API classes; the final texts are replay-only and 4 of 5 recorded runs are already spent.** Pull or reword it.
10. **NOTE, zbs: T4 half-fixed** (1020-v6 line 762 still reads "(file reopened, cell 4.5)" on screen).
11. **NOTE, zbs: M4, Monday Beat 3 and Tuesday Beat 6 open without a failure-and-cost card** (classes-motivation-first compliance).
12. **NOTE, zbs: 1019 card 13's pessimistic column scales the three layers by different factors** (2.375, 2.33, 2.25). Real output; ask why before someone in the room does.
13. **NOTE, rasa-ops: no cited Mantle source for the primitives the pack uses** (agent.yml, skills, requires_confirmation, mcp_servers, responses.yml with an utter_ key). One README line with the docs version satisfies the decision's compliance check.
14. **NOTE, zbs: the studio live guard cannot be verified from this host.** The load record on Monday must show the /api/state read with liveAt null, per register entry 23.
15. **NOTE, Architect: assets PR 15 is no longer a draft while its body says "Draft until the operator's look".** Harmless, but the state and the words should agree.

## E. Risks to the deadlines, and owners

| Risk | Deadline it threatens | Owner |
| --- | --- | --- |
| Layout gate r4 does not finish or finds overflow on the fixed Monday episode | load by 11:00 UTC Mon | zbs |
| Writing gate and dt-proofreader read-aloud not run on v4/v6 before the operator's 18:00 UTC look, so the look is on bytes that then change | Mon and Tue | zbs runs, profrod-ops gates, dt-proofreader reads; the Architect sequences |
| Operator's look slips past this evening (he is in Mexico City; class is 07:00 local) | Mon | the Architect (one batched ask with the regenerated sheets and the exact question) |
| No pin PR yet; the 10-15 precedent needed one | Mon | zbs |
| T5 found after the Tuesday gates, forcing a second gate round | Tue | zbs |
| Removal PR on profrod-site not opened; operator merge not on his page | Thu (two-flavors) | rasa-ops; operator |
| Room laptops on Windows or Linux; 750 MB per laptop over wifi | Thu | rasa-ops (pre-work text); operator (sends it) |
| profrod.ai unreachable in the room for the first 30 minutes | Thu | rasa-ops |
| Wednesday: freeze 12:00 UTC, gates, fixes by 18:00 UTC, council comment, operator merge of 111, operator rehearsal, all on one day | Thu | rasa-ops; profrod-ops; dt-proofreader; operator merges |

## F. The three most important actions before the deadlines

1. **Tonight, in this order, on the fixed bytes: layout PASS (r4) -> writing gate on the changed cards of 1019-v4 and 1020-v6 (fix T5 first) -> dt-proofreader read-aloud on both -> regenerate the contact sheets -> one batched ask to the operator with the sheets and the exact question -> pin PR -> load Monday's episode before 11:00 UTC with the /api/state read in the record.** Owner zbs, with profrod-ops, dt-proofreader and the Architect. Tuesday's episode follows the same chain a day later.
2. **Today: rasa-ops opens the profrod-site removal PR (closing PR 301) and the Architect lists it, with RasaHQ 110 and 111, as the operator's merges for Wednesday.** This clears two-flavors and makes the "repository link and commit" close true.
3. **By Tuesday: rasa-ops adds the offline material for the first two blocks and a `rehearse` command to PR 111, and drafts the participant pre-work message for the operator to send.** This turns the two honest admissions in the script (not tested on a second machine, lessons not run in the room) into things that cannot sink the first hour.

Sparring advises; the council keeps PR approval. Filed by spar-B at /Volumes/ZeoWork/zeo-evidence/architect/threads/stabilization/SPAR-B-APPROACH-20261018.md.
