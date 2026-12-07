# Linux detached release signature

Status: **adopted by Runtime in SOW 750 rev 85 (7 Dec 2026), with one change: no Team ID step on
Linux.** Runtime owns release signature authority and trust bootstrap (CONTRACTS.md, ZEO-23-03).
This page describes what `zeo install` and `zeo host audit` A3 verify. Runtime holds the signer and
the key. Until the anchor is installed, Linux installs refuse and A3 reports `partial`.

## Why Linux needs a detached signature

On macOS the Developer ID signature is embedded in the Mach-O, and `codesign` checks it together
with the Team ID. Linux ELF binaries have no embedded signature, so the signature has to travel
beside the release.

## Format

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
4. **Trust:** `/etc/zeo/allowed_signers` (root:root 0644, in `/etc/zeo` root 0755), outside
   ZEO_ROOT, provisioned by Runtime's trust bootstrap. Verifiers refuse an anchor, or anchor
   directory, that is a symlink, not owned by root, or group or world writable. Each line names the
   principal `zeo-release`, restricts `namespaces="zeo-release"` and carries `valid-after=<key creation>`.
5. **Verification order (on the staged copy in `zeo install`):** on Linux,
   `ssh-keygen -Y verify -f /etc/zeo/allowed_signers -I zeo-release -n zeo-release -s MANIFEST.json.sig < MANIFEST.json`,
   then `signed_sha256`. The verified signer principal replaces the Team ID, which Linux manifests
   need not carry. macOS is unchanged: Team ID, Developer ID signature, then `signed_sha256`. Any
   failure refuses the install and leaves `bin` untouched.
6. **A3 on Linux:** the same check against the installed directory. A missing `.sig` gives
   `unsigned`, and a signature that fails or comes from another key gives `other_team`. A missing
   anchor gives `partial`, and so does an unsafe one.

## Key and rotation (Runtime's ruling)

- A dedicated Ed25519 `zeo-release` key, never the Developer ID key. The operator generates it on
  the Mac mini. It is held outside every ZEO_ROOT and every seat-readable path, used only in the
  governed release stage, and never needs a typed passphrase. Runtime publishes only its
  fingerprint.
- Rotation: add the new key, re-sign, remove the old key. Removing a key revokes it. Signatures
  carry no `valid-before`.
