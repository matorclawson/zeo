**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** IMPLEMENTED — qualification pending

# Linux policy tool producer and bootstrap revision 1

This supplies the previously missing producer for `RenderReusable`: top-level
regular `zeo` and `gh`, plus `zeo-org-governance` for the org inner gate. The
existing versioned release workflow produces nested runtime archives and no
GitHub CLI. Its artifact cannot be selected unchanged. This new path uses the
same exact clean source, `-trimpath -buildvcs=true`, `CGO_ENABLED=0` Go build
contract, and existing `releasesupport.CopyBinary` digest-checked copying.
`BuildVerifiedCandidate` is not a symbol in the inspected runtime source
`b12924479835465bb55c3c0686d0decc1f9224c8`; no uninspected API is claimed reused.

The new workflow is `.github/workflows/ci-policy-release-v1.yml`; the standalone
script is `scripts/ci-policy-release-v1.sh`. The pure repacker lives under
`internal/cipolicyrelease`; its build-only command is
`cmd/zeo-ci-policy-release`. It has no network client, activation, approval,
publisher, or credential interface. It is not part of the runtime installer.

## Independent input and output identities

The upstream candidate is the official [cli/cli v2.100.0 release](https://github.com/cli/cli/releases/tag/v2.100.0).
Official API reads on 2026-09-12 returned release ID `382143096`, Linux amd64
asset ID `542974264`, tag commit
`45437bc7eeeb3359bbfddd1742f79de7652fd3e2`, archive length 15,152,253 bytes,
and archive SHA256
`e4d4bb4498e8d007abe545b6568926793ace1b6447da598294a610018cb164be`.
The [release API](https://api.github.com/repos/cli/cli/releases/tags/v2.100.0)
and [tag API](https://api.github.com/repos/cli/cli/git/ref/tags/v2.100.0)
are independent of candidate-generated manifests. This is a pinned official
vendor artifact, not a claim to have reproduced the vendor build or verified
an attestation. The repacker rejects a changed compressed digest, unsafe or
duplicate archive members, links, excessive input and a missing executable.
It reads the selected bytes without extracting paths and requires amd64 ELF.

The raw `gh` digest is computed from the pinned archive's executable; it is
different from the archive digest. `zeo` and `zeo-org-governance` must embed
their respective command paths, identical exact source revision, clean Git
state, Linux amd64 and CGO disabled. Their actual build metadata is recorded
in `provenance.json`, along with all three raw executable digests.
`SHA256SUMS` covers the three executables and that provenance file.

Immutable action pins are checkout `11bd71901bbe5b1630ceea73d27597364c9af683`,
setup-go `40f1582b2485089dde7abd97c1529aa768e1baff`, upload-artifact
`ea165f8d65b6e75b540449e92b4886f43607fa02`, download-artifact
`d3f86a106a0bac45b974a628896c90dbdf5c8093`. The setup and download pins were
resolved from their official v5/v4 tag APIs, respectively, on 2026-09-12;
checkout/upload already match the existing publisher. These are source pins,
not completed local qualification. Runner label `ubuntu-24.04` is hosted and
the actual image/toolchain versions belong in the preserved run logs.

## Finite bootstrap order

1. Integrate and freeze reviewed producer plus verifier source. Run the pure
   package tests, `go vet`, and complete Go gate in the already admitted
   isolated worker. No candidate tool runs on the Operator host. Review
   positive controls, archive negatives, wrong source/platform/dirty build
   negatives and the full log. This record does not assert those tests ran.
2. Principal publishes that exact reviewed source to a dedicated
   `ci-policy-release/...` branch to trigger the new workflow. Its push trigger
   avoids depending on registration of a new manual workflow on default
   branch. Once registered, manual dispatch also works. Do not create a
   release tag against the old default branch's Python publisher.
3. Producer runs `make verify RELEASE_BASE=HEAD^`, builds both Go tools and
   the repacker outside the checkout, fetches the pinned official archive,
   repacks, checks hashes and runs credential-free smoke commands. Checked
   Git-status assignments precede and follow all candidate work. Failed
   status commands cannot be mistaken for an empty clean tree.
4. A separate hosted job downloads the producer's actual artifact ID, checks
   its exact five-file inventory against the manifest digest passed by the
   producer job, and runs all three received tools without checkout or a Go
   setup. The overall run must succeed; a successful build job alone is not
   sufficient. Review complete build and receiving logs. These smoke commands
   prove receiving/execution only; full source tests and separately reviewed
   caller-policy behavior remain required.
5. From the actual successful run API response, record repository, run ID,
   attempt, source SHA, workflow identity, payload artifact ID, name, digest,
   expiration and evidence artifact IDs. Independently download/read the
   exact payload, verify every byte hash and compare provenance to reviewed
   source and upstream input pins. There are **no qualified Actions IDs yet**
   in this document. Upstream GitHub release/asset IDs cannot substitute.
6. Supply these real release IDs and raw `zeo`/`gh` digests to
   `RenderReusable`, and the governance digest to the org inner generator.
   Review/publish the rendered reusable at an immutable commit. Only then
   sign the protected admission envelope binding installed executable hashes,
   complete caller identities and established Operator authority. The
   envelope is protected data, not embedded in the workflow it hashes.
7. Install/configure the admitted coordinator and protected environment using
   the existing trust anchor and distinct reader/publisher credentials.
   Initial state seeding is explicit and must satisfy the existing exact
   `GenesisBaseOID` and pending-work checks. Resolve genesis timing before a
   coordinator publication advances the protected ref; do not weaken that
   check or fabricate empty state. A producer full gate does not depend on
   installed caller admission, so qualification precedes this operational
   step and avoids a verifier bootstrap cycle.

## Access and custody limits

The producer has only `contents: read`, no environment secrets, no publisher
or Operator key, no self-hosted runner, and no public-release action.
Checkout does not persist credentials. Candidate commands run only in the
isolated hosted job. The supported filesystem boundary is an isolated,
cooperating workspace; arbitrary hostile processes sharing that job's UID
are not contained by a Go manifest or repeated file reads.

The org's `GITHUB_TOKEN` cannot read an unrelated private runtime repository's
artifact. Before rendering org inner, arrange an independently reviewed
trusted transfer of the exact verified payload to an org-repository Actions
artifact and record its distinct real run/artifact IDs, or qualify the same
source in an independently admitted org producer. Do not give org candidate
code the coordinator reader token. This producer does not silently perform
cross-repository publication or claim those transfer IDs exist.

Artifacts expire after 30 days. Requalification and new admitted artifact
bindings must precede expiry; absence/expiry does not authorize fallback to
latest, a locally installed `gh`, candidate source, or automatic empty state.
Changes to reusable/coordinator source also require coherent signed state
handover, rather than treating an old producer's state as a new genesis.

Standalone admitted Linux amd64 invocation, after an exact clean checkout:

```sh
bash scripts/ci-policy-release-v1.sh EXACT_40_HEX_SOURCE /absolute/new/work HEAD^
```

`EXACT_40_HEX_SOURCE` is a placeholder to be replaced with the reviewed commit,
not an executable example or asserted source pin. An existing output directory
is refused. Outputs are `work/payload/` and complete evidence under
`work/evidence/`. No host execution was used while authoring this revision.
