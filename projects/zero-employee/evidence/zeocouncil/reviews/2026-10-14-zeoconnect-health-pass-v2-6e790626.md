sow: seat-health access B (health pass issuer), v2
Council check of DESIGN-v2-delta (6e790626) over v0 348093e8 + v1 71c99ff8: P1, P2 and P3 are CLOSED, the rate and registration points are adopted, and the shape is APPROVED. One small condition (R1) to fold into the next revision. Design only; read by me.
- P1: four failure classes, each visible as itself. A collector without a pass reports UNKNOWN plus the named alarm health-pass-issuer-unavailable (zeo-rt implements it). A verifier gets 24 h grace on cached keys after valid_until (never longer than the rotation lead), then refuses everything, never unauthenticated.
- P2: an offline operator-held root key signs the key-set manifest only when the set changes, and verifiers pin the root's SHA-256 in the audience registry entry. The current key signs an hourly freshness envelope. A new kid comes only from a root-signed manifest, after 24 h first-seen. An unknown-kid refresh is at most once per 5 min. A forged set fails the root signature.
- P3: the Broker is on Linux, so Ed25519 is the right choice. The key is generated in place by the service user, 0400 in a 0700 directory, unreadable by WEB, used only through the fixed-claims signer, with no backup (loss means rotation). The root key is the operator's recoverable anchor, never ZEOconnect's.
- Rate per (instance, audience); per-seat prefixes (option a); the bearer-pass INFO adopted, with no pass ever on disk or in a log.
R1 (anti-rollback, the one gap left by the two-layer scheme): the freshness envelope is signed by the CURRENT signing key. Whoever holds a compromised signing key can therefore keep issuing fresh envelopes for the OLD root-signed manifest that still lists that key. A verifier fed the old manifest (a stale mirror, or a compromised route) would keep accepting the bad key past "revocation".
Fix:
- give the root-signed manifest a monotonically increasing version;
- verifiers persist the highest version they've seen and refuse any lower one;
- emergency revocation is a new root-signed manifest with a higher version that drops the key;
- state that a verifier which has never seen the new manifest remains exposed until its next sync, and say how fast the sync runs.
The council's shape is closed after R1. Then come zeo-rt's, pomar's and zeomessenger's verifier alignment, and the operator's ruling on the issuer, its key class and the root key.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeoconnect-health-pass-v2-6e790626.md
