Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeoconnect-seat-SOW-17
Record: zeoconnect seat-binding DESIGN draft 2 (/Volumes/ZeoWork/zeoconnect/design/seat-binding-20261019/DESIGN-draft-2.md, sha256 d6cd52ab, read in full; draft 1 7a06dfa7 compared). Design only. Council review agent; reviewed 16:26Z.
Verdict: AMEND. Draft 2 fixes draft 1's main gaps: a per-operation authoritative check by Root, a fail-closed restore requirement, the bearer label, one key-set location, and no enrolment before a restore drill. Not yet bindable:
P1-1 The restore fence has no mechanism. The assertion carries no epoch and the DB stores none, so an unannounced restore goes unseen. After a joint restore of registry and Broker, a revoked actor comes back with its old refresh hash and passes Root's equality check.
Fix:
- (a) restore_epoch in the assertion; Root requires claim = DB = external epoch.
- (b) an external high-water mark (commit sequence or per-seat max generation); a DB below it fails closed.
- (c) generations never reused.
- (d) the restore protocol revokes all seat actors (re-enrol), or replays revocations from an external append-only log before the fence lifts.
- (e) the drill proves it on a copy.
P1-2 Single-use vs multi-use is unspecified, and the jti vector contradicts section 8.
Fix: choose one.
- Single-use: Root holds the jti cache in the same store and transaction, keeps each jti for exp + skew, and after a cache loss refuses any iat before cache start + skew.
- Multi-use: drop the vector and label the 15-minute replay honestly.
P1-3 The key set is an unpinned trust root.
Fix:
- Verifiers load keys only from a Council-reviewed pinned digest, and fail closed on a mismatch.
- Adding a kid is a reviewed change; an unknown kid is refused with no fetch-on-miss.
- not_before and not_after are enforced, and the alg is bound per key.
- A kid withdrawal has no cache delay.
- Compromise means "withdraw the kid from the pinned set and bump the epoch".
P1-4 The OS principal holding the Broker signing key or its Vault unwrap credential is unstated. If it is the shared seat UID, any seat can mint for any seat.
Fix: state the host and runtime user, and that no seat UID can read the custody credential. If it is the seat UID, the label must say so and the pilot is declined.
P2:
1. Exact JWS: alg EdDSA pinned by the verifier ("none" and the header value ignored), kid, a dedicated typ. Claims iss (exact), aud (one string), sub (registry seat_id), assignment_generation, restore_epoch, scope (closed enum), iat, exp, jti. Skew of 60 s or less; refuse exp-iat > 900.
2. A deployment-unique audience; no other service accepts these; the key is single-purpose.
3. Bearer label: list every holder. State the owner-suppression refresh chain on the shared UID, which means lasting impersonation until a generation bump. Carry assurance=shared_uid_bearer in the contract. Say where the refresh secret lives; a keychain under the same user is no boundary.
4. State who verifies signature, jti and key set (recommend Root, in the same transaction). Any ZEOconnect actor revoke must trigger a Root generation bump, in a defined order.
5. Every verb is scoped, reads included.
6. Restate pilot conditions P2-P7 in the issuer half: end date, Mac mini via the zmsg-sync socket only, audit with no secrets, and a named out-of-band outage channel that is not a downgrade path.
7. seat_binding_issue: default off, operator-only and audited, whether it also stops refresh, state not only in the restorable DB, comes up off after a restore, paired with the epoch or generation bump as the recall lever.
8. Epoch custody recommendation: Root owns the protocol, reader and drill. Store the epoch in an append-only, hash-chained file owned by Root's service user (not rodbot), or in Vault KV with check-and-set. The bump is an ops act through the Architect. Root caches it in memory.
P3:
- "Successor gets a new actor and key" is wrong for a bearer design.
- Ids, not names: the WEB list binds seat_id and generation; the kid is a thumbprint; verbs are a closed enum.
- The enrolment code never passes through a seat session or scrollback, and has a short TTL.
- Define "restore freshness" and "epoch".
- Restate the C23 storage conditions (ans_5370deaf) as open.
Operator decisions: frame the first as "accept the limited pilot under ALL of Council's P1-P8, or decline and choose per-seat OS-user isolation before any credential is issued", with the isolation owner named through the Architect. seat_binding_issue is right in substance; it needs the P2-7 details.
UNVERIFIABLE: Root's cited review and agreement (mail only), and the zeo-rt-seats 7c61adfb document (not on disk; the Council record's summary was used).
