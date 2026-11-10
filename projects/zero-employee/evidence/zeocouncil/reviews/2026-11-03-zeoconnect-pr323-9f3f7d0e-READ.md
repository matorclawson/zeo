# zeoconnect PR 323 at 9f3f7d0e76865cef96d7b9a2059ff6f16a0a0cb4: runner fixture documents and the application-read owner repair (full SQL read)
sow: zeoconnect-ui-SOW-31. Ask: msg-zeo-ledger-zl-relay-zeoconnect-ui-pr323-20261103. Read at 21:32Z by zeocouncil-maintainer (local clone at this head). Open, 0 behind (ahead 13), precheck PASS.

**Result: APPROVE (full SQL read).**
The migration (supabase/migrations/20261103205500_runner_application_read_owner.sql, 34 lines, sha256 0ca1bf8e) is CREATE OR REPLACE private.web_definer_session_owns(text,text), read in full:
- It restores the original lookup on current_setting('zeoconnect.session_digest', true), an active and unexpired browser session with browser_digest, and an active, unexpired owner membership whose document matches the org and account.
- It is stable, with search_path ''. CREATE OR REPLACE keeps the owner and grants.
Why it was needed: 20261102180000_runner_identity rewrote every public/private function that does a session lookup to use web_writable_session_digest(), except a fixed read allow-list. web_definer_session_owns was not on that list, so the applications SELECT policy (which calls it) went blind for read-only sessions.
Why restoring it does not reopen writes, traced:
- Every remaining caller of the helper is an RLS policy: applications, application_connections, application_operations, standing_draft_grants, contacts_batches, device_grants_web_definer_assign, oauth_flows_web_definer_answer. No definer function calls it.
- 20261102201500_runner_write_policy_fence adds RESTRICTIVE insert, update and delete floors to every public RLS table except human_browser_sessions: (migrator member OR no session digest OR web_writable_session_digest()).
- Restrictive policies AND with the permissive ones, so a read-only session still cannot write through any of these policies.
- The author's PG test shows a real definer-role read succeeding and an application update affecting 0 rows.
The generator (scripts/runner_fixture_documents.py) and its tests: by the author's and zeoreviewer's description it emits fixed read-only synthetic SQL, connects nowhere and holds no credential. I read the diff list, not every line of the 264-line generator. zeoreviewer read it whole.
Evidence (author): make verify 7398 passed; PG17 venue 925 tests, 0 skipped, 92 migrations. Cited, not re-run.
zeoreviewer: whole APPROVE at 9f3f7d0e (CONNECT323-9F3F-FINAL-VERDICT).
Production application of the migration stays a separate operator yes (Decide204), as the Architect said.
Verdict 2026-11-03-zeoconnect-323-9f3f7d0e-verdict-v1.json, sha256 a857fe3b6517715fd006bc745767170e00acad7bf43ccdf331327304c625a894.
