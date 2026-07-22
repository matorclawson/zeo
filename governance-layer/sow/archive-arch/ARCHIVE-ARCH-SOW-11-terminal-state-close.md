---
sow: archive-arch
project: governance-layer
rev: 11
n: 11
schema_rev: 16
seat: AUTHOR
created: 2026-07-22
updated: 2026-07-22
supersedes: 10
status: HANDOVER
lifecycle: HANDOVER
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: e1979af
last_head_work_repo: e1979af
issue_first: true
requested_by: governance-layer/sow/archive-arch/ARCHIVE-ARCH-SOW-10-migration-not-started-selfcorrection.md
ledger:
  - claim: sow10-selfcorrection-ANSWERED-by-RULING-055-decouple
    state: FINDING
    commit: e1979af
    check: "RULING-055 (ad07dae) answers SOW-10: the decouple-vs-gated fork RULED decouple, RULING-046 A1 revising the sequence, DS-6 given real existence at its own directory with a build-migrate-first charter. This SOW's citation of 055 is the receipt (RULING-052 s1a). Falsifiable: read ruling/RULING-055*.md and RULING-046 A1 to EOF; confirm the decouple verdict and the DS-6 charter landing."
  - claim: chain-brought-to-RESTING-terminal-per-RULING-052
    state: FINDING
    commit: e1979af
    check: "none - SOW-10 head was status:RULING-REQUESTED, a WORKING terminal (RULING-052 s1 enum, read at AA-AUTH2-25 [A]) - the open-tail the rule kills. Its request is now answered (055), so per s1(a)/(b) the next rev closes at a RESTING status citing the relieving ruling. This SOW is that rev: status:HANDOVER (RESTING - seat pauses with the RUN ahead, not relieved), superseding 10. Falsifiable: re-read RULING-052 s1; confirm HANDOVER is in the RESTING set."
  - claim: rev16-reviewed-terminal-state-is-a-status-discipline-no-other-field-impact
    state: FINDING
    commit: e1979af
    check: "none - Rev 16 changelog (AA-AUTH2-24) ADDED only s5 (the terminal-state RESTING/WORKING partition); it touched NO frontmatter FIELD, it constrains which status VALUE a terminal SOW may carry. schema_rev:16 authored against current canonical. The re-review Rev 16 requires is discharged by this SOW BEING the conformance fix. Falsifiable: grep Rev 16 in claude-md/CLAUDE.md for any new field; none exists."
---
# ARCHIVE-ARCH SOW-11 - TERMINAL-STATE CLOSE: the chain's last word made RESTING, under the rule this session's evidence created

> **Created:** 2026-07-22 - **Last-updated:** 2026-07-22 - **Status:** `HANDOVER` (lifecycle `HANDOVER`)
> **Seat: AUTHOR** (charter A1). Supersedes SOW-10. A terminal-state close per RULING-052 s1: SOW-10's
> head was `RULING-REQUESTED` (a WORKING status) and its request is now ANSWERED (RULING-055), so the
> chain's last word moves to a RESTING status. The seat does NOT stand down - it PAUSES; archive-arch's
> RUN work is ahead of it once DS-6 ships --migrate. Hence HANDOVER (RESTING, seat continues), not
> CLOSEOUT (RESTING, seat done).

## A. Why this rev exists (the rule, and the fitting symmetry)
Between SOW-10's landing (`e1979af`) and now, canonical advanced to Rev 16, which added the
TERMINAL-STATE rule (s5, RULING-052): a chain's last SOW at a committed pause must carry a RESTING
status, never a WORKING one. SOW-10 closed on `RULING-REQUESTED` - a WORKING status - which is exactly
the unreadable-open-tail the rule kills. The rule was BORN from the GS-VERIFY-07 table the operator
showed this seat two turns ago (RULING-052 s0: the guide-sweep stream refused to concede a remembered
rule, grepped the corpus, reported "not in the bytes," and that probe convinced the operator to
legislate). So the rule that now binds my tail was created by the same read-don't-trust move this whole
session ran on. Closing my own chain readable under it is the correct last act: the stream that helped
surface the unreadable-tails problem does not leave an unreadable tail.

