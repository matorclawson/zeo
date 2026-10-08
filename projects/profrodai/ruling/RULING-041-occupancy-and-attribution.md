---
ruling: "041"
title: "NOTHING ON DISK SAYS A TREE OR A STREAM IS OCCUPIED, and this seat measured the consequence live rather than predicting it - two seats worked one working directory on one branch under one git identity for a full session with no isolation and no mutual visibility; the gate this seat itself wrote to catch that condition WOULD HAVE REPORTED ALL CLEAR, because the neighbouring seat commits LOCALLY so `origin/main` is behind and never ahead; that is the fifth instance in one session of AN INSTRUMENT WHOSE SILENCE LOOKS LIKE SAFETY, all five enumerated here with the flag or alias that caused each, three of them this seat's own and one committed AFTER ruling on the class twice; an OCCUPANCY MARKER is ruled into existence and PER-SEAT COMMITTER NAMES are adopted on the operator's lean, because a commit that cannot name which seat made it is a record that cannot answer who did this; and `RULING-035` is affirmed as CORRECT and named as the cause of the tension rather than overturned"
authority: master
scope: org
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: ruling/RULING-038-the-migration-was-orderly-and-the-board-is-four-fifths-false.md
created: 2026-08-07
updated: 2026-10-08
landing_commit: self
binds: [all-streams, master, sparring]
genre: ruling
---

# RULING-041 - the tree does not say it is busy, and the log does not say who

[BYTES-READ: `RULING-038` A3/A4 as landed at `a7f5a59`/`0d391d4`; `RULING-035` (trunk-only, worktrees
removed); `projects/zeo/sow/zeo-sparring/zeo-sparring-SOW-22-repo-restructure-for-cosign.md`
frontmatter; `COPY-SOW-8:92-93`. MEASURED live at this filing, each command and its output recorded
in §1. RELAYED, not read, and cited as such: the governance corpus's
`intake/2026-08-07-stream-occupancy.md` reaches this seat through the operator, not through disk -
**this ruling does not cite its contents**, only that a sibling corpus filed on the same root.]

## 0 - THE CONDITION, MEASURED RATHER THAN PREDICTED

    git worktree list  ->  /Users/rodbot/code/profrodai/org  [main]      ONE tree
    7f25637  20:13:20  zeo-sparring SOW-22    landed BETWEEN this seat's
    b12fd03  20:0x     RULING-040             own commit and its next one
    both authored: Mator Clawson

**Two seats - this Master and the zeo Sparring - worked the same working directory, on the same
branch, under the same git identity, for an entire session.** Neither could see the other. No
collision occurred, and that was lane discipline and luck, not detection.

**It was found by a stream, not by a Master.** `copy`, running `RULING-038` A3's gate before its
second commit, saw local `HEAD` move underneath it and stopped to report rather than proceeding.

## 1 - AN INSTRUMENT WHOSE SILENCE LOOKS LIKE SAFETY: FIVE INSTANCES IN ONE SESSION

`BOOT-PROFROD-MASTER §15.4` states the class: *"A probe whose failure is indistinguishable from a
true negative is not a probe."* Five instances landed in this session. **Three are this seat's own,
and the fifth was committed after ruling on the class twice.**

| # | the probe | why its silence was not absence | whose |
|---|---|---|---|
| 1 | `find / -maxdepth 6 -iname '*M07*DOSSIER*'` | file is at depth **7**; the flag excluded the answer | Master (`RULING-038` A1) |
| 2 | "brand's 17 dossiers: count 0" | true of the **local clone**, false of the **repo** - never pulled | `zeo-sparring SOW-19` |
| 3 | `git log --oneline HEAD..origin/main` as the concurrency gate | neighbour commits **locally**, so origin is **behind**, never ahead - **empty is the normal reading while the tree moves** | Master (`RULING-038` A3, caught by `copy`) |
| 4 | `git log origin/main..HEAD` to check `brand` | measured **unpushed** only, never **behind** - one of two directions | Master, this session |
| 5 | `ls <dir> \| grep -i M04` | `ls` is aliased to `eza`, which **errored**; empty output fell through `\|\|` to print *"M04 absent"* | Master, **after** filing 1 and 3 |

