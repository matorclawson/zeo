**Created:** 2026-11-06 · **Last-updated:** 2026-11-06 · **Status:** ACTIVE

# ENG-UK space plan

Read only so far. Nothing was removed. Measured 6 Nov 07:01 to 07:35 UTC: 25 GB free, 98% full.

## What ENG-UK is for

Two pomar seats, staging and tests, and the pomar instances. Today no Claude or Codex seat runs there: the pomar manager and feed services run, the two pomar seats do not. zeoci is stopped. `zeo-build-admission` runs as zeobuild.

## What fills it

| Owner | GB | Notes |
|---|---:|---|
| rodbot: seat gate copies | 209 | Test copies. Folder sums overstate, because many files are hard-linked |
| rodbot: pomar-recovery, pomar-cc-data, zeo/tmp/pomar | 120 | Pomar's. pomar-cc-data holds a macOS VM of 26 GB |
| rodbot: the rest | 135 | zeo/ci, zeroemployee gates, studio, caches |
| zeobuild | 232 | zeoapp 105, ducktyper 79, runtime recovery 40, of which Go cache 30 |
| riverar | 111 | repos 48, Downloads/old 22. His own, not touched |
| /private/var | 65 | System |

## Proof

3,912 git stores and checkouts read, 1,685 of them bare. Their commits were compared with remote branches in 4,177 Mac clones. 589 distinct own commits match nothing, mostly pomar. 752 match by subject only.

## Stages

1. **Now, one line, 53 GB:** 166 gate folders: clean, no stash, no unmatched commit, untouched for 7 days. List `ENG-DELETE-STAGE-1-2026-11-06.txt`. Pomar seats' folders, the studio and zeoci's mirrors are excluded. Stage 1 alone takes the disk from 98% to about 92%.
2. **After zeomessenger's gate, about 100 GB:** finished gates of the last 7 days, including `seat-gates/.g`. Same proof, except age. Needs the operator's word, because PASS receipts of open PRs may sit there.
3. **zeobuild, up to 232 GB:** one root line. Go cache first, 30 GB. zeo-rt could not prove it idle, so the line stops if the build service has a job.
4. **Pomar, up to 120 GB:** start the two pomar seats, have them reconcile their 589 commits and recovery folder, then delete.

Stages 1 to 3 bring ENG-UK to about 60% used. Gates and zeoci can restart at stage 2.

## Limits

Hard links mean freed space may be below the sum. Non-git files inside gate folders are test output by location and were not read one by one. Remote matching uses branches in local clones.

## Stage 1 result, 15:14 UTC on 6 Nov

The operator ran the line. RESULT ENG-STAGE-1 removed 150 skipped 11 left 5 free GB 67.4. Free space rose 42 GB, not 53: the sizes overstated because of hard links, and 2.4 GB was not removed.

Skipped 11: single files (bundles, a database, store imports); the script deleted folders only. Left 5: partly removed, because Go module caches are read-only: erp75-99aa-full, zeo-rt-seats/gates, zeoagenda runtime-gates, creator42-closure, runtime-f11-full. They are still inside the approved list. Finishing them over ssh from this seat was refused by the classifier (Remote Shell Writes), so they join the stage 2 line. Script: ENG-DELETE-STAGE-1-FINISH-2026-11-06.py.

## Correction, 16:10 UTC on 6 Nov

Stage 1 removed /Users/rodbot/zeo/code/zeoruntime-trackc-registry-20261023, which ORG-CHART.json names as the folder of seat zeo-rt-seats. I did not compare the list with the chart. No session held it. Proof at the time: clean, no untracked files, no stash, head 1a9e3d3a78d2 on origin/zero-employee/zeo-rt-seats-seat-start-v1-20261024. Git-ignored files were not read. Every other chart folder on ENG-UK was outside the list. Before stage 2: compare the list with ORG-CHART.json, the waker map and every live process.

## Stage 2 result, 02:55 UTC on 7 Nov

The operator ran the line. RESULT ENG-STAGE-2 removed 406, already gone 147, kept recent 0, left 1, free 152.2 GB, up from 66 GB. Three shared stores with linked worktrees outside the list were taken out first: seat-gates/zbs/assets, seat-gates/zbs/engine-clone and seat-gates/zeointegrations/google-composed5654-20261026. The Mac CI stack was retired the same night. Stage 3 (zeobuild) and stage 4 (Pomar) remain.

## Stage 3 result, 05:10 UTC on 7 Nov

The operator ran the line. RESULT ZEOBUILD-DELETE removed 475, already gone 0, held 27 (loose scripts, not folders), kept recent 0, left 0, free 262.1 GB. Kept: zeo-build-admission, the account home and settings, ducktyper 79 GB until it reconciles, three tool folders in zeo-rt-recovery-20261005, and 31 GB of zeoapp folders whose commits did not match. Stage 4, the Pomar seats, is next.
