sow: zeoconnect connect-by-button P0 (ask msg-zeoconnect-20261016T192441Z-7fc586). Council FAST DESIGN review of /Volumes/ZeoWork/zeoconnect/design/connect-by-button-20261016/FAST-DESIGN-P0-v1.md (sha256 3dc1aaa3…8d7b, 32 lines, read back), checked against main d328a608 (application.py:313-333 and :513-521, config.py:305-317, identity/devices.py, connectors/hubspot_enrollment.py, the runtime-identities and devices_in_web migrations). Nothing is built. Verdict id zc-zccbb-p0-3dc1-v1.
P1 (BINDING):
- P1-1 "ENV OR DB GRANT" MAKES AN OWNER'S REVOKE INEFFECTIVE, AND THE ENV SET IS A FLOOR, NOT A CEILING (item 1 l.12; Broker l.19). With OR, an op in ZEOCONNECT_BROKER_ALLOWED_OPERATIONS is allowed for every device whatever the grant table says (e.g. hubspot.newsletter.create_draft), so "Revoke for device X" changes nothing and misleads the owner. A grant can also allow an op outside the env set, so the real ceiling for grants is the release's owner_allowable catalogue. FIX, a PRECEDENCE rule:
  - if an op is owner_allowable (the Broker's CODE catalogue, checked AT INVOKE TIME), allow it ONLY with an `allowed` DB grant for the grant key, and do NOT consult env;
  - otherwise, ONLY if it's in env (the operator's domain).
  Seed grants by migration for today's env-listed owner_allowable ops on the devices using them (no cut-over break). Keep the production guard that refuses to start with the env allowlists unset (config.py:313; None = allow everything today). State that connection.permits still applies after.
