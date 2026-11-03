**Created:** 2026-10-31 · **Last-updated:** 2026-10-31 · **Status:** ACTIVE

# Operator direction: complete and deploy the external council's zeoagenda delivery

Given by the operator in chat to the Architect, by 03:32:58Z on 31 Oct 2026. His own words, verbatim:

> in downloads we have zeoagenda-improved-20261031.zip and this feedback: [the external council's summary, kept below as data]. Forward it to the seat, the seat must then complete what is missing such that we can deploy and use this improved version

External council's summary, as data: authenticated task APIs for separately provisioned seats; ordered queues, estimates, dependencies, calendar blocks and capacity previews; recurring-task imports preserving Runtime's occurrence identities; durable reminder requests with restart recovery and cancellation; storage fencing fixes and corrected today-list behaviour. 90 tests pass with race detection; 34 mutation checks pass. Full qualification blocked by denied Unix sockets. Main remaining blocker is in Runtime: its reminder facade restricts ownership to zeocontrolling and has no configured authority provider.

Archive: /Volumes/ZeoWorkCS/zeo-evidence/architect/zeoagenda-improved-20261031/zeoagenda-improved-20261031.zip, sha256 6a644e730accbb8b68909659c98b67da04a958f5e541005f2a65318f403e2299.

## Architect's decisions, 03:32Z

Owner: zeoagenda-maintainer; zeo-rt owns the reminder facade change. Allowance: 4 active hours to a gated PR, checkpoint at 2; zeo-rt 2 active hours. His word covers deploying this. Zeoagenda is the seats' planner: the live target was 31 Oct. Through the normal route: gate, council, signature, merger, then install. No extra preconditions beyond those.