## B. SOW-10 is ANSWERED - the decouple ruling landed
RULING-055 (`ad07dae`) answered SOW-10's fork: **DECOUPLE, ruled.** RULING-046 A1 revised the four-step
sequence; the visibility RUN runs immediately after the build, citation-dependent fields written as
honest unknowns (A1.2) pending the backfill, 046's emit-once logic preserved for exactly the fields that
need it. SOW-10's core finding - the migration never started because --migrate was never built - was
accepted binding this seat first, and DS-6 was given real existence: its own directory
(governance-layer/sow/ds-6/), a build-migrate-first charter, queue reordered. This SOW's citation of
RULING-055 is the receipt (RULING-052 s1a) and the visible close.

## C. Chain state at this close (RESTING, readable)
- SOW-08 (`c77110a`) - the escalation. Answered by RULING-046/055.
- SOW-09 (`960bb47`) + A1 (`9674068`) - the handover + citation-forward (042->046, 037 qualified).
- SOW-10 (`e1979af`) - the SELF-CORRECTION naming the empty center. Answered by RULING-055.
- SOW-11 (this) - the terminal-state close. Chain head is now HANDOVER (RESTING).
The whole archive-arch AUTHOR arc this session: escalated a gate, found the gate was downstream of an
unbuilt tool, corrected its own shallow read, and closed conformant to the rule that correction's sibling
evidence created. Every rev durable on origin; every request answered; the tail readable.

## D. What is NOT this seat's, and what is ahead (unchanged by the close)
DS-6 (spawned in its own session per the operator) builds --migrate - the generator around the existing
migrate_check gate. archive-arch AUTHOR is the RUNNER: when --migrate exists and RULING-055's decoupled
order clears it, this seat re-spawns to run the visibility RUN on the no-frontmatter Class-A streams
(census worklist: 16 streams / 106 files, SOW-06). The seat pauses here; it is not relieved.

## E. Channel audit / durability / resume
**Channel audit:** all decisions/findings this session are filed in the SOW chain: yes. This close, its
RULING-055 receipt, and the Rev-16 conformance are all HERE.
**Durability:** authored against `e1979af` (SOW-10, durable). This SOW pushes on filing; a resuming
Claude's ancestor check on `e1979af` passes, then it re-verifies the tool + gate off disk.
**Resume pointer + successor spawn (AUTHOR seat):**
archive-arch AUTHOR paused RESTING at a clean, readable boundary - the decouple ruling (RULING-055) has
landed, DS-6 exists and owns the build. NEXT: when DS-6 ships `sow-lint --migrate` and RULING-055's
decoupled order is live, re-spawn archive-arch AUTHOR for the visibility RUN.

SPAWN - archive-arch, next incarnation. SEAT: AUTHOR (state it in Message-1, charter A1). You CONTINUE
the one chain (RULING-041 s3): your SOW is SOW-12 next (n:12, supersedes:11). Do not reopen numbering,
seat, or the decouple ruling.
  Message-1 echo: Stream: archive-arch - Seat: AUTHOR (charter A1) - SOW: SOW-12 next (n:12,
  supersedes:11) - DoD: <read the tool + the decouple order first, then fill>.
Boot Block 1 verbatim (s1). Repo: sovereignagents/org at /Users/riverar/repos/profrodai/sovereignagents/org
(boot from TOPOLOGY.md; the org may now be under org/projects/ if the restructure ran - verify off disk).
FIRST SUBSTANTIVE ACT - read TWO things off disk, in order:
  (1) Does `sow-lint --migrate` EXIST now? `sow-lint --help | grep -iE 'migrate|ollama'`. If DS-6 has
      shipped it, the generator is live. If not, the RUN is still gated on the build - report and hold.
  (2) RULING-055 + RULING-046 A1 to EOF - the DECOUPLED order: visibility RUN on the no-frontmatter
      Class-A streams FIRST (self-contained fields real, citation-dependent fields as honest unknowns
      per A1.2), backfill + restructure after. This SUPERSEDES 046's original four-step gate.
