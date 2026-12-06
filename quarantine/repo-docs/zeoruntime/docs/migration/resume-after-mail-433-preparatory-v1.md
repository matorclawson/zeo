# Resume-after-mail: preparatory source, not installed enforcement

Parent `zeo-rt#433`, companion `ZEOMESSENGER-SOW-24`. This package implements
the proposed shared closed seat-status projection, rendering, Stop decision
and durable-receipt validation. It does not create another ledger or provide
an installed `zeo continuation` command. Its data must come from the admitted
single Runtime writer proposed in approved seat-ledger design v7.

`Decode` rejects unknown/ambiguous fields and expired/inconsistent
states. `Line` emits bounded inert data and `HeartbeatAsk` names the online seat's own
ACTIVE task; offline PAUSED is a recovery reference, not a live heartbeat. A metadata mail touch never advances the
separate real-progress revision. Requirement v3 adds lifecycle
`online|offline|queued|reviving`: ONLINE without an ACTIVE assignment refuses;
OFFLINE/queued requires handover, stop and slot-release digest assertions from
the verified writer. Hash shape alone verifies no actual provider effects.
Reviving retains an assigned task and placement binding before the first
model turn. A resting disposition on an online assignment grants no ordinary
mutation permission; that assignment/disposition split is an explicit joint
review question, not a silent change to the approved writer.
Queue selection accepts only a complete
same-seat/project ordered queue, proposes a candidate, and neither changes
Nutzwert nor grants ACTIVE. Empty requests the handover/offline workflow;
there is no steady `IDLE_NO_WORK`. A nonempty ineligible queue is blocked,
not silently empty. A pending heartbeat is a nullable writer-issued object;
an offline seat receives no synthetic heartbeat without a SOW.

`Decide` returns a plan. ACTIVE progress resets the no-progress counter but
does not allow ending with open work. Three no-progress refusals are followed
by a required durable `BLOCKED-stuck` transition. `OutputAfterCommit` checks
the same writer/epoch/seat/session/turn/operation, expected revision, progress,
task, count and immutable receipt. It emits native JSON only after that
receipt; a plan alone is never an acknowledgement. Pure replay checks do not
prove store idempotence or CAS implementation: the writer still owes those.

The Claude/Codex metadata parser projects only hook event/session/turn/loop
fields. It ignores transcript and message text without opening anything.
Claude needs an admitted begin-turn receipt; Codex's provided turn id still
needs binding. Hook recursion metadata does not bypass the three-refusal
guard. Actual synchronous hooks, trust/pin installation, outage diagnostic
rate limiting, Runtime lifecycle writes, queue/DONE atomicity and heartbeat
delivery/answer bookkeeping are integration work, not implemented here.

On a missing mailbox/authority, the eventual adapter must follow the reviewed
bounded fail-open policy, emit `{}`, rate-limit diagnostics and retain an
uncertain transport event. It must never forge a resting state or weaken
ordinary mutation admission. There is no filesystem snapshot fallback.

Qualification is ENG-only: race tests of this package and required
`make verify-publish` against exact merged main `a3ce54dc`. Source can be built
on the stacked fork after PR250 merged. A qualified library or fake receipt is
not a production Stop negative test, provider authority or fleet deployment.

Shared Messenger fixture: `internal/seatcontinuation/testdata/status-v2.json`.
Its synthetic receipt fields confer no real authority. Runtime tests check the
exact fixture lines/errors, including omitted nullable fields and stale status.
