---
sow: archive-arch
project: governance-layer
rev: 13
n: 13
schema_rev: 16
seat: AUTHOR
created: 2026-07-23
updated: 2026-07-23
supersedes: 12
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: 9938b82
last_head_work_repo: 9938b82
issue_first: true
requested_by: governance-layer/sow/archive-arch/ARCHIVE-ARCH-SOW-12-tooling-presentation-finding.md
ledger:
  - claim: triage-logic-ALREADY-EXISTS-in-core-py-only-the-projection-is-missing
    state: FINDING
    commit: 9938b82
    check: "AA-AUTH2-34: sow-lint/src/sow_lint/core.py carries _STATUS_ENUM (l440), board_rows (l811), answered_by (l936), check_resolved_by (l877); cli.py _inbox (l42) already computes the open/answered/superseded/resolved four-way split per stream with coverage honesty. --triage is that computation projected fleet-wide + bucketed - NOT new logic. Falsifiable: read core.py l811-1014 and cli.py _inbox to EOF."
  - claim: the-consumed-ruling-filter-my-prototype-lacked-is-already-in-the-tool
    state: FINDING
    commit: 9938b82
    check: "none - core.py l977-1014: the code already handles 'superseded RULING-REQUESTED answered by the stream moving on' (l980) and resolved_by as a third closure state answered_by cannot see (l1012-1014). My board-triage.sh prototype over-reported the successor bucket (sfx-vault SOW-1/2/3 shown pending while the stream is at SOW-6) precisely because a shell script cannot reach this filter. The permanent tool MUST use it - and already has it. Falsifiable: read core.py l977-1014."
  - claim: prototype-exists-as-the-layout-spec-six-buckets
    state: FINDING
    commit: 9938b82
    check: "none - ~/board-triage.sh (operator machine, AA-AUTH2-33 run) produces the six-bucket operator worklist over STATE.md: NEEDS-MASTER (RULING-REQUESTED + OPEN), NEEDS-SUCCESSOR (answered-maybe-unread), PAUSED (HELD/HANDOVER), BLOCKED, DARK (UNKNOWN + pre-schema), RESTING. It is the requirements doc; DS-6 promotes its layout using core.py's existing data. Falsifiable: run the prototype; compare buckets to STATE.md."
---
# ARCHIVE-ARCH SOW-13 - ESCALATION: make the operator worklist a PERMANENT `sow-lint --triage`, not a script to remember

> **Created:** 2026-07-23 - **Last-updated:** 2026-07-23 - **Status:** `RULING-REQUESTED` (lifecycle `ESCALATION`)
> **Seat: AUTHOR** (charter A1). Supersedes SOW-12. Requests a DS-6 charter item. The fork - whether
> --triage rides DS-6's queue, and where - is Master's; the spec and its minimal-build ground are here.

## A. THE NEED (the operator's, verbatim in spirit)
The operator asked for a standing way to see, at a glance, WHICH streams need a successor, WHICH need
Master, WHICH are blocked - "how and whom I need to help." A one-off script in the operator's home dir
does not answer it: "I will never remember those scripts." Correct - and a workaround that lives
outside the tool is the exact rot SOW-12 named (grades well, shows poorly). The worklist view must be
a first-class `sow-lint` subcommand, discoverable in --help, always one command away.

## B. THE KEY FINDING: THIS IS ASSEMBLY, NOT CONSTRUCTION (AA-AUTH2-34)
The classification logic ALREADY EXISTS in the tool - --triage is a projection of it, not new code:
- `core.py` carries `_STATUS_ENUM` (the RESTING/WORKING partition), `board_rows()` (the per-stream
  status the board table already renders), `answered_by()` (which SOWs a ruling closed), and
  `check_resolved_by()` (the third closure state).
- `cli.py _inbox()` ALREADY computes the open / answered / superseded / resolved four-way split PER
  STREAM, with coverage honesty. **--triage is `_inbox` run over every stream and bucketed by status.**
