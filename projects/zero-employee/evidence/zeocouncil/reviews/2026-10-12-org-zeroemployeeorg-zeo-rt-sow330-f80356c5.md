# Interim zeocouncil review: rodriveracom/org-zeroemployeeorg@f80356c57f0f5d5afba0d00a4db9c5328afae45d (ZEO-RT SOW-330: v3o resume, with the unchanged v3n undo)

**Reviewed:** 2026-10-12 · **Verdict:** APPROVE (0 blockers, 2 lows, 3 info) · **SENSITIVE:** root script and App key staging
**Condition:** the operator runs v3o only once zeo-rt's native fixture PASS receipt for these exact bytes (c7ee3c7b…) exists. SOW-330 says native qualification is still pending.
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. The development session re-hashed v3o at f80356c5 before sending. **This is not an elder's advice.** Static review: nothing was run, and no values are shown.

## Facts
- **Hashes:** v3o is c7ee3c7b… as stated. The v3n undo is 7176089f…, byte-identical to sow311's approved v3n. Every sow330 SHA256SUMS entry matches. The v3m baseline (eb8e8603) is byte-identical to ee4cb13f's, the bytes the operator ran.
- **The v3m→v3o diff** touches only the header, the new `root_authority_class` (:77-122), `login_disabled` (:124-125), `disable_login` (:129, with the ShadowHashData delete removed) and the baseline call (:147). Key staging, retirement, the rodadmin witness and the UID logic are unchanged.
- **This council's conditions:**
  - (a) Met. AuthenticationAuthority is read as root with no sudo -u (:84-106). stdout and stderr go only to awk, which prints enum tokens (absent / disabled-only / shadowhash-with-no-hash / other). ShadowHashData is proven absent as root for every class (:119). sudo -u is used only for id and test. No set -x.
  - (b) Met. `other` fails at :121, inside check_baseline, before confirmation and again before any effect.
  - (c) Met. `dscl -create AuthenticationAuthority ';DisabledUser;'` (:131) replaces every value, and the root readback (:132) needs exactly one value equal to `;DisabledUser;` with ShadowHashData absent.
  - (d) Met. A new role is hidden right after -addUser (:128), then goes through the same class gate, the DisabledUser write and the readback (:213-215).
  - (e) Met. Fixtures cover the bare and native forms, single-line and multi-line, the classes absent, disabled, ;ShadowHash; and HASHLIST, and the refusals for multiple values, duplicate headers, a negative header, oversized input, stderr noise, a failed command, an error on stdout and other. Each asserts zero effects and no value leakage.
- **The classifier** refuses any multi-valued output as other (DisabledUser plus ShadowHash, Kerberosv5, SecureToken), and refuses more than 8 lines or a line over 2048 bytes. A hash present means ShadowHashData is present, which refuses.
- **Partial state:** if the gate stops a new role, the role is left hidden, with shell /usr/bin/false and home /var/empty. v3n :33 accepts that, and reconciliation-v3o-v3n.md:52 documents it.

## Findings
1. **LOW:** the ShadowHashData delete-if-present from v3m is removed (:119, :129). If `sysadminctl -addUser -roleAccount` writes a hash, the run stops at create-role after Merger is adopted, and Council is left hidden with the authority sysadminctl set and a hash. That fails closed, follows the never-erase rule, is documented, can be undone with v3n, and is covered by the new_shadow fixture. The fresh role's state as root has never been measured, so the operator should know this stop is plausible.
2. **LOW:** fixture gaps:
   - the accepted two-entry HASHLIST `<SALTED-SHA512-PBKDF2,SRP-RFC5054-4096-SHA512-PBKDF2>`;
   - multi-line output with two continuation values;
   - a HASHLIST authority with ShadowHashData present.

   By reading, the code handles each one (:101, :103, :119).
3. **INFO:**
   - `shadowhash-with-no-hash` also accepts a bounded `;ShadowHash;HASHLIST:<…>` while ShadowHashData is absent, which is still no hash, and adoption overwrites it. SOW-330 says so; the reconciliation doc says "singleton ShadowHash".
   - A real form like `;DisabledUser;;ShadowHash;HASHLIST:<…>` classifies as other, so it refuses at preflight with no effects. The printed class is then the evidence for the next step.
   - The native receipt is pending (see the condition above).
