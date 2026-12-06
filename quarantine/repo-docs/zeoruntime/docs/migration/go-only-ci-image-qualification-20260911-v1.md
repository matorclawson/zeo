**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HELD

# Go CI image qualification

This is an execution plan and boundary finding, not an image qualification receipt. No image was built, no VM configuration was changed, and no candidate executable ran on the host during this review. Root owns execution and any promotion of a newly qualified controller.

The current accepted route cannot build the proposed image. It can run a frozen candidate in an already installed, explicitly approved image. Building a new image and installing the new guest helper require a separately reviewed trusted-controller operation before the execution phase below is reachable. Mounting the Docker socket into the candidate is not an alternative.

## Ground and immutable inputs

Reviewed integration source: `b823b0181d0653b658720aebd4138fa0ae1024fa`, especially `internal/bootstraptools/workers.go`, `toolchain.go`, `internal/localci/model.go`, `runner.go`, `retirement.go`, and `cmd/zeo-ci-guest/main.go`. Root continued integrating during this review; qualification must freeze its actual final candidate revision, not assume this inspected revision is the release.

| Input | Exact reference |
|---|---|
| Accepted host controller | `/Users/rodbot/.local/share/zeo/runtime-operating-20260909/bin/zeo-35b7d99` |
| Controller SHA-256 | `c26a4b58fd4cd609c355f64199dc9916fee1abfaa72dcd9515b6f3091c558c48` |
| Accepted controller source | `35b7d99` |
| Dedicated Colima executable | `/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima` |
| Colima SHA-256 | `55278419bd4288e4ab11eb30be13f5e655f3886c0979b68e435df910dbc9bbdf` |
| Existing VM profile | `zeoci` |
| Existing worker binary | `.local/bin/woodpecker-cli` in the guest home |
| Worker SHA-256 | `576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6` |
| Existing approved worker and tool donor | `sha256:93d0d69b1ca8d0aaca00014f76c4b721b503b50e17ca674bfaa5ce27fadcdd64` |
| Proposed Go base | `golang:1.27.0-bookworm@sha256:ded31c68586d2e49e760acc2e65a884b23d032e9bbbed0ae0c55abd3fcaf4452` |
| Measured tool manifest | `internal/bootstraptools/manifests/ci-tools-linux-arm64-20260911-v1.json` |
| Manifest SHA-256 | `bd01b6b056ce6e48e442be1ffb0b2b983bf4532ad57e3e1a3bfed856860ec37b` |
| Existing plan specimen | `/tmp/runtime-go-only-ci-integration-20260911-v2.json` |
| Controller receipt root | `/Users/rodbot/.local/share/zeo/go-only-migration-20260911/local-ci/requests` |

The manifest's source measurement is request `6f57810508c758bf449082510fe790b2a668757e7c5ffe97e70f871a2f1cb290`, source `515b41e81ce7c859461518e6d8cae0bb44f1f599`, output SHA-256 `42ac31cae1e5fefd941ca224c55aedd72b4fbfa6bb40fc483fb34577aa973cdf`. It records gh 2.23.0, jq 1.6, and seven executable/library hashes. Source closure measurements do not prove the destination image builds or runs.

## Precisely missing prerequisites

