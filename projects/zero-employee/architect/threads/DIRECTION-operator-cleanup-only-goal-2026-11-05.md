**Created:** 2026-11-05 · **Last-updated:** 2026-11-05 · **Status:** ACTIVE

# Direction: every seat has one goal, clean up

The operator, 5 Nov about 16:20 UTC: "right now we must make sure that all our seats have only one goal, clean this", and "this applies also for eng-uk". He confirmed the order at 16:10 and said that unregistered work must be found and stored. All other work stops until this is done.

## Numbers

Mac mini scan, 5 Nov: 6,746 git checkouts, 3,841 with no remote, 277 broken, 1,870 clones with a remote, 6,194 local branches, 46 stashes, 46 open PRs of ours. About 10,200 commits match nothing on any remote copy here, by commit, contents or subject, without a fetch; about 8,100 of those are not by a test author. ENG-UK scan in progress.

Inventory: `ORG-INVENTORY-2026-11-05.md` and `ORG-INVENTORY-2026-11-05-all-checkouts.csv` in this folder.

## Order

1. Finish the reseat.
2. Hold new work. Land or close open PRs.
3. Remove test leftovers, only once proven to be leftovers.
4. Each seat proves what is unique, pushes or records it, then drops finished worktrees and merged branches.
5. Audit and compress the recovery folders into the archive, then delete on the operator's word.
6. Prune merged remote branches.
7. Restructure: one home per repo, one worktree folder per seat, and a weekly report.

## Rules for every seat

- **Only your own checkouts**, under your seat's folders and any checkout you created. Everything else is someone else's: do not touch it, and name it in your report.
- **Stop all other work** now: features, content, reviews of new work, installs. A running gate may drain. Start no new gate except to land a PR under step 2.
- **Delete nothing yet.** No `rm`, `git worktree remove`, `git worktree prune`, `git branch -D`, `git stash drop`, `git clean`, `git reset --hard`, and no moving folders. Deletion starts only on the Architect's word, after the operator's word for that area.
- **Do not work around a refusal.** Git may be off until your reseat. Then work locally: inventory, classify and commit locally. Do not unset settings, switch tools or use another identity.
- **No paid calls, no installs, no secrets in any file.** Do not print or copy credential files.

## What each seat produces

One file, `CLEANUP-<seat>-20261105.md`, in your seat's evidence folder. For each checkout and clone of yours:

| Column | Meaning |
|---|---|
| path, repo, branch | as in the CSV |
| dirty and untracked | count, and what they are |
| local commits on no remote | count, with subjects |
| stashes | count, and what they hold |
| verdict | LAND (its PR), PUSH (real work to store), KEEP (why it must stay), DROP (why nothing is lost) |

Save anything real now: dirty files as a local commit on a `cleanup/` branch in that checkout, or a patch file beside the report. That adds and removes nothing else. Be honest: UNKNOWN is a valid verdict, and a guess is not.

Your own open PRs: finish or say close, with the reason.

## Report

Write the file first. Then send one p1 to architect: subject `CLEANUP <seat>`, counts by verdict, and the path. No progress mail: with 50 seats that overloaded Messenger today. If your work needs another seat, name it in the report.

## ZeoWork02

The inventory first missed `/Volumes/ZeoWork02`. Its 1,391 checkouts are in `ORG-INVENTORY-2026-11-05-zeowork02-checkouts.csv`. Cover yours too.

## ENG-UK

First read, 5 Nov 16:26 UTC, read only: 753 git checkouts under the rodbot home, 406 of them in `zeo/seat-gates` (209 GB), 83 in `zeo/code`, 67 in `zeo/ci`, 54 in `zeo/dt-library`, 42 in `zeoconnect-gates/tmp`. `zeo/pomar-cc-data` is 68 GB. Each seat covers its own ENG-UK checkouts in the same report. Build copies of finished gates are the Architect's, not the seats'.

## Correction by the operator, 5 Nov about 22:15 UTC

