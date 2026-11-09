---
sow: zeoconnect-integrations
project: zeoconnect
rev: i
n: 9
schema_rev: 17
created: 2026-10-17
updated: 2026-10-17
supersedes: h
requested_by: operator directive 2026-10-17
status: HELD
lifecycle: DESIGN-MEMO
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeoconnect-integrations/org-records
work_repo: rodriveracom/zeoconnect
work_worktree: /Volumes/ZeoWork/zeoconnect-integrations/zeoconnect
branch: zeoconnect-integrations/gmail-label-fixtures-rebased-20261017
last_host: Mac-mini.local
last_head_sow_repo: 9fdc8d55fc20e5d4a442fe9b4b580c1d92d02a09
last_head_work_repo: 9e4d4a705e10090578b8e526e853f6c8f8277634
issue_first: true
restaufwand: 8
next_three_acts:
  - Read owner and council decisions on this five-P2 design response without assuming approval.
  - Obtain Architect and maintainer fixture-slot handoff after the invocation-record PR.
  - Integrate current main and gate the final fixture PR head with numbered changelog, then obtain exact-head source review.
ledger:
  - claim: council-five-p2-response
    state: HELD
    commit: null
    check: Concrete design amendment filed; requires owner acceptance and amended council verdict before auth code.
---

# ZEOCONNECT-INTEGRATIONS-SOW-1: council P2 transport amendment

**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** HELD for owner/council design and reserved source slot; parent programme ACTIVE.

Execution: AGENT. This is a design-only response to the actual council findings,
not another speculative credential implementation. SOW-8's owner decisions and
fixture evidence remain historical and unchanged. No auth code is written.

## Inbox, worktree and PR audit

Read both new inbox messages. Replied to council ans_24058f3fe47f3d17 accepting
the fixture-only scope and carrying its exact-head review condition. Ledger
ans_efe9fd41c41ba14d is explicitly final/no-answer and was read, not pinged back.
Previously addressed owner/loader requests have substantive outgoing responses;
no new request is left unanswered. Council mentioned an earlier design verdict
not delivered directly to this inbox. Read its full local record at
/Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-17-zeoconnect-integrations-sow7-4ef81650-DESIGN.md.
It is **zc-zcint-sow7-4ef8-design-v1: DESIGN CHANGES**, five P2s, no P1.
Do not mistake it for approval. Council says the SOW-8 owner delta is attached
and one amended verdict will follow. This memo supplies a concrete further
delta to that same review, not a duplicate request.

