sow: zeoconnect-seat-SOW-17 (msg-zeoconnect-20261018T182649Z-a6f3ab; the Architect's status-lights slot). Council exact-head review of rodriveracom/zeoconnect#168 at e300f379b221096b204711b67cef80c2cc6f1024 (base 5038c8a9 = main, 0 behind; merge-tree clean; 5 commits with the sow line; 11 files, +482/-13). Council owns it (C2 migration; C4 session data). STATIC, agent-assisted; no Python or psql (Council's rule). Precheck PASS. Verdict id zc-zc168-e300-v1.
VERDICT: CHANGES (two P2s; neither touches the migration bytes, so its sha stays 56224f80...).
MIGRATION 20261018200000_web_list_pairings.sql: SOUND.
- SECURITY DEFINER, STABLE, search_path '' (all objects qualified).
- The owner is zeoconnect_web_definer via a temporary schema CREATE grant then ALTER OWNER then revoke. It is the same pattern as the applied 20261012140000:202-211; the venue ran it as the non-superuser postgres.
- REVOKE from PUBLIC and the named roles; EXECUTE to zeoconnect_web only.
- The identity comes from the zeoconnect.session_digest GUC, giving the active browser-bound human session, then issuer and subject; NO argument names a person. Rows are filtered on approved_by_issuer and subject, which only web_approve_pairing writes, from the session.
- Forced RLS: the definer isn't the table owner and the policies admit it; the GUC is set per transaction by scoped(); a venue test asserts a NON-empty own result.
- The columns returned are device_name, organization_id, state and expires_at: no digest, token, account, subject or issuer. The signature is pinned by test.
- The 'other organisations' counts are computed in Python from the person's own devices and approvals: no cross-tenant or cross-person leak.
- No writes; plain CREATE (a rerun fails safe in one transaction).
P2-1 FALSE GREEN for a member-approved device (devices.html:23). The green 'Paired: it can act ...' tests only revoked_at and active, not device.owner_approved. A member's approval shows GREEN, while two lines later the page says 'a member approved it, so it can't act', and the Broker agrees (owner_check.py:34). FIX: a non-green light with 'a member approved it, so it can't act; an owner must approve it' when not owner_approved, plus a test rendering that device's light.
P2-2 THE ISSUER-MISMATCH TEST TESTS NOTHING (tests/test_web_pairings_postgres.py:105-126). The issuer step runs while the subject is still OTHER from the previous step, so the subject filter alone forces the empty result. A mutant dropping the migration's issuer filter (line 55) survives. FIX: restore the subject before the issuer step; add that mutant; re-run the venue.
P3:
1. Pin the catalog like sibling tests (proowner, prosecdef, proconfig, has_function_privilege false for every role but zeoconnect_web); two mutants survive today (dropping 'public' from the revoke; dropping the owner change).
2. Time zone: use .astimezone(UTC), not just fill tzinfo. The red 'ran out at HH:MM UTC' lacks a date.
3. Count wording: revoked and expired counted as 'paired'; expired as 'waiting'; 'choose the organisation' fails for one the person left.
4. Hidden states: an approved pairing polled after expiry becomes 'refused' and vanishes; consumed-without-grant vanishes (pre-existing).
5. Amber 'nothing more to do' for a member's approval (PairingView lacks approved_by_owner).
6. A pairings() fault 503s the whole /devices page, revocation included. Isolate it (the body's 'degrades safely' contradicts this).
7. The unused now= context.
ROLLOUT CONDITIONS (binding for the release carrying it):
(1) Apply the exact migration bytes (56224f80675b5c3d47033a4a3fc5efd1a5558d8a68cf9fa8181b163712a83ed6) as postgres in ONE transaction with ON_ERROR_STOP. In autocommit, a failed ALTER OWNER would leave a postgres-owned definer function.
(2) Read back before clearing the hold: proowner = zeoconnect_web_definer; prosecdef = true; proconfig = {search_path=""}; EXECUTE only zeoconnect_web (plus the owner); has_schema_privilege('zeoconnect_web_definer','private','CREATE') = false.
(3) Clear the consumer hold with the migrations_sha256 of the release ACTUALLY built (it changes if another migration PR merges first).
(4) Deploy. Without the function, /devices 503s.
SOW: Council's copy of SOW-17 (10-17) is 'connect by button' and names no status-lights or devices-page work. Cite the Architect's status-lights slot (or a SOW rev) in the body.
NOT VERIFIED: make verify, the venue and the mutants (author receipts; no Python here); production's time zone; that no role inherits zeoconnect_web via membership.