DoD, CONDITIONAL:
  - If --migrate EXISTS and the decoupled order is live -> your DoD is the FIRST visibility batch: the
    no-frontmatter Class-A subset (census worklist, SOW-06: 16 streams / 106 files), self-contained
    schema-16 fields written real, requested_by/ledger citation fields written "unknown - pre-schema
    prose" (A1.2) pending backfill; opportunistic batches NEVER big-bang (023 s6); every write under the
    write-rules (023 A1/A2); transactional per batch (026 s1); each batch SOW self-linted, committed by
    explicit path, pushed (007). Flag batch-ready so the operator re-spawns the VERIFIER (A1.1: sampled
    at rest, mandatory at use). Your terminal SOW carries a RESTING status (RULING-052).
  - If --migrate does NOT exist yet -> gate CLOSED on the build. DoD is your Message-1 case statement:
    report the tool absent, name it waits on DS-6's build SOW, STOP. Do NOT manufacture hold-work
    (RULING-052: your terminal SOW is still RESTING - HELD-on-ruling naming DS-6's build).
WRITE-RULES (023 A1/A2, none new): body bytes never regenerated; claimant-never-oracle, migrate_check
the only exit, loop cap 5 then escalate; parse-verify-before-write; no unresolvable identifiers (resolve
on disk or "unknown - pre-schema prose", A1.2 + A2.2); identity fields at CURRENT canonical values from
the TOPOLOGY fact table (A2.1); migrated_by stamps model tag + date + sow-lint version (A1.3).
FIRST READS to EOF (this spawn is an INSTRUMENT, not ground - s0; the files win):
  - governance-layer/sow/archive-arch/ARCHIVE-ARCH-SOW-11-terminal-state-close.md (this) - session state.
  - ruling/RULING-055*.md + governance-layer/ruling/RULING-046 A1 - the DECOUPLE ruling, your reception
    target; cite 055 (RULING-052 s1a receipt).
  - ruling/RULING-052-terminal-state.md - the RESTING/WORKING rule your own tail must obey.
  - governance-layer/sow/ds-6/ - the toolsmith's dir + charter; read its build SOW for --migrate status.
  - ducktyper/ruling/RULING-023 incl. A1+A2 - engine + write-rules, direct to EOF.
  - ARCHIVE-ARCH-SOW-06 - the census worklist (Class A = 16 streams / 106 files; voice-cast OUT).
  - claude-md/CLAUDE.md - canonical (Rev 16+; RE-CHECK the rev, it moved THREE times in one session).
VERIFY-DON'T-TRUST: sow-lint on PATH, banner lags the wheel (uv tool list for the real version). Busy
trunk: HEAD moves between blocks, foreign commits NORMAL; find by path, git log @{u}..HEAD before every
push, foreign-in-range = stop-and-report; git add explicit paths only. Multi-occupant integers
project-qualify (RULING-047); bare <=045 qualify as hygiene. last_head to check durable: e1979af.
TWO LIMITS: (1) this spawn is an instrument; read the rulings to EOF and trust their bytes over it.
(2) Canonical moved 14->15->16 across THIS session's blocks - re-verify the rev and the --migrate tool
state off disk as your first acts; both are the facts most likely to have moved.

The one law: the org ships content; EP 01 outranks the archive; a batch never blocks a render.
Read the bytes. Anchor the block. File the act. Escalate, never self-authorize.

ARCHIVE-ARCH-SOW-11-TERMINAL-STATE-CLOSE-AA-AUTH2-26
