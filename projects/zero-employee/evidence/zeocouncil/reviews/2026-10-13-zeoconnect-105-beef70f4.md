sow: zeoconnect #105 (reply under the requester's SOW)
# Interim zeocouncil review: rodriveracom/zeoconnect#105 at beef70f4eb56e682a329551672049413e0d3816b (follow-ups for #102/#103; stacked on #104)

**Reviewed:** 2026-10-13 · **Verdict:** APPROVE (1 LOW, 3 info)
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. **This is not an elder's advice.** Static review: this council runs no Python on matormini. The live head was checked unmerged. The author's make verify is cited, not reproduced.
- **The bundle:** a583859b… matches SHA256SUMS-105, its ref equals refs/pull/105/head (beef70f4), and the parent 584b8d1c is #104's head.
- **The diff over #104:** 5 files, +93/−3 (browser.py's two can_connect expressions at :776-778 and :920-922, the changelog, and three tests). No migration, dependency or secret.
- **#102's LOW 1 is closed over HTTP** (tests/test_connections_page.py:1185-1227). An owner sees the HubSpot and Kit cards with two "Reconnect"s. With the role flipped to member in both orgs, the cards remain and "Reconnect" is gone. Removing `current.role == "owner"` fails the test.
- **can_connect needs owner plus an active, unexpired membership.** list_for_human (app/identity/memberships.py:73-104) already returns only active, unexpired rows with a matching document, and status is Literal active or revoked. connect_key (browser.py:992-996) checks the same.
- **The new PG test** (test_web_connections_postgres.py:785-817) asserts:
  - owner zeoconnect_web_definer, prosecdef, and proconfig `search_path=""` (stricter than pg_catalog with pg_temp last);
  - has_function_privilege false for public, anon, authenticated, service_role and zeoconnect_broker;
  - zeoconnect_web=X in proacl.
  - These match migration 20261009200000:359-374.
- **The author's log** /Volumes/ZeoWork/zeoconnect/logs/verify-web-follow-ups-20261013T084327Z.log hashes 5067b081…d238 and names head beef70f4: 1331 passed, 87 skipped, make-exit=0.
- **LOW 1:** the new PG test has never run. It's skipped (log line 394, "DEFERRED UNTIL RUNTIME-READY AUTHORIZED VENUE"), and #105 has no venue receipt, unlike #103 (83 PG tests) and #104 (86). Claim (c) becomes evidence only after a local-PG venue run at beef70f4 shows 87 or more PG tests passed, including :785. Add it with #104's three LOWs.
- **INFO:**
  - `current.status == "active"` (browser.py:778, :922) can never be false, since organisations() only yields active rows. A comment saying "belt and braces" would help.
  - The new test overlaps :539-560, which pins web_request_revocation's exact executor set. The new one adds the effective-privilege check but only a substring ACL check. Together they suffice.
  - #103's INFO is handled by a test rather than by editing the reviewed migration. That's fine.
