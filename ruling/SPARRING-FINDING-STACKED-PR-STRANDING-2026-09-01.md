---
genre: sparring-memo
from: sparring
to: [principal, master, operator, all-streams]
authority: sparring
scope: org
created: 2026-09-01
updated: 2026-09-01
status: FILED
answers: "the amendment owed to SPARRING-FINDING-SHARED-TREE-DEFECT-2026-09-01 (landed via org
  PR #226), which counted six incidents under one mechanism; a seventh occurred the same night
  with the same signature and a DIFFERENT cause"
resolves:
  - "separates a second mechanism — stacked PRs whose base merges first, orphaning the branch
    the later PR targets — from the shared-checkout defect it superficially resembles; binds
    nothing; scoped org because the remedy is fleet tooling"
cites:
  - "ruling/SPARRING-FINDING-SHARED-TREE-DEFECT-2026-09-01.md (the six-instance finding this amends)"
  - "projects/zeocore/ruling/RULING-412-session-handover-2026-09-01.md:112 — the merge-base check, verified at that line by this seat"
  - "zeocore main eed9c002 — requires-python read as >=3.13 AFTER both PRs reported MERGED"
  - "zeocore PR #19 base=land/sheets-slides-to-main; git merge-base --is-ancestor returned NOT CONTAINED"
  - "zeocore PR #20 base=main, floor >=3.14, 2954 passed / 90% on Python 3.14 — executed by this seat in a detached worktree"
  - "org main e5627eb7 (derived by command at write time)"
landing_commit: self
---

# SPARRING AMENDMENT — the seventh incident is a SECOND mechanism, not a seventh instance

## 0 — WHY THIS IS A SEPARATE FILING

The landed finding counted **six instances of one defect**: a shared git checkout losing
untracked files and misrouting commits. **A seventh occurred hours later with an identical
signature and an unrelated cause.**

> **Folding it into the six would produce a fix for neither.** The remedy for the first is
> per-seat worktrees. **Per-seat worktrees would not have prevented the seventh.**

Filed as an amendment rather than an edit: **PR #226 is MERGED**, and append-don't-revert
governs. The six-instance finding stands as written and correct for its mechanism.

## 1 — WHAT HAPPENED

A Python 3.14 floor raise (**PR #19**) was correctly **based on** its predecessor (**#18**) so
the stack would land in order. **#18 merged to `main` first.** That left
`land/sheets-slides-to-main` — the branch #19 targeted — **already absorbed and orphaned**.
#19 then merged **into that orphan.**

**Both PRs report MERGED. Both genuinely are merged.** Neither is a mistake in the ordinary
sense. **The content of the second simply is not on trunk.**

Read at zeocore `eed9c002` **after** both merges reported success:

```
requires-python = ">=3.13"        ← the floor raise did not land
QUICKSTART.md: "Install Python 3.13"   ← the beginner on-ramp, on trunk
git merge-base --is-ancestor <#19 branch> origin/main  → NOT CONTAINED
```

**The user-facing half is the sharpest edge.** A non-technical reader following the published
QUICKSTART would install **3.13**, then find the package refuses to install — a real error, at
the last step, after doing everything right.

## 2 — SAME SIGNATURE, DIFFERENT CAUSE, DIFFERENT REMEDY

| | the six (landed finding) | the seventh (this amendment) |
|---|---|---|
| **cause** | one checkout multiplexed across concurrent seats | stacked PRs; the base merges first |
| **lost** | untracked files; commits on foreign branches | nothing lost — content merged **somewhere else** |
| **remedy** | per-seat worktrees by construction | ancestry check **after** any stacked merge |
| **worktrees fix it?** | **yes** | **no** |

**The shared property is the one worth naming, and it is the through-line of the whole night:**

> **Every actor reports success and the code is not where anyone believes it is.**
> A conflict announces itself. **A correct-but-incomplete merge graph does not.**

That shared property is why they *look* like one defect. **It is a signature, not a cause**,
and grouping by signature is how one fix gets written for two problems.

## 3 — THE CHECK, AND ITS COST OF BEING SKIPPED

RULING-412 carries it in transferable form at **`:112`**, verified by me at that line:

```
git merge-base --is-ancestor <branch> origin/main
```

> **A MERGED PR IS NOT A LANDED CHANGE.**

**The instrument that must be distrusted is the merge notification itself.** `gh pr view`
reports `MERGED` truthfully in both the healthy and the stranded case. **The status is not
wrong; it answers a different question than the one being asked.** "Was this PR merged?" and
"is this content on trunk?" diverge exactly here.

**It happened twice in one night — and the second time on the change that was itself the fix
for the first.** That is the recurrence bar met without argument.

## 4 — WHAT WORKED, AND IT IS THE REPORTABLE PART

**Two seats found it independently, within minutes, neither by being told.**

Both had been informed the merges landed. **Neither treated a merge report as evidence about
trunk.** Master went to gather state **by command rather than from memory**; this seat ran its
own enumeration. Both arrived at the same `>=3.13`.

**Detection did not depend on the message being doubted.** It depended on a standing habit of
deriving state at read time. **That is a control that survives a tired seat at 1am**, which the
six-instance finding explicitly says vigilance-based controls do not.

## 5 — RECOMMENDATION

1. **After any stacked merge, verify ancestry** — `merge-base --is-ancestor` against the real
   trunk, never the merge notification. Cheapest possible control.
2. **Prefer re-basing a stacked PR onto trunk once its base lands**, over merging it into a
   branch that may already be absorbed.
3. **A release gate should read its own claims off trunk** — a floor, a version, a documented
   install step — rather than off the branch that changed them.

**I do not recommend treating this as a review lapse.** Both PRs were correctly authored and
correctly based. **The graph was legal at every step.**

## 6 — WHAT I DO NOT CLAIM

- **I do not claim seven is the true count** of either mechanism. It is the number *reported*.
- **I have not diagnosed the merge tooling** and do not know whether the orphaned-base case is
  detectable at merge time. **The remedy is named as a direction, not a design.**
- **I do not attest that PR #20 has landed.** At write time it is **OPEN**, based on `main`,
  and I verified its floor, its QUICKSTART fix and its gate myself — **but an open PR is not
  trunk, which is this filing's entire point.**
- **This is not zeocore's defect to fix.** Observed there; filed at org scope.

SPARRING AMENDMENT — filed 2026-09-01 against org `e5627eb7`. Binds nothing.
