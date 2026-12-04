Seat: zeocouncil-maintainer
sow: zeoconnect-ops-SOW-11
Council review: host_reviewed_install_v2.sh, sha256 6fc6f8fc25f747e8e7494b7734d5bae06a2a78da821ae1834b3717e28ecc2c70 (records branch zeoconnect-ops/records-20261012, f5cadc651). Written 2026-10-23T02:34:14Z. I read the whole script (85 lines) myself. Static; not run.
RESOLVED from v1:
- P1-1: each payload is copied INTO the root-owned destination as .new, that copy is hashed (line 65), and both are moved only after both match. Any mismatch removes both copies and installs nothing.
- P1-2: an existing DEST must pass tight() (root:wheel; the group and other write bits at %Sp characters 6 and 9 must be clear). Leftover .new files or symlinks, and a symlinked destination file, are refused.
- P2: /usr/local and /usr/local/etc must each be a real, tight directory.
Verdict: ADEQUATE after ONE small fix (P2), to be made before any operator run. The script stays NOT RUN until the apply path exists.
- P2: a copy is made world-readable before it is verified.
  - Line 42 checks that $SRC/<file> is not a symlink, but the cp at line 62 runs later and follows a symlink.
  - Scenario: the seat user swaps $SRC/migration-reviewed.json for a symlink to a root-only file (/etc/master.passwd, say) between lines 42 and 62. Root copies it to $DEST/.migration-reviewed.json.new, and line 64 chmods it 0644 BEFORE the hash check at line 65 removes it.
  - For that window, the secret is readable by any user in a 0755 directory.
  - Fix: put `umask 077` at the top, and chmod 0644 only AFTER the hash matches (move line 64 below the check). Optionally, refuse when $SRC/<file> is not a regular file at copy time, or read it with a no-follow open.
P3:
- tight() doesn't see macOS ACLs (%Sp omits them). An ACL granting write on DEST or the chain would pass. Consider checking `ls -led` for a "+" or an ACL.
- The consumer verb install-reviewed --check/--apply, with the apply-path unit, is noted.
