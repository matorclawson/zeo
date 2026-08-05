---
ruling: "206"
title: "THE EXECUTION MODEL CHANGED - an agent runs its own commands, so the paste relay's involuntary checkpoint is GONE and the disciplines that depended on it must become SELF-INVOKED; s2's paste physics retire to CHANGELOG.md, s8's three checkpoints survive but stop being structurally guaranteed, the SessionStart and PreToolUse hooks are ADVISORY while the git pre-commit hook remains the only fail-closed gate, and every boot doc that teaches 'you write blocks, the operator pastes results' is STALE"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: operator directive 2026-08-04 (migrate to Claude Code)
created: 2026-08-04
updated: 2026-08-04
landing_commit: self
folds_into: claude-md/CLAUDE.md, roles/BOOT-LITTLE-CLAUDE.md, roles/BOOT-MASTER.md, roles/BOOT-SPARRING.md, roles/TOOL-RUNBOOK.md
conformance: "a seat states its execution model in its first filing - RELAY or AGENT"
cosign: "org-scope; changes how every seat executes. Rides the Sparring bundle."
binds: [all-streams, master, sparring, ds-6]
genre: ruling
---
# RULING-206 - the checkpoint that was free is now yours to invoke

## 0 - WHAT ACTUALLY CHANGED, AND IT IS NOT THE TOOLING
Under the paste relay, EVERY COMMAND WAS AN INVOLUNTARY CHECKPOINT. A seat wrote a block, a human
read it, pasted it, and pasted the output back. Nobody designed that as a review gate and it was
the most effective one this org had: it is how the operator caught a seat hand-classifying nine
documents for a full session, and how three undelivered rulings surfaced.

**UNDER CLAUDE CODE THAT CHECKPOINT IS GONE.** An agent runs twenty commands before anyone looks.
Nothing about the doctrine's CONTENT is wrong; what changed is that the disciplines which used to
be enforced by the channel's physics are now enforced only by the seat itself.

**THE DANGER IS NOT THAT AN AGENT DOES WORSE WORK. IT IS THAT IT DOES MORE OF IT BEFORE ANYONE
NOTICES.** The wrong-direction session that cost one sitting would have cost ten.

## 1 - s2's PASTE PHYSICS ARE RETIRED
Separator discipline, no-pasted-control-flow, heredoc mangling, `rc=$?`-after-a-pipe, section
banners, the `cat`=`bat` trap, s DELIVERY-CHANNEL: **rules for a channel where a HUMAN copied text
between a model and a terminal.** An agent running its own commands pays them every session and
buys nothing. **PRESERVED IN `claude-md/CHANGELOG.md`, NOT DELETED** (s5 append-don't-revert): a
future reader must know why the old shape existed, and A SEAT STILL ON A PASTE RELAY STILL NEEDS
THEM.

MEASURED: -293 tokens, -2.0%. Small, and honestly reported. Most of s2's weight was PAID-FAILURE
GROUND, which stayed because it explains why the surviving rules exist. **RETIRING A RULE DOES NOT
FREE ITS STORY.**

## 2 - WHAT SURVIVES, AND ONE THING BINDS HARDER
- **One purpose per block** - and it binds an AGENT HARDER than a relay. The relay had a human
  checkpoint on every act; an agent has none, so this discipline is now internal or absent.
- **Anchor every mutating act to its worktree.** A wrong-tree act that SUCCEEDS is the banked
  killer and no execution model prevents it.
- **Block-ids**, flat commit messages, and s EXPLICIT-PATHSPEC (new, paid by c591b46).

## 3 - s8's THREE CHECKPOINTS SURVIVE AND CHANGE CHARACTER
Operator's eyes, operator's credentials, Master's ruling. **All three still hold: an agent that
can run anything still cannot judge a render, supply a credential, or rule.**

But s8 was written assuming a human sat between every act. **THEY ARE NO LONGER STRUCTURALLY
GUARANTEED - THEY ARE SELF-INVOKED.** A seat must now STOP ITSELF at a perceptual verdict rather
than arriving at one because the channel forced a pause. That is a real weakening and it is named
rather than hidden.

## 4 - THE HOOKS, AND WHY THEY ARE DELIBERATELY ADVISORY
- **`SessionStart`** runs `--triage`, `--progress`, `--restaufwand` so a seat ORIENTS FROM DISK
  before its first token. **FAILS OPEN**: a blocked session start is worse than an uninformed one.
- **`PreToolUse`** warns before `git commit`/`git push` when the staged set spans more than one
  stream directory or no explicit pathspec is given. **ADVISORY**: it surfaces the c591b46 defect
  at the moment of the act, one step earlier than the real gate.
- **THE GIT PRE-COMMIT HOOK REMAINS THE ONLY FAIL-CLOSED GATE**, because it binds EVERY commit
  including the operator's, and a Claude Code hook binds only an agent's session. A gate that
  covers one actor is not a gate.

Root `CLAUDE.md` is a **SYMLINK** to `claude-md/CLAUDE.md`, never a copy. A copy drifts, and this
corpus has measured what drifting duplicates cost.

## 5 - EVERY BOOT DOC IS STALE ON THIS POINT
CLAUDE.md s0/s1 and all three boot docs teach "you write blocks; the operator pastes results
back." **A seat booting under Claude Code reads a doctrine describing a channel it is not using**
- RULING-099's stale-teaching failure, one layer up from paths.

**CONFORMANCE: a seat states its execution model in its first filing - RELAY or AGENT.** Both
remain legal; a hybrid session is normal. What is not legal is leaving it unstated, because the
disciplines differ and a reader cannot tell which applied.

## 6 - THE THING THE MIGRATION DOES NOT FIX, STATED PLAINLY
Hooks close the steps where a HUMAN had to remember to look: orientation, the pathspec, the staged
set. **They do not close the step where a seat must ask whether its claim is TEXTUAL or
BEHAVIOURAL** - the failure that produced RULING-205 A2, committed by a seat and a Master in the
same week, inside a mechanism built to catch that class.

No hook detects that. It stays a judgment, and the honest position is that removing the relay
makes it MORE important rather than less, because there is no longer a paste in which to notice.

## 7 - RECEPTION
DS-6: the register is unchanged and items 1-3 are now hook-shaped - argue the sequencing in your
next SOW. All seats: state RELAY or AGENT in your first filing. Sparring: the bundle.

- GOVERNANCE Master, 2026-08-04
