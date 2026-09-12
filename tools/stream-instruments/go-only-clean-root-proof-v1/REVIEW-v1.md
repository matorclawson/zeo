**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HELD

# Clean Linux root foreground daemon qualification packet

This is a private org proof instrument commissioned by the Principal to resolve
G05's missing real daemon observation. It is not a public runtime command or
release companion. The earlier chroot proof at product `108e8c10` passed offline
commands but reported daemon NOT_QUALIFIED because procfs was absent. This packet
uses real procfs supplied by Docker inside a new scratch container in the existing
admitted `zeoci` guest. Neither chroot nor mount-table shape attests the VM;
the pinned Colima/Docker transport and inspected container establish the venue.

No host build, candidate execution, guest action or publication occurred while
authoring this packet. Static Go formatting, shell syntax and diff checks passed.
The instrument remains UNPROVEN until the actual isolated build and guest run
succeed with complete retained outputs. Parent owns source/artifact admission,
execution and acceptance. An error is a refusal, never a reason to add a broad
capability or substitute the host.

## Source and build custody

All source is in this directory, under the doctrine's private instrument home.
The Go module uses only the standard library. Literal sources:

| File | SHA-256 |
|---|---|
| `go.mod` | `f481092afe235a73c7702eeb8d560ab0c7ea1c4498cd1cdac7f121f14a054889` |
| `main_linux.go` | `11eec45fbec4323517b893959648ed8b7d352b61c86a14a66c5d305070be1956` |
| `main_linux_test.go` | `1eb2c25f7b28c9d538c08591f06d532f7667a638c83877d8e5fe5990f879d34a` |
| `main_other.go` | `7471f7561722557b476000fe5a04a1449ed9a8a2d8319264dc3c2c58a2b85994` |
| `clean-root-daemon-guest-v1.sh` | `13b208af48c54954466260818d3ee12ee1c0901d0a84d8ac9ca7403505f1b86c` |

The four module/source files were packaged at
`/tmp/zeo-clean-root-proof-source-v1.tar.gz`, 6,741 bytes, SHA-256
`d692bcec4e7ab43284df77b6673f32d35e995ff65df9dfff1fb863bc38d2b712`.
Preserve these exact bytes in the private CI evidence root. Base64 is about 9 KB;
use two literal append chunks of at most 6,000 encoded bytes in separate plan
commands, then decode once, verify the archive hash, list the four allowed paths,
and extract into a fresh private directory inside the isolated worker. Do not
place this module in the product tree or rely on an unpinned external URL.

The independently reviewed plan must bind both the product source SHA and this
private source archive digest. Inside the admitted worker, run these commands
from the extracted module with `GOPROXY=off GOSUMDB=off GOTOOLCHAIN=local` and
the admitted Go 1.27.0 toolchain:

```sh
go test -count=1 -race ./...
CGO_ENABLED=0 GOOS=linux GOARCH=arm64 go build -trimpath -buildvcs=false \
  -ldflags '-X main.proofSourceDigest=d692bcec4e7ab43284df77b6673f32d35e995ff65df9dfff1fb863bc38d2b712' \
  -o /qualification-output/proof .
go version -m /qualification-output/proof
sha256sum /qualification-output/proof
```

The tests independently assert public big-endian frame bytes, malformed/oversize
refusal and bounded evidence truncation. They do not run the daemon. Build or
obtain the Linux arm64 product `/zeo` from the exact separately admitted clean
product SHA with `CGO_ENABLED=0`, `-trimpath`, and `-buildvcs=true`. Require its
full gate receipt. A full product gate does not replace the private module tests
or bind a different source archive automatically.

Independently receive both ELF artifacts, hash their bytes outside the producing
worker, inspect their Go metadata without executing them, and record the exact
product/harness hashes before staging them in the guest. Product metadata must
identify `github.com/zeroemployeeorg/zero-employee/cmd/zeo`, the exact clean VCS
revision and Linux arm64/CGO=0. Harness metadata identifies
`zeo.local/qualification/clean-root-proof`; it binds its separate source archive
through `main.proofSourceDigest` and the independently admitted artifact digest.
It does not falsely claim to share the product's Git revision.

## Finite guest transport

Use the existing pinned Colima executable from the prior helper qualification,
profile `zeoci`, sanitized host environment, exact script bytes/hash, and the
literal action/argument vector. The new guest script does not accept arbitrary
commands or an arbitrary Docker endpoint. Its Docker executable, open descriptor,
daemon executable PID/hash and daemon ID are the measured values already used
in the helper proof. If any changed, return for new measured binding rather than
weakening the check.

