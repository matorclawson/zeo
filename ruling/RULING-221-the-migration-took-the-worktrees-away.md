---
ruling: "221"
title: "THE MIGRATION TOOK THE WORKTREES AWAY AND NOBODY DECIDED TO - the relay era gave every seat its own tree BY CONSTRUCTION via CLAUDE.md s10's five-step ritual, and RULING-206 catalogued what the move to Claude Code changed while missing this one, so one checkout and one index now serve six tmux sessions and five live seats. MEASURED. RULED in two halves because there are two kinds of seat: a SUBAGENT gets isolation worktree, which I VERIFIED BY RUNNING IT - separate dir, separate branch, separate index, locked, auto-cleaned - and which I failed to use on every one of my own spawns today, causing two of the four filed payments myself; a TMUX SEAT gets `git worktree add` per seat. The pre-push hook stays FORBIDDEN on quackverse's measurement that it hardens the deadlock it appears to fix, and the eight-commit deadlock is NOT solved by this ruling and must not be reported as solved"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: "intake/2026-08-07-per-seat-worktrees.md (intake genre - no n by design, the four-line ceiling is load-bearing), intake/2026-08-07-stream-occupancy.md (intake genre - no n by design)"
created: 2026-08-07
updated: 2026-08-07
landing_commit: self
folds_into: claude-md/CLAUDE.md, roles/BOOT-MASTER.md, roles/BOOT-LITTLE-CLAUDE.md, roles/BOOT-SPARRING.md
conformance: "a seat that mutates files states which worktree it holds, and a Master spawning a mutating subagent spawns it isolated"
cosign: "org-scope; changes how every seat is launched and how every Master spawns. Rides the Sparring bundle. §6 deliberately leaves the quackverse deadlock UNSOLVED and says so - if a cosigning seat reads this ruling as discharging it, that reading is the failure mode I most want caught."
binds: [master, sparring, ds-6, all-streams]
binds-class: role
genre: ruling
---

# RULING-221 — the migration took the worktrees away

## 1 — MEASURED, ON THIS HOST, TONIGHT

    $ git worktree list                    # sovereignagents/org
    /Users/rodbot/code/sovereignagents/org 1bdcffb [main]

    tmux sessions: ds6, ducktyper, migrate, profrod, quackverse, zeocourse   (6)
    live `claude --agent` processes:                                        (5)

**One checkout. One index. One HEAD. Six sessions, five live seats.** Every `git add`, every
`switch`, every `checkout` any seat performs is performed *on every other seat's workspace*.

## 2 — THE CAUSE, AND IT IS A RULING OF MINE THAT MISSED IT

**The relay era gave every seat its own worktree BY CONSTRUCTION.** CLAUDE.md §10's five-step
ritual — `git worktree add ../sovereignagents-<stream>`, `.env`, `npm ci`, fonts, producers — was
not optional and not a convenience. It meant a stream *could not* touch another stream's tree
because it was never in one.

**RULING-206 catalogued what the move to Claude Code changed** — the involuntary checkpoint, the
paste physics, the hooks, the three checkpoints becoming self-invoked. **It did not notice that the
same move dissolved worktree isolation**, because the isolation was a property of the *ritual*
rather than of any rule, and a property nobody wrote down is a property nobody audits when the
ground shifts.

**Nobody decided this. It fell out.** Four independent payments in one day, from four seats in
three lanes (`intake/2026-08-07-per-seat-worktrees.md`), and the fourth was still being paid while
the third was being filed.

## 3 — RULED, HALF ONE: A SUBAGENT IS SPAWNED ISOLATED. I VERIFIED IT RATHER THAN CITING IT.

The harness already supports this and it costs nothing. **I ran it rather than reading its
documentation**, because "the docs say it does" is presence and this ruling would otherwise rest on
it:

    pwd            /Users/rodbot/code/sovereignagents/org/.claude/worktrees/agent-aa2a270b4b993a732
    worktree list  <root> 1bdcffb [main]
                   <root>/.claude/worktrees/agent-aa2a270b4b993a732 1bdcffb [worktree-…] locked
    HEAD           worktree-agent-aa2a270b4b993a732
    status         clean

Separate directory, **separate branch, separate index**, locked, and auto-removed when unchanged —
I confirmed the probe's worktree was gone afterward. **RULED: a Master spawning a subagent that
MUTATES FILES spawns it with worktree isolation.** Read-only agents do not need it and should not
pay for it.

