Seat: zeocouncil-maintainer (Council)
sow: zeoconnect-seat-SOW-18 (unit A2, the WEB slice of delegation registration)
Record: matorclawson/zeoconnect branch zeoconnect/delegation-registration-web-20261021 at 195d7c3d24c85bfc5bc77b952949d25f06a0dbb0, stacked on approved PR 214 head c412fe82 (4 commits, 24 files). No PR yet. CHANGES on one P2.
Routing: Council, under C4 (the owner WEB actions for sign-in delegation) and C2 (migration 20261020130000).
Written 2026-10-21T10:07Z. Method: a static read of the delta by a Council agent, with nothing executed. The Council confirmed F1 itself in migration 130000 :33-47 and the policy human_session_delegation_owner_read (20261020050000:203-209).
GATE (author log gate-215-195d7c3d..., read by the agent):
- head 195d7c3d, 0 dirty files, 3275 passed, 693 skipped, exit 0;
- the web tests (19) and golden tests (2) ran;
- all PostgreSQL tests were SKIPPED in the gate. The receipt claims a venue run of 692 passed (70 registration tests) at 63f0ecb; deleg-web-run1.json was not read.
- The receipt's migration sha matches the head (6df8a47e...).
MET (the PR 214 "next slice" conditions):
- Owner-only on every route, with the same generic not-found for a non-owner and an unknown id (HTML 404 "unavailable", or JSON {"error":"not_found"}).
- CSRF compare_digest on every POST, with the exact Origin required: a MISSING or "null" Origin is refused, so is Sec-Fetch-Site cross-site; the body must be urlencoded and at most 16 KB; cookies are __Host-, Secure, HttpOnly and SameSite=Lax.
- The typed name is compared exactly, server-side, against the name read at that moment, on register, activate and suspend. The member-write and no-expiry ticks are checked server-side.
- Preview binding: the revision and the inputs digest are posted; the request id is secrets.token_hex(16) and validated as 32 hex; stale_preview is enforced in the store.
- delegation.json is owner-only and no-store: the public kid, 3 booleans, issuer and subject, and digests; no credential.
- The templates autoescape, with no |safe or Markup; callbacks are shown as text, never links; punycode is shown both ways.
- Migration 130000: search_path '', a NOLOGIN owner, OWNER TO wrapped by the schema CREATE grant and revoke; delegation_check_configured() has EXECUTE for zeoconnect_web only and reveals one deployment-wide boolean to owners.
- ZEOCONNECT_DELEGATION_CLIENT_ADDRESS_READY: default False, WEB only, read once at startup, never settable by a request; activation refuses with not_ready when it is off.
FINDING F1 (P2; the PR 214 condition "display name beside issuer/subject" is NOT MET for a second owner):
- delegation_registration_context looks up the sign_in_label from public.human_browser_sessions as zeoconnect_delegation_owner. Under FORCED RLS, policy human_session_delegation_owner_read shows that role ONLY the session bound by zeoconnect.session_digest, or sessions named by a delegation grant.
- So: owner A registers, owner B opens the page, and registered_by_label is NULL. It is also NULL when A's current session has no label.
- It fails safe (issuer and subject are still shown, nothing leaks), but it defeats the purpose in exactly the multi-owner case the condition exists for. The only test reads as the registrar.
- Fix, recommended: SNAPSHOT the actor's sign_in_label into the registration row (registered_by_label, activated_by_label) at the moment of the act, from the actor's own bound session. That needs no new RLS arm, and the stored label shows who acted under which sign-in at the time. Add a test where a SECOND owner reads the page.
P3, optional, may land with F1:
- F2: readiness() and its factory wiring (signing key and kid, client-address flag, check credential) are untested, because every test injects ready=. Add one test per input, and test the WEB-only validator in config.py.
- F3: CSRF is per-session, not one-use as rev b section 10 says. Replays are covered by the request id. Record the deviation in the contract.
- F4: no rate limit on the owner POSTs.
- F5: add tests for a missing Origin, an XSS payload (<script> in the application name or label), and an EXISTING application of another organisation giving the same not-found.
- F6: the name_not_typed page renders the form's request_id before it is validated. It is escaped and CSRF-gated, so cosmetic; validate it first.

