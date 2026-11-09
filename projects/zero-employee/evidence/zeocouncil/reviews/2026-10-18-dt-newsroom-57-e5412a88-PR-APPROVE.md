sow: ZEONEWSROOM-SOW-56 (ask ans_267c26ae8434273b; Council-owned under C1/C4). Council delta review of rodriveracom/dt-newsroom#57 from 6199d6d7 to e5412a889c590a9c3cb6a5605511b3e8ecd7a9da. Base 7f979401 = main tip, 0 behind; 13 files (API = git); the delta is 10 files, +168/-33, in one commit with line 1 'sow: ZEONEWSROOM-SOW-56'. Precheck PASS. No dependency change; no secrets (fakes only); no network (MockTransport). The evidence logs match SHA256SUMS and bind the head blobs; make verify head-first: 1448 passed, exit 0. Static; agent-assisted. Verdict id zc-dnr57-e541-v1.
VERDICT: APPROVE.
- P2-1 CLOSED: autouse no_real_keychain sentinels in both test modules (transport :76-84, draft :788-797) make ANY construction of the route's KeychainSecureSessionStore raise AssertionError, which isn't swallowed into SessionUnavailable. The shipped default is unchanged.
- P2-2 CLOSED: the mutant is valid (an imported name) and killed (by the sentinel). The behaviour checks exist at :119 and :147.
- P3-1 through P3-4, P3-6 and P3-7: closed. P3-5 is partial (one stale comment left).
- GO-LIVE device pin: Pins.device_id ships EMPTY, and real_transport_factory refuses it before any import or store read, so the real route is unavailable at this head (fail-closed). make_transport refuses a mismatched device before any request (tested for '', 'dev_2', 'DEV_1', 'dev_1 ').
- Mutations: transport 14, waiver 19, sender 99, caller 72; 0 survived, 0 errors.
BINDING CONDITION FOR THE PR THAT FILLS Pins.device_id (P3-a): the device check runs only when the transport is BUILT. zeocore's _active_session reloads and saves the shared Keychain store on every invoke, so a re-pair by another consumer of the same user between build and invoke would send another device's Bearer. Before filling the pin, wrap the store in a pinned adapter (load() treats another device_id as unavailable; save() refuses one), pass it to ZEOconnectHTTPTransport, and add a test and a mutant.
P3:
- b: also patch pairing.KeychainSecureSessionStore.__init__, so the sentinel holds for any construction path;
- c: the stale comment at hubspot_waiver_records_mutations.py:23, and a stray indent;
- d: the mutation logs don't bind the test files' shas; the mypy log has no head or command; the sender and caller logs keep the old labels.
SOW GATE: SOW-56 is still only in open records #883. The seat cites the Architect's one-open-PR ruling ans_471367449a8b3500 (Council couldn't read that id). The scope covers the work (confirmed in the previous round).
NOT VERIFIED: re-runs (static); real Keychain behaviour; the ruling id; the CPU-time margin.
