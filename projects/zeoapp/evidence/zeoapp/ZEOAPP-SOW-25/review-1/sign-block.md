**Review 1: your block to sign it.** Run it on the Mac that holds your Developer ID. Replace the two lines marked `YOUR` with your installed release tool's folder and your signing config (identity, team, notary profile, installer layout); I don't know either path.

```bash
YOUR_TOOL="/path/to/your/installed/zeoapp-release-tool"
YOUR_CONFIG="/path/to/your/signing-config.json"
R=~/zeo-review-1 && mkdir -p "$R/out" && \
rsync -a zeobuild@100.125.183.112:zeoapp/review-builds/zeoapp-prepared.J4C7N5/ "$R/prepared/" && \
scp -q zeobuild@100.125.183.112:zeoapp/review-builds/review-1-release-notes.md "$R/release-notes.md" && \
test "$(shasum -a 256 "$R/prepared/release-input.json" | cut -d' ' -f1)" = 32fe86f6dc8700f82a2fc6820747d2698c49e2bd7441381e146dc91ce0d5169a && \
test "$(shasum -a 256 "$R/release-notes.md" | cut -d' ' -f1)" = 38c14988c257b6551331e4c5687ad7b19c8e32f10d9db3eeff0a6b6b4e47eed2 && \
printf '{"schema_version":1,"action":"sign_and_notarize_app","release_input_sha256":"32fe86f6dc8700f82a2fc6820747d2698c49e2bd7441381e146dc91ce0d5169a","qualification_receipt_verified":true}\n' > "$R/signing-authorization.json" && \
ZEO_RELEASE_TRUSTED_ROOT="$YOUR_TOOL" bash "$YOUR_TOOL/sign-package.sh" "$R/prepared" "$YOUR_CONFIG" "$R/signing-authorization.json" "$R/out"
```

What it does:
- It checks the release input's sha256 and the notes' before it writes anything. A mismatch stops it.
- `"qualification_receipt_verified":true` is your attestation: you accept the stream's native gate as this pre-release's qualification.
- `sign-package.sh` checks, before signing, that the receipt, the manifest and the app's actual tree agree (`scripts/release/common.sh:70` and `:76–77`).
- It prints the signed folder. Send me that path, and I'll prepare the publication authorization and the draft.
