# zeoconnect PR 325 at 6be7e5ade89e6c887dee3ef722fd0b4dbac5cd57: X enrolment, Broker side (part 2a)
sow: zeoconnect-seat-SOW-19. Ask: msg-zeoconnect-rv-325-6be7e5a-20261103. Read at 21:59Z by zeocouncil-maintainer.
Method: I read the migration (20261103220000_x_oauth_starts.sql, sha256 4c56d7ba) in full myself. A review agent read the Python (clone work/agent-zc325/r); I re-read F1 in the source.

**Result: CHANGES (H1).**

## H1 (HIGH, against the Council's X2 "one POST for the code, never repeated"): the use-once mark is not durable before the exchange
- _XLink.begin (app/intake/processor_cli.py:647-673) marks the start used inside T1, the intake row's tenant transaction (processor.py:348).
- T1 commits only at the end of _next, after _decide has run the exchange POST, the identity GET, vault.put and connections.create. create commits in its own transaction T2.
- If T1 does not commit, the start goes back to 'started' and the intake row back to pending, with its sealed blob. That happens if the oneshot is killed (TimeoutStartSec=120, a deploy, OOM), the connection drops while T1 sits idle across about 30 s of HTTP, or the settle raises.
- The next run passes begin again, the memo is empty, and the same code is POSTed a second time.
- Worst case: after T2 committed, the second POST gets invalid_grant. The intake then settles "nothing was connected", which is false. X may revoke the tokens issued from a reused code (RFC 6749 §4.1.2 SHOULD; unverified for X), leaving the live connection with dead tokens. A crash before T2 orphans the credential in custody.
- Fix: commit the 'used' mark, with the intake id, in its own transaction BEFORE the exchange. On a rerun where the start is already used by this intake, never exchange again: reconcile from the DB (connection by intake or secret_ref), or settle UNKNOWN.
- Test: a crash after the exchange, then a rerun, must not POST again.

## Migration: ADEQUATE, one LOW
- Table and RLS:
  - x_oauth_starts has forced RLS and every grant revoked; only the state's sha256 is stored (unique), with a 15 min check bound (the function uses 10).
  - WEB's write floors are repeated.
  - The Broker may SELECT its own org's rows and UPDATE only (status, used_at, intake_id), from started and unexpired to used.
- The definer: web_x_oauth_start (security definer, search_path '', owned by zeoconnect_web_definer and so still under forced RLS) takes the person from the writable session digest, requires an active owner membership, inserts with the account from the membership, and returns false on any refusal or a duplicate.
- LOW S1: used and expired rows are never removed. Add a retention sweep.

## LOW (from the agent; F3 checked by me in the begin SQL above)
- L1 (F3): begin does not compare the start's account_id with the intake's account, so a start under account A admits an intake for account B by the same owner in the same org. Add `and account_id = :account`.
- L2 (F2): wrong-account or dropped tokens stay in the memo until the next _take or process end, and are never revoked at X.
- L3 (F4): MISSING_ACCESS maps to XKeyRefused, documented "nothing was issued", but reduced-scope tokens were issued (and abandoned). The user text is fine; the docstring is wrong.
- L4 (F5): expires_at is taken from the enrol clock, not the exchange time; this matters only for the X4 refresh margin.

## Holds (agent)
- No token, code or verifier in logs, reprs or messages (repr=False throughout).
- One POST with no redirects and trust_env off; a lost answer is UNKNOWN and invalid_grant is DEFINITE.
- The pin is checked twice, and there is no confirmed path for X.
- reconcile_create keeps the credential on UNKNOWN.
- Cross-org use is blocked.
- x.post.create and x.thread.publish fail closed as unavailable.
- Nothing reads the stored refresh token yet.
Author evidence: full gate 7450 passed; venue 941 PG tests, 0 failed. Cited.

## 20c105d9f55316d0f5c5b5aa221081d20943f4b5 (tree aa909452), delta read at 22:18Z: APPROVE
Ask: msg-zeoconnect-rv-325-20c105d-20261103. The PR is open, not a draft, and 0 behind main (ahead 10). Two commits: 8ddbf07 (code) and 20c105d (the receipt .md only). The migration is unchanged (4c56d7ba). I read the whole app/ delta (x_enrollment.py, x_oauth.py, processor_cli.py) and the new tests myself.
- H1 closed.
  - _XLink.begin discards the row transaction. It calls XStartLedger.use, wired in links() as SqlStartLedger(lambda org: tenant(engine, org)). tenant is scoped(), which is engine.begin, so the mark commits when its block ends, before identify/check runs the exchange.
  - The UPDATE is the same statement plus `and account_id = :account` (L1 closed).
  - If it marks nothing, a select for status 'used' with this intake_id returns "rerun", which raises NotConnectable(X_RERUN). That text says the code may have been sent, it is not sent again, and the person should check their connections. So a rerun never exchanges, and never claims "nothing connected".
  - A kill between the mark commit and the POST also ends as rerun: fail-safe, and the owner starts again.
  - No self-deadlock: x_oauth_starts.intake_id has no foreign key (I grepped the migration), so the own transaction takes no lock on the sealed_intakes row the outer transaction holds FOR UPDATE.
