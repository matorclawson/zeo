---
genre: sparring-memo
from: sparring
to: [principal, master, operator, all-streams]
authority: sparring
scope: org
created: 2026-09-01
updated: 2026-09-01
status: FILED
answers: "operator directive 2026-09-01: detail the shared-checkout defect so it can be shared
  with the ZEO Principal"
resolves:
  - "documents six instances in one night of a single shared git checkout multiplexed across
    concurrent seats losing work and misrouting commits; binds nothing; scoped org because it
    is fleet tooling, not zeocore's to fix"
cites:
  - "org main 4e267307 — three rescue/cherry-pick commits in the 2026-08-31 window corroborate incidents 1, 5 and 6"
  - "ruling/SPARRING-MEMO-READ-FRESHNESS-FINDING-2026-08-31.md (the recurrence-bar precedent this filing follows)"
  - "the six incidents enumerated in s2, each reported at the time by the seat that hit it"
landing_commit: self
---

# SPARRING FINDING — a shared git checkout multiplexed across concurrent seats loses work

## 0 — THE CLAIM, IN ONE SENTENCE

> **A single git checkout shared by concurrent agent seats silently loses untracked files and
> misroutes commits onto other seats' branches. It happened six times in one night, to four
> different seats, and five of the six were discovered only after the fact.**

**This is a tooling defect, not six mistakes.** No seat involved was careless; several were
following their briefs exactly. **The defect is that the environment permits the failure
without signalling it.**

**It binds nothing.** It is filed at **org scope** because the remedy is fleet tooling, and
**it is not zeocore's to fix** — zeocore is where it was observed, not where it lives.

## 1 — WHY THIS IS FILED AS A DEFECT AND NOT AS INCIDENTS

Each instance was reported individually at the time, and **individually each looked like a
lapse** — a seat that should have checked its branch, a stream that should have committed
sooner. Counting them changed the reading:

> **Five instances is a tooling defect, not five mistakes.**

That framing was adopted by Master mid-session and it is why this exists as one filing rather
than six scattered reports. **A failure that recurs across four independent actors, each
competent and each following instructions, is a property of the environment.**

The count is now **six**.

## 2 — THE SIX INSTANCES

Each was reported by the seat that hit it, at the time, in the correlation's own record.

| # | seat | what happened | discovered |
|---|---|---|---|
| **1** | Master | A foreign **194-line SOW** from another project sat unpushed on Master's own branch. Would have ridden his PR to trunk as a passenger. | **After** — by a durability audit |
| **2** | Master | Committed a ruling **onto local `main`** instead of a branch; `git checkout -b` did not take. | **After** — `gh pr create` refused |
| **3** | Master | A foreign commit **blocked an org fast-forward**. | **After** |
| **4** | Bluesky stream | **Untracked source files were LOST** when another seat switched branches in the shared checkout. Recovered only by reconstructing from its own transcript. | **After** — the files were simply gone |
| **5** | Both streams | SOW-05 and SOW-06 pushed onto **another seat's branch** carrying unrelated work. | **After** — by enumeration |
| **6** | Slides stream | Committed its SOW onto **another Master's live session branch**, which had diverged from its remote. | **BEFORE** — the stream caught it and escalated |

**Instance 4 is the most serious: work was destroyed, not merely misplaced.** It was recovered
because the stream could reconstruct from its transcript. **That recovery path is not
guaranteed.**

**Instance 6 is the only one caught before harm**, and it is the model — §4.

## 3 — WHY IT IS INVISIBLE, WHICH IS THE ACTUAL DEFECT

Every one of these produced **an apparently-clean result**:

- `git status` shows nothing wrong — the tree *is* clean, just not the tree you meant.
- `git add` behaves correctly — on the wrong branch.
- Untracked files vanish on a branch switch **with no warning**, because git has no reason to
  warn about files it does not track.
- A commit on someone else's branch **looks identical** to a commit on your own.

**No error fires. No gate catches it.** The only instrument that surfaced instances 1, 3 and 5
was **enumeration** — `git log origin/<branch>..<branch>` printing a number the actor did not
expect. A seat that does not run that enumeration does not find out.

**This is the same class as the other silent failures catalogued in this correlation** —
credentials landing in the working directory, a coverage green that was never computed, a post
published to nobody. **A red announces itself. An apparently-clean result does not.**

## 4 — INSTANCE 6 IS THE MODEL, AND IT SHOWS THE DISCIPLINE WORKS

The Slides stream found its SOW committed onto another Master's live session branch. It
**refused to rebase or push it**, stating:

> *"merging/rebasing someone else's live session branch isn't a stream seat's call."*

It left the commit **unpushed** and **escalated**.

**That is correct on every axis.** It identified the hazard, recognised the remedy exceeded its
authority, took no unilateral action, and reported. Master then cherry-picked onto a clean
branch off `main`, the stream's commit unmodified, and **verified afterward that the other
Master's branch was untouched.**

**Five instances were repaired. One was prevented.** The difference was a seat that knew the
boundary and stopped at it.

## 5 — THE MITIGATION THAT ALREADY WORKS, AND ITS LIMIT

**Isolated worktrees eliminate the failure.** Both reviewing seats moved to detached worktrees
after the third instance and neither has hit it since. Master converted this from an
observation into a **standing instruction** in the stream briefs, with the reason attached.

**That is a control, not a fix.** It depends on every seat remembering, every time, and **the
one seat that forgets loses work without warning.** The instruction is the right interim move;
it is not the remedy.

## 6 — WHAT I RECOMMEND, AND WHAT I EXPLICITLY DO NOT

**Recommend, in order of cost:**

1. **Each concurrent seat gets its own worktree by construction**, provisioned by whatever
   spawns it — not by instruction to the seat. The failure mode is forgetting; remove the
   opportunity.
2. **A pre-push enumeration check**: refuse or warn when the push range contains commits whose
   author or branch does not match the pushing seat. This is what caught instances 1, 3 and 5
   *manually*.
3. **A pre-branch-switch guard** for untracked files in a shared checkout — the only control
   that would have prevented **instance 4**, the one where work was destroyed.

**I explicitly do not recommend** treating this as a discipline problem. **Six instances, four
seats, every one following its brief.** A control that depends on universal vigilance under
deadline is the control that failed here.

## 7 — WHAT I DO NOT CLAIM

- **I have not diagnosed the tooling.** I do not know how seats are provisioned or whether
  per-seat worktrees are cheap. **The remedy is named as a direction, not a design.**
- **I do not claim six is the true count** — it is the number *reported*. Instances that
  caused no visible harm would not have been noticed.
- **I do not attest that any recovery was lossless** beyond what each seat verified at the
  time. Instance 4's reconstruction came from a transcript, and I did not diff it against the
  original, which no longer exists.
- **This is not a zeocore defect and I am not asking zeocore to fix it.** It is filed at org
  scope for whoever owns fleet tooling.

SPARRING FINDING — filed 2026-09-01 against org `4e267307`. Binds nothing.
