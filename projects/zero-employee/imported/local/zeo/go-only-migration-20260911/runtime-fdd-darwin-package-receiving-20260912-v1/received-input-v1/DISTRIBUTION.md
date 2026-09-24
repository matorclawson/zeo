**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HELD — implementation awaiting isolated qualification and receiving-machine evidence

# Runtime distribution Rev 3 — governance companion and protected controller

This revision supersedes the executable inventory and controller disposition in
[Rev 2](runtime-release-distribution-2026-09-11-REV-2.md). Its credential separation,
signature, notarization, and receiving-machine requirements continue to apply.
This document records packaging behavior; it does not authorize activation or
claim a qualified native guest, signed release, published release, or completed
Python archive retirement.

## Complete command disposition

| Command | Built archive targets | Receiving installation contract |
| --- | --- | --- |
| `zeo` | Linux and Darwin, amd64 and arm64 | General runtime; Darwin signed pkg installs `/usr/local/bin/zeo` |
| `zeo-bootstrap` | Same four | General runtime companion, same directory |
| `zeo-cutover` | Same four | General runtime companion, same directory; explicit transitions only |
| `zeo-repo-check` | Same four | General runtime companion, same directory |
| `zeo-app-support` | Same four | General runtime companion, same directory |
| `zeo-release-support` | Same four | General runtime companion; separately qualified before credential-bearing signing |
| `zeo-archive-audit` | Same four | General runtime companion, same directory |
| `zeo-org-governance` | Same four | General runtime companion; org CI may vendor an exact qualified Linux binary with its source/digest record |
| `zeo-ci-guest` | Linux amd64 and arm64 | General Linux archive companion; execution only in the configured isolated guest |
| `zeo-native-runner` | Darwin amd64 and arm64 | General Darwin companion and protected guest archive; privileged controller invokes protected guest copy |
| `zeo-native-controller` | Darwin amd64 and arm64 | Separate protected guest archive only; explicit root provisioning below |
| `sow-lint` | Same four | Relative symlink to `zeo`; no separate implementation |

The Swift app retains its own native distribution and is unaffected. There is no
controller binary or activation script in the general runtime pkg. The pkg
payload verifier rejects any controller path, launch job, or unexpected file.

## Artifact and manifest contract

`.github/workflows/publish.yml` builds these six qualification archives from one
clean tagged commit:

- `zeo_VERSION_linux_amd64.tar.gz` and `zeo_VERSION_linux_arm64.tar.gz`;
- `zeo_VERSION_darwin_amd64.tar.gz` and `zeo_VERSION_darwin_arm64.tar.gz`;
- `zeo-native-controller_VERSION_darwin_amd64.tar.gz` and
  `zeo-native-controller_VERSION_darwin_arm64.tar.gz`.

Every executable has its complete source commit, unsigned binary SHA256, target
OS/architecture, and SHA256-bound `go version -m` sidecar in
`build-manifest.json`. Embedded Go build information must name the same clean
source commit and platform. Archive `SHA256SUMS`, `SOURCE_COMMIT`, and
`VERSION_TAG` accompany the six archives. Checksums provide integrity against
the admitted artifact set; the qualification/signing process establishes trust.

General archives retain schema version 1 with `zeo` as the implicit primary.
The Darwin general installer requires all nine executables plus the alias;
`scripts/package-zeo-runtime-v1.sh` obtains that exact inventory through
`zeo-release-support package-input`, so adding the governance companion also
adds its existing signing, payload, installed digest, and package-record checks.
The version and archive architecture passed to that script must match the
manifest exactly. Its output remains inert until an explicit installation and
any subsequent separately authorized service operation.

Protected archives contain exactly two executables, their metadata sidecars,
`build-manifest.json`, `LICENSE`, and this document as `DISTRIBUTION.md`. Their
manifest additionally declares `distribution: protected-native-controller` and
`primary_name: zeo-native-controller`; the sole companion is
`zeo-native-runner`, with no aliases. Linux, unknown profiles, omitted metadata,
extra companions, and an implicit or renamed primary are rejected.

The existing `manifest-source` and `signing-identifier` release-helper commands
support this protected profile. `package-input` refuses it before opening any
binary. A general runtime manifest cannot admit the controller as a companion.
Sidecar hashes are checked during `manifest-source`, including for a standalone
signing input. Keep the manifest and its metadata directory together when
passing the manifest to the signer.

## Extraction and general runtime installation

The qualified receiver first checks the archive digest against the admitted
`SHA256SUMS`, then extracts into a new empty directory. The Linux receiving job
does this without a source checkout or Go on `PATH`, checks every runtime binary
and metadata digest, verifies the alias, and executes received binaries. The
governance helper must accept a committed ruling fixture and reject a later
brief collision even when no governance document changed in that later range.

For Linux, the extracted directory itself is the portable installation: add its
absolute path to `PATH` or copy the explicit executable inventory to an owned
installation directory while preserving its manifest and sidecars. Do not
execute guest commands as a side effect of unpacking. For Darwin, use the
existing Rev 2 qualified signer and pkg flow, with this revision's inventory.

