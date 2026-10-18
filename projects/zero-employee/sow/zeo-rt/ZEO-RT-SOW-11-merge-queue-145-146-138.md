---
sow: zeo-rt
rev: k
n: 11
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-23
updated: 2026-09-23
supersedes: j
requested_by: "operator 2026-09-23 item 2: merge the queue (#145, then #146); #138 stays as it is, record its head, checks and what merging would take"
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: 63091a18
last_head_work_repo: f8606b9d
issue_first: true
next_three_acts:
  - "item 3: signing identity FINDING (waiting on the operator's runs of create-signing-identity-v2.sh and prove-stable-grant-v2.sh)"
  - "item 4: re-pin 2 from main f8606b9d"
  - "item 5: CI reliability ledger FINDING"
ledger:
  - claim: pr145-merged-green-and-approved-on-exact-head
    state: SHIPPED
    commit: zero-employee@95f42c30
    check: "ZEO-RT marked #145 ready 17:43:42Z; ci/zeo/runtime success on d163b873 by App 4796237 at 17:45:44Z; APPROVED review commit_id d163b873 (16:41:55Z); gh pr merge --match-head-commit d163b873 -> MERGED 17:45:48Z, merge commit 95f42c30"
  - claim: pr146-merged-green-and-approved-on-exact-head
    state: SHIPPED
    commit: zero-employee@f8606b9d
    check: "head moved 2cdac3b4 -> 43ace107 (operator merged main into it after #145); ci/zeo/runtime success on 43ace107 at 18:08:39Z (pipeline 120); APPROVED review commit_id 43ace107 (17:51:29Z); gh pr merge --match-head-commit 43ace107 -> MERGED 18:08:43Z, merge commit f8606b9d"
  - claim: pr138-recorded-not-merged
    state: FINDING
    commit: zero-employee@412d1df9
    check: "draft, head 412d1df9, APPROVED on 412d1df9 (11:27:55Z); zero check runs on 412d1df9; 12 behind / 281 ahead of main f8606b9d; git merge-tree with main clean; 412 files, +47282/-349"
---

# ZEO-RT-SOW-11: merge queue: #145 and #146 merged, #138 recorded

## #145, `zeo ci supervise` (R-31a.3): merged

- ZEO-RT marked it ready at 17:43:42Z. The re-pinned org controller dispatched it (pipeline 116)
  and posted `ci/zeo/runtime` success on the exact head `d163b873` at 17:45:44Z.
- The operator's approval is on `d163b873`.
- Merged at 17:45:48Z with `--match-head-commit d163b873`. Merge commit: `95f42c30`.

## #146, self-deploy (R-31b): merged

- **Head `2cdac3b4`:** ZEO-RT's conflict-resolving merge, qualified on zeoci with receipt
  `0b7c272c…`. The controller passed it at 17:43:18Z (pipeline 117), but GitHub showed no approval
  on it.
- **Head `43ace107`:** the operator then merged main (with #145) into the branch, and approved at
  17:51:29Z.
- **Merged** on green `ci/zeo/runtime` (pipeline 120, 18:08:39Z) at 18:08:43Z, with
  `--match-head-commit 43ace107`. Merge commit: `f8606b9d`.

Main is now `f8606b9d`. It carries PRs 144 (retention), 145 (supervise) and 146 (self-deploy),
and is the source for re-pin 2.

## #138: stays as it is (recorded, not merged)

| | |
|---|---|
| head | `412d1df9c667f7f30ad9279b5b12af992fe7908b` (`principal/ci-review-reliability-20260921`) |
| state | draft, open, APPROVED on `412d1df9` (11:27:55Z) |
| checks | none on `412d1df9`: drafts are not admitted, so the controller never dispatched it. It was gate-qualified on zeoci at SOW-03 (receipt `690ab8f5…`). |
| against main `f8606b9d` | 12 commits behind, 281 ahead; `git merge-tree` is clean; 412 files, +47,282 / −349 |

**What merging it would take:**
1. The operator marks it ready.
2. Main is merged into it, which moves the head.
3. The new head is qualified on zeoci and published through `zeo publish`.
4. The re-pinned controller posts `ci/zeo/runtime` green on that head.
5. The operator approves the new head, because approval binds to it.
6. It is merged with `--match-head-commit`.

At 47k lines, the review is the operator's real cost. The zeoci gate (about 8 minutes) and one
controller pipeline are the runtime's.

## Evidence

`projects/zero-employee/evidence/zeo-rt/ZEO-RT-SOW-11/`: PR JSON and reviews for 145, 146 and
138; the check runs on each head; #138's merge state against main.