1. Accepted `35b7d99:cmd/zeo/ci_local.go` exposes install, prepare, run, recover, retire and receipt operations, but no image-build operation. `35b7d99:internal/localci/runner.go` constructs the workflow itself, mounts only the frozen job's work directory into the candidate, and checks that `/var/run/docker.sock` is absent. Its guest controller can inspect an existing image; candidate commands cannot use its Docker API.
2. `internal/bootstraptools` and `scripts/bootstrap-isolated-ci-v3.sh` do not exist at accepted revision `35b7d99`. That revision's `scripts/bootstrap-isolated-ci-v2.sh` constructs the previous image with Python, uv and unpinned apt installation. Re-running it cannot qualify the new Go image. Its existence also does not authorize a modified bootstrap script or candidate `zeo-bootstrap` on the host.
3. Root reports no pinned, approved Docker build controller or credential-free Docker configuration for this new build. No digest or approval is invented here. A new build route must be reviewed with its executable identity, narrow operation, explicit Docker endpoint, environment, context bytes and artifact pins before it can be used.
4. Accepted `35b7d99:internal/localci/model.go` has no `guest_helper_binary` or `guest_helper_sha256`. Its `cmd/zeo/delivery.go:readSingleJSON` uses `DisallowUnknownFields`. Installing the new helper-bearing executor JSON into that controller therefore fails; removing the fields would silently lose the new retirement contract. Image-only qualification can use an explicitly named legacy-shape plan, but complete helper integration requires promotion of a reviewed helper-aware controller.
5. The final source tree has not yet been established as Python-free in this document. Image and source qualification must use the final frozen Go-only candidate after the archive/removal gate, with its own exact head/base/request/receipt. Current mixed-source test receipts are not that evidence.

These are missing execution preconditions, not a request to weaken isolation or add dependencies. Root can continue ordinary frozen Go tests in the already approved image while addressing them.

## Trusted build phase, after explicit route qualification

The reviewed build operation must do the following outside the candidate container. These are requirements for root's trusted route, not commands authorized by this document to execute on the host.

1. Reverify controller and Colima executable bytes. Use only the dedicated `zeoci` profile. Preserve `--mount none`, no SSH-agent forwarding, no context activation, no business-VM changes. Verify no `/Users`, shared host filesystems, or SSH agent appear in the guest. Keep Docker's API accessible only to the trusted guest/controller boundary.
2. Use an owned, private, exclusively created build directory and an explicit empty/private Docker configuration. Freeze the environment so Docker cannot invoke host credential helpers, use registry credentials, inherit `DOCKER_HOST`, or select an ambient context. Pin and record the actual Docker executable and engine/build backend used. The supplied Docker path in candidate `CIOptions` is merely canonical-path validated; that is not an executable provenance proof.
3. Freeze a build-context manifest containing only the reviewed generated Dockerfile and the three pinned debs listed in `CIArtifacts`. Record every byte digest and the final context/archive digest. No source checkout, home directory, credentials, SSH socket or Docker socket may enter the build context. Fetch only the already enumerated fixed artifacts over HTTPS and check their current committed SHA-256 values before adding them.
4. Verify the local approved donor image and pinned Go base, including Linux arm64 selection. Do not silently resolve a moving tag or fetch an alternate donor. The current generated first stage is `FROM sha256:93d0... AS approved_tools`; acceptance of a local image ID depends on the actual Docker builder. If it resolves as a registry name or fails, stop and revise the versioned implementation for explicit local-image binding. Do not silently rewrite the generated Dockerfile during qualification.
5. Build the exact context with `--network=none` for build steps, no secret/SSH/build-context mounts, and capture the full controller-owned build log. The Dockerfile must materialize the seven measured donor files with `cp -L`, verify each digest before copying, and verify the same target digests afterwards. It must run gh and jq, install the three fixed debs, and check tmux 3.3a and package versions. Preserve the complete log, including any compiler, linker, package, or shell failure.
6. Record the resulting full content image ID from daemon inspection, platform, image configuration, history, Dockerfile/context digests and donor/base identities. A build tag such as `zeo-ci-toolchain:v4` is only a temporary locator. All subsequent runs select the measured `sha256:` ID. Do not replace an installed executor plan or switch running jobs during this qualification.

The Go base has not been proved free of Python. Removing the explicit Python layer does not establish that fact. If inventory finds an interpreter or Python runtime package, the proposed image fails this qualification; change the image implementation and repeat build and execution with new provenance.

## Socket-free exact-image qualification

