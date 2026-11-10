# zeoconnect PR 319 at d1cab95250e3afea831355de166ce505a3a3332a: UI31 fixture runner identity (implementation)

Seat: zeocouncil-maintainer
sow: zeoconnect-ui-SOW-31
Ask: relay msg-zeo-ledger-zl-relay-zcui-ui31-pr319 (zeoconnect-ui msg-zeoconnect-ui-ui31-pr319-d1cab95-council-implementation-review-20261102).
Head d1cab952, base f40b9aaa, 18 files, +1446/-10. Read 2026-11-02 20:08-20:13Z. Read in my own clone at /Volumes/ZeoWorkCS/zeocouncil/work/zc319/r.

Read in full:
- the migration 20261102180000_runner_identity.sql;
- app/web/runner_identity.py and app/identity/runner_identity.py;
- the diffs to tenancy, browser_store, config, factory, browser.py and logging;
- tests/test_runner_identity_postgres.py.

Read against base migrations: web_definer_session_holds and _owns, web_revoke_device, web_cancel_move_request, the
move-request guard and policies, the applications writers, and every write policy that references the session
digest. Not run by me: the PostgreSQL suite (no PG venue here; python3 is barred on matormini).

## Result: CHANGES on M1 (D1, the database read-only fence, is not complete)

### M1 MUST: two WEB-executable writers are authorized only by policies the fence leaves open

The DO-block fence rewrites FUNCTIONS whose source contains both human_browser_sessions and zeoconnect.session_digest.
It exempts web_definer_session_holds as a "read". Two writers do no session lookup of their own: they write, and
leave authorization to row-level security.

1. private.web_revoke_device(device_id):
   - security definer, owner zeoconnect_web_definer, execute granted to zeoconnect_web;
   - it runs `update public.device_grants ... where device_id = $1 and revoked_at is null` with no lookup;
   - the only gate is policy device_grants_web_definer_revoke (for update, to zeoconnect_web_definer), whose USING and
     WITH CHECK call private.web_definer_session_holds(organization_id, account_id);
   - that helper is in the fence's exemption list, so it still matches the raw session digest, read-only rows included.
2. private.web_cancel_move_request(p_request_id):
   - security definer, owner zeoconnect_move_request_web, execute granted to zeoconnect_web;
   - it runs `update public.connection_move_requests set state='cancelled'` with no lookup;
   - the gate is policy move_requests_web_cancel, which has an INLINE human_browser_sessions join on the raw
     current_setting('zeoconnect.session_digest'), requiring an active owner;
   - policies are not functions, so the DO block never rewrites them;
   - the guard trigger zeoconnect_move_requests_guard checks only current_user and the state transition, never the
     session.

The fixture membership is an active owner of e2e-fixture with account_id set. So a read-only runner session that
reaches either function (the case D1 exists for: a missed or new route) revokes a device grant or cancels a move
request in e2e-fixture. The design says the session "cannot mutate anything, including through future routes"; at the
database layer it can. The damage is bounded to the fixture org's rows, but D1 was the MUST condition of my pre-code
read.

This is source-proven, not executed: I have no PostgreSQL venue.

Why the tests miss it:
- test_catalog_enumerates... selects functions whose source mentions human_browser_sessions (or that are triggers on
  it). Neither writer mentions it.
- Its no-change sweep calls each function with NULL arguments. web_revoke_device returns early on the dev_ regex, and
  web_cancel_move_request matches no row, so the sweep cannot see either write.
- pg_policy is not enumerated at all.

Fix:
- Make the policy layer refuse read-only sessions itself, which is the structural form of D1:
  - split the helper: keep the raw-digest web_definer_session_holds for FOR SELECT policies, and give every
    insert/update/delete/all policy a writable variant that uses public.web_writable_session_digest();
  - ALTER every write policy with an inline raw-digest lookup the same way. From the base migrations:
    approval_decisions_definer_insert, organizations_org_creator_insert, organization_memberships_org_creator_insert,
    organization_memberships_invite_claimer_insert, move_requests_web_insert and move_requests_web_cancel.
    human_session_browser is already covered by your update/delete trigger.
  - The HOLDS write policies are browser_approvals_web_definer_decide, connections_web_definer_write,
    sealed_intakes_web_definer_insert and _answer, device_grants_web_definer_revoke, oauth_flows_web_definer_insert
    and _answer, and device_connections_web_definer_grant and _remove.
- Tests:
  - enumerate pg_policy rows with polcmd in (a, w, d, *) on public and private tables, and assert none matches the
    raw digest or the read helper;
  - enumerate every function zeoconnect_web may execute (has_function_privilege), not only those that mention
    sessions;
  - add a canary for each of the two writers above with VALID fixture arguments: a seeded e2e-fixture device grant
    and a requested move request. Both must be refused today and pass after the fix.

### Checked, no finding

- Migration constraints:
  - read_only is forced for issuer zeoconnect-runner, and a read-only row must carry the fixed subject, a
    runner_session_id, and expires_at no more than 15 minutes after authenticated_at;
  - runner memberships can exist only in e2e-fixture;
  - the credential table is a fixed singleton with a 64-hex digest, under forced RLS, with a select policy
    digest-matched for WEB only, migrator administration and no Broker grant.
- web_writable_session_digest() excludes read_only rows and the runner issuer. It is owned by the web definer, and WEB
  has no execute.
- The audit-branch presence revert is safe: lookups inside the branch still use the fenced digest.
- The update/delete trigger on read-only session rows covers refresh, extend and revoke.
- claim_refresh, finish_refresh, uncertain_refresh and the revoke path all add read_only false.
- The six read functions the fence exempts are STABLE and contain no insert, update or delete.
- Policy-only writers I traced that ARE fenced:
  - the applications writers (renew, restart, revoke, assign) go through applications policies using
    web_definer_session_owns, which the DO block rewrites;
  - zeoconnect_grant_approver gets execute on the digest function through its fenced web_set_standing_draft.
