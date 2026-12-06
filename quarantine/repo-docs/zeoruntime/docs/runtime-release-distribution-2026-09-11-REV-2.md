**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HELD

# Runtime distribution qualification, revision 2

This revision separates the credential-free isolated builder from the qualified signer, includes the release-support and archive-audit commands in the installed inventory, and uses the workflow's exact manifest version without a tag prefix. It supersedes revision 1.

This is the concrete Go runtime distribution procedure for the Go-only migration. The Swift app remains a separate product and uses `app/ZEOPlayground/package-release-v2.sh`. This record does not certify G20: actual Developer ID signing, notarization, installer execution and receiving-machine behavior require receipts from the qualified native venue. No credentials or live runtime are touched by preparing this implementation.

The release workflow produces CI build artifacts, not an automatic public release. Extract the reviewed `zeo_VERSION_darwin_ARCH.tar.gz` from the exact clean release commit. The artifact contains `zeo`, `zeo-bootstrap`, `zeo-cutover`, `zeo-repo-check`, `zeo-app-support`, `zeo-native-runner`, `zeo-release-support`, `zeo-archive-audit`, the relative `sow-lint -> zeo` symlink, and manifest-bound build metadata for every executable. Linux archives substitute `zeo-ci-guest` for `zeo-native-runner` and use their separate receiving-machine qualification. The packaging helper is also shipped as a signed runtime support command.

## Qualified signer prerequisites

Use the approved macOS signing venue. This procedure does not provision a signing runner, certificate, keychain profile, TCC authorization or operator trust anchor. The venue must already hold the approved Developer ID Application certificate for team `4CY8NU24K8`, leaf SHA1 `18518F308DBD22D522C9E89E627278C81D5BC754`, plus an independently reviewed Developer ID Installer certificate for the same team. Supply its complete SHA256 fingerprint from the existing qualification record; no value is inferred from a display name. The venue must have an existing notarization profile and current Apple command-line tools. Candidate builds and tests run in the separate credential-free isolated builder, never on this credentialed signer.

The isolated builder produces `zeo-release-support` from the exact clean reviewed source and retains its build identity, digest and full gate receipt. These commands describe that builder's operation only:

```sh
git diff --exit-code
git diff --cached --exit-code
go build -buildvcs=true -o /absolute/builder-output/zeo-release-support ./cmd/zeo-release-support
go version -m /absolute/builder-output/zeo-release-support
```

Confirm the emitted `vcs.revision` is the reviewed commit and `vcs.modified=false`. Untracked source files must also be absent from the build checkout. Run the source checks in the isolated CI venue: `go test ./internal/releasesupport ./cmd/zeo-release-support`; inspect the whole log and exit status. Transfer only the qualified built helper and its independently reviewed digest/build receipt to the signer. Before permitting its execution there, verify its SHA256 using the existing platform checksum tool against that receipt and confirm the recorded VCS identity is the reviewed source. No self-reported helper output establishes its own qualification. The unit checks reject duplicate nested manifest keys, companion identity drift, mismatched versions, unexpected payload entries, symlink inputs, overwrite attempts, signature drift, wrong installer leaf fingerprints and non-Go inputs. They do not certify Apple's services or a rendered installer.

Set these existing venue bindings without placing secrets in source, output logs, shell history or this document:

| Variable | Required binding |
| --- | --- |
| `ZEO_RELEASE_SUPPORT` | Absolute executable path to the qualified helper |
| `ZEO_SIGNING_IDENTITY` | Existing Developer ID Application identity |
| `ZEO_INSTALLER_SIGNING_IDENTITY` | Existing Developer ID Installer identity for team `4CY8NU24K8` |
| `ZEO_INSTALLER_CERT_SHA256` | Reviewed full 64-hex installer leaf fingerprint |
| `ZEO_NOTARY_PROFILE` | Existing notarization keychain profile name |
| `ZEO_NOTARY_KEYCHAIN` | Optional existing keychain path when the profile is not in the default keychain |

## Artifact production

From the reviewed clean source checkout, supply the extracted archive paths, its exact manifest version, architecture (`arm64` or `amd64`), and a fresh absolute output directory:

```sh
scripts/package-zeo-runtime-v1.sh \
  /absolute/extracted/zeo \
  /absolute/extracted/build-manifest.json \
  1.2.3 arm64 /absolute/release-output/zeo-1.2.3-arm64
```

The example version is illustrative; use the actual manifest version. The input verifier checks every executable's SHA256, embedded clean source commit and platform, metadata-file digest, exact companion inventory and alias. Signing operates on fresh copies and refuses existing outputs. Each executable receives its own stable `com.zeroemployeeorg.zero-employee.EXECUTABLE` identifier, hardened runtime and secure timestamp. Native strict signature verification, extracted certificate-chain evaluation under Apple's code-signing policy, pinned leaf fingerprint, team, identifier and a designated requirement without a `cdhash` binding all must pass. No additional entitlements are requested.

The installer places only that explicit command set and alias in `/usr/local/bin`. It includes no install scripts, launchd jobs, credential files or automatic service activation. `pkgbuild` signs the package using the separately pinned Installer identity and recommended root/wheel ownership. The procedure verifies the installer signature and exact payload list, waits for an `Accepted` notarization response, staples and validates the ticket, and runs Gatekeeper's installer assessment. Failed outputs and diagnostic logs are retained; use a new output directory after investigating a failure.

The output includes the final `.pkg`, its `SHA256SUMS.txt`, notarization and Gatekeeper logs, each executable's signing record and `provenance.json` binding the final package digest, source commit, version, architecture, unsigned input digests and installed signed digests. The provenance explicitly records `receiving_machine_qualified=false`. Signing records distinguish the signing script's commit from the actual binary source commit.

Standalone signing remains available for an explicitly bound single binary:

```sh
ZEO_BINARY_BUILD_MANIFEST=/absolute/extracted/build-manifest.json \
  scripts/sign-zeo-binary-v5.sh /absolute/extracted/zeo /absolute/fresh-output/zeo
```

Without `ZEO_BINARY_BUILD_MANIFEST`, the standalone signer preserves the prior v4 behavior and records `binary_source_commit=not-supplied`. That mode is not accepted by the runtime installer pipeline. Scripts v1 through v4 retain their historical bytes until the archive gate permits removal.

## Receiving-machine qualification and publication gate

Use the approved fresh macOS recipient for each supported architecture. Retain the downloaded package bytes and validate their digest against the candidate's independently reviewed provenance, installer certificate, notarization ticket and Gatekeeper assessment. Install through the actual Apple Installer path and verify installed root/wheel ownership, executable modes, the relative alias, every installed digest and every executable's Developer ID signature. Verify `zeo --version` and the qualified smoke invocations for its companions; use the real workflow's platform qualification contract for the runtime behavior. Inspect the complete logs. A simulated parser report or a staging-directory hash is not receiving-machine evidence.

Prove the installer creates no daemon process, launchd job or runtime-state mutation. Verify the installed `sow-lint` behaves as the `zeo` alias. Confirm runtime bootstrap and app integration in the approved isolated native venue, with actual authorization boundaries and explicit operator receipt where required. If installation targets a machine with an active writer, complete the approved fenced cutover procedure before replacing its executable; this package does not supply that authority or orchestrate the transition.

Record the venue, architecture, source commit, final package digest, installed executable digests, trust/notarization results, actual runtime receipts and remaining failures in the parent acceptance record. Only then may the existing release authority promote the reviewed artifacts. Until those receipts exist, G20 remains HELD even if unit tests, package creation or Apple's notarization response are green.
