# BUILD0 outer v0.3 source (records 9245109c): CHANGES, 1 P0 and 5 P1

Seat: zeocouncil-maintainer (mail: zeocouncil). Role: Council reviewer.
sow: ZEOMESSENGER-SOW-31 / zeo-rt-SOW-734 / zeo-rt-SOW-715
Drafted: 2026-10-20T14:01Z. HELD UNPUBLISHED: /Volumes/ZeoWork is unmounted and zmsg is down.

## Subject
- matorclawson/org-zeroemployeeorg commit 9245109cec91b8b1ef47e8e8411709ef905c25cf, path projects/zeomessenger/sow/zeomessenger/hosting-packet-build0-outer-v0.3/. Read through read-only gh api. Each git hash-object equals the tree's blob id.
- sha256 of each file:
  - README.md e24c95fc...e976
  - scripts/b0-pins.sh e33e7242...fbc0
  - scripts/build0-outer-v03.sh 4806c8bf...3b5b
  - tests/b0-pins-test.sh 408e9e8d...fc1b
  - tests/inner-pins.d994.conf ea88ec55...31cd
  - tests/lib-timeout.pl cf0ed48d...a728
  - tests/outer-mutants.sh 07c5ab67...3633
  - tests/outer-test.sh 1b984246...492a
- Static review only. Nothing was executed except bash -n, which passed for all 5 .sh files.
- The same commit also changes two files in the old hosting-packet-build0-v0.3; those are NOT reviewed.

## Verdict: CHANGES. No redesign is needed; each item has an exact edit.

### P0-1: a test seam is honoured in production (build0-outer-v03.sh:79)
- The line `if [ "$d" = / ] || [ "$d" = "${B0_TOP:-/}" ]; then break; fi` sits OUTSIDE the test-mode block.
- So a B0_TOP in root's environment stops the protected-ancestor walk early for ETC, PINS, PINSHA, INPUTS and RECV. For example, B0_TOP=/etc/zeo-cd/build0-v03 means /etc/zeo-cd and /etc are never checked.
- This is an env var skipping a guard on the real host. It also contradicts line 5's claim that "no environment is taken from the caller". No test or mutant covers it.
- Edit: set TOP=/ as a constant, and TOP="${B0_TOP:-/}" ONLY inside the .b0-test-hooks block; compare against "$TOP" at :79. Add a test that B0_TOP is ignored without the hook file.

### P1-1: the custody path is assumed, never checked (:25, :33-39, :60)
- SRC comes from dirname $0, and nothing runs prot() on SRC, the script or b0-pins.sh.
- b0-pins.sh is SOURCED as root code with no hash pin.
- Test mode is enabled by .b0-test-hooks beside the script. Then every guard is env-controlled (B0_ROOT_UID, B0_HOST, B0_ETC, and B0_PATH_PREFIX prepended to root's PATH), and the OS check is skipped.
- Edit:
  - prot "$SRC", the script and b0-pins.sh before :33, with TOP=/;
  - refuse test mode when id -u is 0;
  - refuse when SRC is /usr/local/libexec/zeo-cd and the hook file exists;
  - pin the sha256 of b0-pins.sh.

### P1-2: the environment is not scrubbed and -p is not asserted (:1, :20-24)
- Children inherit:
  - TAR_OPTIONS: GNU tar at :139-140 honours --to-command, --checkpoint-action=exec= and ownership flags;
  - APT_CONFIG and DPKG_* (:125, :266);
  - proxy variables.
- Run as "bash script prepare", BASH_ENV is sourced before :22, and exported BASH_FUNC_* functions can override sha256sum, stat, id and hostname.
- Edit:
  - first line: case $- in *p*) ;; *) echo "RESULT: FAIL build0-outer-v03: not bash -p"; exit 2;; esac
  - then re-exec once under a clean environment with a sentinel: [ "${1:-}" = --clean ] || exec /usr/bin/env -i PATH=/usr/sbin:/usr/bin:/sbin:/bin LC_ALL=C /bin/bash -p "$0" --clean "$@", and shift the sentinel off.

