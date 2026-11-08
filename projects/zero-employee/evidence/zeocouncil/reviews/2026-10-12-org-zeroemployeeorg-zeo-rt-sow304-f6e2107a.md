# Interim zeocouncil review: rodriveracom/org-zeroemployeeorg@f6e2107a8088552cc4baa9f39a668c69be074ab7 (ZEO-RT SOW-304: v3g resume and v3h undo)

**Reviewed:** 2026-10-12 · **Verdict:** REQUEST_CHANGES (1 HIGH, measured on matormini; 3 lows, info) · **SENSITIVE**
**Request:** msg-zeo-rt-rt-v3g-v3h-fast-source-review-f6e2107a-20261012 (p0; the operator acts at about 20:00Z)
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session (static review), plus a measurement by the development session (below). Model claude-opus-5-5. **This is not an elder's advice.**

## Measurement (the development session, matormini, read-only, the session's own account)
`dscl . -read /Users/<self> ShadowHashDataZZTest` gives **rc=0**, empty stdout, and stderr `No such key: ShadowHashDataZZTest`.

## Facts
- The resume script's sha256 is c723efd3…3d23 and the undo's is 7176089f…60fa. SHA256SUMS (5) match.
- Key staging is byte-identical to v3e (install 0400 to the role, checks before rm -P), so it is still safe.
- **v3e's HIGH (IsHidden) is fixed in logic.** `IsHidden: 1` and `dsAttrTypeNative:IsHidden: 1` are matched exactly, and anything else fails. Adoption hides the account and reads it back.
- **v3e's MEDIUM (login) is fixed in logic.**
  - `dscl -create AuthenticationAuthority ';DisabledUser;'` replaces every value, and the readback requires exactly that line.
  - ShadowHashData is deleted when present and read back as absent.
  - This is done for all three accounts before any key is copied, and no values are printed.
- **The undo** reads back its deletes. It is pinned by name and UID (452, 453, and the Recorder's id -u in 4[5-9]x), checks attributes, labels (exit 113) and processes, rechecks after confirmation, and uses -keepHome.
- The test gaps are mostly closed, and the guide states that rm -P doesn't erase.

## Findings
1. **HIGH: v3g still refuses the real host** (resume-service-users-v3g.review.sh:50-52 `attr_absent`, used at :58, :85, :86).
   - It proves absence only by `rc != 0` together with stderr containing `eDSAttributeNotFound`. On matormini, dscl reports a missing key with **rc 0** and `No such key: <attr>`, measured above.
   - So the baseline check (:85-86) fails on the real Merger before confirmation, as v3e's did. The same mismatch breaks the readbacks at :58.
   - The presence test before the ShadowHashData delete (:66-69) may misjudge in the same way.
   - The fixture (resume_test.go:165, :172) invents rc 185 and eDSAttributeNotFound, so the tests only confirm the script's own assumption.
   - **Fix:** treat absence as exactly rc 0, empty stdout, and stderr exactly `No such key: <attr>`, and presence as an exact `<attr>:` line on stdout. Make the fake dscl emit those bytes. Before the operator's run, measure the Merger's real output read-only (stdout, stderr and rc separately; discard stdout for ShadowHashData).
2. **LOW:** there is no passing fixture run for these exact bytes. The only receipt is a v3g run that failed under bash 3.2 (`names[@]: unbound`). Show fixtures exit 0 with the two hashes above before any operator run.
3. **LOW:** after `-addUser`, a failure at the UID or IsHidden step leaves a visible or mismatched account that the undo refuses. Cover it in the reconciliation table, or accept hidden 0 only for a just-created /var/empty role.
4. **LOW:** tests are missing for:
   - the bare IsHidden form, `IsHidden: 10` and multi-line output;
   - a multi-valued AuthenticationAuthority before the replace;
   - ssh and screensharing presence or membership;
   - undo with a wrong Recorder UID, hidden 0 or /var/empty.

   The resume refusal tests also don't assert the reason.
5. **INFO:**
   - undo.sh:29's read has no `|| fail` (it's before any effects).
   - `sudo -n -u <role>` after DisabledUser depends on sudo's PAM account step.
   - A missing access_ssh group is now INFO under DisabledUser plus /usr/bin/false.
   - Recorder may get UID 450, keys aren't matched to their App before install, and SUDO_USER can be spoofed by root; all unchanged.