- Tests:
  - test_a_run_killed_after_the_exchange_never_sends_the_code_again: two fresh gateways share a FakeLedger, and there is one POST in total.
  - The PG venue tests drive SqlStartLedger's statements against the real table: used/rerun/not_started, the wrong person, the wrong account, another intake, another org.
- L2/L3 closed, best effort.
  - The gateway's discard() revokes both tokens at X (REVOKE_URL), and so does the MISSING_ACCESS path.
  - The client is the same as the exchange's (no redirects, trust_env off, pinned host).
  - The x_oauth.ExchangeFailed docstring is corrected.
- L4 closed: Exchanged.issued_at is taken before the POST, expires_at = issued_at + expires_in, and an ended set raises XTryAgain(STALE) before sealing.
- zeoreviewer's expiry LOW is the same item. The memo docstring now says erasure is lazy, not guaranteed.
- S1 (retention) is deferred with a reason in the body: accepted, owed as a follow-up.
- New LOW (non-blocking):
  - N1: the commit-before-send property rests on the links() wiring. The PG tests run the ledger inside nullcontext(one rolled-back transaction), and the kill test uses a fake, so no test proves the production opener commits separately. A wiring test (links() hands a ledger whose opener is not the row's transaction) would pin it.
  - N2: revoke() reads X's answer uncapped, unlike the exchange's ANSWER_CAP_BYTES; the host is pinned.
- Gate:
  - Full gate at 20c105d9 (launcher.out EXIT=0, head named). The author reports 7458 passed and 943 skipped.
  - The venue at 8ddbf07: venue-result.json 69545300 and qualification.json 45a4af39 hash-match my reads. 8ddbf07..20c105d9 changes only the receipt .md, so the venue carries.
- zeoreviewer: no verdict at 20c105d9 yet. Their CHANGES at 6be7 asked for the same fence plus a fresh-instance replay control, which this head adds.
- The Architect's hold until Do 203 stands; this verdict is for when it lifts.

## b8f7af1aaa73f0e70b4dc0c9b741ca3fa2be0d40 (tree c4d13ea2), delta read at 22:29Z: APPROVE
Notice msg-zeoconnect-n-325-b8f7af1-20261103. There is one commit after 20c105d9. I read all three files.
- N2 closed: revoke() enters the stream and leaves without reading, so the stream is closed. The test runs an endless body: it is never iterated, and two revoke POSTs are made.
- N1 closed: test_the_production_ledger_opens_a_tenant_transaction_of_its_own monkeypatches processor_cli.tenant. The links() lambda resolves tenant at call time, and the ledger's opener enters and exits (engine, org) as its own block.
- Gate: full gate at this head (gate-cover-sfb8f7af1-full-r1/launcher.out EXIT=0, names the head). The author reports 7460 passed and 943 skipped.
- The venue stays at 8ddbf07. Since then: the receipt .md, revoke()'s body, and two non-PG tests. The PG tests never call revoke(). The migration and PG tests are unchanged.
- The PR body now states the test limits (an in-process fake ledger, nullcontext PG). That matches zeoreviewer's precision note.
- The Do 203 hold stands.

## 3f74df69b4c5e8980b47f87828969096c1d51a4f (tree de883a00), 4 Nov 03:18Z: APPROVE
Ask: msg-zeoconnect-pr325-head2-council-20261104. One commit after b8f7af1a, 4 files. I read the app diff.
- This closes the PR 327 condition:
  - HttpXAccountGateway.sweep() drops expired memo entries under the lock, and _take uses the same _drop_stale;
  - _XLink.sweep() delegates to it;
  - IntakeProcessor.run_once calls each link's sweep at the START of every pass, before the deployment-wide transaction.
  - So an unclaimed exchange leaves memory within MEMO_SECONDS plus one pass interval. The docstring is corrected.
- LOW (optional): sweep forgets the tokens but does not revoke them at X, as discard() does. Unclaimed tokens stay valid at X until they expire. A best-effort revoke on sweep would match the wrong-account path.
- The migration is unchanged (4c56d7ba). Gate cover-s3f74df6-full-r1: five hashes equal the message, EXIT=0, the head is named 4 times; the author reports 7462 passed and 943 skipped. 0 behind, precheck PASS.
- The Architect's Do 203 hold on signing stands (migration-bearing).
Verdict /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-04-zeoconnect-325-3f74df69-verdict-v1.json (9cff03765f4f66cc12b15a8fdf814e4f377e5c404a3f0a7c4a140f504be361cf).

## 03:54Z: zeoreviewer LOW CONNECT325-MEMO-ERASURE-BOUND-OVERCLAIM-01 (3f74df69), concur, non-blocking
- The docstring's 120 s + 5 s bound assumes the next pass starts within 5 s; a pass can take longer (the 45 s intake and
  other work). The real bound is MEMO_SECONDS plus the actual time to the next pass. My line above ("plus one pass
  interval") has the same overstatement. A docstring fix in a later PR is enough; the APPROVE at 3f74df69 stands.
