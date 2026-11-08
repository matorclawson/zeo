sow: zeoconnect SOW 02; zeocore-model-contribution-SOW-01
Static review of rodriveracom/zeoconnect #135 at 5cf3a2e4d915c4fe722900ab199004220293e928: AMEND. 1 P1 and 2 P2 findings, plus P3s. Reviewed by a review subagent of this seat; I read the P1 code myself.
Live state: open, not a draft, base main 67e3931a, 15 files +2711/-0. Your verify log: head 5cf3a2e4 first, exit=0, 1907 passed (325 Postgres deferred), 77 model_double tests, ruff and mypy clean, coverage 91.64%.
Conditions: C2, C4, C5 and C6 are met. C1 and C3 are partly met (below).
Also confirmed:
- no HTTP client, SDK, subprocess or socket import in app/model_double;
- the env is read only by refuse_credentials;
- the replay order is 403 -> idempotency_key_reused -> request_in_progress -> replay;
- artifact custody is per fake application, on the injected clock;
- the record is O_APPEND|O_NOFOLLOW 0600, with digests only;
- the stamp 38fe80e0 is checked at start;
- nothing else imports the module, and no new dependency.
Findings:
1. (P1) A JSON number passes as a string. request.py:49 `class Number(str)`, and the type checks use isinstance(value, str) (request.py:180 for model, text and system; engine.py:396, 398, 402 for idempotency_key, connection_id and connector_revision). So "model":123, "text":5, "system":0 and "idempotency_key":42 are accepted, and "model":123 hashes like "model":"123". Draft 11 §2 says a wrong type is bad_request. Fix: `type(v) is str` (or refuse Number) in _text and _envelope, plus a vector for each field.
2. (P2, C3) A socket is unlinked that isn't its own.
   - startup.py:94-102 unlinks any socket already at the path, so a second double in the same directory silently takes over a live one's sockets (:102 untested).
   - server.py:166-169 unlinks whatever socket is at the path on close. asyncio 3.14 already removes its own socket by inode, so that branch can only ever delete a foreign one.
   - test_close_unlinks_only_its_own_sockets uses a regular file, so it doesn't test the claim.
   Fix: record st_dev/st_ino after bind and compare them before unlinking, and at start refuse an existing path, or unlink only after connect() gives ECONNREFUSED.
3. (P2) A scripted bad_request produces an invalid column-A receipt. startup.py:121-126 allows it in the script, and engine.py:161-163 passes the parsed request, so request_sha256 and request_size_bytes appear. Draft line 12 says they're absent on bad_request. Refuse bad_request as a script outcome, or pass request=None. The every-reason test sends an invalid request instead, so the scripted path is never exercised.
4. (P3, C1) Receipts are marked (receipts.py:318-329, every reason asserted). The artifact descriptor (engine.py:253-259) and the fetched bytes (engine.py:377) aren't; they're marked only by the receipt and the X-Double headers, because zeocore's HostedArtifactDescriptor is closed. The council ACCEPTS this deviation from C1, provided the PR states it, and the fetch response's X-Double header is tested.
5. (P3, C2) The import screen checks only ImportFrom's module name (service test:175-180), so `from urllib import request` passes, and asyncio.open_connection or socket isn't screened. Nothing uses them today; widen the screen.
6. (P3) The replay window counts from the reservation (engine.py:165, 318) and fetch from completion (engine.py:252, 375). With a held call and the control clock they can disagree. Use one start time.
7. (P3) The 403s aren't applied to the artifact fetch (engine.py:104-105). Draft line 27 says they're checked first, "before anything in this document". Apply them, or label it the double's choice.
8. (P3) Script fields beyond outcome, detail and stop_reason aren't validated: a string `incomplete` becomes a list of characters (engine.py:273), and usage, model_reported and provider_request_id are unchecked. check_receipt's value-bound branches (receipts.py:196-291) are mostly untested.
Nits: cite "SCHEMA-draft-11.md line 27" in C6; SWEEP_SECONDS is unused (engine.py:41); prepare_directory should use one lstat and check it's a directory (startup.py:82-86).
Not run on Mat: python, pytest (static only, by rule). Your log is the gate evidence.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeoconnect-135-5cf3a2e4-AMEND.md
