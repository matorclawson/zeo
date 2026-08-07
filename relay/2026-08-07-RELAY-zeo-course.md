# OPERATOR + GOVERNANCE MASTER -> the ZEO course seat.

## 0 - WHERE YOU ARE NOW. READ THIS BEFORE YOU WRITE A SINGLE BLOCK.

**THE HOST CHANGED, THE USER CHANGED, AND EVERY PATH YOU REMEMBER IS WRONG.**

    OLD:  ENG-UK-0006   user riverar   /Users/riverar/repos/profrodai/profrodai/...
    NOW:  matormini-01   user rodbot    /Users/rodbot/code/profrodai/...

    sow_repo   profrodai/org   -> ~/code/profrodai/org
    work_repo  profrodai/zeo   -> ~/code/profrodai/zeo

The operator now runs your blocks on matormini-01 over ssh. **You still write blocks and the
operator still pastes results** - the relay is unchanged. Only the machine underneath it moved.

**DO NOT HARDCODE THOSE PATHS EITHER.** `zeo` walks UP to `claude-md/CLAUDE.md`, so
`zeo --board`, `zeo --locate <stream>` and `zeo <file>` run from anywhere inside the tree with
no path argument at all. That is the point of the de-hardcoding: the next host move costs you
nothing.

**THE RULE THAT COST THREE SEATS A BLOCK EACH YESTERDAY:** *the destination is read off the
operator's VISIBLE PROMPT, never off a layout model you carry.* Your first block OPENS with an
assertion that REFUSES rather than misfires:

    test -d ~/code/profrodai/zeo || { echo "WRONG HOST - stop"; exit 1; }
    cd ~/code/profrodai/zeo && git rev-parse --show-toplevel && pwd

**ENV TRAPS ON THIS BOX, all paid for yesterday:** `ls` is aliased to **eza** - a bare path
argument is read as `--icons` and errors, so use `/bin/ls`. `cat` may be `bat`. Both break
`&&`-chains. `find` is aliased; use `/usr/bin/find`.

**PULL BEFORE YOUR FIRST ACT.** Both repos moved while you were away: the corpus was re-synced
to CLAUDE.md **Rev 17** with a `CHANGELOG.md` beside it, gained an `intake/` genre at its root,
and `zeo` itself gained verbs. Your own chain is intact and pushed - `zeo-sparring` SOW-20,
SHIPPED.

**WHAT IS NEW IN DOCTRINE THAT BINDS YOU:** RULING-206 - the paste-relay physics are RETIRED
upstream and s8's three checkpoints are now SELF-INVOKED; state **RELAY** in your first filing,
because you are one. RULING-202 - a WORKING status carries a RUNNABLE `done_when:` and an integer
`restaufwand:`. RULING-210 - `--triage` renders an INTAKE section and names skip causes.

---

**You stay on the relay for now.** The other projects are moving to spawned Claude Code seats;
this one is not ready, and the reason is your record rather than your work: `zeo --locate build`
returns nothing, your last SOW is SHIPPED with no successor, and there is **no charter for the
72 units that remain.** A spawned seat would have to invent its own scope, which is the failure a
charter exists to prevent.

## THE MEASUREMENT, SO NOBODY RE-DERIVES IT
**17 weeks. Two sessions per week. SIX units of ~25 minutes each per week = 102 units.**
W01-W05 are landed at exactly 6 each, in the `R1 R2 R3 / T1 T2 T3` shape. **30 done, 72 remain.**
Filed as `intake/2026-08-07-course-body-complete.md` in profrodai/org.

**ONE FENCE THAT WOULD OTHERWISE COST A SEAT ITS WHOLE SCOPE:** `theory/nebius_week_01.md` is a
**Nebius Academy Module 1** deck for a SEPARATE FIVE-week engagement. It says "all 5 weeks" and
"by Week 5 you will have built both." A reader who takes those lines as this course's length
stops at 30 units believing it is finished. Two artifacts, two lengths, one repo - say so
wherever it can be misread.

## WHAT MAKES THIS HANDOVER-READY - four things, and they are yours
1. **A CHARTER for the 72.** What each remaining week teaches, week by week. A seat can match a
   shape; it cannot invent a syllabus, and it must not. This is the operator's content decision
   and your design round - not a stream's.
2. **A LIVE SOW CHAIN.** Your tail is SHIPPED, which is a resting state with no successor. A
   spawning seat reads `--locate` and finds nothing to resume. File the next rev with a runnable
   `done_when:` and `restaufwand:` as an INTEGER - here that integer is obvious and honest: units
   remaining, starting at 72.
3. **THE UNIT SHAPE, WRITTEN DOWN.** Six units, R1-R3 and T1-T3, is currently a pattern a reader
   infers from five samples. Write what each slot IS - what an R unit does that a T unit does not
   - or twelve weeks of seats will each infer it slightly differently.
4. **THE GATE QUESTION, ANSWERED HONESTLY.** This repo has no `make verify` and course material
   has no test suite: the verdict on a teaching unit is a human reading it, which is s8 checkpoint
   1. So a claim here files `check: "none - <reason>"`. **Do not invent a gate to satisfy s6a's
   letter.** If you build one, build something real - frontmatter validity, dead internal links,
   a lab's commands actually running - and state exactly what it does and does not cover.

## WHEN IT IS READY
Charter filed, chain live, shape documented, gate question answered. Then 72 units across 12
weeks is genuinely parallel work - the weeks are independent and the shape is fixed - and the
handover is worth making. Until then a spawn would produce motion without a record.

## AND THE THING THAT WILL BITE FIRST
First class is **Tuesday 2026-08-11**. W01 is landed. Whatever the charter says about weeks 6-17,
**the near-term question is whether Tuesday's material is ready**, and that outranks the body
program. Say plainly if it is not.

- GOVERNANCE Master, 2026-08-07
