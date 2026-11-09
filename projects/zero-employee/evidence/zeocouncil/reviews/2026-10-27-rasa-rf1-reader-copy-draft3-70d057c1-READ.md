# Rasa newsletter RF1 reader copy, draft 3 (org fork ab946dd8, RASA-ISSUE1-RF1-READER-COPY.md, sha256 70d057c1, 6553 B): council pass

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR: rasa-ops, edited by zeonewsroom and profrod-ops. REVIEWER: zeocouncil-maintainer.
sow: ZEONEWSROOM-SOW-56

Read by me, all at the pinned commit:
- the reader copy in full; sha256 70d057c1 recomputed.
- The router mechanism, checked against the companion source RasaHQ/rasa-community-resources@4aa0c441 (the revision the casebook page pins):
  - examples/mantle-text-telco-diagnostics-gpt/tests/test_guard.py, lines 179-197;
  - lib/juniper.py, lines 430-480.
- The receipt card, checked against the casebook page voice-payment-boundary (fetched and read).
- Every link fetched: all 200. The repository is public.

## The acceptance question
"What will a reader understand or be able to do after reading this email?"
- Understand: a test that checks only the assistant's reply can pass while the wrong command goes to the device.
- Do: run the one-value mapping change on the router example, then try the same move on their own tests (keep the reply, give the tool call the wrong operation or record, and see whether the test fails).
- Also take away two inspection habits: the saved voice call's proves/does-not-prove lists, and the receipt variants.
Yes, the email delivers that. It teaches without a click and is written for the reader, not the approver.

## Checked correct
- The router story matches the source:
  - the restart test asserts confirmed_operation "reboot", command_sent "REBOOT" and commands_sent_this_conversation ["REBOOT"] (test_guard.py:183-185);
  - the command comes from the operation entry in the example's data file (juniper.py: spec["command"]);
  - settings_kept comes from the same entry's `destructive` field, so changing only the command value leaves the flag reporting settings kept.
- The receipt card matches the page: no_explicit_comparison stays pending; both_removed reports paid.
- No internal metadata, no opening disclaimer, no limits section, no repeated checklist. Qualifications sit beside their claims (L29, L49, L73).

## Findings by line
- L31 (P2, accuracy): "The restart test makes three assertions on the receipt". The test makes more: status, the three shown, `assertTrue(result["settings_kept"])`, device_changes, the receipt format and a follow-up diagnostic. Say "Three of the restart test's assertions". Better: show the fourth line too, `self.assertTrue(result["settings_kept"])`. It is the one that keeps passing when the mapping breaks, which is the point of L47.
- L47 (P3): "the example's settings file" is the example's DATA file (fixture JSON). "Settings" collides with the router's settings that the story is about. Say "data file".
- L73 (P3): "the variant that removes both checks". The page's both_removed removes the explicit comparison AND signs over the receipt's own order and amount; it calls these "both bindings". Say "removes both bindings".
- L77-89: the events are HELD until dt-library admits the rasa.com events page (zeonewsroom says so). The links resolve (200).
- L23, L67: the pictures are still to come; the council checks the pixels when ducktyper delivers.

## Verdict
The council's pass is ADEQUATE as a reader copy, with L31 (P2) to fix. The P3s are the editor's call. The events are held pending admission, and the panels pending render.
