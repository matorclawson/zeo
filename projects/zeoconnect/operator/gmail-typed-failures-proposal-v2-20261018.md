# Gmail typed failures v2: council amendments

**Created:** 2026-10-18 · **Last-updated:** 2026-10-18 · **Status:** DRAFT awaiting amended design decision before code.

sow: ZEOCONNECT-INTEGRATIONS-SOW-1

Supersedes proposal v1 at org d93e66a2. Addresses council
zc-zci-gmailtyped-d93e-v1 A1–A8. Owner AGREE is
msg-zeoconnect-20261018T131607Z-bc5156, including Gmail-local transport
ownership. Architect ans_cc6653a4a2271384 now permits branch implementation
before first download after owner agreement; merge remains after first download,
frozen-head target 2026-10-23. Council's later verdict repeats the older code
sequence: request explicit alignment, retaining its before-code design gate.
This is a design amendment, not implementation approval or a released contract.
Main priority: Rasa newsletter end to end, per operator priority stack and
Stream A expiry-handling assignment. Anthropic receiving work stays parked.

## Source and ownership

Runtime source remains frozen 43497a01, PR #159 merged at 257cda54; fetched main
af523e57. Existing failures in app/connectors/gmail.py:87 and193–198 erase
cause; GmailDispatcher:306–352 can return an existing FAILED_SAFE normalized
error. Installed zeocore 0.12.0 observations.py:65–87 accepts that result;
:251–266 makes uncaught exceptions generic PROVIDER_UNAVAILABLE.

No new enum, wire field, operation, provider, migration, scope, credential shape
or dependency. No provider/production request. My later PR owns Gmail gateway,
dispatcher, Gmail-local transport/helper, tests and numbered fragment.
Owner-only contract changes are proposed as an owner-authored/adopted commit
before or with code, not silently edited by this seat. Owner owns enrollment,
credential material shape, Broker persisted repair transition and reconnect UI.
Zeofetch owns caller adoption; ops owns release. Rollback is source revert;
owner must separately specify rollback of persisted repair state.

Fresh error handoff for owner: MemberBroker._invoke_read receives
self._observations.observe's result around app/broker/member.py:1194–1210.
result.receipt.normalized_error and admitted organization/connection are
available before _observation_response. The formatter :1441–1475 stays pure.
Owner must distinguish fresh invocation from exact replay before audited,
tenant-scoped state mutation; reconnect follow-up must not reapply on replay.
This proposal/PR changes only the observation result, never connection status.

## A1: owner contract candidate, section 6, Gmail failure markers version 1

For google.gmail.labels.list and google.gmail.messages.read_page, failures
return existing HTTP 200 status failed_safe and normalized_error{code,message}.
Broker HTTP 401 remains device/member auth: stop, do not retry. Google HTTP
401 is normalized below, never passed through as a Broker authentication error.

Register these exact UTF-8/ASCII bytes in broker-contract-v1.md section 6,
under a heading explicitly versioned Gmail failure markers v1:

| Code | Exact message marker | Meaning |
| --- | --- | --- |
| REQUEST_REFUSED | gmail_continuation_stale | Stored continuation no longer fits provider listing/window, or messages.get returned404 mid-page. |
| REQUEST_REFUSED | gmail_continuation_invalid | Caller continuation syntax invalid OR a server-produced resume wrapper cannot fit the existing 1000-character bound. |
| REQUEST_REFUSED | gmail_response_invalid | Provider list/message identity or shape, date, or full RAW validation failed. |

Clients match markers by exact bytes, never substrings or provider prose.
Unknown REQUEST_REFUSED messages stop. Every other row branches on code only,
with fixed human-readable messages and no machine meaning in their prose.
No provider_detail on wire, no metadata used as an unofficial reason field.
The marker registry and section 10 compatibility note are rollout conditions.
No new schema-version property is added; v1 versions this closed registry.

## A2, A5, A6: closed classification and caller behavior

Internal errors are Gmail-specific subclasses/reasons of ProviderGatewayError.
Preserve them through labels/page catches; map at dispatcher without touching
control/custody/revocation exceptions. Failure emits no artifact or partial page,
advances no cursor, retains no fabricated RAW/hash and logs no provider text.

