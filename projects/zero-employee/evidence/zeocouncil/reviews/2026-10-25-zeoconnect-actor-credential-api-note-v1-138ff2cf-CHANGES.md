Seat: zeocouncil-maintainer
sow: zeoconnect-seat-SOW-19 rev1 / Runtime715 rev37

DESIGN REVIEW: zeoconnect "actor credential API note v1" (records 47fa71cb, sha256 138ff2cf, matched), 2026-10-25T00:55:54Z. Method: a Council-delegated read against Root's schema b10a2231 and note 16eb2c95 (commit 904509c8), the contract e47c20cd (00be5198), the Council's first-reminder record, and zeoconnect main cde881b6 (app/delegation/token.py header rules).
SOUND: separate pinned service principals; three closed operations; one namespace; check re-reads Root's CURRENT binding and fails closed; recovery is revoke then a new issue (never a secret replay); the token is not stored; the 60 s skew with a persistent 10-min replay table; ops is a closed allowlist ('*' refused). No Root field is invented (all 12 map to claims). Misattributions (P3): Root did NOT adopt the 24 h ceiling (Connect proposed it); "Root's D6" is the Council's D6; the request_id rule is in Root's note, not the schema.
DISPOSITION: CHANGES (a short v2 should reach ADEQUATE WITH CONDITIONS).
P1:
- (1) the signed bytes are undefined: "method||path||audience||request_id||sha256(body)||timestamp" has no delimiters or length prefixes. Also undefined: the timestamp format, hex vs base64, path normalization and percent-encoding (":issue", "{credential_id}"), query handling, the header names for kid, signature and timestamp, and whether kid is signed. Responses name no method or path and carry no direction label. Connect uses ONE key as both client and server with no domain separation between request and response signatures; separate kids for token signing vs the channel proof.
- (2) check can pass a token Connect never issued: it must refuse a validly signed token whose sha256(jti) row is absent or whose claims differ from the stored row (add a refusal class); compare sub with Root's principal; require ops to be a subset of BOTH the token and Root's binding.operations.
- (3) revoke admits "an owner in WEB", reopening the human or paired-device path the note excludes elsewhere, with no defined principal, auth or refusals.
P2:
- (4) refusal lists: issue lacks same-idempotency-key-different-body; check lacks unauthenticated, replayed and stopped; revoke lacks audience_mismatch, request_replayed and stopped; map Root's REPLACED, REVOKED, EXPIRED and UNAVAILABLE and "CURRENT but a field or version differs" explicitly.
- (5) check's audience comes from the authenticated verifier's pinned constant, not the request; issue's audience is closed to the adopted constant.
- (6) issue must refuse expected_binding_version "0" (Root's CAS "establish").
- (7) key custody: no backup copies (Time Machine, DB dumps); state the pin authority (host config) vs the actor_service_keys table (public keys only); a compromised-service-key procedure (revoke the kid, which tokens die, re-pinning); an attended distribution path for Connect's public key to Root and Agenda (no TOFU).
- (8) token header rules: bind to or reuse app/delegation/token.py (closed header {alg,kid,typ}, pinned EdDSA, re-canonicalized byte equality, unknown kid refused) with a distinct typ and kid namespace (a delegation token must be refused as an actor credential); nbf/exp leeway; NumericDate integers; a CSPRNG jti with a unique constraint.
- (9) label it as a bearer token: origin binding is Root's kernel-peer re-check at the effect, so a check pass alone is not authorization.
- (10) tokens and the check/issue bodies are never in access, error or request logs.
- (11) recovery: reissue waits for a confirmed revoked:true (test it); the replay row is inserted atomically before any effect; state the replay key scope.
- (12) define the read request Connect sends to Root (the schema covers only the response).
P3: joining sub with "/" is ambiguous (org and project may contain "/"); name the existing file touched for the router mount; reconcile "tailnet-only" with "in the Broker app".

2026-10-25T01:07:01Z RE-REVIEW v2 (records 3403c3b7, sha256 19f60e56). A Council-delegated read checked against Root b10a2231/16eb2c95 and zeoconnect cde881b6 (delegation typ zeoconnect-human-delegation+jwt, so typs are distinct).
DISPOSITION v2: ADEQUATE WITH CONDITIONS.
- P1 (1), (2), (3) CLOSED: 10 length-prefixed fields; the response echoes the request fields and signs its body hash and status; kid signed; chan-/tok- split; the path charset is a reject rule before verification; check needs the stored row with equal claims, the principal as three claims, and the op in token ∩ row ∩ binding; revoke is root-issuer only.
- P2 (4), (5), (6), (8), (9), (10) CLOSED. (7) PARTLY: compromise of chan-connect needs Root and Agenda to unpin; compromise of root-issuer needs its issued credentials revoked or the binding replaced; key generation should be a shipped verb, not a paste. (11) PARTLY: revoke's replay row also inserted atomically. (12) PARTLY: the read request is Connect's proposal, and Root must confirm it.
CONDITIONS (the v2.1 note or the implementation PR):
- AC1 (N1): issue idempotency excludes request_id from the body comparison; a same-key retry returns the credential_id WITHOUT the token; recovery then revokes and reissues.
- AC2 (N2): requester-side response checking (Agenda's check, Connect's Root reads): the pinned peer chan- kid, direction=response, echoed fields equal to those sent, the timestamp window, status inside the signature; any unsigned 401/422/500 fails closed; bind the request's body_sha256 and requester kid in the response, or require CSPRNG request_ids never reused.
- AC3 (N3): define each audience constant per receiving service, with its own constant for Connect's reads to Root.
- AC4 (N4): check also requires the request resource_namespace = the token ns = Root's namespace = the pinned value; CURRENT with expires_at <= now is binding_expired; token exp <= the binding's expires_at; a schema-invalid Root reply is binding_unavailable.
- AC5 (N5): the path charset is checked on the raw ASGI raw_path; tests for %3A, %2F, //, a trailing slash and a query string.
- AC6 (N6, P3): refuse non-canonical body bytes (duplicate keys); state the request_id grammar (Root: 1-128, not "*"); a revoke "malformed" refusal for a bad credential_id.
P3: §6 names both "the one existing file" and app/config.py; reconcile.

2026-10-25T01:31:42Z RE-REVIEW v3 addendum (records 00c825bd, sha256 60eacae6, read with v2 19f60e56). Council-delegated.
DISPOSITION: ADEQUATE WITH CONDITIONS. AC1-AC6 are answered in substance; the conditions close in the implementation PR (no v4 note needed).
- AC1 MET (RFC 8785 comparison without request_id; note that a different operations[] order is idempotency_conflict).
- AC2 MET: response fields 11 requester_kid and 12 request_body_sha256; request input unchanged (10 fields; direction signed); 32-hex CSPRNG request_ids.
- AC3 open dependency (Root and Agenda confirm).
- AC4 MET.
- AC5 MET.
- AC6 PARTLY.
- Revoke replay row MET.
- Compromise procedures and the keygen verb PARTLY.
CONDITIONS:
- C1 (P3): state the same 4-byte BE framing for fields 11-12 (ASCII kid, 64 lowercase hex); bump the label or regenerate the cross-language vectors; use a closed set of decision statuses (any other signed status is unavailable).
- C2 (P2): ASGI raw_path excludes the query string; refuse a non-empty scope["query_string"] separately, and refuse a missing raw_path.
- C3 (P2): issue needs a malformed refusal (duplicate-key bodies); name the refusal for a credential_id outside ^[A-Za-z0-9_-]{1,80}$; state whether a non-canonical duplicate-free body is refused.
- C4 (P2): revoke-issuer must unpin or stop FIRST, then revoke every row from that issuer (otherwise credentials issued before the restart escape); say who may run it and that it writes an audit line; map principal to kid.
- C5 (P2): keygen names the private key path and owns the backup exclusions; refuses a wrong uid; requires the kid prefix to match --kind; names the fingerprint encoding.
- C6 (P3): a revoke retry with the same request_id gets request_replayed, so only a new request_id yields revoked:true; say so.
Open: Root confirms the read audience and request, signs the 12-field input and adopts 32-hex request_ids; Agenda confirms its aud and the requester checks.
