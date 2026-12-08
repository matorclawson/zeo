# Prof Rod site maintainer handover, 8 Dec 17:41 UTC

SOW revision 147 is `7552a8f5` on `matorclawson/org-zeroemployeeorg`, branch `profrod-site-maintainer/handover-20261206`, file `projects/profrod-site/sow/profrod/PROFROD-SITE-MAINTAINER-RELEASE-QUEUE-20261206.md`. This note is newer. Mail: `oai --seat profrod-site-maintainer inbox`. Preserve the untracked `fixtures/explorables/sample-verify-reference-v1.json` in the AIPEMedia1 worktree.

**Rules:** never run gates, builds, tests or Chromium rendering on the Mac mini (operator rule). Write only under `/Volumes/ZeoWorkCS/zeo` and your worktree, never `/tmp`. One ENG-UK waiter per seat.

Site main: `c493d5c87fc46db58e54e0b0f2e4485937559a3b`.

## 1. PR 485, the December 9 hold (first, time bound)

Head `1d154157e6d9158699e397278b9e0b54ca00f8db`, tree `f072c326`. Moves the Dec 9 and 10 notes to Dec 28 and 29 with `approvedGaps`. Gate PASS on production-04 at 17:30:42Z, receipt `/Volumes/ZeoWorkCS/zeo/jobs/profrod-site-maintainer-pr485-1d154157-linux-r2/result/` (STEPS.tsv `65a9cf41`). Architect accepted it (mail `57e8c9ff`).

- **Owed:** CC and CX typed FINALs (asked 17:31Z, none yet), then the merge ask to the Architect at once.
- **Deadlines:** if PR 484 is not merged by **22:00Z**, 485 goes to the wave; deployed before **00:00 London (00:00Z)**, else the Dec 9 note publishes as plain prose (notes render per request).

## 2. ENG-UK job (drawing plus 485 browser checks), unstarted at 17:40Z, 26 ahead

`/Users/Shared/zeo/jobs/profrod-site-maintainer-pr484-draw-0a85d95c` (local `/Volumes/ZeoWorkCS/zeo/jobs/` same name; swapped inputs in `v5/`). Submitted 17:00:42Z, 480 min lock wait. It writes in `out/`:

- `pr485-browser.log` and `.exit`: four Chromium test files and figure:brand at `1d154157`. **The Architect wants this attached to the record**, whether or not 485 merged.
- `figures.patch` (on `0a85d95c`), `figures-pr2.patch`, `-pr3`, `-pr4`, each on the previous drawn commit plus the editor commits. Hashes are printed in `job.log`.

## 3. PR 484, notes layout batch 1

Branch `profrod-site-maintainer/notes-layout-pr1-20261208`, now `0a85d95c` (editor fix set, no redrawn images yet, so it would fail the figure gate). No gate queued. After 485 merges and the drawing lands, build ONE head: `0a85d95c` + `figures.patch` + current main + restore Dec 9/10 dates + remove `approvedGaps` and keep check code sane. Then gate on ENG-UK (stage 0 has 4 commands: template job `jobs/profrod-site-maintainer-pr484-ba7106a8-r1/`), CC/CX delta and FINALs, editor captures, wave. Mail the editor the new head: their unstarted capture job swaps to it. Without the Dec 11 migration, verify fails everywhere from **10 Dec 00:00 London**.

## 4. Later, in order

- Editor batches (bundles in `/Volumes/ZeoWorkCS/zeo/tmp/profrod-site-editor/sow-bundles/`): PR2 `91718317` (merge by 11 Dec 00:00 London), PR3 `7b8ae421` (13 Dec), PR4 `80cbb0de` (18 Dec), PR5 `2b9cb8b5` (23 Dec, needs its own drawing run). Open each from a maintainer branch after the previous merges.
- PR 483 `cca4e905` (note template): after 484, update, gate, FINALs. CC source approves.
- PR 482 `1e39ace6` (npx): after 483, update, regate. Last gate failed on a vitest worker timeout with all tests passing.
- CC note N8: note tables lose their card fill under the shadow rule.
- **Brand profrod-brand PR 3 checkpoint 18:03Z** (PR and org #2561 were open at 16:40Z).

## Who waits on you

Architect: 485 merge ask; the browser-check record. Editor: the new 484 head. CC/CX: nothing; they owe 485 FINALs. All background waiters and timers die with the reset: check the jobs and the clock yourself (restart a timer for 21:30Z).
