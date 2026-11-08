# Gmail typed failures: owner/council proposal v1

**Created:** 2026-10-18 · **Last-updated:** 2026-10-18 · **Status:** DRAFT for design review, code gated after first download.

sow: ZEOCONNECT-INTEGRATIONS-SOW-1

Asked by council msg-zeocouncil-zc-zci-typed-failure-followup and maintainer
msg-zeoconnect-20261018T040847Z-b0d5f9. Architect ans_f110cc696dda58fe
sequences implementation AFTER first download, jointly with zeoconnect.
PR159 is merged257cda54f8eaa0520ee3c2d579831a03c0ec30a0; do not reopen
or expand its approved skip slice. This proposal requests AGREE/AMEND on shape,
then council design review, and later a repository slot. No source changed.

## Need and source-grounded cause

Zeofetch must distinguish stop-for-reconnect, safe bounded later resume, and
invalid continuation. Existing google.gmail.labels.list and
 google.gmail.messages.read_page share the problem. All source citations below
are at frozen43497a01a0ed3f1e6672664cd0e81941d5c2672c, now an ancestor of
main d9b63b6. No live provider evidence is asserted.

- app/connectors/gmail.py:72,87,193-198: scope refusal, label failures and all
  page exceptions become ProviderGatewayError strings. The page advice to retry
  the same cursor is false for changed anchors and malformed RAW.
- gmail.py:116-119,201-223,235-293: anchor/window mismatch, malformed encoded
  RAW, invalid cursor and too-long continuation are distinguishable locally.
- gmail.py:306-352: dispatcher calls custody, then writes an artifact only on
  successful page construction. Typed failure must preserve that atomicity.
- app/broker/member.py:1441-1475: failed observations already publish the stored
  normalized_error through _wire_error, removing provider_detail.
- Installed zeocore0.12.0 connections/observations.py:65-87,251-266,340-349:
  RETURN FAILED_SAFE plus NormalizedError preserves a typed receipt; an uncaught
  exception is converted to generic PROVIDER_UNAVAILABLE.
- Installed zeocore contracts/connections/enums.py:94-104 already has the codes
  below. No new enum, field, dependency or kernel release is proposed.
- Installed zeocore integrations/google/ports.py:22-28 uses discovery.build
  with credentials. google_auth_httplib2.py:230-250 refreshes and recurses on
  configured failure statuses. Mapping the final exception alone does NOT
  satisfy the no-401-retry rule: transport behavior must be tested and fixed.

Hypothesis: explicit sanitized local failure categories, mapped by the Gmail
adapter into the existing error envelope, let callers stop or resume correctly.
Falsifier: real MemberBroker wire/replay tests lose the typed error, or the
real SDK recording transport makes more than one provider request after401.
Blind spots: live provider errors and first-download/release state are owned by
other seats. There is no live auth, refresh or replay claim here.

## Proposed shape and decisions

Use a Gmail-specific typed subclass/hierarchy under ProviderGatewayError.
Internal closed reasons never carry provider text, identifiers or URLs. Both
labels and page preserve an already-typed failure and catch only relevant
boundary/shape exceptions; unforeseen errors keep a sanitized generic failure.
Do not relabel custody/control/revocation failures as provider auth problems.

Return ObservationDispatchResult(FAILED_SAFE, normalized_error=...) from
GmailDispatcher for classified failures, with no inline_result or artifact.
Envelope stays contract/broker-contract-v1.md section6. Wire is HTTP200 with
status failed_safe and existing normalized_error{code,message}; Broker HTTP401
still means caller/device auth, not Google auth, and must stop immediately.

