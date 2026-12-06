**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** ACTIVE

# Go CI image qualification: authorized narrow guest build route

This source-contract review corrects the approval interpretation in [v1](go-only-ci-image-qualification-20260911-v1.md). The Operator already authorized full implementation; Principal explicitly accepted this bounded route during the review. An absent image-build verb or prior build receipt is work to complete, not a requirement to ask the Operator again. Image construction, image qualification and helper-aware controller promotion remain distinct evidence-producing steps. This review performed no runtime mutation or candidate execution.

## Ruling boundary and disposition

The reviewed authoritative files are `ruling/RULING-435-destructive-host-commands-in-tests.md` and `ruling/RULING-437-receipt-gated-publisher-separating-validation.md` in Principal's org worktree. RULING-435 §0 requires destructive behavioral proof inside the disposable guest under its production identity. Section 4 forbids host process/account/filesystem destruction and substituting the Operator's identity into guest templates. Section 6 holds host tests and live recovery actions. This route runs no candidate on the host, sends no host signal, changes no account, starts/restarts no VM and touches no live runtime service.

RULING-437 §1 separates a credential-free validating worker from a credentialed publisher that runs only trusted publication code. Sections 2–4 retain exact-source signed receipts and the existing publication checks; §5 grants no live transition or native custody. A Dockerfile evaluated in credential-free build containers in the existing isolated VM satisfies this execution boundary when its controller and inputs are qualified as below. Nothing here changes the publisher or permits candidate hooks/builds beside forge credentials.

The route is therefore **permissible under the existing directive**. Principal may measure and pin the existing guest Docker client, review a fixed data context, issue the finite build command through accepted Colima, and qualify the resulting image using accepted localci. There is no need to execute candidate `zeo-bootstrap --apply` on the host or to expose Docker inside the candidate. Missing measurements must be obtained; failures must be repaired and requalified, not converted into another inferred approval requirement.

## Inspected implementation and measured custody

Accepted `35b7d99:internal/localci/runner.go` provides the relevant boundary: `vmCommand` passes only PATH, HOME and LC_ALL to pinned Colima; `executeWoodpecker` verifies the worker/image and gives the container only `job/work`; the host owns its log and signed receipt. Its workflow checks absence of the container Docker socket. Accepted `model.go` accepts only `zeoci`, the pinned worker, a content image ID and bounded scalar commands. It does not expose image construction. That absent convenience operation does not prohibit a separately reviewed finite guest command.

Current generation was reviewed in `internal/bootstraptools/toolchain.go` and `workers.go`. `ToolchainDockerfile` derives the Dockerfile from the pinned donor and measured seven-file closure. `CIArtifacts` provides the three pinned deb URLs and hashes. `BootstrapCI` computes this Dockerfile but does not emit it during preview; apply mixes data generation with provisioning, helper installation and Docker calls. Calling apply is unnecessary for this qualification. Principal's selected generation source is `108e8c10b99f72d563f597c58bd08e80e042e724`, with a passing full isolated gate reported by Principal.

| Boundary input | Observed identity |
|---|---|
| Accepted controller | `zeo-35b7d99`, SHA-256 `c26a4b58fd4cd609c355f64199dc9916fee1abfaa72dcd9515b6f3091c558c48` |
| Dedicated Colima | SHA-256 `55278419bd4288e4ab11eb30be13f5e655f3886c0979b68e435df910dbc9bbdf`; existing profile `zeoci` |
| Guest Docker client | `/usr/bin/docker`, root:root 0755 regular file, SHA-256 `9d8163c26d97f7a12c1fcd091204aa9528f82aab395a9a49ba6f533e8380218e` |
| Client/server | Docker 29.5.2, API 1.54, client revision `79eb04c`, server revision `568f755`, Linux arm64 |
| Daemon | ID `56b05758-89a0-4109-9726-698b96c0d5ee`, Ubuntu 24.04.4 LTS, overlayfs |
| Runtime components | containerd 2.2.4, runc 1.3.5 |
| Socket | `/var/run/docker.sock`, root:docker 0660, accessed only by trusted guest control |
| Guest user | uid 501, gid 1000, Docker group 991; these are guest identities, never host-substituted test identities |
| Donor | `sha256:93d0d69b1ca8d0aaca00014f76c4b721b503b50e17ca674bfaa5ce27fadcdd64`, present locally, Linux arm64 |
| Go base | `golang:1.27.0-bookworm@sha256:ded31c68586d2e49e760acc2e65a884b23d032e9bbbed0ae0c55abd3fcaf4452`, present locally, Linux arm64 |
| Retained-tool manifest | `ci-tools-linux-arm64-20260911-v1.json`, SHA-256 `bd01b6b056ce6e48e442be1ffb0b2b983bf4532ad57e3e1a3bfed856860ec37b` |

