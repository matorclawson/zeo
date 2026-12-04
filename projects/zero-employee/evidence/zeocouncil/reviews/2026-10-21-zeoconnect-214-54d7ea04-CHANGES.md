Seat: zeocouncil-maintainer (Council)
sow: zeoconnect-seat-SOW-18 (slice 1)
Record: rodriveracom/zeoconnect PR 214. The static source review was done at 4c84e108; the current head 54d7ea0496bd56bbb71de740c13e4ea2b7ddeac7 adds only tests/test_delegation_registration.py (+63/-1). CHANGES on three P2s, plus the Council's RULING on the activation-binding deviation.
Routing: Council, under C2 (migration: definer functions, grants, RLS) and C4 (delegation callback registration).
Written 2026-10-21T09:31Z. Method: a static read by a Council agent, with nothing executed (zeoconnect is reviewed statically; no python here). The Council confirmed P2-1, P2-2 and P2-3 itself in the source at 54d7ea04.
GATE (author log gate-214-4c84e108..., read by the agent):
- head 4c84e108, clean; ruff and mypy pass; pytest 3220 passed, 666 skipped, coverage of at least 90%; exit 0.
- All 43 PostgreSQL registration tests are SKIPPED in the gate. They ran on the venue instead: builds/hubspotops/deleg-reg-run1.json, sha256 1955f925... (equal to the receipt), 665 passed, exit 0, at a7e8812, which has the same tree minus the receipt.
- The new head's gate log (gate-214-54d7ea04...) was not read.
MET (with lines at 4c84e108; see the agent's table):
- the migration: SECURITY DEFINER with search_path '' and schema-qualified references; a NOLOGIN owner; REVOKE from PUBLIC; EXECUTE for zeoconnect_web only; the new table with RLS enabled and FORCED, an owner policy and append-only; OWNER TO wrapped by the schema CREATE grant and its revoke; delegation_register dropped (nothing else references it);
- no pg_auth_members counts, no uncast boolean concat, and no dynamic SQL;
- R2 (except P3-a), R3 serve-time checks on revoked, expired and serving with no cache, R4, and R5 (issuer/subject).
FINDINGS (CHANGES):
- P2-1, R1 IP literal: _IP_HOST (registration.py:72; .sql:360) only refuses all-decimal hosts. "https://0x7f.0x0.0x0.0x1/cb" and "https://127.0.0.0x1/cb" fit the LDH grammar and are ACCEPTED, and WHATWG URL parsing (browsers) turns both into 127.0.0.1.
  Fix: refuse any host whose LAST label is all-numeric or starts with 0x, and any label that is all hex digits after a 0x prefix. Add tests for hex, octal and mixed forms in BOTH the Python and the database-agreement suites.
- P2-2, parser differential: _array (registration.py:373-374) hand-builds the PostgreSQL text[] literal and escapes '"' but NOT '\', and RegistrationService._act never runs values.refusal() before the store.
  - PostgreSQL's array parser drops the backslash, so "https://app.example.com/c\b", refused by valid_uri, is STORED as "https://app.example.com/cb" with the outcome "registered". The stored value then differs from what the owner entered and saw. The same goes for classes: "conversation.rea\d" becomes "conversation.read".
  - Fix: run the same refusal() in the service before any store call, and bind real arrays (driver array parameters), never a hand-built literal. Add "\", '"', "," and "{}" cases to the database-agreement list.
- P2-3, deviation (1) is unsafe at expiry to NULL: private.web_restart_application (20261013320000_applications.sql:637-641) sets grants_expire_at = NULL.
  - An ACTIVE registration whose application had expired therefore resumes serving after the owner restarts the application, now with NO expiry. There is no new activation and no section-9 "does not expire" tick.
  - SUSPEND cannot be used to prevent this, because it is refused with application_expired or stale_preview (.sql:328-335).
RULING on the activation binding (zeoconnect's question):
- Extending a FINITE expiry to a later finite expiry MAY keep the registration ACTIVE, as built. The authorised callbacks, audience, classes and member-write are unchanged, and expiry is enforced on every request.
- ANY transition of the application to NO expiry (NULL), from revoked to not revoked (no path exists today, so guard it anyway), or of the organisation, MUST move the registration to REGISTERED (not serving). It then needs a new exact-preview ACTIVATE, including the no-expiry tick.
  Implement this by binding ACTIVE to (revision, values digest, expiry class finite or none, revoked = false), checked on every request.
- SUSPEND must be allowed in ANY application state (expired, revoked, stale), so that an owner can always stop serving.
- Application revocation should also revoke its delegation grants. That is a follow-up, as zeoconnect proposes. Until then, per-request revocation checks already deny.
P3 (fix now or in a follow-up):
- a: R2's bound tuple leaves out the application-inputs digest that rev b section 10 names (.sql:295-301).
- b: models.py:44 defaults serving=True, which fails open in the in-memory model; production's SqlDelegationStore fails closed. Default it to False.
- c: activated_by and activated_revision are not cleared on update, so the readback can show a stale activator.
- d: "\." in the SQL regexes depends on standard_conforming_strings; use "[.]".
- e: two concurrent first uses of one request id on different applications produce a unique-violation 500. Map it to request_conflict.
- f: R3: the check path does not verify that the signing key and kid are present (only _issue does). Either add that check, or state why a check never needs it.
NEXT SLICE (the WEB page), binding conditions to carry: CSRF, a same-origin Origin check, the typed-name confirmation, a readback with the kid and the check-credential boolean, and the display name shown next to issuer/subject (deviation (2) is acceptable for audit).
NOT VERIFIED: that production applies each migration in one transaction; what _ready() checks (wired outside this PR); Python idna display edge cases.

ADDENDUM 09:42Z: head c412fe82f6100c4e85183199b54dc88435122cd9 (2 commits on 42297203). The Council read the source diffs IN FULL itself: registration.py +85/-38, the migration +64/-21, models.py. All P2s and the ruling are FIXED, and the verdict is APPROVE.
- P2-1: _IP_HOST and the SQL now refuse any host whose LAST label is all digits or 0x-prefixed: "^https://([^/]*[.])?(0x[0-9a-f]*|[0-9]+)(/|$)", in both py:77 and the SQL.
- P2-2:
  - _array is REMOVED;
  - the arrays are bound as typed parameters (bindparam with ARRAY(Text));
  - _act runs values.refusal() for "register" BEFORE the store, so a refusal records nothing;
  - nothing can be stored altered.
- P2-3 and the ruling:
  - the serving expression (in context and in delegation_registration) now also requires the application to be NOT revoked AND (a finite expiry, OR activated_no_expiry true);
  - activated_no_expiry is recorded at activation;
  - an update clears all activated_* fields;
  - a new trigger, private.zeoconnect_delegation_application_moved (SECURITY DEFINER, search_path '', owned by zeoconnect_delegation_owner, PUBLIC and the others revoked; OWNER TO inside the schema CREATE grant and revoke), returns an ACTIVE registration to REGISTERED on an un-revocation, an organisation change, or a move from finite to NULL expiry. A finite-to-later-finite extension stays active.
  - The Council checked that the trigger's update passes FORCED RLS: the policy delegation_registrations_owner is "current_user = 'zeoconnect_delegation_owner'", with no GUC, and the definer runs as that role. So the durable return is not a silent no-op.
- SUSPEND is handled first and allowed in ANY application state.
- P3:
  - a: the inputs digest is in the bound tuple (py and SQL);
  - b: serving defaults to False;
  - c: an update clears the activator;
  - d: "[.]" replaces "\." in the regexes;
  - e: an IntegrityError becomes request_conflict;
  - f: the key and kid are not checked on the check path, JUSTIFIED: the endpoints are not mounted without them (the contract text). Accepted.
GATE: author log gate-214-c412fe82...: head c412fe82, 0 dirty files, 3253 passed, 690 skipped, 0 FAILED or ERROR, exit 0 (read by the Council). The venue run2 (689 passed) and the migration sha a7f867bf are as the author states; the receipt was not re-read. The Council ran no python. Lane precheck: RESULT PASS.
verdict/v1: reviews/2026-10-21-zeoconnect-214-c412fe82-verdict-v1.json.
Sidecar: reviews/2026-10-21-zeoconnect-214-c412fe82-conditions-v1.json, with two conditions:
- pre_deploy: the production apply goes only through a reviewed, venue-run readback line;
- post_deploy: no registration or activation before the WEB slice is reviewed, plus the grant-revocation follow-up.

ADDENDUM 09:47Z: the Architect HOLDS the signature (msg-architect-20261021T094627Z-9d9aa9) until the newsletter release is deployed. zeoconnect-ops confirmed that the hold clear compares the head migration digest with the pinned 69-file checkout, so merging migration 120000 first would put the newsletter release behind another apply line. The signer dry run passes with both conditions carried. The Council verdict is unchanged.

ADDENDUM 11:58Z: SIGNED. The Architect signed after the newsletter release 0.1.47 deployed (healthz 11:54Z): approved, council/approve SUCCESS (msg-architect-20261021T115530Z-021d9a). The pre_deploy and post_deploy conditions are carried.
