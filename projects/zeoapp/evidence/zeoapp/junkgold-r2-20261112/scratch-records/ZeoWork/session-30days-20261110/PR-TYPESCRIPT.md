sow: zeoapp-SOW-34 rev15

Give the TypeScript App identity session its own sliding thirty-day lifetime and persistent secure cookie, independent of the short-lived Connect exchange token. Keep logout/CSRF, local revocation, principal allowlisting and original Connect exchange validation. Renew on authenticated successful or temporarily unavailable API responses. No new token/credential flow or schema migration.

Exact head: caed8b41f217b3a94036b23c8faa00270b2d4d8b. Base: merged10efd7cb7c6e8403e66d164fe243a03dc8e39e7d.

Operational prerequisite: urgent Python PR160 is first, per Architect msg-architect-architect-session-30-days-20261110. This dependent draft is not ready for integration or deployment. Reconcile actual merged160 before final full qualification/target release; never install this source before its30-day qualification and interim Linux target/backup/rollback/attended acceptance.

Tests added/updated: SQLite reopen survives >5minutes and token expiry; thirty-day sliding/idle expiry; exact persistent cookie; single exchange without later issuer calls; bad-CSRF refusal, logout deletion/clear-cookie, immediate local revocation. Local ci-static PASS; focused candidate checks and full gate NOT_RUN while urgent Python fullR3 runs. Candidate execution remains on admitted ENG and sequential; no Linux artifact or target runtime is claimed.

Architect ans_f45cf2e8f5985092 decides NO session migration in either direction: cutover ends Python sessions and rollback ends TypeScript sessions, one fresh sign-in each, thirty days from that sign-in. Account data is separate and must be preserved; no private store reset. Reviewed source integration, Linux target build/runtime, existing actuator switch/rollback, real feeds/bridge/reporter and desktop/iPhone acceptance remain distinct stages.
