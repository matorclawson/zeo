**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** PROPOSAL — source findings complete; lifecycle changes require review and implementation

# Separate runtime release cycles from app packaging

## Scope and evidence

This is a read-only source review of clean runtime commit `407d7a757454fee1c608723a26c8783a1247620d` in `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/runtime-go-only-20260911`. It preserves the previously reported caller graph and adds a concrete proposal for elders review. No candidate was executed, no workflow or source file changed, and no release, tag, installation, permission or remote setting was mutated. Source findings below are distinct from proposed behavior. No new behavioral qualification is claimed.

The companion `/tmp/zeo-runtime-app-release-boundary-20260912-v1.md` was read completely. It owns the deeper gateway/direct-local-team boundary, standalone signing/pin preparation and remaining G16/G20 obligations. Its cited Principal provider and qualification observations are attributed observations, not new remote checks by this reviewer. In particular the protocol is currently v1 with some direct local team-socket functionality; this proposal does not pretend that every Swift flow already works remotely through a universal negotiated protocol.

## Actual active caller graph

| Entry | What it actually invokes | Relationship to app packaging |
| --- | --- | --- |
| `.github/workflows/operator-native.yml:3` | Every main-target PR opened, synchronized, reopened or made ready, including drafts; no changed-path filter. The job compiles InstallerLayout and its fixture, runs the owned venue wrapper, then runs broader Operator/team/renderer gates. | A Go-only PR update currently schedules app installer qualification. This is broad PR qualification, not a runtime package dependency. |
| `.github/workflows/ci.yml:3` | Main push and main PR gates, with the existing provider/draft conditions; Go `make verify` and a separate real launchd `macos-unit1` job. | Runtime macOS service qualification is independent of the Swift InstallerLayout job. |
| `Makefile:61` | `verify-projects` validates project manifests through `zeo check projects`; `verify-runtime` runs Go checks, release-fragment, host-test-safety and no-Python checks. `verify-app` is separate at line73. | The actual recipe does not call `verify-app`, even though the umbrella description says every ACTIVE project. The project command calls `Registry`, not an app build target. |
| `.github/workflows/publish.yml:4` | Manual selection of an existing tag or a `v*` tag push; validates semver, exact tag commit and clean source; runs `make verify RELEASE_BASE=HEAD^`; builds Linux/Darwin amd64/arm64 archives and separate policy/protected-controller distributions. | No InstallerLayout, Swift build, DMG or app package invocation. |
| `.github/workflows/publish.yml:189` | Uploads artifacts with 30-day retention and runs a Linux receiving job. Permission is `contents: read`. | This is qualification artifact production, not stable GitHub Release publication, signing, notarization or installation. |
| `.github/workflows/ci-policy-release-v1.yml` | Dedicated `principal/ci-policy-release/**` push or manual run builds source-bound Linux policy tools, then independently receives them. | No app installer dependency; this is a specialized CI tooling artifact, not the general runtime release channel. |
| `scripts/package-zeo-runtime-v1.sh:26` | Validates full runtime manifest, signs Go executable copies, creates the runtime `.pkg`, verifies installer signature/payload, notarizes, staples, assesses and emits provenance. | No DMG or InstallerLayout call. No install scripts, automatic daemon start or live activation. |
| `app/ZEOPlayground/package-release-v2.sh:15` | Requires the distinct `zeo-app-v*` prefix; builds/packages the app. At line102 compiles InstallerLayout and writes Finder metadata into a mounted APFS image before final DMG signing/notarization. | App-specific packaging retains the native metadata and original-record rename obligations. |

The source trigger does not establish that a check is required by live branch protection. The companion report attributes a fresh Principal readback in which `operator-native` was not a required context, while runtime and macOS Unit1 checks were. That fact does not excuse failed native behavior in a mixed PR containing actual app changes. PR113's app changes and acceptance remain owned work, irrespective of whether a separate runtime artifact can be prepared.

## Existing lifecycle primitives and limits

1. **Version and source identity.** `cmd/zeo/migrated.go:15` defaults runtime productVersion to `0.13.0`. The versioned workflow explicitly overrides `main.productVersion` from its selected tag and records source/digests/platform/build metadata. An unversioned build is not silently relabeled as a new release. The workflow consumes a tag; it does not create or protect one.
2. **Immutable local pin.** `cmd/zeo-bootstrap/main.go:41` exposes `install-binary` with explicit root, artifact SHA256, source revision and version. `internal/bootstraptools/install.go:98` verifies supplied bytes and clean Go identity, checks Darwin signature/Team/Gatekeeper during apply, and creates `pins/<digest>` plus a manifest and owned alias. Preview and pinning are separate from optional `--activate`.
3. **Pointer activation.** `install.go:228` atomically replaces a validated root-local `current` symlink and syncs the directory. Separate roots are supported inputs, but there is no dev/prod channel schema, compatibility decision, public release promotion or approval history attached to this pointer. Repointing it does not replace an already-running daemon or MCP process.
4. **Controlled live transition.** `zeo-cutover daemon prepare/approve/apply/status/recover` binds original/candidate bytes, service/state/process identities and signed authority. Recovery is tied to the current event. `restore-old` is constrained to the pre-candidate-bootstrap boundary; after bootstrap intent, only qualified forward recovery is allowed. It is not a generic downgrade-and-rewind command.
5. **Avoid misleading reuse.** Fleet `Promote` promotes CI policy enrollment after congruence checks; CI `rollback` changes CI policy. Neither promotes a runtime software release. State-migration rollback is likewise not an application release channel.

