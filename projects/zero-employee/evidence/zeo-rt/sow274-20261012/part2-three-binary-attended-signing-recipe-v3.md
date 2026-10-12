# Part 2: one attended internal signing operation, three executables, v3

Prepared 2026-10-12 for Architect ans_9c9e1d2e4b13a0b4, v1 was delivered within that hour; this additive v3 follows the owner successor at12:20Z. No signing, key access, installation or service mutation has run. The operator uses the existing **ZEO Runtime Code Signing** certificate, SHA1 `093E02C58091461DDDC1320EC7F163B9854590B9`, visible in current public metadata and independently identified by Pomar's deployed signatures. No new certificate is needed. The separate Apple Developer ID identity is not used in this internal signing step.

## Three exact input rows

| Executable | Source | Input and digest | Stable identifier |
|---|---|---|---|
| Merger | 82b964a2aa59e72311cd893e8605382b1ffddff0, owner bootstrap tuple and source review | /Users/Shared/zeomerger-bootstrap-82b964a2/zeomerger; SHA256 2f24eced89979ab9368a389cd68c313e8066dd44fc35bf663290136330ecc46d, independently matched | ac.zeo.zeomerger.zeomerger, proposed for this operator/owner manifest |
| Council | 56529d49531dbaa28f8f280d6af2c1f4e6b8a252, delegate-reviewed PR7 | /Volumes/ZeoWork/zeo-evidence/zeocouncil/releases/56529d49/zeocouncil; SHA256 847e078b9856a36b9fd5e0f304939ae964d35ffe02653717c18dcb158567d9ad, independently matched | ac.zeo.zeocouncil.zeocouncil, proposed for this operator/owner manifest |
| Pomar Go manager only | 6e13c4fd6eaa85639de09bd0e2d0236fc1d40e25, reviewed/merged123 | /Volumes/ZeoWork/tmp/profrod-recovery-20261003/pomar-progress-6e13c4fd-signing-20261012-v1/pomar-progress-merge-unsigned; SHA256 f1b9d7d8483cd53c928567dd21522cab28af0bd8c782ba0b136d6c87b6f5b83c, size8448530, independently matched | ac.zeo.pomar.pomar, owner accepted |

Pomar host is excluded. Its existing signed host SHA256 dc4197addc5f068bf7fbf5d5146dc29d3484b2870b26db9be571297a4a5ba774/source2195, identifier ac.zeo.pomar.pomar-host and Virtualization entitlement remain unchanged. No shim, image, caller, class, key or host configuration changes are part of signing the manager.

The exact reviewed producer records authorize input/source binding; a signing command does not review source. Confirm the two proposed new product identifiers in the owner/operator manifests before the operation. All three inputs in this recipe have empty entitlements; Pomar explicitly confirmed its manager's empty set and Merger public display returned none. Council public display on the supplied847e artifact also returned no entitlement data. If it needs entitlements, stop and obtain its reviewed entitlement file/digest and revised command rather than stripping or inventing capabilities.

## Preparation and one codesign line per executable

Use the operator's attended identity-custody session on Mac-mini. Supply only paths, public hashes and accepted product identifiers. Do not export any key or put passwords/private bytes in command arguments. All three original input hashes are independently verified now. The two proposed new product identifiers still belong in the accepted Part2 owner manifests. The example fresh output directory below must not exist; do not reuse an earlier run or re-sign live installed programs.

```bash
set -euo pipefail
umask 077
MERGER_INPUT=/Users/Shared/zeomerger-bootstrap-82b964a2/zeomerger
MERGER_SHA=2f24eced89979ab9368a389cd68c313e8066dd44fc35bf663290136330ecc46d
POMAR_INPUT=/Volumes/ZeoWork/tmp/profrod-recovery-20261003/pomar-progress-6e13c4fd-signing-20261012-v1/pomar-progress-merge-unsigned
POMAR_SHA=f1b9d7d8483cd53c928567dd21522cab28af0bd8c782ba0b136d6c87b6f5b83c
COUNCIL_INPUT=/Volumes/ZeoWork/zeo-evidence/zeocouncil/releases/56529d49/zeocouncil
COUNCIL_SHA=847e078b9856a36b9fd5e0f304939ae964d35ffe02653717c18dcb158567d9ad
SIGNING_OUTPUT_DIR=/Users/Shared/zeo-part2-signed-20261012-v3
[[ "$COUNCIL_INPUT" = /* ]] && [[ "$SIGNING_OUTPUT_DIR" = /* ]]
[[ "$COUNCIL_SHA" =~ ^[0-9a-f]{64}$ ]]
for input in "$MERGER_INPUT" "$COUNCIL_INPUT" "$POMAR_INPUT"; do
  [ -f "$input" ] && [ ! -L "$input" ]
done
checksum() { /usr/bin/shasum -a 256 "$1" | /usr/bin/awk '{print $1}'; }
[ "$(checksum "$MERGER_INPUT")" = "$MERGER_SHA" ]
[ "$(checksum "$COUNCIL_INPUT")" = "$COUNCIL_SHA" ]
[ "$(checksum "$POMAR_INPUT")" = "$POMAR_SHA" ]
/bin/mkdir -m 0700 "$SIGNING_OUTPUT_DIR"
MERGER_SIGNED="$SIGNING_OUTPUT_DIR/zeomerger"
COUNCIL_SIGNED="$SIGNING_OUTPUT_DIR/zeocouncil"
POMAR_SIGNED="$SIGNING_OUTPUT_DIR/pomar"
/bin/cp -p "$MERGER_INPUT" "$MERGER_SIGNED"
/bin/cp -p "$COUNCIL_INPUT" "$COUNCIL_SIGNED"
/bin/cp -p "$POMAR_INPUT" "$POMAR_SIGNED"
[ "$(checksum "$MERGER_SIGNED")" = "$MERGER_SHA" ]
[ "$(checksum "$COUNCIL_SIGNED")" = "$COUNCIL_SHA" ]
[ "$(checksum "$POMAR_SIGNED")" = "$POMAR_SHA" ]

/usr/bin/codesign --force --sign 093E02C58091461DDDC1320EC7F163B9854590B9 --identifier ac.zeo.zeomerger.zeomerger --requirements '=designated => identifier "ac.zeo.zeomerger.zeomerger" and certificate leaf = H"093E02C58091461DDDC1320EC7F163B9854590B9"' "$MERGER_SIGNED"
/usr/bin/codesign --force --sign 093E02C58091461DDDC1320EC7F163B9854590B9 --identifier ac.zeo.zeocouncil.zeocouncil --requirements '=designated => identifier "ac.zeo.zeocouncil.zeocouncil" and certificate leaf = H"093E02C58091461DDDC1320EC7F163B9854590B9"' "$COUNCIL_SIGNED"
/usr/bin/codesign --force --sign 093E02C58091461DDDC1320EC7F163B9854590B9 --identifier ac.zeo.pomar.pomar --requirements '=designated => identifier "ac.zeo.pomar.pomar" and certificate leaf = H"093E02C58091461DDDC1320EC7F163B9854590B9"' "$POMAR_SIGNED"
```

