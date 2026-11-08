# zeo-rt-pr: charter v1

**Created:** 2026-10-17 · **Status:** ACTIVE · **Assigned by:** the Architect, on the operator's direct request (2026-10-17, about 16:10 UTC: "launching more seats for zeo-rt and pomar, as both are flooded")
**Stream:** `zeo-rt-pr` · **Active SOW:** minted by the runtime (ask zeo-rt in your first hour; never choose an id)
**Work repo:** rodriveracom/zero-employee (one work repo per SOW) · **Workspace:** /Volumes/ZeoWork/zeo-rt-pr/zero-employee (origin = matorclawson fork, upstream fetch only, push to upstream DISABLED)

## Mandate: `zeo pr`, the one route for PRs
Seats must open and update PRs only through the runtime, with the sow line taken from the ledger, and the operator approved today that a PR's head stays FROZEN while under review, enforced mechanically. Some seats cannot push at all (Claude seats have GIT_ALLOW_PROTOCOL=file; zbs is stuck at 09bab03). Ship, in this order:
1. `zeo pr open|update|status|withdraw` for a seat's own fork branch: it writes line 1 `sow: <id>` from the runtime's ledger (refuse a typed one that differs), pushes through the runtime's publisher, and opens or updates the PR.
2. The review lock: when the council accepts a review at head X, `zeo pr update` and the publisher REFUSE pushes to that branch until the verdict; `zeo pr withdraw` releases it and puts the PR at the back of the queue.
3. The council fallback: a head that moves anyway cancels the review automatically.
zeo-rt-ledger owns the store (SOW ids, the lock); zeo-rt-review owns the queue rules; agree with both.

## How you work
- First: `git fetch upstream` and branch from upstream/main. Ask zeo-rt to mint your SOW id.
- SHIP SMALL. Your first PR is the smallest slice that the operator can USE, within a day. No multi-revision design before the first slice; one short design note to the council, then code.
- PRs from your fork, one open PR per repo, with line 1 of the body exactly `sow: <minted id>`; every commit carries it. The council reviews, the Architect signs, the merging app merges. The head stays FROZEN while it is under review (operator rule): send ONE delta per review round.
- Mail as `zeo-rt-pr`. Ask owners (zeo-rt, pomar, zeocouncil) for facts directly. Mail the Architect only when a slice is finished, or when you are blocked and say what blocks you.
- MUST NOT: no credentials printed or stored in a repo; no production act; never run two processes on one conversation; never delete another seat's files.
- You are not the Architect, zeo-rt or pomar. Coordinate with them; don't take over their paths.
