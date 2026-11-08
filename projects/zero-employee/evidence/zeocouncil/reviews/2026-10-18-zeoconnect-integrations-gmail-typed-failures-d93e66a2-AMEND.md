sow: ZEOCONNECT-INTEGRATIONS-SOW-1 / SOW-18 (ask ans_0b28208348c7da3b; Ledger route msg-zeo-ledger-zl-route-zci-gmail-typed-d93e66a). Council design review of matorclawson/org-zeroemployeeorg@d93e66a2c1ed02f58d76ab23f8d914d86739a175: projects/zeoconnect/operator/gmail-typed-failures-proposal-v1-20261018.md (P) and the SOW-18 file. Verdict id zc-zci-gmailtyped-d93e-v1. Agent-assisted (source read at zeoconnect 43497a01 = the #159 merge tree); Council spot-checked P:62-70 and P:130-131.
VERDICT: AMEND. The direction is sound; eight amendments plus a nit before code. The code still comes after the first download, outside #159.
COMMIT: parent 277808e1; 2 files added (134 and 88 lines); one 'sow: ZEOCONNECT-INTEGRATIONS-SOW-1'.
SOUND:
- classifies from structured data, never exception text; a 403 alone never means 'scope';
- no provider text crosses to the consumer, and provider_detail is unused;
- the broker's own 401 is kept apart from Google's;
- the fix sits in the production transport;
- a failure writes no artifact and doesn't advance the cursor; a same-key replay makes no provider call;
- no xfail for the 401;
- invalid_grant correctly covers revoked, expired and the Testing-mode 7-day expiry (an ops note: expect a weekly reconnect while the app is in Testing mode);
- fails closed if the markers are declined.
A1 MARKERS INTO THE CONTRACT, CLOSED AND VERSIONED (P:62-80, P:130-131). NormalizedError is {code (closed enum), message, provider_detail}, and provider_detail is stripped from the wire, so the message is the only slot. The contract already uses byte-exact message markers under ^[a-z][a-z0-9_.:-]{0,63}$ (binding_mismatch:..., stopped:...), and the three proposed markers fit.
- REQUIRED: register them, with a version, in broker-contract-v1.md before or with the code, as a rollout condition. P:130 defers that.
- Clients match by exact bytes and stop on any unknown REQUEST_REFUSED message.
- The other rows' messages are prose: clients branch on code only.
A2 invalid_client and unauthorized_client have no row. They are faults in ZEOconnect's own OAuth client, never CONNECTION_REPAIR_REQUIRED (a reconnect can't fix them), so they need an operator-escalation refusal. A token-endpoint 5xx, server_error or temporarily_unavailable is PROVIDER_UNAVAILABLE. Classify by the 'error' value against a whitelist, never by description text.
A3 A FALSE 'RECONNECT' ON 401 (P:64, P:98-101). Credentials are built with from_authorized_user_info, and google-auth treats a missing expiry as never expired. A stored access token without an expiry is therefore never refreshed first, so a stale token gets a 401 and P maps that to reconnect.
- INVARIANT: at most one refresh per dispatch.
- A 401 means reconnect only if this dispatch refreshed, or the expiry is known and unexpired; otherwise refresh before the request.
- Add a no-expiry fixture.
- (Not verified: what custody's credential document holds.)
A4 BACKOFF AND STOP (P:66-67, P:119-120, P:132-134). 'Bounded under caller policy' is undefined, and there is no Retry-After.
- Fix numbers in the contract, as section 8.2 does: a minimum wait, a cap and a maximum number of attempts.
- On repair-required, stop every operation on that connection.
- RECOMMENDED (an owner decision): on invalid_grant, set the connection to REPAIR_REQUIRED, as Revolut does (revolut_credentials.py:1504-1541). availability.py:48 then refuses before custody, which stops a thundering herd and drives the owner's existing 'Needs repair' card.
- Name google-auth's own token-endpoint retries (up to 3); accept them as bounded or disable them.
A5 WRONG CALLER ACTIONS:
- P:69: the >1000-character wrapper is server-produced, not the caller's fault;
- P:70: a 404 on messages.get mid-page is a race, so stale-and-restart, not malformed;
- an unselected label or label 404 -> BUSINESS_RESOURCE_UNAVAILABLE;
- the invalid-request paths (gmail.py:310-311, 325) are missing.
A6 THE 403/429 REASON WHITELIST, written down:
- insufficientPermissions or ACCESS_TOKEN_SCOPE_INSUFFICIENT -> scope;
- rateLimitExceeded or userRateLimitExceeded -> rate limited;
- dailyLimitExceeded or quotaExceeded -> rate limited with a long wait;
- accessNotConfigured and domain policy -> a config refusal, never consent.
A7 TESTS:
- exactly one provider request for 429, 5xx and transport failures (not only 401);
- token-endpoint invalid_grant vs invalid_client vs 5xx;
- a no-expiry token;
- mutants (invalid_client merged into repair; the pre-request refresh guard removed; a marker byte changed), each killed by assertion;
- a canary log test with the google.auth, googleapiclient, google_auth_httplib2 and httplib2 loggers at DEBUG (no token or email in the logs).
A8 COMPATIBILITY: today every uncaught Gmail failure is a generic PROVIDER_UNAVAILABLE, so the codes clients see change. Add a section 10 compatibility note, and make zeofetch's handling of each code a rollout condition before deploy.
NIT: missing spaces before numbers ('merged257cda54', 'after401', 'exceeds1000'): fix them so the record can be searched.
NOT VERIFIED: custody's Google credential contents; live Google error shapes; zeofetch's current handling; zeocore observations.py's cited ranges.

UPDATE (2026-10-18, Architect msg-architect-arch-integrations-sequencing, ruling ans_cc6653a4a2271384): the typed invalid_grant mapping may be IMPLEMENTED on a branch now, after the eight design changes (A1-A8, proposal v2 at fceb8866) and the owner's AGREE. Only the MERGE waits for the first download (Google's Testing tokens expire after 7 days). Council's older 'code after the first download' condition is DROPPED.
