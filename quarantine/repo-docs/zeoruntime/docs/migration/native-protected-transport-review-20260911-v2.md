**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING — F1/F2 corrected in source; native custody remains unqualified

# Independent review of the native timeout and census corrections

Reviewed integration: `100a0463c5508cb349bbe43bfc21b9216d423b65`.
Bounded changes: `aff5cdb23b2aba2fb8073400e70066b3421dafeb` and
`d2923236f18f2c8042d1532b3d4548c3e1d72179`. Reviewer: delegated
`relay_migration` contributor, independent of these two implementations. This
review owns only this new document and follows
[the original F1/F2 review](native-protected-transport-review-20260911-v1.md).
All runtime line references below refer to the exact integration above.

**Source verdict: both reported false-PASS paths are corrected.** No new
blocking issue was identified within these two bounded changes. This verdict
does not establish actual native custody, actual process cleanup, kernel
identity, receiving-machine qualification or permission to use a native guest.
No host build/test, process signal, guest action, credential operation or push
was performed by this reviewer.

The authority for the barrier correction was read in the private org's
`projects/zero-employee/sow/runtime-go-only/runtime-go-only-SOW-19-record-actual-guest-retirement-and.md`,
section “Next implementation and explicit native correction,” from the
Principal's `principal-zeoruntime-go-only-20260911` worktree. It explicitly
supersedes unchanged reuse at this unsafe edge: only the documented no-match
status may establish absence, and command/internal errors or invalid census
data must refuse cleanup and prevent PASS. It requires inert failure/empty
controls and authorizes no live cleanup on the Operator host. The versioned
replacement and retained historical template follow that direction.

## F1: simultaneous ready completion and cancellation

`internal/nativecontroller/runner.go:85` still starts one waiter and now routes
it through `arbitrateCompletion`. The completion arm at line 97 returns
`timedOut=true` whenever cancellation/deadline expiry is already observable
through `ctx.Err()`. Thus choosing the completion arm does not clear timeout
when both the completion channel and the canceled context are ready.

The cancellation arm preserves bounded TERM, grace, KILL and a final bounded
wait. Every return through that arm carries `timedOut=true`, including a zero
exit after TERM and unavailable completion after KILL. An ordinary completed
process with a live context can still return `timedOut=false`.

The consumer remains connected: `runCandidate` receives the arbitration flag,
synchronizes its bounded log, then returns UNKNOWN with the timeout reason
before interpreting a nil wait error as PASS. The change does not move candidate
output onto the control frame or create an alternate success path.

`TestExpiredDeadlineAndAlreadyCompletedZeroExitRemainTimeout` constructs an
already expired context and a prefilled zero-exit completion channel before
entering arbitration. Both inputs are ready, directly addressing F1's missing
case. It repeats 256 times, asserting timeout regardless of select choice. This
provides deterministic input conditions; it does not force a particular select
arm. Source inspection supplies the branch-level check. Existing positive
on-time completion and canceled TERM/KILL controls remain separate.

Disposition: **F1 corrected in source**, with a targeted regression case.
This is a conservative context-cancellation decision, not independent timing
instrumentation establishing a kernel exit timestamp against wall-clock expiry.

## F2: failed process observation treated as empty

`internal/nativecontroller/cleanup.go:8` adds
`GuestProcessBarrierTemplateV2`. It centralizes process-census interpretation in
one function that is reused for the initial census, polling and final census:

| Observation | Source result |
| --- | --- |
| `pgrep` status 1 and empty captured output | Explicit no-match result. |
| `pgrep` status 1 with diagnostic or newline output | Observation refused. |
| `pgrep` status 0 | Requires a nonempty newline-terminated decimal PID list. |
| Missing command or status other than 0/1 | Observation refused. |
| Empty PID, leading zero, non-digit/spaces, missing terminator, excess newline, more than ten digits or PID above 2147483647 | Observation refused. |

At lines 9–11 the capture appends a sentinel before command substitution and
removes that sentinel afterward, retaining trailing newlines that plain shell
substitution would remove. Stdout and stderr are inspected together, so a
diagnostic cannot be discarded and reinterpreted as an empty successful census.
The code does not accept pgrep status 0 with empty output as success.

Every successful shell exit is gated by the explicit no-match result: initial
line 39, poll line 48, final line 59. A successful signal alone never sets the
result. Both TERM and KILL accept only signaler statuses 0/1; other statuses
refuse at lines 43 and 55. Sleep failure also refuses. Persistent processes
after the final census return nonzero. The loop still targets the configured
guest UID, preserving the defense against detached process-group escape.

`controller.go:282` now substitutes the admitted numeric build UID into V2 and
invokes it via `/bin/sh` with the controlled system-tool PATH. Cleanup retains
its separate 20-second deadline. The controller sets `CleanupComplete` only
when that command returns no error; a cleanup error leaves UNKNOWN and blocks
interpretation of a valid zero-exit runner frame. `Outcome.Validate` separately
requires confirmed cleanup for both PASS and FAIL.

The historical constant remains unchanged in `protocol.go`, with its provenance
comment updated. The older `nativeci` script construction still references that
historical constant, but the reviewed execution path uses protected transport
and the V2 controller; the legacy script has no execution caller at this source.
The controller wiring test now checks exact V2 substitution, so the correction
is not merely an unused helper.

Disposition: **F2 corrected in source** under SOW19's narrowed correction.
The reviewed reasoning assumes the protected system census/signaling tools and
the controlled guest environment. It does not establish those protections on an
actual machine or prove that an unqualified guest cannot respawn later.

## Test coverage and acceptance boundary

The new census tests run the actual shell template against inert scripts for
`pgrep`, `pkill` and `sleep`. Their PATH contains only the test directory; the
scripts use shell builtins and do not inspect or signal real processes. Cases
cover empty, command-not-found, error status, malformed PID output, output on
no-match status, valid multiple PIDs followed by empty, persistent PIDs and
signaler failure. These are meaningful result-interpretation controls, not a
synthetic `CleanupComplete=true` field standing in for census logic.

Existing controller tests retain the separate propagation proof: a cleanup
command error prevents terminal success even with a well-bound runner frame,
and outcome publication follows cleanup. The positive wiring test asserts the
exact V2 command. There is no newly added single end-to-end test that runs an
inert failing census through the controller and host receipt consumer together.
Likewise, the new census table does not specifically inject an observation
failure after a successful initial positive census. The same checked census
function is used at every stage, so these are additional integration/regression
coverage opportunities, not evidence of an unguarded source branch.

Root supplied isolated request
`8ae7fcf4d922664b4a9fb2c242d169bd3b57e03cbd45727cc7a8e2461fa41531`
as running. This reviewer has not been supplied or independently verified its
terminal receipt, so this document claims source and test-design review only.
An isolated pass must remain bound to its actual source, commands and receipt.

The original review's real-guest requirements remain: kernel credential drop,
protected descriptors and control artifacts, disabled alternate guest command
channels, actual detached descendants and respawn handling, transport loss and
recovery, exact sealed tooling, and independent native/app qualification. Neither
these two repairs nor inert unit tests close that custody boundary.
