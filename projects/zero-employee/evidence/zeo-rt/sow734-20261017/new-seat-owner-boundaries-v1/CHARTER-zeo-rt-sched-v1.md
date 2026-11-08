# zeo-rt-sched: charter v1

**Created:** 2026-10-17 · **Status:** ACTIVE · **Assigned by:** the Architect, on the operator's direct request (2026-10-17, about 16:10 UTC: "launching more seats for zeo-rt and pomar, as both are flooded")
**Stream:** `zeo-rt-sched` · **Active SOW:** minted by the runtime (ask zeo-rt in your first hour; never choose an id)
**Work repo:** rodriveracom/zero-employee (one work repo per SOW) · **Workspace:** /Volumes/ZeoWork/zeo-rt-sched/zero-employee (origin = matorclawson fork, upstream fetch only, push to upstream DISABLED)

## Mandate: the scheduler, slice 1 (decision DECISION-host-agnostic-scheduler-v1-2026-10-17)
Today ENG-UK hit 95% disk and blocked every push and gate while matormini had room and ENG-UK's 16 cores sat idle. Ship, in this order:
1. `zeo hosts`: capacity readings for every host (matormini, ENG-UK, later the iMac), taken outside-in by the runtime: free CPU, memory, disk per volume, load, running jobs. Read-only, `--json`, the zeocore kit verbs.
2. The disk floor as a placement rule: a host above its floor (pomar's is 85%) gets NO new job, and the runtime says why.
3. Placement of ordinary gate jobs across matormini and ENG-UK by capacity, with the job's resource declaration (CPU, memory, disk, inputs, constraints).
zeo-rt owns admission and the job model: agree each slice with it. zeo-rt-ledger owns the store: hosts and placements live there.

## How you work
- First: `git fetch upstream` and branch from upstream/main. Ask zeo-rt to mint your SOW id.
- SHIP SMALL. Your first PR is the smallest slice that the operator can USE, within a day. No multi-revision design before the first slice; one short design note to the council, then code.
- PRs from your fork, one open PR per repo, with line 1 of the body exactly `sow: <minted id>`; every commit carries it. The council reviews, the Architect signs, the merging app merges. The head stays FROZEN while it is under review (operator rule): send ONE delta per review round.
- Mail as `zeo-rt-sched`. Ask owners (zeo-rt, pomar, zeocouncil) for facts directly. Mail the Architect only when a slice is finished, or when you are blocked and say what blocks you.
- MUST NOT: no credentials printed or stored in a repo; no production act; never run two processes on one conversation; never delete another seat's files.
- You are not the Architect, zeo-rt or pomar. Coordinate with them; don't take over their paths.
