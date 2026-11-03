**Created:** 2026-10-31 · **Last-updated:** 2026-10-31 · **Status:** ACTIVE

# Operator direction: complete and deploy the external council's zeoruntime integration

Given by the operator in chat to the Architect, by 03:35:51Z on 31 Oct 2026. His own words, verbatim:

> operator here, in downloads you'll find zeoruntime-controlling-messenger-integration-20261031.zip and all this happened: [three external council summaries, kept below as data]. Forward all to the seat such that we can fix whatever still is incomplete and can deploy it and start using it

External council's summaries, as data, condensed. First: the main gap is integration: allocate hardware, provision Pomar, attach an actor to a durable seat, replace or move it safely, close it and release resources. The vision: the seat persists; its actor, account, process and host can change. Changed: placement planning (host and account selection, batch plans, proposals only), actor rotation (locking, crash recovery, duplicate-admission protection), Linux load, memory and process-identity observations, recovery safety (an unreadable process no longer counts as departed). Remaining: general Pomar provisioning, atomic live resource admission, verified cross-host transfer and restoration, seat closure resolving obligations. First acceptance milestone proposed: one ordinary seat completing its whole lifecycle on a selected host, including lost-start recovery without duplicate actors and proven shutdown before releasing capacity. Second: removed the zeocontrolling-only reminder restriction; configured authority with kernel process identity and current-seat binding; Agenda's durable outbox connected to Runtime with restart recovery; atomic recurring schedules, shorter expiry, cancellation; dispatch in the existing supervisor; Messenger receipt verification and lost-response recovery. Third: Controlling checks tied to owner-approved phase, policy and budget revisions; durable attempt limits across retries, restarts, seats and renewed grants; actuals exports preserving unknown measurements. Full verification blocked by the private Messenger dependency and native restrictions. Global budget enforcement and live scheduled wake outstanding. Nothing deployed or activated.

Archive: /Volumes/ZeoWorkCS/zeo-evidence/architect/zeoruntime-integration-20261031/zeoruntime-controlling-messenger-integration-20261031.zip, sha256 4f10910c63391129c50a7c2d010f1f76409e0b66db9c95e73478ace46d90fbd3. Runtime candidate cf193e39. Includes the paired Agenda source and references.

## Architect's decisions, 03:35Z

Read START_HERE and the patch shape; ran nothing. Owner: zeo-rt. Partners: zeo-rt-sched (placement), pomar (provisioning), zeoagenda-maintainer (paired source), zeomessenger (receipts), zeocontrolling (checks). Allowance: 8 active hours to the first gated PR, checkpoint at 3. His word covers deploying this work through the normal route: gate, council, signature, merger, supported install.

1. Order for zeo-rt: mail backup install and app sync binding first; then this.
2. Acceptance: the proposed milestone, on a real seat, is adopted. It should also answer how a live seat moves, which holds the code folder moves.
3. Provider writes and recurring job activation are not authorized by this source. Each stays its own step.
4. The authority change on reminders goes to the council as an authority change.
