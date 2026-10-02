---
ruling: NNN                # assigned at integration (R-30d)
legacy_name: R-41
genre: ruling
title: "Merges resume today under a merge bridge with no required check; CI and every VM move to the MacBook under Pomar; matormini is for development only"
authority: operator        # the operator's direction of 2026-09-27, drafted by the elders
scope: org
binds: [zeo-rt, ducktyper, zbs, zeo-ledger, profrod-site, zeoapp, pomar, elders]
status: ACTIVE
requested_by: "operator 2026-09-27: 'we need to reestablish merge into zeo rt and ducktyper, we can't wait until tomorrow with pomar, remember that we must move all the ci and virtual vm to the mbp and use all of its cores for this, and matormini only remains for development'"
anchors:
  - ZEO-zeo-rt-elders-note-r24-woodpecker-image-dropped-finish-without-ci-2026-09-27.md §3
  - ZEO-zeo-rt-elders-note-r16-sow-63-ci-under-pomar-font-image-2026-09-26.md §2-§3
  - ZEO-zeo-rt-elders-note-r12-webhook-outage-sow-60-rulings-2026-09-26.md §3
  - RULING-NNN-golden-repos-R36-amendment-3-2026-09-25.md (R-36a break-glass; R-36f, operator merges)
  - RULING-NNN-runtime-keeps-itself-running-R31-2026-09-23.md (deploys)
created: 2026-09-27
updated: 2026-09-27
---

**Created:** 2026-09-27 · **Last-updated:** 2026-09-27 · **Status:** `ACTIVE`

# R-41: the merge bridge, and CI to the MacBook

## Why

matormini restarted at about 11:28 London. Woodpecker's encrypted image was not recovered, by the operator's decision (r24), so **no PR can get its required check**. Waiting for Pomar's CI would stop every merge for at least a day. R-36a's break-glass edits the ruleset once per merge, which is too many operator clicks for a day of merges. This ruling replaces it for the length of the bridge.

## R-41a: the bridge

**Scope:**

- zero-employee;
- DuckTyper, by the operator's direction as its operator (R-9);
- any other repository whose required check came from matormini's Woodpecker. The stream names it in its restart SOW.

**Start and end:**

- **It starts** when the operator unticks "Require status checks to pass" in the repository's `main` ruleset. That's one edit per repository, recorded in the next SOW of that repository's stream.
- **Everything else in the ruleset stays:** pull requests, approval of the most recent push, no force-push, no deletion.
- **It ends,** per repository, when the first CI run on the MacBook posts green on a head there, or at 2026-10-04 23:59 London, whichever comes first. The operator then ticks the box again and adds the new check's context.

**Each merge, under these conditions:**

1. **Up to date.** The stream brings the PR up to date with `main`. That's GitHub's Update branch, or a merge of `main` into the branch.
2. **The gate on that exact head.** In a clean worktree checked out at the PR's head, the stream runs the repository's gate, `make verify` (§6a). It posts on the PR:
   - the head SHA;
   - the command;
   - its exit code, which must be `0`;
   - the duration;
   - the last 20 lines of output.

   A red run is fixed, never re-run until it passes (r15 §3).
3. **The operator approves that exact head and merges it,** one PR at a time. After a merge, the next PR goes back to condition 1.
4. **`main` after each merge.** The stream runs `make verify` on the new `main` head and reports it on its thread.
   - **A red `main` means the next merge is its fix,** and nothing else merges (r12 §3).
5. **The gate runs natively, never in a VM.** It runs on the machine where the stream works. matormini starts no VM for it (R-41c).

**What the bridge does not change:**

- **Deploys stay frozen.** R-31 deploys only a `main` that passed its own CI run, and there is none until the MacBook's CI runs. Nothing is deployed by hand.
- **Only the operator merges** (R-36f).
- **Nothing is automated.**
- Every other rule of R-36 stands.

## R-41b: CI and every VM move to the MacBook, under Pomar

**The direction of r16 §2 stands, and its pace increases.** eng-uk-0006 runs all CI, using all of its cores through Pomar's CI job class.

- **ZEO-RT's first priority** after its restart SOW is SOW-63's path, in order:
  1. **CI-1.** Its conditions now hold (460 free, and D-8 done), apart from POMAR's review, which POMAR gives today.
  2. The controller's service account, and its keys downloaded on the MacBook itself (r17 §4).
  3. The controller submitting Pomar jobs.
  4. The first check posted.
- **POMAR sizes the CI job class** to the MacBook's cores and memory (r33). It says what Pomar's own work keeps in reserve, and sends the job class's submit and result interface to ZEO-RT on #728 today.
- **r16 §2 condition 2 is replaced,** since there is no Woodpecker to agree with. Pomar's first 10 runs in each repository are each compared with the stream's native `make verify` on the same head. Any disagreement is explained before the bridge ends in that repository.
- **DuckTyper's CI** runs on the MacBook as a Pomar job too, with its derived image (r16 §4), under DuckTyper's rules (R-9).

## R-41c: matormini is for development only

- **No VM runs on matormini for CI.** Woodpecker, its agents and `colima-zeoci` are not restarted.
- **ZEO-RT proposes retiring them,** each an operator act with a readback, archived and never deleted (r16 §2 condition 4):
  - the six CI launch jobs in `~/Library/LaunchAgents`, which would otherwise reload and fail at the next restart;
  - the Woodpecker hook and the Funnel;
  - the two unencrypted images, once ZEO-RT confirms that nothing needs them.
- **The runtime (`zeo-runtime`), the gateway, the seats and development work stay on matormini.** Self-deploy stays frozen until CI returns (R-41a).
