# Interim zeocouncil SENSITIVE review: pomar#61 install v3 (script 4268c0d8, attended launch 63c57c5c): APPROVE, scoped. Static; nothing run, nothing as root.
sow: pomar#61 (attended 6e13 install on ENG-UK-0006)

**Verdict:** APPROVE these exact bytes for ONE attended install of 6e13 on ENG-UK-0006, run by riverar (UID 502) after the Architect's release:
- eng-uk-bootstrap-reviewed-cli-v3.sh 4268c0d8efd0e8621ca789cb6bcd1d9aacbf9aa66226f010762fa3fb84701be2
- attended-launch.txt 63c57c5c7c1214c21eb332cdb5316e3dcdc67c9b45fbb3365828db66aba36cb5
- upgrade.json ccdf093c…1122 (unchanged from v2)
- HOW-TO d1219b2d

Not a release and not a job admission. The Architect releases it.

**Bytes:** SHA256SUMS 6/6 OK on Mat. `bash -n` passes for the script and for the launch body. The launch has no `#` lines and no `!`. The heredoc is quoted, so a zsh paste is safe.

## F1-F9 from beba9236, each closed (file:line)
- **F1:** the launch (:9-15) makes a mktemp 0700 dir and checks 0:0:0700. It installs a root:wheel 0400 copy, checks 0:0:0400 and the sha 4268c0d8, then runs the copy with `</dev/null`. Both the launch and the script call `main </dev/null; exit $?`. The seat-writable file is only read by install(1).
- **F2:** success is verified (:147-154): journal schema, manifest, internal_certificate, phase=complete; installed pomar = cli_sha; pomar-host = dc41…a774. Anything else gives UNKNOWN.
- **F3:** the EXIT trap prints RESULT, phase and sha with guidance, then a RETAIN line (:7-22). A refused check prints check.json and its stderr (:97-99). rodbot-guard.log shows the trap firing on a non-root run.
- **F4:** a fresh grant check (:83-96): 0:0:0440, 160 B, sha 4521a351, `ls -led` gives exactly one line `-r--r-----`, rodbot is UID 503, and `test -r` as rodbot must fail.
- **F5:** `trap '' INT HUP QUIT TERM` before apply (:105). The children inherit it.
- **F6:** every stat uses %Mp%Lp.
- **F7:** `--entitlements -` (:59).
- **F8:** HOME=/var/root.
- **F9:** every outcome says "a new attempt needs a fresh Architect release".

## Frozen product source 6e13c4fd (public zeroemployeeorg/pomar), read statically
- **cmd/pomar/upgrade.go:** the four verbs and their flags match the script. `-archive` is refused on stage and apply and is required on rollback. The receipt goes to stdout even on error.
- **experience.go:** `help upgrade` exists (:63).
- **Stage** (native_darwin.go:1142):
  - requires euid 0 and an absolute, non-symlink bundle;
  - checks the manifest sha;
  - makes the stage with MkdirTemp("/private/var/tmp","pomar-upgrade-"), chmod 0700, then pins and signature-checks each file.
  - So the script's path, suffix and 0700 checks (:72-76) match.
- **Execute** (run_darwin.go): `check -archive` runs LoadRollback, then Check, then recoveryObservation. apply and rollback take identity and Lock first.
- **Apply** (transaction.go:59-108): journals intent before each step (fencing, stopping, installing, starting, verifying, opening, then complete). It returns the bound journal on error, so the script's journal gate (:113-117) reads real fields.
- **Archive:** MkdirTemp(/private/var/pomar-p-archive,"product-"), 0700, which matches :119-123.
- **Rollback:** refuses an unbound journal, then Check, Fence, Restore (positively idle or absent), Start, Verify, Open, then rolled-back.

## Notes (LOW, none blocking this run)
- **N1:** if apply fails only at the final journal save ("admission reopened but completion journal failed"), the returned phase is `complete` and the script goes on to the recovery check and rollback. The product's message says to inspect first. It stays safe, because Restore only acts on a positively idle manager, so the outcome is ROLLED_BACK or a STOP. A later version could stop as UNKNOWN when apply.json's phase is complete.
- **N2:** product progress goes to apply.stderr, and Ctrl-C is ignored. The terminal can stay silent for up to about 10 minutes (the 5-minute timeouts on apply plus recovery). Tell the attended admin: do not close the window, wait for the RESULT line.
- **N3:** an extended attribute on the grant would add `@` to the ls token and refuse at the check, with REFUSED_NO_CHANGE. That fails closed.
- **N4:** a refused stage dies before stage.json is printed. That fails closed, and stage.json stays in the RETAIN bootstrap dir.

## Not checked
- the payload bytes on ENG-UK;
- ENG-UK's sudoers and plutil raw support (fails closed);
- the product's Restore, Verify and Check internals beyond the call order above;
- anything run: no script, codesign, security or Keychain.
