# Direction: the broadcasting studio and quackverse belong to ducktyper-ai; zeocore belongs to zeo

**Created:** 2026-11-07 · **Last-updated:** 2026-11-07 · **Status:** ACTIVE

Operator, about 20:08Z 7 Nov: "the broadcasting studio, it stopped being part of zeo and is now ducktyper under dt-broadcastingstudio, i see that we have a directory in our org zeroemployeeorg that requires renaming and moving to ducktyper-ai. Quackverse also belong to ducktyper-ai and is archived and irrelevant, it was the seed for zeocore a long time ago, zeocore belong to zeo".

## What it means
- **quackverse:** moved by the Architect at 20:09Z from /Volumes/AIPEMedia1/code/zeroemployeeorg/quackverse to /Volumes/AIPEMedia1/code/ducktyper-ai/quackverse (nothing referred to it). It stays out of zeocontracts.
- **The broadcasting studio (seat zbs, tmux dt-broadcastingstudio-maintainer):**
  - Its working folder /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs (misspelled) moves to /Volumes/AIPEMedia1/code/ducktyper-ai/dt-broadcastingstudio/main.
  - The old clone already at that path (24 Sep, clean) is set aside first, as main-old-20260924.
  - The move uses zeo-rescue's folder-move route, because the seat is a live Claude session whose history is bound to its folder.
  - The folder holds git-ignored ITAM class files (CLASS-ITAM-*.md, .content/); they move with it.
  - zeo-rt changes the org chart after the move.
- **zeocore stays a zeo service.** Its canonical repo is zeroemployeeorg/zeocore.
- **zeocontracts covers zeo services only.** The studio and quackverse contracts are kept as references to DuckTyper, not as zeo services.

## Addendum, 20:41Z: correction on the studio move

zeo-rescue (20:34Z, via the operator) found that dt-broadcastingstudio/main is not an unused clone: its .git holds the object store and 12 worktree records, one of them the seat folder zeobroacastingstudio-zbs. My Do 308 order to set it aside would have broken git in the seat folder. Answer filed as Do 315: the seat folder becomes the repository (main/.git moved in, HEAD e05c64b, prunable records pruned, wt-screensaver repaired), the 24 Sep checkout set aside without .git, then the folder move. Memory: the 5 Nov folder is the seat's; it contains every file of the 29 Oct folder, and the 3 that differ only gained lines.

## Addendum, 21:12Z: SA_Media moved; ops seats to zeo-rescue

Operator 21:03Z: ducktyper-ops, profrod-ops, rasa-ops and SA_Media under zeroemployeeorg belong to ducktyper-ai, profrodai, rasahq and ducktyper-ai. SA_Media (70 entries, 207 MB, no open files, no live path references) moved by the Architect to /Volumes/AIPEMedia1/code/ducktyper-ai/SA_Media. The three ops folders are live seat folders (dt-animationstudio-ops, profrod-site-ops, rasa-community-ops); their moves go through zeo-rescue (Do 322).
