---
sow: zeoconnect-integrations
project: zeoconnect
rev: k
n: 11
schema_rev: 17
created: 2026-10-17
updated: 2026-10-17
supersedes: j
requested_by: operator directive 2026-10-17
status: HELD
lifecycle: DESIGN-MEMO
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeoconnect-integrations/org-records
work_repo: rodriveracom/zeoconnect
work_worktree: /Volumes/ZeoWork/zeoconnect-integrations/zeoconnect
branch: zeoconnect-integrations/gmail-label-fixtures-rebased-20261017
last_host: Mac-mini.local
last_head_sow_repo: ce6bfe564249402d698fcb0999df8e935560b1cd
last_head_work_repo: 9e4d4a705e10090578b8e526e853f6c8f8277634
issue_first: true
restaufwand: 9
abweichung: DISCOVERED-WORK
next_three_acts:
  - Obtain maintainer ownership of the proven Google reconnect prerequisite and Architect ops/reporting ruling.
  - Resolve fixture PR placement and the invocation-record assertion scope with Architect and council.
  - At assigned slot integrate latest main, add the actual numbered changelog, gate and review the exact final fixture head.
ledger:
  - claim: google-recovery-prerequisite
    state: HELD
    commit: null
    check: Synthetic same-mailbox enrollment creates two active rows; owner slice required before promising replacement recovery.
  - claim: conditional-design-acceptance
    state: HELD
    commit: null
    check: Council design adequate at ce6bfe56; owner amendments incorporated, ops/Architect and source slot conditions remain.
---

# ZEOCONNECT-INTEGRATIONS-SOW-1: recovery gap and accepted design amendments

**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** HELD for recovery/reporting prerequisites and reserved source slot; parent programme ACTIVE.

Execution: AGENT. This completes the maintainer-requested Google recovery
qualification and folds in the actual council/owner responses. No auth code,
production call, credential inspection, migration or new source gate.

## Inbox and audit

Read all seven new messages, replied substantively to both UI notices, the
council DESIGN verdict, owner acceptance and invocation-slot message. Council's
superseded/final notice and Ledger's explicit final/no-answer receipt were read
without creating a reply loop. Both worktrees were clean on entry. Source is
9e4d4a705e10090578b8e526e853f6c8f8277634; records entry ce6bfe564249402d698fcb0999df8e935560b1cd.
Fetched main remains b2e0b2b2846e9389b45a5b3a127ac271c98d0b5d. No old work
needed rescuing; this new record/evidence is committed with the exact sow line.

Council ans_e37c411f70bf3b70, **zc-zcint-sow10-ce6b-design-v1: DESIGN ADEQUATE**
at exactly ce6bfe56 with SOW-9 at8dc6121d, closes all five P2s, filing fix and
expiry P3 IN THE DESIGN TEXT. Conditions remain: owner accepts new choices,
ops/Architect accept reporting, no auth code before these plus a slot, then
exact-head source review and xfails flip in same fix PR. No source approval
or production conformance is implied. Owner ans_064b51f708f3e3a3 ACCEPTS with
amendments below; reporting responsibility remains outside the owner's ruling.

## Recovery characterization: a real prerequisite gap

At main b2e0b2b, /connections has Reconnect only for key_names HubSpot/Kit
(app/web/browser.py:916, key_names near1011; connections.html:50-53).
Google has "Connect another Google account" (connections.html:60-61) leading
to /connections/new/google, an owner-gated NEW flow (browser.py:1162 onward).
The Google form carries flow/organisation/email, not an existing connection ID.

OAuthEnrollmentService.complete creates a new UUID and custody envelope and
calls connections.create (app/enrollment/oauth.py:413-424). activate's
replace_if_status at :586 only changes THAT new connection from PENDING to
ACTIVE; it is not replacement of an earlier mailbox connection. Repository
create is an insert; Google is outside HubSpot/Kit's _MOVABLE guard, and the
connections key is (organization_id, connection_id), not mailbox identity.
No existing connection ID, old credential swap or dependent grant rebind is
provided by this flow. The existing Google UI does not offer reconnect/replace.