Org CI's vendored governance helper must come from the qualified Linux archive;
record the archive digest, executable digest, source commit, platform, manifest,
and sidecar with the org's pin. A mere source commit or an unqualified helper is
not an installation receipt. Installing the helper grants no permission to
change hosted protection policy.

## Protected guest installation contract

The protected archive is provisioning input for a **dedicated Darwin guest**.
It must never be unpacked directly into a host command directory or registered
as a host service. Its controller takes no arguments and requires root/Darwin;
`--help` is not a receiving smoke contract. Controller configuration is fixed at
`/private/etc/zeo-native/controller.json`.

Provision through the trusted guest custodian after the archive and unsigned
binaries pass source/platform/digest inspection in the isolated builder. Use
the qualified release helper from the general bundle to inspect both unsigned
inputs before credentials are admitted:

```sh
"$ZEO_RELEASE_SUPPORT" manifest-source "$EXTRACTED/build-manifest.json" "$EXTRACTED/zeo-native-controller" darwin "$ARCH"
"$ZEO_RELEASE_SUPPORT" manifest-source "$EXTRACTED/build-manifest.json" "$EXTRACTED/zeo-native-runner" darwin "$ARCH"
```

Here `EXTRACTED` is the freshly extracted protected archive, `ARCH` is its exact
architecture, and `ZEO_RELEASE_SUPPORT` is the already qualified absolute helper
path. Check both outputs against the admitted full source SHA. For signing,
set `ZEO_BINARY_BUILD_MANIFEST` to that same manifest and use the existing
`scripts/sign-zeo-binary-v5.sh INPUT OUTPUT` separately for each executable in
the trusted signer venue. The manifest yields the distinct identifiers
`com.zeroemployeeorg.zero-employee.zeo-native-controller` and
`com.zeroemployeeorg.zero-employee.zeo-native-runner`. Preserve each signing
record. Signed output digests differ from the unsigned build manifest: bind
each received output to its signing record and validate its designated
requirement, pinned Developer ID team/certificate, and source provenance.

On a new, explicitly designated guest, the custodian provisions
`/opt/zeo-native/bin/zeo-native-controller` and
`/opt/zeo-native/bin/zeo-native-runner` as root:wheel mode 0755. Each ancestor
must be a real root-owned directory with no group/other write permission;
neither path may be a symlink. Refuse an existing installation until a separate
upgrade/custody procedure is approved. After validating the received signed
output digests, the following copy contract is run by the guest custodian as
root, with the already protected destination directory in place:

```sh
"$ZEO_RELEASE_SUPPORT" copy-binary "$RECEIVED_CONTROLLER" /opt/zeo-native/bin/zeo-native-controller "$SIGNED_CONTROLLER_SHA256"
"$ZEO_RELEASE_SUPPORT" copy-binary "$RECEIVED_RUNNER" /opt/zeo-native/bin/zeo-native-runner "$SIGNED_RUNNER_SHA256"
chown root:wheel /opt/zeo-native/bin/zeo-native-controller /opt/zeo-native/bin/zeo-native-runner
chmod 0755 /opt/zeo-native/bin/zeo-native-controller /opt/zeo-native/bin/zeo-native-runner
```

`copy-binary` creates exclusively, verifies expected digest and copied bytes,
and syncs the file and directory. A failed second copy leaves an incomplete,
inactive installation to investigate; this procedure does not enable access or
start a process. Preserve the admitted unsigned manifest, sidecars, signed
records, and installed digests as root-protected guest provisioning evidence.

Next provision the fixed config as root:wheel mode 0600 with protected parents.
Its runner/worker paths and digests bind the actual installed bytes, and the
host native plan binds the exact canonical config digest. Configure the
dedicated `zeoctl` SSH forced command and exact no-argument sudo rule only after
custody checks; ordinary build users must not modify tools, config, identity,
known hosts, recipes, or receipts. The worker account is a separate UID. The
runner protocol is `controller-v2 RECIPE_PATH RECIPE_SHA256`, never arbitrary
caller arguments. Detailed config and transport requirements are in
`internal/nativecontroller/README.md` at the admitted source commit.

Receiving acceptance must prove the real Darwin SSH/root/worker separation,
protected ancestors, launch context, descriptor closure, job cleanup, and
host-to-guest framing, then issue the signed
`zeo.native-custody-qualification/v1` evidence required by the native plan.
Linux extraction and Mach-O metadata inspection establish no such runtime
claim. No archive extraction, general pkg installation, or successful unit test
automatically creates this qualification or activates the controller.

## Qualification required for this revision

Run the releasesupport unit suite and full repository gate in the approved
isolated venue. The versioned build/receiving workflow must qualify all six
archives, including protected profile installer refusal and both actual
governance outcomes. Darwin signing, notarization where applicable, pkg payload
inspection, installation, and dedicated protected guest acceptance remain
separate evidence obligations. This revision remains HELD until those concrete
receipts exist; no host candidate build or test is authorized by it.
