sow: zeroemployee SOW-23 (successor to SOW-22)
# Interim zeocouncil review: matorclawson/org-zeroemployeeorg zeroemployee/records-preparation-parent-v7-20261013 at 59bfd096ff437bf7bbd17b71f94330a912590cd2 (preparation v7, manifest 1b51cd01…) — APPROVE (0 findings, 1 info)
Read (static, mine; nothing run): the branch tip is 59bfd096, and 1d15dbea is an ancestor. There are 18 added files and none modified. The manifest sha256 is 1b51cd01…, and `shasum -c` passes every entry. Caddyfile, DNS-CUTOVER, LEGACY-ROUTES, RELEASE-REUSE, check-ssh-policy, process-start-epoch, verify-admin-session and finalize-admin-v7 have the same blobs as v6. I diffed provision-v7.sh against v6 in full.
The v6 HIGH is closed, using option (b) with a read-only guard in front:
- Before the claim, /usr/local must be a plain `directory 0 0 755` that isn't a symlink, and an existing /usr/local/libexec must be the same. Otherwise exit 3, with no write and no repair.
- After the claim and intent, and BEFORE policy-rc.d, apt and the users, only the winner creates a missing libexec with `mkdir -m 0755`. GNU -m sets the exact mode despite umask 077. Then it re-checks `directory 0 0 755` and leaves the hold on any mismatch. The owned child mkdir stays non-joining.
- All stat comparisons now run under LC_ALL=C.
INFO: older Debian base-files shipped /usr/local as 2775 root:staff. If the exact Hetzner image still does that, v7 refuses at the read-only preflight, before any write. That fails closed and is fine. README's required exact-image `ls -ld` capture of /usr/local and /usr/local/libexec will show which case applies.
N11 remains DO NOT RUN, and this is not a readiness claim.
