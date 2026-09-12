**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING

Independent source review supports preparing a single unselected source727 `zeo` pin through the existing Go product installer. This is not execution admission or a native verification receipt. The exact final packet remains pending the separately owned actual online-notarization observation. No candidate execution, build, test, source mutation, signing, installation or service action occurred in this review.

## Source inspected in full

Frozen source: `727ac7cb32e70bfea4220a7c90a38fa6f324ae2c`. The complete files below, including the transitive file helpers and CLI dispatch, were read from Git:

| File | Bytes | SHA256 |
| --- | ---: | --- |
| `internal/bootstraptools/install.go` | 8120 | `82ff640e61a8e734380f84625e86d0afc973bea5f48a518232bbd588bc061dc7` |
| `internal/bootstraptools/files.go` | 8328 | `5f3cff0c20c8fcc7b743161b5fd2415fb08bbac6cd1880ca9b15bb6bdb1fce24` |
| `cmd/zeo-bootstrap/main.go` | 6216 | `31d1a694aa83d4a1a6c66411c663afcbedfe4bc1ca9bdc15a8c568b54f466d52` |
| `internal/bootstraptools/bootstrap_test.go` | 17943 | `79d0537c89a9cd70eab08f82f720d85fabbbd79dd92afcdc864af196819f06fc` |

The corresponding inert source index is `/tmp/zeo-runtime-727-install-binary-source-review-index-20260912-v1.json`. Test source describes preview, pin reuse/tamper refusal, incomplete-pin refusal, private-root and activation cases. No test was executed by this reviewer; source presence is not a fresh behavioral qualification.

## Exact command and receipt contract

The applicable argv is the separately qualified `zeo-bootstrap` executable followed by `install-binary --root ROOT --artifact SIGNED_ZEO --sha256 SIGNED_SHA256 --revision 727ac7cb32e70bfea4220a7c90a38fa6f324ae2c --version 0.13.0 --team-id 4CY8NU24K8 --apply`. The final packet must use literal approved paths/hashes and omit `--activate`. The CLI refuses extra positional arguments and supplies the product `ExecRunner`; it offers no environment-controlled metadata verifier.

There is no install-binary input `--manifest` option. Release build-manifest, signing and ticket evidence must be bound independently by the final packet. The product's `manifest.json` is an OUTPUT `PinReceipt`, with fields `schema`, `state`, `source_revision`, `version`, `sha256`, `binary`, `sow_lint_alias`, `manifest`, `team_id`; `active_link` is omitted in this scope. Its schema is `zeo.binary-pin/v1` and successful state is `PINNED`. Do not substitute earlier distribution/index schemas or expect `primary_name`/`source_commit` fields in this output.

The product validates lowercase64-digit artifact digest and lowercase40-digit revision, and a nonempty version without CR/LF. It does not compare the version to an embedded linker value; the independently bound release manifest must establish the requested version. `VerifyGoArtifact` requires embedded command path `github.com/zeroemployeeorg/zero-employee/cmd/zeo`, exactly matching VCS revision and clean `vcs.modified=false`. It does not itself require a particular GOOS/GOARCH, identifier, certificate fingerprint or build-manifest digest. Those stronger artifact/admission bindings remain the packet's responsibility.

## Verification before destination writes

The product first validates root/path structure and exclusion from source checkouts, reads and hashes the artifact, and checks embedded Go command/source identity. Preview then returns without native calls or writes. Under apply on Darwin it executes exactly these fixed absolute commands against the supplied signed artifact, in this order:

1. `/usr/bin/codesign --verify --deep --strict --verbose=2 SIGNED_ZEO`
2. `/usr/bin/codesign -dv --verbose=4 SIGNED_ZEO`
3. `/usr/bin/codesign --verify --strict --verbose=4 -R=notarized --check-notarization SIGNED_ZEO`

Each must return zero. The second output must contain exactly one matching `TeamIdentifier` field. The third performs the explicit other-code online-notarization check. An Apple submission's Accepted state is separate evidence and does not replace this actual command. No `spctl`, notary upload, signing or credential-unlock call is made here. Product verification does not recheck the exact Application certificate leaf/identifier/DR/CDHash, so the final packet must preserve the actual prior native signing/ticket bindings to these precise bytes.

The destination root is created only AFTER all three native checks succeed. The product saves the initially digest-verified artifact bytes and copies those bytes. Build identity and hash are rechecked on the installed copy. Path checks reject lexical traversal and symlink components; these checks and separate path-based metadata/signature reads do not establish an arbitrary hostile same-UID/root race guarantee. The existing private-custody trust scope remains necessary.

## Exact writes and failure behavior

For an absent dedicated ROOT with an already existing private parent, product writes are confined to:

- ROOT and its `pins` directory, mode0700.
- Temporary directory `ROOT/.bootstrap.lock`, mode0700, removed by deferred cleanup on normal return.
- `ROOT/pins/SIGNED_SHA256` and its `bin` directory, mode0700.
- `ROOT/pins/SIGNED_SHA256/bin/zeo`, exclusive mode0700, exact signed artifact bytes.
- Relative symlink `ROOT/pins/SIGNED_SHA256/bin/sow-lint -> zeo`.
- `ROOT/pins/SIGNED_SHA256/manifest.json`, mode0600, exact indented PinReceipt JSON.

Require the parent of ROOT to exist before invocation: `PrivateRoot` uses `MkdirAll`, which otherwise can create missing ancestors outside the nominal dedicated ROOT. The finite packet must independently pin/check its actual parent and reject reuse of the attempt path.

With activation omitted, the `activate` function is unreachable: no `current` symlink, `.current.new`, launcher selection, PATH edit, MCP configuration, launchd registration, service start, runtime invocation or app launch occurs. The fixed native verification tools may consult Apple services and OS-managed trust caches; do not describe an online trust check as a guarantee of no operating-system-managed effects outside ROOT. Product-directed filesystem writes remain as enumerated above.

Existing pins are accepted only after manifest presence, private-root validation, exact binary hash/mode/source, relative alias and exact manifest-byte equality. Incomplete or differing pins are refused; no silent repair or overwrite is provided. Interruption can leave an incomplete pin and, if process termination bypasses defers, the lock directory. Failed application requires actual output reconciliation, not an automatic retry or a fabricated clean state. No input binary is deleted or modified by the product installer.

## Final packet review prerequisites

`ExecRunner` inherits the bootstrap process environment, uses a30-minute per-native-command context ceiling, and captures native stdout/stderr into memory. Therefore the separately reviewed supervisor must supply the finite outer deadline, cleared environment, fixed OS tool identities and owned-process-group cleanup. A cap on the bootstrap process's outward capture does not independently cap Go's internal native-output buffers; this is a fixed trusted OS-tool invocation, not an arbitrary untrusted subprocess admission contract. The actual outer limits must not claim otherwise.

Session's final packet must bind the qualified source727 bootstrap helper, current receiving schema and all actual hash evidence, exact signed main binary, actual native readbacks and Accepted ticket, existing dedicated-root parent, absence of selector/service effects, and exact product receipt schema above. Earlier fdd packet fields cannot be relabeled as source727 proof. This source review has established the concrete product contract; independent final packet review and Principal's one-attempt admission remain pending.
