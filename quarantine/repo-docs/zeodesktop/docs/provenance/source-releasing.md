<!-- Documentation revision: 2026-09-12-GO-4 · Doctrine: CLAUDE.md Rev 18
     Last-reviewed: 2026-09-12 · Selects distribution Rev 5 and the v2 runtime
     package producer with explicit payload directory permissions. -->

# Releasing zero-employee

The runtime is released as Go executable bundles. The macOS application remains
Swift and has its own native signing and installer workflow.

**Distribution qualification is pending.** The tracked workflow builds review
artifacts; it does not publish public releases, supply a download URL, authorize
production installation, or establish macOS Gatekeeper acceptance. The remaining
signer provisioning and receiving-machine evidence must be completed before a
release is called deployable.

## Version and source identity

Use semantic version tags `vX.Y.Z`, with optional prerelease/build suffixes.
PATCH denotes fixes, MINOR adds compatible behavior, and breaking CLI or contract
changes must be declared as breaking even during 0.x development.

`cmd/zeo/migrated.go` provides the development `productVersion` default. A release
build sets `main.productVersion` from the verified tag. The tag determines the
release version; Go's embedded VCS metadata independently identifies the source.
Do not use a copied source archive for release builds: the workflow requires the
exact clean Git checkout and validates that its HEAD is the selected tag's commit.

Every executable is built with `-buildvcs=true` and checked for exactly one
matching `vcs.revision`, `vcs.modified=false`, `GOOS`, and `GOARCH`. Only `zeo`
receives the product version linker flag. The manifest records each binary's
SHA256 and build metadata; source identity is never inferred from the signer's
working directory.

## Release fragments

Changes under public runtime paths (`cmd/`, `internal/`, `contracts/`, `protocol/`,
and `resources/`) require a current-diff file under [`.release/`](../.release/)
with `kind: patch`, `minor`, `breaking`, or `no-user-change`. `make verify` invokes
the Go `check release-fragment` command. [CHANGELOG.md](../CHANGELOG.md) remains
the human release history.

For a deliberate comparison base in the approved isolated worker:

```bash
make verify RELEASE_BASE=origin/main
```

Release tag qualification uses `HEAD^` to inspect the tagged change. PR CI uses
the PR base, while push CI uses the preceding commit supplied by the event.

## Build artifacts

[Versioned Go artifacts](../.github/workflows/publish.yml) runs when a `v*` tag
is published through the trusted process, or when manually dispatched with an
existing tag. Its isolated hosted worker has no signing or publication credentials.

The workflow:

1. Checks out the selected tag with Git history, verifies its source identity,
   and requires a clean tree.
2. Runs the complete `make verify` gate, including race tests, registry validation,
   release fragments, host-safety inspection, and the retirement content scan.
3. Builds Linux and Darwin bundles for amd64 and arm64 from that same clean SHA.
4. Checks every executable's embedded source/platform metadata, writes its digest,
   creates a deterministic archive, and scans the nested artifact contents.
5. Uploads the bundles as a workflow artifact, then exercises the received Linux
   amd64 bundle in a separate worker without a source checkout or Go setup.

General archive names are `zeo_VERSION_OS_ARCH.tar.gz`. Each contains:

| Item | Purpose |
| --- | --- |
| `zeo` | Runtime, governance, and operator CLI |
| `sow-lint` | Symlink to the same `zeo` executable |
| `zeo-bootstrap` | Verified installation and worker provisioning tools |
| `zeo-cutover` | Governed runtime replacement and recovery |
| `zeo-repo-check` | Standalone repository validation |
| `zeo-app-support` | Native/synthetic app support checks in an isolated venue |
| `zeo-release-support` | Source, digest, signature, and installer verification |
| `zeo-archive-audit` | Archive custody and retirement proof |
| `zeo-org-governance` | Committed org governance and brief-collision gate |
| `zeo-ci-guest` | Linux guest helper, included in Linux bundles |
| `zeo-native-runner` | Native worker runner, included in Darwin bundles |
| `build-manifest.json` | Main binary identity, companions, aliases, and metadata digests |
| `build-metadata/` | Per-executable Go build metadata |
| `build-identity.txt` | Primary runtime metadata for existing signing consumers |
| `README.md`, `DISTRIBUTION.md`, `LICENSE` | Usage context, distribution Rev 5, and licensing |

Separate `zeo-native-controller_VERSION_darwin_ARCH.tar.gz` archives contain
the controller and native runner with their protected distribution manifest,
metadata sidecars, distribution guide, and license. They are explicit guest
provisioning inputs; the general runtime installer refuses this profile. The
Linux build worker selects its own amd64 or arm64 release helper to inspect
both Darwin architectures without executing those Darwin binaries.

The containing workflow artifact also includes `SOURCE_COMMIT`, `VERSION_TAG`,
and `SHA256SUMS`. Validate the complete received bundle with:

```bash
sha256sum --check SHA256SUMS
```

Digests beside artifacts demonstrate consistency. Release approval must bind
those digests to the intended source and qualification evidence through the
trusted process. A copied manifest alone is not authority to sign or deploy.

## Receiving-worker qualification

The Linux amd64 job verifies archive and binary digests, companion inventory,
metadata digests, and the `sow-lint` symlink. It executes `zeo --version --json`,
help, the alias, a standalone repository check, and an invalid transaction refusal
with an empty environment apart from its temporary HOME and system-tool PATH.
It also executes a committed governance fixture and rejects a brief collision,
then extracts both protected Darwin archives, checks embedded identity and
metadata digests, and proves runtime installer refusal. The evidence artifact
records the exact source and binary digest.

This is a bounded amd64 smoke check. It does not prove arm64 execution, full
runtime/service behavior on every receiving machine, or successful macOS
installation. Require a real arm64 receiving worker for that platform and the
appropriate service/integration checks for a production deployment. Archive
construction, successful cross-compilation, and checksums do not satisfy those
remaining acceptance conditions.

## macOS signing and installation

Raw Darwin archives are inputs to the qualified signer. They are not signed
installation acceptance evidence. The separately versioned signing and runtime
package tools validate the supplied build manifest, sign the main executable
and every Darwin companion, preserve `sow-lint`, construct the installer,
notarize, staple, and retain artifact-bound provenance.

Follow the exact commands and credential prerequisites in
[Runtime release distribution Rev 5](runtime-release-distribution-2026-09-12-REV-5.md),
which selects `scripts/package-zeo-runtime-v2.sh` with explicit payload directory
permissions and retains the separate Linux CI policy distribution.
The signer requires explicitly provisioned Developer ID Application and Installer
identities, a reviewed certificate pin, and a notary profile. Candidate source
must never run with signing or publishing credentials. Use the separately
qualified trusted tooling and source/artifact proof boundary.

The received signed installer still needs independent quarantine, Gatekeeper,
installation, identity, and runtime checks on the target machine. The Swift app's
DMG additionally needs native Finder layout and actual-window review. Preserve
failed artifacts and logs; absence of qualification never becomes a passing result.

## Publication and upgrade

Maintainers approve the exact source, artifact digests, platform evidence, and
release notes before the trusted publication process exposes a public release.
The build workflow deliberately has only read permissions and creates no public
release automatically. Do not bypass repository hooks or infer permission to push
from a successful local build.

Keep previously qualified binaries and recovery evidence until an upgrade is
accepted. A user's PATH change selects an interactive command; replacing a live
service follows the governed bootstrap/cutover process with explicit artifact
identity and approvals. No release or installation credential belongs in source,
workflow logs, manifests, or review comments.
