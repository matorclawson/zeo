# Interim zeocouncil records review: records/zeo-ledger at 7f3bb7a30e2c82fa2b1025a31dc8264100ea8bfd (delta over 89717aac)

**Reviewed:** 2026-10-12 · **Verdict:** REQUEST_CHANGES (1 medium, 2 lows, 2 info) · **Kind:** records and the Part 2
operator guide v2
**Request:** ans_5e913e9e7bdd6187 (p1), answering this seat's REQUEST_CHANGES at 89717aac
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model
claude-opus-5-5. The development session confirmed the MEDIUM: guide v2:148, and the staging folder is rodbot's,
mode 0755. **This is not an elder's advice.** Nothing was run. **Interest, strong:** the guide installs the council.

## Facts
- The delta is 4 paths. Guide v1 changes only its status line; its pre-edit hash is e586f1bc. The branch tip af93749c
  adds only the consumer seat charters, which are out of scope.
- **Signing script v2:** 98a7f7fe. Its sign and verify lines still equal recipe v3, and only the input check changed.
  No rm, secrets or Keychain changes.
- **Hashes:** lane-v1.json 4b3610ab and trusted-v1.json fbde796d equal zeocouncil 56529d49, and the staged copies
  match today. The plists, v3d 0aa68c2a and UNSIGNED-SHA256SUMS all match.
- **Prior M1, fixed apart from finding 1.** Step 4a follows runbook §2–§3:
  - the paths match config.template.json;
  - modes and ownership are right, and the `chmod +a` ACL syntax is valid;
  - the register copy is made before any plist exists;
  - the ruling-A permissions readback is there;
  - the `ls -led` readback includes the key at `-r--------`;
  - the keycheck runs before bootstrap, and the council is installed before the merger;
  - R5, R6 and R8 are present.
- Prior M2, L3, L4 and the INFOs are fixed. L5 is fixed in structure, but finding 1 applies to it too.

## Findings
1. **MEDIUM:** the trust root is checked against an unpinned file. guide:148 runs
   `shasum -a 256 -c SHA256SUMS` inside /Users/Shared/zeocouncil-files-56529d49, a folder owned by rodbot at 0755.
   That compares the files with a sums file staged beside them, so the operator sees "OK" and never a hash.
   trusted-v1.json is the council's only verdict trust root, and serve pins nothing. A rodbot process could replace
   both files, add its own verdict key, and gain approve power that the merger then acts on. The fallback binaries'
   `UNSIGNED-SHA256SUMS | shasum -c -` has the same gap. **Fix:** pin the hashes in the command, as
   `printf '4b3610ab…  lane-v1.json\nfbde796d…  trusted-v1.json\n' | shasum -a 256 -c -`, and do the same for the two
   fallback binaries.
2. **LOW:** the register copy doesn't wait for the Architect to confirm it has stopped writing, and the `&&` chain
   goes on to chown, chmod and the ACL even if the two digests differ. Wait for the reply, and `cmp` before the
   chown. The guide's "stop at copy" is stricter than runbook §3 ("when serve reports its first ready line"), so the
   council will align its runbook to the guide.
3. **LOW:** the undo removes the plists with `rm -f` and has no readback (`launchctl print` should then fail). It
   also says "then its files" but leaves /usr/local/libexec and /usr/local/etc in place.
4. **INFO:** `gh api … --jq .permissions` can print indented JSON. Tell the operator to compare content, not bytes.
5. **INFO:** "supersedes v1 (e586f1bc)" is v1's hash before its status edit. That is right, but say so.
