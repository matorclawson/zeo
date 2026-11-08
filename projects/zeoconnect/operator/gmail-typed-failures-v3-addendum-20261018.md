# Gmail typed failures v3 addendum

**Created:** 2026-10-18 · **Last-updated:** 2026-10-18 · **Status:** ACTIVE implementation specification; source review still required.

sow: ZEOCONNECT-INTEGRATIONS-SOW-1

Adds to v2 at fceb8866; applies council zc-zci-gmailtyped-fceb-v2 B1-B8 and
Architect msg-architect-arch-gmail-b3-visible-20261018. Owner agrees v2 and
owns contract and repair-state follow-ups. Branch implementation may start;
merge after first download, frozen head by 2026-10-23. No live claim.

B1: registry v1 has FOUR exact markers: gmail_continuation_invalid for caller
syntax/window mismatch (STOP); gmail_continuation_oversize for server wrapper
(one same-window restart with page_size=1); gmail_continuation_stale for anchor
changes, get404 or missing selected label (one same-window deduplicated restart);
gmail_response_invalid for malformed provider shape/RAW (STOP). Unknown markers
STOP. Owner must adopt the split registry before rollout.

B2: check local credential expiry before EVERY resource request. Missing/expired
at dispatch start permits ONE pre-request refresh. Later expiry fails locally
PROVIDER_UNAVAILABLE, sends nothing, never another refresh. Resource401 means
repair only when the credential was locally unexpired immediately before send.
Test and mutate the mid-page guard. Never refresh/retry after401.

B3: rollout condition on EVERY Gmail calling grant: any STOP or long wait,
including3600/7200s RATE_LIMITED, repair, client refusal and exhausted attempts,
produces operator-visible zeoapp status in the SAME RUN, routed via Architect.
Status names connection, code/exact marker, next-attempt timestamp or stopped.
No provider body or secret. No direct operator mail. Zeofetch owns caller status
and Architect/zeoapp routing acceptance; owner card is later, not a substitute.
No deploy readiness until all calling grants are inventoried and demonstrated.

B4: token Request wrapper owns retry accounting/classification using actual
(status, JSON error key), never RefreshError prose. Terminal401, invalid_grant,
invalid_client, unauthorized_client never retry. Token429 -> RATE_LIMITED;
408,5xx, server_error, temporarily_unavailable, internal_failure and CLOSED
transport failures -> PROVIDER_UNAVAILABLE; one logical refresh, at most3token
HTTP attempts with1s/2s backoff and bounded jitter for transient failures only.
Wrapper raises a sanitized typed error at exhaustion/terminal failure so SDK's
own default3-attempt loop cannot add attempts. Unknown/nonJSON4xx STOP; HTML5xx
is transient by status. Unknown refresh/reauth failures STOP. A new local HTTP
boundary with existing httpx avoids httplib2's hidden socket retries; no new
dependency or owner credential-shape change. Pin token endpoint, no redirects.

B5: closed transient exceptions are httpx.TransportError subclasses only for
actual httpx transport, with recognized socket/HTTP equivalents only if an
injected SDK boundary raises them explicitly and tests name them. Unknown
exceptions become REQUEST_REFUSED, including classifier faults, never retryable.
Control/custody/revocation exceptions retain owner semantics. Custody wraps
provider exceptions, so classify/return a sanitized outcome INSIDE its callback,
then construct the observation error OUTSIDE custody; do not modify custody or
let a typed failure be erased by CustodyProviderCallFault.

B6: canary handlers attach to google.auth,googleapiclient,google_auth_httplib2,
httplib2 before first use; positive DEBUG capture control; test stdout/stderr
and traceback 'from None' suppression; no httplib2.debuglevel changes.
B7: include enrollment/processor regression suites and real labels refresh
fixture. Rollout lists EVERY application/device grant invoking either Gmail
operation, not only zeofetch; owner inventories live grants without exposing
credentials. Unknown/nonadopting callers block rollout.
B8: RATE_LIMIT_EXCEEDED -> rate; SERVICE_DISABLED -> config refusal; conflicting
403 evidence STOP. Keep whitelist bounded and free of prose matching.

Backoff: PROVIDER_UNAVAILABLE3 total attempts,5s/10s; RATE_LIMITED3 total,
3600s/7200s. Remove unused86400s cap. Retry-After is not carried on this wire;
3600s is the conservative rate floor, not proof it exceeds arbitrary provider
Retry-After. A known longer provider delay must not be shortened: fail closed
and surface the wait for owner guidance until an agreed safe delay contract
exists. No clients infer timing by parsing human prose. Unknown errors STOP.
Owner contract text and per-grant adoption/status proofs are rollout conditions.