Executed a network-denied SYNTHETIC characterization using existing World,
FakeGoogle, Gateway and SQLite/custody doubles: two distinct owner flows of the
same mailbox and SAME selected label both complete, leaving TWO ACTIVE rows,
distinct connection IDs, one external subject, two fake OAuth exchanges. The
first row is NOT replaced. No real email/token/provider request was used.
This verifies new enrollment is not recovery of an already bound connection;
it does not prove PostgreSQL behavior or Google's real token rotation.

Probe source/log, exact source/base, immutable file blob comparisons, locked
version inventory, verbatim owner/council/queue mail and full council verdict
are committed with hashes under
projects/zeoconnect/evidence/zeoconnect-integrations/ZEOCONNECT-INTEGRATIONS-SOW-1/gmail-recovery-design-v1/.
The six enrollment/repository/schema/templates files used in the probe are
blob-identical between source9e4d4a7 and mainb2e0b2b. browser.py has member UI
changes, so no full-file identity claim; its relevant Google routes were read.
Probe exit0, all socket connect/connect_ex/getaddrinfo denied. No source file
changed, no broader source gate is claimed.

**Request to maintainer:** own a SEPARATE Google reconnect/replace product slice,
with binding/resource/device consequences designed by its owner, before our
rotation-refusal text can promise "Reconnect Google in Connections." Until
that prerequisite lands, the proposed wording is withheld from runtime and
this auth design is not rollout-ready. Merely connecting another mailbox row
leaves existing grants bound to the old row; do not present it as repair.
No request to silently revoke all shared Google grants or bypass tenancy.
Remaining-effort count rises8->9 because this prerequisite was discovered.

## Owner and council amendments now binding

Keep explicit HTTPX token POST, no env/proxy/retries/redirects; connect5s,
other10s, total60s deadline; token64KiB, labels/errors1MiB, message10MiB caps,
existing aggregate page cap stricter. All caps count RAW response bytes BEFORE
JSON/decompression: send Accept-Encoding: identity, refuse any nonidentity
Content-Encoding, use iter_raw and stop before exceeding cap. This closes the
compressed-chunk peak-allocation P3; do not claim iter_bytes alone is sufficient.
Test compressed and falsely declared oversized responses on BOTH lanes.

Keep the owner-accepted HTTPX-backed adapter beneath AuthorizedHttp in ONE
Gmail-only module, real packaged static discovery, resource GET only. Exact
origin https://gmail.googleapis.com, no userinfo, port absent/443. Three shapes:

- /gmail/v1/users/me/labels: query only alt=json.
- /gmail/v1/users/me/messages: required singleton labelIds, q, maxResults,
  includeSpamTrash=false and alt=json; optional singleton pageToken only.
- /gmail/v1/users/me/messages/{id}: one nonempty bounded ID segment, no
  slash/dot traversal/encoded separator; query only format=raw and alt=json.

Reject duplicate, unknown or credential/quota query keys; validate values
against the admitted label/window/page-size/cursor and requested message ID,
not merely key names. No arbitrary GET path or SDK long-URI POST override;
reject before sending if a generated request leaves these shapes. Owner must
confirm final exact shape policy against REAL discovery sends. Tests drive the
real SDK and count underlying transport sends, not only gateway calls. Mimic
request/Response and AuthorizedHttp pass-through attributes needed by the pinned
versions (follow_redirects, timeout, redirect_codes, close) with lifecycle tests.
Do not change Docs/Drive/YouTube builders or httplib2 retry globals.

