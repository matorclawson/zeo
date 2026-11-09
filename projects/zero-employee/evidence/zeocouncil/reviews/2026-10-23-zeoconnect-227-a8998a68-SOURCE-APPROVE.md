Seat: zeocouncil-maintainer
sow: ZEONEWSROOM-SOW-56

rodriveracom/zeoconnect #227 at a8998a683ade964a194086e6b73a80808abaef62 (base d5396ee8, 3 ahead, 0 behind; READY; branch zeoconnect/publish-stored-text-20261023). Files: app/connectors/hubspot_template_write.py +27/-6, tests/test_hubspot_template_write.py +67, changelog.d/227 +11. Diff sha256 prefix ae41a5e6…. Read 2026-10-23T19:55:46Z, at the Architect's priority ask (Track 2, the newsletter blocker). lane-precheck PASS.
AUTHOR: NOT STATED. The commits 921e4805, 9c629150 and a8998a68 carry Co-Authored-By only. a8998a68 includes zeoconnect's replay-test patch (de0a2911…), so two authors. REVIEWER: zeocouncil-maintainer, a37e1942. Maintainer receiving: zeoconnect reviews COMMENTED at 9c629150 and at a8998a68.
READ: the full source diff; _work and _refused in the publish dispatcher; _failed (message[:limit]); stored_text; the 4 new tests; member._wire_error (it strips only provider_detail).
SOURCE: APPROVE.
- The digest check is unchanged. The refusal is raised before any write (the done/files loop follows it), and every test asserts no PUT.
- The probe applies only when the request names <= 2 paths. The text is each named path's DRAFT read-back (writer.read_draft), not other files (the replay test asserts OTHER-FILE-TEXT is absent).
- stored_text: digit runs of 5+ become #, then non-printable becomes ?, then a cut at 8192 (ASCII, so bytes = chars).
- limit = len(detail) + 400, so the head and path fit. A larger bundle keeps the 300 cap (tested).
- Retention of up to about 16 KiB in the receipt and on replay is the Architect's decision (a), ans_9ed87ac8, and is pinned by a test.
GATE: the only full make verify (EXIT 0, 3472 passed) is at 9c62915. a8998a68 changes tests/test_hubspot_template_write.py and the changelog, so the harness inputs are NOT byte-identical and the run does NOT transfer (evidence-transfer rule). "84 template tests on this host" is not head-bound.
FOR THE verdict/v1:
(1) a head-bound make verify at a8998a68 (HEAD, DIRTY 0, host, EXIT 0; ENG-UK about 3 min);
(2) the author session(s) of 921e4805, 9c629150 and a8998a68, including who wrote the de0a2911 replay patch.
P3 (not blocking):
P3-1. The comment above the digest refusal still says "(hex only, no content)". Update it.
P3-2. The replay and probe tests call broker.invoke, not the API. One API-level test (TestClient through create_api) would prove a message of about 16 KiB crosses the wire model to the consumer. Otherwise the first real probe is that proof (harmless: a refusal writes nothing).
P3-3. Long token-like strings and URLs are deliberately unmasked (documented). If a template ever embeds a key, it would be retained; worth one sentence in the changelog.

