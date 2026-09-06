---
sow: org-super-pr-reconciliation-20260906
n: 1
schema_rev: 17
project: org
status: SUPERSEDED
lifecycle: RECON
created: '2026-09-06'
updated: '2026-09-06'
genre: sow
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: same-as-sow-repo
requested_by: operator directive 2026-09-06
branch: master/org-super-pr-7-20260906
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/master-org-super-pr-7-20260906
work_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/master-org-super-pr-7-20260906
---

# SOW-01: Preliminary seven-PR exact-head reconciliation census

## Outcome

This record preserves the first integration census and is superseded by SOW-02 because the live pull-request queue changed before publication. It is not a delivery receipt and grants no production authority.

The operator supplied seven exact heads: PR 537 at `5306b55d1a562c8b65834b5782b5c0d22851b8d9`, PR 540 at `e54a9950724b6b01ca6c2d236c46313780f66743`, PR 542 at `299789eb8e54bb276ca9006b0d3192a12b3fa3d4`, PR 543 at `8aec1889af14ab62bffe15c86f59df891d4eea2e`, PR 544 at `95b81ac3cb6c69d4450b0d6debdbba782f5f8b7c`, PR 545 at `ce9739a89981c0e10ebc019c6176c2a339ced201`, and PR 546 at `d11bec6474b8269880d3267e28bd8dcc1bb00dc6`.

The first live freeze found PR 546 already merged into fresh `origin/main` through merge commit `220f763deeecbe0e344f38d8abc0572729c50175`, and found new PR 547 at `7b012cf456ec49101428ad124949e99d77b02911`. Principal authorized using the live all-open freeze, so PR 547 was included and PR 546 remained included through trunk ancestry.

## Reconciliation facts

Every source was integrated as a merge parent, not cherry-picked. PR 542 and PR 547 independently carried the same SOW-01 path with identical blob `2a92232c9eb0a1db127e729d6e491a4fc2a00220`; Git added the shared bytes once and retained both source heads as ancestors. PR 537 alone failed `git diff --check` because its cold-start SOW ended with one extra blank line. The source head was merged unchanged, then commit `67f5e7b3` removed exactly that terminal blank line, preserving source-head reachability while making the integration diff clean.

At this cutoff, integrated `make verify` passed 88 tests plus the message-envelope, mirror, brief-number, corpus identity, doctrine identity, and changed-document gates. An earlier exact-PR-544 run had failed before tests because `pytest` was absent from that caller's Python environment. A later A/A run at the same exact SHA resolved Python to `/Users/rodbot/.pyenv/versions/3.14.3/bin/python3`, found pytest 9.1.1, and passed. No dependency was installed or changed by this session; both observations remain evidence of environment variance.

## Why this record is superseded

Before push, PR 545 advanced to `c7ba119945b83439ade174c676bd42626cbc532f`, and PRs 548 and 549 opened. Publication stopped. SOW-02 records the expanded live census and the new full-gate result. All HELD and FINDING semantics in the source corpus remain unchanged; corpus inclusion is not acceptance, production admission, or effect authorization.

All decisions and ruling requests from this preliminary phase are filed in the SOW chain: yes.
