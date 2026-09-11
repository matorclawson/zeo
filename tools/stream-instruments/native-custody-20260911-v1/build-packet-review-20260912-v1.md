**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING

# Native instrument isolated build packet — revision 1

PROVES: a concrete immutable candidate build plan and exact private source
payload exist for Principal review. PAID-FAILURE: RULING-435/436/437 and
native-worker SOW-16. proven-at: **UNPROVEN**. Nothing in this packet has been
executed as a CI plan, Linux instrument, Darwin binary or guest command.

This addendum leaves consumed instrument revision1 byte-identical. It adds the
literal plan requested by Principal, using the transport shape of
`/tmp/runtime-go-only-clean-root-build-20260911-v1.json`. The earlier build
recipe's offline requirement remains: Principal separately authorized an
explicit preparatory download of the runtime's existing locked modules inside
the credential-free worker. That phase is visible below, not a hidden network
fallback or a new dependency.

## Exact review inputs

| Input | Bound identity |
| --- | --- |
| Runtime source | `aff172583c345d01f73814ae89bce17f7aba5679` |
| Private instrument source | org `209a24f8a252fd2ed326f2ce1c6dcf4f338be228`, eight files listed below |
| Linux arm64 image | `sha256:ba9cbfa014e2aa62a40f7b82c85212d5238f634df64da189d346686bacbdf64a` |
| Plan ID | `native-custody-instruments-build-20260912-v1` |
| Repository | `rodriveracom/zero-employee` |
| Repository path | `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/runtime-go-only-20260911` |
| Colima | `/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima`, SHA256 `55278419bd4288e4ab11eb30be13f5e655f3886c0979b68e435df910dbc9bbdf` |
| Profile / worker | `zeoci`, `.local/bin/woodpecker-cli`, SHA256 `576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6` |
| Schema / check / timeout | `zeo.ci-plan/v1`, `ci/zeo/runtime`, 900 seconds |

The source commit exists in the repository. Its current checkout has since
moved; the plan does not depend on moving HEAD. Principal must prepare a
request for the exact commit above. Both the plan and the private build script
refuse any other checked-out source inside the worker.

The private files prepared for review are mode0600:

| Artifact | Bytes | SHA256 |
| --- | --- | --- |
| `/tmp/native-custody-instrument-source-20260912-v1.tar.gz` | 13626 | `2297b5ae0409d7b1bd55ae4d8e250b984dba46060f6a9030f8cfd04affcda0ad` |
| `/tmp/native-custody-instruments-build-20260912-v1.json` | 22420 | `8960928206a01cde201225825ce13cc3da7dc5ad8c4b503aaa3d1cc52e207509` |

The JSON file ends with one newline. Its compact, Go-compatible HTML-escaped
JSON body is 22419 bytes, SHA256
`b43e643cf4204ac7b70c51fbe6e39895069697d832c85216b433a45976f72ee6`.
That is the expected canonical plan digest from the inspected field order and
encoding; Principal must confirm the installed runtime's `PlanDigest` rather
than treating a file hash as a signed receipt. No candidate Go encoder was
executed on the host to manufacture this observation.

Temporary files are review transport, not durable provenance. Principal should
retain these exact bytes in its private reviewed evidence packet before `/tmp`
cleanup, alongside the installed plan and eventual receipt. This addendum and
the source commit make the recipe durable; they do not imply `/tmp` retention.

## Archive members and hashes

Archive was produced by `git archive --format=tar` from the exact org commit
and explicit eight pathspecs, piped through `gzip -n`. No untracked worktree
content, private key, other instrument or repo-wide bundle is included. The
archive contains only the following regular files and their parent directories.
All paths are relative to `tools/stream-instruments/native-custody-20260911-v1/`:

| File | SHA256 |
| --- | --- |
| `control-codec/main.go` | `24ca4356e2cb212477cb8afce510487fff2f46afc2ae417f467cba91cbdd8539` |
| `control-codec/main_test.go` | `dacf8788a289725fee2148f9620a2a8ae65381430d8ad3d0676b83c976c7ec86` |
| `guest-probe/main.go` | `8acdf7f6cca817cdd25dd239cbb8e7c2113d526677c17b0543e4e4f17c5ebe4f` |
| `guest-probe/main_test.go` | `341e7b7b081b1e31132ff29dbdf131f99619e2b863311177a891a71c27017e4b` |
| `guest-probe/probe_darwin.go` | `24432dba81cff53d4522a58f0630cc47edacf091372b5ac112993a5c256281e7` |
| `guest-probe/probe_other.go` | `2c002d13a44edb517c9070a64af1c4948b2eb49cbbab5e052c7255064cf8aa7b` |
| `build-instruments-v1.sh` | `fcb880146a8ba9b3418373bdd9504043395b454903ccb5d23744ef40fb30ed83` |
| `qualification-procedure-v1.md` | `0c5c1305dac1bf1a16da1586a99031f252384f11405a7f3560ebff4a6349ffb4` |

The review addendum itself is intentionally outside that already frozen source
archive. A correction to the source or executable plan requires a new revision
and new hashes, never silently replacing these files.

