---
sow: archive-arch
project: governance-layer
rev: 10
n: 10
schema_rev: 15
seat: AUTHOR
created: 2026-07-22
updated: 2026-07-22
supersedes: 9
status: RULING-REQUESTED
lifecycle: SELF-CORRECTION
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: 9674068
last_head_work_repo: 9674068
issue_first: true
requested_by: governance-layer/sow/archive-arch/ARCHIVE-ARCH-SOW-09-handover.md
ledger:
  - claim: the-migrate-generator-does-NOT-exist-on-disk
    state: FINDING
    commit: 9674068
    check: "sow-lint --help exposes NO --migrate and NO ollama (AA-AUTH2-20 [A]); `sow-lint --migrate` returns 'path does not exist: --migrate' (it is read as a file arg, [B]); grep of sow-lint/src for ollama|--migrate|run_migrate|def migrate (excluding migrate_check) returns ZERO generator code, only --migrate-check references ([C]). The gate half (migrate_check) IS present ([D]). Falsifiable: sow-lint --help | grep migrate; grep -rn ollama sow-lint/src ."
  - claim: DS-6-the-toolsmith-was-never-spawned
    state: FINDING
    commit: 9674068
    check: "docs-sort chain ends at SOW-80 (AA-AUTH2-20 [E]); no DS-6 SOW exists in governance-layer/sow/docs-sort/ or elsewhere. RULING-046 s3 states the engine unbuilt-because-DS-6-unspawned. Falsifiable: find . -iname '*DS-6*' -o -iname '*DS6*' ; ls governance-layer/sow/docs-sort/ ."
  - claim: the-core-deliverable-migrated-frontmatter-on-streams-is-0pct-done
    state: FINDING
    commit: 9674068
    check: "none - operator-run measurement (block in sD) COUNTS streams whose last SOW has no status/lifecycle (the GS-VERIFY-07 table: 20+ ducktyper streams read none/none) and SOW files with no frontmatter or no schema_rev. NOT self-measured here (this container is not the operator's disk - a prior attempt measured 0/0 against an empty FS and was discarded). The visible evidence is the operator's own table. Falsifiable: run the sD count block on the live repo."
---
# ARCHIVE-ARCH SOW-10 - SELF-CORRECTION: the migration has not started because the tool was never built; what now?

> **Created:** 2026-07-22 - **Last-updated:** 2026-07-22 - **Status:** `RULING-REQUESTED` (lifecycle `SELF-CORRECTION`)
> **Seat: AUTHOR** (charter A1). Supersedes SOW-09. This corrects a shallow read in my OWN prior
> filing and escalates the deeper blocker it hid. A stream naming its own overclaim is a first-class
> move (SOW schema: SELF-CORRECTION), not an anomaly - filed plainly, not buried.

## A. THE CORRECTION - what SOW-08/09 got one layer too shallow
SOW-08 escalated "the schema-14 RUN is GATED behind the RULING-026 s2 citation backfill" and I
built the whole handover around that gate. **That framing was correct but not deep enough, and the
shallowness mattered.** The operator asked the right question - "are we finished, what's missing?" -
and pushed on the streams that still read none/none. Recon to the bytes (AA-AUTH2-20) found the real
blocker one layer BELOW the gate:

**The `--migrate` generator does not exist. It was never built.**

- `sow-lint --help` exposes no --migrate and no ollama. Invoking `--migrate` reads it as a filename.
- The sow-lint source contains ZERO ollama/generator code - only the GATE half, `migrate_check`.
- docs-sort built the validator (migrate_check); nobody built the generator that calls the local
  model to produce frontmatter. The two halves were specified together (RULING-023 s0); only one
  shipped.
- DS-6, the toolsmith chartered to build --migrate, was never spawned. Its SOW does not exist.

So every ruling I cited about sequencing the RUN - 046 s2's four-step chain, the write-rules, the
transactional discipline - describes a tool that **has never run once.** The gate I escalated is
real, but it is DOWNSTREAM of a tool that isn't written. I reported the fence and missed that there
is no engine behind it.

## B. THE HONEST NAME FOR WHAT HAPPENED (org-level, not a scold)
This is the substrate reflex CLAUDE.md s12 warns about, operating above the stream layer: the org
produced a large, correct body of GOVERNANCE about the migration - three rulings, a charter, a
CLAUDE.md fold, write-rules - and ZERO migration. Every session (mine most of all) did careful,
in-doctrine work ADJACENT to the deliverable. My own session filed an escalation ABOUT the gate
instead of noticing the gate sits downstream of an unbuilt tool. Specification was mistaken for
progress. The corpus is excellent scaffolding around an empty center. I state this as a finding to
be acted on, not as blame - the doctrine is sound; it was never executed because the one action that
starts execution (spawn DS-6) was never taken.