Once root approves the separately built image for this bounded run, create a new immutable plan, for example `runtime-go-only-image-qual-20260911-v1`, from the existing plan specimen. Keep its repository, canonical repository path, Colima reference, profile, worker path and worker digest. Set `image` to the newly measured full image ID, `check_name` to `ci/zeo/runtime-image-qualification`, and timeout to 7200 seconds. Root must supply actual image/head/base values; this document intentionally supplies no fabricated JSON plan with placeholder hashes.

Use the accepted controller's existing operations, with the real new plan file and captured request ID:

```sh
"$qualification_controller" ci local install --runtime-root "$qualification_runtime_root" --file "$qualification_plan_file"
"$qualification_controller" ci local prepare --runtime-root "$qualification_runtime_root" --plan runtime-go-only-image-qual-20260911-v1 --head "$qualification_head" --base "$qualification_base" --generation imagequal1
"$qualification_controller" ci local run --runtime-root "$qualification_runtime_root" --id "$qualification_request_id"
"$qualification_controller" ci local receipt --runtime-root "$qualification_runtime_root" --id "$qualification_request_id"
```

These variable names refer to explicitly verified values recorded with the run. `prepare` requires the configured checkout to be clean at the exact head and its base to satisfy the accepted controller's ancestry contract. Do not publish this qualification as the release check until the complete gate has passed. On UNKNOWN outcome, use existing recovery; do not silently rerun the same request.

The plan may contain at most 20 scalar commands, each at most 8192 bytes and without embedded newlines. Use one scalar per item below, combining its shell operations with `set -eu` and `&&` as appropriate. This list leaves room for root's actual final gate flags without exceeding that contract:

1. Verify `uname -m` is `aarch64`, no `/Users`, no Docker socket, no `SSH_AUTH_SOCK`, no Docker endpoint variables, and no nonempty forge-token or receipt-key variables. Test for presence; never print environment values. Record `/proc/self/mountinfo` only after reviewing it for the expected isolated paths. Mount evidence must show only the frozen work directory, not its parent job, host or controller state.
2. Execute `go version`, `git --version`, `gh --version`, `jq --version` and `tmux -V`; require the expected versions. A mere `command -v` is insufficient.
3. Run `sha256sum -c` against all seven literal target/digest entries from the approved manifest. Run `ldd /usr/bin/gh`, `ldd /usr/bin/jq` and `ldd /usr/bin/tmux`; fail on missing dependencies. Keep all output, not only success markers. Do not accept changed libc/loader bytes just because the command starts.
4. Probe all of `python`, `python2`, `python3`, `pypy`, `pypy3`, `uv`, and `uvx` with `command -v`; finding one is failure. Inspect installed dpkg packages for Python/PyPy runtimes, and the image's `/usr`, `/opt`, `/bin`, `/sbin`, `/lib`, `/lib64` trees for interpreter binaries and `libpython` shared libraries. Record the complete package inventory and the matches. Inventory only actual image paths before adding any qualification artifact. A Go source/example filename alone is not an interpreter dependency; any match must have a documented disposition rather than an ignored negative check.
5. Verify the checked-out exact commit and a clean tracked tree. Use `git ls-files -z` with a NUL-safe classifier for prohibited source paths, including `.py`, `.pyi`, `.pyc`, `.pyo`, interpreter packaging manifests, uv/poetry locks and retired Python launchers. Run the final repository's actual Go-only source gate. The final image claim cannot rely on deleting Python from the candidate during the test.
6. Create a private fixture home/cache under `/tmp`, grant the existing `nobody` identity ownership only of that fixture and `/woodpecker/src`, and run candidate build/test commands as that non-root identity. Explicitly set HOME, GOCACHE and GOMODCACHE to those fixture paths. Do not install tools or use an application account's home.
7. In that unprivileged context, run the final `make verify` gate and `go test -count=1 ./...` only where the final Makefile does not already cover the same full tests. Required focused coverage includes `internal/bootstraptools`, `internal/localci`, `internal/guestcleanup`, `internal/relay` and `internal/service`, including subprocess projection concurrency. Inspect the full output and count every nonzero result; do not hide failures behind a pipeline or a success marker.
8. Build `cmd/zeo`, `cmd/zeo-bootstrap` and `cmd/zeo-ci-guest` using the accepted pinned Go compiler, `-trimpath`, `-buildvcs=true`, and a fixture output directory outside the source tree. Record `sha256sum` and `go version -m` for each. Require the intended command package, exact frozen VCS revision and `vcs.modified=false`. The helper must be Linux arm64. Candidate binaries execute only inside this isolated job.
9. Exercise a valid read-only Go CLI operation against an owned local fixture, and the Go sow-lint alias against a valid committed/fixture document. The invocation must reach the migrated Go implementation with no interpreter available. Record expected output and status, not just executable presence. Exercise `zeo-bootstrap` argument/refusal behavior without `--apply`; do not let candidate bootstrap call Docker or Colima.
10. Run the guest helper's refusal path inside the socket-free candidate: invalid arguments must return its documented nonzero status, and a valid-shaped request without verified owned retirement evidence must refuse without deleting a sibling sentinel. This proves argument/evidence handling only. Do not present it as proof of real guest cleanup, which intentionally needs the trusted Docker inventory boundary.

