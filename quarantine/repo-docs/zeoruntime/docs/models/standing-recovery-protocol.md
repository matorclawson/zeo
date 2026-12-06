# Executable standing recovery protocol

The executable specification is
`internal/standingrecovery/protocol_model_test.go`. Run it with the admitted,
pinned Go toolchain:

```text
go test -race -count=1 -run TestProtocolModel -v ./internal/standingrecovery
```

We use an independent finite-state enumerator in Go, rather than adding a Java/TLC
distribution to this venue's trusted tooling. The admitted Go image can execute
both this specification and implementation regressions. This is an equivalent
bounded executable specification, not a translation of the Go implementation into
TLA+, and not an unbounded proof. Production code does not call the model.

## State and assumptions

One fixed canonical assignment/commission, one standing policy and revocation,
two supervisor generations, two execution generations, a two-attempt abstraction,
one immutable operation with two possible payloads, a retained unknown operation,
and another project's independent operation. Boolean flags represent lease
validity, suspicion, lost response and unrelated progress. Scope and assignment
are constants; there is deliberately no transition that widens them.

Transitions nondeterministically acquire/lose supervisor duty, expire execution,
replace execution, change suspicion, revoke policy, commit either payload under
either generation, lose a response, and advance the other project. Lease expiry
is an observation, not verified death. Neither the model nor implementation
infers process termination from suspicion or expiry. No bounded tool completion,
message delivery, synchronized clocks or accurate failure detector is assumed.

Single-host trusted storage serializes effect admission, replacement and policy
revocation. The implementation adds existing canonical binding and work-ownership
locks. Storage honors flock/atomic rename/fsync and does not roll back accepted
records. The host and same-UID/root are trusted. Host loss, malicious direct writes,
filesystem rollback, native detached descendants and arbitrary external receivers
are outside the model. The canonical checkpoint receiver is immutable/idempotent;
its intent/readback protocol is exercised by implementation crash tests rather
than modeled as a filesystem or disk controller.

## Safety checks

Every explored edge checks:

- Only current, unexpired execution with current supervisor and unrevoked policy
  commits. Generation checks happen at the effect receiver's serialization point.
- At most one logical commit; an accepted payload never changes.
- Unknown outcome never becomes completion or replay permission.
- Supervisor crashes cannot reduce budgets or generations.

Expired renewal, canonical scope validation, payload digest conflicts, canonical
ownership reclamation fencing, atomic audit maintenance, enrollment, native
startup callbacks and clock rebasing are implementation regressions outside this
small abstraction. Do not interpret their absence as model-checking those paths.

## Liveness checks

Safety includes arbitrary repeated crashes and delayed effects. Liveness assumes
a suffix with a valid stable policy, available storage, a surviving supervisor,
and weakly fair scheduling of continuously enabled acquire/replace/independent
work actions. The checker enumerates bounded leads-to reachability and uses
Tarjan strongly connected components to reject fair recurrent components that
could starve recovery or unrelated work. Repeated suspicion may continue; it
cannot create authority or prevent the fair action from running.

Generation/state-space cutoffs are explicit bound terminals, not a claim that
production stops at generation2. The model cannot prove infinite-organization
availability. Implementation tests exercise100 separated recovery incidents under
a rolling window and600 retained review events across compaction. Resource/disk
availability, eventual scheduling and continuing underlying commission authority
remain necessary liveness assumptions. Exhaustion produces durable escalation;
a policy can permit a cooldown probe, and sustained observed health can replenish
restart intensity without resetting consumed commission cost.

## Retained counterexamples and regressions

The checker also executes deliberately broken variants and must find a trace:

| Removed mechanism | Short counterexample | Implementation regression |
| --- | --- | --- |
| Effect-side current sequencer | acquire supervisor; allocate generation1; commit with generation2 | `TestCanonicalReplacementFencesDelayedCheckpointAndReconcilesLostAck`, `TestRecoveryCanonicalCheckpointThroughAuthenticatedRuntimeSocket` also exercise the old generation after replacement |
| Durable deduplication | allocate; commit; lose reply; retry; second logical commit | Same canonical lost-ack test, plus `TestDependencyHoldsAndLostAcknowledgement` |
| Persisted restart budget | allocate; expire; replace; supervisor crash resets budget | `TestSupervisorProcessCrash`, `TestWindowExhaustionHasPolicyAuthorizedCooldownProbe` |

Exact explored state counts, fair-component counts and counterexample traces are
retained in each immutable attempt's verbose test log. The first checked graph
contained680 states with340 valid-policy starting states. Later source must be
checked independently; these counts are not a qualification transferred to it.

## Source principles and concrete consequences