No locked package version changes are accepted. Qualify exact versions from
uv.lock: google-api-python-client2.200.0, google-auth-httplib2 0.4.2,
google-auth2.57.1, HTTPX0.28.1, plus recorded certifi/httpcore/httplib2 versions.
Choose the council's simpler HTTPTransport(verify=True, trust_env=False)
explicit CA behavior using the already locked certifi bundle, no direct certifi
import or dependency edge. It must ignore CA environment overrides; record the
locked bundle identity in qualification. No pyproject/uv.lock edit needed for
this choice, and a test/diff must prove package pins unchanged. If owner insists
on direct certifi instead, that is an explicit dependency-edge ruling with the
same locked version; do not silently upgrade. HTTPX remains already direct.

Scope/expiry fail-closed ACCEPTED by owner, but before rollout needs an
Architect/ops-routed NON-production Google client/project receipt: response
FIELD NAMES and scope VALUES only, no token/client secret/code/identity material.
This seat still makes NO real provider call and never receives a raw response.
The maintainer asks Architect to route the receipt; do not weaken missing-scope
policy based on an unqualified provider assumption.

Rotation equal/changed/absent/malformed handling accepted. Clarify the owner's
"do not discard and do not store": refusing while not persisting necessarily
drops Python references to the returned replacement after reporting its fixed
class. There is no durable copy and no erasure guarantee. Ask owner to accept
this explicit meaning; no credential may be carried in mail, logs or reports.
Actual recovery remains the product prerequisite above, not a finished path.

Classification amendment: resource401/token400/401 use existing REQUEST_REFUSED
with provider_authorization_refused. Terminal403 insufficientPermissions or
forbidden uses a DIFFERENT fixed provider_permission_refused marker, so receipts
distinguish authentication from permission denial. Unknown/mixed403 fails closed
permission refusal; recognized all-rate reasons stay PROVIDER_UNAVAILABLE.
Keep token invalid_client/unauthorized_client CLIENT-class report, timeouts/
429/5xx transient without an in-invocation resend, stops/bindings distinct. No
new wire code, automatic repair, credential revocation or provider text.

Reporting event names and identifier-only content are accepted product-side;
Architect and zeoconnect-ops still must own the material-free delivery route.
No auth code before required conditions AND source slot. Three strict401 xfails
flip to plain passing tests in the same eventual auth fix PR. Source review
remains exact-final-head and separate from this design verdict.

## Live queue and PR scope question

Gold source open: [#156](https://github.com/rodriveracom/zeoconnect/pull/156),
invocation-record at db378614a73f83b6c372fabce99064789a0339b6, baseb2e0b2b,
already in council review. UI CLOSED [#155](https://github.com/rodriveracom/zeoconnect/pull/155)
on newer Architect invocation-first order msg-architect-20261017T173924Z-eaec7e.
Owner's LATEST ans_7004a7b490103ea6 says it cannot release our slot: Architect
orders its small#153 follow-up, organisation UI, Rasa move, then determines our
place. Ask Architect; do not equate the earlier "after invocation" with next.

No seat PR on either fork/gold. Org gold remains #872/#873/#874/#876. Notify
council of inventory without duplicating the active #156 review. Council already
agreed fixture-only scope (three added test files plus actual-number changelog).
NEW scope question: owner says #156 tests/test_invocation_records.py includes
the API refused-attempt-row case and asks to extend that existing module for
Gmail401 instead of a parallel test/store. Clarify whether that fourth-file test
belongs in the fixture PR or the later auth fix; changing scope needs agreement,
and current runtime401 still has the known transport-repeat conformance defect.
Do not silently append auth implementation or claim the missing assertion exists.

## Delivery and next objective

Send this completed recovery finding and accepted-design amendment to owner and
council as one delta on existing design, not a duplicate review. Request owner
reconnect prerequisite, council scope clarification, Architect final PR placement,
ops reporting acceptance and non-production response receipt routing. Continue
SOW-1 with prerequisite resolution and final fixture PR integration at its
assigned slot. No new runtime SOW mint needed; charter remains ACTIVE.
All decisions/ruling requests this session are filed in the SOW chain: yes.
