**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING

# Private local-CI controller acceptance review

Reviewed candidate: `108e8c10b99f72d563f597c58bd08e80e042e724` in
`github.com/zeroemployeeorg/zero-employee`. Accepted comparison:
`35b7d99f29d065c33f9df055dfa4d5051e94f57b`. Source references below bind to
the reviewed candidate, not subsequent fixes. Principal owns promotion and
execution. This reviewer performed source/log/receipt-body reads and static hash
measurements only; no candidate ran on the host, no VM was changed, and no job
was retired during this review.

## Disposition and concrete blocker

The controller has a supportable, bounded acceptance route for `ci local`
installation, preparation, execution and receipt observations in the designated
private CI runtime root, after the artifact/receipt checks below. This is not an
unconditional approval of an unidentified executable.

**The exact-source helper cannot yet qualify for actual retirement.**
`cmd/zeo-ci-guest/main.go:16` rejects every existing `/Users` path. Principal's
measured `zeoci` guest has a root-owned, mode-0755 guest-local `/Users` on its
ext4 `/dev/vda1` root filesystem. The image-qualification v2 review already
establishes that this is not a host shared mount. The helper will exit 2 before
calling `guestcleanup.Retire` in that guest. Do not delete or disguise those
directories to satisfy the proxy.

Root assigned `corpus_mutation_migration` the actual guest-boundary correction.
That helper needs a new frozen source identity, isolated proof and binary digest.
The controller's `guest_helper_sha256` pin can bind a separately qualified helper;
if controller and helper have different source revisions, record both explicitly.
Do not relabel the old full-source receipt as proof of a changed helper.

## Ruling and command boundaries read

The authoritative documents read were
`ruling/RULING-435-destructive-host-commands-in-tests.md` and
`ruling/RULING-437-receipt-gated-publisher-separating-validation.md` in
`org-worktrees/principal-zeoruntime-go-only-20260911`.
RULING-435 requires destructive behavior to be proved inside its disposable
guest under its production identity; it does not permit substituted host UIDs,
host process destruction or host tests. RULING-437 separates credential-free
candidate validation from trusted publication and requires exact-source receipts;
it grants no daemon/native-custody transition.

The Operator already authorized implementation, and Principal approved the
finite guest build route in
[image qualification v2](go-only-ci-image-qualification-20260911-v2.md).
The missing executable readbacks and retirement observations are authorized work
to complete. These rulings do not require another inferred Operator permission
solely because those observations have not yet been produced.

Use an absolute, independently hashed private controller filename whose basename
is neither `git` nor `gh`, explicit `ci local` arguments, and an explicit absolute
private `--runtime-root`. Use a controlled working directory with no existing
`ci` entry: the migrated dispatcher otherwise treats that entry as a corpus path
and shadows the native command. Do not install a broad PATH alias. The accepted scope
does not include daemon/actor/terminal/fleet activation, `ci-native`, `publish`,
`ci local publish`, `retry-publication`, product installation, account changes,
VM restart/provisioning, or generic cleanup. Recovery beyond ordinary terminal
receipt inspection requires review of its specific action/evidence.

## Source trace against accepted control

- `cmd/zeo/ci_local.go`, `internal/localci/store.go`, and
  `internal/localci/runner.go` are unchanged against accepted `35b7d99`.
  `main.run` now calls `migratedCommand` first. Literal leading `ci` bypasses the
  flag-first legacy selector and, provided `os.Stat("ci")` finds no existing
  entry in the working directory, falls through to the existing `ciCommand` →
  `localCICommand` path. Otherwise the final path fallback shadows the native
  verb with `corpusCommand`. This is a dispatch defect requiring a reserved-verb
  fix for unrestricted command use; the controlled-directory condition bounds
  this qualification. It does not invoke orientation, authoring, relay or daemon
  handlers. Invoking through a `git`/`gh` basename would select a different path.
- No added first-party package `init()` function was found in the reviewed
  `cmd/zeo`/`internal` source. Inspected new global declarations are data,
  regular expressions, embedded resources, error values and uncalled closures;
  no startup mutation was identified. `go.mod` and `go.sum` are unchanged from
  the accepted comparison. This is bounded source evidence, not a claim that
  arbitrary linked code is safe under unrestricted invocation.
- `localci.Store.init` requires a private owned runtime root. Existing private
  artifact readers/writers validate canonical paths and ownership. The signing
  key remains within that private CI root. Reuse the existing key and immutable
  plans/receipts; do not rotate keys or amend historical artifacts during this
  qualification.
- `Prepare` checks exact clean HEAD, repository identity and base ancestry,
  disables Git hooks/fsmonitor, and exports committed Git bytes into a source
  bundle. `Run` retains request/plan/source digest checks, per-request exclusion,
  UNKNOWN-on-ambiguous-execution behavior, host-owned logs and signed receipts.
  Its guest boundary checks no agent forwarding/shared filesystem, pinned worker
  and exact image; only `job/work` is mounted into the candidate.
- `Plan` adds `guest_helper_binary` and `guest_helper_sha256` with `omitempty`.
  New pins must be complete; the helper path is absolute/canonical, has basename
  `zeo-ci-guest`, and lies outside every `zeo-ci-jobs` component. Historical
  canonical plan bytes remain unchanged, covered by a literal legacy fixture.
- `Retire` verifies terminal signed receipt and original log, acquires the
  request lock, preserves completed historical replay, requires helper pins,
  and writes receipt-bound retirement intent before guest cleanup. The remote
  invocation hashes an open helper descriptor and executes that same descriptor.
  It does not run cleanup on the host or fall back to an interpreter.
