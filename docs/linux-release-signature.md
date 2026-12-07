# Linux detached release signature: proposal for the 14 Dec review

Status: **proposal, not adopted.** Runtime owns release signature authority and trust bootstrap
(CONTRACTS.md, ZEO-23-03). This page proposes only what `zeo install` and `zeo host audit` A3 would
verify on Linux. Runtime decides the signer, the key and its custody. Until Runtime rules, both
commands refuse or report `partial` on Linux, as they do today.

## Why Linux needs a detached signature

On macOS the Developer ID signature is embedded in the Mach-O, and `codesign` checks it together
with the Team ID. Linux ELF binaries have no embedded signature, so the signature has to travel
beside the release.

## Proposal

1. **What is signed: `MANIFEST.json`, not the binary.** The manifest already pins the binary
   through `signed_sha256`. One signature per release covers the manifest, and verifying the
   manifest first means the hash check that follows is trusted. New manifest fields would be covered
   too, with no format change.
2. **Format: OpenSSH signatures (`ssh-keygen -Y sign` / `-Y verify`), Ed25519, namespace
   `zeo-release`.** OpenSSH 8.0 or newer is on every managed host already, so verification adds no
   new tool to the install path. The namespace stops a signature made for another purpose (git
   commits, files) from being accepted as a release signature. Alternative: minisign. It is
   equally simple, but it is not installed on the workers and would be one more pinned tool.
3. **Files:** `bin/TOOL/VERSION/MANIFEST.json.sig` beside `MANIFEST.json`.
4. **Trust:** an `allowed_signers` file with one principal (`zeo-release`) at a root-owned path
   outside ZEO_ROOT, so a ZEO_ROOT-writing account cannot add a key. Proposed path:
   `/etc/zeo/allowed_signers`. Runtime's trust bootstrap provisions it.
5. **Verification order in `zeo install` (on the staged copy, as on macOS):**
   `ssh-keygen -Y verify -f /etc/zeo/allowed_signers -I zeo-release -n zeo-release -s MANIFEST.json.sig < MANIFEST.json`,
   then Team ID, then `signed_sha256`. Any failure refuses the install and leaves `bin` untouched.
6. **A3 on Linux:** the same check against the installed directory. Missing `.sig` gives
   `unsigned`. A signature that fails or comes from another key gives `other_team`. A missing
   `allowed_signers` gives `partial`.

## Questions for Runtime

- Which key signs Linux releases, and where is it held? The Mac mini, beside the Developer ID key,
  would keep one signing host.
- Is `/etc/zeo/allowed_signers` acceptable as the trust anchor, or does trust bootstrap place it
  elsewhere?
- Rotation: several `zeo-release` lines may be valid at once, so rotation is "add the new key,
  re-sign, remove the old key". Is that enough, or should signatures carry a validity window
  (`valid-before`)?