[OTP supervision](https://www.erlang.org/doc/system/sup_princ.html) motivates
one-for-one restart of independent children and intensity within a time window.
We use separate project policy lanes and execution scope lanes in the existing
runtime task owner. Dependent provider/turn/tool custody is retained together;
timeout does not free a live callback slot.

[Failure detector theory](https://www.cs.yale.edu/homes/aspnes/pinewiki/FailureDetectors.html)
separates completeness/accuracy from the stronger knowledge of a stopped process.
Our suspicion state never grants replacement authority or claims termination;
leases and receiver fences provide safety despite false suspicion.

[Chubby sequencers](https://storage.googleapis.com/gweb-research2023-media/pubtools/4444.pdf)
motivate rejection of delayed obsolete owners at the effect receiver. Here the
receiver shares the actual scope lock with ownership transfer; it cannot lag a
transfer by consulting a cached generation.

[Practical specification at Amazon](https://lamport.azurewebsites.net/tla/formal-methods-amazon.pdf)
motivates exploring failure schedules before treating successful tests as adequate
protocol evidence. Deliberately broken models demonstrate that the checker can
find the classes of omission covered by its abstraction.

## Independent correspondence review (September 17 continuation)

This review compares the enumerator to the receiver and controller code, rather
than treating its own assertions or number of states as evidence of coverage.

| Abstract transition | Implementation correspondence | Material abstraction |
| --- | --- | --- |
| acquire-supervisor | `Store.Claim`, scope flock and atomic snapshot | No owner string, process authentication or filesystem stages |
| supervisor-crash-or-expiry | expired persisted supervisor lease, `Claim` after controller restart | Crash and expiry are conflated; no crash while writing |
| replace | `Store.Tick` generation allocation, backoff and restart accounting | Both model Budget and real Attempts count replacements after initial allocation. Rolling window, cost, backoff and cooldown are not modeled. |
| execution-lease-expires | `live` checks in Heartbeat and checkpoint guard | No renewal transition or clock representation; expired-renewal refusal needs implementation tests |
| detector-suspicion-or-recovery | Observe/Detect | An unconstrained Boolean does not validate detector thresholds or freshness |
| revoke | Operator operation commit, serialized with WithRecoveryPolicy and canonical receiver | An atomic abstract Boolean assumes the new issuer/consumer lock discipline; it does not verify device authentication or policy payload parsing |
| commit-g/p | Checkpoint guard and immutable organization checkpoint | Logical commit abstracts intent persistence, canonical write and cached receipt into one step |
| lose-response / retry | retained operation digest and checkpoint readback | Lost response does not model all client crash boundaries or arbitrary external effects |
| unrelated-project-effect | separate runtime task/project, independent canonical checkpoint | Independence is assumed in the graph. It cannot establish absence of shared filesystem/Operator-lock stalls. |

The scope and retained unknown operation are constants. Their preservation is
therefore structural in this model, not a test that actual record loading rejects
widened commissions or that a worker cannot evade dependency holds. The actual
receiver tests and canonical admission checks supply that evidence separately.

The unfenced mutation's shortest trace accepts **future** generation2 while
current generation1 is active. That proves detection of mismatched sequencers,
not specifically the delayed-predecessor scenario. The implementation acceptance
explicitly pauses A, replaces with B, and rejects A. The dedup mutation increments
logical commits after lost acknowledgement; its failed invariant is at-most-one
logical commit. The budget mutation decreases consumed budget on supervisor
crash; it is caught independently of progress. No mutation currently tests a
missing policy digest check, corrupted checkpoint readback or a deadlocking lock
order; those are implementation obligations, not inferred model coverage.

The leads-to test constructs a stable schedule. Alone it establishes a bounded
reachable success path, not universal eventual progress. The separate SCC check
rules out the enumerated bad recurrent components under weak fairness of
continuously enabled acquire/replace/other-work actions, with future revocation
and supervisor failure excluded. It skips singleton components; in this graph
there are no retained self-loop edges and suspicion toggling supplies recurrent
pairs. This argument would need revisiting if transitions or stuttering change.
Generation cutoffs are exploration terminals, **not production escalation**.
Budget exhaustion is effectively outside this tiny graph's useful execution
bound and is demonstrated by durable implementation tests instead. Neither check
proves unbounded availability, recovery during permanent storage failure, native
termination, or starvation freedom of actual filesystem locks.

The admission integration extends the implementation without changing the model's
abstract atomic revoke transition. Its real serialization point is now the
existing Operator journal transaction: a revocation cannot acknowledge while a
supported effect holds that transaction; an acknowledged revocation prevents
subsequent admission. The service acceptance exercises actual production dispatch
and receipt consumption with an isolated enrolled Operator, not a mocked policy
Authority. These tests qualify candidate behavior, not installation of a live
trust path.
