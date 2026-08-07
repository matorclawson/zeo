---
intake: 2026-08-07-stream-occupancy
project: governance-layer
genre: intake
resolved_by: "ruling: RULING-221"
created: 2026-08-07
status: CHARTERED   # -> ruling/RULING-221-the-migration-took-the-worktrees-away.md, GOVERNANCE Master 2026-08-07. Body untouched (append-only, operator-verbatim).
---
WHAT: a seat can tell, off disk, whether another seat is already working a stream - and the
tool says so before the work starts, not after two sessions produce two SOWs claiming the same n.
WHY: it has happened at least twice. A seat reads the board, sees a chain it could advance, and
takes it - because NOTHING ON DISK SAYS A STREAM IS OCCUPIED. `--locate` reports the tail; it
does not report whether someone is sitting in it. Today two Master sessions each had a DS-6
subagent live against one chain, both computing n:8, and only luck put them in a reading phase
when it was noticed.
DONE WHEN: `zeo --locate <stream>` prints OCCUPIED with the incarnation and date when the tail
carries a WORKING status, and `--triage` renders an OCCUPIED bucket - both DERIVED from filings
that already exist, adding no new field a seat must remember to write.
NOT THIS: NOT a claim field, a lock file, or an acked_by. A separate act from the work is a
kanban card - nobody does it and it rots, which is the reasoning that kept acked_by out and it
holds here. The signal is ALREADY FILED: RULING-202 made DRAFT/DESIGN/PROGRESS/RULING-REQUESTED
working states and Rev 16's terminal-state rule says a chain's last SOW at a committed pause is
RESTING, so a WORKING tail ALREADY MEANS a seat is in there - nothing reads it that way yet.
`incarnation` is the discriminator: two seats have different ones, a resuming seat has the same.
And not a guarantee: the window between spawn and first filing cannot be closed without the
claim act this rejects. Make the TAIL authoritative and accept that window - the failure seen
twice was two seats working a stream for a whole session, not two racing in the first minute.