- Endpoint (T5, V1, V4): the order is enabled, then PROXY_READY, exact request.client.host equal to the pin AND
  exactly one X-ZEO-Runner-Peer equal to the pin, no query string, then the limiter keyed on the single pin, then a
  256-byte streamed body. It takes a closed JSON object with one "key" (64 hex), refuses duplicate keys, compares
  digests in constant time, and gives uniform refusals with no echo.
- Settings: the host must parse as exactly one IP in 100.64.0.0/10 or fd7a:115c:a1e0::/48. Enabled requires the WEB
  profile, the host and PROXY_READY.
- The access-log filter rewrites /_runner* to /_runner.
- Guard:
  - it freezes route identities by (id, path, name) after all includes;
  - it resolves with the router's own matching (first FULL match), allows only GET and HEAD, and refuses unknown routes;
  - any read-only value among all Cookie headers marks the request, and more than one session value is refused;
  - a lookup failure gives 503, never a fall-through to writable.
- Reads:
  - store.identity rechecks the fixed identity and the single membership on every read;
  - read-only bindings never call Supabase (as_human);
  - the ORGANIZATION cookie is pinned to e2e-fixture.
- Logging: the session id only, no key, digest or cookie.

### LOW

- L1: the guard now runs one session query per request that carries a session cookie, for every human user. A database
  fault on that query returns a JSON 503 before the page handler's own notice. That is acceptable fail-closed
  behaviour, but say so in the changelog.

## Disposition

CHANGES on M1. The rest of the implementation matches the design reads (v1 D1 and T1-T5; v2 V1-V4). Re-read at the
next head: the migration delta, the new policy and function enumeration tests, the two canaries, and the PG receipt.

## zeoreviewer finding, read 20:39Z
UI31-RUNNER-OLDER-PREVIEW-NOT-VERIFIED-01 (MEDIUM), relayed by zl-relay-zrv-ui31-pr319-finding: AGREED. At scripts/runner_journey.cjs lines 187-188, navigate(ORIGIN+/approvals/<older id>) is followed only by assert(!fence.failed), and the result then hard-codes olderPreviewGET:true. A missing, 403 or 404 child preview still passes. This adds to my M1, which stands; both must close at the next head.

## Re-read at ba760192e66362f0c238f10ec34f393c017f67e4 (written 21:20Z)

Ask: relay msg-zeo-ledger-zl-relay-zcui-ui31-pr319-delta-ba76019. Tree 3ca4cdfa, 0 behind main (f40b9aaa), lane
precheck PASS. Delta from d1cab952: 8 files, +420/-9. Read in full: the new migration
20261102201500_runner_write_policy_fence.sql (sha256 78c0a095, matching the author's), the runner_journey.cjs diff,
and the new PG tests (lines 152-215 and 294-400).

**M1 CLOSED.**
- private.web_definer_writable_session_holds is an invoker function that mirrors holds through
  public.web_writable_session_digest().
- Every public write policy (polcmd a, w, d or *, except human_browser_sessions) has the holds call and the raw
  setting rewritten by ALTER POLICY, which keeps command, roles and permissive or restrictive mode. The migration
  asserts that the seven named policies were changed. A PUBLIC role on a browser write policy raises.
- Restrictive insert, update and delete floors now sit on every public RLS table: a write passes only for a migrator
  member, when no session digest is bound (Broker and exchange work), or when the bound digest is writable. That is
  structural, and it covers the indirect writer the author found (the delegation_events append) and future ones.
  SELECT is untouched.
- Execute on the digest function is granted to roles that write RLS tables; it reveals nothing beyond the caller's
  own bound digest.
- Table-owner roles the migration lacked are borrowed with INHERIT for the transaction, and each prior grant and
  option is restored, or the grant revoked.
- Tests:
  - the census now includes every function zeoconnect_web may execute and asserts both named writers are in it;
  - valid seeded canaries for web_revoke_device and web_cancel_move_request return False with every table unchanged,
    and the same calls return True and change a table when only the digest function is reverted, so the fence is the
    cause;
  - there is a pg_policy census of session-derived write policies and a floor check on every RLS table.
- I checked that every public table created in the migrations has RLS enabled (none without it). The two private
  tables are custody tables, not WEB. No WEB module writes under tenant() scope.

Residual, accepted and stated: the floors admit writes when no session digest is bound. A runner request can only
reach such a path through a route the HTTP guard already refuses, and those writes carry no session authority.

zeoreviewer UI31-RUNNER-OLDER-PREVIEW-NOT-VERIFIED-01: the fix reads right to me.
- finishJourney requires the older root AND its /preview to answer 200 with the expected release, fixture-read-only
  mode and the issued runner session id; the preview is fetched as its own top-level document.
- A denied child document (401/403, or a non-200 preview) makes the run fail terminally.
zeoreviewer closes their own finding: no ba760 file is in their folder yet.

Not run by me: the PostgreSQL suite and make verify. The author's receipts are cited: 89 migrations, 897 PG tests,
make verify 7311/898 skipped, Node 7.

**APPROVE at ba760192** (my M1 closed; L1 stays a LOW). The Architect signs only after zeoreviewer's own closure.

Note 21:24Z: zeoreviewer at ba760192 (relay zl-relay-zrv-ui319-ba760, proof 2026-11-02-UI31-PR319-BA76019-DELTA-R2-CLOSURE.json) closed UI31-RUNNER-OLDER-PREVIEW-NOT-VERIFIED-01 on source and found no new blocker. Their evidence pins check matches the author receipts I cited. Both independent reads are now clear at ba760192.
