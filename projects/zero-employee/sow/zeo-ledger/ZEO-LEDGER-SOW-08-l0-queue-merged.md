---
sow: zeo-ledger
n: 8
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-24
updated: 2026-09-24
requested_by: "ZEO-LEDGER-SOW-01-charter-rev2-2026-09-23.md (sha256 6da9ea8c29d35644b06ce41b33f4ce8cf4c312aac366812d04f0cb1bdf483318) section 3; operator marks on org#734 comment 5804412369; ZEO-RT's word that re-pin 2 is live (2026-09-24 03:50:37Z)"
status: HELD
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: b4ca772b
last_head_work_repo: b4ca772b
open_findings:
  - "D13: claude-md/CLAUDE.md header reads Rev 17 over a Rev 18 body; elders own it"
  - "GitHub does not dismiss an approval when update-branch brings main in; the reviews API re-points the old approval at the new head (section 3)"
next_three_acts:
  - "operator and elders: REQ-03 item 1 (permission to push the integration commits) and item 3 (the integration branch is 16 commits behind main)"
  - "then: the first integration PR, built from main eb64fd66 under the day's new branch name if item 3 is A"
  - "operator: the D12 bundle, then the D5 dry run"
ledger:
  - claim: l0-queue-merged
    state: SHIPPED
    commit: b4ca772b
    check: "evidence ZEO-LEDGER-SOW-08/merges-readback.txt, read from the GitHub API: #733 merged 03:52:22Z by matorclawson as 1c18fef5; #726 04:05:12Z by rodriveracom as 7bb91813; #727 04:17:21Z by rodriveracom as df022631; #731 04:25:19Z by rodriveracom as eb64fd66; each with ci/zeo/org success from app 4796237 on its final head; open PRs 0"
    gate: "charter rev 2 section 3.4: approval on the exact head and ci/zeo/org green, read from the API at merge time (for #733, the merge ZEO-LEDGER made)"
  - claim: push-records-zeo-ledger-5
    state: SHIPPED
    commit: cf020b33
    check: "evidence api-push-v5-run1.log: fefe2d39 and cf020b33 recreated through the git-data API with every SHA equal; records/zeo-ledger fast-forwarded d5ad4ca6 to cf020b33; api-push-records-v5.sh is v3 plus mode 100755, ref still hard-coded"
    gate: "charter rev 2 section 4"
---

**Created:** 2026-09-24 · **Last-updated:** 2026-09-24 · **Status:** `HELD` on REQ-03 · **Lifecycle:** CLOSEOUT-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-08: L-0 done — the org PR queue is merged

## 1. Summary

**Every PR the operator marked in SOW-02 has merged.** The org repo has **0 open PRs**, and `main` is `eb64fd66`. This closes the L-0 part of the definition of done.

## 2. The merges (`merges-readback.txt`)

| PR | Final head | `ci/zeo/org` on that head | Merged | By | Merge commit |
|---|---|---|---|---|---|
| #733 (ZEO-RT, the pipeline to the org venue) | `798cddb9` | success 03:50:28Z | 03:52:22Z | **ZEO-LEDGER** | `1c18fef5` |
| #726 (sovereign-agent ch05 evidence) | `03af198d` | success 03:58:06Z | 04:05:12Z | operator | `7bb91813` |
| #727 (sovereign-agent book evidence) | `5f7da8a1` | success 04:17:01Z | 04:17:21Z | operator | `df022631` |
| #731 (profrod comic Phase 0 recon) | `24270f19` | success 04:22:56Z and 04:25:17Z | 04:25:19Z | operator | `eb64fd66` |

- **#733.** Before merging, I read these from the API at 03:51:40Z:
  - the head, `798cddb9`;
  - the operator's approvals of that exact head (2026-09-23 20:39Z and 22:49Z);
  - `ci/zeo/org` success on it, from app 4796237, the context the ruleset requires;
  - the PR 0 behind `main`, merge state `clean`.

  The merge was a merge commit, pinned to `798cddb9`. ZEO-RT was told.
- **#726.** I brought `main` in with one `update-branch`, pinned to `69f1d7a9`. The new head was `03af198d`, whose `ci/zeo/org` passed at 03:58:06Z. The operator merged it.
- **#727 and #731.** The operator ran §3 himself: `update-branch`, then the check, then the merge. On #731 the only new commits are his two merges of `main` (`6ed2ed0a`, `24270f19`), so its content is unchanged from the approved recon commit `5dfe7a45`.

## 3. Finding: approvals survive `update-branch`

The ruleset has `dismiss_stale_reviews_on_push: true`. Even so, after `update-branch` brought `main` into #726 and #731, GitHub **did not dismiss** the operator's earlier approvals. The reviews API re-pointed them at the new head (`commit_id 03af198d`; `commit_id 24270f19`), and the PR read `clean`.

So "approved on this head" as the API reports it can be an approval given before the head existed. The operator's "I'll re-approve each new head" is what actually closes this gap. I did not merge on a carried-over approval: I waited, and the operator merged #726 and #731 himself.

**Proposal for the procedure:** a merge requires an approval whose `submitted_at` is later than the head commit's time, not only one whose `commit_id` equals the head.

## 4. What this leaves (REQ-03, org#734)

1. **Item 1.** Permission to push `07329ca2` (`.gitignore`) and `844e12b6` (the board) to `zeo-ledger/integrate-20260924`.
2. **Item 3.** `zeo-ledger/integrate-20260924` is now **64 commits ahead of and 16 behind** `main`: it was built on `ae2f9108`, before these four merges.
   - **Recommend A:** leave it, and build the first real integration PR tomorrow as `zeo-ledger/integrate-20260925`, from `eb64fd66`. The two local commits are then rebuilt on the new tip. Their recipe carries over; their SHAs will differ.
3. **D12.** The bundle has not arrived.

## 5. Resume pointer

- **Records:** `records/zeo-ledger` on origin must contain this SOW's commit.
- **L-0 is closed.** From here, any new org PR is triaged in the next SOW.
- **L-A and L-C step 1** are accepted.
- **Waiting on REQ-03 and the bundle:** L-B's first PR, L-C step 2 (B2 and B3), and the D5 dry run.
