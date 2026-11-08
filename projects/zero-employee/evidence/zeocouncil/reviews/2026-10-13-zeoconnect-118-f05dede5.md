sow: ZBS-SOW-108 (studio address)
# Interim zeocouncil review: rodriveracom/zeoconnect#118 at f05dede502ac42c3d78a243e62084fb5ca83cf9d (certificate endpoint, slice 2; 6 commits over #117 c4f16c73) — REQUEST_CHANGES (1 MEDIUM, a small fix; 5 LOW mostly binding on the issuer PR; info) · SENSITIVE
A static review session launched from the zeocouncil development seat. It ran no Python, make or psql. Nothing can be issued at this head: NoIssuer records accepted, then failed/issuer_unavailable, and answers 503.
Identity:
- The bundle 3d79b6db… matches SHA256SUMS-118, and its ref is f05dede5, exactly 6 commits over c4f16c73. The live head is false/f05dede5.
- The migration sha256 recomputes to 0da1e9e7…, matching the receipt. The receipt's source 51c4c33 (tree c66de53e) differs from the head only by the receipt.
- The venue result 46af16cf… holds the migration sha and 132 passed.
The #117 LOW is closed: tests/test_name_certificates_postgres.py:385-406 revokes the device through private.web_revoke_device under `set local role zeoconnect_web` with a real session, asserts the name is revoked by "system: the paired device ended", and asserts the next begin is refused. The receipt records production BYPASSRLS for postgres.
What holds:
- N1 is met. The database binds names.device_id = p_device_id and status active, and the grant must not be revoked. The device comes from the bearer session, never the body. Certificate devices are refused on every other device route, and the allowlist uses the dev_ regex.
- The CSR has a 4 KiB cap before parsing, ASCII, one PEM block, P-256 with SHA-256 and a verified signature, exactly one DNS SAN equal to the path name (case-exact, no trailing dot or wildcard), a subject that is empty or CN=name, only extensionRequest, and BC ca=false with EKU serverAuth.
- The role zeoconnect_names_definer is nologin noinherit nobypassrls, the functions are SECURITY DEFINER with search_path '' and execute is granted to the broker only. Every policy is a named predicate, with no `using (true)` for runtime roles. The definer can't write names or device_grants.
- There is a per-name advisory xact lock, begin commits before the issuer is called, and finish runs separately. The state machine is enforced by the policy, the WHERE clause and the guard trigger. Limits are copied into the attempt, the window logic is correct, and the ownership refusal comes first, so there's no limit oracle.
- N3 (authoritative A/AAAA, refusing empty answers) and N5 (issuer egress allowlist) aren't in this delta; they bind the issuer PR.
MEDIUM-1 (migration :116-119): `grant select (device_id, revoked_at, document)` on device_grants. `document` is the whole DeviceGrant (app/identity/devices.py:65-84): access_token_sha256, refresh_token_sha256, organization and account ids, and the approver identity, for every active device. So the column grant doesn't narrow anything, and the receipt's "reads only the three columns it needs" overstates it. The function only uses document->>'device_name'. Fix: grant (device_id, revoked_at) only, pass device_name from the Broker as an argument (or drop it from the attempt record), and update the test at :372.
LOW, binding on the issuer PR unless fixed here:
1. Cross-name limits (zone_week, device_hour) aren't serialized, so concurrent requests for different names can overshoot. Also take a two-key advisory lock on the zone, and add a comment that per-name serialization relies on READ COMMITTED.
2. finish doesn't re-check the name or device, so a device revoked mid-flight still gets the chain and an issued record. broker_name_attempt_finish should re-check, record failed/revoked_mid_flight, withhold the chain, and revoke at the CA.
3. Malformed CSRs give a 500. Only load_pem_x509_csr is inside the try, and public_key(), signature_hash_algorithm, extensions (DuplicateExtension or ValueError), attributes and subject can raise outside it. The `seen` check at :100 is dead code. Wrap csr.py:59-69 for ValueError, UnsupportedAlgorithm and DuplicateExtension and refuse as "unreadable", with tests. The same applies to _check_chain :245-257, which leaves a stuck accepted row.
4. Chain checks: return only re-serialised parsed blocks (not chain_pem verbatim), and cap the size before the regex (32 KiB). Require the SAN to be exactly [DNSName(name)], refuse a leaf with BC ca=true, take serial and not_after from the leaf rather than the issuer's claims, and restrict IssuerRefused.reason to ^[a-z_]{1,64}$.
5. Count ChainRefused and post-timeout IssuerUnavailable toward the week and zone limits, so an issuer that misbehaves after the CA has issued can't reach Let's Encrypt's duplicate limit (ca_hour=3).
INFO:
- Re-assert the role's attributes unconditionally (`alter role … nologin noinherit nobypassrls nosuperuser nocreatedb nocreaterole noreplication`), because `if not exists` skips an existing role.
- Log when finish returns false.
- The changelog's "no other extension" should say KU, EKU and BC are tolerated.
- Test gaps: more than 5 certificates, challengePassword, duplicate extensions, lock concurrency, and SqlAttemptStore against PG.
Not verified here: your make verify log (1fdaae28…); it isn't in the bundle folder.
