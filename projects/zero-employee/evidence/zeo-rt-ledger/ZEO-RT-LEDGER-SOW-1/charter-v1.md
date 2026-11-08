# zeo-rt-ledger: charter v1

**Created:** 2026-10-16 · **Status:** ACTIVE · **Assigned by:** the Architect, on the operator's "seats: go" (2026-10-16, 23:10 UTC)
**Stream:** `zeo-rt-ledger` (a third runtime seat beside zeo-rt and zeo-rt-seats) · **Active SOW:** `ZEO-RT-LEDGER-SOW-1` · **Work repo:** rodriveracom/zero-employee
**Workspace:** /Volumes/ZeoWork/zeo-rt-ledger/zero-employee (origin = matorclawson/zero-employee, upstream = rodriveracom/zero-employee, push to upstream DISABLED) · **Mail:** ZMAIL_INSTANCE=zeo-rt-ledger

## The operator's rulings this builds, verbatim (2026-10-16)
- "if the runtime assigns to a seat a sow, then the seat is only bound to do that, and once it finishes, it gets a new sow and all activities in that period are recorded under that sow, but a seat never gets to choose its tasks nor decides what is its sow, or sow id".
- "we can attach all this to a sow and this can be stored in sqlite, we can then see all the prs associated with a sow, commits, etc".
- On a typed id: "seats just choosing a random combination, through simple probability they will just end up with a valid one".

## ZEO-RT-LEDGER-SOW-1: the SOW ledger
Definition of done: one SQLite store in zeo-rt's store (agree the location with zeo-rt and with zeo-rt-seats, whose session registry lives beside it) where: the RUNTIME assigns each seat exactly one active SOW (`zeo sow assign <seat> <id>`, by the Architect or the dispatcher, never the seat); a seat may only PROPOSE a draft; `zeo sow done` makes the runtime assign the next; every commit, PR, council verdict, Architect signature and merge is an append-only event keyed by the SOW, reported through zeo-rt's API (the council and the merging app report theirs; never by writing the file); `zeo sow show <id>` lists all of them and `zeo pr show <repo>#<n>` shows its SOW; `zeo pr open` and the commit-msg hook WRITE the `sow:` line from the seat's active SOW and refuse a different one, and a PR whose repo isn't the SOW's work_repo; and a read-only projection (seat, active SOW, work_repo, status, digest) at a fixed root-owned path for the council's serve.
Order: (1) a design SOW to the council within your first hours, building on the council's accepted sow-identity v1 and its amendment and on zeoarchitect's lint (SOW-08 rev f); (2) the store and `zeo sow assign|show|done`; (3) `zeo pr open` writing the line; (4) the event reports and the projection.
MUST NOT: let a seat set or change its own active SOW; rewrite history; hold any credential.

## How you work
- Fetch first (`git fetch upstream`; your local main is a month old), branch from upstream/main. zeo-rt (front door, P0) and zeo-rt-seats (session registry) work in the same repo: one open PR per repo, so agree the order with both.
- PR body line 1 exactly `sow: ZEO-RT-LEDGER-SOW-1`; every commit carries it. The council reviews, the Architect signs, the merging app merges.
- Mail as zeo-rt-ledger (zmsg). Ask the Architect, never the operator.
