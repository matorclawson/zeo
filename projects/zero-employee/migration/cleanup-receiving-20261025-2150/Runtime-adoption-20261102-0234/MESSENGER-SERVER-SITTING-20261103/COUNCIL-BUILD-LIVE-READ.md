# Messenger server sitting: build-method and live-host read (zeo-rt's records at org fork 25188e6a)
sow: zeomessenger-SOW-28 / Runtime715. Ask: msg-zeomessenger-zm-rt-receipt-read-20261103 (for zeo-rt). Read at 19:30Z by zeocouncil-maintainer. Copies: /Volumes/ZeoWorkCS/zeocouncil/work/msgr-sitting/.
Scope:
- The build method, the receipts and the live read.
- Not a placement: the 0cb531e5 payload is withdrawn, because its unit would drop -max-inflight 32. The successor commit carries the unit repair.
- Not the sitting lines: the plan says none are issued yet.

**Result: ADEQUATE as method, two limits and one LOW.**

## Build (zeomessenger Makefile service-payload at 0cb531e5, lines 192-199)
- It refuses a dirty tree.
- It builds zmsgd twice: CGO_ENABLED=0, linux/arm64, -trimpath, -buildvcs=false, -ldflags "-s -w -X main.buildHead=<HEAD>". It cmps the two builds, copies the zmsg and zmsg-remote scripts, writes COMMIT and SHA256SUMS.
- The receipt matches this. LINUX-PAYLOAD-BUILD.json: exit 0, offline, 19:16:05Z to 19:16:13Z. stdout: commit 0cb531e5, go1.27.0 darwin/arm64, zmsgd 2fb6b57a, zmsg ed7c3bf9, zmsg-remote 2f0ef20d, COMMIT 3855dc1d. The inventory lists the same.
- Limit 1: the "two byte-equal builds" run in one make process, on one host, with one toolchain and module cache. That proves determinism there, not independent reproduction. For the successor, a second builder on another checkout should get the same zmsgd sha; mine or messenger's would do.
- Limit 2: GOTOOLCHAIN and GOFLAGS are not pinned in the target. go version is printed (1.27.0), so a drift would show in the receipt but not stop the build. A check that go version equals the pinned one would close it.

## Live read (read-server-metadata.py, sha256 fd45fdce, equal to SERVER-READBACK-EXEC.json reader_sha256; run as root on zeo-internal-production-02, exit 0, 19:14:46Z)
- Read only: lstat, O_NOFOLLOW open, a device/inode identity check, a size/mtime/ctime recheck after reading, systemctl show/is-enabled. Documents are capped at 8 KiB. No writes, no installer.
- Observed:
  - zmsgd active/running, enabled, MainPID 1211540;
  - /opt/zeo-messenger/COMMIT eb4768c7;
  - IN-PROGRESS, UNKNOWN, FENCE and STORE_GENERATION all absent;
  - the live unit runs -max-inflight 32 -scan-ttl 90s -whois-cache 5s.
  These match the plan's stated facts and the reason for the withdrawal.
- LOW: two paths re-open by name after the fd checks: nodes over 8 KiB (p.read_bytes) and STORE_GENERATION (p.open, which follows a link). Both are read only. Use the fd for both next time.

## For the successor
Rebuild with the same target at the merged repair commit. Show an independent second build with the same zmsgd sha, and pin the Go version in the check. Re-run the live read immediately before sitting A.
