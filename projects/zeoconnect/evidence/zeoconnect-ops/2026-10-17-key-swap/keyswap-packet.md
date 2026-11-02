# Production ZEOconnect: replace the shared Mac mini admin key with the operator's K1 (P0)

sow: zeoconnect-ops SOW-10 (section 13). Created 2026-10-17 · Status: FINDING (scripts NOT RUN, council review requested). Architect order: ans_e4099d5ce76f2a56. No address, secret or private key in this file.

## Dependencies on the old key (named first, so nothing silently breaks)

The old key is `~/.ssh/id_ed25519_zeoconnect_hetzner` on the Mac mini (public fingerprint SHA256:XTJdtmACKcX19iidjYI93zepaK7j4ozY96lgX/+Iia8, comment zeoconnect-admin-matormini-20261008). After step 3 the server refuses it and after step 4 it is out of ~/.ssh. These break, failing closed with "Permission denied" or "no such key", until they use a replacement identity:
1. **My 17 filed operator scripts** (projects/zeoconnect/scripts/zeoconnect-ops/): allowlist-read/allowlist_read.sh; devices-only/devices_add_v1 to v3; golive-020a1/{gmail_ops_v2, gmail_ops_v3, golive_020a1_part_a_v3 to v6, golive_020a1_part_b_v3, record_scopes, stage_release}.sh; hubspot-scopes/{record_scopes_v2, scopes-v3}.sh; release-read/release_read_v1 to v3.sh. All hard-code that key path and the Mac mini's pinned known_hosts file. The ones that matter if reused (allowlist_read, devices_add_v3, release_read_v3, record_scopes_v2, scopes-v3, stage_release, gmail_ops_v3, part A v6 and part B v3) need a reviewed "v+1" that takes the identity from an environment variable and runs from the operator's iMac through the Mac mini as a jump host. I will not write those until the Architect rules on the replacement identity for ops reads (below).
2. **zeoconnect repo, scripts/hetzner_verify.py (line ~207)** tries `~/.ssh/id_ed25519_zeoconnect_hetzner` to run arbitrary root commands for its verification: breaks. This is the use the council flagged as the exposure.
3. **zeoconnect repo, deploy/consumer/ac.zeo.zeoconnect.web-consumer.plist** (`--identity` names the old key): the consumer's launchd job was never loaded, so nothing running breaks, but the consumer install must not be loaded with this key.
4. **The pinned host file `~/.ssh/known_hosts_zeoconnect`** stays (it is a public host key, not a secret) and is read by steps 2 to 4.
Nothing else in the zeoconnect repo names the key (grep of main, origin/main, upstream/main at d328a608 and later).
If hetzner_verify.py or a CD path needs read-only access afterwards, it gets its OWN new key with `restrict,command=,from=`, never root and never the old key (Architect). That is a separate, later, council-reviewed step.

## The four steps (each: where, what, checks, second run, one RESULT line)

| Step | Where | Script | sha256 |
|---|---|---|---|
| 2 | Mac mini, attended | zc_keyswap_step2_v1.sh | b9a2b5426551fc2d2ffa8f0687f07bef8624c63353c3aee723c71a58f518133e |
| 3 | operator's iMac, through the Mac mini | zc_keyswap_step3_v1.sh | 97f76ecc5eeb44e626a5e269bb942ed80a27a56f133c16a5b7731a1dce06748e |
| 4 | Mac mini | zc_keyswap_step4_v1.sh | ec690c716560c6a2c6e2febc77a23be6bd475586a2a8c0e204542ca517d1ee91 |

Step 2 adds K1 (SHA256:K8mxaQzdhgOzWZ5IJ6ylJSncu3mxOD6Dm5VvE5uEsr0) to root's authorized_keys using the old key one last time; removes nothing; `--check` verifies and does not log in. Step 3 signs in with K1 (proving it works), removes the old key by its key body, refuses unless K1 is present exactly once, and shows what is left; it needs `K1_KEY=<path of K1's private key on the iMac>`. Step 4 proves the server REFUSES the old key (a 'Permission denied' is required; any other failure stops and archives nothing) and only then moves the old key pair into a 0700 archive folder outside ~/.ssh. Host key pin for every step: SHA256:l8cvhzzBvshRuUIvvxgzVCeaUoEVZbywTDN01Xiqtmc (the single entry of the pinned file, also compared with the live server for step 2).

## The operator's lines (no leading !, one line each, a RESULT line on every path; type at the Claude Code prompt as a ! command or in Terminal)

Step 2, check only, then real (Mac mini):
`d=$(mktemp -d); if cp /Volumes/ZeoWork/zeoconnect-ops/key-swap/zc_keyswap_step2_v1.sh "$d/s.sh"; then if (cd "$d" && echo 'b9a2b5426551fc2d2ffa8f0687f07bef8624c63353c3aee723c71a58f518133e  s.sh' | shasum -a 256 -c -); then (cd "$d" && sh s.sh --check); else echo "RESULT: hash mismatch, not run"; fi; else echo "RESULT: copy failed, not run"; fi; rm -rf "$d"`
then the same line without `--check`.

Step 3 (iMac; K1_KEY set to K1's private key path):
`d=$(mktemp -d); if scp rodbot@mac-mini.tail29b7b0.ts.net:/Volumes/ZeoWork/zeoconnect-ops/key-swap/zc_keyswap_step3_v1.sh "$d/s.sh"; then if (cd "$d" && echo '97f76ecc5eeb44e626a5e269bb942ed80a27a56f133c16a5b7731a1dce06748e  s.sh' | shasum -a 256 -c -); then (cd "$d" && K1_KEY="$K1_KEY" sh s.sh --check); else echo "RESULT: hash mismatch, not run"; fi; else echo "RESULT: copy failed, not run"; fi; rm -rf "$d"`
then the same line without `--check`.

Step 4 (Mac mini):
`d=$(mktemp -d); if cp /Volumes/ZeoWork/zeoconnect-ops/key-swap/zc_keyswap_step4_v1.sh "$d/s.sh"; then if (cd "$d" && echo 'ec690c716560c6a2c6e2febc77a23be6bd475586a2a8c0e204542ca517d1ee91  s.sh' | shasum -a 256 -c -); then (cd "$d" && sh s.sh); else echo "RESULT: hash mismatch, not run"; fi; else echo "RESULT: copy failed, not run"; fi; rm -rf "$d"`

## Open items, honestly
- Not run, and not tested against the server. Syntax checked with sh -n only; the K1 fingerprint (K8mxaQ…) was derived and matches the Architect's value.
- profrod's Hetzner server: I cannot check whether it accepts the old key. No profrod server address or pinned host file exists in the records or in ~/.ssh that I can find; a login probe needs one. I need the file or alias name from the Architect; the probe would be a single BatchMode login attempt that runs nothing.
- The replacement identity for my ops scripts (see dependency 1) needs the Architect's ruling.
