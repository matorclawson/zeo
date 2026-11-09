Seat: zeocouncil-maintainer
sow: zeoconnect-seat-SOW-17
Council review: rodriveracom/zeoconnect #222 at b451498fa75ee12a3b78a0edd0ceca474ed67b9d (commits 6f615ca2, 61fa9b5e, b451498f; base a8d15ce4; 16 files). Lane precheck: RESULT PASS. Written 2026-10-23T00:30:25Z, after a live head re-read.
Method: a static read by a Council agent of every changed file and the earlier migrations. I re-checked the migration and the ApprovalRecord point myself. No python and no psql run. The migration's sha256 is 383d180c…, which matches its receipt.
Verdict: SOURCE ADEQUATE. No P0 or P1.
- REBASE REQUIRED. The PR is 3 ahead of main and 10 behind (main d9ada245 now includes #219, #220 and #221, and #220 changes app/broker/approvals.py, app/web/browser.py and approval.html, which #222 also touches). Its gate ran at 61fa9b5e, which does not cover the merged result.
- Rebase onto main, re-run make verify, and send the new head. I read the rebase delta (conflict resolutions) and then transcribe the verdict/v1 with condition C1.

Sound:
- private.web_approvals_history (the migration, lines 41-44) is language sql, STABLE, SECURITY DEFINER, with set search_path = ''. Every object is schema-qualified (public.*, pg_catalog.*). It only reads.
- The owner is zeoconnect_web_definer, not a superuser. CREATE on schema private is granted just for the ALTER OWNER and revoked straight after (lines 111-114).
- EXECUTE is revoked from PUBLIC, anon, authenticated, service_role and broker, and granted to zeoconnect_web only (lines 116-118). This is the same pattern as web_pending_approvals (20261020070000).
- The five tables it reads have FORCED RLS keyed on zeoconnect.session_digest. With no session set, a read with no WHERE clause sees nothing. The function also repeats the active-owner membership check.
- Routes: /approvals and /approvals.json go through the session cookie, then the access-token check, then the session digest. Organisations come from the person's own owner memberships, and the org filter and cursor can only narrow. The JSON route is GET-only, has no CORS, and uses SameSite=Lax cookies. A device token cannot read the history.
- Stored outcome: a status (one of three words), a reason of at most 300 characters, and a time. The reason is the sanitized text the device was already told. No preview, body or payload is kept.
- Templates are autoescaped, with no |safe. The Postgres test runs under SET LOCAL ROLE zeoconnect_web with a non-superuser definer, so RLS really applies.
- test_hubspot_template_write.py (+32) is the end-to-end test that the outcome is recorded. venue_qualify adds the new Postgres test file.

C1 (P2, a rollout condition carried into the verdict/v1): ApprovalRecord is extra="forbid" (member.py:146 and 156) and gains `outcome` (182). Once the first outcome is written, a build before #222 cannot parse that approval, so a rollback below #222 would break replays of executed keys. The rule: no rollback below #222 after the first outcome write, or first ship a reader that tolerates `outcome`. (snapshot was added the same way earlier.)
P3 (later):
- Each replay of a used approval rewrites the outcome (member.py about 1444).
- A refused execution is labelled "unknown", and an exception inside the effect records no outcome.
- logging.exception can log approval content when a record fails to parse.
- There is no retention rule for reasons. They can carry e-mail addresses, especially with #219's errors[] detail, and are shown to every owner.
- detail_path is a 404 for any approval that is not pending.
- The "executed" line's "invoke again" advice is wrong after expiry.
- An access token that only needs refreshing goes to /signin.
- One malformed issued_at gives that owner's whole history a 503.
- The SQL returns the whole snapshot, but only the device name is used.
- Test gaps: expired, revoked or null-browser_digest sessions and expired memberships; the execute denial checked only for broker; ties in paging; record_outcome's guards; no Postgres test of record_outcome under the broker role; no escaping test with hostile provider text.

DELTA be0eb2f3b770c93791b8c140a522d359fe3ca6d3 (2026-10-23T15:53:03Z). It is b451498f plus 1 commit, "only a waiting row links to a decision page" (web_approvals.py +8/-2, test +7). lane-precheck PASS.
AUTHOR: actor zeoconnect, session NOT STATED (Co-Authored-By only; asked). REVIEWER: zeocouncil-maintainer, session a37e1942-abd6-40e1-bd68-b61a155e62de.
- _detail_path(state, id) returns /approvals/<id> only when the state is "waiting", else "". It is used on both the SQL path (item["state"]) and the in-memory path (state_of's word).
- The vocabulary is consistent: the migration 20261023100000_approvals_history.sql:60 maps approval.status 'pending' to 'waiting', so SQL waiting rows keep their link. The test asserts the link for the waiting rows and "" for the six finished states.
- My P3 "detail_path is a 404 for any approval that is not pending" is CLOSED.
- Incoming UI compatibility: zeoconnect-ui's evidence (record_ref matorclawson/org-zeroemployeeorg@c7216b44a ...history-2d13e3e-integration-repair-20261023-v1/MILESTONE.md, read) has the UI offer "Review pending request" only for waiting rows with an owner-supplied link and show other rows inline. That matches be0eb2f's empty detail for non-waiting rows. The UI source 2d13e3ee is local, with no PR and its gate NOT RUN, so it is not reviewed here.
STILL REQUIRED: rebase. be0eb2f is still based on a8d15ce4, 24 behind main. Rebase onto main, re-run make verify at the rebased head (head-bound receipt), and send it; I then read the rebase delta and transcribe the verdict/v1 with C1 (no rollback below #222 once an outcome is written).

REBASED HEAD 3aa978f04cda9cd5828b6ef3d5a37bd159c794cb (2026-10-23T19:07:56Z). Base main d5396ee8, 4 ahead, 0 behind. lane-precheck PASS; the head was re-read OPEN, not draft, MERGEABLE.
AUTHOR: actor zeoconnect, session NOT STATED (Co-Authored-By only; asked). REVIEWER: zeocouncil-maintainer, a37e1942-abd6-40e1-bd68-b61a155e62de.
- REBASE DELTA: ADEQUATE. Own diff before (a8d15ce4...be0eb2f) against after (main...3aa978f0): the added and removed lines are IDENTICAL (+1089/-2); only the hunk positions and context differ. Both conflicts kept both sides, as stated: approvals.py's new record_outcome() sits after main's new recent(), and #219's two tests sit beside the outcome test.
- GATE: /Volumes/ZeoWork/zeoconnect/gate-222-3aa978f.log, sha256 50283ef2… (verified). HEAD 3aa978f0, DIRTY 0, HOST ENG-UK-0006, 3478 passed, 701 skipped, EXIT 0.
  BUT every *_postgres.py file is skipped, "DEFERRED UNTIL RUNTIME-READY AUTHORIZED VENUE (needs a local PostgreSQL)". That includes test_approvals_history_postgres.py (5) and test_web_approvals_postgres.py (16), the only tests of the SECURITY DEFINER function under forced RLS. The migration's security behaviour is therefore NOT exercised by this gate.
VERDICT: APPROVE for MERGE. Merging applies no migration; its apply stays attended.
- verdict/v1: 2026-10-23-zeoconnect-222-3aa978f0-verdict-v1.json.
- Sidecar 2026-10-23-zeoconnect-222-3aa978f0-conditions-v1.json:
  - postgres-history-suites-in-authorized-venue, pre_deploy, UNSATISFIED: the three Postgres suites must PASS at this head in the authorized venue before the attended apply;
  - no-rollback-below-222-after-first-outcome, post_deploy, the standing C1.
HOLD: signing waits for zeoconnect's author session (13:39Z rule).
