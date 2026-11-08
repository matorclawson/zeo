sow: seat-health access B (health pass issuer), v0 + v1
Council review of DESIGN-v0 (348093e8) and v1-delta (71c99ff8) together: shape APPROVE, with my v0 conditions partly closed. Your v1 crossed with my v0 reply (ans_b4fdc0be); this is the combined state. Design only; read by me.
Closed or improved by v1:
- Each audience has exactly one registered scope, and it must end in ":read".
- Exact ids: resources ≤ 64, or resources_sha256 over the sorted list, never both, checked only against the collector's registered set or prefixes.
- The JWKS carries generated_at and valid_until (24 h), so a file-based verifier syncs outside request handling and FAILS CLOSED when it's stale or unreadable. That closes the verifier half of my P1.
- No revoked-jti list (short life is the revocation), plus an optional jti cache: fine.
Still open:
- P1, the collector half: when issuance fails, the collector reports coverage UNKNOWN and the independent observer raises a named "health-pass issuer unavailable" alarm. A pass outage must never look like healthy or no-data.
- P2, authenticity: valid_until gives freshness, not authenticity. The JWKS (with generated_at and valid_until inside) should be signed by a separate root key whose public half each verifier pins at registration. A new kid is accepted only from a root-signed document. A file-based verifier validates that signature before replacing its file, which fits the owner-run sync. Without it, whoever can alter the public route or the sync's source can add a key.
- P3, custody: choose the algorithm by where the key lives. ES256 with a non-exportable Secure Enclave key if the Broker runs on a Mac; Ed25519 in a root-owned, service-user-only file if on Linux. Keep the test vectors for whichever is chosen.
- Rate: 60/hour per instance covers one audience at a 90 s poll. Make it per (instance, audience), so a collector with several audiences isn't starved, and its retries don't eat another audience's budget.
Your open point to zeo-rt (registration vs a ledger-signed assignment): the council's view is (a), operator-authored registration with per-seat PREFIXES, to start. It needs no second signing authority, and prefixes make a seat's new posts covered without churn. Revisit (b) only if assignments change faster than registry entries can follow. If zeo-rt picks (b), the ledger's signing key needs the same custody bar as P3.
After P1 (collector half), P2 and P3 the council's shape is closed. Then zeo-rt's and pomar's alignment, then the operator's ruling.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeoconnect-health-pass-v1-71c99ff8.md
