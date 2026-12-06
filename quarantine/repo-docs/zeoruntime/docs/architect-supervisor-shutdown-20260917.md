# Shared supervision, startup and shutdown behavior

This increment changes runtime source only. Publication infrastructure and the
prior publication proposal remain frozen. No live service, binding or worker was
changed.

## Shared supervision

The coordinator schedules ownership renewal, lifecycle commands, capacity,
rotation census, standing supervision and outcome reconciliation independently.
Each task has a single-flight key and a cancellation budget (default five
seconds). An operation ignoring cancellation retains its slot until it returns;
a tick cannot create another copy. The pool caps concurrent work at 512 slots.
Rotation execution is serialized by plan, while creation retains its separate
admission lock. A blocked predecessor stop does not lock another rotation's tick.
Late provision/stop/cutover returns cannot advance continuation after cancellation;
uncertain effects cause a held rotation requiring reconciliation.

This isolates these supervisor lanes and rotation plans, not every filesystem
operation. Capacity's internal policy scan and standing-supervision policy scan
still have serial portions within their own lanes. Store I/O can block, and task
capacity exhaustion refuses new tasks rather than growing unbounded goroutines.

## Startup cancellation and late completion

Runtime inspection remains independent of provider restoration. Each startup
gets its own cancellation budget. Acceptance and deadline expiry share a locked
finish decision; successful startup keeps the runtime lifetime context. An
operation returning after cancellation/deadline cannot become accepted startup.
Unreturned startup retains its slot and displays deadline-exceeded plus
`OPERATOR_RECONCILIATION_REQUIRED` without waiting for inference.

A restore failure event compares its exact controller incarnation with the
canonical latest run under the same store transaction. It cannot disconnect a
successor or restore old execution authority. The event escalates unfinished
obligations and unknown effects; it does not complete the obligation, clear its
work claim, or generate a handover receipt. Native driver custody survives failed
initialization, including Codex processes awaiting their first allocated thread.
Pending allocation expiry/stop retains the tombstone until observed exit.

The continuation fixture includes an admitted work packet/session/active attempt,
checkpoint and heartbeat. During blocked restoration another seat produces an
artifact whose bytes are checked, records progress/checkpoint evidence and advances
its heartbeat. Failed restoration records explicit reconciliation escalation.
Opening a second delivery session is refused both for predecessor recovery and
for a legitimately rebound successor while the original work claim is held.
Binding activation and authority to repeat unfinished work remain different facts.

## Bounded shutdown and custody

Shutdown closes task admission, cancels the runtime, requests provider stops and
waits up to six seconds by default. Provider stop requests fan out through eight
workers per driver. API handlers, background loops and the autonomy queue are
included in drainage. After drainage a second provider stop pass reconciles any
start that returned late. Unassigned native allocations count as process custody.

The caller's budget is a bound on waiting, **not a termination claim**. An
unresolved shutdown returns `runtime.shutdown_unresolved_custody_retained`.
While that process remains alive, its coordinator fence stays owned until actual
tracked work returns and reconciliation proves it releasable. Persistent run
claims are never released because of timeout. If the coordinator process itself
exits, the OS releases its advisory lock; unresolved durable run claims still
refuse a successor launch. Process death cannot be made to retain an OS lock.

Private, incarnation-specific shutdown evidence is written under
`service/shutdown/` with fsync. The requested snapshot can remain the latest
record while work is blocked. The reconciled snapshot precedes any fence release
and conservatively says RETAINED at its observation time; it does not assert a
subsequent unlock. In-memory status can report release after actual reconciliation.
A blocked evidence write leaves custody retained while the caller's budget still
applies. Evidence files contain no provider text or credentials.

The report keeps three dimensions distinct:

- Provider termination: UNKNOWN until no owned native process/operation remains.
- Descendant termination: UNKNOWN for legacy native tools. Root-provider exit
  does not establish native Bash/Codex descendant termination.
- External effects: UNKNOWN; cancellation, exit and timeout cannot prove whether
  a filesystem/network effect occurred.

Persistent run-release reconciliation for an already-dead predecessor still needs
its reviewed Operator adapter. This increment does not authorize deleting a run
claim, replaying a commission or manufacturing a safe handover. The restricted
Linux bounded-tool runner remains a separate supported containment boundary;
product-native descendant containment and actual macOS execution are not claimed.

See the new acceptance directory and
[exact native prerequisite](architect-native-execution-prerequisites-20260917.md).
