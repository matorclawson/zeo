# E10 restored: closing a held effectful job as "outcome unknown": proposal

sow: zeocore-SOW-44 rev 2; council disposition of 2026-10-24, item 6.
Author: zeocore maintainer. Status: PROPOSAL, no implementation. This restores the E10 thread (`ZEOCORE-SOW-07`, `-09`) at its smallest. Read at gold main `eea5dde8`, `src/zeo_core/integrations/google/youtube/job.py`.

## 1. What E10 was

A held YouTube publish job (event `held` with a reason) whose hold came from a recorded Broker outcome cannot be recovered: `released` clears the hold but does not advance the attempt, the effect key stays `<idempotency_key[:32]>:<step>:<attempt>`, the Broker replays the recorded outcome, and the job holds again. The studio can append the existing `cancelled` event; the executor then writes a REFUSED receipt with reason `cancelled` and makes no Broker call. Problem: REFUSED and `cancelled` read as "did not happen", which may be false when an earlier or concurrent attempt under the same key was accepted. Option (a), relabelling hold reasons, was recommended in SOW-09; option (b), a new-key retry, was withdrawn until a new-occurrence policy exists. Nothing was built.

## 2. Requirement (from the council)

An operator can stop further attempts and archive a job while the record says "outcome unknown". That is not success, not failure and not non-execution. The original evidence and idempotency identity stay intact. Closing never redispatches. Later reconciliation evidence can be recorded. A new attempt needs an explicit decision that accounts for possible prior execution.

## 3. Smallest state transition

One new job-level event type, added to the closed `EventType` set: `closed_unknown` (actor `studio`), carrying `closed_on` (the hold reason it closed), `step`, and `operator` (the person's reference), plus optional `note`. Later, any number of `reconciled` events (actor `studio`) carrying `evidence_ref` (an opaque reference or digest) and `finding` in `{executed, not_executed, indeterminate}`.

Fold:
- `closed_unknown` is accepted only from a held job; it sets `closed = "unknown"`. It does not clear `held`, does not advance `StepState.attempt`, does not touch the idempotency key.
- A closed job is terminal for the executor: `run` sends nothing (the held check already precedes every effect; a closed check is added beside it). `released` after closure is ignored, as in the existing test for `cancelled`.
- `reconciled` is accepted only after `closed_unknown`; it appends evidence and changes no state that triggers a send.
- `cancelled` keeps its meaning (the operator withdrew a request that was never sent or was provably refused) and is NOT used for an unknown outcome.

Receipt: outcome stays one of SUCCEEDED, REFUSED, AMBIGUOUS. A job closed as unknown writes AMBIGUOUS with `reason` `closed_unknown:<held reason>:<step>` (the token form proposed in SOW-09 section 8: no new receipt field, so older readers still parse it). It is written once and never rewritten by a later `reconciled` event; the reconciliation is in the journal.

New attempt: not a transition of this job. It is a new job with a new idempotency identity, created only with an explicit decision record that cites the closed job's id, its `closed_unknown` event and any `reconciled` evidence, and states that prior execution is possible. Who may authorize that (Runtime's occurrence policy, E10b) is not settled here and is not built.

## 4. What this does not do

No redispatch on closure; no automatic reconciliation (nothing here asks the provider what happened); no new retry path; no general job-management features; no change to the Broker contract; no change to the key rule.

## 5. Tests that would show it (when approved)

Closure from a held job writes the event and an AMBIGUOUS receipt and makes zero Broker calls; a second `closed_unknown` is idempotent; `released` after closure does not reopen; `run` of a closed job sends nothing; closure of a non-held job is refused; `reconciled` before closure is refused; the original `held` event, key and attempt are byte-unchanged; each guard is shown load-bearing by a hand-made mutant.

## 6. Sequencing against actual need

Per the council, implementation is prioritized by actual held jobs or a consumer blocked by their recovery. I do not know of any held job in production. Before approving implementation I ask ZBS (studio) and Runtime two things: whether any held job exists now, and whether the studio's Cancel on a held job currently gives the wrong meaning to a person. If neither, this stays a proposal.

## 7. Decisions requested

| Decision | Owner | Recommendation |
|---|---|---|
| Approve the transition in section 3 as the smallest design | Council | Approve in principle; implement only when a held job or a blocked consumer exists. |
| Is `closed_unknown` + AMBIGUOUS receipt acceptable to Runtime's receipt shape | ZEO-RT | Confirm it, since the shape mirrors Runtime's. |
| Who authorizes a new attempt after unknown closure | Architect with Runtime | Leave open; do not build. |
