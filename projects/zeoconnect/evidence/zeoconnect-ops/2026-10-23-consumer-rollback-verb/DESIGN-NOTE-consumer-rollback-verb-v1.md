sow: zeoconnect-ops-SOW-11

**Created:** 2026-10-23 · **Status:** `DESIGN` (nothing built or run)

# Design note: a reviewed consumer rollback verb (2026-10-23)

Assigned by the Architect after the 0.1.61 incident (msg-architect-architect-zc-incident-closed-freeze-lifted-20261023): "a reviewed rollback verb (SOW-11)", so a bad release can be undone without waiting for a merge. In the incident the only supported rollback was the #231 revert merge, 21:39:35Z merge to 21:48:50Z live (9 min); a hand rollback does not exist because the README allows rollback only to the predecessor the actuator recorded, and only as part of a failed activation.

## What exists (read from zeoconnect upstream/main d5396ee8)
- Engine: `_rollback_intent` and `_rollback` switch back to `intent.predecessor` through `host.switch(target, predecessor)`, verify the predecessor, read back WEB and Broker, and write a receipt. It only runs inside a failed activation.
- Host retains `KEEP = 3` releases (target, predecessor and one more). The actuator refuses a switch unless `current` is what the caller says (the "current changed" guard) and the generation fence matches.
- CLI verbs today: build, run, hold, status, clear. No rollback verb.

## Proposal: `zeoconnect-web-consumer rollback --state S --to <retained release dir> --reference <message id> --generation G` (smallest shape)
1. Takes the state lock (refuses `busy` if a pass runs, like `hold`), checks the generation, refuses unless `--to` is one of the releases the HOST retains and it verifies (same `host.verify` call as the engine). It cannot name a release the host does not hold; a caller cannot introduce code.
2. Opens a hold first, citing the reference, so no pass deploys while it works; writes a rollback intent (same record shape as `_rollback_intent`, attempt `<name>-manual-rollback`).
3. Calls `host.switch(current, to)` (same guard), restarts the Broker as the engine does, runs the same WEB and Broker readbacks, writes a receipt `rolled back (by hand)` and an alert.
4. BURNS the withdrawn release (a receipt marking its sequence withdrawn), so the next pass does not redeploy the feed head that was just rolled back; the engine already burns a release that fails its activation, and this reuses that mechanism (to be verified in code before building).
5. Leaves the hold OPEN. Only `clear --reference` (by a person, citing the fix release) lets passes resume; the next pass then deploys the first feed entry newer than the burned one (the fix-forward).
6. Never touches migrations; refuses if the rollback target is older than the last applied-migrations clearance unless the caller passes the recorded digest (schema safety, as the owner stated for 0.1.59: "no migration since").

## Who initiates and authority
Initiator: a person with the consumer's local shell (me, on the Architect's or owner's recorded word). Authority: the Architect's decision or the product owner's conditional word (as on 10-23), cited in `--reference`. The verb is local to the consumer; the host effect still goes through the root actuator and its generation fence, so nothing new is trusted.

## Tests I will write (isolated, no production)
Refuses a target the host does not retain; refuses when a pass holds the lock; refuses wrong generation; switch failure leaves the hold and a clear receipt; the burned release is not redeployed by the next pass; clear resumes with the next newer entry; Broker-not-restarted fails the readback; a crash between switch and receipt is reconciled by the next pass from host truth.

## Not in scope
Pinning the consumer to a version indefinitely (a hold already stops deploys); the Broker apply op (separate); changing the actuator.

## Review route
New branch from upstream/main, `sow: zeoconnect-ops-SOW-11` in every commit, head-bound gate on eng-uk-0006 (private clone needs the Architect's exception), maintainer review (zeoconnect), council, Architect signature.
