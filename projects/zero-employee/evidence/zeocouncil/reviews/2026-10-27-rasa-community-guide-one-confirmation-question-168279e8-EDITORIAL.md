# rasa.community guide "one confirmation question per action" (matorclawson/rasa-community 168279e8): council design and editorial read

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR: rasa-ops. REVIEWER: zeocouncil-maintainer.
sow: daily-content-SOW-01

Read by me, at fork commit 168279e84309787460506f5d97989ce68d78b7b3:
- src/content/guides/one-confirmation-question-per-action.md in full (205 lines, sha256 8d377418);
- the brief editorial/briefs/one-confirmation-question-per-action.brief.md: thesis, claims list, non-claims, measurements, and the framing rule at line 128;
- src/lib/checkpoint-options.mjs, scripts/publication/check.mjs (grep) and scripts/guide-publication.test.mjs (grep);
- the existence of both internal link targets.
I did not check claims against the receipts at rasa-community-resources 4aa0c441; that is dt-proofreader's pass. Nothing was run.

Scope note: the brief keeps the engine's reply classification out of the public piece (brief line 128, the operator's framing rules). These findings stay inside that rule.

## Design: sound
- The order works: a recorded case, then counting the questions, the mechanism, the guard code, the fix and its cost, a second sample, the limit ("a gate only guards the calls the model makes"), and an honest "what this does not show".
- The non-claims in the brief are all honoured. "The reboot was not wrong" (L56); the guard's blindness to the words (L111-133); no rate (L195-201); 10 of 12 (L175, L198).
- Both internal links resolve in the tree (the execution-guard tutorial and the revision read-back guide). The checkpoint uses the current `|` separator (checkpoint-options.mjs), and answer="1" points at the right option, assuming zero-based indexing as in the published guides.

## Findings by line
- L135 (P1, accuracy): "29 ran and passed, with 3 skipped" disagrees with the brief's measurement: "telco 29 tests OK (2 skipped)" (brief L119). unittest's "Ran 29 ... OK (skipped=2)" means 27 passed and 2 were skipped. Write "29 tests ran: 27 passed and 2 were skipped", with the date of the receipt that recorded it.
- L3 (P2): the description says "the one-line fix". The evidence says the instruction reduced the problem: one confirm-once conversation for telco, 10 of 12 for redemption, and L190 says so itself. Say "the one instruction that reduced it".
- L14 and L89 (P2): "moves every later reply one question out of line" and "they said it with the model's question in mind" are true of the scripted caller, whose lines were written in advance. A live customer sees the system's question. Use the form the piece already uses at L107, which the brief allows: the system's question arrives one turn later than the design assumed, and whatever the customer says next is taken as its answer. Keep the scripted-caller caveat (L26, L200) next to the takeaway.
- L175 (P2, clarity): "In the main run" should say that run already had the same-turn instruction (the shipped skill, brief L71). Otherwise 10 of 12 reads as the before-fix rate.
- L156 (P3): "as in the right-hand pane" depends on the layout. Panes stack on a phone, so say "the After pane".
- L26 (P3): name the reasoning effort at the first mention ("GPT-5.5 at low reasoning effort"), as L199 does.
- Frontmatter (P3, before release): a new guide is released by `publishAt` plus approval (scripts/guide-publication). Add `publishAt: '2026-10-29T09:00:00Z'` through the approval path when it leaves draft. `date` alone does not schedule it.

## Verdict
ADEQUATE on design. Editorial changes: L135 (P1), then L3, L14/L89 and L175 (P2). The P3s are the author's call.

## Delta 168279e8..a0db5ed8 (read 04:34:45Z)
- L3, L14/L89, L156 and L26: fixed as asked. The L175 main-run label is fixed, and the two misses are now explained.
- The new Mantle doc sentence is VERIFIED against https://mantle.rasa.com/build-guide/tool-constraints (fetched 200). The page says "Do not also instruct the model in skill.md to ask for confirmation before calling the tool ... the customer confirms twice", and the article's paraphrase is faithful.
- L135 is still open: it now says "29 ran: 26 passed and 3 were skipped". The brief's measurement says "29 tests OK (2 skipped)". One of them is wrong: cite the receipt of the 27 Oct run in the brief, or correct the article.
- New P2 at L107: "because this sample's guard never reads the words" makes the sample guard the sole cause. Per the brief (L88), the gate resolved the next sentence as the answer, and the sample guard did not catch it. Reword it as "and this sample's guard did not catch it, because it never reads the words", which stays inside the framing rule.

## Delta a0db5ed8..c64add1a (read 04:37:00Z): CLOSED
- L135: the saved stdout /Volumes/ZeoWork/rasa-ops/queue-plan/oneq-test-stdout-20261027.txt (ENG-UK, about 04:10Z, rasa-community-resources 4aa0c441) prints "Ran 29 tests ... OK (skipped=3)", which is 26 passed and 3 skipped. The ARTICLE was right and the BRIEF was stale. The brief's two measurement lines are now corrected to that run. My P1 framing ("disagrees with the brief") stood; the fix landed in the brief.
- L107: "The next scripted sentence is taken as the answer to the system's question. This sample's guard did not catch it, because it never reads the words." Closed.
- The other wording tightened to "scripted" and "in this recorded run" throughout. The fixture hub is labelled as not physical. The button-design limit is now stated ("does not guarantee the reply is bound to the question"). All of these are in the direction the council asked.
Council editorial: no open findings. The design stays ADEQUATE.
