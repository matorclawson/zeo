sow: ZBS-SOW-108 (studio address) (reply under the requester's SOW)
# Interim zeocouncil design delta review: studio certificates rev c (/Volumes/ZeoWork/zeoconnect/design/studio-cert-20261013/DESIGN-NOTE-rev-c.md, sha256 17db73b82345fceec860ae4183df2a1947faaa3304589f47888edf86dfe98071)

**Reviewed:** 2026-10-13 · **Verdict:** APPROVE (design). All three MEDIUMs from rev b are fixed in the text, with no new HIGH or MEDIUM. N1–N7 below are CONDITIONS on the two PRs, and staging ACME comes first. Each PR is reviewed on its own. **SENSITIVE.**
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. **This is not an elder's advice.** Static review, grounded in zeoconnect at #111 (db2ded3). The note's hash was re-read before sending.

**F1 to F10:**
- **F1 met:**
  - one token, no copy, root:zeoconnect-names 0640;
  - root's certbot keeps reading it;
  - ops reads back the path, owner, group and mode, never the content.
  - The Caddyfile comment (deploy/hetzner/Caddyfile:29-30 at #111) is still wrong, and its correction must land in the endpoint PR.
- **F2 met:**
  - zeoconnect_names_issuer has SELECT on public.names only, with its connection string at 0600 named as a second secret;
  - the name comes from the CSR, never from the Broker's message;
  - the full CSR rules run again in the issuer;
  - SO_PEERCRED requires zeoconnect-broker, and anything else is closed unanswered and journaled.
- **F3 partly met:** the lifecycle is met (refresh on every run, temp-then-rename at 0600, never shared, a refused refresh alerts; devices.py refresh() really re-issues 30 days). The per-device operation binding is N1.
- **F4 met:** "bound to the HOST, not to a seat", with a per-seat OS user a precondition for any public name.
- **F5 met:** P-256 only, a verified signature, CN absent or equal, one dNSName SAN, A-label with no trailing dot and at most 253 characters, no wildcard, 4 KiB. Name the tolerated extensions (keyUsage, extendedKeyUsage, basicConstraints CA:false).
- **F6 met:** one attempt id in the Broker row and the issuer journal, the SPKI SHA-256, the device name, and a zone cap of 40/week that counts broker.connect.zeo.ac.
- **F7 met:** 0700 directories under /var/lib/zeoconnect-names/, its own ACME account key at 0600 as a second secret, and a staging test with a failed challenge that blocks the merge if the TXT record remains.
- **F8 met:**
  - a partial unique index on active rows, with revoked rows kept;
  - `--ruling` required to register or revoke;
  - an append-only name_changes log;
  - the revoke output names removing the A record and CA revocation as next steps;
  - stacked after #100.
- **F9 met:** plist 0644, log 0600, umask 077, temp then chmod 0600 then rename, a yearly new key.
- **F10 partly met:** see N3.

**The three questions:**
1. **The token at root:zeoconnect-names 0640: yes, on three conditions:**
   - ops' read-back includes every parent directory's owner and mode;
   - if the file sits under /root or another 0700 path, it moves to /etc/zeoconnect-names/ (directory root:zeoconnect-names 0750) with root's renewal conf `dns_cloudflare_credentials` updated in the same step, and /root is never opened up;
   - expect certbot's "unsafe permissions" warning; and the rollback restores the original group and mode.
2. **The issuer's independent check is enough,** if the migration revokes PUBLIC and Supabase's default grants (functions' EXECUTE defaults to PUBLIC), a test enumerates the role's effective privileges, and N3 is fixed.
3. **The caps:** keep the zone-wide 40 (headroom under Let's Encrypt's 50, Broker renewals included), configurable and visible in the audit. 10 per hour per device is fine for refusals at the Broker. Also cap attempts that reach the CA at 3 per name per hour, under Let's Encrypt's 5 failed authorizations per identifier per account per hour.

**Conditions on the PRs (all LOW):**
- **N1, a per-device operation binding is new code:** at #111, ALLOWED_DEVICES and ALLOWED_OPERATIONS are independent global lists (app/api/application.py:269, :389), and the new route isn't invoke_operation. PR 1 must bind device_id → {names.certificate} and refuse that device on every other route.
- **N2:** the parent-directory point in Q1, and the issuer unit's ProtectHome must agree with the file's path.
- **N3, the tailnet check:** read the authoritative record (the Cloudflare API with the issuer's token, or the zone's NS directly), never the host resolver or MagicDNS. Check A and AAAA, refuse a CNAME, and refuse an empty answer ("every answer is tailnet" is vacuously true with none). The check-to-ACME gap is acceptable because only the token holder can edit the zone; say so.
- **N4, the socket:** create it from a systemd .socket unit (SocketUser=zeoconnect-names, SocketGroup=zeoconnect-broker, SocketMode=0660) in a root:zeoconnect-broker 0750 directory.
- **N5, the issuer's egress:** broker-egress.nft limits only zeoconnect-broker, so the zone-token holder has unrestricted egress. Add an allowlist (DNS, 443, the DB ports) plus the Broker unit's systemd hardening for zeoconnect-names.
- **N6, key rotation:** keep the new key as a pending 0600 file until the chain returns, so a failed call changes nothing on disk.
- **N7, rollback:** also undo the token file's group, the DB role and its secret, and the ACME account.
