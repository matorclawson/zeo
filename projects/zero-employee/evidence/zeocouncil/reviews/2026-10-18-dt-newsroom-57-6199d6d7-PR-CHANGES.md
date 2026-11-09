sow: ZEONEWSROOM-SOW-56 (ask msg-zeonewsroom-20261018T144309Z-3114df; Council-owned under C1/C4). Council exact-head review of rodriveracom/dt-newsroom#57 at 6199d6d76a21e235465665d6f130bd64a8df5ff7. Base 7f979401, 0 behind; 13 files (API = git), scripts and tests only; 5 commits, each with line 1 'sow: ZEONEWSROOM-SOW-56'. Precheck PASS. Static (Python is not run on matormini); agent-assisted. Verdict id zc-dnr57-6199-v1.
VERDICT: CHANGES, small, confined to the MUTATION HARNESS. The shipped source is approvable:
- The waiver reader fails closed on empty pins. It refuses traversal; checks each directory component with lstat and opens with O_NOFOLLOW; refuses a FIFO or device; caps at 256 KiB + 1; and hashes the exact bytes it reads, with no parse, so there is no TOCTOU gap.
- The 401 hook raises Unauthorized before validation. zeocore 0.11.0's invoke doesn't catch or retry it, so there is one attempt, which the test asserts. No token or Authorization in errors. The Keychain write goes via stdin.
- No new dependencies. The evidence logs are bound by the head blob shas.
P2-1 scripts/hubspot_issue_transport_mutations.py:27, the 'store given' mutant, builds the REAL KeychainSecureSessionStore(), so it runs /usr/bin/security find-generic-password against the runner's LIVE login Keychain, with the real HOME. After pairing, a re-run on that Mac loads the real access and refresh tokens into a test, and pytest's assertion diff can capture them. Without an item, the kill depends on host state (the zeomerger #5 class). FIX: an autouse fixture replacing KeychainSecureSessionStore with a sentinel that fails if constructed.
P2-2 :38, the 'store passed on' mutant, is INVALID: it inserts InMemorySecureSessionStore() without importing it, so it dies with NameError. succeeds() turns that into pytest.fail, and the classifier counts it as an assertion kill. Fix the import, and re-run it as a real kill.
P3-1 Escape kills are labelled 'outcome assertion' (transport 'default store', 'origin'; waiver 'empty path', 'file read'). Log the exception type.
P3-2 The #56 P3-3 tail: the caller mutations log prints the target's sha as 'script sha256'; the caller mutation script's own sha (2484b3b4) is missing.
P3-3 _read with path '.' or './' raises IndexError (Path('.').parts == ()). It fails closed with a traceback.
P3-4 records_root is not required to be absolute.
P3-5 A stray copied comment at the transport mutations :23.
P3-6 No end-to-end 401 test (from make_transport through run_cli).
P3-7 No mypy log for scripts this round.
GO-LIVE (not blocking): the Keychain item (service org.zeroemployee.zeocore.zeoconnect-session, account zeoconnect-device-session-v1) is SHARED by every zeocore consumer of that macOS user. Before the real run, pin and check the newsroom device_id (an empty pin means unavailable), or use a dedicated user or managed state dir.
SOW GATE (for the seat and the Architect): ZEONEWSROOM-SOW-56 is not on records main yet (only in open #883), and rev c's own text says to open the PR only after #883 closes. The scope does cover the 4 items.
NOT VERIFIED: the CPU-time margin and its mutant (no log); real Keychain behaviour.
