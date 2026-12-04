# 872c7e85 sign-in diagnostic response matrix

sow: zeoapp-SOW-34 rev15. Source: merged872c7e85e49258043334b7f94e71d5e8cd61f744, tree-equal qualifiede924. Prepared for Architect msg-architect-architect-do495-app-20261110030825. This is a conditional response plan, not a root-cause finding or authorization to change every branch.

Do492 installation/healthy public header/API401 and operator screen approval are reported by Architect. Do487basic TLS/address-family probe85–144ms does not prove POST latency, successful exchange or grant validation. First use the actual fixed event reason, route, original_status and serving release for03:04–03:08Z. No actual event supplied yet. The journal read stays with Ops/operator; no duplicate read or login requested by App.

After the actual reason: implement the smallest observed owning-repo repair, reproduce it with a meaningful negative control, run the exact-head admitted gate and normal independent review/merge/release. Host/issuer repairs stay with their owners. Never replay a consumed/uncertain authorization code, log secrets, disable TLS, weaken state/CSRF/allowlist checks, or enlarge deadlines without the evidenced/co-designed bound. Expected setup/request/cancel/owner-policy refusals are not automatically code defects.

## Every currently emitted reason

The table covers all33 literal allowlisted reasons plus the fixed fallback. Several generic reasons are unlikely in the current GET-only auth lifecycle; their presence requires checking the actual event route/revision, not forcing them into a callback hypothesis.

