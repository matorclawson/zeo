---
sow: archive-arch
project: governance-layer
rev: 14
n: 14
schema_rev: 16
seat: AUTHOR
created: 2026-07-23
updated: 2026-07-23
supersedes: 13
status: HANDOVER
lifecycle: HANDOVER
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: f97e90f
last_head_work_repo: f97e90f
issue_first: true
requested_by: governance-layer/sow/archive-arch/ARCHIVE-ARCH-SOW-13-triage-charter-request.md
ledger:
  - claim: ruling-060-RECEIVED-triage-plus-board-echo-chartered-as-DS6-queue-item-2
    state: FINDING
    commit: f97e90f
    check: "governance-layer/ruling/RULING-060-triage-grant.md exists on disk (AA-AUTH2-37 [C]); the NNN/SOW13_PATH placeholders were relay-text artifacts, absent from the filed bytes (placeholder grep returned EMPTY). It GRANTS --triage + the SOW-12 board-echo fix as ONE DS-6 SOW at queue position 2 behind --migrate, mandates core.py's consumed-ruling filter for the NEEDS-SUCCESSOR bucket, and makes the DARK bucket the migration burn-down meter. This SOW's citation is the receipt. Falsifiable: read RULING-060 to EOF."
  - claim: chain-head-returned-to-RESTING-per-RULING-052
    state: FINDING
    commit: f97e90f
    check: "none - SOW-13 closed on status:RULING-REQUESTED, a WORKING status (RULING-052 s1 enum). Its request is now answered (RULING-060), so per s1(a) the next rev closes at a RESTING status citing the relieving ruling. This SOW is that rev: status:HANDOVER (RESTING), s1(b) shape - the seat PAUSES with the RUN ahead, it is not relieved. Falsifiable: re-read RULING-052 s1; confirm HANDOVER is in the RESTING set."
  - claim: DS-6-is-live-and-designing-migrate
    state: FINDING
    commit: f97e90f
    check: "governance-layer/sow/ds-6/ holds DS6-CHARTER-02-build-migrate-first.md AND ds-6-SOW-01-reception-and-migrate-design.md (AA-AUTH2-37 [D]) - the toolsmith seat is spawned, chartered, and has filed its first SOW designing the generator. The gap SOW-10 named (tool unbuilt because builder unspawned) is CLOSED at the staffing layer. Falsifiable: ls governance-layer/sow/ds-6/ ; read ds-6-SOW-01 to EOF."
---
# ARCHIVE-ARCH SOW-14 - HANDOVER: RULING-060 received, the chain head returns to RESTING, the seat pauses with its RUN ahead

> **Created:** 2026-07-23 - **Last-updated:** 2026-07-23 - **Status:** `HANDOVER` (lifecycle `HANDOVER`)
> **Seat: AUTHOR** (charter A1). Supersedes SOW-13. A terminal-state close per RULING-052 s1: SOW-13's
> head was `RULING-REQUESTED` (WORKING) and its request is answered (RULING-060), so the chain's last
> word moves to RESTING. Deliberately short - everything substantive is already filed in SOW-08..13;
> this receives the ruling, moves the status, and records the delta.

## A. RULING-060 received (the receipt is this citation)
The triage charter request was GRANTED as leaned: `sow-lint --triage` (the six-bucket operator
worklist to stdout) and the SOW-12 board-echo fix ship together as ONE small DS-6 SOW at **queue
position 2, immediately behind --migrate**. Three specifics bind and all three sharpen what SOW-13
asked for:
- **s2.1** mandates core.py's consumed-ruling filter (l977-1014) for the NEEDS-SUCCESSOR bucket - my
  prototype's over-reporting (sfx-vault shown pending at SOW-1/2/3 while the stream sits at SOW-6) is
  the named defect it rules against. The permanent tool fixes the flaw the shell script could not reach.
- **s2.2** makes the DARK bucket the **migration burn-down meter**: its count at each --triage run is
  the RUN's public progress, and the visibility RUN's completion claim may cite it. This is a
  sharpening SOW-13 did not ask for and did not think of - one command will answer both "whom do I
  help?" and "how far along is the migration?"
- **s2.3** rules the prototype a LAYOUT SPEC, not the implementation: on the flag shipping, the
  operator DELETES board-triage.sh. That is the only durable close to "I will never remember those
  scripts" - the workaround dies rather than persisting as a second source of truth.
Citation note: RULING-060 is above the RULING-047 s1 qualification threshold (<=045) and single-
occupant, so it cites bare. The `ruling: "NNN"` / `SOW13_PATH` placeholders seen in relay text are
NOT in the filed bytes - verified empty at AA-AUTH2-37 [C].

## B. The delta since SOW-11 (what changed while this seat was closing)
**DS-6 is real and working.** `governance-layer/sow/ds-6/` now holds CHARTER-02 (build-migrate-first)
and `ds-6-SOW-01-reception-and-migrate-design.md` - the toolsmith has filed its first SOW and is
designing the generator. The gap SOW-10 named - the migration never started because the tool was never
built, because the builder was never spawned - is now CLOSED at the staffing layer. The tool itself is
still unbuilt; that is DS-6's live work, not a blocker anyone else owns.

## C. Chain state (readable, RESTING)
SOW-08 `c77110a` escalation -> SOW-09 `960bb47` + A1 `9674068` handover/citation-forward -> SOW-10
`e1979af` self-correction (the empty center) -> SOW-11 `43ce390` terminal close -> SOW-12 `9938b82`
presentation FINDING -> SOW-13 `f97e90f` triage request -> SOW-14 (this) HANDOVER. Every rev durable
on origin; every request answered (046/055/060); citations current; reviewed through canonical Rev
14->15->16. The tail is readable.

## D. What remains, and whose it is (unchanged - stated so the successor does not re-derive it)
1. **DS-6 builds `--migrate`** (queue 1), then `--triage` + board-echo (queue 2, RULING-060). Live now.
2. **The tail migration RUN is THIS SEAT's** - 16 pre-schema streams / ~106 files (SOW-06 census,
   the DARK bucket). It starts only when --migrate exists AND someone re-spawns archive-arch AUTHOR.
   **It does not start itself.** That manual step is the operator's and is the single easiest thing in
   this whole program to forget.
3. The 33 OPEN questions and 24 answered-maybe-unread across the fleet are other streams' and Master's.

## E. Channel audit / durability / resume
**Channel audit:** all decisions/receipts this session are filed in the SOW chain: yes.
**Durability:** authored against `f97e90f` (SOW-13, durable rc=0). This SOW pushes on filing.
**Resume pointer + spawn:** the AUTHOR successor spawn stands **as filed in SOW-11 sH** - substance
unchanged; do not duplicate it here (cross-reference, never duplicate). Two deltas the successor
inherits on top of it: (a) `sow-lint --triage` may EXIST by then - run it first; its DARK bucket is
your worklist and your burn-down; (b) DS-6 is live, so check `governance-layer/sow/ds-6/` for the
build state off disk rather than assuming the tool is absent. First act is unchanged: read the tool
state and the decoupled order off disk before anything - both are the facts most likely to have moved.

Reception: cites RULING-060 (the triage grant, this SOW is its archive-arch receipt),
governance-layer/RULING-055 (decouple), RULING-052 (terminal-state, obeyed here), and
ARCHIVE-ARCH-CHARTER-01. schema_rev:16 (current canonical).

Read the bytes. Anchor the block. File the act. Escalate, never self-authorize.

ARCHIVE-ARCH-SOW-14-HANDOVER-AA-AUTH2-38
