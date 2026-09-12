**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING

# Independent native crash harness source review

Reviewed all seven files introduced by org commit
`2920cc97943d3379a72ee44500dafebfedcb9a0a` under
`tools/stream-instruments/native-cutover-crash-20260912-v1`. Runtime descent used
`c1c1ec1f2475a6a005e6ff5376be429e3ef5705c` and
`9b42de235c61622b3edf9e1ed0f29daa45ecbedc`; their runtimecutover,
nativecontroller and zeo-cutover command implementation bytes do not differ.
This is an independent read-only review. No candidate execution, build, test,
VM action, signature/key operation, service mutation or host installation ran.
Only this new review document is owned by the reviewer.

The Engine seam, production executor and independent recovery CLI are correctly
wired for the intended crash boundary. Two finite corrections are needed before
the exact v1 packet should be treated as qualification-complete: its build
script masks Git-status failures, and its final stale-event observation does not
include candidate/service/socket continuity. Neither finding grants permission
to bypass a gate. A separately versioned producer correction is in progress.
No source-presence result here is actual native acceptance.

## F1: failed Git status can be called clean

`build-instrument-v1.sh:16` and `:52` use `test -z "$(git ... status --porcelain)"`.
The outer test succeeds when the inner Git command fails with empty stdout;
`set -e` does not turn that successful test into the failed Git status. Therefore
the two declared clean-source checks do not themselves fail closed on an
unavailable/corrupt repository observation. Later build metadata checks may
independently expose some failures, but they do not repair this instrument's
claimed observation.

Use a separately checked assignment followed by the empty-value test in a new
version, at both boundaries. A failed status must terminate the build before
success disposition. Preserve the v1 bytes and their provenance. No runtime
implementation change is needed for this correction.

## F2: the final stale refusal has only a journal observation

`darwin.go:335-357` correctly checks the actual sole candidate PID and `ps lstart`
after each of three successful recovery invocations. `darwin.go:359-369` then
invokes the stale fence digest and checks the expected production exit/diagnostic
plus unchanged journal digest. It does not repeat candidate PID/birth,
registration or socket observations after that last invocation.

Consequently the v1 evidence supports continuity across the three successful
recoveries and journal immutability on stale refusal. It does not independently
observe final process/service/front-door continuity after the stale attempt.
The runtime source checks the stale digest before transition effects, which is
the correct implementation order, but that is source evidence, not the missing
actual final observation. Add the same exact candidate identity comparison and
actual registration/socket evidence after the stale call in a new version. The
producer has been informed; the reviewer did not edit the instrument.

## Boundary trace that is correctly wired

`runtimecutover/transition.go:90-151` runs real setup and authorization, source
signature/identity checks, protected fleet checks and exact old-writer identity.
It publishes candidate configuration while old remains the writer, records
fencing intent, calls actual launchctl bootout, and requires independently
observed old-process/service absence. It appends `old-writer-fenced` with writer
`none`, then calls `ensureSnapshot` before `AfterFence`.

`ensureSnapshot` at `transition.go:153-201` verifies prior custody epochs,
refuses an inconsistent candidate-bootstrap history, persists the accepted-work
snapshot, reads its exact bytes and appends `accepted-work-preserved` with its
digest and fence sequence. `Journal.append` uses immutable filesystem publication;
`anchored_io.go:206-267` stages and fsyncs the file, links it into the held
directory and fsyncs that directory. The callback therefore occurs after the
snapshot and journal publication have returned durably. The later
`startCandidate` at `transition.go:255` rechecks absence/custody and records
candidate-bootstrap intent only after the callback returns.

The harness child at `darwin.go:160` constructs the actual
`Engine{Runner: ExecRunner{}, OperatorApproval: ...}`. It supplies no fake
readiness function or injected trusted key. The sole callback requires the
exact accepted-work-preserved/none event, plan digest, authority and approval
binding; captures its own actual PID/birth; writes/fsyncs an exclusive checkpoint
and evidence directory; then calls `Kill(Getpid(), SIGKILL)`. The error after that
call refuses an unexpected return. It cannot silently proceed to candidate
bootstrap. No arbitrary PID or broad process-name/UID kill is used by this code.

The parent retains the real child process handle, requires an actual signaled
SIGKILL wait status and an unexpired own deadline, checks checkpoint PID against
that handle and CID/name against its admitted contract, and requires the journal
digest still equal the checkpoint. `Status` reads the journal without acquiring
the transition lock, so the child's callback does not recursively deadlock on
the lock held by Apply. Kernel process death releases that lock before the
separate recovery process acquires it.