Principal performed the read-only measurements. This review read `/tmp/zeo-ci-image-measure-v1.log` directly; SHA-256 is `c4ebc77a3f3044491a02767abc4758760cfd7f32a2ea8a9ccf0a7a667a03c83c`. That log contains client/server identities, daemon identity, both local image inspections and successful legacy build help. Preserve it in the durable qualification evidence directory before treating the temporary path as a handover record. A reported version is not a daemon executable digest; retain executable/hash and daemon configuration custody evidence where accessible, without printing secret-bearing configuration or process environments.

**Correction to v1's `/Users` inference:** Principal's decomposed measurement found a guest-local `/Users`, root:root 0755, backed by the guest's `/dev/vda1` ext4 root filesystem, with local `/Users/rodbot/code` directories. It was neither a symlink nor a shared mount. The SSH-agent, shared-mount and forge-environment checks each returned exit 0. Mere path presence does not establish host exposure. The actual boundary is no host shared mount, no agent forwarding, no credentials and no candidate access to guest control. Keep the existing container `/Users` absence assertion. Do not delete or repurpose unexplained guest-local directories to make a proxy green.

## Docker backend and the raw local donor ID

The measured client supports the legacy build flags `--network`, `--force-rm`, `--platform` and `--iidfile` with `DOCKER_BUILDKIT=0`; the deprecation warning does not constitute failure. Docker documents that this setting selects the legacy backend. `--network=none` controls build-step networking, not image retrieval. Pinning and locally checking both base images therefore remains necessary. [Docker build reference](https://docs.docker.com/reference/cli/docker/image/build/)

The existing generator begins with the literal `FROM sha256:93d0... AS approved_tools`. This must remain unchanged for its qualification. Primary Moby v28.5.1 source passes the FROM value through `getFromImage` to image lookup; `GetImageAndReleasableLayer` tries local lookup before pulling; `GetImage` resolves a digested reference directly in the local image store. That is source evidence for the legacy mechanism, not proof that the measured 29.5.2 daemon behaves identically. The corresponding 29.5.2 source URLs were unavailable during review. [FROM dispatch](https://raw.githubusercontent.com/moby/moby/v28.5.1/builder/dockerfile/dispatchers.go), [legacy image lookup](https://raw.githubusercontent.com/moby/moby/v28.5.1/daemon/images/image_builder.go), [digest lookup](https://raw.githubusercontent.com/moby/moby/v28.5.1/daemon/images/image.go)

The decisive observation is the exact-context build on the measured backend: the first FROM must resolve the recorded local donor and its seven hash checks must pass. Use `--pull=false`, recheck local identities immediately beforehand, and retain the complete build output. A registry fallback, unsupported local-ID error or backend switch is a refusal. If a correction is needed, change the versioned generator implementation, regenerate from its new frozen source and repeat; never silently rewrite this generated Dockerfile or substitute a tag. No unpinned Buildx plugin is introduced by this route.

## Generate and review only data inside the accepted job

Principal's bounded generation instrument belongs in an ignored `build/` directory of the accepted job and imports the frozen implementation's `ToolchainDockerfile`, `CIArtifacts` and `DownloadHTTPS`. Its exact source bytes/hash and command must be in the immutable plan or retained with that plan's digest. It calls the real generator and downloader, not a handwritten reconstruction of the Dockerfile. It does not call `BootstrapCI` apply, Colima, Docker or any controller API. Assert the checkout's exact head and clean tracked state before and after generation.

Run this instrument unprivileged in the existing approved socket-free candidate. Produce exactly these four context files, with the inventory/manifest beside the context rather than included in it:

1. `Dockerfile`, the exact return value of `ToolchainDockerfile` for the pinned manifest.
2. `debs/libevent-core-2.1-7_2.1.12-stable-8_arm64.deb`, SHA-256 `b2ffdb6e02105a89fb1f306a6736be3cd302cdb225dc6d48f2e623baaf123efe`.
3. `debs/libutempter0_1.2.1-3_arm64.deb`, SHA-256 `7e637ec93daa487f5729640da48a059f4c960dbf6d56d53a711e3200e0b8b4b7`.
4. `debs/tmux_3.3a-3_arm64.deb`, SHA-256 `bbf91233312841253fb0c79c28d28d08680d23056674b4499aac14bd4831ac28`.

The manifest records generator source hash, frozen candidate head, plan/request/receipt identity, tool manifest hash, each context filename/type/size/hash, and exact context archive hash. Verify the successful accepted-controller receipt and its full log. Candidate-produced hashes are claims until the trusted receiver independently checks the transferred bytes.

After the job has a terminal receipt, transfer only these named data artifacts through pinned Colima. Assert every source parent is canonical, nonsymlink and beneath that exact job's work directory; require regular nonsymlink files and bounded sizes. Open and hash the bytes actually transferred. Never source a candidate script, evaluate candidate text as shell, follow an output symlink into the guest home, or extract an unvalidated archive onto the host. If an archive is used, reject duplicate/absolute/traversing names, links, devices, unexpected entries and size overflow before extraction. A four-file allowlist is smaller than a general source-export capability.

The trusted receiver independently reviews the Dockerfile and verifies all four data hashes. Require the known two FROM identities, only the generated local COPY/RUN operations, no syntax frontend, remote ADD, secret/SSH mounts, build arguments, external named contexts or additional executable input. Inspect inherited image configuration for unexpected ONBUILD triggers, credential-bearing environment, custom shell/user or volumes before approving the build. Retain a byte-identical private context copy with the final reviewed digest; do not build directly from mutable job output.

## Narrow trusted guest build command

Use only the already-running `zeoci` guest through the pinned Colima executable and accepted PATH/HOME/LC_ALL environment projection. Create a new exclusively owned private qualification directory outside all `zeo-ci-jobs` paths. Put the independently verified four-file context beneath it. Create separate mode-0700 `home`, `empty-path` and `docker-config` directories and an exclusive mode-0600 `docker-config/config.json` containing exactly `{}`. Do not reuse the guest's ambient Docker configuration.

An empty config alone is insufficient evidence that credential helpers cannot run: Docker can select helper programs available through PATH. This command clears inherited variables, gives Docker a fresh HOME/config and a private empty PATH, and forces the measured legacy backend. The explicit guest Unix endpoint avoids ambient Docker contexts. [Docker CLI configuration](https://docs.docker.com/reference/cli/docker/), [credential helper behavior](https://docs.docker.com/reference/cli/docker/login/)

The following is the finite **guest-side** invocation, after the directory, input and executable checks above. `qualification_dir` is the newly created canonical private guest directory, not an arbitrary caller path. The build tag includes its unique review identifier. No command below ran during this review.

```sh
set -eu
test ! -L /usr/bin/docker
exec 3</usr/bin/docker
test "$(sha256sum /proc/self/fd/3 | cut -d ' ' -f1)" = 9d8163c26d97f7a12c1fcd091204aa9528f82aab395a9a49ba6f533e8380218e
env -i HOME="$qualification_dir/home" PATH="$qualification_dir/empty-path" LC_ALL=C \
  DOCKER_CONFIG="$qualification_dir/docker-config" DOCKER_BUILDKIT=0 \
  /proc/self/fd/3 --config "$qualification_dir/docker-config" \
  --host unix:///var/run/docker.sock build \
  --pull=false --network=none --platform=linux/arm64 --no-cache --force-rm \
  --iidfile "$qualification_dir/image-id" \
  --tag "$qualification_tag" "$qualification_dir/context"
```

Use the same pinned descriptor/environment for the preceding base inspections and subsequent image inspection. Capture the build command's actual exit code and entire output in a controller-owned log; a tee success must not hide build failure. Refuse an existing image-id output or context mismatch. Do not run prune, stop, restart, tag replacement, VM provisioning, account mutation or generic cleanup. The builder's `--force-rm` cleans its own intermediate containers; it does not authorize touching another job.

On success, independently inspect the iidfile's image and record full content ID, platform, configuration/history, donor/base IDs, backend/client identities, context digest and build-log digest/length. The private build tag remains a locator; new plans use only the recorded full `sha256:` ID. A successful image build is not yet evidence of a Python-free executable gate.

## Exact-image gate and helper-aware controller acceptance

Use accepted `zeo-35b7d99` to install a new legacy-shape image-qualification plan and prepare/run/verify its exact request. Keep the accepted worker and custody fields; change only reviewed plan identity, image, bounded commands and timeout. Retain every image inventory, tool/library hash/version check, unprivileged execution check and full gate from v1. Source/archive retirement and image Python inventory remain actual tests. A mixed-source passing gate is not relabeled as the final Python-free source gate.

For helper integration, `35b7d99` cannot parse the new helper fields, while current `internal/localci/model.go` validates them and `retirement.go` opens, hashes and executes the pinned helper descriptor. Do not strip fields, alter old plans/receipts, or use the old interpreter-based retirement route as proof of the new helper.

Principal can qualify and accept a specific helper-aware controller under the existing implementation directive. Build that exact source in isolation, retain the required full passing receipt, cross-build the Darwin controller and Linux arm64 helper with clean VCS metadata, and independently verify transferred executable hashes and command identities. Source review must cover the controller changes and the narrowly allowed `ci local` operations. Record acceptance of the specific digest before it executes as trusted control; merely building a candidate or receiving a green unit test does not promote it automatically. This is Principal's remaining execution work, not a new Operator approval request.

Install the helper at its private content-addressed guest path, qualify malformed digest/symlink refusal, and use a new qualification-owned job to prove receipt-bound retirement, live mount-overlap refusal, sibling preservation and replay. Keep host receipts, logs and source bundles. Restrict controller acceptance to this CI work; it does not activate a daemon, publish a release, grant forge credentials or replace the RULING-437 publisher. Publication still follows its accepted exact-source required-gate receipt path.

## Required completion evidence

The completion record must include the received context and data manifest, accepted generation receipt, independent four-file hashes, guest custody/client/backend measurements, full image build log and image ID, exact-image signed gate receipt with Python inventory, accepted controller/helper artifact identities, installed helper readback and real scoped retirement evidence. Until those observations exist, the correct state is **authorized implementation in progress, qualification pending**. There is no missing human permission inferred solely from a receipt that this work is supposed to produce.
