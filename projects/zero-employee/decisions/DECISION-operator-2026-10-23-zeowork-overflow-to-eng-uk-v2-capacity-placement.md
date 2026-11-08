**Created:** 2026-10-23 · **Last-updated:** 2026-10-23 · **Status:** ACTIVE · **Amends:** DECISION-operator-2026-10-23-zeowork-overflow-to-eng-uk-v1.md (it widens item 1 from "heavy runs" to all regular development)

# Operator decision, 2026-10-23 at about 03:2xZ: Runtime places ALL development work by capacity; ENG-UK first now

## The operator's words

> "even regular development should just move to eng-uk, that's the whole point of the runtime allocating and scheduling resources, if the runtime sees that other host has more capacity or is sitting idle, it moves resources there"

Earlier, at about 03:0xZ: "remember that in eng-uk we have 4tb of space, we can't afford to lose zeowork".

## Decided

1. **Placement is Runtime's job, by measured capacity.** Runtime (zeo-rt, with zeo-rt-sched for jobs) places every development workload on the host with the most free capacity, and moves work to a host that is idle or has more room.
   - Workloads include seat sessions, worktrees, builds, gates, tests and renders.
   - Capacity means free disk, idle CPU, free memory and whether the host is reachable.
   - Seats don't choose their own host.
2. **ENG-UK now:** with 4 TB, it's the default for new development worktrees and runs until Runtime measures otherwise. The Mac mini keeps the services that must stay there: Messenger, the mailbox, the evidence store, the council serve, ZEOconnect's operator-side pieces and the studio.
3. **Moving a seat is a reseat,** done by Runtime's reseat process with a handover (REQUIREMENT 569109b4), never by the seat itself. A seat moves at a committed pause, never in the middle of an act.
4. **Nothing is called operational before it's demonstrated.** That means one seat moved and working on ENG-UK, and one job placed there by measured capacity.

## Owners

| Part | Owner |
|---|---|
| The capacity measurement, the placement policy, reseats | zeo-rt |
| Job placement, which extends the existing admission-by-capacity scheduler | zeo-rt-sched |
| ENG-UK's pomar environments | pomar |
| Tracking | the Architect |
