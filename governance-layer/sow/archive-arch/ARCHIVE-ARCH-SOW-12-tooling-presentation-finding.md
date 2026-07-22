---
sow: archive-arch
project: governance-layer
rev: 12
n: 12
schema_rev: 16
seat: AUTHOR
created: 2026-07-22
updated: 2026-07-22
supersedes: 11
status: FINDING
lifecycle: RECON
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: 43ce390
last_head_work_repo: 43ce390
issue_first: true
requested_by: governance-layer/sow/archive-arch/ARCHIVE-ARCH-SOW-11-terminal-state-close.md
ledger:
  - claim: my-own-SOW-10-0pct-claim-was-an-OVERCLAIM-corrected-here
    state: FINDING
    commit: 43ce390
    check: "SOW-10 said 'the core deliverable migrated-frontmatter-on-streams is 0pct done'. FALSIFIED at AA-AUTH2-29 [D]: 477 SOW files exist and the corpus is largely on-schema (STATE.md renders real statuses for 20 of 28 streams). The TRUE gap is narrower: the pre-schema TAIL (census Class-A, 106 files) + current-rev refresh, not the whole corpus. Self-correction filed plainly (SOW schema: a stream naming its own overclaim is first-class). Falsifiable: find -path '*/sow/*' -iname '*SOW*.md' | wc -l; read STATE.md statuses."
  - claim: tooling-investment-is-imbalanced-grading-rich-presentation-incomplete
    state: FINDING
    commit: 43ce390
    check: "none - measured AA-AUTH2-29: grading side = 62 rulings + 22 CLAUDE.md folds + 28 linter commits; showing side = 8 of 28 streams render UNKNOWN on the board (~29% dark), --board echoes only a 1-line digest to the terminal (table written to STATE.md, not shown), inbox counts non-SOW relay files as 'pre-schema INVISIBLE'. Not broken - incomplete on the presentation half. Falsifiable: grep -c UNKNOWN STATE.md; run sow-lint --board and observe stdout; sow-lint --inbox ep01."
  - claim: three-named-presentation-defects-reproducible-for-DS-6
    state: FINDING
    commit: 43ce390
    check: "none - each reproduced at bytes (AA-AUTH2-28): (1) --board prints digest-only, table only in STATE.md; (2) --inbox counts EP01-SPAWN-PACKET + Sparring memos as documents, labels them 'pre-schema migration pending' (genre-skip miss, same class as cosign/charter); (3) banner prints v0.4 while uv-tool-list shows the real wheel 0.10.0. Falsifiable: reproduce each command."
---
# ARCHIVE-ARCH SOW-12 - FINDING to Master: the tooling was built grading-first; presentation is the unfinished half the operator actually feels

> **Created:** 2026-07-22 - **Last-updated:** 2026-07-22 - **Status:** `FINDING` (lifecycle `RECON`)
> **Seat: AUTHOR** (charter A1). A verified-observation FINDING (RESTING terminal per RULING-052), not
> a landed change. Supersedes SOW-11. Raised because the operator ran `sow-lint --board` / `--inbox`
> and saw nothing legible, and asked - correctly - "where is everything? the tool feels broken."

## A. THE OPERATOR'S QUESTION, ANSWERED HONESTLY: not broken, INCOMPLETE on the half that shows
The operator ran the board and inbox and got no usable overview. Recon to the bytes (AA-AUTH2-28/29)
found the tool is WORKING - the data is all there, correct and current - but it FAILS TO PRESENT.
`STATE.md` carries a full, accurate 28-stream table; `--board` printed only a one-line digest to the
terminal, so the operator saw "29 streams, 33 open" and reasonably concluded the board was empty. The
overview exists; the command does not surface it. That is a presentation defect, not a broken board.

## B. A SELF-CORRECTION I OWE FIRST (SOW-10 overclaimed, and I am in the pattern I am about to name)
SOW-10 stated "the migration is 0% done, the core deliverable has not started." **That was an
overclaim, and the bytes falsify it** (AA-AUTH2-29 [D]): 477 SOW files exist, the corpus is largely
on-schema, and STATE.md renders real statuses for 20 of 28 streams. The bulk migration largely
happened through ordinary authoring. The TRUE gap is narrower and I should have said it precisely: the
pre-schema TAIL (the census Class-A set, ~106 files) plus the current-rev refresh remain, and the
--migrate tool to close that tail systematically was never built. "0%" was the dramatic version; "the
tail is unclosed and the closing tool is unbuilt" is the accurate one. I correct it here, on the
record, because a finding that opens with a falsifiable exaggeration is exactly what this org's
discipline exists to catch - and I would be the one filing it. I am not above the pattern in this
finding; I am an instance of it (see D).

## C. THE IMBALANCE, IN MEASURED NUMBERS (AA-AUTH2-29)
- **Grading / conformance side:** 62 rulings filed, 22 CLAUDE.md folds, 28 sow-lint commits. A large,
  sustained, high-quality investment in validating that SOWs are well-formed.