- `guestcleanup.Retire` validates request/source/outcome, owned job directories,
  original source bundle/outcome or durable marker, and Docker bind-mount overlap
  before guest removal. Tests inject Docker/sudo and exercise owned temporary
  files. They do not prove the production helper's entry point or real guest
  Docker/sudo boundary; the `/Users` defect demonstrates that distinction.

## Existing evidence independently inspected

Both entire logs were read, and their actual byte lengths and SHA-256 values
matched their receipt bodies. Both bodies name source `108e8c10...`, base
`2bcc12f18f182a69b15cac6a2a24814565e58953`, source-bundle digest
`1e4c3a10d4e3274442817c6932703416ab5b377916252f753d68e0f8250b166c`,
PASSED and exit 0. This review did not rerun cryptographic signature verification;
Principal must retain accepted-controller verification of those receipts.

| Evidence | Exact identity |
|---|---|
| Full source gate request | `1ae92bdd15532c7d940758bc0a71c1f2390f2b91d38a3eb1607fdb885e5b22ef` |
| Full source gate plan digest | `a2dc18fc86d7f229a77794506928e21d731f863c285f553d8bf81988e95ccbfd` |
| Full source gate log | 15,287 bytes; `f2ab01a6f1b69684c3d9aa65fdf338cc36bb98642ceb555b2e7f626534c60189` |
| Cross-platform/clean-root request | `a9efacffddc81cd0f6b1070709422d8f86577731226a0ecd17fb70258ca037c1` |
| Cross-platform/clean-root plan digest | `3e611e0c90ba000f51efc1e5393018c9f2a92e390b2b0e573acbb9907aed420a` |
| Cross-platform/clean-root log | 16,202 bytes; `819ce21b471c8904ff7aaaea76d7afbdf0f64e67f54de55a35a19ce85319d81a` |

The full gate ran unprivileged and reached `make verify` success with clean
tracked source. The platform run produced four packages; its Linux arm64 smoke
explicitly reports daemon service and G20 not qualified. Its expected refusal
cases are not unexpected failures. Both jobs used the older approved image
`sha256:93d0d69b1ca8d0aaca00014f76c4b721b503b50e17ca674bfaa5ce27fadcdd64`.
They do not qualify the newly built image or prove guest retirement.

## Evidence required before scoped controller/helper use

1. Verify the full gate and exact artifact-build receipt using accepted control,
   including required plan digest, exact clean source, image/worker, source
   bundle, PASSED/0, complete log hash/length and the full log's actual commands.
   For the new image, retain its independent build/context custody and exact-image
   gate receipt. Principal reports new content ID
   `sha256:103c9a63ee9ae8a5c23cd4bcb3cd79812ef666308ee3396a3a2772434d815e83`;
   its qualification receipt was still pending during this source review.
2. Obtain only the named Darwin arm64 controller and Linux arm64 helper artifacts
   from the exact completed job through the reviewed finite transfer route.
   Independently inspect regular-file/type/size/hash and command build metadata
   on the received bytes. Require `cmd/zeo` and `cmd/zeo-ci-guest`, intended
   platform, pinned Go toolchain, exact recorded VCS revisions and
   `vcs.modified=false`. A candidate-printed hash alone is insufficient.
   Inspect metadata with already trusted tooling without executing the candidate.
3. Record Principal acceptance of the controller's exact hash/path for the
   command/root scope above before its first host execution. Preserve an immutable
   private copy, existing accepted controller, accepted Colima pin and actual
   HOME/profile custody. Use an explicit trusted PATH and sanitized environment
   for this process only; grant no forge environment or candidate hook execution.
4. Independently qualify the corrected helper boundary against actual local
   `/Users`, mount inventory, agent/credential refusal and malformed arguments.
   Install exact bytes exclusively at canonical guest home's
   `.local/lib/zeo-ci-guest/<SHA256>/zeo-ci-guest`, outside job paths. Read back
   regular-file identity, ownership/private ancestry, executable mode, SHA-256
   and command/source metadata. Do not use a mutable alias.
5. Install/read back a new helper-aware plan for the selected private root,
   immutable image and exact helper path/hash. Verify its changed plan digest
   and new request identity. Existing legacy plans and receipts stay byte-identical.

## Actual scoped retirement proof after those checks

Principal should use a fresh qualification-owned completed request, never a
preexisting unrelated job. Retain the verified terminal receipt and original host
log/source hashes. Establish a separate sibling sentinel and record its identity.
All removal behavior executes in the existing disposable Linux guest under its
actual production identity.

First prove wrong helper digest and helper symlink refusal without deleting the
job or sentinel. Use distinct qualification plans/pins rather than editing a
signed plan. Prove actual Docker bind-mount overlap refusal for the job or a
descendant; remove only the proof-owned mount/container through its separately
scoped trusted command. Then retire the exact completed request through the
accepted controller and pinned helper, observing the guest job's absence and
unchanged sibling and host evidence. Read back `retirement.json`, checking exact
request ID, verified receipt digest and timestamp. Repeat retirement and prove
the same durable result returns without another removal. Record complete outputs,
statuses, helper/controller/source/image pins, and before/after hashes.

The current disposition is authorized qualification work with a concrete helper
defect under repair. No product daemon deployment, broad runtime acceptance or
completed retirement is claimed by this review.