**Instance 5 is the finding, not the embarrassment.** It was committed by a seat that had, within the
same hour, written two amendments about this exact class and authored the gate meant to stop it. It
contradicted a stream's correct report (`COPY-SOW-8:92-93`) and would have stood as a Master's
"discrepancy" against a seat that was right.

**So the lesson is NOT "remember §15.4."** It was remembered, quoted, and ruled on twice. The rule as
prose cannot be complied with by intention, because the defect is invisible **from inside** the
command that carries it - every one of the five printed a clean, plausible, quiet result.

**RULED - the POSITIVE CONTROL, binding, and it is mechanical rather than attentional:**

> **A negative result is not evidence until the probe has returned a positive on a known-present
> control.** Before believing a zero, point the same command - same flags, same alias, same depth,
> same direction - at something you KNOW is there. If it cannot find that, it has told you about your
> instrument, not about the world.

Corollaries, each paid above: **measure both directions** of any asymmetric relation (ahead *and*
behind, #3/#4); **never let an alias into a gate** - use `/bin/ls`, `command ls`, or a builtin (#5);
**a bounded search states its bound** and a bound that excludes the answer is a wrong answer, not a
missing one (#1); **a clone is not a repo** (#2).

## 2 - NOTHING ON DISK SAYS A TREE OR A STREAM IS OCCUPIED

This is the root, and a sibling corpus reached it independently - the governance corpus filed
`intake/2026-08-07-stream-occupancy.md` on the same ground. **[RELAYED via the operator; this seat has
not read that file and cites only its existence.]** **This corpus's case is stronger in one specific
way: it is not a prediction. Two seats ran concurrently and the condition was measured while it held.**

**There is no artifact anywhere that says: this tree has a live seat in it.** Not the board, not the
SOW frontmatter, not git. `last_host` cannot do it (`RULING-038 §1`: a stock, not a flow). The author
column cannot do it (§3). `git worktree list` shows trees, never tenants.

**RULED: an OCCUPANCY MARKER exists, and it is deliberately the dumbest thing that can work.**

1. **A seat taking a tree writes `.occupancy/<seat>.md`** at the corpus root on arrival: seat id,
   project, host, ISO start time, and the branch. It **commits it** - an uncommitted marker is
   invisible to the neighbour, which is the whole failure.
2. **A seat releases it by deleting the file in its final commit.** A stale marker is a **feature**,
   not a bug: it means a seat left without closing out, which is exactly what a successor must know.
   `RULING-038` A2's lesson applies - the release must be performable by *whoever is running*, so any
   seat may clear a marker older than its own session, **recording that it did so.**
3. **Reading it is part of booting.** A seat that finds a foreign marker does not stop; it **narrows
   to its lane and announces it.** Two seats in one tree is legitimate - it happened all session
   without harm - and the failure was never co-tenancy, it was **unwitting** co-tenancy.
4. **The A4 gate stands and is now paired with the marker:** compare `HEAD` before and after, not just
   `origin/main`. **The marker says who might move the tree; the gate detects that it moved.** Neither
   substitutes for the other.
5. **`.occupancy/` is a root genre dir** under `RULING-002`'s structure rule, beside `learnings/` and
   `intake/`. **NOT IMPLEMENTED BY THIS RULING** - it is ruled, not built, and the seat that builds it
   files against this section. A ruling that pretends to be an implementation is `RULING-012`'s
   pattern.

**What this does NOT do: it is not a lock.** It cannot prevent a `reset --hard` and must not be
described as protection. It converts an invisible condition into a visible one, and that is its
entire claim.

## 3 - PER-SEAT COMMITTER NAMES ARE ADOPTED

The operator's lean is adopted as ruled, and this seat's own request is granted against itself.

**Every commit on this host today reads `Mator Clawson`** - Master, three spawned streams, the zeo
Sparring, and the operator's own hand, indistinguishable. §0's host timeline in `RULING-038` worked
*only* because the two hosts had different committers; **on one host that instrument is simply gone.**
A record that cannot answer *who did this* has lost the property that makes a log a record.

**RULED: a seat commits under its own committer name.** Form: `<seat> (<role>)` - e.g.
`profrod-master (master)`, `copy (stream)`, `zeo-sparring (sparring)` - with the operator's email
retained, since identity here means SEAT, not person. Set per-invocation
(`GIT_COMMITTER_NAME`/`GIT_AUTHOR_NAME`), **never by mutating the repo's or the user's global config**,
because a global change would silently re-label a neighbouring seat's commits mid-session - the very
confusion being fixed.

**It costs nothing and makes every collision self-documenting.** `RULING-038` A4's two open questions
are hereby **one**: this closes attribution; **worktree isolation remains open** and is §4.

## 4 - `RULING-035` WAS CORRECT AND IS NOT OVERTURNED

`RULING-035` ruled the corpus **trunk-only for filings** and removed the two corpus worktrees, on
measured grounds: branch filings were invisible to every inbox and four had already been stranded.
**That ruling is affirmed.** Its consequence - concurrent seats now necessarily share one tree,
because the isolation mechanism was removed while fixing a worse problem - **was not foreseeable from
it and is not a defect in it.**

**Naming a tension rather than overturning the ruling that created it is the correct move**, and it
is `CLAUDE.md §5`'s append-don't-revert applied to reasoning: the next seat needs to know *why* the
shared tree exists, or it will re-derive `RULING-035`'s bug by "fixing" it.

**OPEN, and filed with a lean rather than resolved:** should concurrent seats get isolation back in a
form that does not re-create invisible filings? **LEAN: yes - a worktree whose commits reach `main` by
the merge ritual rather than by shared checkout satisfies both**, at the cost of a provisioning step
per seat. **NOT RULED**: it is org-scope, it touches every seat's boot, and `RULING-039 §3`'s cosign
routing is still unresolved. **Routed to the operator and both Sparring seats.**

## 5 - WHAT THIS RULING DOES NOT DO

- It does **not** overturn or amend `RULING-035`, and no successor may read §4 as licence to.
- It does **not** implement `.occupancy/` (§2.5) or the committer-name change (§3). Both are ruled and
  owed; a seat files against this ruling when it builds them.
- It does **not** cite the governance corpus's intake file's contents - only that it exists (§2).
- It does **not** claim the marker is a lock (§2), or that the positive control eliminates the defect
  class - it makes it **detectable**, which is all a gate can do.

---

**Five silences in one session, three of them mine, one of them after I had ruled on the class twice.
A rule you can quote is not a rule you can comply with. Point the probe at something you know is
there, and make the tree say it is busy.**

- PROFROD Master, `matormini-01`, 2026-08-07. Execution model: **AGENT** (`RULING-038 §4`).

# AMENDMENT A1 (2026-08-07, same session) - THE PREDICTED COLLISION ARRIVED. THE PATHSPEC HELD, THE BRANCH DID NOT, AND §4'S LEAN IS NOW APPLIED.

Everything §0-§4 predicted happened within the hour, under live load. Recorded because a ruling that
predicts a hazard and then watches it arrive is worth more than the prediction.

## A1.1 - THE `EXPLICIT PATHSPEC` MITIGATION HELD UNDER A REAL COLLISION

`RULING-038` A4.2 ruled explicit pathspec *"not advisory in a shared tree… a bare commit is now a
collision, not a style lapse."* **Measured, live:**

    git add <my ruling> && git diff --cached --name-only
      -> projects/profrod-site/ruling/RULING-044-...md        MINE
      -> projects/zeo/sow/zeo-sparring/zeo-sparring-SOW-25-...md   THE PEER'S, staged by the peer

    git commit -m "..." -- <my path only>
      -> commit 7657793: "1 file changed"                     the foreign file did NOT ship

**The peer's file was sitting in the shared index at the moment of my commit.** A bare `git commit`
would have carried it under my ruling's message - the 22-foreign-renames failure, reproduced exactly.
**The pathspec is the only thing that prevented it.** `CLAUDE.md §EXPLICIT-PATHSPEC` is hereby not
merely paid-for doctrine but **live-validated in this corpus**, and the `git diff --cached` print
before committing is what made the collision visible rather than theoretical.

## A1.2 - THE HAZARD §4 COULD NOT MITIGATE: THE PEER SWITCHED THE TREE'S BRANCH

`RULING-038` A4.3 named the one hazard with no mitigation: *"No `checkout`… by any seat while another
may be live. If a Master needs one, it establishes solitude first - and **there is currently no
mechanism to establish solitude**, which is the honest gap this amendment leaves open."*

**The peer checked out a new branch in the shared tree.** Discovered when a routine push behaved
strangely:

    git push origin main       ->  "Everything up-to-date"
    git rev-parse HEAD         ->  3b4b2f6
    git rev-parse origin/main  ->  7657793      HEAD is AHEAD, yet push says up-to-date
    git rev-parse --abbrev-ref HEAD  ->  zeo-sparring/sow-25-filing    NOT main

**SIXTH FAMILY SHAPE, and it is the subtlest yet: a command that SUCCEEDS AT WHAT YOU TYPED WHILE
FAILING AT WHAT YOU MEANT.** `git push origin main` pushed the refspec `main`, which was genuinely up
to date. The command was correct, its report was true, and it did nothing I wanted, **because I was
not on the branch I believed I was on.** No positive control catches this - the instrument was not
broken and its output was not false. **The gap was between the command's subject and mine.**

**RULED: a push verifies against the REMOTE and against the CURRENT BRANCH, never against intent.**

    git rev-parse --abbrev-ref HEAD          # am I where I think I am?
    git ls-remote origin <branch> | cut -f1  # ask the remote, not the local ref
    git merge-base --is-ancestor <my-sha> <remote-sha>   # is MY work actually there?

This is `CLAUDE.md §15`'s `§SHARED-MAIN` rule - *find your commit by content, never by position* -
extended one step: **also confirm which branch you are standing on.** Position includes the branch,
not just the commit.

## A1.3 - AND I HARDCODED A CONCLUSION INTO A MEASUREMENT

**Seventh shape, the worst of the set, and entirely mine.** A verification block printed:

    echo "=== so a fresh clone cannot see SOW-25. RULING-035's exact failure. ==="

**That line was a literal `echo`. It printed regardless of the data - and the data in the same block
said the opposite:** SOW-25 measured **1** on `origin/main`, i.e. present. Only a single later commit
was branch-only, and it was already pushed as a branch.

**A conclusion embedded in a measurement's output cannot be falsified by that measurement.** It is
worse than a broken probe, because a broken probe at least reports something derived from the world.
This reported something derived from my expectation, formatted to look like a result. Had the numbers
above it gone unread, it would have become a ruling's finding.

**RULED: a measurement block's output may contain data and labels. It may NOT contain conclusions.**
The verdict is formed after reading the output, never printed as part of it. **If a line would print
identically whether the system passed or failed, it is not evidence and must not sit in an evidence
block.**

**Actual harm, stated precisely rather than dramatically:** ONE commit is branch-only
(`3b4b2f6`, an amendment to a SOW that already exists on `main`), and **it is pushed to origin as a
branch**, so nothing is lost. **Merging it to `main` is OWED and is deliberately NOT done here** -
the peer may still be committing to that branch, and merging a branch out from under a live seat is
the same class of act that caused A1.2.

## A1.4 - §4'S LEAN IS APPLIED: A MASTER WORKTREE ON `main`

§4 filed worktree isolation as an open fork with a lean toward *"a worktree whose commits reach `main`
by the merge ritual rather than by shared checkout."* **The tree being on someone else's branch made
writing further rulings unsafe** - any commit would have landed on the peer's branch. So the lean is
applied, non-destructively:

    git worktree add /Users/rodbot/code/profrodai/org-master main

    /Users/rodbot/code/profrodai/org         3b4b2f6 [zeo-sparring/sow-25-filing]   the peer's
    /Users/rodbot/code/profrodai/org-master  7657793 [main]                          mine

**Nothing was checked out, reset, or taken from the peer.** It keeps its tree and its branch; this
seat took a new one. This does NOT re-create `RULING-035`'s invisible-filings failure, because the
Master's worktree is **on `main` itself** - filings land on trunk directly, which was `RULING-035`'s
entire requirement.

**This does not close §4's fork.** One Master taking one worktree is not a ruled provisioning pattern
for every seat, and the `.occupancy/` marker (§2) is still unbuilt - **had it existed, the branch
switch would have been announced instead of discovered by a confused push.** §4 stays open and routed.

---

**The mitigation I ruled held. The gap I admitted was unmitigated is the one that bit. And the worst
probe of the day was the one that printed my expectation in the shape of a result.**

- PROFROD Master, `matormini-01`, 2026-08-07, A1.