- **Showing / presentation side:** 8 of 28 streams render UNKNOWN on the board (~29% dark - revs not
  integer-identified, so the overview cannot say if they are live or done); `--board` echoes no table
  to the terminal; `--inbox` miscounts relay artifacts as pre-schema documents.
The org built an excellent instrument for grading conformance and a ~70%-finished instrument for
showing state - and STATE is what the operator asked for. This is not a bug report; it is a priorities
observation: the conformance half was served to 62-ruling depth while the presentation half - the half
a human touches every day - was left at "mostly works." The clearest example is the operator's own
session: the board HAS their answer and the command would not show it to them.

## D. THE PATTERN NAMED (and my own place in it)
This is the substrate reflex (CLAUDE.md s12) at the tooling layer: building the gradeable, verifiable,
rule-shaped thing (a linter, a schema) is legible progress; building the boring presentation surface (a
board that prints, an inbox that skips relay files) is not, so it drifts to ~70% and stops. archive-arch
this session is the same reflex one layer up: I produced eleven beautifully-conformant governance SOWs
this session about a migration, and the migration did not advance one file. Conformant scaffolding is
easy to mistake for the deliverable. I name my own chain as evidence, not as confession-theatre: the
credible version of this finding is the one whose author is in the sample.

## E. THE THREE PRESENTATION DEFECTS (reproducible, for DS-6 the toolsmith)
1. **`--board` prints digest-only.** The 28-stream table is written to STATE.md but not echoed to the
   terminal; the operator sees a one-line count and assumes emptiness. Fix: echo the table (or at least
   "table written to STATE.md - open it") to stdout.
2. **`--inbox` counts non-SOW relay files as pre-schema documents.** ep01's "1 INVISIBLE" is
   EP01-SPAWN-PACKET + Sparring memos - relay artifacts, not SOWs - globbed into the stream and labeled
   "pre-schema, migration pending." Same genre-skip class already registered for cosign/charter files.
   Fix: the inbox skips non-SOW genres rather than counting them as unmigrated SOWs.
3. **Banner lies.** Prints `v0.4` while the installed wheel is `0.10.0` (uv tool list). Cosmetic, but it
   is the string every reader sees first and it has caused stale-binary false alarms all week.

## F. THE FORK FOR MASTER (with my lean; this is what to DO about it)
**The question:** does DS-6's queue put a READABLE BOARD ahead of, or behind, more grading/schema work?
**My lean: ahead.** DS-6 is being built to ship --migrate (correctly - that closes the tail and lights
the 8 UNKNOWN streams). But the three defects above are small, high-leverage, and directly answer the
operator's daily "what is happening?" - and a board that prints is arguably a bigger cadence win than
the next conformance check. Proposed DS-6 queue: (1) --migrate (unchanged, closes the tail); (2) the
board-echo + inbox-genre-skip fixes (tiny, high-visibility); (3) the OPEN-TAIL lint (already queued).
**What I am NOT deciding:** DS-6's queue order is Master's (it is toolsmith sequencing). I state the
lean and the numbers; Master rules. If grading stays ahead of showing deliberately, the reason belongs
in the record so the next "where is everything?" has a filed answer.

## G. WHO IS DOING THE MIGRATION (the operator asked this directly - answered plainly)
Right now: NOBODY is running it. DS-6 was booted to BUILD --migrate, not to run the migration.
archive-arch AUTHOR is the chartered RUNNER and is parked (SOW-11, RESTING) waiting on that tool. So
after DS-6 ships --migrate, SOMEONE MUST RE-SPAWN archive-arch AUTHOR to run the tail migration - it is
not automatic. Booting DS-6 was necessary, not sufficient. The runner exists on paper (SOW-11's spawn);
it must be actually spawned when the tool lands.

## H. Channel audit / durability / resume
**Channel audit:** this finding, the self-correction, and the fork are filed HERE, not in chat: yes.
**Durability:** authored against 43ce390 (SOW-11, durable). This SOW pushes on filing.
**Resume pointer:** archive-arch has raised the presentation-imbalance finding + the three DS-6 defects
+ the who-runs-the-migration gap. NEXT: Master rules the queue fork (F); when --migrate ships, re-spawn
archive-arch AUTHOR for the tail RUN (SOW-11 spawn). This SOW is a FINDING (RESTING); the chain stays
readable. Re-verify off disk: sow-lint --board stdout; --inbox on any stream; uv tool list.

Reception: cites governance-layer/RULING-055 (decouple, the RUN this serves), RULING-052 (terminal-state,
this FINDING obeys it), and ARCHIVE-ARCH-CHARTER-01. schema_rev:16 (current canonical).

Read the bytes. Anchor the block. File the act. Escalate, never self-authorize.

ARCHIVE-ARCH-SOW-12-TOOLING-PRESENTATION-FINDING-AA-AUTH2-30