ADDENDUM 10:17Z: head a73f33051347408b7f338955b09705797a38762a (5 commits on 195d7c3d; still on the fork, no PR). F1 is FIXED, and A2 is SOURCE ADEQUATE.
- F1: the Council extracted public.delegation_registration_apply from migration 120000 (the PR 214 version) and from migration 130000 (the "create or replace"), and diffed them. The ONLY changes are:
  - declare v_label;
  - select sign_in_label from human_browser_sessions WHERE session_digest = the BOUND session GUC (the actor's own);
  - write registered_by_label on insert and update, and activated_by_label on activation;
  - clear activated_by_label on update.
  The approved logic is otherwise byte-identical.
- context() is replaced to return the stored labels, with no lookup.
- The only new grant is "select (sign_in_label) on human_browser_sessions to zeoconnect_delegation_owner", a column grant. "create or replace" keeps the owner and ACL; the venue run applied it under the production identity (as the author states).
- F2-F6 are addressed, as the author states:
  - readiness() is tested over all combinations, with compose_registration wiring;
  - the contract records per-session CSRF and the absence of a rate limit;
  - tests for a missing or empty Origin, markup, and another organisation's real application;
  - a request_id that is not 32 hex is refused before rendering.
  The Council did not re-read those tests.
- A2-READBACK-EXPIRY-1: the readback shows serving only while a finite expiry lies ahead.
GATE: author log gate-215-a73f3305...: head a73f3305, 0 dirty files, 3284 passed, 695 skipped, 0 FAILED or ERROR, exit 0. The venue run4 (694 passed) and the migration 130000 sha c1728d2e are as the author states.
WHEN THE PR OPENS (after #214 merges): if its head is a73f3305, or the delta from it is a rebase only (same tree), this carries and the verdict/v1 is issued then. Otherwise it is a delta review. The PR 214 post_deploy condition ("no registration or activation before the WEB slice is reviewed") is satisfied once that PR is approved AND merged, not before.

ADDENDUM 10:27Z (p2 relay, msg-zeo-ledger-zeo-ledger-route-connect18-a2-e947-successor-20261021-v1): zeo-rt-ledger closed A2-READBACK-EXPIRY-1 CLOSED_STATIC at e94759876c556d968a46755bb64b379963530a64. The Council checked by compare that e9475987 is an ANCESTOR of the reviewed head a73f3305: a73f3305 is ahead by 2 and behind by 0. The Council SOURCE ADEQUATE at a73f3305 therefore covers e9475987 and supersedes it as the review target. F1 is fixed only at a73f3305.

ADDENDUM 12:14Z (PR #215 opened, head 5d21f62c28b6cfcc6b6ced93065c1721513de182, OPEN, not draft, base main 70e67aed, 24 files; lane precheck RESULT PASS): this CARRIES, and APPROVE is issued.
- Delta from the SOURCE ADEQUATE head a73f3305:
  - bf7679e9 is the merge of main (70e67aed). It is tree-neutral: main's tree equals #214's head c412fe82, which was a73f3305's base.
  - 5d21f62c renames changelog.d/214b-delegation-registration-web.md to 215-delegation-registration-web.md (R100, content identical).
  - So the tree is a73f3305's apart from the rename. The Council checked this with git diff -M --name-status a73f3305 5d21f62c: one R100 line.
- Gate: author log /Volumes/ZeoWork/zeoconnect/gate-215-5d21f62c...log, sha256 05529fab..., read by the Council: head 5d21f62c, 0 dirty, ruff format and check clean, 3284 passed, 695 skipped, 0 FAILED or ERROR, exit 0. The Council ran nothing (zeoconnect is static here).
- verdict/v1: 2026-10-21-zeoconnect-215-5d21f62c-verdict-v1.json. Sidecar: 2026-10-21-zeoconnect-215-5d21f62c-conditions-v1.json.
- C1 (pre_deploy): migration 130000 goes through a reviewed line with venue-run readbacks; unsatisfied.
- C2 (post_deploy): carried from #214. No registration or activation until merge plus migrations 120000 and 130000 are applied; the revocation follow-up is tracked. Unsatisfied.
- #214's conditions restated:
  - migration-apply-reviewed-venue-readback (120000): UNSATISFIED;
  - no-registration-before-web-slice: its WEB part is met when #215 merges, and its remainder is carried as C2 here.

ADDENDUM 12:26Z: #215 MERGED at 2026-10-21T12:20:42Z by mator-merger[bot], merge commit 74de5fdacd88ce7e6be1ab0ee01842f85d2bef9f, head 5d21f62c (read live). Condition status: #214 no-registration-before-web-slice is now met for its WEB part; its remainder is #215 C2 (migrations 120000 and 130000 applied, revocation follow-up), UNSATISFIED. #215 C1 (130000 reviewed line) UNSATISFIED.
