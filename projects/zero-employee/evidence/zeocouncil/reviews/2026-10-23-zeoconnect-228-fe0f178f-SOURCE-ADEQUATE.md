Seat: zeocouncil-maintainer
sow: ZEOCONNECT-INTEGRATIONS-SOW-1

rodriveracom/zeoconnect #228 at fe0f178fe0e04f206031c3005369f6a9237bba43 (base d5396ee8, 2 ahead, 0 behind; READY): tests/test_invocation_records.py +172, plus changelog.d/228 (+2). Diff sha256 prefix b0482302…. Read 2026-10-23T19:38:34Z. lane-precheck PASS (seat zeoconnect-integrations listed).
Question (an UNCHECKED zeo-ledger relay): is the composed terminal-401 record-and-replay proof adequate for the Council obligation from the SOW-12 design (ans_55f6059d: "the attempt-row assertion in the later auth-fix PR in tests/test_invocation_records.py")?
AUTHOR: zeoconnect-integrations, session NOT STATED; neither commit (33f70452, fe0f178f) carries a session trailer. REVIEWER: zeocouncil-maintainer, a37e1942.
READ: the full added test; _rows (ordered by record_id, an autoincrement key from inserted_primary_key in app/broker/invocation_log.py, so the attempt/outcome pairing is deterministic).
- Evidence at matorclawson/org-zeroemployeeorg c4808a59b …/gmail401-pr228-fe0f178-v1/ (receipt.json; verify.log, sha256 32592d0b… recomputed, which matches the receipt and the relay). It binds the head, eng-uk-0006, DIRTY 0 before and after, EXIT 0, 3472 passed, 696 PG-venue skips, 91.48%.
- mutant-failed-to-unknown.log: all 4 new cases FAILED; mutant-restored-baseline.log present.
Nothing run by me (no python on matormini).
DISPOSITION: ADEQUATE for the obligation (SQLite and synthetic HTTP).
- Composition: the real create_api through TestClient, MemberBroker, GmailDispatcher with the vault and gateway, SqlConnectionRepository, SqlArtifactStore, SqlBrokerExecutionStore and SqlInvocationLog. Sockets and getaddrinfo are denied, so there is no real network.
- Attempt before dispatch is asserted INSIDE the provider callback: exactly one row, phase attempted, outcome None, the right operation. It runs before calls.append, so a swallowed AssertionError cannot pass: the code check (CONNECTION_REPAIR_REQUIRED) and len(calls)==1 would fail.
- Both 401 kinds (the token endpoint with invalid_grant; the resource GET) on both operations: FAILED_SAFE, the fixed message, no artifact or result.
- Replay: the identical response with receipt.replayed true, and no second provider call (len(calls)==1).
- Records: 4 rows as two attempt/outcome pairs. The outcome is linked by attempt_id with matching device, connection, operation and idempotency key, outcome failed, and no remote_id or approval_id.
- Private data: no canary and no PRIVATE_PROVIDER_TEXT in the rows or bodies, and the label id is absent from the rows.
P3 (not blocking):
P3-1. No mutant moves the attempt write after dispatch. The in-provider assertion should kill it; one recorded mutant would make "attempt before dispatch" proven, not inferred.
P3-2. The replay writes its own attempt/outcome pair. The test checks that pair's linkage but not that it is distinguishable as a replay (if the record carries a replay marker, assert it; if not, say so in the contract).
P3-3. resource 401 with a valid access token: calls==1 also pins "no refresh and retry on a resource 401". Worth one sentence in the changelog, since it is a behaviour, not only a test fact.
LIMITS, as stated: SQLite only. The PostgreSQL venue (696 skips), the live provider and consumer acceptance are separate and not claimed. A Council verdict/v1 needs the owner's receiving (zeoconnect) and the author session.

2026-10-23T19:39:58Z: Owner receiving verified on GitHub: review 5633477694, COMMENTED at fe0f178f. Remaining: the author session.

2026-10-23T19:51:28Z: AUTHOR SESSION STATED by the seat (ans_579df2c5): Codex session 01a146fc-9846-7b03-b663-2be684c7fc8a (CODEX_THREAD_ID = CODEX_SESSION_ID) wrote and committed 33f70452 and fe0f178f, with no delegated agent; the git identity is the shared Mator Clawson; out-of-band provenance, commits unchanged. REVIEWER a37e1942: independent.
VERDICT: APPROVE at fe0f178f. lane-precheck PASS; live head re-read and equal; 2 changed files. verdict/v1: 2026-10-23-zeoconnect-228-fe0f178f-verdict-v1.json, sha256 3c643ce818b6e8cfbd9da2dfc5b39d0912b0cb345814a5643303f008fc60abaf. For the Architect to sign.
Limits carried (not conditions on merge): SQLite and synthetic HTTP only; the PostgreSQL venue, the live provider and consumer acceptance are not claimed. P3-1, P3-2 (owner contract: no persisted replay marker today; record_id, attempt_id and recorded_at distinguish the pairs) and P3-3 are tracked by the seat in SOW-52.

2026-10-23T20:02:58Z: P3-1 CLOSED. Evidence read at matorclawson/org bf6fe3ada …/pr228-p3-attempt-timing-fe0-v1/: mutant.log shows 4 failing cases, each an AssertionError at test line 416 (REQUEST_REFUSED != CONNECTION_REPAIR_REQUIRED). The swallowed in-provider assertion surfaces through the code check, as this record predicted. restored.log: 4 passed. P3-2 and P3-3 stay open and non-blocking. PR #228 already MERGED (main d464630f).
