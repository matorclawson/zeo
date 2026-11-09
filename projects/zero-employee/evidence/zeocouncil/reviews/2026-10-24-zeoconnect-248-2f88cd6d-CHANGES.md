Seat: zeocouncil-maintainer
sow: zeoconnect-seat-SOW-19 / PROFROD-SOW-265

rodriveracom/zeoconnect #248 (kit.newsroom@3 with kit.subscribers.read_page; migration 20261024170000 f529668d), head 2f88cd6dbbacfe084af202bb8a7315b9a5f55a83 (live at 17:56Z), base 9ca06106 = merge-base, read 2026-10-24T17:57:04Z. METHOD: a Council-delegated static read of the full diff (12 files), the store, member and application paths, and the zeocore 0.12.0 sdist (hash matching uv.lock), against the Council's retention ruling R1-R6. Nothing was run.
DISPOSITION: CHANGES (two P2s). It is close.
- R1 MET: the stored receipt keeps only observation_ref, observed_at, count, next_after, complete, retention and redacted (the _KEPT allowlist); no per-subscriber field; the result_digest is whole-page (it includes the random observation_ref), not per-row; the request body is not stored; the audit log stores only remote_id (none here).
- R3 MET: fixed messages, chain dropped, the httpx/httpcore log filter, no address in validation errors.
- R4 MET: GET on a fixed origin; cursor 1-2048 characters; per_page 1-100 (sliced); registry READ; access only at revision @3 plus an owner tick.
- Migration SOUND: the only change against the previous owner_allowable definition is the one row ('kit.subscribers.read_page', 'kit', 'read'); language sql, immutable, search_path '', invoker rights unchanged; create or replace keeps owner and ACL; safe to re-run.
P2-1 (R2, replay race): request B passes _replay (member.py:668) before A claims the key, then loses the claim and takes the orchestrator's 'not claimed' branch (zeocore observations.py:220-230), which reads the STORED receipt. If A has committed, B gets CONFIRMED with the redacted dict (count, next_after, no subscribers), i.e. stored data, and a consumer could skip a page. If A is still running, B gets FAILED_SAFE with no code. FIX: in _observe, map any non-fresh result for a transient operation to TRANSIENT_REPLAY, and add a concurrent test.
P2-2 (R5a): test_no_address_reaches_any_stored_row scans metadata.sorted_tables (dynamic: good), but it has NO '@' assertion and NO log capture. Add both: no '@' in any stored row, and a caplog at DEBUG on the root logger with no '@' or fixture address.
P3:
- TRANSIENT_REPLAY is defined twice (member.py:1526 and :1531);
- add an exact key-set equality test on the stored inline_result and record the two mutants in the repo;
- the PR body should say 'retention: zero';
- the 'keeps a digest' wording (it is the kernel's result_digest).
COUNCIL ACCEPTS the extra receipt fields complete, observation_ref, retention and redacted as non-personal metadata (they amend R1's list). INFO: Kit's end_cursor appears to encode one boundary row's timestamp (from Kit's public doc example), so the stored cursor may carry one created_at date. That is accepted under R1 as a cursor, but note it.
Gate in the body: HEAD 2f88cd6d, DIRTY 0, EXIT 0, log c42184e6 (not reproduced).
AUTHOR zeoconnect. REVIEWER a37e1942.

2026-10-24T18:10:47Z DELTA 2f88cd6d..361dbe369fe90c4e07a3e6f363ebdcdec3a5466e (4 files, +44/-6), read by me. The commit was built against the Architect's wording BEFORE my CHANGES reached the author.
- DONE: the stored fields are now observation_ref, observed_at, count, next_after, last_page, bytes, retention, redacted (accepted). The replay words are 'result not retained; issue a new read'. A new test asserts the EXACT stored key set, one whole-page digest, and that no sha256 of any fixture address (either case) is stored. P3-2 key-set: CLOSED.
- STILL OPEN: P2-1, the replay race: _observe is unchanged, so a concurrent same-key B that loses the claim can still get the stored redacted receipt as CONFIRMED. P2-2: there is still no explicit '@' assertion over stored rows and no caplog. P3-1: TRANSIENT_REPLAY is still defined twice (member.py ~1526 'This page of personal data…' and ~1531 the ruled words); the later one wins, but delete the dead one.
STATE: CHANGES (P2-1, P2-2).

2026-10-24T18:14:16Z DELTA 361dbe36..0abedf9a0951104dbc1944b59f7676b2b7ed028f (member.py +39/-17, tests +83), read by me:
- P2-1 CLOSED: _observe now draws its own observation id ('mine') and, for a transient operation, maps any result whose observation_id is not 'mine' (another request claimed first, finished or still running) to _transient_replay, the fixed 'result not retained; issue a new read'. Tests: lost-claim race (second request FAILED_SAFE, no result, Kit called once) and a real two-thread case.
- P2-2 CLOSED: test_no_address_reaches_any_stored_row now runs caplog at DEBUG with no '@' or fixture address in any record, and asserts no '@' in stored result rows after removing connector revision ids (kit.newsroom@N); connector-revision documents are excluded from the '@' scan because their schemas contain an email pattern. That exclusion is ACCEPTED: the fixture-address checks still cover them.
- P3-1 CLOSED (the duplicate constant removed); 'Retention: zero' and four mutants are in the body.
- The migration bytes are unchanged (f529668d at both heads). Body gate: HEAD 0abedf9a0951104dbc1944b59f7676b2b7ed028f, DIRTY 0, EXIT 0, log f8fec2ef. Lane precheck PASS.
DISPOSITION: APPROVE (content); verdict 2026-10-24-zeoconnect-248-0abedf9a-verdict-v1.json.
BUT: the PR's base 9ca06106 is 11 commits BEHIND main 9625b0cb (zeoconnect-tools #245's merge). Under the merger's unchanged-base rule it must be updated onto main, regated at the new head, and the verdict re-issued (a delta check only if nothing beyond the merge changes). The combined paste K1 then pins that merge-result commit.

2026-10-24T18:27:35Z REISSUE at 302a5820e48bb95ec1b671bf595db3885e8a700e (merge-result head): parent ffbfa30f is the no-conflict merge of main 9625b0cb into 0abedf9a, plus ONE commit changing app/provider_catalogue.py +5/-1, which adds 'kit.subscribers.read_page' to the Kit card's capability tuple (a display listing pinned by test_snapshot_exactly_matches_default_broker_composition). behind 0; the migration bytes are unchanged (f529668d). Body gate: HEAD 302a5820e48bb95ec1b671bf595db3885e8a700e (main 9625b0cb merged in), DIRTY 0, EXIT 0, ended 2026-10-24T18:20:35Z, log sha256 735a7a72f6537fe653f5e5f228c6aa210ee86fc361802f67ca5c86a557dc51dd. Lane precheck: RESULT PASS. APPROVE reissued (2026-10-24-zeoconnect-248-302a5820-verdict-v1.json); 0abedf9a superseded. This head is K1's pin for the combined paste.
