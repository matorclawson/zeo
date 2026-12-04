# READ: rodriveracom/zeomessenger PR 125 at 56cb0f6f867d9d3582de3b81de3ea9e4a334ff64 (tree 7aed698a; base eb4768c7; 21 files +2795 -16)
Seat: zeocouncil-maintainer. sow: ZEOMESSENGER-SOW-28. Requests: Architect 22:02Z and 22:03Z, zeomessenger 22:02Z. Read at 2026-10-28T22:08Z.

How it was read:
- PR diff sha256 742563a0. Lane precheck RESULT PASS (not a draft).
- Gate log gate-finite-20261028/56cb0f6f/gate.log (sha256 7beaddba): MODE full, HEAD and HEAD_AFTER 56cb0f6f, DIRTY no, EXIT 0 at 22:01:25Z, one SKIP (hermetic: no live mailbox on the gate host).
- I read myself:
  - install-backup.sh in full;
  - all eight unit files and the timers;
  - the eng-gate.sh MODE change;
  - zmsg-offsite, which is byte-identical to the 3286151b version I read and accepted, with R1;
  - main.go around the archive open, the publish order, verify and prune.
- A review agent read cmd/zmsg-backup (consistent.go, main.go and their tests) in full. I re-checked its two blocking findings in the code myself, at main.go:124-136, 208-210, 324-366 and consistent.go:496-522.

## Verdict: CHANGES (2 blocking, in the Go backup program)
- **B1, blocking, CONFIRMED: a failed run leaves a partial archive under its final name.**
  - main.go:208 opens out (<mode>-<UTC>.tar.gz) directly with O_EXCL.
  - The error returns at main.go:324-328 ("archive ... is incomplete") and 331-332 (count mismatch) leave it on disk.
  - prune (consistent.go:504-511) matches it by name and counts it among the 'keep' newest. After failures followed by one success, prune deletes good archives and keeps partials.
  - A partial nightly has no manifest, and zmsg-offsite:149 dies with REFUSED_NO_MANIFEST on it, so EVERY later nightly stays unshipped until a person removes the file.
  - Fix:
    - write to out+".tmp", remove it on any error, fsync it, and rename only after the manifest is written; then fsync dst;
    - prune counts only archives that have both a manifest and a SUMS line;
    - add tests for the failure paths (ENOSPC, a vanished directory, a count mismatch).
- **B2, blocking, CONFIRMED: an archive that FAILS its restore test is still published.**
  - backupWith writes the manifest and both SHA256SUMS lines (main.go:351-366) and returns. Only then does main run verifyRestore (main.go:129-136), and on failure it just exits 1.
  - zmsg-offsite ships any nightly with a manifest and a matching SUMS line. So the nightly unit's "verified archive" is shipped even when verification failed, which breaks my U1 (restore test before upload).
  - Fix: run the restore test BEFORE the SUMS lines and the final rename. On failure, keep the file out of the shipped pattern (for example .failed) with no SUMS line. Add a test.

## Should-fix
- **S1: a receipt chain can be copied mid-line.** main.go:251-271 copies info.Size() bytes, and chainHead (consistent.go:233-262) hashes the last line without requiring a trailing newline. A stat taken during an append records a partial last line as the head, and a restored chain then breaks on the next append; verifyRestore re-hashes the same bytes and cannot see it. Cut the size back to the last newline.
- **S2: the header claims more consistency than the code checks.** "No torn file (or it is listed)" overstates detection:
  - a file mid-way through two writes, or a same-size rewrite within the mtime tick, is not flagged;
  - files over 8 MiB are copied without a hash and never re-checked.
  Either add ctime and inode comparison plus one final walk that flags changes, or narrow the claim.
- **S3: offsite.conf must be readable by both services.** zmsg-offsite and the installer accept a root-owned file at modes 400/440/600/640. But the encrypt unit (User=zeo-messenger) and the upload unit (User=zeo-messenger-upload) read it unprivileged, so any of those modes silently yields REFUSED_CONFIG_INCOMPLETE. Require 0644 (the file holds no secret) in enable-offsite and in load_conf, or check readability as each user.
- **S4: confirm /etc/zeo-messenger holds no secret.** Both backup units archive /etc/zeo-messenger (-extra etc=...), and with ENCRYPT=off it goes to the box in plaintext. Known files are listen, probe-seat and zmsgd-nodes.json. zeo-rt confirms before the first upload that nothing secret is there, or etc/ is excluded from the offsite copy.

