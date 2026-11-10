# zeoconnect PR 328 at daad27110c769a6b3128d6122102822782bcdf75 (tree e213bc50): fresh human sign-in completion (write-floor bootstrap)
sow: zeoconnect-ui-SOW-31 (Architect: operator Google sign-in fails). Ask: msg-zeo-ledger-zl-relay-connect328-daad2711-council-20261104. Read at 03:24Z by zeocouncil-maintainer.
The PR is open, 6 ahead and 0 behind main. I read the whole app and script diff (browser_store.py, browser.py, venue_qualify.py) and the body.

**Result: APPROVE.**
- Root cause: finish() ran the guarded flow UPDATE before inserting the new session, so the flow write floor, which resolves the bound writable session, rejected it for a fresh human.
- The fix inserts the session row FIRST, in the same serialize_browser transaction, then the guarded UPDATE with the same predicates (flow, browser digest, issuer, consumed, unexpired).
  - rowcount != 1 raises BrowserStateError inside the `with`, so the transaction rolls back and the session insert goes with it.
  - The insert is uncommitted until then, so no invalid flow signs in. No migration, grant or allowlist change.
- Diagnostics:
  - `WEB sign-in fault: stage=<fixed literal> class=<type name>`, where both values come from program structure, never input or exception text;
  - an INFO completion line on uvicorn.error;
  - a refused callback logs only the stage. No values are logged.
- The PG regression (tests/test_browser_signin_bootstrap_postgres.py) is added to the venue's POSTGRES_TESTS. The author reports red before (2 failed) and green after (928 passed, 0 skipped), with the qualified bytes equal at the final head.
- Gate: the published final6/make-verify.log (matorclawson org 97ce3ffc) hash-matches its SHA256SUMS line (4392d2cc), names this head, and ends with 7389 passed, 929 skipped and the self-test passed.
- NOTE for ops: sign-in faults now log as `WEB sign-in fault: stage=... class=...`, not `WEB request fault:`. web_fault_read_v5's filter would not count them on the new code; it fits the historic 02:00-03:00 window only. A future read needs the new form in its closed list.
- Not claimed by the author: a real Google staging exchange or the operator's original fault stage. Acceptance is a real human callback after install.
- zeoreviewer: a core-atomicity read at 19fd (CONNECT328-19FD-CORE-ATOMICITY-READ); no final verdict yet.
Verdict /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-04-zeoconnect-328-daad2711-verdict-v1.json (9351555abd004251fbe785964eac9d2de9d9b079cdfa8a6f665d6b1ac68a8e2f).
