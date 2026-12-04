sow: zbs-SOW-137 (asks msg-zbs-20261018T144159Z-b988a3 and 145532Z-5ae2b2; Architect arch-itam15-review-now). Council exact-head review of rodriveracom/dt-broadcastingstudio-assets#15 at 892dcd0a25559b824428633f9edda42dfb210693 (the Mon 19 ITAM class). Static; agent-assisted; Council confirmed P2-1 in the bytes. Verdict id zc-zbs15-892d-v1.
VERDICT: CHANGES (one P2) and PENDING MAIN. The on-air deck is sound. M1-M3 are present and correct, all 26 terminal cards equal the recorded runs/*/cellNN.out, every line of every code card is in itam_1019_s0*.py, and the 67 cards match between the beats and episode.json. episode.json sha256 is 2de0c872 = the claim = the layout report.
P2-1 episode.json .youtube (lines 147-173) is copied from the 10-15 'which tool' Chapter 14 episode. The chalkboard is 'Which tool?', with the kicker 'Prof Rod · ITAM · Chapter 14, routing'. descriptionExtra covers 64 tools, four routers, Laya, the ch14 URL, 'run on one Mac on 2026-10-08', and 'we did not run Jev'. The engine puts descriptionExtra into the YouTube description and every cut (scripts/yt.mjs:123, cuts.mjs:54 in the local engine copy). For this class (Chapter 21, the memory map, 8 recorded Jev calls) it is wrong, and 'we did not run Jev' is false. FIX: write a chalkboard and descriptionExtra for this class, or empty them. The episode sha then moves, so re-run the layout gate and update the class sheet's sha line.
PENDING MAIN: main is e9fb8cf8 (the #19 merge). The branch is ahead 3 and behind 11 from merge base 202ac0a7. None of main's changed paths overlap. Merge main in to reach 0 behind (the #16/#18 precedent). Council then checks the delta: the youtube block plus the merge only.
P3 (welcome in the same push):
1. Class sheet :29 names two open places. Since M2 there are three; add procedural.
2. Card 6 notes say 'every one we'll break on a real run', but three of the six are not run today.
3. Card 34 press 3: the freezer rows do contain numbers. The real reason they never reached it is that keep_numbers drops tool messages (s03_policies.py:204-208). Suggested: 'It drops tool results and keeps only the other lines with a number.'
4. Card 35, b03 press 1: the beat has a say, but episode captions[0].say is null.
5. layout-report-2de0c872.json:13/:21 carry absolute /Volumes/ZeoWork paths.
6. The PR title and body are stale (DRAFT; f646a932, 248 states, 62fd1eba).
7. Class sheet :8: a parenthetical sits inside a code span.
GATES: OPEN and ready; precheck PASS; 11 files, all added under shows/profrod/; 3 commits, each with one 'sow: zbs-SOW-137'; body line 1 correct.
STANDING CONDITIONS (#13/#16/#18/#19):
- Replay only, stdlib, shown = recorded, bindings, no secrets or PII, no third-party text: MET.
- Relative paths: MET on cards (P3-5 only).
- Honest labels: NOT MET only in the youtube block.
- The receipt conditions are N/A here.
NOT VERIFIED: whether the studio itself reads youtube.* on air; the writing and layout gates (self-attested); the operator's contact-sheet look (still 'to come').