Therefore a separately qualified runtime artifact, signed copy and unselected private pin can progress without an app DMG. This does not establish that every gate for production activation is complete. The companion review records the distinct signing, receiving, installed consumers and G16/G20 boundaries.

## Proposed architecture for elders review

Retain two products in the existing repository: the Go runtime/server and the Swift client. Give them independent release identities and distribution artifacts. They communicate through the supported versioned protocol; compatible changes do not require equal Git SHAs or a simultaneous release. Incompatible methods, fields, errors, authorization or transport changes require an explicit compatibility decision and paired qualification before either affected release is promoted. Direct-local-only app features must be declared and tested as such until their separately reviewed migration exists.

Use three distinct runtime stages:

| Stage | Proposed entry, evidence and output | Effect boundary |
| --- | --- | --- |
| Development qualification | Exact source in credential-free isolated workers; Go/race/repository gates, platform service tests and applicable protocol compatibility tests. Retain source-bound build manifests and receipts. Development roots, service labels/sockets and authority must be distinct from production where actual development services run. | No production paths, service or authority changes. A development qualification is not a release merely because its artifact exists. |
| Immutable versioned release | Choose an exact already-qualified commit and unique runtime version. Build once with that identity, receive unsigned bytes, sign/notarize in the admitted signer route, and independently receive final signed artifacts. Proposed stable GitHub Release publication binds the exact source/tag, unsigned and final signed digests, qualification/receiving receipts, supported protocol and platform inventory. | This stable publication route is missing today. Never overwrite assets or move a published version tag to repair a release; publish a new version. GitHub permissions and publisher admission must be established through the existing authorized route, not inferred from this proposal. |
| Deliberate production activation | Select one immutable release and target production root. Install an unselected verified pin, capture the real current state/consumers, then qualify and apply the exact launcher/service transition plan. Record readiness at the expected source plus real CLI/MCP/Swift-client observations appropriate to that target. | No activation from a development merge, CI success, artifact upload, tag push or release upload alone. Preserve the current event-authorized recovery boundary and accepted work. |

For future routine promotion, add a small explicit deployment record referencing the immutable release, target root/environment, prior pin, authority, compatibility/state decision and resulting receipt. Reuse the existing pin and cutover machinery. Do not create a second runtime implementation or duplicate package builder. A production selector may move only through that admitted transition; the release artifacts themselves remain unchanged.

Define rollback precisely before implementing a new command: selecting an older artifact for a fresh compatible deployment is distinct from recovering an in-progress transition and from rewinding state. The existing engine permits only the latter transition recovery that its recorded state allows. Any broader downgrade must prove state/protocol compatibility, preserve accepted work and receive its own reviewed plan. No generic automatic downgrade is proposed.

The app continues to use its own version/tag namespace, native qualification, signing/notarization, DMG receiving and visual acceptance. Runtime-only release production must not invoke app DMG packaging. Retain mandatory shared protocol integration tests where the changed behavior crosses products. Review any narrower PR scheduling as a separate workflow change: first define exact runtime/app/shared path ownership and preserve required-check behavior, then test those classifications. Do not simply suppress the current app failure or silently treat a mixed PR as runtime-only.

## Responsibilities using existing seats

| Responsibility | Existing accountable seat or mechanism |
| --- | --- |
| Product boundary, compatibility policy, sequencing and admissions | Principal, with elders reviewing this proposal and the Operator retaining the established authority decisions. |
| Runtime implementation, manifests, runtime gates and deployment/recovery correctness | Commissioned zeo-runtime stream work under Principal. |
| Swift client compatibility, app packaging, native and perceptual acceptance | Commissioned zeo-app work under Principal; Operator eyes remain the visual verdict. |
| Exact artifact production and receiving | Existing isolated workers and source-bound receipt workflow; a designated commissioned reviewer independently checks receiving evidence. |
| Signing and release publication | Existing admitted signer/publisher mechanisms, scoped to reviewed artifact bytes and release metadata. This proposal creates no credential or standing permission. |
| Production activation and recovery | Existing admitted bootstrap/cutover mechanisms and the exact target-specific approval. Neither an app release nor a runtime release publisher receives implicit service authority. |

## Decision and implementation checkpoints

The requested decision is to adopt independent runtime/app release identities with the three runtime stages above, while retaining explicit protocol and state compatibility obligations. A follow-on implementation should deliver: a stable immutable runtime release publication/receiving path; documented development versus production target custody; an explicit release-to-target deployment record and invocation; and qualified protocol/consumer evidence for the chosen production transition. Each has an observable output and can reuse existing code.

This proposal does not implement those gaps, assert final migration acceptance, create new staff or approve remote mutations. Preserve the actual failing app work and its records. The immediate already-commissioned runtime signing/pin preparation can proceed under its own finite admission, with the companion review supplying its exact inputs and limits.
