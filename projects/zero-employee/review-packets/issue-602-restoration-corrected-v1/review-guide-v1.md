# Complete Master and Sparring restoration implementation — issue 602

Created 2026-09-08. This is the one-file review deliverable requested by the Operator.
The implementation was completed and tested before this review request. It has not
been independently accepted or deployed as replacement production seats.

PR: https://github.com/rodriveracom/zero-employee/pull/95
Head: `75135463172c7b161e2a97fdbc06caea818746a0`
Accepted main/base: `185e37fdc4c1b74bd9e8d889497fe791470d42c1` from PR93.

## What problem this finishes implementing

Earlier accepted work supplied truthful tmux observation, per-seat GitHub profile
checks, single-use activation, guarded tools and pending cancellation. An activated
launch still held its reservation after death, and usable Master/Sparring workflows
were missing. Worktree creation had no maintained ownership/recovery transaction.
The Operator authorized the Principal to implement the complete remaining restoration
under Judge Dredd authority and defer elders review until implementation finished.

This revision adds native original-process absence evidence and durable stop/retire;
verified pane cleanup; immutable two-seat restoration with exact CLI/daemon source
checks; additional explicit workspaces reserved with the primary; deterministic
workspace allocation with intent/receipt recovery; proposal/review/integration grants;
committed-body enforcement; commit-pinned review and merge targets; rebase conflict
resolution; provider and named-agent context checks; and journal compatibility advice.
The console's git, gh and zeo-runtime entries use its pinned runtime binary.
Ordinary zeo remains the Python doctrine CLI; both live profiles execute zeo orient
--help successfully. The previous 9d1dd18 packet is superseded because its native
zeo alias shadowed the doctrine CLI. SOW35/36 and the added regression test document
the correction; docs/operator-seat-restoration-v2.md is the current runbook.

No seat label or credential observation creates an ActorEndpoint or organization
binding. Existing production admission/reservation/cutover contracts are retained.
Principal and unknown resources are preserved. Steward remains disabled. Closing a
view differs from stopping a process; retirement does not claim that all descendants
or external business effects ended. The cooperative same-UID boundary is explicit.

## How to review this file

Everything under the runtime's `cmd`, `internal` and `contracts` trees is included,
including supporting Go packages and test data. Build metadata, the new operating
runbook, existing actor-lifecycle contract, full baseline bytes of changed existing
files, complete diff, raw validation logs, execution receipt, PR receipt, original
SOW requirements, implementation decisions and prior elder closeout context follow.
The last JSON block contains source offsets/hashes and raw Git commit/tree objects.
The included standard-library Python verifier checks complete source coverage and
binds every source blob to its stated commit without Git, the repository or network.
Save its block as verify.py and run `python3 -I verify.py THIS_FILE.md`. An optional
second argument exports current source bytes into a new directory. The packet is a
review artifact; external build dependencies and host credentials are not bundled.

Suggested review descent:

1. `internal/terminalactivation/retire.go`, `store.go`, native `processidentity/absence_*`
   and `internal/service/terminal_stop.go`: absence versus observation error, durable
   revocation before cleanup, original incarnation fencing and reservation release.
2. `allocation.go`, `workspaces.go`, `spec.go`, `restoration.go`, `compatibility.go` and
   their CLI callers: collision/refusal/replay, all workspace reservations, partial
   launch, exact source matching and compatibility without journal rewriting.
3. `internal/seatprofile/workflow.go`, `rebase.go`, workspace/action checks and
   `cmd/zeo/terminal_tool.go`: identity and repository routing remain enforced, review
   bytes are committed, REST commit_id is pinned, rebasing never enables foreign
   detached state, and stop is rechecked immediately before tool entry.
4. Tests and raw logs: four allocation and eight retirement SIGKILL boundaries,
   conflict continue/abort, profile corruption/refusal, both real profile canaries,
   the actual additional-worktree commit, runtime entry point, and launchd smoke.

## Evidence and deployment limits

At the exact head, `make verify` passed: 1156 Python tests and one existing skip,
plus Go vet and the full race suite. Both real Master and Sparring profile canaries
passed input/reconnect, coordinator SIGKILL, tmux server loss, stop/recovery, reservation
reuse, two-worktree Git identity and runtime path checks plus actual doctrine command execution. Both observed the original
Principal unchanged. The actual macOS launchd smoke test also passed owner fencing,
permissions, restart and idempotent stop.

Those interactive canaries use a compiled deterministic provider probe. They do not
prove an actual Claude model turn. Claude login remains unconfirmed after the earlier
failed check; no blind authentication retry was made. A specific authorized remote
canary repository was not supplied, so SSH/HTTPS write/readback, review permission and
provider-side attribution proofs remain explicit execution checks. The launchd smoke
proves service behavior, not Claude/Keychain credential access in every desktop context.

Implementation is complete for review; production seat launch/cutover is not claimed.
Actual provider authentication and model execution, authorized remote transport proofs,
and the existing controlled admission/checkpoint process remain before replacing live
production roles or retiring the bridge. Please assess implementation correctness and
identify defects without treating the remaining external evidence as already green.

The first new source sections below are authoritative at the stated head. Baseline
sections are labeled with the accepted base SHA so prior and proposed bytes cannot
be confused. GitHub branch protection and separate review approval are preserved.
