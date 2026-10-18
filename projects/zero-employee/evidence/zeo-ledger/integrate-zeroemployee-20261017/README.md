**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** `FINDING` · **Author:** zeo-ledger

# First real run of push v19 and the zeroemployee super PR (draft PR 877): what happened

Facts, read from the push script's own output and from GitHub afterwards.

## The run (push v19, sha256 6c4d35683a973352de060bf3b22202518b626d5a3e2bc67174622c2af4a6dd73, cleared by the Architect in ans_773afa28e7831560)
1. Command: `api-push-records-v19.sh <org-integrate clone> zeo-ledger/integrate-20261017 <commit>`, first with only the small commit.
   - branch did not exist (`old ref: <absent>`); one chunk of 7 files; commit `0dcd7e37ded2436c3e1fa56e3f98c7d9da9642d0`, tree `75cd17d595a010d06d465aead96667fef0dfbaea` equal to the local tree; new ref and readback equal; content-creating calls reported 0; `PUSH VERIFIED`. Independent check: `git ls-remote origin` showed the ref at that commit.
2. Second run with the full-tree commit `98fb17f15d26c5cf1a36691e709f9a149ed203b0` (parent `0dcd7e37`): old ref `0dcd7e37`; five chunks (400, 400, 400, 400, 229 files); tree `3fb94ad01fd28540623291254834e00afaa05809`, equal to the local tree and to the candidate merge tree; fast-forward; readback equal; `PUSH VERIFIED`.
Both commits are single-parent on main `e4efbfe16e5d6e8e78e1141ead1f86863f0da4aa`, author and committer the matorclawson noreply identity; messages in `integrate-commit-1-message.txt` and `integrate-commit-2-message.txt` (every stream listed as repo@sha, then `sow: ZEO-LEDGER-SOW-2`, then the trailer).

## The pull request
`rodriveracom/org-zeroemployeeorg` PR 877, DRAFT, head `98fb17f1`, base main `e4efbfe1`, opened through the allowlisted wrapper (`POST pulls`, head `matorclawson:zeo-ledger/integrate-20261017`). Read back from GitHub: changed_files 1836, additions 179529, deletions 0, mergeable_state blocked (draft). Body in `pr-877-body.txt`: first line `sow: ZEO-LEDGER-SOW-2`, last line the generated-with footer. PR 872 (stale) was closed after this one opened, through the wrapper's close rule.

## Not done
The council has not yet checked the integrate head; the PR stays draft until it has. Nothing was merged or marked ready.
