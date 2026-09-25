---
sow: zeo-rt
rev: ap
n: 42
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-25
updated: 2026-09-25
supersedes: ao
requested_by: "operator 2026-09-25: 'go and continue and don't stop'; R-36 amendment 3 for-the-steward items 5 (mirror every fork) and 7 (tag releases on the fork only), R-36h (the five conditions checked before a push to a public fork), R-36l"
status: PROGRESS
done_when: "the three runtime PRs are gated on zeoci, opened, merged by the operator and self-deployed"
restaufwand: "three zeoci gates (running); three PRs; the operator's merges"
lifecycle: DESIGN-MEMO
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-git-mirror-20260925
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: 7967da19
last_head_work_repo: bc68cbd4
issue_first: true
next_three_acts:
  - "ZEO-RT: finish the three zeoci gates, publish, open the PRs"
  - "operator: merge them (auto-merge)"
  - "ZEO-RT: first real use of each once a fork exists (runbook step 4)"
ledger:
  - claim: release-tag-on-fork
    state: PROGRESS
    commit: zero-employee@c57758b1
  - claim: git-mirror
    state: PROGRESS
    commit: zero-employee@d871b87b
  - claim: check-actions
    state: PROGRESS
    commit: zero-employee@ff0534da
---

# ZEO-RT-SOW-42: three runtime pieces that need no live finding

With rollout step 1 still ahead, ZEO-RT built the three pieces of the steward's list that don't depend on the Apps or on a live R-36j test. Each was checked against "nothing is built before its finding":

**1. `zeo release tag` tags the fork, never gold (R-36l).** No R-36j item covers tagging.
- `--fork REMOTE` is required and receives the tag. `--gold` (default `origin`) is only fetched.
- The commit must be on gold's `main` (a fork-only commit is never tagged) and on the fork's `main` (gold's merge brought back). It must carry that VERSION and CHANGELOG.
- A fork that is gold, in any URL spelling, is refused. The old `--remote`, which pushed to gold, is refused.
- Tested with real local repositories: the tag lands on the fork only. Five refusals are tested.

**2. `zeo mirror refresh|verify`: a git mirror that never loses a commit (R-36b fork mirrors; the history half of R-36k).** R-36j item 7 concerns the gold mirror's API reads, not git history, and those wait for the mirror App.
- A refresh stages the fetch. A ref the source force-moved keeps its old commit under `refs/zeo-preserved/<stamp>/`. A ref the source deleted stays and is reported. Then it runs fsck and appends one journal line.
- `verify` restores into a scratch directory and compares every ref.
- Tested locally (fast-forward, force-push, deletion, journal), then smoke-tested read-only against `rodriveracom/zeonewsroom`: the refresh and the restore both matched.

**3. `zeo check actions`: R-36a's five conditions as a command (R-36h).** Its finding is R-36j item 9 (SOW-40), which is filed.
- Tested on every condition.
- Run live against the 12 tuned PR branches, it finds only the canon `zeo.yml`, as SOW-40 predicted.
- The proposed canon v2.3 (SOW-41) passes, and v2.2 fails 7 times.
