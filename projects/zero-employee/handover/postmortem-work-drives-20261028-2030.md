**Created:** 2026-10-28 · **Last-updated:** 2026-10-28 · **Status:** `DRAFT` rev 3, 20:30Z (section 5 and actions in; receipts register and full census follow in rev 4) · supersedes postmortem-work-drives-20261028-1815.md · **Author:** the Architect · **Contributors:** zeo-rt (inventory, runtime hygiene), each owner named in section 4

# Postmortem: the work drives (ZeoWork, ZeoWork02) hold 35 million and 20 million files, and the move off ZeoWork stalled

## 0. The operator's request, 17:26Z (verbatim)

> operator here, we also need a postmortem for [the drive-move status], we need to understand why we have 35M files and 20M files on each of those drives, and these are work drives, in theory, we should be able to wipe them out with confidence

**The standard this postmortem measures against:** a work drive can be wiped at any moment with confidence. Everything that matters is in git (pushed), the org records, the media vault or a service's own store, and everything else on the drive is rebuildable or disposable.

## 1. Facts measured by the Architect at 17:20Z (df on the Mac mini)

| Volume | Size | Used | Files (inodes in use) |
|---|---|---|---|
| ZeoWork (disk7s1, USB SSD, the slow drive) | 1.8 TiB | 1.4 TiB | 35 million |
| ZeoWork02, old volume (disk5s1, case-insensitive) | 3.6 TiB container | 895 GiB | 20 million |
| ZeoWorkCS, the new volume for the move (disk5s2) | shares the container | 35 GiB | 528 thousand |
| AIPEMedia1 (repositories only) | 932 GiB | 490 GiB | 5.1 million |

## 2. Timeline (from the Architect's records and memory; owners add theirs)

- **10 Oct:** ZeoWork filled to 100% (1.4 TB of September VM images in /archive); mail and the merge queue stopped. Operator: "what lives in zeowork is transitory work, not definitive implementations". Deleted on his order.
- **12 Oct:** AIPEMedia1 filled to 100%. Operator: hygiene "must be baked in our runtime ... force the seats to clean their work regularly and always make sure that everything is committed and safe". zeo-rt asked for a disk watch and leases with expiry and automatic cleanup. **Status of that delivery: to be reported by zeo-rt (section 5).**
- **13 Oct:** the boot disk filled (leaked release-test temp dirs, my own clones). Rule: heavy runs on ZeoWork. Same day the operator asked for mail in a database, not files (see the mail postmortem).
- **18 Oct:** operator: "zeo-evidence is not versioned nor backuped ... high risk that zeowork one day fails and all is lost". Rule: every record filed in the org repo.
- **23 Oct:** ZeoWork at 97%; operator: heavy work and then all development move to ENG-UK by capacity.
- **27 Oct 00:29Z:** operator decides to rebuild ZeoWork02 as a case-sensitive volume and move work off ZeoWork (DECISION-operator-zeowork02-rebuild-2026-10-27.md); zeo-rt to send the staged plan by 08:00Z.
- **28 Oct 00:03Z:** ZeoWork dropped off USB; on replug 183 mail waiters rescanned about 127,000 message files; mail down about two hours.
- **28 Oct about 03:10Z:** operator: ZeoWork is legacy.
- **28 Oct 17:20Z:** move still at step 1 (new volume created, 35 GiB on it).

## 3. Why there are 35 and 20 million files (to be measured; hypotheses to falsify)

Hypotheses only, each to be confirmed or refuted by the inventory in section 4: dependency trees (node_modules, Python venvs, Go module and build caches) duplicated per seat and per worktree; gate, integrate and candidate run directories never cleaned; review and verification clones; the file-per-message mail store and its history copies (zeo-messenger.old-copy-*); evidence and raw captures; VM and container images; render outputs and frame sequences.

## 4a. The operator's ruling at 17:36Z, and what it changed

> "my page" is no justification or argument, we are talking of a few KB that are comitted and stored, plus, we said that all this is moving to app.zeo.ac ... So far, you've made no valid argument for why we have 50M files across 2 drives and why they need to be preserved, as in addition, we have aipemedia1 where we have all the code

The Architect conceded: no case to keep the files was made. **Default is now WIPE.** A claim window went to all 50 seats at 17:38Z (only-copy data pushed, filed or moved, and anything run from the drives moved, by 20:00Z). Then, at about 17:45Z, the operator: every service leaves the Mac mini for the two Hetzner servers; the Mac mini becomes development only; ENG-UK staging and CI; commit anything relevant (DIRECTION-operator-services-to-hetzner-mini-dev-only-2026-10-28.md).

## 4b. Partial inventory at 18:14Z (zeo-rt, one gentle pass still running; NOT totals)

| Volume | Walked so far | Regular files so far | Apparent bytes so far |
|---|---|---|---|
| ZeoWork | 893,368 entries (of about 35 million) | 721,662 | 325 GB |
| old ZeoWork02 | 244,335 entries (of about 20 million) | 169,064 | 297 GB |
| ZeoWorkCS | 185,014 entries | 152,448 | 24 GB |

