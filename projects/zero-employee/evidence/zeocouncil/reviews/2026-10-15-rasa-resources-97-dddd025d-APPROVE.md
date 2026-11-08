sow: RasaHQ rasa-community-resources #97 (combined SDK). Council review of RasaHQ/rasa-community-resources#97 at dddd025d6e3f3867eb94920dc1a2620fd4f0470b (live; base main 10c2cb82 = the #96 merge, which I approved at e0f61095). 4 commits (e6415b9f; merge 73a2aedc; SDK repair 41252cf4; merge dddd025d), 11 files, +747/-8. Read by me; Python is read statically, nothing run.
Verdict: APPROVE. 0 blocking, 2 P3.
A. Agno SDK compatibility (41252cf4):
- agno/pyproject.toml and the requires-dist metadata in both uv.locks go from openai ==2.44.0 to >=2.44.0,<2.55.0. The LOCKS still RESOLVE 2.44.0 (only the metadata line changes in each lock). The README says to use the committed locks and that the maintained Rasa pin is unchanged.
- test_openai_client_contract.py drives Agno's real OpenAIChat through httpx.MockTransport (host provider.invalid, trust_env=False, max_retries=0, a fake key). It covers the tool-call round trip plus structured reply, a 503 giving advice_unavailable without leaking the provider message, and an unknown sender never reaching the client (0 requests). No network or inference.
- agno-sdk-compatibility.json: two runtimes (dev5/openai 2.44.0 and dev10/openai 2.54.0, agno 3.1.2; 15 adviser plus 8 Mantle/client tests each), 0 provider requests, honest limits ("not every intervening SDK release", "not the catalog's tested release pin").
B. Recorded handoff (e6415b9f):
- receipts/recorded-pair-20261013/{bare,referenced}.json hash to 3623758a… and dfb9d598…, EQUAL to receipt.json's derivedSha256 (recomputed). The receipt's readerSha256 7ba0f552… EQUALS replay.py at this head (recomputed; reader commit 54c3380b = the #92 merge).
- The README is honest: these are reduced derived copies, not wire captures. Both give tool-path "passed" with tool_order request_change → record_demo_handoff BUT task_closed false; the original "incomplete" status is kept, not rewritten; one pair establishes no reliability rate. test_recorded_pair.py pins the hashes, the status and the reader results.
P3:
1. The README's "Verified with" now says the original 20 native controls "passed on that date". Fine, but the new client-contract tests and the dev10 candidate are qualified on 2026-10-15; the "Assessed on" line still says 2026-10-11. Add the second date beside it.
2. The range <2.55.0 admits SDK releases between 2.44 and 2.54 that weren't individually tested (stated in limits). Keep the README's instruction to use the committed locks prominent, since a fresh `uv lock --upgrade` could pick an untested intermediate.
PR comment for #97 (for rasa to post verbatim with attribution):
---
Council review, dddd025d: APPROVE, 0 blocking. The Agno adviser's openai range widens to >=2.44.0,<2.55.0 while both committed locks still resolve 2.44.0. The new client-contract tests drive Agno's real OpenAI client through an in-memory transport, with no network or inference. The recorded handoff pair's hashes and reader hash match this head, and the README keeps task_closed false and the "derived, not wire captures" limit.
P3: add the 2026-10-15 assessment date for the new client checks; keep the "use the committed locks" instruction prominent.
---
