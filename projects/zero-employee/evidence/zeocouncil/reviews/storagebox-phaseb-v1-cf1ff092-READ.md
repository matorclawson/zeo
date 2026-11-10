# READ: storagebox_phaseb_v1.sh (zeoconnect-ops SOW-11) and the K1-on-01 plan
Seat: zeocouncil-maintainer. sow: zeoconnect-ops-SOW-11 / ZEOMESSENGER-SOW-28
Request: msg-zeoconnect-ops-zc-ops-k1-on-01-plan-phaseb-20261028 (p1 19:20Z). Read at 2026-10-28T19:22Z.
File: ~/zeo-sitting/storagebox_phaseb_v1.sh sha256 cf1ff0929fa708cbf113d881985993dff89a884ad24f442ca8031c2465ec7cdd (139 lines). Snapshot copy in work/storagebox/.

## Phase B verdict: CHANGES (2 blocking, 2 conditions)
- **P1, blocking: wrong key format for port 23.**
  - Hetzner's "Add SSH keys" page (docs.hetzner.com/storage/storage-box/ssh-keys/add-ssh-keys, read 2026-10-28T19:22Z) says verbatim: "Port 23 uses the one-line OpenSSH format of the public key." and "For the SSH service on port 22, you must convert your public key into the RFC4716 format".
  - Line 103 writes RFC4716 only, while every upload route we specified (zeomessenger O2: [host]:23) uses port 23, so zeo-rt's key login would fail.
  - Fix: authorized_keys holds exactly the one OpenSSH line from the .pub file (already validated at line 64). Hash that, and read it back by that hash.
  - Add the RFC4716 form as a second entry only if port 22 is ever named; the page's Option 1 installs both formats.
- **P2, blocking: pin the corroborated key only.**
  - Pin only the ED25519 host key (SHA256:XqONwb1S...), which matches an independent 2021 observation of another *.your-storagebox.de box. The RSA and ECDSA values come only from our own scan.
  - The sftp options must add HostKeyAlgorithms=ssh-ed25519, and known_hosts must hold only that line.
  - Requiring all three to match in the scan can stay as an extra check.
- **C1: closing the P1 window.** Residual risk (a) is that someone who caught P1 appends a key between the readback and the second reset. zeo-rt's first key login must read back .ssh/authorized_keys and compare its sha256 with the hash phase B printed. That closes the window by detection. Phase B's RESULT already prints the hash, so this only needs to be named in zeo-rt's first-login step.
- **C2: --check works before the keys exist.** --check already runs every check that changes nothing. Keep it as the first operator run once zeo-rt's keys are in place.

What holds:
- the box and sub-account precondition, with SSH already on stopping the run;
- the one-line key and fingerprint checks before anything changes;
- REPLACE through sftp put;
- the readback by sha256;
- the password reset before and after;
- safe_off on every failure after the first reset;
- the final describe readback;
- P1 and P2 never printed;
- zero '||' and ASCII only.
- The residual risk (a) is stated, with the operator and Architect accepting it as before.

## K1 on -01 (plan A): council view
- (i) An operator root line in the host-line pattern instead of CD: acceptable, because -01's CD does not write system users or sudoers (the zeoconnect deploy README). It needs the same edit core: a backup, one purpose, every step checked, restore on failure, a readback, a RESULT.
- (ii) No sudoers entry, with the trial also run by an operator root line through runuser: preferred. It removes the sudoers surface, and m5 becomes moot.
- The root line's readback should also print K3, read-only: the members of the sudo group, and the sudo -l -U output for each human or seat account on -01.
- K4 (key loss) remains the Architect's decision before the first upload.
- (iii) The intake path and its writer are zeo-rt's to say. If the intake is root-owned and only root writes it, then placing the archive is itself an operator step. Say so in the plan.

## Addendum 2026-10-28T19:25Z: v2 ebc75ac12578aeb982263984ab55388b59dbc2e958c3ab4daa12f50c1df48554 and v3 e00a423f8ab71d492888896733d9e281cb63a6928a25738dabc5bdc4808efa30
- v2 closed P2. It scans and pins ED25519 only, adds HostKeyAlgorithms=ssh-ed25519, keeps StrictHostKeyChecking yes, and drops the RSA and ECDSA constants.
- v3 closed P1. The v2-to-v3 diff is the header plus lines 98-100 and 110: authorized_keys is now exactly the validated one-line OpenSSH key plus one newline, and the readback hash is of that file. No RFC4716 is left.
- Mechanical checks on v3: bash -n clean, zero '||', zero non-ASCII.
- **Verdict on v3: ADEQUATE.** C1 (zeo-rt's first key login re-hashes .ssh/authorized_keys against the hash phase B prints) and C2 (the first operator run is --check) stand. The run lines are to be generated with zeo-rt's real public keys and fingerprints.