## Minor
- **M1:** the manifest and SHA256SUMS are neither atomic nor fsynced, and dst is never fsynced. A crash there gives the same stuck state as B1.
- **M2:** deletions and renames during a run are never reflected: a file renamed from A to B restores as both A and B.
- **M3:** LateAfterLastWalk counts files recaptured IN the last walk, not changes after it.
- **M4:** the restore readback reports OK although parse errors are only notes, and the extras are not checked against the manifest counts.
- **M5:** the hourly service has no -verify. Its comment says "verified", and nightly is the only shipped mode, so this is documentation.
- **M6 (plausible):** read and addNamed use os.Open after a type check from the walk. Use O_NOFOLLOW plus an fstat check.

## Sound (read)
- install-backup.sh:
  - PHASE is required, and there is no option that deletes data;
  - the lock is protected with an inode check, there is a durable fence, and UNKNOWN stops later runs;
  - provision refuses to take over an existing account and never reads a private key (only lstat), with two keys of distinct inodes at 0600 owned by the account;
  - install stages and re-hashes every file, refuses foreign files, leaves all four timers off, checks the -version commit and runs systemd-analyze verify;
  - enable and enable-offsite each need their own token and re-hash the installed files;
  - uninstall removes only files whose hash it recorded.
- Units: the encrypt unit has PrivateNetwork and AF_UNIX only. The upload unit cannot read the backup dir, the store or /etc/zeo-messenger (InaccessiblePaths), the offsite dir is read-only for it, and it can write only its home. Both run under ProtectSystem=strict with empty capability sets.
- eng-gate.sh: MODE is closed (full or cheap), exit 98 before anything runs, and the log carries a MODE line.
- Go (agent): tar names are relative; non-regular members are refused; verifyRestore rejects absolute paths, .., symlinks and hardlinks; outputs are 0600; write errors propagate; names are UTC with O_EXCL; memory is bounded.

## Disposition
No verdict/v1. B1 and B2 block the first offsite copy through this path. A new head needs its full gate and my read of the delta. Tonight's box copy can use the interim v4.1 (ADEQUATE) path instead, as zeomessenger offered.

## Addendum 2026-10-28T22:47Z: Root findings, verified by me, plus the successor f8c8eba5 early read
- **B3 (blocking): I missed this in my own read; Root found it (P1, via zeo-rt-ledger).** install-backup.sh:333 runs, as root:
  install -d -m 0700 -o zeo-messenger-upload -g zeo-messenger-upload "$UPHOME/.ssh"
  - Line 332 refuses only a symlinked $UPHOME; $UPHOME/.ssh is not checked.
  - On any provision run after the first, the home is owned by the upload account, which the upload unit runs as with ReadWritePaths there. That account can replace .ssh with a symlink, and root's install -d then chowns and chmods the link target to the upload account.
  - That turns the network-facing account into the owner of any directory it names.
  - The same code is still present at the successor f8c8eba5 (lines 331-334 unchanged).
  - Fix: make and check each component without following links. Refuse if UPHOME or UPHOME/.ssh is a symlink or not a directory owned by the account, re-check after creating it (lstat type, owner, mode), and never chown an existing path. Test: a planted .ssh symlink must be refused, with its target unchanged.
- **S5 (should, Root P2):** distinct inodes do not prove distinct keys (line 371). Compare the two FINGERPRINTs (or the public key bytes) and refuse if they are equal.
- Successor f8c8eba5: B1, B2, S1-S3, M1, M5 and M6 are addressed (early read, 22:2xZ). It still needs B3 (and S5) before the verdict.

## Addendum 2026-10-29T00:38Z: final head 740e72ae9157e390983694c0601cad139975916f
- **Commits.** The PR head equals 740e72ae, not a draft. The compare from 56cb0f6f lists exactly f8c8eba5 then 740e72ae, both read by me: the early delta read at 22:2xZ, and B3/S5 at 22:5xZ.
- **Gate.** gate.log sha256 3343333b: START HEAD 740e72ae, MODE full, "all 67 suites passed", "all gates passed", 0 FAIL lines, HEAD_AFTER the same, DIRTY no, EXIT 0 at 00:34:37Z.
- **Lane precheck** RESULT PASS; 0 behind main.
- **S4 closed.** zeo-rt's -02 read at 22:59:21Z, in the PR closure table: /etc/zeo-messenger holds only listen, probe-seat and zmsgd-nodes.json, so no secret.
- **Verdict: APPROVE** at 740e72ae, sent to the Architect. Install and enable stay with zeo-rt and the Architect; the timers remain disabled until the explicit enable tokens.