| Evidence | Existing code | Fixed message or registered marker | Caller behavior |
| --- | --- | --- | --- |
| Resource 401 after pre-request credential rule below; refresh error=invalid_grant | CONNECTION_REPAIR_REQUIRED | Reconnect Google in ZEOconnect | Stop ALL operations on this connection; await repair, no retry around401. |
| Refresh error=invalid_client or unauthorized_client | REQUEST_REFUSED | Gmail OAuth client configuration requires operator attention | Stop; escalate through Architect/owner/ops. A user reconnect cannot repair client configuration. |
| Token endpoint 5xx or error=server_error or temporarily_unavailable | PROVIDER_UNAVAILABLE | Gmail is temporarily unavailable | Numeric transient schedule below; no refresh loop. |
| Missing required local scope; known scope 403 reason | PROVIDER_SCOPE_MISSING | Google Gmail read-only consent is required | Stop connection work for owner/consent action. |
| Resource 429, or known rate/quota 403 reason | RATE_LIMITED | Gmail rate limit reached | Conservative numeric rate schedule below, including daily quota cases. |
| Resource 5xx or transport failure | PROVIDER_UNAVAILABLE | Gmail is temporarily unavailable | Numeric transient schedule below. |
| Unselected label, or provider label/resource404 identifying unavailable selected label | BUSINESS_RESOURCE_UNAVAILABLE | Selected Gmail label is unavailable | Stop; owner/caller reselects a granted resource. Never widen selection. |
| Anchor/window mismatch or messages.get404 after listing | REQUEST_REFUSED | gmail_continuation_stale | At most one bounded null-cursor restart of the SAME window; dedupe by ID. A second stale failure stops/escalates. |
| Malformed caller continuation | REQUEST_REFUSED | gmail_continuation_invalid | Stop; correct caller syntax. No blind same-cursor retry. |
| Server-produced wrapper exceeds 1000 characters | REQUEST_REFUSED | gmail_continuation_invalid | Server constraint, not caller blame: at most one null-cursor restart with page_size=1, same window/caps and ID dedupe. If already 1 or it repeats, stop/escalate. |
| Malformed RAW/message/list shape or identity, invalid date | REQUEST_REFUSED | gmail_response_invalid | Stop/escalate; no restart that masks invalid bytes. |
| Invalid labels body, unknown operation, invalid page request | REQUEST_REFUSED | Gmail request is invalid | Stop; correct caller request. Admission-level HTTP 400 remains unchanged. |
| Unknown refresh error, other provider4xx, config/domain refusal | REQUEST_REFUSED | Gmail request refused | Stop/escalate; do not infer reconnect or transience. |

Structured OAuth token error whitelist is exactly invalid_grant,
invalid_client, unauthorized_client, server_error, temporarily_unavailable.
For RefreshError inspect dictionary args' error key only, bounded shape; never
str(exc) or error_description. HTTP token status 5xx takes transient precedence;
401 is terminal and is never retried, including at the token endpoint.
An OAuth401 containing invalid_client remains configuration refusal, not repair.
Missing/invalid local credential material is a safe owner escalation, not an
invented invalid_grant. No custody document or real token is inspected here.

Resource error reason whitelist, from bounded structured Google JSON only:
- insufficientPermissions or ACCESS_TOKEN_SCOPE_INSUFFICIENT -> scope.
- rateLimitExceeded or userRateLimitExceeded -> rate.
- dailyLimitExceeded or quotaExceeded -> rate with the conservative long wait.
- accessNotConfigured, domainPolicy or DOMAIN_POLICY -> configuration refusal.
Use status 429 as rate even without a reason; arbitrary 403 is not scope.
Recognize only documented structured reason/status slots under error.errors or
error.details; limit classification input to 16 KiB and at most 10 entries.
Oversized/malformed/ambiguous evidence fails to generic refusal for 4xx;
never parse free-text messages. Mixed conflicting 403 reasons fail closed to
configuration/unknown refusal, not an automatic resume. Status5xx is transient.
This bounds classification work, not SDK HTTP response memory.

## A3, A4: pre-request refresh and attempts

Invariant: at most ONE logical credential refresh per dispatch, before resource
calls when expiry is missing/unknown, expired, or otherwise invalid. Known
unexpired credentials can go directly to the resource. If refresh fails, no
resource request occurs. Once refreshed in this dispatch, disable all further
implicit refresh, even across a multi-message page. If credentials expire
mid-page, fail safely; do not refresh again or publish partial artifacts.

Disable AuthorizedHttp response-triggered refresh/retry (refresh_status_codes
empty, max_refresh_attempts=0 or equivalent) and execute resource requests with
zero SDK retries. One failing resource request for401/429/5xx/transport; no
second attempt. Fixture uses real discovery client and recording transport.
Token-endpoint401/invalid_grant/invalid_client is terminal; zero retry around401.

Source correction to council A3 premise: installed google-auth 2.57.1
Credentials.from_authorized_user_info at credentials.py:497–507 sets absent
saved expiry to utcnow minus REFRESH_THRESHOLD. A pure synthetic constructor
probe returned expiry present=True, expired=True; no network, no real material.
Do not claim missing expiry stays valid in THIS constructor. Retain no-expiry
fixture and explicit rule nonetheless, including an injected expiry=None case,
so transport remains correct if the library/credential construction changes.

Name and bound SDK token retries: google.oauth2._client uses
ExponentialBackoff, whose installed _DEFAULT_RETRY_TOTAL_ATTEMPTS is3, initial
interval 1s, multiplier 2, jitter 10 percent. Candidate policy accepts ONE logical
pre-request refresh with at most THREE token HTTP attempts for5xx/transient
structured errors only; no401/invalid_grant/client retry. Do not add an outer
retry or reset that counter. Auth library can classify description text as
retryable internally: the Gmail-local token transport must enforce the closed
status/error whitelist, so prose alone cannot authorize another token request.
If public hooks cannot enforce this without private API changes, stop and
propose disabling token retries via the Gmail-local boundary; never silently
accept a broader policy. Tests inject sleep/clock, no real waits or calls.
Owner/council must approve this bounded-token-retry choice before code.

