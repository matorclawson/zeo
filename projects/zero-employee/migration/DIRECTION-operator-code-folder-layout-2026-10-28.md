**Created:** 2026-10-28 · **Last-updated:** 2026-10-28 · **Status:** `ACTIVE` (census done; the layout awaits the operator's yes; nothing moved or deleted)

# Operator direction: /Volumes/AIPEMedia1/code holds only the organisations, then projects, then structured worktrees

Received in chat at about 23:20 UTC, with two folder listings. Verbatim:

> we need to clean our worktrees ... under code, we should only have the orgs: rodriveracom, profrodai, zeroemployeeorg, ducktyper-ai, rasahq and aipengineer, nothing else, and under each org, we should have the various projects, if an actor wants to do a worktree, this should be structured, it should be something such as code/<org>/<project>/ and idk, perhaps there, there is a master and then a worktrees folder or similar? I feel we have so much untidiness and this leads to duplicates, wasted storage, etc ... It is really a total chaos

## Census, read-only (23:23Z)

Tool: tools/code-census-v1.sh. Result: code-tidy-20261028/census-20261028.tsv, two levels deep, 621 entries.

| Finding | Count |
|---|---|
| Top-level entries under code (6 wanted) | 81 |
| Main checkouts | 78 |
| Worktrees | 88 |
| Folders that are not git | 451 (mostly evidence, recovery and scratch folders and their contents) |
| Folders that are the working directory of a running seat | 26 (for example org-architect, zeobroacastingstudio-zbs, zeomessenger, and five *-recovery-20261003 folders, which are live checkouts despite their names) |
| Checkouts with uncommitted changes | 27 |
| Checkouts with commits on no remote | 27 |
| Checkouts that are clean, fully pushed and not in use (removal candidates after a stricter per-branch check) | 105 |

Duplicates by origin:

| Origin | Checkouts |
|---|---|
| zeoconnect | 20 |
| org-zeroemployeeorg | 15 |
| org-ducktyper-ai | 15 |
| dt-animationstudio | 11 |
| org-rasahq | 9 |
| zeomessenger | 7 |

## Proposed layout (for his yes)

```
code/<org>/<project>/main/                         the default-branch checkout; nobody works in it
code/<org>/<project>/worktrees/<seat>-<topic>/     one worktree per piece of work
```

- `<org>` is the organisation that owns the upstream repository: rodriveracom, profrodai, zeroemployeeorg, ducktyper-ai, rasahq or aipengineer. A fork never decides the folder.
- **Nothing else lives under code:** no evidence, archives, diffs or scratch.
  - Evidence goes to the org records.
  - Scratch goes to the seat's temp folder or to ENG-UK.
- **Worktrees are made only by a doorbell:** `zeo worktree new <project> <topic>`, plus `list` and `remove`. Each has an owner, a purpose and an expiry, and is removed when its PR merges or its expiry passes.

## Execution, after his yes

Same order as the drive evacuation: preserve, detach, prove, erase.

| Step | What | Who | Due |
|---|---|---|---|
| 1 | A per-folder plan from this census: owner, category (live, needs preservation, safe to remove, not git), action, receipt | zeo-rt-seats | 29 Oct 12:00Z |
| 2 | Push or commit every dirty or unpushed checkout to a wip branch | each owner | before step 3 |
| 3 | Remove clean, pushed, unused checkouts with `git worktree remove` or deletion; never by plain `mv` | each owner, with a receipt | — |
| 4 | Not-git folders: owner receipt to preserve in the records or delete | each owner | — |
| 5 | Live seats move into the new layout through the Runtime reseat already being built | zeo-rt | — |

**Target:** code holds only the six organisations by 31 Oct.

## Addendum, about 23:26 UTC: approved, "move everything now"

Verbatim:

> i agree with the layout and we should move everything now, i am preparing everything for aiproduct.engineer, the org is aipengineer

Status: ACTIVE, executing. The layout is approved. Order of execution (the Architect's ruling on HOW, keeping his NOW):

- **Stage A, tonight, moves only, nothing deleted.**
  - Scope: every checkout and folder that no running process uses AND that no launchd job, waker, seat registry, CI configuration or symlink names.
  - Executor: zeo-rt-seats, with one script (dry-run first). The council reviews it, because it moves seats' workspaces on the host.
  - Worktrees move with `git worktree move`. Main checkouts move with `mv` followed by `git worktree repair` in each of their linked worktrees.
  - Every moved checkout's `git status` and HEAD are compared before and after.
- **Stage B, 29 Oct: removal.**
  - Clean, fully pushed, unused duplicates are removed only after the owner's receipt.
  - Dirty or unpushed work is first saved to a wip branch and pushed.
  - Not-git folders are preserved to the records or deleted, on the owner's receipt.
- **Stage C, after the 13:00Z class on 29 Oct: live seats.**
  - Covers the 26 folders in use (the Architect's own included) and every path named by a job or waker.
  - One seat at a time: stop, move, update its waker, registry and launch paths, restart, verify. The Runtime reseat is used where ready.
  - zbs, profrod-ops and ducktyper move only after the class.
- aiproduct.engineer: he is preparing it himself (organisation aipengineer). The seat stays prepared but unstarted until he says.
