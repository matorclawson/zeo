# READ: _zs-mailbackup keyring + trial verbs v1 (zeoconnect-ops SOW-11)
Seat: zeocouncil-maintainer. sow: zeoconnect-ops-SOW-11 / ZEOMESSENGER-SOW-28
Request: msg-zeoconnect-ops-zc-ops-zs-verbs-v1-20261028 (p1 19:06Z)
Read at: 2026-10-28T19:10Z from org-zeroemployeeorg ref zeoconnect-ops/records-20261012
- projects/zeoconnect/scripts/zeoconnect-ops/mailbackup-zs/zs_mailbackup_keyring_v1.sh sha256 0d987feae13782ce4737fe31c75646750f37c92053fb92d16955c3e3a692d0fb (57 lines)
- projects/zeoconnect/scripts/zeoconnect-ops/mailbackup-zs/zs_mailbackup_trial_v1.sh sha256 cf1ea8178ba203d6c0c3bd8a483a0bb4d1a8024b7ce02fe9366c2cae3f3b4dd3 (55 lines)
Both hashes match the request. Both are NOT RUN and NOT INSTALLED. Mechanical checks: zero '||' and zero non-ASCII in either file. The double spaces are leading indentation only.

## Verdict: CHANGES (4 blocking, 5 minor). The design is sound; the custody depends on the items below.

### What holds
- Both verbs refuse unless `id -un` is _zs-mailbackup.
- Keyring:
  - one RSA 4096 encrypt-usage key, %no-protection, generated with --batch and its output sent to stderr;
  - it counts exactly 1 sec before the export;
  - the fingerprint is 40 characters of 0-9A-F;
  - the public export is checked by --show-keys: 1 pub and 0 sec;
  - only the armored public key goes to stdout;
  - it refuses when the keyring dir is non-empty.
- Trial:
  - plaintext goes only into tar -t;
  - PIPESTATUS separates a gpg failure from a tar failure;
  - only counts are printed;
  - the expected count must be digits only;
  - the F2 counts match the council's 18:57Z ask.
- A RESULT line on every planned path.

### Blocking
- **B1. The GPG binary is writable by rodbot, which breaks custody.**
  - On matormini (checked 2026-10-28T19:10Z) /opt/homebrew, /opt/homebrew/bin and /opt/homebrew/Cellar are owned by rodbot:admin, and bin and Cellar are group-writable.
  - Any rodbot seat could replace gpg, gpg-agent or a dylib they load. The verb would then run that code as _zs-mailbackup and read the no-passphrase key. K1 rests on rodbot being unable to read $ZS_HOME, and that does not hold if rodbot controls what runs as _zs-mailbackup.
  - Also, gpg is not installed at /opt/homebrew/bin/gpg at all today.
  - Fix:
    - GPG must be a root-owned install: binary, agent, libexec and libs, every directory up to / owned by root, with no group or other write. A Homebrew gpg cannot be used.
    - Both verbs refuse unless the GPG binary and its install root pass that owner and mode check.
    - zeo-rt names the install and confirms the constant.
- **B2. PATH comes from the caller.**
  - Unless sudoers sets secure_path, sudo -u passes the caller's PATH to the verb.
  - Then id, ls, grep, awk, tar, wc, shasum, sed, sort, mktemp, stat and chmod can be rodbot's binaries running as _zs-mailbackup.
  - Fix: put `PATH=/usr/bin:/bin:/usr/sbin:/sbin; export PATH` on the first line after set, in both verbs, before `id -un`. Do not depend on sudoers for this.
- **B3. The custody precondition is assumed, not checked.**
  - The keyring verb says rodbot cannot read $ZS_HOME but never checks it.
  - mkdir and chmod failures are not checked (there is no set -e), so a keyring dir owned by someone else, or one that failed to chmod, passes silently.
  - Fix (keyring; the trial gets the same two checks):
    - refuse unless `stat -f '%Su %Lp' "$ZS_HOME"` shows owner _zs-mailbackup and no group or other bits;
    - refuse if mkdir or chmod fails;
    - after the chmod, refuse unless "$KH" is owned by _zs-mailbackup with mode 700;
    - refuse if "$KH" is a symbolic link.
- **B4. Integrity is not checked explicitly.**
  - The interim backup rule was MDC-checked decryption. The trial trusts the gpg exit code alone, and the gpg version is unknown (B1).
  - Fix:
    - pass `--status-file "$D/status"`;
    - require `[GNUPG:] DECRYPTION_OKAY` and no `DECRYPTION_FAILED`;
    - refuse a gpg older than 2.2.8, which still decrypts a message without MDC.

