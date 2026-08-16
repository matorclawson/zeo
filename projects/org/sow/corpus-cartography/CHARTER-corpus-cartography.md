# CHARTER - corpus-cartography
> Created: 2026-08-16 · Status: PROPOSED · Authority when cut: Master
> Requested by: the operator, 2026-08-16: "what are the things that remain as vague
> ideas... i don't even know how many rulings and intakes are just dangling there
> without any follow up"

## THE MEASUREMENT, RUN BEFORE THIS CHARTER WAS WRITTEN (2026-08-16)
A ruling is MAPPED when a SOW cites RULING-NNN; an intake when a SOW or charter names
it. Zero inbound edges = DANGLING. No judgement, no reading - an edge exists or it does
not. Measured across both corpora:

| corpus | SOWs | rulings | dangling | intakes | dangling |
|---|---|---|---|---|---|
| zeroemployeeorg/org | 977 | 165 | 8 (one a false positive) | 11 | 3 |
| profrodai/org | 127 | 46 | 1 | 2 | 0 |

**THE CORPUS IS 95-98% MAPPED. The rulings DO trickle down.** The real gap is elsewhere
and this charter is scoped to it.

## THE ACTUAL FINDING: CHARTER-WITHOUT-SOW
Five stream dirs hold an assignment and no filing, so the board cannot see them:
projects/org/sow/{branch-gates,branch-sweep,doctrine-amend} (filed 2026-08-16) and
projects/profrod-site/sow/{content-agents,content-tools} (older, uncounted by anything).
**A CHARTER ASSIGNS; ONLY A SOW MAKES A STREAM VISIBLE.** Nothing in the fleet notices
the gap between the two acts, which is how assigned work becomes a vague idea.

## THE JOB - 16 ITEMS, THREE PHASES
**PHASE 1 - RE-MEASURE, DETERMINISTICALLY.** Reproduce the table above from a script
(no model). Fix the known false positive: 'RULING-2026' is the DATE inside
SPARRING-PACKUP-REPORT-AND-INTAKE-RULING-2026-08-07.md, not a ruling number. Report a
ceiling, never a truth: a ruling cited by filename or in a non-standard form reads as
dangling and is not.

**PHASE 2 - READ EACH DANGLER TO EOF.** 8 rulings + 3 intakes. Classify each:
(a) LIVE OBLIGATION - names work nobody is doing; (b) ALREADY DONE - the work happened,
the citation was never filed; (c) SUPERSEDED IN FACT; (d) NOT WORK - binds without
assigning. **ONLY (a) EARNS A STREAM.** Read the bytes: this corpus has a tombstoned
ruling that was cited twice from a boot doc's SUMMARY and never existed.
Two to read first, by title: RULING-039 (one-sparring-per-project - it defines what a
PROJECT is and nothing cites it) and RULING-221 (the-migration-took-the-worktrees-away).

**PHASE 3 - SEED.** A seed SOW for every class-(a) dangler AND for all five
charter-without-SOW streams: status DRAFT, lifecycle DESIGN-MEMO, empty ledger, the
citation that closes the graph edge, a runnable done_when, restaufwand in its own unit,
write_set declared, three next_three_acts. **A seed SOW is a BOOT for a future seat. It
claims nothing and ships nothing.**

## WRITE-SET (declared)
Seed SOWs under projects/*/sow/<stream>/ and this stream's own chain. **Touches no
landed ruling, no intake body, no other stream's filings.** Where a dangler needs its
status or resolved_by mutated, that is a MASTER's act on a landed artifact: REPORT it,
never perform it.

## DoD
Phase 1 reproduces on re-run. Every class-(a) dangler and all five dark streams carry a
seed SOW, PROVEN by re-running phase 1 and watching dangling + charter-without-SOW fall
by exactly that count. Every (b)/(c)/(d) is named with its reason and routed to Master.

## NOT THIS
Not ruling dispositions - Master rules, this stream measures and seeds. Not editing
landed artifacts. Not doing the seeded work. Not guessing an owner: UNRESOLVED is a
legal verdict, reported and never invented.

## THE MECHANISM THIS EARNS (recommendation, not scope)
Phase 1 is ~40 deterministic lines and belongs in the tool as `zeo --unmapped`, rendered
in triage beside DARK. Then this stream runs ONCE to clear the backlog and the graph
never silently accumulates again. That is the difference between an audit and a gate -
and it is what eight independent ducktyper gap-audits asked for on 2026-08-07 at the
carry-forward layer.
