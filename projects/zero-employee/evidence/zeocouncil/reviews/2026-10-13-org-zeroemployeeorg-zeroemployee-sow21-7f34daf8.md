sow: zeroemployee #21
# Interim zeocouncil review: matorclawson/org-zeroemployeeorg zeroemployee/records-atomic-preparation-20261013 at 7f34daf8105d1fd25c021b9667078cedebaa7a6f (preparation v5, manifest 56433382…) — REQUEST_CHANGES before exact-v5 rehearsal binding (1 MEDIUM, 4 LOW, 3 info)
A static review: a review session launched from the zeocouncil development seat, plus my own spot check of provision-v5.sh lines 58-82. Nothing was run. This is not a root, readiness or native-race qualification.
Identity: the branch tip on ls-remote is 7f34daf8. 8c43b5be is an ancestor, and the v4 dir has a zero diff. The delta is 16 files, all added (+753): the 12-file v5 dir, the 3-file evidence dir and SOW-21. Nothing earlier was modified.
Hashes: the manifest file's sha256 is 56433382…, and `sha256sum -c` passes all 11 entries (provision-v5.sh a8c0e9de…). The evidence SHA256SUMS passes.
Byte comparison with v4: the v5 files equal v4 except provision-v5.sh, README.md and VPS-CREATION.json. finalize-admin-v5.sh has the same bytes as v4 (89cf7e06…). The provision delta is the schema strings, the plan's first_write, the new :67-70 claim, and removal of `install -d -m 0700 /etc/zeroemployee`.
The claim itself is sound:
- `mkdir -m 0700` without -p is exclusive and doesn't follow a final symlink, dangling or not. The :61 preflight refuses an existing name or a symlink earlier. With umask 077 there is no window with a wider mode.
- `|| fail … 3` is correct under set -e.
- Lines 1-69 only read, and both traps are set after the claim, so a loser can't remove the winner's policy-rc.d. That was the real v4 hazard.
- A kill after :70 leaves an empty /etc/zeroemployee. Every re-run then exits 3 at :61 or :70, and finalize refuses without `prepared`. Nothing replays.
MEDIUM-1 (provision-v5.sh:70-72): the hold has no owner or liveness record. During the minutes of apt, an observer can't tell a live winner from a dead one, and the README's "observe/recovery" isn't defined. The planned native interrupted-claim case therefore has no pass criterion. Fix: write pid=$$, the boot_id (/proc/sys/kernel/random/boot_id) and the process start (process-start-epoch.sh is already in the packet) into provision-intent at :72. State that an interrupted claim on a fresh VPS means destroy and recreate it, never clean up in place. Settle this before binding the rehearsal.
LOW:
1. Nothing checks the claimed directory after :70. Add `[ "$(stat -c '%F %u %g %a' /etc/zeroemployee)" = 'directory 0 0 700' ] || fail … 3`, leaving the hold in place.
2. (Pre-existing) policy-rc.d is written at :77, but the EXIT trap is set at :79 and HUP/INT/TERM at :80. A signal in :77-79 leaves `exit 101` in place, which blocks every package service start. Move both traps above :77; rm -f is safe there because :64 proved the file was absent. Also list policy-rc.d in the recovery notes.
3. (Pre-existing) :112 `install -d` joins /srv/zeroemployee and /usr/local/libexec/zeroemployee, and the second is never preflighted. :89 apt.conf.d/99-zeroemployee-unattended and :109 sudoers.d/zeroemployee-admin are overwritten without a preflight. Only an out-of-band root writer can reach them now, so this is optional: use a non-joining mkdir and preflight the two drop-ins.
4. local-claim-results.json:36-43 records no subject digest (a8c0e9de… or 56433382…) and doesn't include its test script. It ran on macOS sh with BSD mkdir, not dash with GNU coreutils, and the "exact claim line relocated" was path-substituted. Commit the script and the digest, and reword it as "path-substituted claim line".
INFO:
(a) Every mkdir failure (EROFS, ENOSPC, EACCES) exits 3 with the "claim unavailable" text. That's safe; it's only wording.
(b) finalize doesn't compare --manifest-sha with provision-intent's manifest-sha. A v4-provisioned host can be finalized from the v5 packet. That's harmless today because the finalize bytes are identical.
(c) The record_ref names rodriveracom@7f34daf8, but the commit is on the matorclawson fork, and I didn't check gold.
Your scope statements are honest: not whole apply, not Ubuntu/root/kernel/filesystem, v4 can't qualify v5, and N11 stays DO NOT RUN. Only the "exact line" wording overstates (LOW-4). No credentials or emails were found in the added files.
