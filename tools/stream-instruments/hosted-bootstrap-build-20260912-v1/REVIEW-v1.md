**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** DRAFT — build and separate root-container execution pending

# Hosted bootstrap build-only payload v1

PROVES: Builds exact-source Go CLI and standalone overlaid test executables for a separate network-disabled root container, without running the root fixture in the network-enabled build venue.

PAID-FAILURE: The existing CI build container has a network interface and cannot satisfy the root fixture's explicit network-isolation boundary; ordinary `go test` would execute in the wrong venue.

proven-at: UNQUALIFIED — data construction and source review only; no host build or candidate execution.

| Input | Identity |
| --- | --- |
| Required source | `129d107e8040deba2ef50dcaa5c6d3871e25ed81` |
| Private fixture instrument commit | `b243eae69b13f92ef37da7c01e6391dea1dc5a23` |
| Fixture overlay SHA256 | `471721f62efc9001b5bc6019b5e8687850e52779cfa87a064212142871cd0e76` |
| Build script SHA256 | `ce45980b7450f0fa19b04a4f69336b804ef2922f809212ea245badabec9c27bf` |
| Build plan SHA256 | `978e1c50c875353e149c369ad5ffba7f067c0ae2baaae3965c6edb49e65ce647` |

`build-v1.sh` and `plan-v1.json` are byte-identical durable copies of `/tmp/runtime-go-only-hosted-bootstrap-build-v1.sh` and `/tmp/runtime-go-only-hosted-bootstrap-build-plan-v1.json`. The plan preserves the existing caller plan's Colima executable/hash, zeoci profile, worker executable/hash, pinned image and repository path. Its ten commands are at most 5,265 bytes each. The overlay and script are gzip/base64 data split into segments of at most 5,200 characters. Every decoded file is hash-checked before the nonroot build script runs. Host-side data-only decompression independently compared both payloads with the reviewed files. No embedded build command was executed on the host.

The Principal submits this plan through the already qualified controller with exact source `129d107e8040deba2ef50dcaa5c6d3871e25ed81`. The script additionally requires that HEAD and a clean worktree before building. It uses local Go 1.27.0, readonly module resolution, CGO disabled and Linux arm64. It calls `go build` for `./cmd/zeo` and **`go test -c`**, with the hash-bound overlay, for `./internal/cipolicygate`. It never executes either produced binary or any fixture test. The binary retains clean VCS metadata; no source archive is substituted for the build checkout.

## Build outputs

All outputs are under the ignored `build/hosted-bootstrap-qualification` directory. The final `hosted-bootstrap-payload.tar.gz` contains exactly:

- `zeo`, the actual Linux arm64 Go CLI.
- `cipolicygate-fixture.test`, the standalone test executable including the single private overlay.
- `source-checkout.tar.gz`, a clean source directory with its own real `.git` directory.
- `zeo-buildinfo.txt`, the CLI's Go build metadata.
- `build-manifest.json`, binding source, instrument, overlay, build-script and payload member hashes, and explicitly reporting `fixture_execution: NOT_RUN`.

The source directory is a fresh `file://` depth-one clone, with `--no-local --no-hardlinks`, detached at the exact required original commit. The temporary origin is removed. It is checked for no alternate object database, exact HEAD, one reachable history commit, clean state and a successful full strict fsck. The original commit OID and complete tracked tree are retained. Parent history is unnecessary for this test's Git identity/status guards; this is not a complete historical archive or a substitute for archive custody. A deterministic tar records root ownership for receiving inside the disposable container. No source symlinks occur in the pinned tracked tree, as inspected by `git ls-tree`; the Principal must still inspect the actual produced archive before extraction.

## Second-container execution, owned by Principal

The Principal verifies the build receipt and actual artifact hashes, then supplies the reviewed payload as **data** to a fresh throwaway container in the existing credential-free zeoci VM. The existing pinned Colima/daemon route creates that container with UID 0, `--network none`, no host mount, no container-engine socket, no credentials and the admitted image. These instructions do not create or start a Docker container and do not authorize a new host execution route.

Use a fresh directory such as `/run/hosted-bootstrap-inputs` inside that container. Inspect the payload allowlist and source archive, extract the payload there, verify its manifest member hashes, then extract `source-checkout.tar.gz` there. Require exact source HEAD and clean state after extraction. Both tar archives were constructed with root ownership; there is no permission workaround or ignored unsafe Git ownership check.

Create `/run/zeo-hosted-bootstrap-source-v1` with the exact source plus one newline **inside the admitted container**. `/etc/zeo`, `/usr/local/lib/zeo-ci-policy` and `/run/zeo-hosted-bootstrap-qualification-v1` must still be absent. Set the actual received zeo hash from the verified build manifest, never from an unverified label. From `/run/hosted-bootstrap-inputs/source/internal/cipolicygate`, execute the supplied test binary directly:

```sh
ZEO_HOSTED_BOOTSTRAP_ISOLATED=disposable-root-container-v1 \
ZEO_HOSTED_BOOTSTRAP_CANDIDATE=/run/hosted-bootstrap-inputs/zeo \
ZEO_HOSTED_BOOTSTRAP_CANDIDATE_SHA256="$VERIFIED_ZEO_SHA256" \
/run/hosted-bootstrap-inputs/cipolicygate-fixture.test \
  -test.run '^TestHostedBootstrapGeneratedShellAndRootCLIQualification$' \
  -test.count=1 -test.v
```

No Go dependency fetch, compile or module resolution is needed in the second container. To obtain framed JSON using the already-pinned image's local Go tool, replace the direct executable invocation with `GOTOOLCHAIN=local go tool test2json -p github.com/zeroemployeeorg/zero-employee/internal/cipolicygate -t /run/hosted-bootstrap-inputs/cipolicygate-fixture.test -test.run '^TestHostedBootstrapGeneratedShellAndRootCLIQualification$' -test.count=1 -test.v=test2json`, preserving the three fixture environment values. This invokes only the supplied test executable and the pre-existing local `test2json` tool; it does not build candidate source.

The outer command's exit must be preserved. Require one actual named test run/pass, no skips/failures, and the explicit log's `provider_calls=0` and `privilege_transition=NOT_QUALIFIED`. Generated install/bootstrap shell hashes and actual candidate hash are logged. Bind the second container's image/configuration, delivered artifact hashes, exact source and full execution log in a separate receipt. Discard the entire container afterward. Do not extract the synthetic authority files into production or confuse this with real hosted sudo, download-action transport or live controller acceptance.