First stage only the two received regular binaries as `zeo` and `proof` in a
fresh canonical owned mode-0700 guest directory of this form:
`/home/rodbot.guest/.local/lib/zeo-clean-root-receiver-<unique-run>`.
No source archive, shell, credential or package manager enters the receiver.
The script arguments are:

```text
ACTION GUEST_PROOF_ROOT RECEIVED_ZEO_SHA256 RECEIVED_PROOF_SHA256 PRODUCT_SOURCE_SHA PRIVATE_SOURCE_ARCHIVE_SHA256
```

Run `prepare`, inspect its complete output and container configuration, then
`run`, then `readback`. Parent must fill the measured artifact digests before
admitting the concrete invocation. There is no general Docker pass-through.

`prepare` builds a five-line scratch Dockerfile containing exactly the two
mode-0555, image-root-owned static executables and `/proof` as entry point. The
build has no network and runs no candidate. It creates one labelled container
with UID/GID 65532, network none, read-only root, all capabilities dropped,
no-new-privileges, 64-process/512-MiB/one-CPU bounds and fresh `/work` and `/tmp`
tmpfs mounts. No host bind, Docker socket, source tree or extra mount capability
is supplied. The daemon supplies genuine private `/proc`, `/sys` and minimal
`/dev` mounts through normal container setup.

An ordinary worker has no established permission to mount procfs itself, so this
route does not assume CAP_SYS_ADMIN or add it. Parent invokes the finite Docker
setup from the already admitted guest control venue. The harness checks PID 1,
actual UID/GID, zero effective capabilities, procfs type, `/proc/1/exe`, payload
allowlist and fresh work area before spawning the product. These local guards
complement the external container/transport evidence; they are not VM attestation.

`run` only starts the exact created container after identity/configuration checks.
It refuses a previously started container and requires stopped/exit-0 afterward.
`readback` retains and prints the stopped container's inspect data and full logs.
There is deliberately no removal, prune, volume deletion or generic stop command.
The read-only image, stopped container, original artifacts, context and outputs
remain for independent inspection. Tmpfs runtime state disappears at container
exit, so the harness emits actual admission and restart snapshot bodies, hashes,
process identities and complete bounded daemon output to the retained Docker log
before exiting. Preserve that log and inspection under the private evidence root.

## Required actual observations

The standalone harness imports no product protocol/store implementation. It
frames JSON requests directly over the actual Unix socket and reads Linux
SO_PEERCRED plus `/proc/PID/exe` to bind each response to its own spawned daemon,
UID/GID 65532 and installed `/zeo`. It requires status ready, production debug
disabled and exact clean product build identity. Socket ownership/mode must be
UID 65532 and 0600.

It starts a competing foreground daemon against the same root and requires the
specific coordinator-owner refusal, then confirms the first daemon still serves.
It requires unknown-method, debug-disabled, malformed-JSON and unsupported-version
refusals. A real transcript admission must persist the independently hashed text
and artifact, while conflicting replay is refused. The harness signals only its
own spawned `os.Process`, sends SIGTERM, waits/reaps it and verifies socket/PID
absence. Timeout-triggered exact-child cleanup emits failure, never PASS.

A second foreground daemon then reads the previously admitted transcript through
the actual scoped snapshot RPC. Original artifact bytes must remain unchanged;
a wrong-organization snapshot is refused. A second orderly shutdown must remove
the socket/process, preserve a separate sibling file and leave no process except
the PID-1 harness. A final inventory rejects unexpected root payload and executable
or Go/interpreter source files in writable areas. A PASS event names every source
and artifact pin and the bounded claims explicitly.

## Explicit limits

This proves G05's actual foreground daemon, public RPC and durable restart path
on Linux arm64 in a clean filesystem once run successfully. The product's current
`daemon install/start/status/stop` manager is launchd-oriented; this packet uses
the supported `daemon run`, real socket `status` and OS SIGTERM instead. It does
not claim Linux service-manager installation, native macOS behavior, a separately
received G20 release, signing/notarization, crash/power-loss recovery, hostile-root
containment, cross-UID peer refusal, or provider/Git-backed child lifecycle.
The scratch receiver shares the admitted guest Docker venue with the builder;
independent artifact readback does not turn that into an independent recipient.
Missing optional platform tools are not replaced with stubs.
