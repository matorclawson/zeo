**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** ACTIVE

# Distribution qualification packet

Review state: **PREPARED, NOT EXECUTED**. Principal owns isolated execution and acceptance. This packet exercises distribution construction and receiving checks; it does not publish, sign, notarize, create a version tag, or establish G20 receiving-machine acceptance.

## Frozen inputs

| Input | Binding |
| --- | --- |
| Product source | `72712c0edd4ea3cea70d6a48af1f1f9fe4049e51` |
| Source worktree | `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/go-only-retirement-simulation-20260911-v2` |
| Workflow | `.github/workflows/publish.yml`, SHA256 `0dce1d2903cfae693a32d19c8caad047cd7e2553c6b456b5721c9d954a1aa7f8`, Git blob `1311e3ae1d67c8e763b503f612582c8da1033345` |
| Qualified worker image | `sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a` |
| Plan | `/tmp/runtime-go-only-distribution-20260912-v1.json` |
| Plan SHA256 | `b1a2e216c4857b33377857b6614b986c936d97ca6f1effca0b24448a25ff9adc` |
| Qualification label | `v0.13.0-distribution-qualification-20260912` |
| Limits | Eight commands; longest 2,891 characters; timeout 5,400 seconds. This is within the existing 20-command/8,192-character/7,200-second bounds. |

The plan inherits the qualified Colima path/digest, `zeoci` profile and Woodpecker path/digest from `/tmp/runtime-go-only-full-gate-20260912-v1.json`. It pins the ba9 image and checks exact HEAD and workflow bytes before compilation. Any changed source fails the guard instead of silently receiving this packet's identity.

## Workflow reuse and explicit adaptations

The `Build portable runtime archives with source identity` literal shell is extracted unchanged from the frozen workflow. Its SHA256 is `2d20e55a01e5b58a580d315eeba155ef7d056eca6005f864f76cba9f72849f48`. It retains the actual command lists, cross-compilation order, link flags, embedded metadata assertions, manifest construction, distribution documentation, protected-controller separation, archive construction, content inspections and checksum manifest.

The receiving literal shell has exactly three platform substitutions: native archive basename, runtime manifest architecture assertion, and receipt platform change from Linux amd64 to Linux arm64. The qualified local worker is Linux arm64; attempting the workflow's amd64 executable there would require an unqualified emulation layer. The original receiving block SHA256 is `69ca12c2cd3d13f8f4beb31edd14dadf81712e93033aff128b26d0af083c6c84`; adapted block SHA256 is `9fa3664ff966e0ba8287c49f31eef6a4db6027d29c9184339372b10e9aca678c`.

The label is an explicit prerelease qualification label. No Git tag is created or assumed. The workflow's existing-tag validation, hosted checkout/setup actions, full `make verify` step and artifact upload/download actions are not claimed by this packet. `make build-go` prepares the actual artifact inspector; the unchanged distribution build shell then runs. Principal's separate full gate must qualify the same source. Dependency resolution uses the existing module lock with `GOFLAGS=-mod=readonly`.

For receiving, archives are copied from `dist` into `/tmp/zeo-distribution/receiving-workspace/received`, and the actual adapted receiving shell runs there. `GITHUB_WORKSPACE` points to that receiving workspace, while `RUNNER_TEMP` points to its separate receiving scratch area. This models transfer and checksum verification within one worker, not independent receipt from a published release.

## Expected artifacts and proofs

| Archive family | Targets | Required executable set |
| --- | --- | --- |
| Runtime | Linux amd64 and arm64 | `zeo`, `zeo-bootstrap`, `zeo-cutover`, `zeo-repo-check`, `zeo-app-support`, `zeo-release-support`, `zeo-archive-audit`, `zeo-org-governance`, `zeo-ci-guest` |
| Runtime | Darwin amd64 and arm64 | Same first eight names, with `zeo-native-runner` replacing `zeo-ci-guest` |
| Protected native controller | Darwin amd64 and arm64 | `zeo-native-controller`, `zeo-native-runner`; no runtime installer alias |

The independent audit requires exactly six archive filenames and exact member lists derived from these explicit sets, including metadata, documentation and aliases. Duplicate, missing or additional members fail comparison before extraction. Runtime archives must have `sow-lint -> zeo` and must not contain the protected controller.

All 40 packaged executable occurrences are checked against the manifest and their embedded source/platform identity. Every metadata digest and its source revision, clean-source bit, OS and architecture are checked. The two Darwin runtime archives must pass `package-input` and return the complete expected runtime executable set. A separate copied archive tree with deliberately modified metadata must fail with exit 1 and the metadata-digest refusal.

The actual receiving shell verifies checksums, native runtime identity, companion digests, alias identity, helper execution, readiness input and invalid transaction refusal. It creates a synthetic Git governance fixture and requires the received `zeo-org-governance` binary to accept the valid ruling and reject a numeric brief collision, checking the specific collision diagnostic. Both received protected controller manifests are inspected on Linux, and both must refuse admission to the runtime installer with the explicit-guest-provisioning diagnostic.

## Isolation and retained evidence

Root performs only directory preparation, source ownership transfer and installation of checksum-verified, read-only script files. All candidate builds, inspections and receiving commands run as `nobody`. The wrapper checks for unexpected host mounts, a Docker socket, host-home mount, credential environment variables, retired interpreter executables and a toolchain at the receiving PATH's standard locations. It requires Go 1.27.0 Linux arm64 and jq 1.6 from the qualified image. No dependency installation command or live provider operation is added.

The worker stores small records under `build/distribution-qualification`: exact members, manifests, metadata-tamper refusal, archive summary, mount evidence, scripts and the receiving evidence directory. The log prints archive digests, all six manifests, the governance positive/negative results, the receiving receipt and evidence file hashes. Archives remain in the isolated workspace's `dist`; this packet does not export or publish their bytes. Normal controller log/receipt retention remains required, including any failed result.

Script material is embedded in the plan, so the four `/tmp` shell files are readable review aids, not runtime host-mounted dependencies:

| Script | Local review path | SHA256 |
| --- | --- | --- |
| Build | `/tmp/runtime-go-only-distribution-build-20260912-v1.sh` | `2d20e55a01e5b58a580d315eeba155ef7d056eca6005f864f76cba9f72849f48` |
| Receive | `/tmp/runtime-go-only-distribution-receive-20260912-v1.sh` | `9fa3664ff966e0ba8287c49f31eef6a4db6027d29c9184339372b10e9aca678c` |
| Additional audit | `/tmp/runtime-go-only-distribution-audit-20260912-v1.sh` | `132aad92cefe1beb8ab10afbf706f2b7dad9ecd0875177f939d94c3b851c4955` |
| Orchestration | `/tmp/runtime-go-only-distribution-orchestrate-20260912-v1.sh` | `e6ec2a3dae519f9a88e767b4b3630d085332c4ea63b9c54ef9cd8cc6e3fb9a21` |

Host work was limited to source reads, JSON construction, compression/hashing, shell syntax checking and review filing. All four decoded script payloads were compared with their review files, and the plan's command count, lengths and single-line constraints were checked. **No candidate build, test, archive inspection, receiving operation or plan execution has occurred in this preparation task.** Cross-platform byte inspection does not prove Darwin execution; a separate directory does not make the source checkout inaccessible elsewhere in the worker; this is not the prior chroot proof or G20.