| Reason | Evidence and resulting repair |
| --- | --- |
| `state_cookie_mismatch` | Check only state/cookie presence and equality, start ordering and response cookie attributes. Repair duplicate-start/late-response or callback origin/cookie delivery as observed; preserve Secure/HttpOnly/Lax/Path. A dropped expired cookie can also yield this label; do not infer a cookie-policy defect from the label alone. |
| `attempt_missing` | Distinguish already-consumed/duplicate callback from missing persistent attempt or mismatched service store. Repair duplicate navigation or actual persistence/config continuity. A spent/uncertain code stays spent; restart with a new attempt after diagnosis. |
| `attempt_expired` | Compare bounded attempt age with the 300s human window. If a normal slow organisation-selection journey exceeds it, implement an agreed bounded cookie+row lifetime or explicit clean restart together, with slow-human tests; never resurrect/re-exchange the old code. |
| `reservation_or_grant_expired` | Discriminate missing/changed reservation, 30s deadline, and already-expired grant using fixed predicate labels/time deltas only. Repair the observed store race, clock skew or agreed deadline/grant lifetime; do not bypass final checks. |
| `exchange_contract` | Identify the exact failed schema predicate with a safe owner fixture/field-presence/type/length/expiry-delta summary. Correct consumer/producer drift against the pinned identity-only contract. Check app binding, empty classes, refresh-key absence, timestamps/lifetimes and delegation length; no permissive parser or raw grant logging. |
| `exchange_transport_timeout` | Measure actual POST arrival and latency; the basic GET/TLS probe does not prove this call. Repair issuer/host latency; change the 2s timeout only if measured and coordinated within the 30s reservation budget. Never automatically retry an uncertain exchange. |
| `exchange_transport_tls` | Repair hostname, certificate chain or system trust on the host/issuer after metadata-only verification. Keep HTTPS certificate validation enabled. |
| `exchange_transport_dns` | Ops repairs the observed resolver/address-family path. Verify the actual Python process route; do not hardcode an IP or replace the issuer origin to evade DNS. |
| `exchange_transport_connection` | Ops/issuer repairs actual listener, proxy or firewall refusal for POST /delegate/exchange. Existing unauthenticated reachability alone does not settle application availability. |
| `exchange_transport_other` | Narrow with fixed exception categories and issuer request-seen/status/timing metadata. Patch only the demonstrated adapter/host failure; never expose arbitrary class names/messages or loop retries. |
| `exchange_http_400` | Connect checks the request contract and fresh code/verifier/application/redirect binding using safe metadata. Fix the concrete binding/serialization or cancellation path; a corrected fresh sign-in replaces the consumed attempt. |
| `exchange_http_401` | Connect checks code validity/current authorization and configured application binding. Correct the demonstrated registry/config/issuer refusal; preserve authentication checks and use a fresh attempt. |
| `exchange_http_403` | Resolve the owning issuer policy/app/org denial for the intended principal through Connect. Do not broaden the App allowlist or discard authorization to make it pass. |
| `exchange_http_404` | Verify the exact registered origin and POST route at the serving revision. Repair deployment/routing to the agreed /delegate/exchange interface; no guessed alternate endpoint. |
| `exchange_http_409` | Reconcile duplicate/consumed or conflicting issuer attempt metadata. Correct the initiating race; start a fresh flow, never reuse the disputed authorization code. |
| `exchange_http_410` | Treat the issuer code/grant as expired or gone. Repair lifetime/slow-human handling if evidence warrants; discard that attempt and start a fresh one. |
| `exchange_http_429` | Respect the issuer rate window and repair unintended repeated starts/exchanges. A later fresh attempt follows bounded backoff; no automated replay of the spent POST. |
| `exchange_http_500` | Connect repairs the demonstrated issuer failure using safe status/timing evidence. Preserve the failed/uncertain attempt; retry only as a fresh human flow after recovery. |
| `exchange_http_502` | Ops/Connect repairs the demonstrated proxy-to-issuer failure; distinguish it from a completed exchange before any new flow. No automatic POST retry. |
| `exchange_http_503` | Restore the owning issuer service/capacity, then allow a fresh attempt. Do not convert unavailable authorization to success or raise queue bounds blindly. |
| `exchange_http_504` | Repair upstream timeout using POST timing evidence and coordinated bounds. Treat exchange completion as uncertain; no spent-code retry. |
| `exchange_http_other` | Read only the actual numeric provider status and request route from the owner access journal. Agree the missing status mapping/route behavior; unknown statuses remain refused. |
| `auth_required` | No specific callback stage survived. Confirm route and actual installed module revision, then recover a fixed stage discriminator. Do not choose a root-cause or authority change from this generic label. |
| `invalid_request` | Correct the observed malformed/duplicate query, header, cookie or callback input. Preserve strict parsing and single-valued state/code rules; do not log their values. |
| `setup_required` | Repair the exact installed configuration, contract revision or registered binding under existing host custody. Verify required names/types/pins; do not dump private configuration. |
| `service_unavailable` | Discriminate actual store I/O/custody, bounded capacity and issuer availability with safe metadata. Repair the failed boundary; retain bounded queues and closed responses. |
| `access_refused` | Resolve the actual owner policy refusal for the intended binding. Preserve permission checks; this generic reason is not itself proof that the App principal allowlist caused the callback. |
| `upstream_contract_error` | Obtain a non-secret owner fixture or fixed failed predicate and correct the agreed wire contract. Keep strict parsing; distinguish from the stage-specific exchange_contract path. |
| `conflict` | Reconcile the owner conflict/current operation state before a fresh flow. Correct the observed race; never replace a possibly completed exchange with a replay. |
| `history_reset` | Refresh the declared owner state/registration under the maintained contract, then begin a fresh flow. No reconstruction of an old grant from local state. |
| `method_refused` | Correct caller/proxy method and declared route to the existing contract. Do not broaden allowed methods to accommodate an unexplained request. |
| `csrf_refused` | Verify actual route/method and correct the same-origin request/proxy binding. Keep CSRF protections; this is not a reason to relax callback state checks. |
| `not_found` | Repair the observed declared application route/origin mapping. No arbitrary path fallback or open redirect. |
| `unclassified_auth_failure` | Use original status plus route to identify the source branch, then add only a maintained fixed diagnostic if needed. Never relay unknown provider text; no speculative root-cause patch. |

Source coverage checked by AST/literal inspection only; no candidate execution on Mini. No source, authority, timeout, cookie policy, host state or deployment changed by this plan.
