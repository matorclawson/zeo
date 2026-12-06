**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING

# Independent review of restored-writer snapshot epochs

Reviewed source: `c180e0868fe8bc23263c321b32e444a1313ab9e8`, incorporating
the snapshot fix authored as `06d3113`. This continues
[revision 2](go-only-cutover-review-20260911-rev2.md). The delegated reviewer
did not author the cutover. Scope is the P1 snapshot finding; directory-descriptor
work and CI authorization remain separately owned. No candidate build, test or
host service operation ran for this review.

The original P1 is addressed in the source. `transition.go:120` compares the
latest fence to the last bound snapshot, creates a distinct immutable file for
every later fence, and binds its filename/digest in the next preservation event.
`verifyRecordedSnapshots` checks all recorded epochs, so neither a newly accepted
message omitted from the first epoch nor an acknowledgement advanced during the
restored writer's tenure can be silently lost against that older baseline.
Recovery also creates a fresh fence when the restored writer stopped before
recovery began (`transition.go:393`).

`custody_epoch_test.go` uses the actual relay store and a counting transport. Its
three cases cover preserved A/B, rewound acknowledgement of A and loss of newly
accepted B. It retains the first snapshot bytes, asserts fresh accepted envelopes
and metadata, refuses corrupt state before readiness, and checks effect and
bootstrap counts. These are relevant behavioral tests, not just an existence
check. Their execution was pending when this source review was filed; a receipt
for the earlier source `85d6bc0` cannot qualify this change.

## P2 — A crash between second fence and snapshot binding advertises unusable restoration

Concrete scenario:

1. Apply creates the first accepted-work epoch and interrupts before candidate
   bootstrap; restore the old writer with separate authorization.
2. Resume candidate recovery fences that writer and persists the second
   `old-writer-fenced` event at `transition.go:386` (or line 404 if already stopped).
3. Interrupt before the new `accepted-work-preserved` event at line 165. This
   includes a crash after publishing its snapshot file but before its event.
4. Inspect the current event, which explicitly lists `restore-old`, and invoke
   that action with valid approval and the current digest.
5. `restoreOld` sees the earlier preservation event and calls `checkSnapshot`
   at line 297. The last bound event predates the second fence, so line 172
   rejects the action before plist mutation or bootstrap.

This fails closed: no unsafe restoration or duplicate effect is claimed, and
`resume-candidate` can still bind the missing snapshot. Nevertheless the durable
event promises an action that cannot complete in its own interrupted state.
Either safely capture/bind the current custody before restoration after proving
writer absence, or make the persisted recovery choices reflect the actual
allowed operation. Do not weaken current-epoch checks merely to make restoration
return success.

Add isolated cases for a running restored writer and a restored writer that has
stopped, interrupted both before snapshot publication and before event binding.
Assert exact advertised actions, refusal/success, retained A/B state and zero
extra bootstrap effects. The present test pauses after candidate bootstrap;
it does not reach these boundaries.

The source-level P1 disposition does not close daemon cutover acceptance. This
P2, revision 2's directory-custody finding, isolated execution and native
qualification remain explicit outstanding work.
