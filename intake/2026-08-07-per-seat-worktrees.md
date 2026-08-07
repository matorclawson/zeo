---
intake: 2026-08-07-per-seat-worktrees
project: governance-layer
genre: intake
resolved_by: "ruling: RULING-221"
created: 2026-08-07
status: CHARTERED   # -> ruling/RULING-221-the-migration-took-the-worktrees-away.md, GOVERNANCE Master 2026-08-07. Body untouched (append-only, operator-verbatim).
---
WHAT: a seat's checkout and index are its own, so no seat's git operation mutates another's.
WHY: FOUR independent payments on 2026-08-07, from four seats in three lanes. (1) The quackverse
Master deadlocked: one local main, one identity, 4+ seats, 8 pending commits with 5 foreign -
obey the push guard and nothing ever pushes; push anyway and you publish everyone. (2) Two
Masters minted RULING-214 ninety seconds apart. (3) A Master staged while ANOTHER Master's
RULING-115 and MASTER-SOW-07 sat in its index - explicit pathspec kept them out, and that is the
only thing that did. (4) A Sparring's `git switch` moved a shared tree off a peer's branch, which
on this host IS a mutation of another seat's workspace. THE RELAY ERA GAVE EVERY SEAT ITS OWN
WORKTREE BY CONSTRUCTION; the migration to one host with several concurrent seats removed that
without anyone deciding to.
DONE WHEN: two seats work the same repo at the same time and neither can see or disturb the
other's checkout, index, or branch - demonstrated by running them concurrently, not asserted.
NOT THIS: NOT a pre-push hook. The quackverse Master measured that it makes the deadlock WORSE -
it enforces the halt, and the halt IS the failure, so it hardens the thing it looks like it is
fixing. NOT a rule telling seats to be careful with switch and add: this is the fourth payment
and care has already failed four times. And NOT a change to RULING-001's trunk guard by anyone
acting alone - it is org-shaped, it is filed as a quackverse M2M round, and it rides RULING-021.
The likely shape, offered not ruled: `git worktree add ../<repo>-<seat> <seat>/<branch>` per
seat, plus an interim pre-switch probe that REFUSES on a foreign branch or a dirty tree rather
than proceeding.
