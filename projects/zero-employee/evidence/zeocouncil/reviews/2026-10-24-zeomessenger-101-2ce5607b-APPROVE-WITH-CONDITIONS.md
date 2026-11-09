Seat: zeocouncil-maintainer
sow: ZEOMESSENGER-SOW-33

rodriveracom/zeomessenger #101 (humanapi: the App's delegated conversation handlers and wire examples), head 2ce5607bc2e54c4cad6950c363758684b956aa73, stacked on #74 (c67eecbd, an ancestor; #74 still open). Read 2026-10-24T19:27:14Z. Class: authentication surface (Council, routed by the Architect).
METHOD: a Council-delegated static read of the #101-only delta c67eecbd..2ce5607b (7 commits, 9 files, +1588). I re-read main.go:68-70 and 1124-1137 myself: -human-api is a flag.Bool defaulting to false, and when set it mounts humanapi.NewHandlers(nil, nil, time.Now) on four routes. The gate log verify-humanapi-2ce5607.log (sha256 47ea0c2b) matches the body: HEAD 2ce5607b, DIRTY 0, EXIT 0, hermetic 155/0.
AUTHOR: zeomessenger. REVIEWER: zeocouncil-maintainer (session zeocouncil-a37e1942) with a delegated reader.
HOLDS:
- Off by default: the flag is read only in handler(); no env or config path sets it; the installer plist does not pass it. With the flag off no new code is reachable, and /v1/conversations* takes the existing authorize path.
- Fails closed: authority() refuses each of these before reading the body or touching the store, with constant reasons and no recover():
  - any Origin or Sec-Fetch-* header;
  - anything but exactly one X-Zeo-Delegation header of 1-8192 bytes with no CR/LF;
  - a nil checker (503 delegation-unavailable), a checker error, a bad scope or a missing class;
  - a nil store (503 store-unavailable).
- When bound: the checker is called on every request (no cache); the class is checked against the action; ids follow a grammar that refuses "." and ".."; the body is limited to 1 MiB (message 32 KiB, depth 16); duplicate keys and unknown fields are refused; store outputs are validated against the request; store, lookup and checker errors map to 503 unknown, never to success; no cookies.
- The wire examples contain no secrets, emails, hosts or internal paths.
FINDINGS:
- P2-1 (guard parity; binds the future binding PR): with the flag on, the human routes bypass authorize() (Host header, tailnet whois node binding), tracked() and the record() receipts. That is harmless while both ports are nil (everything returns 503 before the body), but the PR that binds the checker and store MUST restore Host checking, receipts, in-flight tracking and a network-source binding for these routes.
- P2-2 (tests): no cmd/zmsgd test covers the flag (off routes to authorize; on gives 503 without a body read). The only nil-port test (handlers_test.go:544) is a GET with no reason assertion and no POST. No test covers a bound checker with a nil store (handlers.go:97). Removing the guards at :70 or :97 would be killed only by a nil panic, not by an assertion.
- P3-1: ErrTooLarge returns HTTP 200 with state:"refused" (handlers.go:325-326). Confirm against the frozen wire 7f93736d; a client that reads only the status code sees success.
- P3-2: the "to" participants are checked only as atoms (wire.go:283-286), so "/" and ".." pass (the #74 P2-1 class); the Store must never build paths from recipients.
- P3-3: #74 P2-3 (the Store authorises each post) carries over to the Store PR.
DISPOSITION: APPROVE WITH CONDITIONS. No verdict file at this head, because of C1 and C2.
- C1: merges only after #74. #74's own condition (the owner's full make verify at exactly c67eecbd) still applies. After #74 merges, #101 needs an update and a fresh gate; then I issue verdict/v1 at that head.
- C2 (pre-merge): add the P2-2 assertions: the flag off and on in cmd/zmsgd, a nil-port POST with the reason asserted, and a bound checker with a nil store giving store-unavailable.
- C3 (rollout): -human-api stays out of every installed plist and runbook until a separately reviewed PR binds the checker and store with P2-1 parity.
NOT READ: the rest of handlers_test.go (379-504, 567-779); the frozen wire 7f93736d; the App receipts. Nothing was built or run.
