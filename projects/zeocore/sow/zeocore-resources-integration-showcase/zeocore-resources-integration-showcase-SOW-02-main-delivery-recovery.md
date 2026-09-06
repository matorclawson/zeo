---
sow: zeocore-resources-integration-showcase
n: 2
schema_rev: 17
project: zeocore
status: HELD
lifecycle: SELF-CORRECTION
created: '2026-09-06'
updated: '2026-09-06'
genre: sow
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-zcp2-zeocore-resources-showcase-20260906
work_repo: profrodai/sovereign-agent-resources
work_worktree: /private/tmp/sovereign-agent-resources-zcp2-notion-main-recovery-20260906
branch: principal/zcp2/zeocore-resources-showcase-20260906
last_host: matormini-01.local
last_head_sow_repo: e32012b1c51220c1dabaa4547b3a4f362d7f8494
last_head_work_repo: 39379b3690ffec0117cf40ce90eca1d872cfcab6
requested_by: operator directive 2026-09-06
supersedes: 1
issue_first: true
restaufwand: 2
abweichung: DISCOVERED-WORK
standdown_cause: GATE-CLOSED
standdown_ground: "Resources PRs #14 and #16 target main with fresh required checks green at 209f99f and 39379b3, but both correctly report REVIEW_REQUIRED after their review surfaces changed"
next_three_acts:
  - "independently review and merge Resources PR 16 at 39379b3"
  - "refresh PR 14 on the resulting main if needed, rerun hosted checks, and independently review and merge it"
  - "fetch fresh Resources main, run make check-all KEEP_GOING=1, and file the post-merge closeout"
---

# SOW-02: Recover both integration resources onto protected main

## Self-correction outcome

The prior handover correctly recorded that PRs #13 and #14 were stacked on the
catalog-migration branch and should be retargeted after PR #12 merged. It did not
anticipate the concrete failure that followed: PR #13 was approved and merged
*into that already-merged feature branch*. GitHub displayed `MERGED`, but current
Resources `main` contained neither the Notion nor Supabase resource. This revision
records the distinction between a merged pull request and delivery to the product
trunk, and the recovery surfaces created from fresh `origin/main`.

This is a `SELF-CORRECTION` because the earlier implementation topology permitted
the misleading terminal state even though its prose named the correct merge order.
The correction annotates the record; it does not rewrite SOW-01 or PR #13.

## Verified timeline

1. Catalog migration PR #12 merged to `main` at
   `0aa22c10df440ff0d9f156c2ff24904551a3a4f1` on 2026-09-06.
2. An intervening Sovereign Agent ZeoCreator resource reached `main` through PR
   #15. Its catalog row is part of the ground both recovery diffs must preserve.
3. Notion PR #13 merged at
   `726ae03f23513214037a9f39c9b3687e55ea2012`, but its base was still
   `principal/zcp2/zeocore-090-catalog-migration-20260906`. A fresh
   `git ls-tree -r --name-only origin/main` returned no Notion resource path.
4. Supabase PR #14 remained open against the same now-mutated migration branch
   and became conflict-dirty after PR #13 merged there.
5. Org evidence PR #537 did reach org `main`; its recorded pre-recovery state is
   retained as the audit trail that made this delta legible.

The byte-grounded finding is therefore: PR #13's merge was real, but its target
branch was not the delivery trunk. “MERGED” was an instrument; `origin/main` tree
membership was the ground.

## Recovery implementation

### Supabase PR #14

PR #14 now targets `main`. Its branch was rebased from fresh `origin/main`, and
the one expected index conflict was resolved by preserving the intervening
ZeoCreator row and adding the Supabase row separately. The implementation files
did not conflict.

- Current head: `209f99f5d419c5232d7df9de000cd3fcfee92a4b`
- Diff: exactly the Supabase resource's four files plus one catalog row
- Focused smoke: all bounded-operation, refusal, network, and canary assertions
  pass
- Full local gate: `make validate` and `make check-all KEEP_GOING=1` pass all
  eight projects
- Fresh hosted gate: `offline gate`, `install every project`, and `zeo` pass
- Review state: `REVIEW_REQUIRED`, correctly invalidated after base/head change

### Notion recovery PR #16

Because a merged PR cannot be retargeted, a new recovery branch was created from
fresh `origin/main` and the Notion implementation commit was replayed. The same
index-only conflict was resolved by preserving the ZeoCreator row. No Notion
implementation byte required redesign.

- URL: `https://github.com/profrodai/sovereign-agent-resources/pull/16`
- Current head: `39379b3690ffec0117cf40ce90eca1d872cfcab6`
- Diff: exactly the Notion resource's four files plus one catalog row
- Focused smoke: the governed request, citation, marker, strict-field, and
  zero-provider-call assertions pass
- Full local gate: `make validate` and `make check-all KEEP_GOING=1` pass all
  eight projects
- Fresh hosted gate: `offline gate`, `install every project`, and `zeo` pass
- Review state: `REVIEW_REQUIRED`

Both current heads are remotely preserved. Neither inherits the earlier approval:
`ruling/RULING-421-freeze-then-ask-a-rebase-that-changes-no-reviewed-byte-still-destroys-the-review.md`
applies because the base and commit topology changed, and
`ruling/RULING-362-two-account-review-profrod-ai-is-sparrings-real-github-identity.md`
keeps the independent account as the review authority when available. Fresh CI
was read only after each new head existed, following
`ruling/RULING-404-read-freshness-extension.md`.

## Operational lesson

For stacked PRs, “merge the base PR, then merge the children” is insufficient as
an instruction. Before a child merge, its `baseRefName` must be mechanically
asserted to equal the protected trunk. After merge, the product path must be
enumerated from freshly fetched `origin/main`. CI on a feature-branch merge proves
that feature branch; it does not prove trunk delivery.

This should become a lightweight delivery receipt check rather than another prose
warning: `state == MERGED`, `baseRefName == main`, merge commit reachable from
fresh `origin/main`, and expected paths present in the `origin/main` tree.

## Resume pointer

Review Notion PR #16 first at exactly `39379b3`. If it merges, fetch the new
Resources `main` and re-evaluate Supabase PR #14 against it. Any rebase or conflict
resolution creates a new head and requires fresh hosted checks plus a fresh
independent review. After both expected paths are present in `origin/main`, run the
whole catalog gate from a clean checkout and file SOW-03 as the closeout.

All decisions and ruling-requests this session are filed in the SOW chain: yes.
The recovery is fully implemented; protected independent review remains the only
open disposition.
