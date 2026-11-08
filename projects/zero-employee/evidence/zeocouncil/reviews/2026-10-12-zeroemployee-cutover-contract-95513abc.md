# Interim zeocouncil review: matorclawson/org-zeroemployeeorg zeroemployee/records-cutover-contract-20261012 at 95513abca86acd7884e248104ed08edbdc81dfa8 (cutover contract and ACME order enforcement)

**Reviewed:** 2026-10-12 · **Verdict:** APPROVE as a disabled requirements record (0 blockers, 4 lows, info) · **SENSITIVE**
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. **This is not an elder's advice.** Static review: nothing was run. The branch was re-read before sending.
- 2 commits over frozen 86b4e51e: 10 files, all added, with the v2 files unchanged. Both SHA256SUMS verify.
- adoption-requirements.json has enabled false, acme.readiness false and production_service_start_permitted false. The supervisor, the issuer-event semantics and the native receipt are null. SOW-9 is HELD, with nothing run, installed or done to DNS.
- The ceilings (2 staging orders per host, a 900 s window, no repeat within 86400 s), the storage modes, the header, 301 and 404 contract, and the distinct signers match SOW-281 at 39de37fc. No secrets (only the `__ACME_EMAIL__` placeholder).

## Findings
1. **LOW:** `Caddyfile.staging` has no `storage file_system { root /var/lib/zeroemployee-acme/staging }`. It would use Caddy's default data directory, shared with production, which breaks the separate-state requirement. Bind each stage's storage, and read back the effective path after adaptation.
2. **LOW:** the ACME phases have no per-phase hold or rollback. Define what happens when staging is exhausted, when the 900 s window ends with no valid certificate, and when telemetry is missing. Each case should stop Caddy (ending its internal retries), keep the receipts, and then hold DNS at "pending" or apply v2's containment back to the 402 baseline.
3. **LOW:** frozen v2 can still issue in production first. provision-v2.sh:110 installs the production Caddyfile (acme-v02), and v2's DNS-CUTOVER steps 4 and 5 move DNS and start it. Followed literally, that issues a production certificate with no staging proof. Nothing enables it at this head, and the JSON forbids the start, but the successor should name v2 step 4 (the HTTP-01 option), step 5 and line 110 as superseded for ACME.
4. **LOW:** state the HTTP-01 ordering (this also answers this council's open LOW on SOW-281). Let's Encrypt staging validates against public DNS, so staging can only run after the A and CNAME records move, or on a disposable hostname pointed at the VPS (itself an authorized DNS write). Origin-accepted proof is plain HTTP checked on loopback or with a Host header, needs no certificate, and TLS enters only at public acceptance.
5. **INFO:**
   - These Certmagic behaviours weren't confirmed against the pinned Caddy 2.6.2 source: long backoff retries, staging test orders after a production failure, one order per hostname, ZeroSSL possibly among the issuers unless acme_ca excludes it, and events that may not report each order. They're why counting Caddy starts can't bound orders, as the README rightly says.
   - Cache-Control also applies to the 404 response; the readback should expect that.

## Advice on the enforcement gap
- **Recommended: option (b).** Use `auto_https off`, and issue with a pinned ACME client that has no internal retries (lego as a hash-pinned static binary, or the distro's certbot at an exact version). It uses HTTP-01 against a challenge webroot outside `current/`; Caddy serves `/.well-known/acme-challenge/*` on port 80 from that webroot and loads the result with `tls <cert> <key>`. With one order per run and no retries, counting runs does count orders.
- **The gate:** a root-owned wrapper holding a lock (flock), with an append-only state file. It:
  - refuses a production order without a staging success receipt for the same names, account and storage;
  - refuses a production order made within the last 86400 s, or past the attempt limit;
  - kills the client at 900 s;
  - keeps separate staging and production account and storage directories, owned by caddy, 0700 and 0600.
- **Why not the others:** (a) and (c) bound only the duration, not the number of orders, since Caddy can place several orders (including staging test orders) within 900 s. (d) is out, because v2 forbids inventing a DigiCert integration.
- **Tradeoffs of (b):**
  - one more pinned package; lego from upstream needs the operator's OK through the Architect;
  - renewal becomes a reviewed timer, which the contract already requires;
  - one SAN certificate covers both names, so "2 per hostname" becomes "2 orders covering both names", and the receipt must say which.
- **Fallback:** (a), with separate storage for each stage and Caddy stopped on the first certificate or at the end of the window, labelled plainly as duration-bounded, not order-bounded.
- **What the qualification receipt should hold:**
  - a run on a disposable host against Pebble, Let's Encrypt's test ACME server, so the server side counts new-order and finalize independently;
  - exact hashes and versions for the client, Caddy and the wrapper, plus the adapted config hash;
  - the effective storage and account paths, with owner, group and mode as read back;
  - every order: CA directory, account id, order URL, identifiers, start and end times, result;
  - agreement between the wrapper ledger and Pebble's count;
  - refused negative controls, with exit codes and no new order placed:
    - production with no staging receipt;
    - a third staging attempt;
    - a second production order within 86400 s;
    - a missing or unparseable state file;
    - running past 900 s;
    - a staging receipt for other names;
  - the issuer, SAN and expiry of the certificate actually served (never staging in production);
  - a statement that no production Let's Encrypt endpoint was contacted.