## A4: fixed caller backoff candidate for contract section 6

These are upper bounds and minimum waits, not automatic work permissions.
Same-key retries read recorded failure only. A new provider attempt requires a
fresh key; only the explicitly allowed transient codes permit it.
- PROVIDER_UNAVAILABLE: at most 3 total attempts per logical page, including the
  first, waits 5s then 10s; generic exponential formula min(5*2^n,60)s. Stop after
  exhaustion, or any nontransient code. No SDK resource retry inside an attempt.
- RATE_LIMITED: all rate/quota cases share one code, so use the SAME conservative
  long schedule: at most 3 total attempts, waits 3600s then 7200s, capped 86400s.
  No client parses prose to infer shorter quota treatment. Persist the wait and
  terminate the foreground run rather than keeping a seat asleep for hours.
- REQUEST_REFUSED stale/invalid-marker restarts are separately capped at ONE
  total restart per bounded download window, not one per page. Server wrapper
  remediation follows the table. Unknown REQUEST_REFUSED and response-invalid
  never restart automatically. Window/time/message/byte bounds never widen.
- CONNECTION_REPAIR_REQUIRED stops every operation on that connection until an
  owner-confirmed reconnect/repair, not just the current page. Broker/device401
  stops the whole caller session. Code-only handling for other known failures.

Owner recommended persisted repair: dispatcher stays pure, receipt carries
CONNECTION_REPAIR_REQUIRED. Owner's separately reviewed Broker/definer change
sets an appropriate existing needs-repair state, audited/tenant scoped, and
availability blocks fresh calls. No owner state field is set by this adapter.
Until that owner slice lands, consumer-wide connection stop is mandatory; no
claim that an active connection row is already fenced by the typed result.

## A7: implementation acceptance and mutation matrix

Use synthetic fixed canaries, no real credentials/account IDs. Full make verify
at exact frozen source head plus hash-bound logs/source bundle; actual-numbered
fragment; sow line in every commit and first PR body line.

Real discovery/HTTP recorder + real MemberBroker wire and exact replay:
- Labels and page(list/get):401 then tempting200 -> repair-required, exactly one
  failing resource request and zero response-triggered refresh;429/5xx/transport
  likewise exactly one request. Healthy multi-message pages still work.
- Missing-expiry document auto-expired by real constructor, injectedNone expiry,
  expired, known-unexpired, second refresh denied; at most one logical refresh.
- Token invalid_grant vs invalid_client vs unauthorized_client vs5xx and error
  whitelist; transient token attempts <= 3; terminal token 401 exactly one.
- Scope/rate/daily-quota/domain-policy/unknown/mixed 403,429,invalid label/request,
  stale 404/anchor/window, invalid/long continuation and malformed RAW distinct.
- No partial artifact/cursor advance. Whole RAW/schema2/skips/counts preserved.
- Exact same-key failed replay preserves code/marker with zero provider calls.
- Captured logs at DEBUG for google.auth, googleapiclient,
  google_auth_httplib2 and httplib2, plus stdout/stderr: no canary access/refresh
  value, client secret, email, provider response body or request authorization.

Mutants killed by assertions: drop typed propagation; enable refresh-after401;
merge invalid_client into repair; remove pre-request unknown-expiry guard;
change one marker byte; merge scope/rate 403; leak provider text; make replay
call provider; bypass token attempt cap. No xfail substitutes for conformance.
Report any surviving mutant honestly and strengthen causal fixtures before gate.

## A8: owner contract section 10 compatibility and release conditions

Existing clients see generic PROVIDER_UNAVAILABLE today; this changes failure
semantics while preserving wire shape and successful schema2 artifacts.
Section10 must list the new codes and closed marker registry version1, including
unknown REQUEST_REFUSED fail-closed behavior. No old client may automatically
retry generic errors after rollout without adopting the new policy.

Before deployment, zeofetch must demonstrate each code/marker action, bounded
restart/backoff counters, connection-wide repair stop, fresh-key retry semantics,
unknown-code/message fail-closed behavior and unchanged schema2 RAW intake.
Owner contract text must be adopted; owner/council exact source verdict and
Architect release sequencing remain required. No live expiry/reconnect claim
from local synthetic tests. Owner reconnect UI/state and ops release stay
separate; first download still determines merge order, not design completion.

## Decisions requested on this successor

Owner: adopt/author section 6 marker/backoff and section 10 compatibility text,
and agree the receipt-only adapter vs separate repair-state integration.
Council: accept A1–A8 amendment, numeric bounds and token retry choice; confirm
implementation may start now under Architect ans_cc6653a4a2271384 once amended
design is approved. Code remains gated until that answer; freeze by 2026-10-23,
merge only in assigned post-first-download slot. No other scope added.