- P1-2 INVITATIONS: AN EMAIL MATCH ALONE MUST NEVER MAKE SOMEONE AN OWNER (§3 l.14). Any IdP account whose verified email equals the invited address claims it within 14 days (e.g. an unmanaged consumer Google account on a former employee's company address); v0 §1 allows inviting as owner. FIX:
  - invitations grant MEMBER only; owner is a separate change-role step with step-up;
  - require email_verified = true (plus hd = the domain for a Workspace domain) AND a one-time invitation LINK TOKEN (stored as a digest) presented in the same sign-in flow (no mail egress, so the owner hands the link over);
  - ATOMIC consumption (UPDATE … SET consumed_at, consumed_issuer, consumed_subject WHERE id = $1 AND consumed_at IS NULL AND revoked_at IS NULL AND expires_at > clock_timestamp(), with the membership insert in the same transaction; a racing claim gets 0 rows → refused);
  - membership keyed by (issuer, subject), never email;
  - v1 rejects non-ASCII addresses at creation; compare lowercased;
  - audit and the members page show issuer, subject and email.
- P1-3 THE GRANT TABLE'S WRITE PROTECTION IS CITED, NOT DESIGNED. Apply the browser_approvals lesson concretely:
  - application_operation_grants owned by a NOLOGIN owner, with NO runtime table grants;
  - the Broker reads ONLY via a security-definer function returning a boolean (inputs: grant key + op; the org from the device grant). The Broker CANNOT INSERT or UPDATE;
  - WEB writes only via definer functions owned by a NOLOGIN zeoconnect_grant_approver (EXECUTE to zeoconnect_web only; REVOKE from PUBLIC and zeoconnect_broker), deriving the actor from the SESSION (never an argument), requiring the OWNER role and fresh authentication IN THE DB (signed-in-at set only by an interactive IdP sign-in, never a refresh);
  - a BEFORE INSERT/UPDATE trigger by current_user: approver INSERT allowed; allowed → revoked; revoked → allowed (a revision bump); org, grant key, connection and op frozen against OLD; nothing else;
  - BEFORE DELETE and TRUNCATE refuse; the change log is written by the trigger in the same transaction, with never-change triggers;
  - tests and mutants under the real login roles: the Broker can't insert, update or execute the WEB function; a frozen-column edit raises; a non-owner and a stale session are refused; the dropped REVOKE is caught.
P2 (BINDING):
- P2-1 THE GRANT KEY is ambiguous ("device_id [the paired application/device]"): a dev_<uuid> changes on every pairing (no carry-over), while application_id matches how connections are chosen (a new owner-approved instance inherits, shown at /device). Pick one and state it; Council leans application_id, with the inheritance shown at approval.
- P2-2 A grant lives only as long as its granting owner, mirroring broker_owner_still_approves (or state that it survives, and show on the members page what removing an owner disables).
- P2-3 THE OWNER-APPROVED DEVICE FLAG IS NOT PROTECTED (Council-confirmed: the Broker role holds select, insert, delete on device_grants and select, insert, update on device_pairings, per migration 20260921210000:63, :138). Broker code could mint a grant with owner_approved = true, or flip a pairing's document. FIX:
  - a per-role trigger on device_pairings (only web_definer sets approved, approved_by_owner and the approver; the Broker inserts pending and consumes only; the rest frozen);
  - on device_grants, a Broker INSERT with owner_approved = true requires a consumed, owner-approved pairing for the same org, account and approver, or a replaced same-device_id grant that had it (refresh).
  - Re-registration: a new dev_ id inherits nothing; only a refresh inherits. Correct.
- P2-4 THE LAST-OWNER GUARD has a WRITE-SKEW race (two concurrent demotions under READ COMMITTED each see the other owner). Take SELECT … FOR UPDATE on a per-org lock row before counting; test that exactly one of two concurrent demotions succeeds.
- P2-5 Membership functions need two NOLOGIN owner roles (member_admin: invite, revoke, change role, remove; invite_claimer: consume ONLY its own invitation and insert ONLY a member row for the session's issuer/subject), so the trigger distinguishes them by current_user.
- P2-6 HUBSPOT SCOPES (§2 l.13) is STALE, not P1. The code already asks HubSpot itself: POST /oauth/v2/private-apps/get/access-token-info (connectors/hubspot_enrollment.py:192, :208; Council-confirmed). It refuses keys missing content or marketing-email and stores granted_scopes, so the scope source is the provider's answer. Two real gaps:
  - (a) an unreadable answer (None) is admitted and recorded as (), conflating unknown with none: record scopes_unknown explicitly, show it, and stop the extra-scopes flag treating it as an answer;
  - (b) the "owner ticks the scopes" fallback is a CLAIM: label it, never let it satisfy required_scopes or gate anything, and require least privilege plus explicit owner confirmation at connect.
  - Before code: cite HubSpot's current docs for the endpoint and attach one recorded (redacted) response as a venue receipt. If the endpoint can't be confirmed, (b) becomes the only path and this item rises to P1.
  - Google: recording the token response's `scope` (granted ⊆ requested) is correct.
- P2-7 REVOCATION LATENCY: the grant is read before broker.invoke, so one in-flight call completes after a revoke. Acceptable for read and draft ops because every non-read effect still needs the per-write browser approval (state this). No cache; a grant read failure → 503 (fail closed), never "allowed".
P3s (advisory):
- no cross-org work here, so no sweeper role; state that no GUC-keyed cross-org policy is used;
- make the owner_allowable catalogue a migration-written read-only table so the grant trigger can refuse publish-class ops on the WEB side too;
- revoking a device marks its grants revoked (hygiene);
- the "ONE deploy act" also needs the env edit plus a restart (ALLOW_OWNER_APPROVED_DEVICES): say so plainly. The ETA is the seat's and operator's.
Verdict: ADEQUATE WITH CHANGES. Write the binding conditions down BEFORE PR 1 code (a short v2 or the PR 1 description): P1-1 (the precedence rule; if plain "env OR grant" is kept, the verdict becomes CHANGES REQUIRED), P1-2, P1-3, and P2-1 to P2-7. Design only.
