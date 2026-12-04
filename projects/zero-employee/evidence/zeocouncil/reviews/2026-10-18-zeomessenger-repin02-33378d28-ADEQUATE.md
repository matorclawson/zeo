sow: ZEOMESSENGER-SOW-26 (msg-zeomessenger-repin02-20261018). Council review of the re-pin diff to zeo-internal-production-02 (77.42.13.230, Hetzner 171086885, CAX11 hel1) at matorclawson/org-zeroemployeeorg@33378d2865dd39f024750555d489de402d98b182:projects/zeomessenger/sow/zeomessenger/hosting-repin-02-v0.1/repin.diff (114 lines). Council read every changed line itself. Verdict id zc-zm-repin02-3337-v1.
VERDICT: ADEQUATE.
- README-only changes in the four packets (backup v0.8, build0 v0.6, cd v0.8, cutover v0.7): EXPECT_HOST=zeo-internal-production-01 becomes -02 in the 7 paste-line arguments (bk1, bk2, cd1, cd2, move2, move3, moveR); titles and prose; one dated correction block in the build0 README.
- EVERY script sha256 in those lines is UNCHANGED (7f0233ee, 1af8a2b4, 1600b9cd, fa975492, bf21e0a5, 7a71545a, adb9bf7c), so ZERO script or hash changes, as claimed.
- The ARM64 target stays as cleared.
CONDITIONS:
(1) Each README becomes a NEW packet version with SHA256SUMS regenerated, and Council checks the new SUMS by diff.
(2) The EXPECT_HOST guard fails closed if the server's real hostname differs. Before any packet runs, confirm the -02 hostname reads 'zeo-internal-production-02': add 'hostname' beside 'uname -m' in the ROUTE0 re-run, or read it from the Hetzner server name.
(3) BUILD0 CONF (VPS_ADDR=77.42.13.230; the known_hosts line from ROUTE0 on -02, compared against the first-boot console fingerprint if captured, else under zc-route0-hk-ruling-v1), DNS, and the tailnet node/ACL are NOT in this diff; each comes to Council as its own delta.
(4) -02 does not answer port 22 or ping from the Mac mini yet (the Architect, 21:34Z): nothing runs until ROUTE0 passes on -02.
(5) The CX23 pins (2.31.38.53 and its fingerprint) are removed as dated lines (records, packets, known_hosts, DNS, firewall).
