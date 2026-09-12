**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** HELD

# Second clean-root proof source and retained receiver packet

This is a new version of the private Go proof instrument, correcting its rejection
of Docker's measured `/etc/mtab` symlink. All v1 sources, scripts and evidence remain
unchanged. Product source remains `fb92ed06b3a97c4c62053cb646e14a6251652ad9`.
This change is confined to the instrument and guest transport. No product behavior
was changed, no host candidate was executed and no guest action was taken here.
Go formatting, shell syntax and static diff checks passed. Isolated tests/build
and actual second receiver execution remain pending.

## Actual first-attempt evidence

The private CI evidence root is
`/Users/rodbot/.local/share/zeo/go-only-migration-20260911/clean-root-execution-v1`.
Its `run-v3.log` SHA-256 is
`97394b073e687e9eb1738e65d37859637ad6f54a5417b99e9497dbe276b52bc0`.
The harness exited 1 with `unexpected receiving-root payload /etc/mtab` before
starting the daemon. The container was observed exited, PID zero, OOM false;
this was not an execution timeout. Its retained ID is
`f77fc1711f3f124b66cb1c0dd0ea827ead29a5b1338762c4a66805f3ba9cf8db` and image is
`sha256:6ed078a86db9f6640363a299c1aa5d755a93b43441b73bd88d5830ea9a911d39`.

Trusted Docker export metadata in `stopped-rootfs-list.txt`, SHA-256
`c70847cbe4ea5ca0eacc23872c153118dd593b48b089b1002877044b0a65c220`, was read
in full. Its 16 entries include root-owned `/etc` mode 0755 and `/etc/mtab` as a
root-owned symlink mode 0777 pointing exactly to `/proc/mounts`. No additional
source, shell or interpreter payload appeared. Export metadata does not establish
the live procfs target or filesystem mount flags; the new harness measures those
inside the actual receiver before treating this entry as permitted.

The source diagnosis is narrow: inventory previously rejected this path solely
because its explicit allowlist omitted it. V2 requires the exact observed link
type, mode, owner, group and target. It also requires a real root-owned `/etc`
directory mode 0755 on a read-only filesystem and a regular mode-0444 target on
procfs. Both startup and final inventory repeat these checks and emit the measured
mount-table contract. Other arbitrary paths remain refused. A regular file,
executable, different symlink target or changed custody cannot enter through the
new exception. Eleven metadata cases exercise one exact positive and ten negative
cases; actual filesystem/mount behavior is reserved for the guest run.

## Exact private source binding and isolated build

Source archive `/tmp/zeo-clean-root-proof-source-v2.tar.gz` is 7,462 bytes,
SHA-256 `6e9eddd3b7e50f52480141db29a8fb9f8d9368e79634881c0999b39d2be30094`.
It contains exactly these four files:

| File | SHA-256 |
|---|---|
| go.mod | f481092afe235a73c7702eeb8d560ab0c7ea1c4498cd1cdac7f121f14a054889 |
| main_linux.go | 953e404e88a5c9e4319e7fb713fee9d5ce2dba467e77b3c9b8fee2f1a0772b1f |
| main_linux_test.go | 6302d8cf0589dda8606e37b3e6e51a6d643a7a1f658265b6e175142500f213ff |
| main_other.go | 7471f7561722557b476000fe5a04a1449ed9a8a2d8319264dc3c2c58a2b85994 |

Preserve the exact archive in the private evidence root. The new admitted plan
must bind this archive digest explicitly in addition to the product source. Use
the existing finite two-chunk base64 transport, each literal command at most
8,192 bytes, decode in the isolated worker, compare SHA-256, inspect exactly the
four allowed paths and extract only into a fresh private source directory. Do not
replace the archive in an older signed plan or modify the product checkout.

From that extracted directory inside the admitted worker with the admitted Go
1.27.0 toolchain and `GOPROXY=off GOSUMDB=off GOTOOLCHAIN=local`:

```sh
go test -count=1 -race ./...
CGO_ENABLED=0 GOOS=linux GOARCH=arm64 go build -trimpath -buildvcs=false \
  -ldflags '-X main.proofSourceDigest=6e9eddd3b7e50f52480141db29a8fb9f8d9368e79634881c0999b39d2be30094' \
  -o /qualification-output/proof .
go version -m /qualification-output/proof
sha256sum /qualification-output/proof
```

Retain complete output and the signed plan-bound result. Independently receive
and hash the new proof binary and verify its build metadata before admission.
The already received unchanged fb92 product is expected at SHA-256
`c1edcba35b3bdce24f77eb1976a4fc8c2846e5cf1babbf0bfb4eb0c4aed69d41`; reread
its bytes and preserve its exact full-gate/source binding. The new proof binary
digest must come from actual build/readback evidence, not be inferred from source.

## Fresh second receiver

Use `clean-root-daemon-guest-v4.sh`, SHA-256
`6fbfc512c7a6043bdb69a2b6ab944632b5cef25147a80a92e163437b9912cb18`, only after
Principal admission through the existing pinned guest transport. Its six arguments
are unchanged: action, fresh proof directory, product digest, proof digest, product
source and private source archive digest. A concrete fresh directory is
`/home/rodbot.guest/.local/lib/zeo-clean-root-receiver-20260912-v2`.

The container name now includes the product source and the proof directory's
restricted basename, and an additional `zeo.qual.run` label binds that basename.
Full verification checks both before start or timeout cleanup. The second attempt
therefore uses a different exact container without touching the first. The new
directory must be canonical, owned mode 0700, with only the two admitted received
binaries staged before prepare. Existing directories/bindings are not overwritten.

Run prepare, inspect/observe the created target, then run and readback only after
successful admission of those outputs. Preserve both attempts' containers, images,
contexts, source archives and logs. V3 nullable-list handling and v2 independent
execution deadlines, exact stop/kill custody and failure semantics are retained.
There is no generic cleanup, extra capability, host bind or Docker pass-through.

The first failure provides no daemon proof. A successful second run is still
needed to establish G05 foreground daemon/RPC/persistence/cleanup behavior. The
claims remain bounded as in v1: no Linux service-manager installation, G20 separate
recipient, native macOS acceptance, hostile-root/VM attestation or final release.