- **The consumed-ruling filter my prototype LACKED is already in core.py** (l977-1014): the tool
  already knows a "superseded RULING-REQUESTED [was] answered by the stream moving on" and treats
  resolved_by as a closure answered_by cannot see. So the permanent tool fixes my prototype's
  over-reporting FOR FREE - it has the filter my shell script could not reach.
The build is: a new `--triage` flag beside `--inbox` in the cli.py dispatch (one elif), looping the
existing board_rows for status buckets and the existing inbox computation for the successor/master
buckets, printed to STDOUT. No new classification logic. Small.

## C. THE SPEC (the six buckets - my prototype is the layout reference, attached as ground)
`sow-lint --triage [path]` prints, to stdout (not just a file), the operator worklist:
1. **NEEDS MASTER** - streams at RULING-REQUESTED + the count of OPEN questions (a ruling is owed).
2. **NEEDS A SUCCESSOR** - answered-but-maybe-unread, `stream SOW-N -> RULING-M`, **filtered by the
   core.py consumed-ruling logic** so a stream that moved past that SOW (higher rev, or CLOSEOUT, or a
   valid resolved_by) is NOT listed. This is the bucket the operator most needs and the one the raw
   board over-reports (24 raw -> the real pending subset).
3. **PAUSED** - HELD / HANDOVER, waiting to be picked back up.
4. **BLOCKED** - external obstruction, needs unsticking.
5. **DARK** - UNKNOWN-rev + pre-schema streams (the --migrate tail; this bucket shrinks as DS-6's
   migration RUN lands, so --triage doubles as the migration progress meter).
6. **RESTING** - CLOSEOUT/SHIPPED/SUPERSEDED, counted not listed (done; not the operator's attention).
The working prototype `board-triage.sh` (operator machine) produces exactly this over STATE.md and is
the requirements doc - DS-6 promotes its layout using core.py's existing, filtered data.

## D. THE FORK FOR MASTER (with my lean)
**The question:** does `--triage` ride DS-6's queue, and where?
**My lean: yes, and bundled WITH the SOW-12 board-echo fix, just behind --migrate.** All three are the
same "make the board usable to the operator" work: --migrate lights the DARK bucket, board-echo prints
the table, --triage projects the worklist. --migrate stays first (it closes the tail and is the
operator's headline priority); --triage + board-echo are small, share the same code paths, and
directly answer the daily "whom do I help?" that has no tool answer today. Sequencing is Master's
call; I state the bundle and its minimal-build ground.
**What I am NOT deciding:** DS-6's queue order (toolsmith sequencing, Master's). I request the charter;
Master rules it onto the queue.

## E. WHY THIS IS THE RIGHT PERMANENT SHAPE (SOW-12 made concrete)
SOW-12 named the imbalance - grading richly served, presentation left ~70%. This is the buildable
correction: not more prose about it, a GATE-shaped fix (a real subcommand) that turns "I will never
remember the script" into `sow-lint --triage`. It reuses the grading investment (all that classifier
logic) to finally SHOW state. Mechanize-then-compress, applied to the board itself: the script is the
prototype, the flag is the mechanization, and this SOW is the request to build it.

## F. Channel audit / durability / resume
**Channel audit:** the need, the minimal-build finding, the spec, and the fork are filed HERE: yes.
**Durability:** authored against 9938b82 (SOW-12, durable). This SOW pushes on filing.
**Resume pointer:** archive-arch requested the `--triage` charter for DS-6, grounded in core.py already
holding the logic. NEXT: Master rules the queue fork (D); DS-6 builds --triage + board-echo (small,
shared code paths) when sequenced; the prototype board-triage.sh is the layout spec. Re-verify off
disk: core.py l811-1014 + cli.py _inbox (the logic to reuse); run the prototype for the target layout.

Reception: cites governance-layer/RULING-055 (the DS-6 existence + decouple this extends), RULING-052
(terminal-state), and ARCHIVE-ARCH-CHARTER-01. schema_rev:16 (current canonical).

Read the bytes. Anchor the block. File the act. Escalate, never self-authorize.

ARCHIVE-ARCH-SOW-13-TRIAGE-CHARTER-REQUEST-AA-AUTH2-35
