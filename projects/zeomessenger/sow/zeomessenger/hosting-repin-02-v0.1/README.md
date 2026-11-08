# Re-pin of the cleared packets to zeo-internal-production-02 (v0.1, for the council)

**SOW:** ZEOMESSENGER-SOW-26 / ZEO-RT-SOW-707. **Why:** the operator replaced the mistaken x86 server `zeo-internal-production-01` (2.31.38.53) with an ARM server `zeo-internal-production-02` (Hetzner id 171086885, CAX11, Helsinki hel1, IPv4 77.42.13.230, IPv6 2a01:4f9:c015:649f::/64) (Architect msg-architect-arch-new-host-facts-20261018). The ARM64 packets stay as cleared.

`repin.diff` is a unified diff (`diff -ru a b`) against the CURRENT cleared READMEs (backup v0.8, cd v0.8, cutover v0.7, build0 v0.6). It changes:
- 7 operator paste lines, argument only: `EXPECT_HOST=zeo-internal-production-01` to `-02` (backup 657 and 818; cd 752 and 1117; cutover 325, 507, 718). The script hashes on those lines are untouched.
- Titles/prose: cd lines 1 and 60, cutover line 1, build0 line 7.
- build0 line 17 stays; a dated correction block is appended after it (the host replaced, the K1 route confirmed by the Architect, K1 observed on the old host, ROUTE0 to be rerun on -02).
It changes NO script and NO hash. `cl1-set-pin.sh` line 9 (a comment example) is left as it is, per the Architect. Fixtures in the tests keep the old strings as stub values.

Not in the diff: the BUILD0 CONF (VPS_ADDR=77.42.13.230, VPS_KNOWN_HOSTS from ROUTE0 on -02, EXPECT_HOST=zeo-internal-production-02), DNS for messenger.zeo.ac, the tailnet node and ACL (operator/zeoconnect), and dated correction lines in SOW-26 (lines 55, 91, 326, 332, 354, 478, 508), which I write after the council rules on this diff. The Storage Box site is Helsinki unless a reason against it is found (Architect).

Apply: `cd <the packets folder> && patch -p1 < repin.diff` on copies of the four READMEs; the result is a new packet version per file (cd v0.9, cutover v0.8, backup v0.9, build0 v0.7), each with its SHA256SUMS regenerated and no script file changed.
