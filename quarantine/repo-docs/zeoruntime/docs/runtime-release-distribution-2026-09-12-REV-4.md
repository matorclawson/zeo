**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** IMPLEMENTED — isolated distribution qualification pending

# Runtime distribution Rev 4 — CI policy tooling archives

This revision adds an explicit packaged distribution for `zeo-ci-policy-release`
and `zeo-ci-policy-mirror` to the command disposition in
[Rev 3](runtime-release-distribution-2026-09-11-REV-3.md). The other runtime,
protected native controller, Swift app, signing, notarization, receiving and
activation requirements in that revision remain in force. Both new commands
are deployable tools; neither is exempted from release coverage.

## Concrete distribution

| Command | Built archive targets | Receiving contract |
| --- | --- | --- |
| `zeo-ci-policy-release` | Linux amd64 and arm64 | Separate CI tooling archive; explicit use in a qualified isolated worker to inspect/repack the Linux amd64 policy payload |
| `zeo-ci-policy-mirror` | Linux amd64 and arm64 | Same CI tooling archive; explicit credential-free workflow rendering in a qualified isolated worker |

`.github/workflows/publish.yml` now builds eight qualification archives from
the exact clean version tag: the six from Rev 3 plus
`zeo-ci-policy-tooling_VERSION_linux_amd64.tar.gz` and
`zeo-ci-policy-tooling_VERSION_linux_arm64.tar.gz`. These additional archives
contain both executable binaries, their `build-metadata/NAME.txt` sidecars,
`build-manifest.json`, `LICENSE`, this document as `DISTRIBUTION.md`, and the
versioned producer/mirror bootstrap procedures. They participate in the same
outer archive `SHA256SUMS`, `SOURCE_COMMIT` and `VERSION_TAG` evidence.

Their schema-version-1 manifest declares `distribution: ci-policy-tooling`,
`primary_name: zeo-ci-policy-release`, `goos: linux`, the exact architecture,
and exactly one companion, `zeo-ci-policy-mirror`, with no aliases. Every binary
and metadata sidecar has its own SHA256 and the identical full source commit.
The normal `manifest-source` verifier checks actual clean Go source/platform
identity and the sidecar digest before upload and again after receiving.
Missing tools, a different primary, unknown architecture, Darwin target,
aliases, omitted metadata and mismatched sibling source are refused.

These tools belong to the isolated CI build/qualification environment. They
are not automatically copied to `/usr/local/bin` by the Darwin runtime pkg;
the runtime manifest and `package-input` explicitly reject the CI profile.
No LaunchAgent, service installation, credential file or activation command is
included. Extracting an archive establishes no execution or credential authority.
Their standalone binary packaging does not add either tool to the five-file
`zeo`/`gh`/governance payload used by policy caller workflows.

## Receiving and use

Receive and inspect these archives as data using the admitted source/artifact
identity and outer checksums. Keep binaries beside their manifest and metadata
directory. In the already qualified isolated Linux venue, the existing qualified
release helper checks each input:

```sh
"$ZEO_RELEASE_SUPPORT" manifest-source "$EXTRACTED/build-manifest.json" "$EXTRACTED/zeo-ci-policy-release" linux "$ARCH"
"$ZEO_RELEASE_SUPPORT" manifest-source "$EXTRACTED/build-manifest.json" "$EXTRACTED/zeo-ci-policy-mirror" linux "$ARCH"
```

`EXTRACTED`, `ARCH`, and the absolute qualified helper path are the concrete
receiving inputs, not permission to run candidate tools on the Operator host.
Both command outputs must equal the independently admitted source SHA. Preserve
the received digests, metadata and logs before making the tools executable in
the isolated worker. No installation outside that venue is implicit.

The receiving job inspects both target architectures. On its amd64 worker it
also invokes the received release tool's non-mutating `vendor-url` command and
checks the exact pinned official URL. It invokes the received mirror generator
with an invalid inert plan, requires exit 1 and no generated workflow, and
records the expected refusal. The latter does not contact GitHub or access a
credential. An arm64 archive's embedded identity is inspected as data on this
worker; that is not a claim of arm64 execution. Full package tests separately
cover successful rendering and the actual mirror data path under injected HTTP.

Use the included `ci-policy-release-bootstrap-20260912-v1.md` and its v2
addendum for producer qualification, and
`ci-policy-mirror-bootstrap-20260912-v1.md` for protected mirroring. The mirror
generator produces a separate hash-bound standalone controller in its rendered
workflow. Actual protected-environment admission, reader credential scope,
successful producer/mirror/receiving runs and their real IDs remain necessary;
packaging these generator binaries does not manufacture any of that evidence.

The full gate originally caught these two commands missing from the reviewed
distribution list at source `636c06c`. This revision closes that implementation
gap with a real manifest profile, archive producer, receiving path and negative
installer tests. No host candidate execution, signing or publication was used
to author the correction. Parent's isolated full-gate rerun and actual versioned
release/receiving run remain the acceptance evidence.
