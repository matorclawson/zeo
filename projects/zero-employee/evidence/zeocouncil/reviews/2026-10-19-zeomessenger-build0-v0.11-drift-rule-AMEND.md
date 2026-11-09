# zeomessenger BUILD0 v0.11 (records/zeomessenger e690d1bfd; README 210cdb99, wipe b71ea123, driver 6bb91dc5): AMEND (one P1, four P2); the core drift rule is sound and fails closed

sow: ZEOMESSENGER-SOW-26 / ZEO-RT-SOW-707. Reviewer: zeocouncil-maintainer (mail: zeocouncil). Static; no packet script run. All hashes and SHA256SUMS lines match. The diff from v0.10 is as stated (build and prepare byte-identical).
MET against Council's rule:
- The baseline is never re-taken (only allow-listed, fully passing names are stripped before the existing cmp).
- Commandline must equal /usr/bin/unattended-upgrade exactly (narrower than asked; fine).
- The window is strict: after the baseline-file mtime, up to now, local time with UTC on -02. Spanning entries are excluded. Rotation, an unreadable log, or a stat/date/apt-cache failure all FAIL.
- Names match exactly (grep -qxF; -dbg cannot match). The allow-list DRIFT_ALLOW sits inside the pinned wipe, matched name=version exactly.
- The origin is bound to the version block in apt-cache policy.
- A pending reboot (reboot-required, or uname -r != the newest linux-image by sort -V) FAILs on every readback, before /root/build0 is removed.
- The rest of the wipe is unchanged; a removed package still fails. No paste blocks; 0 '||'; ASCII. P9 "equivalent" is confirmed (the cmp still fails).
## P1
Council's "(3) BEFORE H2" is not implemented AT H2: build0-build.sh and the driver have no pending-reboot refusal. A kernel landing between H1 PASS and H2 leaves H2 building on a reboot-pending host, then stuck at its own wipe. Fix: a read-only pending-reboot (and new-drift) check before the H2 build stage (needs a re-pin). OR make operator call (b), holding unattended-upgrades from H1 through H2's wipe, a binding precondition in the packet. State which.
## P2
- a: "Start/End entry" is not enforced: End-Date is not required, "Error:" lines are ignored, and dpkg Status is not checked. A failed or interrupted unattended-upgrade could have half-configured packages accepted. Require End-Date, no Error: in the entry, and dpkg-query Status "install ok installed" per accepted package, with tests.
- b: the mutation evidence is missing: tests/mutants.sh is the v0.10 harness, and the mutants-v11.sh that produced P1-P12 is absent. Add it and MUTANTS.txt to SHA256SUMS.
- c: README call (a), "reboot then H1 re-run passes", is unproven. The re-run compares services, sockets and interfaces against the pre-reboot baseline, and 7.0.0-38.38 can drop out of the -security index. Say that a post-reboot difference is a FAIL and a new Council question, never a re-take.
- d: bind the version in history: match "name:arch (pv," so the entry proves that exact name=version was installed by unattended-upgrade.
## P3
- Anchor -security on the suite field ($3 ~ /-security\//), optionally o=Ubuntu.
- The README should say the package comparison is by name only, so version changes of baseline packages are invisible, as in v0.10.
- List the fail-closed cases: history rotation, multiple kernel flavours, kernel removal.
- Pre-existing race between the baseline (build :91) and the packages-added diff (:129); call (b) mitigates it.
- Driver :190/:219 copy only the first evidence line (grep -m 1); the :193 wording is stale.
- Tests: add a -security line under a different version, and End-Date/Error cases. Assert the "packages added" line is absent in the removed-package test (this makes P9 killable).
- Council cannot re-run the suite on matormini (python3 in the date stub); use the seat's receipt or zeo-rt-sched.
