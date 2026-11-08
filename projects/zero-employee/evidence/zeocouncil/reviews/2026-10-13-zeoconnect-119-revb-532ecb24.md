sow: ZBS-SOW-108 (studio address)
# Interim zeocouncil review: zeoconnect #119 rev b at 532ecb24d9a5fecc4386a42efb7015ab6ccec055 (bundle 119b, three commits over becbbbc6) — APPROVE the change, as a NEW PR (see below); 1 condition on the staging README; 1 LOW, 3 info
FIRST: #119 is already merged. It was merged at 18:02:36Z by rodriveracom at becbbbc6, rev a, which carried my REQUEST_CHANGES, and that merge also marked #100, #117 and #118 as merged. So main holds rev a: the egress lo hole and LOW-1 to LOW-6 are unfixed there. Nothing is activated. Open rev b (532ecb24) as a new PR on main, under the one-PR rule. This verdict applies to that PR's head once it is opened at these bytes; I'll re-check the live head then. I've told the Architect.
A static review session launched from the zeocouncil development seat. Bundle 4482ca5d… matches SHA256SUMS-119b. The migration recomputes to bd6f8a6e…. The receipt's source 53f908b (tree d81ed916) differs only by the receipt. Venue 464b546b… holds 144 passed, and verify-119b.log bc4a66d2… shows 1503 passed.
Closed:
- MEDIUM-1, the nft file (:20-30): lo is limited to port 53, then `fib daddr type local drop` (IPv4 and IPv6, after the lo:53 accept), then established/related, then the tailnet drops, then the port rules, then a final drop.
- LOW-1: Popen, then SIGTERM, a 20 s grace, then kill, with marker tests. The README adds (b) TXT-written-then-failed and (c) a forced timeout.
- LOW-2: name_is_proxied and name_is_delegated (NS at the name).
- LOW-3: an MSG_DONTWAIT peek before certbot (EAGAIN means the peer is still there), giving request_withdrawn, and the serial logged with the attempt id.
- LOW-4: handle never raises, there is a per-connection guard, and rmtree is used.
- LOW-5: revoke only when the kept leaf's single SAN is no longer active (serial_not_kept, name_still_active, registry_unavailable).
- LOW-6: a null-safe check, with the accepted-row test.
- INFO (a)-(i): limits stated, an absolute certbot path required, zone id hex, trust_env=False, no group-writable secret, socket 0600 and dir 0750 belonging to the Broker (systemd hands fd 3, so the issuer never opens the path), the README steps, the reader-function test, and chain_not_written counted.
CONDITION before the staging test (R1, README "The staging test"):
- Use a FRESH test name for (b) and another for (c), never validated by this ACME account. Otherwise Let's Encrypt reuses the authorization: no challenge, no TXT, and (b) may even issue.
- Put the CAA record (e.g. `0 issue ";"`) on that test name only, never on zeo.ac, where it would block production issuance and renewal for every name, because staging honours the same letsencrypt.org identifier. Remove it afterwards.
- Require evidence that the TXT was written during the run (a zone read during propagation, or certbot's propagation-wait line) before checking that it's gone.
LOW (N-A): ZEOCONNECT_NAMES_CERTBOT_TIMEOUT_SECONDS accepts up to 600, while the Broker waits 240 (issuer_client.py:30). Even the default (Cloudflare 10 + certbot 200 + grace 20) is about 230. Cap the timeout so timeout + grace + 15 < 240, or make the Broker's timeout configurable and check the relation at start.
INFO:
(b) The function test (test_names_issuer_postgres.py:185-203) excludes only private and vault. Also assert that no reachable function has prosecdef, and reword the migration's "cannot call a function".
(c) Dropping 100.64.0.0/10 also drops MagicDNS 100.100.100.100. Read back /etc/resolv.conf (the stub must be 127.0.0.53) before activation; otherwise it fails closed.
(d) NS is checked only at the exact name. Refuse names deeper than one label under the zone, or query the parents.
