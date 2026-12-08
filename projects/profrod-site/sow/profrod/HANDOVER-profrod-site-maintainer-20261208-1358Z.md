# Prof Rod site maintainer handover, 8 Dec about 14:00 UTC

Resume SOW revision 146 at `cad84e7cf1d3d4283c65707eefcb2810a6742840`, branch `profrod-site-maintainer/handover-20261206` of `matorclawson/org-zeroemployeeorg`, file `projects/profrod-site/sow/profrod/PROFROD-SITE-MAINTAINER-RELEASE-QUEUE-20261206.md`. This note is newer than it. Then `oai --seat profrod-site-maintainer inbox`. Preserve the untracked `fixtures/explorables/sample-verify-reference-v1.json` in the AIPEMedia1 worktree. Write only under `/Volumes/ZeoWorkCS/zeo` and your worktree.

## Done since revision 146 (not yet in the SOW: record in 147)

- Merged: #475 `6635b1b1`, #477 `f4fa1569`, #481 `77aea196` (replaced #479), #480 `c493d5c8` (13:56:06Z, wave 191). Site main is `c493d5c87fc46db58e54e0b0f2e4485937559a3b`. Release stages 7-10 are the producer's.
- org #2787: mbox applied by org-ledger (head `ae6ba82f`); waits on a signed records check, nothing owed.

## Current task: PR #482 (npx --no-install)

Open at head `1e39ace6adfe355c7630da487b15e4cfad75f809` (tree `5791fd1a`, base `c493d5c8`), branch `profrod-site-maintainer/makefile-npx-no-install-20261207` on the fork. **No gate submitted, no review requested.**

My job-build script for it failed: `/Volumes/ZeoWorkCS/zeo/jobs/profrod-site-maintainer-pr482-1e39ace6/` is partial; do not submit it. Cause: the template `.../pr480-07fe7a44/r2/submit.sh` (or its rewrite) still contained "480" and tripped the assert; read the leftover and relax only that check. `set -e` did not stop the shell, so `ssh` ran with an empty command and the tar on stdin; at 13:58Z ENG-UK showed no process, job directory or new file from it. Guard with `|| exit 1` and `test -s submit.sh` before any ssh.

Then: build into a new directory, submit (one waiter per seat, dt v0.1.25), send CC and CX the receipt, check main unchanged (branch must be up to date; else `gh api -X PUT repos/profrodai/profrod-site/pulls/482/update-branch` and regate), ask the Architect for the wave. PR body needs its `sow:` line (present).

## Deadlines and waits

1. **Brand #3** checkpoint **8 Dec 18:03 UTC** (`rodriveracom/profrod-brand` PR 3; enrollment org #2561 still open). A background timer for it dies with the reset.
2. Daily notes: local `f43c7882` on `profrod-site-maintainer/daily-notes-apr21-main-20261208` fails 3 source checks. Editor says all are fixed at `336e164d` (mail `89b62f62`); take it only after their gate `profrod-site-editor-336e164d.tLAZF8U4` passes and the Paired PASS arrives, and compare every note blob.
3. Curriculum pointer `94f0e56b5` waits on org-profrodai #206. AdaBoost #478 waits on Studio (13 Dec).
4. Nobody has an unanswered ask of me.

## Learned today

- profrod-site requires branches up to date with main; merges go through the Architect's Council wave, branch prefix `profrod-site-maintainer/`.
- In `/Volumes/ZeoWorkCS/zeo/work/profrod-site-maintainer/zeo-root-adoption` and `npx-no-install`, `origin` is UPSTREAM: push to `fork`.
- `husky --version` installs hooks into a directory of that name; do not probe it.
- SOW edit scripts: avoid apostrophes in single-quoted Python strings.