These use the exact internal certificate selector and stable certificate-plus-product requirements. No Apple Developer ID/Installer signing, notarization, new entitlement or additional hardened-runtime option is silently introduced. The inline requirement syntax is from the installed codesign manual; this review does not claim the three actual signing calls succeeded. If a native signing prompt appears, it stays in the attended operator session, not a password in chat or arguments.

## Verification and recorded new hashes

For each signed copy, independently require the exact product identifier and leaf, inspect the designated requirement and empty entitlements, and record the new digest and size. Native display alone is not verification. Never compare a public App-key fingerprint with this code-signing certificate; they are different identities.

```bash
/usr/bin/codesign --verify --strict --verbose=2 -R='identifier "ac.zeo.zeomerger.zeomerger" and certificate leaf = H"093E02C58091461DDDC1320EC7F163B9854590B9"' "$MERGER_SIGNED"
/usr/bin/codesign --verify --strict --verbose=2 -R='identifier "ac.zeo.zeocouncil.zeocouncil" and certificate leaf = H"093E02C58091461DDDC1320EC7F163B9854590B9"' "$COUNCIL_SIGNED"
/usr/bin/codesign --verify --strict --verbose=2 -R='identifier "ac.zeo.pomar.pomar" and certificate leaf = H"093E02C58091461DDDC1320EC7F163B9854590B9"' "$POMAR_SIGNED"
for signed in "$MERGER_SIGNED" "$COUNCIL_SIGNED" "$POMAR_SIGNED"; do
  /usr/bin/codesign --display --verbose=4 "$signed"
  /usr/bin/codesign --display -r- "$signed"
  /usr/bin/codesign --display --entitlements - "$signed"
  /usr/bin/shasum -a 256 "$signed"
  /usr/bin/stat -f '%z' "$signed"
done
[ "$(checksum "$MERGER_INPUT")" = "$MERGER_SHA" ]
[ "$(checksum "$COUNCIL_INPUT")" = "$COUNCIL_SHA" ]
[ "$(checksum "$POMAR_INPUT")" = "$POMAR_SHA" ]
```

Retain each command exit and receipt with its source/review, unsigned digest, actual signed digest/size, product identifier, public leaf, designated requirement and entitlement readback. Keep both original inputs and signed outputs. Signing changes bytes; subsequent installation and upgrade manifests use signed-output hashes, not2f24eced/f1b9d7d8. Do not load or change a service merely because its copy is signed.

If the signing prompt fails, preserve the exact failure and partial outputs. Only the original hash-bound unsigned bootstrap input may use the operator-signed named exception through2026-10-26. Do not relabel a failed signed output, retry with ad-hoc signing, alter keychain ACLs or treat any unrelated validation error as that fallback. The exception is not B1; B1 binds reviewed source and hash only.

Pomar has a separate receiving constraint: its current baseline is certificate-signed, so the existing ad-hoc-only development_transition verb cannot install this update. A generic unsigned exception supplies no upgrade mechanism. Pomar's CC-owned manifest must bind the actual signed manager hash and an admitted transition path; leave host and other state intact. Signing completes the artifact step, not that receiving proof.

The full v3 manifest snapshot is adjacent. v2 remains a historical input snapshot. Council source/input/hash are supplied and independently verified; its actual App ids and filled deployment-config digest remain missing. Council owner reports ruling A, ans_bfad8c02e8c799a3, resolving the documentary reader hold: mator-approver itself reads private PRs. Actual Part2 App/installation readback must show metadata:read, pull_requests:read and statuses:write, with tokens scoped per repository. A source or signing receipt does not prove those actual grants or end-to-end reads. A dedicated unattended Runtime signer remains future work: existing certificate discovery and this attended recipe do not establish a service endpoint or private-key-use authority for actors. The next actual reboot receipt stays deferred to the planned reboot; Part2 daemon-load keycheck remains a distinct native proof.
