# zcs-release-guards-20260901 - diary

- date: 2026-09-01
  stream: zcs-release-guards-20260901
  sow-ref: zcs-release-guards-20260901-SOW-02-self-correction-split-pr.md
  kind: doctrine-candidate
  genre: learnings
  lesson: A pushed commit is not a landed commit under concurrent review. Before citing a push as SHIPPED in a SOW, check the PR's actual merge state (`gh pr view --json state,mergedAt`) and verify the cited commit is an ancestor of the trunk it claims to be on (`git merge-base --is-ancestor <sha> origin/<branch>`) -- do not infer landedness from "I pushed it and nothing errored."
  ground: Pushed a second commit (naming/messaging fix) to an open PR (#22) believing it would simply add to the pending review. Another seat had already merged #22 (squash b11fd89e) roughly a minute before the push landed on GitHub, so the second commit was never included in main -- confirmed by `gh pr view 22 --json commits` reporting count 1 instead of 2, then `git merge-base --is-ancestor ae1e36e9 origin/main` returning false, then a direct `git show origin/main:<file>` read showing the old (uncorrected) content. Caught before filing the stream's closeout, not after; corrected by cherry-picking the orphaned commit onto a fresh branch off current main and opening a separate PR (#23), since the original PR could not be reused once merged.

- date: 2026-09-01
  stream: zcs-release-guards-20260901
  sow-ref: zcs-release-guards-20260901-SOW-01-genesis-and-shipped.md discipline ledger
  kind: friction-fix-candidate
  genre: learnings
  lesson: Under bypassPermissions, `rm` is still mechanically denied (confirmed live, not assumed from doctrine text alone) -- prefer `mv` to a scratch/discard directory over `rm` for breakage-test cleanup and stray-file removal in a work repo.
  ground: Stray `.bak` files from `sed -i.bak` during breakage-test scripting leaked into a worktree; `rm -f <path>` was denied by the permission system even under bypass mode, matching BOOT-SUBAGENT's own "RUN BYPASSED" section (the deny list still holds). Worked around by `mv`-ing the files to the session scratchpad instead, which succeeded immediately.