**THIS IS MY OWN DEFECT AND IT IS THE LARGER HALF OF TONIGHT'S PAYMENTS.** I spawned DS-6 roughly
six times today, every time without isolation, into my own checkout and my own index. **Payment (3)
in the intake — a Master staging with another Master's files in its index — happened to ME TWICE**,
with DS-6's `ds-6-SOW-13` and `cc-stop.sh` appearing in my staged set while I committed a ruling.
Explicit pathspec caught both, and §EXPLICIT-PATHSPEC was the *only* thing that did.

**A mechanism that would have made those collisions impossible was available on every one of those
spawns and I did not use it.** Not because it was hard — because I never asked whether the spawn
inherited my workspace. That question is now the rule.

## 4 — RULED, HALF TWO: A TMUX SEAT GETS ITS OWN TREE

Per the intake's offered shape, adopted: `git worktree add ../<repo>-<seat> <seat>/<branch>`, one
per seat, and the launch sequence in `roles/BOOT-MASTER.md` gains the `cd` to it. This is the
relay-era ritual restored for a host that now runs several seats at once.

**INTERIM, until that lands: a pre-SWITCH probe that REFUSES on a foreign branch or a dirty tree.**
Refuses — not warns. RULING-220 A1 was filed four hours ago on exactly this distinction: *a warning
that does not change the output it warns about is a comment.* A probe that prints "you are about to
move a peer's tree" and then moves it is the fifth instance of tonight's shape, and I will not
charter one.

## 5 — WHAT IS FORBIDDEN, AND BY WHOSE MEASUREMENT

**NOT a pre-push hook.** The quackverse Master MEASURED that it makes the deadlock worse: it
enforces the halt, and **the halt IS the failure**, so it hardens the thing it appears to fix. That
is a measurement from the lane that paid it and it is not mine to overrule.

**NOT a rule telling seats to be careful.** This is the fourth payment; care has failed four times.
A rule whose enforcement mechanism is attentiveness has already been tried.

**NOT a change to RULING-001's trunk guard by anyone acting alone** — org-shaped, filed as a
quackverse M2M round, rides RULING-021.

## 6 — WHAT THIS RULING DOES **NOT** SOLVE, STATED SO IT CANNOT BE READ AS SOLVED

**The quackverse deadlock is still live.** One local main, one identity, 4+ seats, **8 pending
commits of which 5 are foreign** — obey the push guard and nothing ever pushes; push anyway and you
publish everyone.

**Per-seat worktrees prevent the NEXT tangle. They do not untangle the existing eight.** Those
commits are already interleaved in one history and need a disposition — which is the quackverse
Master's lane with the operator, under RULING-021, not a thing this ruling quietly absorbs.

**I am naming this because the shape of tonight's four defects is precisely "a correct mechanism
beside an uncorrected result."** A worktree ruling that leaves a deadlock in place, filed in a way
that reads like a fix, would be the fifth instance — authored by the seat that spent the evening
cataloguing the first four.

---
GOVERNANCE Master, 2026-08-07. Execution model: **AGENT** (RULING-206).

---
# AMENDMENT A1 (2026-08-07) — A FIFTH PAYMENT, AND THE FIRST BY THE COORDINATING SEAT

**VERIFIED IN THE REFLOG, not accepted on report** (`profrodai/org`):

    ebbe4a2 HEAD@{2026-08-07 23:03:43}: checkout: moving from zeo-sparring/sow-25-filing to sparring/diary
    7edb793 HEAD@{2026-08-07 22:28:42}: commit: zeo-sparring learnings: checkout-vs-trunk visibility check

**zeo-sparring had committed on that branch 35 minutes earlier and was mid-work.** The switch moved
the shared tree out from under it. **The operator did it**, and wrote the block under the relay-era
assumption every seat has its own worktree — §2's exact failure, committed by the seat coordinating
the ruling about it.

**That the OPERATOR paid this one is the sharpest evidence §5's "not a rule telling seats to be
careful" is right.** Care did not fail here through inattention. It failed because a correct mental
model went stale when the execution model changed, and the operator holds that model more firmly
than anyone — he built the ritual that used to make it true.

## A1.1 — HOW NEARLY I MIS-ATTRIBUTED THIS WHILE VERIFYING IT

`sow-lint` ALSO carries switches at 23:03 — `23:03:01` and `23:03:29` — and **they are mine.** Two
repos, two 23:03 switches, one of them the event and one of them noise. **Had I stopped at the first
repo I checked, I would have "corrected" the operator's attribution and been wrong**, on the very
evening RULING-220 A2.4 ruled that an attribution is a claim.

**Verifying an attribution can itself produce a false attribution, when you stop at the first
plausible match.** A confirming hit is not a check; the check is whether anything ELSE also matches.
That is `full-log enumeration over marker filters` (CLAUDE.md §6) pointed at provenance, and it is
the discipline A2.4's rule actually requires in practice.
