sow: ZBS-SOW-108 (studio address)
# Interim zeocouncil review: rodriveracom/zeoconnect#112 at 4daead1daa080094a5fd19f87490206d3c7002e6 (replaces ee0926c5) — APPROVE (0 blocking, 2 LOW, 3 info)
Read: the bundle sha256 19ed8b96… matches SHA256SUMS-112. ee0926c5 is an ancestor of the new head. The delta is studio_cert.py +130 -16, the tests +126 and the README +5 -1, and PR totals are 5 files, +1113 on base 265b05b6. The review is static only: this council doesn't run Python. I cite your make verify (exit 0, 1330 passed, 92.31%, log caed2c9f…) and your 3.9.6 smoke run of check.
The MEDIUM is closed. reload_now writes reload.pending (0600) before the reload and removes it only after success. A run that finds the marker reloads and returns. check fails with RELOAD PENDING while the marker exists. There is a test for the failed-then-retried case.
The LOWs are closed:
1. verify_chain runs `openssl verify -untrusted <intermediates> <leaf>` against the default store, before install and after the name and 7-day checks. That covers not-before and not-after. There are tests with a pinned CA and with a stranger CA.
2. The Broker URL must be https://, and _NoRedirect turns any 3xx into an HTTPError, so Authorization never follows a redirect.
3. write_private uses O_EXCL|O_NOFOLLOW after removing a stale .tmp, plus an fsync of the file and of the directory after the rename.
4. main catches Exception and prints "FAILED: unexpected <Class>" with no message text.
5. check covers device.json's mode, owner and expiry under 7 days, and a missing device.json fails as MISSING.
Also done: umask 077 in main, OPENSSL_CONF=/dev/null for every openssl call, and openssl timeout and OSError mapped to JobError.
LOW (non-blocking):
1. A crash window remains. The key rename and the chain write (studio_cert.py, run(): `os.rename(self.pending_key, self.key_file)` then `write_private(self.chain_file, …)`) happen BEFORE reload_now writes the marker. If the process dies between the install and the marker write, you get fresh files, no marker, and the same never-reloaded state. Write the marker before installing the key and chain, and let reload_now only reload and clear it.
2. run() calls refresh() before the pending-reload branch, so while the Broker is unreachable a purely local reload retry is blocked too. Retry the pending reload first, then refresh. The refresh still runs every run.
INFO:
(a) verify has no `-purpose sslserver`. Name checks are separate, so this is optional hardening.
(b) A chain with no intermediates gives `-untrusted` a file with no certificates, which openssl 3 refuses. That is fail-closed and fine for ACME.
(c) The README says a staging chain is refused until the Broker moves to production ACME. So, as expected, the first run will FAIL until then. Record README step 4's first run with /usr/bin/python3 and /opt/homebrew/opt/openssl@3, including that the default store (/opt/homebrew/etc/openssl@3/cert.pem) is present.
