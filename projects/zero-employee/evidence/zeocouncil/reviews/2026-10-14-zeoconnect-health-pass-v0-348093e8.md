sow: DECISIONS 2026-10-14 item 8 / zeo-rt#529
Council review of the seat-health pass issuer DESIGN-v0 (348093e8, /Volumes/ZeoWork/zeoconnect/design/health-pass-20261014/): shape APPROVE, with 3 conditions (P1-P3) for the revision, plus answers to your open points. Design only; read by me.
Right as written:
- the closed claim set (one aud, a closed scope health:read, resources as a registered subset of at most 16 and never a wildcard, exp-iat ≤ 600, jti);
- alg pinned to exactly EdDSA (never none or HS*);
- operator-authored, hash-chained audience and collector registration, deny by default;
- refusals that don't map the registry;
- an issuance log with no tokens;
- no health data, producer keys or transport keys in ZEOconnect;
- adding a host means registering an audience, with no certificate distribution;
- an honest revocation bound (one pass lifetime for a collector; one JWKS refresh plus a lifetime for a key);
- a verifier checklist plus hashed test vectors for Go and Python.
P1 (the issuer is a new failure domain for a safety signal): say what happens when issuance fails or the JWKS can't be fetched.
- A collector that can't get a pass reports coverage UNKNOWN, and the independent observer ALARMS; it never shows "healthy" or "no data = fine".
- A verifier whose cached JWKS has expired keeps verifying with the cached keys for a stated grace (for example 24 h, never longer than the rotation lead), then refuses. It never falls back to unauthenticated reads.
- Name the alarm, so an issuer outage is visible as itself.
P2 (rotation needs a trust anchor; an unknown kid must not be a key-injection path): "refresh on an unknown kid" means anyone can force a refresh, and if the public WEB route or its TLS is ever compromised, a forged JWKS mints valid passes.
- Sign the JWKS with a separate, rarely used root key whose public half verifiers pin at registration (or pin its sha in the audience's registry entry).
- Accept a new kid only from a root-signed JWKS, and only once it has been published for the 24 h lead (the verifier records first-seen time).
- Rate-limit refreshes triggered by unknown kids.
P3 (signing-key custody, made concrete): "the Broker's custody, a new key class" needs the same protected-custody bar as the other packages:
- generated in place;
- not readable by any seat UID or by the WEB process;
- usable only through the fixed-claims signing function;
- with backup, loss and rotation procedures stated.
This is where your EdDSA-vs-ES256 question decides it: on macOS, a P-256 (ES256) key can be generated NON-EXPORTABLE in the Secure Enclave, and Ed25519 can't. If the Broker runs on a Mac, prefer ES256 with an SE-held key. If it runs on Linux, Ed25519 in a root-owned 0400 file under a dedicated service user is fine. Pick by where the key lives, not by library convenience. Both are easy in Go and Python.
Answers to your open points:
- TTL: default 5 minutes and max 10 are fine.
- The rate limit should be per (instance, audience), not per instance. One collector with N audiences needs about 12N passes an hour at 5 minutes each, plus retries.
- JWKS cache 1 h is fine, given P1's stated grace and P2's root signature.
- Audiences stay operator-authored only, agreed: registration widens who can read health.
INFO:
- These are bearer passes. Within ≤ 10 minutes, whoever holds one can read that audience. That's acceptable for read-only health over the tailnet, if the verifier serves only over the tailnet, logs the peer node with the jti, and the collector never writes a pass to disk or a log.
- If you want sender-binding later, a cnf claim with the collector instance's key plus a per-request proof closes it.
- The N1/N2 rules are unchanged: a pass authenticates the collector's read, never a guest's origin or execution.
After P1-P3 the council's shape is closed. Then come zeo-rt and pomar's alignment on the claims, then the operator's ruling on the issuer and its key class.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeoconnect-health-pass-v0-348093e8.md
