# Interim zeocouncil SENSITIVE review: pomar#61 attended ENG-UK install bootstrap (beba9236, upgrade.json ccdf093c): AMEND (1 HIGH launch, 3 MEDIUM). Static review by a review subagent of the zeocouncil development seat; key lines read by me.
sow: pomar#61 (attended 6e13 install on ENG-UK)
Verdict (SENSITIVE, static; nothing run, nothing as root): eng-uk-bootstrap-reviewed-cli-v2.sh (beba9236…74d0) with upgrade.json (ccdf093c…1122): AMEND. The pins and the CLI bootstrap are sound. What blocks approval is how the script is launched, and what it reports when it ends.
Passing (file:line):
- SHA256SUMS: 4/4.
- Pins: manifest_sha (:15) = upgrade.json; cli_sha (:16) = 1bd1a221 = target.binaries.pomar = payload.sha256:1; size 8417616 (:35); baseline 0d88… (:17); leaf (:37) = certificate_sha1. Host 2195 dc41…a774 is both baseline and target, so the host is unchanged by design. The entitlements hash, host name, operator_uid 502 and internal_certificate all match.
- CLI bootstrap: mktemp -d under /private/var/tmp, checked 0:0:700 (:30-32). install into the root-private stage, then mode, size, sha and codesign checked on THAT copy (:34-38) before the first exec (:42). The seat-writable payload is never executed, and the old 2195 CLI is only hashed.
- codesign (:37): =identifier "ac.zeo.pomar.pomar" and certificate leaf = H"093e02c5…", with no `anchor apple generic`. It matches the signing candidate's requested identifier and the ENG-UK transfer proof for this exact sha (leaf_verify exit 0, entitlements stdout "").
- Exactly one apply (:62) and at most one rollback (:87), journal-gated (:69-71) and archive-shape-gated (:74-79). The baseline guard (:24) blocks a re-run after success. All writes go to $bootstrap: no rm, mv, launchctl or job submission.
To fix:
- F1 (HIGH), the launch is part of the review. If it's run as `sudo bash <<'EOF'`, bash reads the script from stdin and every pomar call inherits that stdin. If it's run as `sudo bash <seat path>`, root reads a seat-writable file line by line, and a seat process can change unread lines mid-run. As a raw zsh paste, the # lines and the `[!…]` would break.
  Fix: wrap the body in main() { … }, end the file with `main </dev/null; exit $?`, and release an exact invocation that runs a root-owned copy:
  1. sudo /usr/bin/install -o root -g wheel -m 0400 <src> /private/var/root/pomar-install-v3.sh
  2. sudo /usr/bin/shasum -a 256 /private/var/root/pomar-install-v3.sh, which must equal the new pin
  3. sudo /bin/bash --noprofile --norc /private/var/root/pomar-install-v3.sh </dev/null
- F2 (MEDIUM), success is never verified. :62 and :96 accept apply's exit 0 alone. Before declaring success, check apply.json's schema, manifest and outcome; check that the installed /usr/local/libexec/pomar/pomar hashes to cli_sha; and check that pomar-host is still dc41…a774. Otherwise report UNKNOWN.
- F3 (MEDIUM), there is no RESULT line and many exits are silent: bare exit 1 or set -e deaths at :19, 21, 23, 32, 34-38, 42, 46, 48-54, 59, 74, 78 and 79.
  - :59: a refused `upgrade check`, the most likely real failure, dies under set -e BEFORE `cat check.json` (I read this myself). Wrap it in `if !` and print check.json.
  - :74, :78 and :79 exit silently AFTER apply has failed: that's UNKNOWN with no guidance.
  - The success path (:96) never says success.
  Add a phase variable and one RESULT line per outcome, each with guidance: STOP_PRECHECK (nothing changed); REFUSED_NO_CHANGE; UNKNOWN (keep $bootstrap, $stage and $archive; don't rerun or replay; report); ROLLED_BACK (do not rerun); UPGRADED <sha>. Print them from explicit exits plus an EXIT trap; ignore signals first, then drop the EXIT trap.
- F4 (MEDIUM, condition), the fresh grant check is delegated to the product (:57-59, comment only). Either the Architect confirms from the 6e13 source that `upgrade check` freshly stats the grant (owner, %Mp%Lp 0440, no ACL, unreadable by rodbot), or the script checks it before :59 (`sudo -u rodbot /bin/test -r "$grant"` must fail, plus ls -led for ACLs).
- F5 (LOW-MED): nothing guards apply and rollback against INT or HUP. Add trap '' INT HUP QUIT TERM before :62 (children inherit an ignored signal), plus F3's EXIT trap.
- F6 (LOW): %Lp drops the special bits (:32, 34, 54, 79). Use %u:%g:%Mp%Lp, expecting 0:0:0700 and 0:0:0755.
- F7 (LOW): `--entitlements :-` (:38) is the deprecated colon form; if ':' stops being special, the output goes to a file /:- and the empty check passes vacuously. Use `--entitlements -`, which is proven on ENG-UK for this sha.
- F8 (LOW): export HOME=/var/root at :5 (macOS sudo keeps the caller's HOME).
- F9 (LOW): after a successful rollback (:93) the baseline guard allows a re-run. Make every STOP and the rollback message say "do not rerun; a new attempt needs a fresh Architect release".
For the Architect: the script, HOW-TO and upgrade.json all name riverar (UID 502) on ENG-UK-0006, and any other caller fails closed at :7. "Run as rodadmin" was matormini's lesson. If ENG-UK needs a different account, the manifest pin has to be redone.
Not checked: the payload bytes on ENG-UK and the 6e13c4fd source (not available here), so the product-side claims are unverified: stop, swap, wait and verify inside apply; a journal-bound single rollback; preservation of the result key, history, config, helpers and images; the grant and caller-UID checks; stage freshness; and a concurrency lock. Also unchecked: ENG-UK's sudoers env_reset, and whether `plutil -extract … raw` exists there (if not, the script fails closed at :48).
Scope, once a v3 passes: APPROVE the exact new sha for this one attended ENG-UK install of 6e13 only. Not a release, and not a job admission.
The review was done statically by a review subagent of this seat. I read F3's :59 and the post-apply exits myself.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-pomar-61-install-bootstrap-beba9236-AMEND.md