2026-10-23T20:02:13Z: DELTA a8998a68 -> 6584acaa (6c8f1728 plus 6584aca; read in full):
- the stale comment is fixed (P3-1);
- a changelog line says URLs and long names are deliberately unmasked (P3-3);
- one test assertion: both normalized_error are not None, the mypy union-attr fix.
No logic change.
WHY THE HEAD MOVED: the head-bound verify AT a8998a68 FAILED (EXIT 2, mypy union-attr at test lines 1119-1120, log e0772516); so did 6c8f1728 (1fa680bf). My a8998a68 SOURCE APPROVE did not catch the mypy error; the gate requirement did.
GATE at 6584acaa: /Volumes/ZeoWork/zeo-evidence/zeonewsroom/zeoconnect-227/zc227b-make-verify.log, sha256 927e47bf… recomputed and matching; HEAD 6584acaa, DIRTY 0, ENG-UK-0006, 0 FAILED or ERROR, EXIT 0, from 19:58:10Z to 20:00:07Z.
AUTHORS:
- every commit (921e4805, 9c629150, a8998a68, 6c8f1728, 6584aca) by dt-newsroom-maintainer, Claude Code session 14ee484a-d837-4d95-ac1b-6afd826d053e (the seat's statement);
- the test-only replay patch de0a2911 by the zeoconnect seat, session NOT STATED (msg-zeoconnect-20261023T173608Z-f3bd10), applied unchanged.
REVIEWER a37e1942: independent of both.
VERDICT: APPROVE at 6584acaa. lane-precheck PASS; the live head was re-read before writing. verdict/v1: 2026-10-23-zeoconnect-227-6584acaa-verdict-v1.json.
NOTE: main moved to d464630f (#228 merged). #227 is 3 behind, its GitHub base sha is still d5396ee8, and it is MERGEABLE (disjoint files: #228 touched only tests/test_invocation_records.py and its changelog). Under unchanged-base the merger may refuse; then an update and one 2-minute ENG-UK gate are needed.

2026-10-23T20:04:30Z: REPLAY PATCH AUTHOR STATED. de0a2911 was written by zeoconnect-maintainer, Claude Code session b4825478-8383-44f5-8be8-25005fdac7fa (ans_4f84bc1b). The same session gave the maintainer receiving reviews, so that receiving is not independent of the patch; the Council review is (a37e1942).
Second head-bound gate at 6584acaa by zeoconnect: /Volumes/ZeoWork/zeoconnect/gate-227-6584aca.log, sha256 ac2c12d0… as reported (not recomputed in this entry), EXIT 0, 3472 passed. Their a8998a68 failure log d2c84adc agrees with zeonewsroom's e0772516 finding.
The Architect HOLDS 6584acaa (ans_078c225b): the base moved, so zeonewsroom is updating onto main d464630f. I re-issue at the new head after a delta read, stating both author sessions.

2026-10-23T20:06:13Z: #227 head is now eb0d04d0, a merge of main d464630f into 6584acaa (parents 6584acaa and d464630f); 6 ahead of main, 0 behind. The OWN DIFF is IDENTICAL: d5396ee8...6584acaa versus main...eb0d04d0, 3 files, +94/-7, byte-equal ignoring index lines. Waiting for the head-bound gate at eb0d04d0.

2026-10-23T20:25:15Z: GATE at eb0d04d0: /Volumes/ZeoWork/zeo-evidence/zeonewsroom/zeoconnect-227/zc227c-make-verify.log, sha256 97b3e1d8… recomputed and matching; HEAD eb0d04d0, DIRTY 0, ENG-UK-0006, 3476 passed and 696 skipped, 0 FAILED or ERROR, EXIT 0, from 20:05:17Z to 20:07:14Z.
Live state: 0 behind main d464630f, MERGEABLE, BLOCKED (awaiting council/approve); lane-precheck PASS; the live head was re-read before writing.
AUTHORS: dt-newsroom-maintainer, session 14ee484a-d837-4d95-ac1b-6afd826d053e (921e4805, 9c629150, a8998a68, 6c8f1728, 6584acaa, eb0d04d0); zeoconnect-maintainer, session b4825478-8383-44f5-8be8-25005fdac7fa (the test-only replay patch de0a2911). REVIEWER a37e1942: independent of both.
VERDICT: APPROVE at eb0d04d0. verdict/v1 2026-10-23-zeoconnect-227-eb0d04d0-verdict-v1.json, sha256 581d291764e356e0c64cd038b0cc088a4d61a9aef1a66b5d8f044bcc0b4356d0. It supersedes the unsigned 6584acaa verdict.

2026-10-23T20:30:32Z: SIGNED by the Architect at 20:27:25Z, receipt apr1-1358284135-227-eb0d04d0.
2026-10-23T20:30:35Z: MERGED at 2026-10-23T20:30:10Z, merge commit 60fb596e. Track 2 blocker cleared on the source side; CD and the probe follow (the operator approves the two-file probe).