## Both-relay absence is concrete and scoped

`darwin.go:195-222` records actual `/bin/launchctl print gui/UID/LABEL`, a full
`/bin/ps -axo pid=,comm=` census, both executable-path classifications and a Unix
socket connection result at `runtime_root/service/zeo.sock`. Acceptance requires
launchctl exit113 with no uncertainty, both process classifications `No`, and
ENOENT or ECONNREFUSED from that one front door. Permission errors, timeout,
successful connection, empty/malformed census and unknown outcomes refuse.

For the absent-executable branch, production `Census` must traverse every row
before returning `No`; its early found-process return cannot turn a malformed
absence inventory into `No`. `soleCandidate` separately requires old absence,
candidate presence and exactly one candidate row. Old absence therefore also
provides a complete-census check before candidate identity is accepted.

This proves the selected service label, old/candidate executable identities and
the specified runtime socket unavailable at that observation. It does not prove
that every possible undisclosed relay endpoint is absent, nor that the binaries
have been deleted. The procedure states that scope explicitly, and retaining
the pinned binaries is necessary for verification and recovery.

## Recovery and authority remain production paths

`recoverCLI` rehashes the protected separate CLI before every invocation and
starts it with fixed environment and exact `daemon recover` arguments carrying
directory, signed approval path/digest, authority, current event digest and
`resume-candidate`. It is not a call back into an injected Runner. The actual
CLI at `cmd/zeo-cutover/main.go:53` constructs another production Engine.

`Recover` at `transition.go:392` verifies exact current event before any recovery
transition, validates that action is currently permitted, performs source and
fleet checks, and reconciles an existing candidate through the real readiness
path. Default readiness validates the real owned0600 Unix socket and framed
response identity, readiness, exact release SHA and unmodified build identity.
Each successful recovery is followed by actual journal and process evidence.
The stale invocation requires exit1 plus the exact production stale-event error;
timeouts refuse and preserve reconciliation evidence.

Contract custody is root-protected; harness/CLI are rehashed using the existing
root-artifact reader; fixture directories must be private and owned by the actual
dedicated UID/GID with empty supplementary groups. AF_VSOCK CID must identify a
guest-local endpoint. Plan UID/root/directory/authority and exact bytes are bound
to the contract. Those are guards; they do not independently attest the named
VM or all native custody categories.

Engine setup retains the real approved-plan checks and established system public
verification anchor. No fixture key, synthetic approval, bypassed code signature,
injected readiness result or private-key transfer appears in the harness. The
existing root-controlled code and operator provisioning remain trusted principals.
Offline approval change817794f is a separately assigned review and is not
accepted by this review merely because the procedure mentions its proposed CLI.

## What remains unproven and must be retained

The Linux tests exercise contract, checkpoint, arguments and census predicates;
the non-Darwin entrypoint refuses. Cross-compilation can establish artifact
construction, not launchd, Darwin SIGKILL, socket or recipient behavior. The
private harness has two-source provenance and correctly uses no false single
runtime VCS stamp. The standalone CLI must retain its exact clean runtime stamp.
Immutable source/archive/build-script/toolchain/digest bindings and the complete
build/test log still require the admitted isolated build and receipt.

Actual native execution must be one admitted controller job with sufficient
budget, real guest custody/capacity, dedicated Aqua domain, existing approved
public key and valid signed approval, real signed original/candidate artifacts,
actual old writer and protected tmux fleet. Splitting crash and recovery into
separate jobs could allow controller cleanup between boundaries and would change
the scenario. No such actual job or capacity admission is proved here.

The real accepted-work A/B/C recipient-effect ledger is a separate prerequisite:
A must not redeliver, B must survive exactly once and C must not blindly replay.
The harness preserves snapshots and explicitly labels effect-ledger review as
pending; it does not construct or automatically grade that ledger. Likewise the
protected fleet is checked through production Engine code, but independent actual
PID/birth/pane records must be inspected and retained. A fresh restore-old/later
acknowledgement/new-fence epoch scenario is explicitly separate and remains
unproved by this first crash fixture. Render, custody, release, archive and
whole-migration acceptance are not licensed by its final disposition marker.

Expected next action is a new producer version correcting F1/F2, a bounded delta
review, and an admitted isolated build before any separately admitted native
execution. All v1 evidence and this review remain immutable history.