Largest so far, by files: the old Mac mail store copies on ZeoWork (460,707 files), tmp (39,322), evidence (31,481). By bytes: old VM images (205 GiB, sparse), the CI runtime (21 GiB), evidence (13 GiB); on old ZeoWork02, rodbot (249 GiB) and zeobuild (28 GiB). The full count of 55 million files and the 3.7 million tree are not yet reached; the pass continues and its result goes into rev 3.

**What still RUNS from the old drives (the real wipe blocker, measured):**
- The seat launcher wrapper /Volumes/ZeoWork/bin/zclaude, used by about 40 seat panes, exports TMPDIR and CLAUDE_CODE_TMPDIR to /Volumes/ZeoWork/tmp/claude-<seat>; 40 of 50 tmux sessions have old-drive paths in their configured commands.
- 23 of 31 Codex wakers in the installed registry have a working directory on the old drive; several Codex actors run with their workspace there (zeo-rt-seats, dreamhuggers-expenses, dt-media-vault confirmed).
- launchd: the DuckTyper CI server keeps its runtime (21 GiB) on ZeoWork; the old Mac mail service and its backup plist still reference it.
- The Architect's signer moved off at 17:55Z (v7 on ZeoWorkCS); the operator page's working copy moved at 17:28Z.

Seats reported by 18:15Z: zeoconnect-ops, zeocouncil, dreamhuggers-expenses, dt-media-vault, zeo-rt-seats have preserved their only-copy data; the binding of their running sessions is the blocker, owned by Runtime (plan 19:00Z: launcher config change, council review, reseat each seat at its pause; never by keystrokes or the operator typing).

## 4. Inventory, by owner (zeo-rt; final with rev 4)

For each volume: the top directories by file count and by bytes, each with its owner seat, its class, and whether it is safe to wipe today.
Classes: **A** rebuildable (dependencies, caches, build and gate output, clones of pushed branches); **B** disposable (old copies, temp, finished runs); **C** durable and ONLY here (unpushed commits, unfiled records, the only copy of anything). Every class C item is a defect: it gets an owner and a dated move to git, the org records, the media vault or a service store.

## 5. What was promised and not delivered (zeo-rt's section, 19:11Z, and the Architect's part)

zeo-rt's contribution: https://github.com/matorclawson/org-zeroemployeeorg/blob/180d3a89bed404d83e56bad61a8efdf6c02438a7/projects/zero-employee/migration/cleanup-receiving-20261025-2150/drive-postmortem-20261028/SECTION5-DELIVERY-GAPS-20261028.md

| Asked on 12 Oct | What happened |
|---|---|
| Disk watch with warnings (85% / 95%, refuse under 2 GiB) | Designed; never running (still "not live" on 26 Oct) |
| Leases with expiry on every run, clone and worktree | Not built; the merged cleaner's docs exclude leases |
| Hourly check that work is committed and pushed | Not built |
| Automatic cleanup of expired work, independent of the actor | Not built; only a manual cleaner was merged (zeoruntime PR 248, 13 Oct) |
| Quotas and full-disk refusal across all gates | Not built |

**The 27 Oct move:** the new volume was created; the owner-by-owner copy, acceptance and change of execution paths were never done. ZeoWorkCS sits in the same physical container as the old ZeoWork02 volume, so it is staging, not an independent copy.

**The Architect's part:** I recorded the decisions with owners and did not check the end state; I accepted "merged" and "volume created" as done; I kept my own records and the operator's page on ZeoWork against the 18 Oct rule; and at 17:38Z I told seats "reply only if you cannot", which treated silence as evidence (withdrawn at 18:42Z on the external council's plan).

**Tonight's own incident:** ZeoWork dropped again from 18:34Z to 18:37Z (operator replugged). The Architect's shell and other seats' sessions failed for those minutes because their TMPDIR lives on ZeoWork: the dependency this postmortem is about.

## 6. Actions (owners and dates)

| # | Action | Owner | Due |
|---|---|---|---|
| 1 | Placement-and-evacuation matrix, kept current | Architect | v2 tonight; daily |
| 2 | Preservation receipts from all 50 seats, verified by spot check | every seat; zeocontrolling verifies | register 20:30Z |
| 3 | Git audit of every tree on both old volumes (unpushed, uncommitted) | zeo-rt | running; old ZeoWork02 not yet reached at 20:02Z |
| 4 | Seat relocation: Runtime lifecycle adapter (pause, same-conversation resume in the new workspace, readback), council review, three-seat pilot, then rollout | zeo-rt | proposal 20:00Z, review 21:00Z, pilot after |
| 5 | Services off the Mac mini: council signer and zeomerger to Hetzner, CI to ENG-UK, each with an acceptance test | zeo-rt with owners | proposals 20:30Z |
| 6 | Recovery archives of only-copy data to the Storage Box sub-account zeo-recovery | zeo-rt | after the backup PR provisions the upload role |
| 7 | Prove independence: unmount the old volumes on purpose, test services, three seat resumptions, one dev and one CI cycle | zeo-rt, operator present | after 4 to 6 |
| 8 | Erase the old volumes, by name, not the container | operator's go | after 7 |
| 9 | The 12 Oct hygiene as running services (watch, leases, expiry, hourly pushed-check, independent cleanup) | zeo-rt | dated plan by 29 Oct 12:00Z |
| 10 | The hcloud token out of the shared rodbot account into a dedicated user | Architect, zeo-rt | 30 Oct |