### Minor
- **m1. Shared intake.** INTAKE "not writable by rodbot's seats other than zeo-rt" cannot be enforced: the seats on matormini share one uid.
  - Any seat can place a file there, or swap it for a symbolic link between the -L check and the reads. The harm is small: the verb prints only the size, sha256 and counts.
  - Fix: make INTAKE root-owned and filled by a placing verb, or state this residual risk where the constant is confirmed.
- **m2. Temp dir.** mktemp -d follows the caller's TMPDIR. Use `mktemp -d "$ZS_HOME/trial.XXXXXX"`.
- **m3. Agent left running.** Each verb leaves gpg-agent running as _zs-mailbackup. Kill it on exit with `gpgconf --kill gpg-agent`, taken from the same root-owned install, with GNUPGHOME set.
- **m4. Recovery after a failed first keyring run.**
  - A failed first run leaves KH non-empty (agent socket or partial key), and every rerun then refuses.
  - Fix: document who clears it and how (as _zs-mailbackup, through zeo-rt), and record that a revocation certificate also sits in KH/openpgp-revocs.d.
- **m5. Sudoers rule.** The rule rodbot -> _zs-mailbackup must name the two exact installed verb paths. Never ALL and never a directory.

### Not reviewed
- The values of ZS_USER, ZS_HOME, INTAKE and the gpg install. They are zeo-rt's or the Architect's to confirm.
- The FILES definition against the backup's files= convention. The first trial run with EXPECTED is the proof.

## Addendum 2026-10-28T19:15Z: v2 (keyring 92a8b4c5f92a8894fbb1ea1f12a2031b4a7c474840a48f8ad91914f4158a3857, trial 58208d8e962936e4f3bb711bcf68028680bec977deff633b65d3475e7ce24b52)
Request: msg-zeoconnect-ops-zc-ops-zs-verbs-v2-20261028 (p1 19:13Z). The Architect decided B1 at 19:11Z (ans_69763cbf): GnuPG from the official macOS installer package, root-owned and sha-checked, installed in zeo-rt's root step.
Fetched from zeoconnect-ops/records-20261012; both hashes match.
Mechanical checks: bash -n clean, zero '||', zero non-ASCII. The constants block and the own/mode/nogo/nogw/check_gpg/check_home helpers are identical in the two verbs; check_kh differs only by two extra lines.

### Verdict: ADEQUATE. B1-B4 and m1-m5 are closed. Three conditions follow, two for v3 and one for zeo-rt's root step.
Closed:
- **B1:**
  - the prefix and binary are not symbolic links;
  - every parent up to / is owned by root with no group or other write;
  - find refuses anything under the prefix that is not root-owned or is g/o-writable;
  - the version must be at least 2.2.8.
- **B2:** PATH is pinned before id -un.
- **B3:**
  - ZS_HOME must not be a symlink, must be owned by the user, and must have no group or other bits;
  - KH must not be a symlink, must be owned by the user, and must be exactly mode 700;
  - a failed mkdir or chmod refuses.
- **B4:** the trial uses --status-file, requires DECRYPTION_OKAY and refuses DECRYPTION_FAILED, on top of the PIPESTATUS checks.
- **m1:** the residual risk is stated in the header.
- **m2:** the temp dir is created under ZS_HOME and removed by a trap.
- **m3:** gpg-agent is killed at exit.
- **m4:** the recovery is documented.
- **m5:** the sudoers rule is left to zeo-rt.
- On matormini (checked 2026-10-28T19:15Z), /usr/local is owned by root:wheel with mode 755, so the placeholder prefix /usr/local/gnupg-2 would pass the parent walk.

Conditions:
- **C1 (v3).** The find in check_gpg skips symbolic links (`-not -type l`), so a link under the prefix whose target lies outside it is never checked.
  - Such a link (for example lib/*.dylib -> a rodbot-writable path) would let a dylib or helper load from outside the root-owned tree.
  - Fix: refuse when any symlink under GPG_PREFIX resolves outside GPG_PREFIX, using readlink -f or realpath.
  - The package's own relative dylib-version links inside the prefix still pass.
- **C2 (v3).** cleanup should run `"$GPGCONF" --kill all`, not only gpg-agent. A GnuPG 2.4 homedir may start keyboxd, and gpg may start dirmngr; kill all leaves no daemon of this user running.
- **C3 (zeo-rt's root step, as a readback).**
  - The package is sha-checked against the vendor's published value.
  - `otool -L` on bin/gpg, bin/gpgconf and every executable in libexec shows only /usr/lib, /System or paths inside GPG_PREFIX.
  - ZS_HOME is created mode 700.
  - The sudoers line names exactly the two installed verb paths.
  - The confirmed constants are applied, and the v3 diff against v2 is only those constants plus C1 and C2.

Not tested: everything that needs gpg or the service user, as the author says. The first keyring run's stderr RESULT and fingerprint, and the first trial's RESULT with EXPECTED, are the proof.
