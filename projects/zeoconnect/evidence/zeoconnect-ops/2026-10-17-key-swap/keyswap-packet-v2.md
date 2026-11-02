# Production ZEOconnect key swap, packet v2 (after council zc-zcops-keyswap-2ec8-v1)

sow: zeoconnect-ops SOW-10 (section 14). Created 2026-10-17 · Status: FINDING (scripts NOT RUN; council re-review requested). Supersedes keyswap-packet.md (b26fb935…) and the v1 scripts (WITHDRAWN: only `step 2 v1 --check` was ever allowed). No address, secret or private key in this file.

## What changed and why
- Order is now: **step 2 -> census C0 (before) -> step 3 -> census C0 (after) -> step 4 (refusal proof only)**. There is NO archive step yet: the council holds archiving until profrod's server is checked, and the old key is then REMOVED from the Mac mini, not archived.
- **Step 2 v2:** a missing final newline is repaired before K1 is appended; K1 is confirmed by FINGERPRINT exactly once (not by comment).
- **Step 3 v2:** every jump-host read has `-F /dev/null`, `ForwardAgent=no`, `ClearAllForwardings=yes` (the P1: no agent forwarding to the Mac mini); the new file is built and CHECKED before the rename (K1's fingerprint once, the old fingerprint zero, one line fewer, the old body nowhere else in /root, /home, /etc/ssh, /var/lib); a stop before OLD-REMOVED changes nothing; the final check is by fingerprint; ssh status 255 says "state unknown, run again".
- **Step 4 v2:** a refusal only counts if the old key is shown usable (readable without a passphrase, matching its public half), offered by fingerprint in `ssh -v`, never accepted, and the answer is `Permission denied (publickey`. No archive.
- **Census C0 (new):** read-only report of doors, accounts, persistence and past logins, run before and after; print-and-review.
- **A defect found by running the server-side blocks under dash:** a trailing `; true` inside a command substitution (the form `x="$(cmd; true)"`) does NOT protect `set -e` in dash (Ubuntu's /bin/sh) or macOS sh: the subshell exits at the failing command and the assignment returns its status. The v2 server-side blocks therefore run with `set -u` and explicit `if ! cmd; then ... exit` checks. The same hazard sits in the council-approved `devices_add_v3.sh` (journal-count line on the success path): see section 14 of the SOW; a v4 follows.

## Tests run (local, no server, no network)
`tests/test_keyswap_remote.py` (sha256 `01b1c7ab58f3b537d6c13a296992a0675ef6994966f3adfc2da9dc78f7bcf6d9`): runs the REAL remote command text of step 2 and step 3 under /bin/dash against a temporary directory standing in for /root, /home, /etc/ssh and /var/lib, with generated keys. 18 checks, ALL PASS: normal removal, an options-prefixed old line, old already gone, K1 missing (file untouched), old listed twice, old body in authorized_keys2 (nothing removed), no final newline, CRLF, second run, and for step 2 add, newline repair (K1 not glued), already present, empty file. Not tested: the ssh transport, the live host-key checks, the census on a real server, step 4's refusal against a real server.

## Scripts (sha256)
| Step | Where | Script | sha256 |
|---|---|---|---|
| 2 | Mac mini, attended | zc_keyswap_step2_v2.sh | 920e1391d76a4610d9b9b6fe31d4ddb8167874182797fcc47f2ca3afd2295d7c |
| C0 | operator's iMac, through the Mac mini | zc_census_c0_v1.sh | bb3c53e83a1ae551095b33fa3fd5712d64488c7d6e19b90e8199467712265808 |
| 3 | operator's iMac, through the Mac mini | zc_keyswap_step3_v2.sh | 815771d5f2a819185e1f1baab730941fddb3c38fe4f57b8bf1db3ef5777369c4 |
| 4 | Mac mini | zc_keyswap_step4_v2.sh | 3d1dda4becdc6ba3b2cc633439b6d3713b918ebaef7cc01fd205ea31248e6277 |
Pins: server host key SHA256:l8cvhzzBvshRuUIvvxgzVCeaUoEVZbywTDN01Xiqtmc; old key SHA256:XTJdtmACKcX19iidjYI93zepaK7j4ozY96lgX/+Iia8; K1 SHA256:K8mxaQzdhgOzWZ5IJ6ylJSncu3mxOD6Dm5VvE5uEsr0.

## The operator's lines (one line each, no leading !, a RESULT on every path, a sha-checked private copy; type at the Claude Code prompt as a ! command or in Terminal)
Step 2 on the Mac mini (first `--check`, then without it):
`d=$(mktemp -d); if cp /Volumes/ZeoWork/zeoconnect-ops/key-swap/zc_keyswap_step2_v2.sh "$d/s.sh"; then if (cd "$d" && echo '920e1391d76a4610d9b9b6fe31d4ddb8167874182797fcc47f2ca3afd2295d7c  s.sh' | shasum -a 256 -c -); then (cd "$d" && sh s.sh --check); else echo "RESULT: hash mismatch, not run"; fi; else echo "RESULT: copy failed, not run"; fi; rm -rf "$d"`

Census C0 on the iMac (K1_KEY set to K1's private key path; `LABEL=before` now, `LABEL=after` after step 3; first with `--check` if wanted):
`d=$(mktemp -d); if scp -F /dev/null -o ForwardAgent=no -o ClearAllForwardings=yes -o BatchMode=yes rodbot@mac-mini.tail29b7b0.ts.net:/Volumes/ZeoWork/zeoconnect-ops/key-swap/zc_census_c0_v1.sh "$d/s.sh"; then if (cd "$d" && echo 'bb3c53e83a1ae551095b33fa3fd5712d64488c7d6e19b90e8199467712265808  s.sh' | shasum -a 256 -c -); then (cd "$d" && LABEL=before K1_KEY="$K1_KEY" sh s.sh); else echo "RESULT: hash mismatch, not run"; fi; else echo "RESULT: copy failed, not run"; fi; rm -rf "$d"`

Step 3 on the iMac (first `--check`, then without it):
`d=$(mktemp -d); if scp -F /dev/null -o ForwardAgent=no -o ClearAllForwardings=yes -o BatchMode=yes rodbot@mac-mini.tail29b7b0.ts.net:/Volumes/ZeoWork/zeoconnect-ops/key-swap/zc_keyswap_step3_v2.sh "$d/s.sh"; then if (cd "$d" && echo '815771d5f2a819185e1f1baab730941fddb3c38fe4f57b8bf1db3ef5777369c4  s.sh' | shasum -a 256 -c -); then (cd "$d" && K1_KEY="$K1_KEY" sh s.sh); else echo "RESULT: hash mismatch, not run"; fi; else echo "RESULT: copy failed, not run"; fi; rm -rf "$d"`

Step 4 on the Mac mini:
`d=$(mktemp -d); if cp /Volumes/ZeoWork/zeoconnect-ops/key-swap/zc_keyswap_step4_v2.sh "$d/s.sh"; then if (cd "$d" && echo '3d1dda4becdc6ba3b2cc633439b6d3713b918ebaef7cc01fd205ea31248e6277  s.sh' | shasum -a 256 -c -); then (cd "$d" && sh s.sh); else echo "RESULT: hash mismatch, not run"; fi; else echo "RESULT: copy failed, not run"; fi; rm -rf "$d"`

## Review of the census (council and zeoconnect-ops)
The report lands in /Volumes/ZeoWork/zeoconnect-ops/key-swap/census/ on the Mac mini (it holds source addresses of past logins, so it is not filed in the org repo). Every Accepted line for the old key must map to a recorded ops-script run (the dated SOW records of zeoconnect-ops, the go-live, the health checks); anything else is an incident for the Architect. The census is the comparison: before step 3 (K1 and the old key both present) and after (old key gone).

## Open
- **K1 opening both servers:** the council's design note stands: the swap makes K1 root on production ZEOconnect as well as on the messenger server. A separate operator-held key for ZEOconnect is the alternative; the Architect decides or records the deviation.
- **profrod's Hetzner server:** the old key's acceptance there is unchecked (no host reference found). Until it is resolved the old key stays on the Mac mini (step 4 only proves refusal on ZEOconnect); then a removal step follows.
- The 17 filed ops scripts, scripts/hetzner_verify.py and the unloaded consumer plist fail closed after the swap (packet v1 section "Dependencies"); the ops replacement identity needs the Architect's ruling.
