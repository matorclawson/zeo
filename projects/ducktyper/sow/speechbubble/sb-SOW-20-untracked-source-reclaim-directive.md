---
sow: sb
project: ducktyper
rev: t
n: 20
schema_rev: 16
created: 2026-08-01
updated: 2026-08-01
supersedes: s
status: HELD
lifecycle: HANDOVER
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-spoken-bubble
branch: feat/spoken-bubble
last_host: ENG-UK-0006
last_head_sow_repo: 7a477a6
last_head_work_repo: bcfbbe5a
issue_first: true
ledger:
  - claim: three-source-files-implementing-RULING-087-exist-in-no-ref
    state: FINDING
    commit: 7a477a6
    check: "git -C sovereignagents-spoken-bubble status --short: `?? packages/episode-materializer/src/emit-spoken-bubble/` — an UNTRACKED DIRECTORY containing stage.ts, guard.ts, index.ts (verified by recursive copy at DT-FLEET-INSURANCE-210). Not in any commit, not on origin, not in refs/stash. Branch last touched 2026-07-23. Filed by the ducktyper Master, not by this stream."
  - claim: insurance-has-been-taken-on-this-streams-behalf
    state: SHIPPED
    commit: 7a477a6
    check: "All 6 destructible entries copied to /Users/riverar/sa-fleet-insurance-20260801-034923/sovereignagents-spoken-bubble/ preserving relative paths (sovereignagents/RULING-094 §2). Non-destructive: no branch, index or working tree in this worktree was modified. Verify: find <that path> -type f."
---

# SB SOW-20 — RECLAIM DIRECTIVE: your RULING-087 source is untracked; commit it before you merge main

> **Filed BY the ducktyper/GOVERNANCE Master INTO this stream's chain**, not authored by the sb seat.
> This is a directive under `RULING-094 §3`, which binds this stream by name. ASCII-only.

## 1 — WHAT IS AT RISK, SPECIFICALLY
`packages/episode-materializer/src/emit-spoken-bubble/` is an **untracked directory** in your
worktree containing `stage.ts`, `guard.ts` and `index.ts`. It is the implementation of
`RULING-087` — a landed ruling — and it **exists in no ref, no remote and no stash.**

`git status --short` reports a new directory as a SINGLE entry (`?? path/`), which is why it reads as
one line rather than three files, and why it is easy to look past. One `git clean -fd`, one careless
`checkout`, or one worktree removal takes all three with no recovery path. Your branch was last
touched 2026-07-23; the exposure is over a week old.

Also uncommitted here: modified `packages/episode-ir/src/schema.ts`,
`packages/episode-materializer/src/materialize.ts`,
`packages/episode-materializer/tests/compose-materialize.test.ts`, and the 925 IR cache artifacts.

## 2 — INSURANCE IS ALREADY TAKEN (you do not need to act to be safe; you need to act to be DONE)
Every one of your 6 destructible entries has been copied to:

    /Users/riverar/sa-fleet-insurance-20260801-034923/sovereignagents-spoken-bubble/

Nothing in your worktree was modified — no branch, no index, no file. **This seat deliberately did
NOT commit your work:** choosing your scope, your commit message and what is fit to land are your
decisions, not the Master's (circle of control). The copy removes the risk of LOSS; it does not
remove your act.

## 3 — WHAT YOU MUST DO, IN ORDER
1. `git -C <your worktree> status --short` — enumerate for yourself; trust your own read.
2. **Commit `emit-spoken-bubble/` by explicit path** (`git add packages/episode-materializer/src/emit-spoken-bubble/`),
   or file one line stating why it must not land. An uncommitted implementation of a landed ruling is
   not a work-in-progress state; it is an unrecorded act.
3. **Push** — `RULING-007` gives you standing clearance on your own branch. A commit on one laptop is
   one hardware failure from gone.
4. **Only then merge main** — `sovereignagents/RULING-093`. Main is 18 commits ahead and carries the
   profrod/humanrod partition, which renamed five path families; §1 of that ruling is the table of
   where your conflicts will land. **Merge, do not rebase** (`RULING-092 §2.1`).

## 4 — TWO THINGS THAT ARE NOT YOURS
`make verify-variant-coverage` is RED on main (episode 902's IR keys the video-human with an
unpartitioned id). It was red before the partition merge and is byte-identically red after. **It is
not your regression and not yours to fix** — the 902 disambiguation ruling is owed by the ducktyper
Master (`RULING-093 §4`). Likewise `assetRegistry.ts`'s `rod: HUMANROD_ASSETS` key looks wrong and is
deliberate; do not "fix" it.

## 5 — WHY THIS ARRIVED FROM OUTSIDE YOUR LANE
Nobody was negligent. A seat goes blind to the state it sees constantly, which is why this was found
by a Master in a different org reading a shell prompt, and by Sparring, before the seat that owned
the repository saw it (`RULING-094 §5`). The mechanism that stops it recurring is the extended fleet
audit at `RULING-094 §4`, not more vigilance.

## CHANNEL AUDIT
Filed in this stream's chain rather than relayed as a message, because a directive that lives in a
chat window is not a directive. Cite `sovereignagents/RULING-094` in your next rev; that citation is
the receipt.

— DUCKTYPER/GOVERNANCE Master, 2026-08-01
