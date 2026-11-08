sow: ZBS-SOW-108 (studio address)
# Interim zeocouncil review: rodriveracom/zeoconnect#119 at becbbbc6d08ea6e13737aa6c558dcd8285945cb3 (the certificate issuer, slice 3; two commits over #118 96ca90b4) — REQUEST_CHANGES (1 MEDIUM in the shipped egress file; 6 LOW, three of them activation conditions; info) · SENSITIVE
A static review session launched from the zeocouncil development seat. It ran nothing.
Identity:
- The bundle b0fc8eac… matches SHA256SUMS-119. The ref is becbbbc6, two commits over 96ca90b4. The live head is unmerged at becbbbc6.
- The migration sha256 recomputes to 0bedaa24…. The receipt's source 0ceccc8 (tree 88717085) differs from the head only by the receipt.
- The venue result a1a25559… holds 143 passed. verify-119.log dcbbce77… shows 1485 passed.
- There is no new dependency.
- Nothing runs on merge: compose_broker uses NoIssuer unless ZEOCONNECT_BROKER_ISSUER_SOCKET is set.
What holds:
- SO_PEERCRED: every connection's uid is compared with the Broker user's (looked up at start), and root is refused. The socket dir is 0750 zeoconnect-broker:zeoconnect-names with a 0660 socket, and the listener comes from systemd only.
- certbot: an argv list with no shell, PATH and HOME only, 0700 config, work, log and scratch dirs, a 200 s timeout, and staging unless production is spelled exactly. No output is parsed, and the kept leaf is 0600.
- Cloudflare: GET only, no redirects, the token in the header only and never logged. N3 refuses an empty answer, a CNAME, any A/AAAA outside 100.64.0.0/10 or fd7a:115c:a1e0::/48 (IPv4-mapped forms included), and multi-page answers.
- The reader role: nologin noinherit nobypassrls, `select (name, status)` on names, with policy `status = 'active'`.
- Revocation needs a ^[0-9a-f]{1,64}$ serial and the issuer's own kept file: no traversal.
- Fixed reason words back to the Broker, which re-filters them and re-runs check_chain.
- My #118 rev-b LOW is closed (UnsupportedAlgorithm, DuplicateExtension and UnsupportedGeneralNameType are caught, and public_key() is inside the try, with tests).
MEDIUM-1 (deploy/hetzner/names-issuer-egress.nft:15): `oifname "lo" accept` opens every local listener on every port, because traffic to the host's own addresses (public, tailnet, 127/8) leaves on lo. That makes the header's "cannot reach another service on the host" (:4-6) false. Fix: allow lo for UDP and TCP 53 only (the stub resolver), and drop 100.64.0.0/10 and fd7a:115c:a1e0::/48 before the port rules, so 443 and 53 can't reach tailnet peers.
LOW, conditions before activation:
1. (issuer.py:243-251) subprocess.run(timeout=) sends SIGKILL, so certbot's cleanup can't remove an _acme-challenge TXT record. Neither staging failure case writes a TXT record (both fail before certbot), so the gating test can't show cleanup works. Use Popen, then terminate, about 20 s, then kill. Define a staging case that writes the TXT and then fails validation, plus a forced timeout, and check the zone after both.
2. (issuer.py:155-161) N3 reads the content but not `proxied`. A proxied record with tailnet content resolves publicly to Cloudflare's edge. Refuse when any record is proxied (name_is_proxied), and consider refusing NS at the name.
3. (issuer_server.py:101-104, issuer_client.py:30) A request queued behind a long issuance can be answered after the Broker's 240 s timeout. It is then issued with no serial recorded and can't be revoked through the normal path. Before running certbot, peek at the peer (recv MSG_PEEK returning b"" means abort), and log attempt_id with the serial.
LOW, follow-ups:
4. (issuer_server.py:95) An unexpected exception in handle ends serve_forever. Wrap it and answer issuer_error (or issuer_timeout once certbot has run), and use rmtree for scratch.
5. (issuer.py:392-401) Revocation trusts the Broker: any kept serial can be revoked on its word. Load the kept leaf and revoke only if its SAN is no longer active in the registry.
6. (migration 20261013100000:38-40) `serial is null or outcome='issued' or reason='revoked_mid_flight'` evaluates to NULL, and passes, for an accepted row with a serial and NULL reason. Use `outcome='failed' and reason is not distinct from 'revoked_mid_flight'`, and add the test row.
INFO:
(a) The issuer has no rate limit of its own and doesn't check device binding, so N1 rests on the Broker and database. State it, or add a per-name daily cap.
(b) Pin certbot's absolute path in the env file.
(c) Validate zone_id against ^[0-9a-f]{32}$.
(d) Pass httpx trust_env=False.
(e) Refuse a group-writable token file.
(f) The socket dir's names group isn't needed (fd 3 from systemd).
(g) The README lacks `systemctl enable --now …socket`, and step 7's ALLOWED_OPERATIONS addition looks unneeded.
(h) Add a PG test of has_function_privilege for the login role over every function outside pg_catalog.
(i) no_chain_written isn't counted toward limits, though the CA may have issued.
N5 as stated is port-based (53, 443, 5432, 6543 to any address). Even with MEDIUM-1 fixed, it doesn't stop the zone-wide token leaving to any HTTPS host, DNS tunnelling, or database ports anywhere. A real host allowlist needs an egress proxy; say so as the accepted limit.
Design conditions: N1 is met at the Broker. N3 is met for content, with LOW-2 as an activation condition. N5 is present, with MEDIUM-1 to fix.
Not verifiable here: real certbot --csr behaviour, Cloudflare proxied and filter behaviour, Supabase PUBLIC function grants, the production loopback listeners, and which commit the verify log ran on.
