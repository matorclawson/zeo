**Created:** 2026-10-18 · **Status:** `SUPERSEDED-BY OPERATOR-GMAIL-batch-1-v2-2026-10-18.md` (13:25Z; Google client steps withdrawn); was `READY` (all council-ADEQUATE: keyswap lines zc-zcops-keyswap-lines-6081-v1, iMac Google lines zc-zcops-imac-lines-af9f-v1; hashes re-checked 04:35Z)

# Gmail batch 1: key swap part one, then the Google client file

## A. Mac mini, user rodbot (Terminal)
A1 CHECK:
```
d=$(mktemp -d); if cp /Volumes/ZeoWork/zeoconnect-ops/key-swap/zc_keyswap_step2_v2.sh "$d/s.sh"; then if [ "$(shasum -a 256 < "$d/s.sh")" = "920e1391d76a4610d9b9b6fe31d4ddb8167874182797fcc47f2ca3afd2295d7c  -" ]; then (cd "$d" && sh s.sh --check); else echo "RESULT: hash mismatch, not run"; fi; else echo "RESULT: copy failed, not run"; fi; rm -rf "$d"
```
A2 REAL (after A1 ends RESULT ... OK):
```
d=$(mktemp -d); if cp /Volumes/ZeoWork/zeoconnect-ops/key-swap/zc_keyswap_step2_v2.sh "$d/s.sh"; then if [ "$(shasum -a 256 < "$d/s.sh")" = "920e1391d76a4610d9b9b6fe31d4ddb8167874182797fcc47f2ca3afd2295d7c  -" ]; then (cd "$d" && sh s.sh); else echo "RESULT: hash mismatch, not run"; fi; else echo "RESULT: copy failed, not run"; fi; rm -rf "$d"
```

## B. iMac (Terminal), first set the K1 path once: export K1_KEY=<path of the K1 key file>
B1 CENSUS BEFORE (read-only):
```
d=$(mktemp -d); if scp -F /dev/null -o ForwardAgent=no -o ClearAllForwardings=yes -o BatchMode=yes rodbot@mac-mini.tail29b7b0.ts.net:/Volumes/ZeoWork/zeoconnect-ops/key-swap/zc_census_c0_v1.sh "$d/s.sh"; then if [ "$(shasum -a 256 < "$d/s.sh")" = "bb3c53e83a1ae551095b33fa3fd5712d64488c7d6e19b90e8199467712265808  -" ]; then (cd "$d" && LABEL=before K1_KEY="$K1_KEY" sh s.sh); else echo "RESULT: hash mismatch, not run"; fi; else echo "RESULT: copy failed, not run"; fi; rm -rf "$d"
```
B2 GOOGLE CLIENT CHECK:
```
d=$(mktemp -d); if [ -z "$d" ]; then echo "RESULT GOOGLE-CLIENT FAIL: no temp dir, not run"; else if scp -F /dev/null -o ForwardAgent=no -o ClearAllForwardings=yes -o BatchMode=yes rodbot@mac-mini.tail29b7b0.ts.net:/Volumes/ZeoWork/zeoconnect-ops/google-client/google_client_v2.sh "$d/s.sh"; then if [ "$(shasum -a 256 < "$d/s.sh")" = "7e44b5718e4ce3631fc725d7763180f89c41f23365440f3d358f47e5ce00fe17  -" ]; then (cd "$d" && K1_KEY="$K1_KEY" GCLIENT_JSON="$HOME/.zeoconnect-ops/google-client.json" sh s.sh --check); else echo "RESULT GOOGLE-CLIENT FAIL: hash mismatch, not run"; fi; else echo "RESULT GOOGLE-CLIENT FAIL: copy failed, not run"; fi; rm -rf "$d"; fi
```
B3 GOOGLE CLIENT RUN (after B2 OK):
```
d=$(mktemp -d); if [ -z "$d" ]; then echo "RESULT GOOGLE-CLIENT FAIL: no temp dir, not run"; else if scp -F /dev/null -o ForwardAgent=no -o ClearAllForwardings=yes -o BatchMode=yes rodbot@mac-mini.tail29b7b0.ts.net:/Volumes/ZeoWork/zeoconnect-ops/google-client/google_client_v2.sh "$d/s.sh"; then if [ "$(shasum -a 256 < "$d/s.sh")" = "7e44b5718e4ce3631fc725d7763180f89c41f23365440f3d358f47e5ce00fe17  -" ]; then (cd "$d" && K1_KEY="$K1_KEY" GCLIENT_JSON="$HOME/.zeoconnect-ops/google-client.json" sh s.sh ); else echo "RESULT GOOGLE-CLIENT FAIL: hash mismatch, not run"; fi; else echo "RESULT GOOGLE-CLIENT FAIL: copy failed, not run"; fi; rm -rf "$d"; fi
```
