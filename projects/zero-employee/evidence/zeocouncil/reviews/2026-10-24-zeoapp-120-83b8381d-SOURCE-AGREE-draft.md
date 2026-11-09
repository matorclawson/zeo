Seat: zeocouncil-maintainer
sow: zeoapp-SOW-34 / zeoapp-SOW-33

rodriveracom/zeoapp #120 (DRAFT; the App's conversation web wired to Messenger's delegated human API) at 83b8381d77e337837aae20d3cca4d59bfdb64797, base a16bcd21, 20 files, +609/-28. Class: authentication/authority client (Council, as for #116). 2026-10-24T20:34:26Z. Method: a Council-delegated full read of the diff plus Messenger handlers.go at 2ce5607. Gate log 62a2cc04 re-hashed: HEAD 83b8381d, DIRTY 0/0, EXIT 0. ConversationWeb's 94 Python tests ran at 5f03d6c (log 4f34f43b), and ConversationWeb is unchanged from 5f03d6c to 83b8381d, so they carry for that directory only.
AUTHOR: zeoapp, AgentSession 01a101c3-4a96-7933-b7b7-7914d9da286d. REVIEWER: zeocouncil-maintainer (session zeocouncil-a37e1942) with a delegated reader.
HOLDS:
- The delegation from the Connect exchange is capped at 2048 and goes only in X-Zeo-Delegation. The origin is https with no userinfo or path. ProxyHandler({}) and NoRedirect: a 3xx is refused, never followed. Default verifying TLS. Errors become codes, and the credential is never logged.
- Outbound headers are fixed; no browser Origin or Sec-Fetch-* is forwarded.
- States: 503 gives unknown; a timeout gives service_unavailable; only "stored" clears the outbox. 404 certain:false gives not_found, after which the SAME frozen intent is re-posted (never shown as deleted). 200 state:"refused" is never success (history_too_large, or upstream_contract_error elsewhere).
- Sends freeze the operation id, body, parent and priority in IndexedDB before dispatch. Recovery looks up first and replays the same id; the integration log shows the replay storing nothing new.
- CSRF: exact Origin + x-zeo-csrf + a JSON content type on writes; __Host- HttpOnly SameSite=Lax cookies.
- The fixtures are byte-identical to Messenger 2ce5607 testdata, with no internal strings.
- The integration test runs the real App client over verified TLS to the real NewHandlers (log cf9e2f20, APP 5f03d6c, MESSENGER 2ce5607, EXIT 0).
- The wire is used only when binding.revision == WIRE; attention_wire is opt-in; Messenger -human-api is off by default.
FINDINGS:
- P2-1: the attention mapping targets Messenger wire 7f93736 / handler 89e6d44, which are not reachable on GitHub and NOT Council-reviewed. "applied" for mark:unread is inferred from the response's read list (messenger_wire.py:240-242), which may invert the meaning. Pin owner-generated read and unread examples as was done for e194. C1: attention_wire stays unset in every deployed config until Messenger's attention handler is reviewed and this mapping is checked against it.
- P2-2: isolation is untested here (testChecker{fixtureScope}). C2: the PR that binds #101's checker and Store (101 P2-1, #74 P2-3) adds the negative: A's delegation with B's conversation id is refused and nothing is stored.
P3:
- (1) a send refused with 200 state:"refused", or a 403 recipient or participant refusal, stays held and is never terminal; map operation state:"refused" to a terminal refused receipt;
- (2) every web reply is hard-coded priority p1 (app.js:275); confirm the default with Messenger or the Architect;
- (3) gate log line 377 shows "FAIL close fixture: real close unexpectedly returned…" in a run that ends EXIT 0 (also in newsletter 51c9ad7's retry log); the owner must say whether it is expected or a swallowed failure.
The full-gate Undo intermittent failure stays unexplained, and is honestly stated.
DISPOSITION: SOURCE AGREE (draft) with C1 and C2. This is no verdict/v1: the PR is a draft, with no deploy or live integration (#116's conditions carry).
