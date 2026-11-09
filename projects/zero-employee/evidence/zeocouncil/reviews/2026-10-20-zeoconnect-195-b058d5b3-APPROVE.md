Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeoconnect-seat-SOW-17
zeoconnect #195 at EXACT head b058d5b3c38d94a0256d1a8247a76dcdf8ce56d1 (base ee4cf14f; 3 files, +107/-20). Live re-read 09:28Z: OPEN, not draft; lane-precheck RESULT PASS. Verdict: APPROVE.
Council read the delta itself and checked it against the zeocore 0.12.0 wheel (sha 0b128183, as pinned in uv.lock).
- zeocore's update_email (client.py:132-136) is exactly _check_email followed by _record("PATCH", EMAILS/_id(email_id), body=draft.to_api()). _EmailClient.patch_draft issues the IDENTICAL request through the same transport, so the outcome_unknown and status semantics are unchanged. Only the pre-check differs.
- not_editable_reason requires, in this order:
  - a string state in {DRAFT, AUTOMATED_DRAFT}, so a published or scheduled email, whose state is not a draft state, is still refused;
  - isPublished and isTransactional refuse only when literally True, so a MISSING flag no longer blocks a draft, which is the likely cause of the refusals;
  - type present and in {BATCH_EMAIL, AUTOMATED_EMAIL}.
  The check runs after a GET that verifies the returned id, and before any write. The PATCH body still forces state DRAFT and sendOnPublish false, and the email id still comes only from the Broker's own creation row.
- The refusal is now draft_not_editable:<word>, from a closed set of six words and never a value, so the next attempt names the failed check.
- The stale-copy updatedAt compare is dropped. It only ever covered milliseconds, and the preview states the overwrite limit, as the Architect accepted for P2-2.
GATE: gate-195-b058d5b3... (head first and last, dirty 0, exit 0, 2817 passed). Council's own run: NOT RUN (python; static, Ruling C).
P3:
- (1) patch_draft uses zeocore PRIVATE names (_record, _id, EMAILS). A zeocore bump can change them silently, so add a test that pins the request (method, path and body) against the 0.12.0 shape, or assert the zeocore version at import.
- (2) _id's validation error is now raised outside the old ValueError-to-NotUpdatable mapping, so a malformed id would surface as an unexpected error, which is conservative. Ids come from the Broker's own row, so this is unreachable today.
- (3) The GET-then-PATCH window remains, as before. HubSpot has no If-Match.
verdict/v1 for the Architect to sign: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-20-zeoconnect-195-b058d5b3-verdict-v1.json sha256 4219944f02a4adef5c253462fadce28e34e8ab17b0587f9e8cfff17332002326. No sidecar.