The accepted controller owns workflow JSON, frozen source bundle, request, log and signed terminal receipt. Capture the exact plan digest, request source digest, head/base, image ID, worker hash, full log digest/length and verified receipt state. A PASSED receipt with exit code 0 is necessary; independently review the behavioral outputs and inventory before declaring the image qualified.

## Pinned guest helper and complete retirement proof

This is a separate trusted-boundary check after a helper-aware controller and installation route have been reviewed and pinned. Existing `zeo-35b7d99` cannot supply it.

* Transfer the built helper as an artifact through the reviewed controller route, never by mounting a candidate checkout into the controller. Independently hash the received bytes and retain the exact command-package/VCS metadata from the isolated build receipt. A candidate's printed hash alone is insufficient for installation.
* Install exclusively at `<actual-canonical-guest-home>/.local/lib/zeo-ci-guest/<measured-sha256>/zeo-ci-guest`. Require owned private directories, a regular nonsymlink executable, and matching bytes. Replay of the identical pin may succeed; a partial install, conflicting file or different bytes must refuse. Do not create a mutable helper alias.
* Record the actual absolute path and digest in both the generated executor receipt and a new helper-aware localci plan as `guest_helper_binary` and `guest_helper_sha256`. Validate and read back the installed plan. Neither field is optional for new retirement. Preserve legacy plan/receipt bytes and do not rewrite them to insert pins.
* Reverify the installed helper through an open descriptor and execute the same descriptor, matching `retireGuestScript` in `internal/localci/retirement.go`. Prove a wrong digest or symlink refuses before execution. The helper must remain outside every `zeo-ci-jobs` path component.
* Use a fresh qualification-owned completed job with a signed terminal receipt and matching source bundle/outcome. Verify Docker mount inventory before removal, and refuse a live container mount overlapping the candidate job or any descendant. Never point the test at another actor's job. Execute retirement through the helper-aware controller, prove the exact job is removed, its sibling sentinel and host request/log/receipt remain, and idempotent replay succeeds. Capture the retirement record bound to the verified receipt digest.
* Because the helper legitimately queries Docker on the trusted guest side, this operation must not be moved into an ordinary candidate container or enabled by mounting a socket into one. Container-only helper unit/refusal tests do not establish this integration.

Qualification is complete only when the actual new image build, exact-image socket-free Go gate, artifact readback, pinned helper installation and real scoped retirement all have their respective evidence. Until the missing trusted build/controller prerequisites are supplied, the accurate status is HELD with code and tests present; it is not a Python-free CI deployment.