## C. WHAT IS ACTUALLY MISSING (concrete, small, and mostly already prepped)
1. **DS-6 spawned to build `sow-lint --migrate`** - the generator: read a file body, call
   ollama/gemma4 to emit schema-14 frontmatter, concat with the untouched body, loop through the
   EXISTING migrate_check gate until green (cap 5, then escalate). The validator it loops against is
   already built - DS-6's job is the generator wrapped around a gate that already works. Smaller than
   it looks.
2. **The RUN** - once the tool exists, the worklist is ALREADY BUILT: the census (SOW-01/-06)
   inventoried the no-frontmatter Class-A set (16 streams / 106 files) and the old-schema majority.
   archive-arch AUTHOR (this seat) runs it; VERIFIER samples. The prep is done; only the tool is
   missing.

## D. THE MEASUREMENT (operator runs this - not self-measured; my container is not the live disk)
```
W=/Users/riverar/repos/profrodai/sovereignagents/org
total=0; noyaml=0; oldschema=0
for f in $(find "$W" -path '*/sow/*' -iname '*SOW*.md' -not -path '*/_legacy/*'); do
  total=$((total+1)); first=$(head -1 "$f")
  if [ "$first" != "---" ]; then noyaml=$((noyaml+1))
  else grep -qE '^schema_rev:' "$f" || oldschema=$((oldschema+1)); fi
done
echo "total=$total  no-frontmatter=$noyaml  old-schema(no schema_rev)=$oldschema  unmigrated=$((noyaml+oldschema))"
```
This turns the GS-VERIFY-07 table's "20+ none/none streams" into a hard count of the deliverable's
size. It is the number the RUN closes.

## E. THE FORK FOR MASTER (with my lean; this is the "what now")
**The question:** does the org hold the four-step gated sequence (RULING-046 s2: build ->
citation-backfill -> org/projects restructure -> migrate, with NOTHING visible on any stream until
all four land), or DECOUPLE?

**My lean: DECOUPLE, and migrate for visibility first.** Ground: most none/none streams need only
SELF-CONTAINED schema-14 fields to become visible - sow, status, lifecycle, created, updated, n,
schema_rev, seat, the identity block. NONE of those touch the citation graph or the org/projects
move. Only requested_by and ledger commit-refs are citation-dependent, and a fresh migration of a
dark stream can write those as the explicit unknown (A1.2: "unknown - pre-schema prose") pending the
backfill. So the citation backfill and the restructure gate ONLY the citation-dependent fields, not
the visibility the operator actually asked for. The four-step chain over-sequenced: it held the
whole corpus hostage to a backfill that only a minority of fields depend on.

**Proposed decoupled order:** (1) spawn DS-6, build --migrate NOW; (2) RUN it on the no-frontmatter
Class-A streams immediately, writing self-contained fields real and citation-dependent fields as
honest unknowns - this gives the operator visibility on ~30 dark streams in ONE work session; (3)
the citation backfill + org/projects restructure proceed in parallel or after, and a second
--migrate pass fills the now-resolvable citation fields. Transactional discipline (026 s1) still
binds every batch; content still yields (the one law).

**What I am NOT deciding:** whether to decouple is Master's ruling (it revises 046 s2's sequence,
org-scope). I state the lean and its ground; Master rules. If the gated sequence is kept
deliberately, I want the REASON in the record so the next operator question - "why can't I see my
streams?" - has a filed answer instead of silence.

## F. WHAT THIS SEAT CAN AND CANNOT DO
archive-arch is the RUNNER, not the builder - building --migrate is DS-6's lane (charter s1, the
author/verifier/toolsmith split is real and I do not collapse it). This seat cannot write the tool
and will not. What it CAN do, and does here, is answer "are we finished?" honestly: NO. The core
deliverable has not started. And the moment --migrate exists, this seat runs it against a worklist
that is already built.

## G. Channel audit / durability / resume
**Channel audit:** this finding and its fork are filed HERE, not left in chat - the correction of
SOW-08's shallow read, the tool-absent finding, and the decouple fork are all in this SOW.
**Durability:** authored against 9674068 (SOW-09 + A1, durable). This SOW pushes on filing.
**Resume pointer:** archive-arch AUTHOR has escalated the true blocker (the --migrate generator does
not exist; DS-6 unspawned) and posed the decouple-vs-gated fork to Master. NEXT depends on Master's
ruling: if DECOUPLE + DS-6 spawned + --migrate built -> this seat runs the Class-A RUN immediately;
if the gate is held -> the reason is owed in the record. Either way the unblock is one spawn
(DS-6), and it is not this seat's to make. Re-verify off disk before resuming: sow-lint --help for
--migrate; the sD count for the live deliverable size.

Reception: cites governance-layer/RULING-046 (the sequencing this may revise), RULING-047
(citation-qualification, applied), RULING-023 (the engine spec + write-rules), RULING-026 s1/s2,
and ARCHIVE-ARCH-CHARTER-01. schema_rev:15 (authored against current canonical, post Rev-15).

Read the bytes. Anchor the block. File the act. Escalate, never self-authorize.

ARCHIVE-ARCH-SOW-10-SELF-CORRECTION-AA-AUTH2-22
