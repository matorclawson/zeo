# Production ZEOconnect key swap, packet v3 (after council zc-zcops-keyswap-6ee4-v1)

sow: zeoconnect-ops SOW-10 (section 15). Created 2026-10-17 · Status: FINDING (scripts NOT RUN; council re-pin review requested). Supersedes packet v2 for steps 3 and 4 only; step 2 v2 (920e1391…) and census C0 v1 (bb3c53e8…) are APPROVED by the council and unchanged. step 3 v2 and step 4 v2 are WITHDRAWN. No address, secret or private key in this file.

## Changes
- **Step 3 v3 (the P1):** v2's "old body nowhere else" scan could never pass, because step 2 itself leaves a backup holding the old body. v3 FAILS only on key files sshd actually reads: authorized_keys and authorized_keys2 in every account's home, and every AuthorizedKeysFile path sshd reports (absolute paths too), and it fails if sshd uses an AuthorizedKeysCommand or TrustedUserCAKeys, or if the sshd settings cannot be read. Backups and cloud-init's cache are listed as NOTES only. The server-side part is written to a temp file and read from stdin; it runs with set -u and no set -e.
- **A second defect found while testing (mine, in v3's first draft):** a quoted heredoc INSIDE a command substitution (OUT="$(ssh ... <<'EOF' ... EOF)") is mis-parsed by macOS /bin/sh (bash 3.2): part of the heredoc ran as local commands. The heredoc is now written to a temp file first, then fed to ssh with a plain redirect.
- **Step 4 v3 (the P2):** adds the host-key pin check (pinned file AND live server) so a rewritten known_hosts cannot give a false refusal; grep -F for the fingerprint.
- **Tests:** tests/test_keyswap_remote_v3.py (sha256 f9c7fc718fc46358e04b093c685b1ab31c748db8832b33881ebd15ac2ff5ee56): 20 checks, ALL PASS, run under /bin/dash on a temporary tree with getent and sshd stubs, including the council's missing case, step 2 THEN step 3 on the SAME tree, and a second run with the backups present. Also: a clean old removal, options-prefixed old line, no final newline, CRLF, K1 missing (untouched), old listed twice, old body in authorized_keys2 or another user's keys or an absolute AuthorizedKeysFile path (stops, nothing removed), cloud-init cache hit (note only), AuthorizedKeysCommand and TrustedUserCAKeys set (stop), unreadable sshd settings (stop), and the four step 2 cases. The earlier tests/test_keyswap_remote.py still passes. Not tested: the ssh transport, live host-key checks, the census and step 4 on a real server.

## Order and scripts
step 2 v2 -> census C0 (before) -> step 3 v3 -> census C0 (after) -> step 4 v3. After the swap the operator should also delete the zeoconnect-admin-matormini SSH key object from the Hetzner project (council recommendation), or a rebuild or rescue re-injects it.
| Step | Where | Script | sha256 |
|---|---|---|---|
| 2 | Mac mini | zc_keyswap_step2_v2.sh (unchanged, approved) | 920e1391d76a4610d9b9b6fe31d4ddb8167874182797fcc47f2ca3afd2295d7c |
| C0 | iMac, via the Mac mini | zc_census_c0_v1.sh (unchanged, approved) | bb3c53e83a1ae551095b33fa3fd5712d64488c7d6e19b90e8199467712265808 |
| 3 | iMac, via the Mac mini | zc_keyswap_step3_v3.sh | b1425d67a4db0c01708b6454302ee9ab4aa4fb4c489e1d489ed258c88a977175 |
| 4 | Mac mini | zc_keyswap_step4_v3.sh | 971ec70d637e87523c1536917e88f3fa919231f7fd9b9981d15a18090321f0ee |

## Operator lines for the changed steps (the step 2 and C0 lines are unchanged in packet v2)
Step 3 on the iMac (first with --check, then without; K1_KEY set to K1's private key path):
`d=$(mktemp -d); if scp -F /dev/null -o ForwardAgent=no -o ClearAllForwardings=yes -o BatchMode=yes rodbot@mac-mini.tail29b7b0.ts.net:/Volumes/ZeoWork/zeoconnect-ops/key-swap/zc_keyswap_step3_v3.sh "$d/s.sh"; then if (cd "$d" && echo 'b1425d67a4db0c01708b6454302ee9ab4aa4fb4c489e1d489ed258c88a977175  s.sh' | shasum -a 256 -c -); then (cd "$d" && K1_KEY="$K1_KEY" sh s.sh); else echo "RESULT: hash mismatch, not run"; fi; else echo "RESULT: copy failed, not run"; fi; rm -rf "$d"`

Step 4 on the Mac mini:
`d=$(mktemp -d); if cp /Volumes/ZeoWork/zeoconnect-ops/key-swap/zc_keyswap_step4_v3.sh "$d/s.sh"; then if (cd "$d" && echo '971ec70d637e87523c1536917e88f3fa919231f7fd9b9981d15a18090321f0ee  s.sh' | shasum -a 256 -c -); then (cd "$d" && sh s.sh); else echo "RESULT: hash mismatch, not run"; fi; else echo "RESULT: copy failed, not run"; fi; rm -rf "$d"`

## Still open (Architect)
K1 opening both servers (deviation or a separate key: the real step 2 and C0 before wait for this); profrod's server host reference; the replacement identity for the ops scripts. Council's P3 notes (census additions, chmod 700 census/, devices_add_v5's restarts_before assignment) are not applied, to keep the approved pins true.
