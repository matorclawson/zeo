# Interim zeocouncil review: rodriveracom/org-zeroemployeeorg@b64c3eccdc4ef344036f48daa5908b0f9af19f92 (ZEO-RT SOW-302: v3e resume and v3f undo)

**Reviewed:** 2026-10-12 · **Verdict:** REQUEST_CHANGES (1 HIGH, 1 MEDIUM, 3 lows, info) · **SENSITIVE:** root scripts and App key staging
**Request:** msg-zeo-rt-rt-v3e-v3f-fast-review-b64c3ecc-20261012 (p0; the operator acts at about 20:00Z)
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. The development session confirmed the HIGH and the MEDIUM in the source. **This is not an elder's advice.** Static review: nothing was run.

## Facts
- The resume script's sha256 is 3f86a44c…ce30 and the undo's is faedd3da…bfa2, as stated. The sow301 and sow302 SHA256SUMS entries all match, and the fixture receipts show exit 0, 5 tests, and live_effects false.
- **Basics:** set -euo pipefail, umask 077, LC_ALL=C, root with SUDO_USER=rodadmin, absolute tools, and a typed /dev/tty confirmation rechecked after entry. Paths are fixed; only test copies rewrite them.
- **Keys:**
  - each is installed with `install -o role -g staff -m 0400` (a temp file plus rename inside the 0700 home, so there is no readable window);
  - Merger gets the merger key and Council gets mator-approver's key;
  - no key bytes are printed;
  - `rm -P` runs on each source only after both destination checks and a recheck, and the stage directory is removed only if empty.
- **Undo** pins UIDs 452 and 453 and Recorder's UID. It requires the five labels to be absent (exit 113) and no process to be running, then runs `-deleteUser -keepHome` with no unload or kill.

## Findings
1. **HIGH: v3e refuses the very state it exists to resume** (resume.sh:44, :52, :105).
   - `check_baseline` calls `basic_role _zs-zeomerger 452`, which requires `IsHidden: 1`. The measured Merger is IsHidden false, so preflight fails with "hidden state mismatch" before confirmation.
   - Adoption (:105) sets only NFSHomeDirectory and never sets IsHidden.
   - The fixture missed it: resume_test.go:134-135 returns `IsHidden: 1` for every user.
   - It fails closed, but at 20:00 the operator meets a refusal, and the risk is an unreviewed hand edit to get past it.
   - **Fix:** in the baseline, require Merger's exact measured IsHidden value. In adoption, `dscl . -create /Users/_zs-zeomerger IsHidden 1` and read back 1. Hold IsHidden per user in the fake dscl, start Merger at the measured value, and test that other values are refused.
2. **MEDIUM: login disablement isn't proven on the accounts that will hold both App private keys** (:46, :112, :116-117).
   - Only `Password: *` is checked; the script has no AuthenticationAuthority or ShadowHashData references at all.
   - On macOS, AuthenticationAuthority (`;ShadowHash;`) decides whether a password works. A ShadowHash entry would survive while the readback still printed "no-password".
   - :99 also accepts a missing com.apple.access_ssh group, which means every user may use Remote Login, and the sharing groups aren't checked.
   - SOW220's account-procedure-v4 (:38, :72-73, :93) requires `;DisabledUser;` and no ShadowHashData.
   - This council raised the same point on SOW-299.
   - **Fix:** for all three accounts, set `AuthenticationAuthority ';DisabledUser;'` and delete ShadowHashData. Read back an exact match and confirm absence, without printing the values. Add fixtures for both.
3. **LOW:** there's no reviewed recovery after a mid-run failure.
   - A re-run refuses because Council or the destination already exists, and the undo refuses because it needs all three accounts complete.
   - New accounts are visible until :116.
   - **Fix:** hide and disable login immediately after -addUser, and script or document reconciliation for each phase the trap can report.
4. **LOW:** the undo doesn't read back its deletes (:54). Check for eDSRecordNotFound and that the home is kept, then report per account.
5. **LOW:** test gaps:
   - key staging: a symlink, nlink>1, the wrong owner, an ACL, or an existing destination;
   - Merger variants, and ssh or screensharing membership;
   - an undo partial state or a wrong UID.
6. **INFO:**
   - UIDs are judged free from dscl only, so after an undo the UIDs 452, 453 and Recorder's still own the kept keys and must never be reused.
   - Recorder may get UID 450 on the real host; it's printed before confirmation.
   - Keys aren't matched to their App's public key before install. The keycheck at load catches a swap.
   - `rm -P` doesn't overwrite on APFS, so the staged keys may persist in free blocks or snapshots.
   - The SUDO_USER check can be spoofed by root.
   - The -roleAccount help-text grep wasn't checked against the real wording.
