**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING

# Independent writing integration and release namespace review

## Bound source and verdict

Reviewed integration `b8aa687c69af77de37b425eca2f1736ccfd54e07`, whose parents are
`96d73694907de9c06a8b7461b33792f0eb1c6406` and original app work
`7d9e7532b10facf1814ddaa656f44285aae8e312`. Also reviewed the complete release
namespace correction `945011dcaf65fccbddbec481b92a5f3bdb088ebf`.

This is an independent source review. No candidate, compiler, test executable,
installer, service, credential operation, or provider mutation was run. The
parent reports an earlier gate passed at `96d7369`; that result does not qualify
this combined source or establish native behavior.

**One native qualification blocker remains at the reviewed merge:** the new
shell tests link the console renderer before the target builds it. The release
namespace correction is consistent with existing publisher authority, but the
mirror renderer still emits a branch outside that same authority. These are
concrete caller defects; neither calls for widening installed publisher rights.

## R1 — Fresh native gate depends on an unbuilt renderer

`Makefile:298` declares `verify-operator-shell` without a prerequisite. Its first
three commands execute `test-summary-insertion-v2.sh`,
`test-writing-dictation-v1.sh`, and `test-legacy-writing-v1.sh`. Each script queries
`swift build --package-path app/ConsoleRenderer -c release --show-bin-path` and
immediately invokes `swiftc` with that directory's `Modules` and
`-lZEOConsoleRenderer`. None first builds the library.

The query prints a location and returns before the build operation; it does not
produce the imported module or linked library. This also follows the explicit
early return in [SwiftPM's SwiftBuildCommand implementation](https://raw.githubusercontent.com/swiftlang/swift-package-manager/main/Sources/Commands/SwiftBuildCommand.swift).

The target's actual renderer build is reached through its final
`build-operator-shell-v3.sh` command and then `build-operator-console-v2.sh`, which
does invoke the release product build with automatic resolution disabled. That
ordering is too late. The actual `operator-native.yml:91` invokes this target
before its renderer test/build command at line 102, with no earlier renderer
build in that workflow. A populated local build cache can conceal the defect.

Required correction: build the locked renderer before any of these new tests
link it, while preserving the actual standalone script contract where promised.
Qualify the resulting native command from a clean renderer build directory; a
cached green cannot establish this prerequisite. This finding was sent to the
Principal and app owner before filing.

## R2 — Mirror branch remains outside the same publisher namespace

`945011d` correctly changes the release workflow trigger from
`ci-policy-release/**` to `principal/ci-policy-release/**` and adds a parsed
workflow assertion against `publish.AllowedRefPattern`. The compiled authority
admits `refs/heads/(master|sparring|principal)/...`; the fix changes the caller,
not that authority or the installed publisher.

At that same source, `internal/cipolicymirror/workflow.go:46` still renders
`branches: ["ci-policy-mirror/**"]`. A bootstrap branch matching this generated
workflow is refused by the same branch publication contract. Align this
generated branch and its related documented invocations with an already allowed
Principal namespace before attempting that mirror publication, and retain an
explicit regression assertion. This is a source finding, not a claim that a
mirror publication was attempted or that a remote artifact exists.

## Go writing and protocol data flow

The bounded Go delta comprises writing document validation, source-reference
validation, and tests. Document schemas 1–4 remain supported. Schema 3 is
required for source metadata; schema 4 for task references. Sources validate
exactly one body/recording shape, owner-derived identity, revision and offset or
time boundaries, origin identity, and mutually exclusive local/remote identity
fields. Task references validate identifier/title and reject independent
checkbox state or mismatched text. The protocol schema describes these fields;
it adds no RPC method that evaluates references or executes tasks.

The existing actual RPC admission remains in `internal/operator/store.go`:
writing reads require the read capability, and commits require intake and a
mutation operation identity. `internal/service/operator_writing.go:64` checks
valid, allowed scope before the partitioned store; project owners must match the
scope project, expense owners must correspond to an existing money record, and
commits retain operation receipts and expected-revision conflict handling.
Source origin metadata does not substitute for device authorization or choose a
different server-side store. The existing service authorization tests remain in
place. The new source/task tests exercise actual writing Store persistence and
validation, rather than testing only schema presence. They do not by themselves
establish a new schema-4 end-to-end native acceptance receipt.

## Swift callers and retained behavior

`OperatorShell.swift:114–119` actually configures source access and promotion
callbacks. Shared-source resolution refreshes `hello`, checks unchanged
connection identity, read capability and exact live scope, and checks the
partition/owner binding. Promotion additionally requires intake. The resolver
requests the exact owner and revision through the real writing gateway, checks
returned identity and supported document/range, and reauthorizes after reading;
cached content does not independently grant shared access. Original asset opening
also retains authorization around the read. Source gateway tests cover stale
scope caches, capability refusal, connection/partition mismatches and the exact
requested revision. Those tests were read, not executed here.

Promotion preview prepares an operation for review. The installed executor
checks source identity and authorization, persists its journal, refuses a target
owned by a different writing operation, installs bodies/targets through actual
document/workspace callbacks, and checkpoints source links and capture filing.
Recovery uses the same source loader and executor. Task links resolve against
the actual workspace task identity and status instead of introducing a second
checkbox state. This descent found no additional authorization bypass in these
new paths; it is not a claim of exhaustive UI or crash-recovery qualification.

The integration comparison preserves the current citation/ambiguity UI in
WorkViews and the current runtime-root configuration in WorkspaceViews while
adding the incoming writing/recording functionality. Compared with the original
v13 script, playground v14 changes its header and installer construction to the
current Go-only release packaging and Swift InstallerLayout writer. Compared
with original transcriber v2, transcriber v3 changes only its header and trailing
whitespace. Historical predecessors remain available in Git ancestry; the
active names resolve to the retained implementations. The bounded active app,
protocol and writing inventory contains no Python file, and inspection of the
new installer blocks found no restored interpreter-based installer dependency.

## Remaining observed proof boundary

Fix and qualify R1 in the native venue, qualify the combined Go source through
the parent's isolated gate, and align R2 before mirror publication. Signing,
installer/Finder behavior, actual native transcription, UI interaction, and
live release/mirror receiving remain their existing separate acceptance steps.
This review does not declare those complete or reopen their established scope.