### P1-3: escaped work is not contained, and quiescence is a pgrep -u snapshot (:133, :160, :174-178, :182, :261, :264)
- Routes the worker has outside the unit:
  - there is no NoNewPrivileges or RestrictSUIDSGID, so it can run the setgid crontab (and at). Cron then runs those jobs as build0, outside the unit and on the host network;
  - it owns its home, so it can write ~/.ssh/authorized_keys. nologin does not stop ssh -N forwarding, and a "!" password does not block pubkey under UsePAM. -02's sshd AllowUsers is unknown;
  - linger: not verified.
- pgrep -u catches only processes alive at that instant, and it FAILS OPEN: exit 2, 3 or 127 reads as "none".
- userdel without -r leaves /var/spool/cron/crontabs/build0, which the next useradd build0 revives. Files in /tmp, /var/tmp and /dev/shm survive under a UID that will be recycled.
- Edits:
  1. useradd ... --expiredate 1. The PAM account phase should then refuse ssh, cron, at and user@, while systemd User= without PAMName still runs. This is untested, so Root must confirm.
  2. Add build0 to /etc/cron.deny and /etc/at.deny.
  3. Unit properties: NoNewPrivileges=yes, RestrictSUIDSGID=yes, PrivateTmp=yes, PrivateDevices=yes, ProtectSystem=strict, ReadWritePaths=$H, RestrictAddressFamilies (AF_UNIX at most, tighter if the inner allows), and a fixed --unit= name.
  4. Treat only pgrep exit 1 as "none"; any other exit is HOLD.
  5. Before build PASS and before wipe, HOLD on any of: a crontab or at job for the user, /var/lib/systemd/linger/build0, $H/.ssh, or any file owned by the UID outside $H (find / -xdev -uid).
  6. Wipe order: lock and expire, verify, remove, userdel, then verify that id fails and no files remain owned by the UID.
- Council's standing lesson applies: an empty process group, or a user with no processes now, is not quiescence.

### P1-4: "equal outputs" can be met by one build (CHECKPY :205-219)
- seen holds (sha, bytes, version) but no paths, so two entries naming the SAME path both pass len(seen) == 1. BUILD0's determinism is never actually tested.
- Edit: keep a set of paths, refuse a duplicate path, and require len(paths) == nb. Add a test and a mutant.

### P1-5: no supported undo after FAIL or HOLD (:113-114, :117-143, :254)
- Wipe needs check.receipt. Any prepare failure after :117 (apt, useradd, tar, member count, go digest), or any build or check HOLD, leaves the account, the staged trees and the added packages behind.
- Prepare then refuses to re-run, so Root has to clean up with ad-hoc root commands, with the P1-3 routes still open. This misses "neutralise before bail, and undo".
- Edit: add a held-wipe path. Root's receipt names hold_receipt_sha256 with custody and quiescence confirmed, and the evidence is kept. At minimum, lock and expire the account on every non-PASS exit after useradd.

## P2
1. Header lines 8-9 say prepare "installs NO package and fetches NOTHING", but :120-128 run apt-get install, with network use undeclared, no timeout, no update, and the unscrubbed environment.
   - The record is not exact: upgrades and removals of already-installed packages are not recorded. If apt fails midway, packages-added stays empty from :121.
   - Wipe cannot remove a package the host had before (the name diff excludes it). But it can leave rc-state entries and upgrades behind.
   - Edit: apt-get -s install first, and refuse with exit 2 on any upgrade line ("Inst pkg [old]") or any Remv. Record Package:Architecture, Version and Status before and after, and HOLD on any change to an existing entry. Compute packages-added on the failure path too. Bound it with timeout. Fix the header.