Both worktrees were clean at entry. Source stays at 9e4d4a705e10090578b8e526e853f6c8f8277634;
records entry head 9fdc8d55fc20e5d4a442fe9b4b580c1d92d02a09. Fetched source main
is now b2e0b2b2846e9389b45a5b3a127ac271c98d0b5d (#154 merged). There is NO
open source PR on gold or fork at audit. Org gold still has
[#872](https://github.com/rodriveracom/org-zeroemployeeorg/pull/872),
[#873](https://github.com/rodriveracom/org-zeroemployeeorg/pull/873),
[#874](https://github.com/rodriveracom/org-zeroemployeeorg/pull/874),
[#876](https://github.com/rodriveracom/org-zeroemployeeorg/pull/876);
org fork has none. None belongs to this seat. Notify council of this inventory
without requesting duplicate reviews of other seats' already-routed packets.

Council explicitly agreed the next integration PR is the three fixture/test
files plus actual-number changelog, 18 synthetic cases, labelled three strict
401 xfails, no auth/runtime/migration. It reviews the exact final head when the
PR opens; no approval transfers from 3fa60908. Council says after #154 and
invocation-record; ordering authority remains Architect/maintainer. Asked the
maintainer for its reserved invocation-record PR/head and explicit handoff in
msg-zeoconnect-integrations-integrations-slot-after-members-b2e0b2b. Empty queue
is not slot release. No speculative PR or repeated moving-main gate is needed
before that prerequisite. The last 9e4d4a7 gate remains 2283 passed, 470 skipped,
3 strict xfails, coverage 91.67%; no new source gate or runtime conformance claim.

## P2-1: explicit exchange and resource transports

PROPOSAL for owner review: use an explicit HTTPX POST, not Credentials.refresh,
reauth.refresh_grant or google-auth's private refresh helpers. Installed
HTTPX exposes HTTPTransport(retries=0, trust_env=False) and Client trust_env /
follow_redirects controls. Specify all of them, not defaults. Token client has
no auth callback, netrc, proxy or redirect handler; use trust_env=False, explicit
proxy=None and HTTPTransport(retries=0, trust_env=False). TLS uses an SSLContext
created from the release's locked CA bundle explicitly (no environment CA
path); record the bundle/package identity in qualification. If importing
certifi directly, declare it a direct dependency using the existing locked
version, no opportunistic upgrade. Owner/council approve that dependency edge.
Do not silently load HTTP_PROXY/HTTPS_PROXY/ALL_PROXY, REQUESTS_CA_BUNDLE,
CURL_CA_BUNDLE, SSL_CERT_FILE/SSL_CERT_DIR or HTTPLIB2_CA_CERTS.

Validate the fixed HTTPS token origin before building the request. Exactly one
streamed POST to https://oauth2.googleapis.com/token, form-encoded refresh
grant, with no query credentials or caller-selected endpoint. Timeout proposal:
connect 5 seconds, write/read/pool 10 seconds, also an invocation-wide monotonic
60-second deadline; before every read chunk and provider request, check remaining
time and constrain timeout. Bound token response to 64 KiB of decoded bytes
BEFORE JSON parsing; excess/malformed response fails sanitized, never a retry.
Redirect 3xx is terminal refusal; never dereference Location. Do not use SDK
refresh helpers even with their defaults hidden behind an injected credential.

For resources, keep google_auth_httplib2.AuthorizedHttp's public refresh controls
(max_refresh_attempts=0, refresh_status_codes=()), but propose a minimal HTTPX
backed httplib2-compatible request adapter beneath it, rather than httplib2.Http.
Reason: council verified httplib2 resends on stale connection/BadStatusLine;
setting execute retries zero alone cannot prove one attempt. The adapter has
the same explicit no-proxy/CA/deadline/redirect/retry properties as token HTTP.
It returns httplib2.Response metadata plus bounded bytes, implements close and
the small interface actually consumed by discovery/AuthorizedHttp, and rejects
unsupported connection-type overrides. No fallback to a default HTTP client.
This is a NEW implementation choice requiring owner/council acceptance; it is
not claimed already accepted by the owner's earlier factory-shape review.

Place the resource origin/method assertion at this adapter's request entry,
BEFORE any authorization-bearing send: https only, exact gmail.googleapis.com,
no userinfo, port absent/443, approved Gmail v1 read paths and GET only. Assert
every request, including SDK-generated message-get URLs. Packaged static Gmail
v1 discovery only; no network discovery. Redirect following is always off even
if the SDK passes its usual redirections argument. Proposal: 1 MiB decoded cap
for label/error responses and 10 MiB per message response, still subject to the
existing stricter aggregate decoded-page cap; check chunks before accumulating.
No cache/revalidation, auth retry, HTTP fallback or lower-layer request resend.

Define an attempt as a dispatched HTTP request at the adapter's transport send
boundary; count both adapter entries and underlying sends. DNS/TCP/TLS setup
is not a second API request, but connection failures must not trigger another
send. The real SDK plus adapter tests must expose all sends. Do not patch
httplib2 global retry constants or depend on its private methods. Constructor
interface compatibility with AuthorizedHttp/discovery is itself a required test.

## P2-2: rotation definition, recovery and report delivery

A replacement means a refresh_token field PRESENT with a nonempty value
DIFFERENT from the original, compared only inside custody. An equal echo is
not rotation and may continue. Absent field means retain no new refresh grant.
Present null/empty/non-string is malformed and refuses. New replacement refuses
the whole invocation before resource reads and is not persisted or treated as
success. Drop references; do not claim secure erasure of Python strings.

Recovery owner: the organisation's person re-enrolls through the existing Google
connect flow; zeoconnect is accountable for that product path. No automatic
revoke/repair flag, invented database store or background repair. Proposed fixed
user guidance: "Google access could not be used. Reconnect Google in Connections."
The normalized provider_authorization_refused marker remains fixed; do not put
provider text in it. Unknown rotation reality is not presented as proven fact.

Proposed delivery: emit one sanitized Broker warning event
`gmail_refresh_token_replacement_refused`, with only existing operation/receipt
and connection identifiers, no material/response/exception; zeoconnect-ops owns
reading the Broker event and reporting it to zeoconnect via Zeo Messenger.
For client-wide failure use `gmail_oauth_client_refused` and explicitly classify
it as CLIENT in that material-free report. This assigns an owner and route;
ops acceptance and Architect ruling are REQUIRED before rollout. No claim that
an existing automated alert already delivers it. No new logging service/control
is started. Ask Architect to confirm ops responsibility or name the established
safe incident route; this dependency is not approval by omission.

## P2-3: complete fixed classification

All classes fail the whole invocation without artifact/cursor advance and have
zero in-invocation retries. Resource401 and token400/401 are FAILED_SAFE with
existing REQUEST_REFUSED, stable marker provider_authorization_refused.
Token invalid_client/unauthorized_client additionally emits the CLIENT report
above, not a misleading connection-only diagnosis. Read token error and Gmail
error.errors[].reason only into a small fixed internal enum; never echo values,
error_description, response body, URLs or exception text.

Resource403 insufficientPermissions/forbidden -> REQUEST_REFUSED. Resource403
rateLimitExceeded/userRateLimitExceeded -> PROVIDER_UNAVAILABLE. Unknown403
fails closed REQUEST_REFUSED, not an invented retry hint. Resource429 and
resource/token5xx plus token429 and transport timeout -> PROVIDER_UNAVAILABLE.
If a bounded403 contains mixed/unknown reasons, terminal refusal wins; only a
nonempty all-recognized rate reason set is transient. Redirects/malformed
credential/invalid origin/missing readonly scope -> REQUEST_REFUSED. Distinct
existing stopped and binding markers propagate, never caught as provider auth.
No provider Retry-After can cause a sleep/repeat within this invocation.

Transient means a later NEW scheduled invocation may retry the same cursor;
it does not authorize automatically replaying a recorded failed idempotency key
as a new effect. Preserve existing kernel recorded-result semantics. No new
scheduler policy/budget is introduced. Terminal refusal carries no generic
"retry the same cursor" wording. Enrollment uses its existing LABELS_FAILED
drop for any failed label discovery, with no invocation receipt/replay semantics.

## P2-4: exact preparation conditions and credential shape

The invocation exchange is UNCONDITIONAL after dispatch/binding and REFRESH
checks, once for every newly dispatched invocation. Zero exchanges only when
an earlier fence/control refuses or a recorded result is replayed. Never send
the envelope's stored enrollment-time token as Bearer on invocation. Refuse a
stored token_uri other than the exact constant BEFORE ANY HTTP, rather than
silently overriding it. No foreign URI parsed into a request.

Use a narrow subclass of plain google.auth.credentials.Credentials with only
the in-memory access token, validated expiry and required minimal scopes. No
universe_domain, quota_project_id, rapt_token, trust_boundary, refresh_token,
client secret, ADC or file fallback. Its before_request checks local validity
and applies the header directly; it never delegates to an implicit renewing
base path. refresh always raises a fixed non-network refusal; tests count zero
calls to it. Expired/near-expiry during a page fails without renewal. No secure
zeroisation claim: custody bytearray cleanup is narrower than copies/parsed
str objects; close HTTP clients and drop references, no erasure guarantee.

Check exchange response scope includes gmail.readonly and contains no Gmail
write scope (send/modify/compose/mail.google.com); bound and validate the list.
Allow only the existing read/identity profile (openid, email/userinfo.email,
gmail.readonly), no expansion. Missing/unknown scope response refuses in this
proposed policy; OWNER MUST CONFIRM compatibility because no live provider
response has been qualified. Do not quietly trust envelope scopes instead.
Positive bounded expires_in is required for invocation token expiry; reject
malformed/missing expiry. No metadata call is added to repair an ambiguous
response. Recovery is explicit owner re-enrollment, not a hidden extra exchange.

Enrollment remains SOW-8's exception: the just-issued access under ADMISSION,
zero EXTRA refresh exchanges; known expiry/first401 -> LABELS_FAILED drop.
Its initial authorization-code exchange is not mislabeled a refresh retry.
No invocation device/context/REFRESH dependency added to enrollment. Only Gmail
changes; shared Docs/Drive/YouTube builders remain untouched.

## P2-5 and P3: acceptance matrix before implementation can qualify

Retain the SOW-8 cases and add synthetic real-SDK/recording-transport proofs:

- Token302/307 and resource302/307: one request, no Location follow, terminal.
- Proxy, netrc and all named CA environment variables set: no effect on origin,
  selected CA context or sends; resource and token lanes checked independently.
- Token429/500/503: exactly one POST; terminal400/401 and CLIENT subclasses
  mapped/report classified correctly with zero resource reads.
- Canary refresh grant and error_description absent from result, error objects,
  exception context and DEBUG logs; no reporter captures credential locals.
- Nonconstant token_uri: zero requests; invocation stored access token never
  appears in any sent Authorization header. No inherited credential extras.
- Every403 reason class, mixed and unknown403, resource429, both5xx lanes,
  bounded malformed/overlarge responses and deadlines; no artifact/cursor.
- Refresh-token field absent, equal echo, changed value, empty and malformed:
  exact successful/refused/report behavior, no durable token write.
- REFRESH stopped globally and at provider scope separately: zero exchange/read;
  controls unreadable stays outage, and stops/binding markers never collide.
- Missing readonly, missing scope, forbidden write scope, bad expiry: refuse;
  enrollment success/expiry/401 has zero extra exchanges and correct drop.
- Stale-connection/BadStatusLine-like transport failure: one send, no resend;
  close/lifecycle compatibility exercised through actual discovery request.
- Three existing 401 xfails removed only in the same final fix PR that makes
  them ordinary passing tests, at labels/list/get boundaries.

Do not log request bodies/headers or response content even in debug mode; no
httplib2 transport/debug stream is instantiated. Test GOOGLE_SDK_PYTHON_LOGGING_SCOPE
and HTTPX/httpcore logger DEBUG explicitly. Catch errors within custody, retain
only fixed safe classification values, release material references, then raise
a fresh sanitized exception OUTSIDE the except block; from None alone does
not clear __context__/frames. No exception reporter captures locals. These are
acceptance conditions, not a Python memory erasure guarantee.

## Review, communications and next objective

Continue the existing DESIGN route with this explicit P2 response, pending the
owner's acceptance of HTTPX-backed resource adapter, CA/cap/timeout choices,
missing-scope fail-closed policy and rotation/client recovery route. Do not
claim all five P2s cleared by writing this memo. Council owns the verdict.
No auth implementation until owner/council approval; final fixture PR remains
separate and needs slot release, actual changelog, integration/gate and exact
final-head review. No new provider, admission scope, migration or activation.

Update council with current PR inventory and this delta; its fixture PR-scope
answer is already accepted, so no repeated identical question. Update Architect
with source/records status and next objective: clear concrete design P2s and
obtain the post-invocation-record fixture slot. Ask guidance on sequencing and
safe ops recovery/report ownership. SOW-1 remains ACTIVE; no runtime mint needed.
All decisions/ruling requests this session are filed in the SOW chain: yes.