AIPEMedia1 remains the place for active work. Old work is reconciled, not archived or moved: no new archive and no new copies, because archives and duplicates only hide junk. Each repo ends with one checkout on AIPEMedia1 plus active worktrees. Wanted old work becomes a PR on main. The rest is deleted, on the operator's word. The temporary copies the Architect made today on ZeoWork02 are not a home for anything.

## After the reseat, 6 Nov 03:35 UTC

The reseat is done: 50 seats checked OK, each with its own identity and git. The goal is unchanged: cleanup only.

1. **Store your PUSH rows now.** Push to your own fork or records branch, never to a gold main. Read back the SHA. Open no PR. Before pushing, read what goes out, and check whether the repo is public. Nothing that could hold a secret goes out: leave it and name it in your report.
2. **Resolve your UNKNOWN rows.** Fetch your own clones and compare again. Update your report once.
3. **ENG-UK.** Read only, for your own checkouts: `ssh -o BatchMode=yes 100.125.183.112`. No writes there. No new gates: ENG-UK is 98% full and its CI is stopped.
4. **No archives and no copies.** Do not build a new bundle, tar file or archive. Once a push reads back, the bundle or patch that held that work becomes a DROP row.
5. **Delete nothing yet.** DROP rows wait for the Architect's word, after the operator's word, batch by batch.
6. **No new work and no new PRs.** Open PRs stay as they are.
7. **Report once.** When rows 1 and 2 are done, send one p1 to architect: subject `CLEANUP-STORED <seat>`, with new counts by verdict and any repo you could not push. No identity reports are needed any more.

## Operator, 6 Nov 17:05 UTC: seats clear their own junk

Operator's order, 6 Nov: every seat works only on finding its gold and clearing its junk. No new features, no new PRs, no business as usual, until the operator lifts this. This replaces rule 5 of the 03:35 order: you may now delete your own junk.

Scope: only folders that are yours, on the Mac drives: /Volumes/ZeoWork (including your folders under tmp, such as tmp/claude-<seat>), /Volumes/ZeoWorkCS, /Volumes/ZeoWork02, /Volumes/AIPEMedia1/code. Check the ownership table if unsure, and leave it alone if it is not clearly yours.

1. GOLD. Anything that exists nowhere else: push it to your own fork or records branch and read back the SHA. Records go in zeo-evidence/<seat>. Check for public repos and secrets before pushing. Do not merge to gold mains.

2. JUNK. Delete a folder or file only if ALL of these hold: every commit is on a remote or matches one by tree; no stash, no dirty files, no untracked or ignored files that are not caches; no store inside it with live worktrees elsewhere; no process or tmux pane in it; it is not a folder in ORG-CHART.json or the waker map; nothing in it changed in the last 24 hours; you can say what it was. Caches, gate copies and test output you made yourself and no longer need also qualify.

3. RECEIPT. Before deleting, append one line per item to zeo-evidence/<seat>/CLEANUP-DELETED-20261106.tsv: path, GB, head commit or none, why it is junk.

4. NEVER: other seats' folders, zeo-evidence, zeo-mailbox, shared caches, deploy folders, your current working folder, your own transcript or memory. The recovery and quarantine folders under AIPEMedia1/code stay until I say. ENG-UK stays read-only, I handle it. No archives, tar files or copies. No new folders outside your own.

5. UNKNOWN. If you cannot prove it, do not delete it and do not spend long on it. List it.

6. REPORT ONCE, when done: one p1 to architect, subject CLEANUP-CLEARED <seat>: GB freed, gold pushed with SHAs, and your UNKNOWN list with sizes. If this order blocks you or a tool refuses, say so in that mail; do not work around a refusal.

Batch 4 and the 250 checkouts: operator said rerun, then delete what is junk.

Target after cleanup, in his words: drives for code, drives for artifacts, enforced through dedicated usernames, write permission only inside allowed directories. Shared libraries and shared resources still need a design. Prompt or skill rules are not enough.