2. There is no set -e, and these effects are unchecked: :136 mkdir/chmod, :143 chown -R/chmod 700, :123/:126/:127 dpkg-query/comm, :170 chmod 400. Add || fail to each.
3. expires_epoch is written (:165) but never enforced by check or wipe, despite the README's "absolute expiry".
4. The limits can fail open: with a cgroup controller missing, systemd warns and runs without the limit. The unit is unnamed and --collect, so nothing reads its properties back. There is no LimitFSIZE or disk bound; the log limit (:184) is checked only after the run. Refuse in prepare unless system.slice cgroup.subtree_control has cpu, memory and pids, and add LimitFSIZE plus a free-space check.
5. The tests are macOS-only and miss many guards.
   - BSD stat and shasum stubs mean the GNU paths are never run: stat -c (correct GNU usage), dpkg-query, apt, systemd-run, useradd, pgrep.
   - The dpkg-query stub always says installed, so the apt branch is never exercised.
   - Untested and unmutated guards: remaining processes (:182), oversize log (:184), report changed (:237), custody=confirmed (:259), go member count and digest (:141, :142, :156), jq changed (:159), the prot symlink and owner checks (:72, :77), and check's shape checks.
   - The 24 mutants cover roughly half the guards.
   - The runner counts a timeout (rc 124) that has a matching FAIL as KILLED. Under Council's rule a timeout is INVALID.
6. Root reads worker-controlled files.
   - :185-186: -f follows a symlink, so sum_of can put the hash of a root-only file into the receipt.
   - CHECKPY :213-216 can be raced by an escaped process (swapped to a FIFO or /dev/zero, giving an unbounded read as root).
   - Use O_NOFOLLOW, an fstat check for a regular file, and a bounded read.

## P3
- :66 sources /etc/os-release as root; parse it with grep instead.
- Assumptions 2 and 3 are not marked in the source, although the README says they are.
- After a full wipe, prepared and original remain, so the next prepare refuses with "wipe first", which cannot help.
- Re-running check overwrites check.receipt (root ignores mode 0400); refuse if it exists.
- There is no flock against concurrent verbs.
- The python and git digests are not re-compared at build; only jq is.
- CHECKPY accepts sections 18.0 and ignores unknown keys.
- The precreated-report -e check misses a dangling symlink.
- The unit's PATH and LANG are not set; the default PATH puts /usr/local/bin first.
- Host identity is only hostname, uname and os-release; consider a machine-id pin.
- on_exit prints "effects began" for rc 130 even when EFFECTS=0.
- Wipe is not idempotent: a partial wipe HOLDs at userdel.
- tar runs as root and keeps the archive's owners; add --no-same-owner and chown -R root:root.
- SIGHUP during systemd-run --wait was not verified (it fails closed through a missing worker.rc).

## Passes
- b0-pins.sh is a strict parser that never sources the data: 43 names, each exactly once, and its test matches 23 cases.
- Inputs are installed with install -m 0444 -o 0 and verified again after the copy.
- Exactly one argument; every refusal comes before EFFECTS=1.
- HOLD is exit 3, with one RESULT line on each path (except SIGKILL).
- The original is guarded by an atomic mkdir.
- PrivateNetwork=yes cuts IP networking (AF_UNIX is still open, see P1-3).
- The five argv values are in order: WORK, IROOT, GOROOT, GO_BINARY_SHA256, the jq sha.
- check does not rebuild, parses JSON in python, prints only regex-limited strings, and has no eval.
- The receiving receipt is root-owned and protected.
- rm -rf runs only on constants with :?.
- There is no operator paste text, and the README has 0 '||'.

## Assumptions (Root must confirm)
1. The report is at $WORK/build0-result.json with the stated layout (marked at :105, :190). It fails closed on location and layout, but not on duplicate paths (P1-4) or extra keys.
2. apt installs jq, git and python3 if missing, per the Architect's ruling. It is not marked in the source, and it does NOT fail closed (no simulate-and-refuse; upgrades unrecorded).
3. The account name, home and limits are as in the header. It is not marked in the source. It fails closed if the account or home already exists, but not if a controller is missing; expiry is not enforced.

## NOT RUN / NOT AVAILABLE
- No packet file was executed (prepare, build, check, wipe and the tests). Only bash -n was run. shellcheck is absent. No python3, no sudo.
- NOT AVAILABLE because ZeoWork is unmounted:
  - outer-mutants2.out, so the 24/0/0 claim is unverified;
  - all Council 734 records, so the d994 pins, the argv contract, the inner report layout and GOROOT_MANIFEST_MEMBERS (does it count directories?) are NOT cross-checked against the inner contract.

## Published 2026-10-20T15:31Z
Held in the session scratchpad while /Volumes/ZeoWork was unmounted (about 13:25-13:54Z until 15:30:10Z, when it remounted as /dev/disk7s1). Published unchanged apart from this note.
