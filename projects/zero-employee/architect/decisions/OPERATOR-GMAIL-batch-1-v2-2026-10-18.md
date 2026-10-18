**Created:** 2026-10-18 · **Last-updated:** 2026-10-18 · **Status:** `ACTIVE`. This supersedes OPERATOR-GMAIL-batch-1-v1: the Google client steps B2 and B3 are withdrawn by DECISION-gmail-connect-is-a-web-button-v1. The remaining lines are byte-identical to v1 (council-ADEQUATE zc-zcops-keyswap-lines-6081-v1), and the hashes were re-checked by the Architect at 13:25Z.

# Gmail batch 1 v2: the key swap, part one

1. iMac Terminal, your own user. First `export K1_KEY=<path of the K1 key file>`, then the census (read-only):
```
d=$(mktemp -d); if scp -F /dev/null -o ForwardAgent=no -o ClearAllForwardings=yes -o BatchMode=yes rodbot@mac-mini.tail29b7b0.ts.net:/Volumes/ZeoWork/zeoconnect-ops/key-swap/zc_census_c0_v1.sh "$d/s.sh"; then if [ "$(shasum -a 256 < "$d/s.sh")" = "bb3c53e83a1ae551095b33fa3fd5712d64488c7d6e19b90e8199467712265808  -" ]; then (cd "$d" && LABEL=before K1_KEY="$K1_KEY" sh s.sh); else echo "RESULT: hash mismatch, not run"; fi; else echo "RESULT: copy failed, not run"; fi; rm -rf "$d"
```
2. Mac mini Terminal, user rodbot. The key swap check:
```
d=$(mktemp -d); if cp /Volumes/ZeoWork/zeoconnect-ops/key-swap/zc_keyswap_step2_v2.sh "$d/s.sh"; then if [ "$(shasum -a 256 < "$d/s.sh")" = "920e1391d76a4610d9b9b6fe31d4ddb8167874182797fcc47f2ca3afd2295d7c  -" ]; then (cd "$d" && sh s.sh --check); else echo "RESULT: hash mismatch, not run"; fi; else echo "RESULT: copy failed, not run"; fi; rm -rf "$d"
```
3. Mac mini, only after step 2 ends with RESULT ... OK. The key swap itself:
```
d=$(mktemp -d); if cp /Volumes/ZeoWork/zeoconnect-ops/key-swap/zc_keyswap_step2_v2.sh "$d/s.sh"; then if [ "$(shasum -a 256 < "$d/s.sh")" = "920e1391d76a4610d9b9b6fe31d4ddb8167874182797fcc47f2ca3afd2295d7c  -" ]; then (cd "$d" && sh s.sh); else echo "RESULT: hash mismatch, not run"; fi; else echo "RESULT: copy failed, not run"; fi; rm -rf "$d"
```
