---
sow: gov-master
project: governance-layer
rev: 7
n: 7
schema_rev: 16
seat: MASTER
created: 2026-07-23
updated: 2026-07-23
supersedes: 6
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: e3e5beb
last_head_work_repo: e3e5beb
issue_first: true
ledger:
  - claim: eight-rulings-landed-since-checkpoint-six
    state: SHIPPED
    commit: e3e5beb
    check: "052 terminal-state + CLAUDE.md Rev 16; 055 decouple + DS-6 existence; 059 seat definition at org scope + skill fold; 060 triage grant; 061 DS-6 build clearance; 063 + 066 the open-row sweep; 064 the generated-artifacts doctrine. Verify: ls ruling/ governance-layer/ruling/ and sow-lint each"
  - claim: the-open-queue-was-an-instrument-artifact-26-of-33-disposed
    state: SHIPPED
    commit: "046b97e"
    check: "RULING-063 s1-s3 + RULING-066 s1/s5: 26 rows closed by answers that already existed (on-disk resolvers, stream progression to CLOSEOUT), ZERO by fresh adjudication; 7 remain (3 routed to quackverse, 4 unread). The only real adjudication this stretch was editorial-recon's merge collision (064)"
  - claim: ds-6-exists-cleared-and-two-items-deep
    state: SHIPPED
    commit: "9e19f95"
    check: "governance-layer/sow/ds-6/ holds CHARTER-02 (+A1) and ds-6-SOW-01 (DESIGN, committed 9e19f95); RULING-061 cleared the --migrate build with two directives (Class-A scope; reconstructions never carry a WORKING status); RULING-060 put --triage + board-echo at item 2"
  - claim: four-defects-found-tonight-all-routed-to-item-2
    state: FINDING
    commit: e3e5beb
    check: "none - each recorded in a landed ruling with its reproducer: (b) resolved_by-blind board (063 s1); (c) rev-matcher pinning, editorial-recon rev-p vs rev-v (063 s3); (j) rows keyed on sow: while dirs differ, track-A at track-a (064 s4); (k) multi-family dirs defeat every name-based ordering (066 s4). All four are binding requirements on --triage before its code exists"
---
# GOV-MASTER SOW-07 - the sweep, the toolsmith, and a board that could not see its own corpus

## A. The stretch
Legislated the terminal-state rule on a stream's own evidence (052 + Rev 16), ruled the
migration DECOUPLE and gave DS-6 real existence (055), defined `seat:` at the scope it
always needed while owning the defect that hid it (059), granted and cleared the
toolsmith's first two items (060/061), unblocked a stream stuck between two live orders
without weakening either (064), and swept the board's 33-row open queue down to 7 by
finding answers that already existed (063/066).

## B. What the sweep actually proved
The queue was never a queue. 26 of 33 rows had been answered days or weeks earlier and
rendered OPEN because the board could not see resolved_by, could not order rev-lettered
chains, could not map stream ids to dirs, and could not order multi-family dirs. The
operator was being told to help streams that needed nothing. Every one of those four
defects is now a binding requirement on --triage, each with its reproducer in a landed
ruling - the mistake-to-gate loop, applied to the instrument that reports the mistakes.

## C. Open, with owners
quackverse Master: repo-hygiene's 3 rows (066 s2). This seat's successor: llmals-hud's
4 rows, unread by design (066 s3). DS-6: item 1 --migrate, then item 2 with the four
requirements. archive-arch: re-spawns on batch-ready. editorial-recon: executes 064 s1
and reports which path ran. Sparring: the bundle now carries 046-A1, 052, 055, 059,
060, 061, 063, 064, 066 and CLAUDE.md Rev 15/16.
UNVERIFIED OBSERVATION, recorded not asserted: the board's counts moved 33/25 to 26/32
across the 066 landing - seven rows flipped OPEN to ANSWERED by a mechanism this seat
did not verify. Check it before trusting it.

## D. Channel audit
All decisions this stretch are filed as rulings; this record banks them. YES.

## Resume pointer
Cursor GM-07 (SHIPPED / CLOSEOUT-RECORD). Successor: TOPOLOGY.md -> RULING-047 (counter
law) -> 055 (the sequence) -> 052/059 (schema) -> 063/066 (what the board's rows really
mean) -> the board with defects (b)(c)(j)(k) in hand. First acts: llmals-hud's four rows
from bytes; check the unverified count-flip in C; byte-review DS6-SOW-02 when it lands.
The fresh-session recommendation of SOW-05 sD and SOW-06 sD stands, now thrice-stated.
GM-SOW-07-SWEEP-AND-TOOLSMITH
