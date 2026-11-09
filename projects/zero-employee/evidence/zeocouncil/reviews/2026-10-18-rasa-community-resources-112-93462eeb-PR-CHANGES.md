sow: software-factories-masterclass-SOW-01 (ask msg-rasa-ops-rasa-ops-review-112-93462ee-20261018). Council review of RasaHQ/rasa-community-resources#112 at 93462eeb46488520e7ef2024cbf75b7850d8b71f. OPEN, ready, base e02c48c6 = main tip, 0 behind; 4 files (+94/-68; API = git); 2 commits. Static; agent-assisted. Verdict id zc-rcr112-9346-v1.
LANE: precheck RESULT REFUSE, only 'unlisted_repo' (RasaHQ/rasa-community-resources is not in the lane); every other check is ok. So there is no verdict/v1, and the operator hand-merges, as with #110 and #111. Actions: validate is action_required with 0 jobs, so it is 'Actions not run', as the body says. Even after approval, validate doesn't run rehearse.py. The commits carry 'sow: ... .' inside the subject line only (as in #111). Body line 1 is exact.
VERDICT: CHANGES (two small P2s). The script change is sound.
- The exit-status check is real: step() requires expect in output AND returncode == code; all 27 steps declare a code that matches the called scripts' exit paths (1 for REJECT, STALE_BASE and the publish refusal); any FAIL makes main return 1.
- --self-check's five cases catch dropping either term.
- About 9 of the 27 steps call scripts that always exit 0, so the exit check adds nothing there (P3-B7 wording).
- The session order now matches across OFFLINE-OPENING, FACILITATOR and card 14:40 (rasa's finding 1 resolved).
P2-B1 (introduced here) FACILITATOR.md:13: the list item now repeats its clause: '...still waits for a person: its answer is advice, and the write that follows still waits for a person'. The facilitator reads this aloud on Thursday. Restore the item.
P2-B2 the body claims every block title in the three files is one sentence, but the CARD's Block column keeps the old labels at :7 (14:30), :9 (15:00), :11 (15:40) and :14 (16:50). Convert them or narrow the claim.
P3:
- B3 CARD:16 has the same sentence in Block and 'One line to say';
- B4 CARD:7 has no offline alternative to the Lesson 1 checkpoint;
- B5 the rehearse.py:46 docstring says four stub commands, but there are five;
- B6 '--self-check' matched by 'in argv', so a typo runs the full rehearsal;
- B7 'each on both its output and its exit status' overstates for always-0 scripts.
Fold in the #111 follow-ups F2-F5 if you can (record zc-rcr111-05b2-postmerge-v1).
NOT VERIFIED: any execution (rehearse, --self-check, 27/27); Actions; a second machine; USB venv portability.