## Literal command disposition

The JSON contains **9** commands. Their decoded character lengths are
`142, 53, 6565, 6566, 5234, 116, 165, 87, 2713`.
Maximum6566 is below8192, and nine is below20. None contains newline, CR or
NUL. The JSON contains complete literal commands, including all payload bytes;
the descriptions below are a review aid, not a template to substitute at run
time.

1. Require exact runtime HEAD, clean status and actual `aarch64` architecture.
2. Create the previously absent private `/tmp/zeo-native-instruments-20260912-v1`
   working directory, initially owned by the isolated container principal.
3. Write the first6500 base64 characters to its `source.b64`.
4. Append the next6500 base64 characters.
5. Append the final5168 base64 characters.
6. Decode the payload into `source.tar.gz`.
7. Check archive SHA256 `2297b5ae…` using strict `sha256sum` before extraction.
8. Transfer ownership of only the disposable container checkout and private
   packet directory to `nobody`; the host and preserved native VMs are outside
   this command's scope and mount boundary.
9. Run the fixed reviewed script via `su -s /bin/bash nobody -c` with
   `set -euo pipefail`. This is the only compile/test command; its full literal
   content is bound by the plan bytes above.

The final command verifies nonroot UID, absent Docker socket, absent `/Users`,
and absent agent/forge/Docker credential variables, plus exact Go1.27.0
linux/arm64. These checks supplement the enclosing qualified venue; strings or
environment tests alone do not attest host isolation.

It extracts the verified archive as `nobody`, with `--no-same-owner`, under its
new private directory. The public runtime checkout receives no instrument
source. The existing build script makes a separate private module snapshot
from `git archive` and copies only six explicitly named Go files; the copied
source hashes must equal the supplied source hashes before compilation.

## Explicit module cache seed, then offline compilation

The plan sets a fresh private HOME/GOCACHE/GOMODCACHE, `GOTOOLCHAIN=local`,
`GOWORK=off` and `GOFLAGS=-mod=readonly`. Its visible network phase is:

```sh
export GOPROXY=https://proxy.golang.org GOSUMDB=sum.golang.org GONOPROXY=none GONOSUMDB=none GOPRIVATE=none
go mod download
go mod verify
test -z "$(git status --porcelain)"
```

This fetches only existing dependencies resolved by the exact runtime
go.mod/go.sum, with public checksum enforcement and no direct/private fallback.
No `go get`, new module, toolchain download, registry login or credentials are
introduced. If fetching/checksum verification fails, the build stops. The
read Dockerfile from `image-build-20260911-v2/context.tar` contains no module
cache seed; this packet does not pretend the pinned image already carries one.

Then the plan sets `GOPROXY=off GOSUMDB=off` and invokes the committed build
script. That script also forces `GOWORK=off` and `-mod=readonly`, runs the pure
instrument race tests, and builds Linux codec, Darwin arm64 codec and Darwin
arm64 guest probe with CGO0. The tests never call the actual guest entry,
setuid, sudo or vsock operations. No Darwin artifact executes. Builds use
`-buildvcs=false` because the private module copy has dual-source provenance;
source archives, hashes and the signed builder receipt must identify it.

If the script fails, the wrapper emits any captured test.log and preserves
the original nonzero result. It cannot print a completed artifact disposition
after that failure. It never converts a partial build to PASS. On success,
the complete test log and each artifact's `go version -m`/SHA256 enter the
outer controller log, and the final runtime checkout status must remain clean.

## Exact expected outputs and acceptance limits

The successful wrapper copies only artifact/evidence files into the ignored
runtime path `build/native-instrument-qualification-20260912-v1/`:

- `control-codec-linux`, `control-codec-darwin-arm64`,
  `guest-probe-darwin-arm64` and each `.build-metadata.txt`.
- `instrument-source.sha256`, `staged-source.sha256`,
  `expected-staged-source.sha256`, `runtime-source.commit`,
  `runtime-source.tar.sha256`, `go-version.txt`, `test.log`,
  `artifacts.sha256` and `disposition.txt`.

Principal retains the exact controller-signed receipt and full log, reads every
nonzero status and independently verifies received artifacts against the
manifest. The copied `.sha256` files are evidence inputs, not self-authorizing
acceptance. No predicted binary digest is invented before a real build exists.

This packet is sufficient to request the bounded isolated build. It does not
install a host tool, launch/provision a guest, sign an executable, select a key,
seal a template, qualify root RPC closure, run a window test or emit a native
custody PASS. All R436 eight-category obligations and the measured storage
admission block remain. Instrument source review and this plan's adoption
belong to Principal; this stream only prepared the concrete reviewable bytes.

## Static checks actually performed

Read source/archive member names and byte hashes; parsed the written JSON;
checked count/length/control-character constraints; compared its concatenated
payload to the actual archive's base64; ran `/bin/bash -n` separately over the
outer commands and the decoded `su -c` body; checked private file modes and
`git diff --check`. All passed. Syntax checks executed no plan command. No
candidate build, unit test, network fetch, guest operation or credential access
occurred while authoring this packet.
