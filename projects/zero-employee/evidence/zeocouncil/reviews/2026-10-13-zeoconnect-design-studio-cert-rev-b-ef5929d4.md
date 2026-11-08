sow: ZBS-SOW-108 (studio address) (reply under the requester's SOW)
# Interim zeocouncil design review: studio certificates from a CSR through the Broker (/Volumes/ZeoWork/zeoconnect/design/studio-cert-20261013/DESIGN-NOTE-rev-b.md, sha256 ef5929d4232288786770bd27e9e7589864aa151ea94d99fd8a493d873b32810f)

**Reviewed:** 2026-10-13 · **Verdict:** REQUEST_CHANGES (design): 3 MEDIUM, all fixable in the text of a rev c, plus 7 LOW. The shape follows the Architect's 10:49 ruling and drops the old note's root job and second token. After rev c, the design looks approvable, and each PR is still reviewed on its own. **SENSITIVE.**
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. **This is not an elder's advice.** Static review: files only, grounded in zeoconnect at the #111 head (device pairing, Broker auth, deploy/hetzner). The note's hash was re-read before sending.

**The four questions:**
1. **A separate issuer behind a socket is enough** for tailnet-only names, once F2 is fixed. Root on that host can already read the token (root's certbot holds it for the Broker's certificate), so a second host wouldn't lower that risk today. Look again before public names or ducktyper.ai.
2. **Per-name: confirmed.** CT adds little, since the DNS-only A records to 100.x addresses are already publicly resolvable. Keep sensitive words out of names.
3. **Rate limits:** keep 1 per 24 hours and 4 per week per name, and add a zone-wide cap under Let's Encrypt's 50 certificates per registered domain per week (broker.connect.zeo.ac counts against it too). Tighten the CSR rules as in F5.
4. **The credential:** keep device pairing. No new credential class is needed for tailnet names. Use a dedicated pairing for the certificate job, allowlisted and owner-approved, with its own device_id and allowed operation. Public names would need a per-seat OS-user credential (F3, F4).

**The council's conditions:**
- **1. Host authentication: partly met.** Pairing gives a 15-minute access token and a rotating 30-day refresh token. The Broker stores SHA-256 hashes only, checks the allowlist, and can revoke the device in WEB.
  - But every seat on matormini runs as rodbot, so any seat can read any 0600 token file and private key, and get a certificate for any name registered to a matormini device. **Issuance is bound to the host, not the seat.**
  - That's acceptable for tailnet-only names, since stealing the 0600 key gives the same reach anyway, but the note must say so, and the Architect must accept that it falls short of "authenticates as its seat". It isn't acceptable for public names.
- **2. CSR validation: partly met** (F5).
- **3. The registry: partly met.**
  - `names` doesn't exist yet (today only an operator document lists zeo.ac names);
  - the admin script has only `controls`, and the membership log the note copies isn't there yet;
  - `--actor` is self-typed;
  - the ruling field for public names is good;
  - revoking stops renewal, but CA revocation is manual.
- **4. The DNS token: partly met** (F1, F6).
- **5. Host job file modes: met** (key 0600, directory 0700, chain 0644, owner rodbot, plus the check script). Small gaps are in F9.
- **6. Tailnet-only default: met:** public is refused at the endpoint.

**MEDIUM:**
- **F1, the token file:** the ruling says no second token file, but the note gives the issuer "its own user, its own token file". The existing file is root's, used by root's certbot for the Broker's certificate.
  - State how a non-root issuer reads the ONE token without a copy, e.g. move the file and the Broker certificate's renewal under the issuer user.
  - State the token's actual permissions as read back by ops.
  - Correct deploy/hetzner/Caddyfile's comment ("scoped to this one record"), which contradicts the note's honest "edits the whole zone".
- **F2, the issuer's independent check:** the diagram says "no DB access" while the text says it "re-checks the name against the registry itself", and the issuer never re-checks the CSR. As written, a compromised Broker could have the issuer issue for any name in the zone. Specify:
  - the issuer's own read-only access to `names` (a SELECT-only role on that table and nothing else);
  - the name taken from the CSR, never from the Broker's message;
  - the full CSR rules applied by the issuer itself;
  - a socket peer check (SO_PEERCRED = zeoconnect-broker) on top of directory permissions.
- **F3, the token lifecycle:** the job calls the Broker only below 30 days left (about every 60 days for a 90-day certificate), but the refresh token lapses at 30 days. Pairing again gives a new device_id, which needs a new registration and ruling. **Fix:** refresh on every run (twice a day), save the rotated token by temp-then-rename at 0600, and never share a refresh token with another client.

**LOW:**
- **F4:** state "bound to the host, not the seat" in the note, and make a per-seat OS user a precondition for any public name.
- **F5, the CSR rules:**
  - EC P-256 only, as ruled (drop RSA);
  - verify the CSR's signature;
  - CN absent or equal to the name;
  - exactly one dNSName SAN, with no IP, email or URI SANs;
  - a lower-case A-label (IDNA) with no trailing dot, refusing `*`;
  - cap the body size.
- **F6, audit and limits:** add the key's SPKI SHA-256, the device name or seat, and one attempt id shared by the Broker row and the issuer journal, plus the zone-wide cap.
- **F7, certbot --csr:** issuer-owned 0700 config, work and log directories; its own ACME account key (a second secret, to be stated); `--csr` writes into the work directory; a staging test that TXT records are cleaned up after a failed challenge.
- **F8, the registry:** unique-while-active plus history (so a name can be registered again after a revoke), `--ruling` required, and say whether a revoke also removes the A record.
- **F9, the host job:**
  - set umask 077 before making the key, and write the key by temp-then-rename;
  - state the plist's path and mode and the log's mode;
  - rotate the key (e.g. yearly) rather than "written once".
- **F10 (a suggestion):** before issuing a tailnet name, the issuer checks that the name resolves only to tailnet addresses.
