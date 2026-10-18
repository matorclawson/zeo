**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** SOURCE-REVIEW-READY — QUALIFICATION PENDING

# Runtime distribution Rev 5 — installer directory permissions

This revision selects `scripts/package-zeo-runtime-v2.sh` as the current manual
macOS runtime package producer. It supersedes the v1 producer instructions in
[Rev 3](runtime-release-distribution-2026-09-11-REV-3.md) and
[Rev 2](runtime-release-distribution-2026-09-11-REV-2.md). The versioned v1 script
and prior reports remain available as historical evidence. The runtime command
inventory, protected native distribution and receiving requirements remain in
force; the separate Linux CI policy profile in
[Rev 4](runtime-release-distribution-2026-09-12-REV-4.md) is unchanged.

The v2 producer explicitly creates its fresh output directory with mode `0700`.
It creates `payload`, `payload/usr`, `payload/usr/local` and
`payload/usr/local/bin` with mode `0755`, without relying on the caller's umask.
Every payload executable still receives mode `0755`; `sow-lint` remains a
relative alias to `zeo`. `pkgbuild --ownership recommended` continues to select
the packaged ownership. Ownership and permissions are distinct checks: the
ownership option does not substitute for an explicit staging directory mode.

After the exact source/artifact, qualified release helper, signing identities
and notarization profile have been admitted, the manual invocation is:

```sh
scripts/package-zeo-runtime-v2.sh \
  "$INPUT" "$BUILD_MANIFEST" "$VERSION" "$ARCH" "$FRESH_OUTPUT_DIR"
```

The five arguments and existing `ZEO_RELEASE_SUPPORT`, `ZEO_SIGNING_IDENTITY`,
`ZEO_INSTALLER_SIGNING_IDENTITY`, `ZEO_INSTALLER_CERT_SHA256`,
`ZEO_NOTARY_PROFILE` and optional `ZEO_NOTARY_KEYCHAIN` inputs retain their prior
contracts. The helper verifies all nine executable siblings, their source and
metadata before signing. The signer still creates fresh copies, verifies the
Apple chain and exact identity, and records the original source and hashes.
An existing output or output symlink is refused. Nothing installs the package
or starts a runtime service.

The general and protected native archives now include this revision as
`DISTRIBUTION.md`. The archive workflow still produces qualification archives;
this documentation update does not introduce a credentialed package job or
claim that it produces a notarized `.pkg`. The protected controller and CI
tooling profiles remain excluded from the general runtime installer.

Before treating an actual package as a verified installer, inspect its decoded
payload bytes and BOM permissions/ownership as well as its signature and name
listing. Require the nine signed executable hashes, the sole relative alias,
expected directory modes and no unexpected scripts or service files. Actual
package notarization, stapling, native installer assessment and fresh-machine
installation/receiving remain separate required evidence. Source tests and
staging-file hashes do not establish those outcomes.
