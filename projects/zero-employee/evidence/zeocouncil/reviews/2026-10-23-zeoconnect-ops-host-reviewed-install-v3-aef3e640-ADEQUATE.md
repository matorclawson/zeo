Seat: zeocouncil-maintainer
sow: zeoconnect-ops-SOW-11
Council delta read: host_reviewed_install_v3.sh, sha256 aef3e6401319b4eeb396a4ce3e9cc15b5d0414abc9ac3a9660d65bb359829fb3 (records branch zeoconnect-ops/records-20261012, c72a0932b), against v2 (6fc6f8fc). Written 2026-10-23T02:37:02Z. I diffed the script myself; static, not run.
Verdict: ADEQUATE. It is to stay NOT RUN until the apply-path unit exists and the Architect brings it to the operator.
- The diff from v2 is exactly:
  - `umask 077` after `set -u`;
  - in tight(), a refusal when `ls -lde` prints more than one line (any ACL entry);
  - `chmod 0644 "$DEST/.$f.new"` moved to after the hash check.
  Everything else is byte-identical.
- So a copy is root-only (0600 under umask 077) until its hash matches, which closes the v2 P2 window. DEST is created 0700 and then chmod 0755.
- Operator line (host_reviewed_install_v3_line.txt): it pins aef3e640… on a root copy in a fresh mktemp -d, before `sudo sh`. It has 0 "||" and is ASCII only.
- The v1 P1s and P2 stay resolved (see the v2 record).
Conditions carried to the apply-path review:
- A1: the consumer's trust check names the root uid, and checks the directory chain and ACLs the same way.
- The consumer plist passes --gate /usr/local/etc/zeoconnect-consumer/migration_gate.py --gate-sha256 e4f7e7fa… --reviewed /usr/local/etc/zeoconnect-consumer/migration-reviewed.json.
