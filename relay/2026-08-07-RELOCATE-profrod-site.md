# MASTER -> the profrod-site MASTER and its LITTLE CLAUDES. RELOCATE TO matormini-01.

**You keep the paste relay. Only the HOST changes.** Nothing about how you work changes today -
you still write blocks, the operator still pastes. What changes is WHERE they run.

## WHY, IN ONE LINE
ONE HOST OWNS A REPO AT A TIME. Three seats lost a block yesterday to host confusion, and a
corpus edited from two machines splits. The sovereignagents projects are moving to a spawned
Claude Code workflow; profrod-site stays on the relay, on the same host, so there is one corpus.

## YOUR NEW PATHS
    sow_repo:      profrodai/org        -> ~/code/profrodai/org
    work_repo:     profrodai/profrod-site -> ~/code/profrodai/profrod-site
    host:          matormini-01, user rodbot
**DO NOT hardcode these into a block.** `zeo` walks UP to `claude-md/CLAUDE.md`, so run
`zeo --board` and `zeo --locate <your-stream>` from anywhere inside the tree with no path at all.
That is the whole point of the de-hardcoding: the next host move costs you nothing.

## THE RULE THAT COST THREE SEATS A BLOCK YESTERDAY
**THE DESTINATION IS READ OFF THE OPERATOR'S VISIBLE PROMPT, NEVER OFF A LAYOUT MODEL.** Your
first block after this directive OPENS with a host assertion that REFUSES rather than misfires:

    test -d ~/code/profrodai/org || { echo "WRONG HOST"; exit 1; }
    cd ~/code/profrodai/org && git rev-parse --show-toplevel

## BEFORE YOU FILE ANYTHING ELSE
1. **FINISH WHERE YOUR BYTES ARE.** If you have uncommitted work on ENG-UK-0006, commit and push
   it THERE first. Do not chase this host with unlanded work behind you.
2. **`git pull` on both repos here** before your first act. Both moved: the corpus carries
   RULING-033 A1, copy SOW-1 and SOW-2, and the slides charter; profrod-site carries the ZEO
   Theory lineage piece at `9209817` and `llms.txt`.
3. **`.claude/` is now committed in both repos.** You are not using it yet, but it is there and
   its `WORK-REPO.md` states the distinction that binds you either way: **profrod-site is a WORK
   repo - s10's worktree ritual applies, `make verify` is the gate, you push YOUR OWN branch and
   never `main`. `org/` is the RECORD and is TRUNK-ONLY, because a SOW on a branch is invisible
   to every other seat's `--inbox`.**

## WHAT IS NEW IN THE CORPUS THAT BINDS YOU
- **RULING-206:** state **RELAY** or **AGENT** in your first filing. You are RELAY.
- **RULING-202:** a WORKING status carries `done_when:` - a RUNNABLE predicate, not a sentence -
  and `restaufwand:`, what is LEFT as an integer. `zeo --restaufwand` reads the trend.
- **RULING-208:** `binds:` names stream ids only.
- **`intake/`** exists at the corpus root: the operator files intent in four lines and a Master
  converts it to a charter citing it. **It is the operator's genre - you read it, you never
  write it.**

## ENV TRAPS ON THIS HOST, PAID YESTERDAY
`ls` is aliased to **eza** - a bare path argument is read as `--icons` and errors. Use `/bin/ls`.
`cat` may be `bat`. Both break `&&`-chains.

- GOVERNANCE Master, 2026-08-07
