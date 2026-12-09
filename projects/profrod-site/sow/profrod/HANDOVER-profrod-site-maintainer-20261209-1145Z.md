# Prof Rod site maintainer handover, 9 Dec 11:45 UTC

SOW revision 162 is `16f4bfaf` on `matorclawson/org-zeroemployeeorg`, branch `profrod-site-maintainer/handover-20261206` (org PR 2564), file `projects/profrod-site/sow/profrod/PROFROD-SITE-MAINTAINER-RELEASE-QUEUE-20261206.md`. This note is newer. Mail: `~/.local/bin/oai --seat profrod-site-maintainer inbox` (the `zmsg` hook says "unavailable"; `oai` works). Queue notes, newest last: `/Volumes/ZeoWorkCS/zeo/tmp/profrod-site-maintainer-editor-queue.md`.

**Rules:** no gates, builds, tests or rendering on the Mac mini; gates run on ENG-UK under `dt host-lock`, one waiter per seat. Git with `-c core.hooksPath=/dev/null`. Every production act is the operator's line; never activate, never ask for root. Never `rm -rf` (the permission layer denies it, also on ENG-UK): use new directory names. `/Users/Shared/zeo` on ENG-UK is root-owned since 04:52Z: set `ZEO_ROOT="$job"` in job scripts. Every PR body starts with a `sow:` line or the council refuses it. Keep the untracked `fixtures/explorables/sample-verify-reference-v1.json` in the AIPEMedia1 worktree.

## State
- **Main `c8986b33`** (tree `117cc77d`) is the release candidate: PR 484 (note layout) and PR 487 (11 Dec article + layout-measure fix) merged. Release qualification PASSED on ENG-UK (job `profrod-site-maintainer-release-c8986b33-r1`, package sha256 `e421cc9f7cf9b1731608f937403f1609d66738e0408cbc02ff2a886fee670a87`, 10853 files, output `/Users/Shared/zeo/jobs/…/release/out/`). **Main stays frozen until the operator activates.**
- Live site still serves `382597ef`; Dec 9 note, Dec 10 note and the article return 404 until activation. Baseline: `/Volumes/ZeoWorkCS/zeo/jobs/profrod-site-maintainer-pr484-draw-0a85d95c/public-readback/before-activation-c8986b33.tsv`.
- Architect asked Runtime (`zeoruntime`) for the operator packet and will put the line on the operator's list (target 20:00Z, live before 10 Dec 00:00Z; latest before 11 Dec 00:00Z).

## 1. When the operator confirms activation
Run `bash /Volumes/ZeoWorkCS/zeo/jobs/profrod-site-maintainer-pr484-draw-0a85d95c/public-readback/check-c8986b33.sh after-activation-c8986b33`. Expect release `c8986b33`, Dec 9 note 200, 11 Dec article 200 only from 00:00 London on 11 Dec (404 before), Dec 10 note 404 until 00:00 London 10 Dec. Send the Architect release id, health, one page check.

## 2. After activation (main unfrozen)
- **Post-release batch**: branch `profrod-site-maintainer/post-release-batch-20261210` (head `5b403606`, tree `2a992deb`) = PR 486 (five note corrections) + main + PR 482 (`100c8a55`, ZEO_ROOT check tests the scratch folders, not the root). Open its PR (`sow:` first line), gate on ENG-UK by the approach of `/Volumes/ZeoWorkCS/zeo/jobs/profrod-site-maintainer-article-a79129f4-r4` (inputs under `input/`, `ZEO_ROOT=$job`), FINALs from `org-reviewer-cc` and `org-reviewer-cx`, merge ask to the Architect by **11 Dec 12:00Z**; then close PR 486 and 482 with a pointer.
- **Layout follow-up for the Dec 9 and Dec 10 notes**: editor head `abed036e` (bundle `/Volumes/ZeoWorkCS/zeo/tmp/profrod-site-editor/sow-bundles/notes-layout-followup-abed036e.bundle`, sha256 `fad34a67…`). Rebase on main, gate, reviews.
- **Layout PR 2 and 3** (editor): live before 12 Dec; first gates after activation. PR 4 Thu 17 Dec, PR 5 Tue 22 Dec.
- **PR 483** (note template): gate and captures, merge ask by 14 Dec 20:00Z. PR 478 is closed (branch `profrod-site-maintainer/adaboost-note-template-20261206` kept).
- CX/CC low findings parked: `londonDatePlus` uses elapsed days not London calendar days (fix with a DST-boundary test in a later PR).

## Open requests
- ENG-UK disk: the operator was asked (item 116) to delete my finished job folders, 67.5 GiB (`profrod-site-maintainer-*` under `/Users/Shared/zeo/jobs` except `…release-c8986b33-r1`). Receipts are saved under `/Volumes/ZeoWorkCS/zeo-evidence/profrod-site-maintainer/eng-uk-finished-20261209/`. Wait for his word.
- Two `profrod-brand` claims are held by the Architect (item 107).
- Cadence proposal is in r154 (operator item 100).

## Who waits on you
Architect: activation readback (after the operator), merge ask for the post-release batch by 11 Dec 12:00Z. Editor: nothing. CC/CX: nothing until the next PR.
