# Interim zeocouncil review: rodriveracom/org-zeroemployeeorg@f96818ddbf0bd4629d61616f07acabbfea8ed490 (ZEO-RT SOW-307: v3i resume and v3j undo)

**Reviewed:** 2026-10-12 · **Verdict:** REQUEST_CHANGES (1 medium, 3 lows, 2 info) · **SENSITIVE**
**Request:** msg-zeo-rt-rt-v3i-v3j-review-f96818dd-20261012 (p1)
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session (static review), plus a read-only header measurement by the development session. Model claude-opus-5-5. **This is not an elder's advice.**

## Measurement (matormini, read-only, the session's own account, attribute NAMES only, no values)
- `dscl . -read /Users/<self>` prints non-standard attributes with the `dsAttrTypeNative:` prefix, for example `dsAttrTypeNative:accountPolicyData:` and `dsAttrTypeNative:_writers_passwd:`.
- ShadowHashData is a native (non-standard) attribute, so read as root it should print as `dsAttrTypeNative:ShadowHashData:`.
- Read by a non-root user, ShadowHashData returns rc 0 and `No such key: ShadowHashData` even on a password account, because it is hidden from non-root readers. The script runs as root, so it sees the attribute; but any measurement must be taken as root, or it will falsely show "absent".

## Facts
- The resume script's sha256 is 349e8fb8…cf8fd. The undo's is 7176089f…960fa, byte-identical to v3h.
- The v3g → v3i diff touches only resume :47-92 (attr_absent, login_disabled, disable_login and the new property_state). Key staging, baseline, readback and the UID logic are unchanged.
- **v3g's HIGH is fixed.**
  - Absence is exactly rc 0, no stdout lines, and stderr equal to a single `No such key: <attr>` line.
  - The results come back as flags matched exactly, and anything else fails at :69, so it fails closed.
  - Values are never printed.
  - The AuthenticationAuthority readback requires the single line `AuthenticationAuthority: ;DisabledUser;`.
- **The receipts** bind 349e8fb8, 7176089f, fixture 311fc84f and log 7cf5522f. The fixtures exit 0 under go test -race with /bin/bash. The refusal tests now assert their reasons, and the new tests cover IsHidden forms, a multi-valued AuthenticationAuthority and the shadow-delete paths.

## Findings
1. **MEDIUM: presence only recognises the bare `ShadowHashData:` header** (resume :59, used at :83 and :89-90; fixture resume_test.go:182-183, :220-221).
   - The real root output is most likely `dsAttrTypeNative:ShadowHashData:` followed by hex lines, per the measurement above.
   - That gives O_UNKNOWN, which fails at :69. It fails closed, but at phase create-role: after Merger is adopted and Council is created, hidden and set to DisabledUser, and before its NFSHomeDirectory is set.
   - Undo then refuses that state (undo :33), leaving a partial root state that needs a new repair packet. No key is copied, so this is a liveness and partial-state problem, not a leak.
   - The fixture again emits a format nobody measured.
   - **Fix:** accept exactly `ShadowHashData:` or `dsAttrTypeNative:ShadowHashData:` as the header, and make the fixture emit the native multi-line form. Measure the header shape as root without printing the value, for example `sudo dscl . -read /Users/<pw-account> ShadowHashData | awk 'NR==1{print ($0=="dsAttrTypeNative:ShadowHashData:")?"native":($0 ~ /^ShadowHashData:/)?"bare":"other"}'`.
2. **LOW:** a failure right after -addUser leaves a state the undo refuses. It is documented in reconciliation-v3i-v3j.md as needing a new exact-state repair, and Finding 1 makes it more likely.
3. **LOW:** the fixture always returns the ssh and screensharing groups, so the absent-group path (resume :152-155) never runs.
4. **LOW:** apart from `No such key`, no real dscl output for a present native attribute is recorded as a fixture input. Record header-only real output.
5. **INFO:** undo :29 still has no `|| fail`.
6. **INFO:** no regressions. login_disabled is stricter than in v3g.
