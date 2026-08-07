---
intake: 2026-08-07-stable-artifact-identity
project: governance-layer
genre: intake
created: 2026-08-07
status: CHARTERED   # -> ruling/RULING-216-detect-and-survive-the-collision.md, GOVERNANCE Master 2026-08-07. Body untouched (append-only, operator-verbatim).
resolved_by: "ruling: RULING-218"   # RULING-216 chartered the COUNTER-RACES half; RULING-218 §3 rules the mechanism (--mint scans refs/remotes/*, names the claimant branch) after the profrodai Sparring measured the peer's claim was PUSHED at a263763, not invisible. The SLUG-DRIFT half stays with RULING-216. Written by GOVERNANCE Master per RULING-214 §2 — the disposition and its receipt land together. 2026-08-07
---
WHAT: zeo mints artifact names, and a citation survives a rename.
WHY: MEASURED today, twice. TWO Masters minted RULING-214 ninety seconds apart - both ran the
section-3 pre-mint check, both correctly read 213 off disk, and the check cannot see a peer
minting concurrently. Separately DS-6 sampled 19 ghost citations: 7 from the restructure,
ELEVEN FROM SLUG DRIFT, 1 gone. So there are two defects, not one: the COUNTER RACES, and the
NAME MOVES. It has happened before and untangling it was expensive because later rulings and
SOWs cite the collided number.
DONE WHEN: `zeo --mint ruling|sow <stream>` emits the next name, and a citation to an artifact
that is later renamed still resolves - both demonstrated on a real rename, not asserted.
NOT THIS: not a hash that REPLACES the integer. 227 landed references use the integer form and
RULING-004 makes them immutable, and a human must still be able to read, type and remember a
citation - RULING-a7f3c2 is neither memorable nor orderable, and the corpus is read by people
before it is read by tools. Not a lock or a central counter service: a separate act from the
work is the kanban card this org refuses. And not a rename of anything landed - RULING-016
section 5 already ruled that renaming landed files breaks every citation pointing at them.
The likely shape, offered not ruled: the INTEGER stays identity, the SLUG becomes free to move,
and a collision is made DETECTABLE AND SURVIVABLE rather than prevented - because a check that
reads disk can never see a concurrent peer, and pretending otherwise is the compliance that did
not prevent today's collision.