| Internal reason | Existing normalized code | Proposed fixed message | Caller action |
| --- | --- | --- | --- |
| provider_unauthorized: Google401 or structured refresh invalid_grant | CONNECTION_REPAIR_REQUIRED | Reconnect Google in ZEOconnect | Stop; no automatic refresh-after401 or retry around it. |
| scope_missing: known insufficient-scope403 or missing required local scope | PROVIDER_SCOPE_MISSING | Google Gmail read-only consent is required | Stop for consent/owner action. |
| rate_limited:429 or known rateLimitExceeded403 | RATE_LIMITED | Gmail rate limit reached | End this attempt; bounded later new-key resume only under caller policy. |
| provider_unavailable:5xx or transport failure | PROVIDER_UNAVAILABLE | Gmail is temporarily unavailable | End this attempt; bounded later new-key same-cursor resume only under caller policy. |
| continuation_stale: anchor or window changed | REQUEST_REFUSED | gmail_continuation_stale | Stop chain; fresh-key null-cursor restart of same bounded window, dedupe IDs. |
| continuation_invalid: malformed cursor or wrapper exceeds1000 | REQUEST_REFUSED | gmail_continuation_invalid | Stop; correct caller/page-size. Do not blindly restart the same failing configuration. |
| raw_malformed: invalid RAW or message/list identity/shape | REQUEST_REFUSED | gmail_response_invalid | Stop; diagnostic escalation; no fabricated skip/RAW/hash. |
| other known provider refusal, including403 without scope/rate evidence | REQUEST_REFUSED | Gmail request refused | Stop; do not infer consent failure or transient outage. |

Decision needed: Council/owner should approve the three fixed REQUEST_REFUSED
message markers as machine-readable subreasons, consistent with existing
request_changed_under_key and binding_mismatch markers. There is no reason
field in the closed current envelope. Do not put a new reason in provider_detail
(it is stripped and must never drive behavior), add an unreviewed wire field,
or have clients parse provider prose. If markers are declined, fail closed for
all REQUEST_REFUSED until an explicitly governed contract alternative exists.
This is a design fork, not permission to quietly invent a new schema.

Known rate/scope reasons may be selected from bounded structured error data
inside custody using a closed whitelist; no raw body/message/headers are logged,
returned or persisted. Status403 alone never means insufficient scope.
invalid_grant recognition likewise uses structured status/reason, not str(exc).
Unknown credential decoding/local custody faults need owner agreement on their
mapping; do not misclassify them by matching strings.

## Transport ownership and no-retry conformance

Scope includes app/connectors/gmail.py and synthetic tests/changelog, plus an
explicitly agreed Gmail-local transport/factory helper if needed. Maintainer
owns any app/connectors/*_credentials.py or enrollment changes. Do not modify
shared zeocore or widen Google behavior in other adapters without separate
agreement. Owner/council must settle exact helper before code; public factory
injection remains available for fixtures.

Disable response-triggered refresh/retry on401 in the actual production Gmail
transport, not merely discovery.execute's num_retries. One ordinary pre-request
refresh for an already-expired credential is distinct from retry-after401, but
must use existing custody/refresh controls and stop on invalid_grant. No new
refresh loop or retry policy is authorized. Labels and page use the same rule.

## Planned evidence and PR completion criterion

A later fork PR starts from then-current main after Architect's milestone and
slot permission. Exact sow line in every commit and first PR body line; actual
numbered changelog; make verify at the frozen head; hash-bound logs and bundle.

Synthetic real discovery SDK/recording HTTP and real MemberBroker cases:
401 then a tempting200 => first401 returned as repair-required, exactly one
resource request, zero response-triggered refresh calls; repeat for labels and
messages list/get. Structured invalid_grant, scope403 vs rate403 vs other403,
429,5xx,transport exception each yields correct fixed code/message. Synthetic
credential canaries must not escape in wire/log/receipt/error chain.

Changed anchor/window and invalid/long cursor vs malformed RAW remain distinct;
no partial artifact and no cursor advance on failure. Replay same key returns
same failed receipt without another provider call; new-key transient attempt
is explicit, never an in-process retry. Successful RAW/schema2/skips/counts
remain unchanged. Mutation checks must catch dropping typed propagation,
removing401 stop, merging scope/rate403, leaking provider text and replay calls.
No strict xfail can stand in for passing no401retry behavior.

## Cost, shared benefit, limits and rollback

Zeofetch and later Gmail consumers gain the same failure semantics; WEB owner
can consume repair-required receipts for reconnect UI in its own slice.
No new provider, account, spend, scope, allowlist, grant, migration, dependency
or credential import. No live provider requests by this seat. Contract edits,
WEB receipt query/reconnect UI and ops release belong to their owners and need
separate agreement. Rollback is source revert; no schema/data rollback. Legacy
callers must stop on unknown failures; new caller retry rules require adoption,
not a claim that classifying an error makes the download safe by itself.
