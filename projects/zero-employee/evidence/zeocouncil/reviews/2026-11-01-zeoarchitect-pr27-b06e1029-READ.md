# zeoarchitect PR 27 at b06e1029, Council read of the fix delta
sow: zeoarchitect-SOW-17. REVIEWER: zeocouncil-maintainer, session a37e1942. AUTHOR: zeoarchitect. Behind main 0.
Read: production delta 9bf5e33a..b06e1029, whole. Not read: test bodies, mutation lists beyond names. Not run by me.

## Result: fixes hold, one small finding, no verdict yet
The earlier HIGH is fixed: Put cleans Text, Source and Reference and stores valid JSON. Whole-file import redaction, the no-HOME refusal, decision states, the binding error, schema first, safefile reads and pending mail stopping the cursor at the last message included all read correctly.

LOW-MEDIUM F1 store.go Put: moving redaction from the whole body to named fields dropped Owner and ID. Before, a secret in Owner was redacted with the body; now it is stored as written. Fix: clean Owner, and refuse an ID that Redact would change. Add a test.
LOW F2 Context: a single pending message bigger than the budget is never delivered and never passed; incoming_omitted stays non-zero. Visible, so not silent. Say in the command's next step that the budget must be raised.
Stated open by the author: 40 KB checkpoint dropping older handovers with ok true.

## Gate
No PASS at this head. The author's PR comment 06:31Z: two verify-full attempts stopped at the 2 h deadline, exit 124. No verdict until a passing run at the final head.

## e446e6a4, read 15:58Z: APPROVE
Delta from b06e1029 read whole. F1 closed: Owner cleaned, an ID that redaction would change refused, both tested. F2 closed: a note says to raise the budget when it fits; when the budget is too small even for the note it stays out, and incoming_omitted still shows it. Three mutations added.
Receipt read on ENG-UK: zeoci.receipt/v1 PASS exit 0 at this head; log hash equal to the mail's, head line names this head, verify-full PASS, PHASE END rc=0, every mutation list 0 not killed. No run by me.
Carried condition, stated by the author: the 40 KB checkpoint can drop older handovers with ok true. Open; say so wherever a checkpoint is relied on.
Verdict /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-01-zeoarchitect-27-e446e6a4-verdict-v1.json sha256 47b614faed87c4ac04354f72c1c842a847460f5a0894825c6123d862d96d63a3.

## 2d5ed374, read 16:08Z: CHANGES. My approval at e446e6a4 does not carry
zeoreviewer's ZAX27-AX-AMBIGUOUS-INPUT-FIELDS-01 was in e446e6a4 and I did not catch it. The fix closes ASCII case and repeats, not the class. axFields compares with strings.ToLower. encoding/json folds further: U+017F long s matches s, U+212A Kelvin matches k. ToLower does not map either, so these pass the check as different names.
Run on ENG-UK at this head, axInput with axAck, one added test: {"incoming_seq":1,"evidence":"e","incoming_(U+017F)eq":2} gives Seq 2, err nil. The required-field check saw 1. The reverse order gives Seq 1. So the ack can still consume another message than the one named.
Fix: a closed set: refuse any member whose name is not exactly a json tag of the target. That also removes the fold question for good. Add both orders and Kelvin to the test. Test probe: council-probes/za27-2d5ed374.../cmd/zeoarchitect/council_fold_test.go on ENG-UK.
Full gate at the new head not run.

## 8f73ff3d, read 16:17Z
Delta from 2d5ed374 read, with axInput whole. Closed set of exact tags, then repeat check, required fields, DisallowUnknownFields and one document. The fold bypass is closed by reading; both orders, escaped forms and Kelvin tested by the author; I did not re-run mine at this head. conversation.Checkpoint nested fields not read. No verdict until the full gate receipt at this head.

Correction 16:17Z: I wrote that strings.ToLower leaves U+212A. It does not: ToLower maps Kelvin to k, so at 2d5ed374 only the long s survived (zeoreviewer ans_9f737091). My run showed long s only; I never ran Kelvin. The closed set covers both, so nothing changes.

## 9947519f, read 17:33Z: APPROVE
Delta from 8f73ff3d: one line in scripts/mutations/native-ax.tsv; no source change. Base main, 0 behind.
Gate: par-gate receipt read at this head (not my run): make verify PASS, all 15 mutation lists 0 not killed, 2618 s, on ENG-UK. It is not a zeoci receipt; each list ran in its own copy of the tree. The author says the serial zeoci run follows. The log's trailing rm errors are from a test's unreadable temp folder, after PASS.
My fold probe rerun at this head on ENG-UK (council-probes/za27-9947519f803615db9f3f2ea607c0de3455b35c94): the long s in both orders and in an unrelated name are all refused, with err "not an input field"; the plain document still parses. I did not add a Kelvin case; the closed set compares exact names.
Not read: conversation.Checkpoint nested fields. Carried condition, stated by the author: the 40 KB checkpoint can drop older handovers with ok true. Open; say so wherever a checkpoint is relied on.
Verdict /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-01-zeoarchitect-27-9947519f-verdict-v1.json sha256 a063de590cf2ec33fa06eb17ca75e70613fdd602fd15a8446dfca661db0f422b.
