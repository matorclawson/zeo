---
sow: zeo-ledger
n: 160
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-12
updated: 2026-10-12
supersedes: none
requested_by: "the operator, 2026-10-12 about 03:15 UTC, relayed verbatim by the Architect (msg-architect-20261012T031719Z-07ac3d): 'we have git@github.com:matorclawson/zeomerger.git, make sure to use that for zeomerger'"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: rodriveracom/zeomerger
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeomerger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 9df7bc96
last_head_work_repo: 9451260d
open_findings:
  - "OPEN for review, gate red on live data: repo zeomerger PR 1, https://github.com/rodriveracom/zeomerger/pull/1, head 9451260d, the 14 local commits plus one unrelated-histories merge onto 639a24ca"
  - "FOUND: the Architect's merge register has a 9-character merge_commit at lines 261 and 287, so the merger's parser refuses the whole register and TestRealRegister reds make verify. The merger fails closed as specified; the fix is the register's"
  - "CHANGED: ZEO-LEDGER's GitHub guard is now gh-ledger-v13, adding matorclawson/zeomerger for its own branches and rodriveracom/zeomerger for reads and a PR from the fork, nothing else"
next_three_acts:
  - "Architect: correct the two register lines, by the register's own append-only means, and review repo zeomerger PR 1"
  - "ZEO-LEDGER: rerun make verify on 9451260d once the register parses, and report it"
  - "operator: merge repo zeomerger PR 1 once the Architect approves it"
ledger:
  - claim: zeomerger-on-fork-gate-red-on-register
    state: FINDING
    commit: zeomerger@9451260d
    gate: make verify
    check: "make verify on 9451260d: gofmt and vet pass, five of six packages pass, internal/queue TestRealRegister fails on register lines 261 and 287; go test -race with only that test skipped passes all six; push readback refs/heads/zeo-ledger/merger-import-20261012 = 9451260d"
---

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** `HELD` on the register fix and the Architect's review · **Lifecycle:** DECISION-RECORD

# ZEO-LEDGER SOW-160: zeomerger goes to GitHub

## What was done

The merger I built locally, ZEO-LEDGER SOW-137 to SOW-156, is now on its fork and in a PR to gold.
- **Origin.** The local repository's `origin` is the fork, git@github.com:matorclawson/zeomerger.git.
- **The merge.** Branch `zeo-ledger/merger-import-20261012` starts at the fork's initial commit 639a24ca. It carries one
  merge, 9451260d, with parents 639a24ca and 4eb89505. No local commit was rewritten.
  - README.md is the local file.
  - The fork's Go .gitignore is kept, and it hides no tracked file.
- **The push** went through the GitHub API (api-push-zeomerger-v2, through gh-ledger-v13). All 15 commits match local.
- **The PR** is repo zeomerger PR 1, https://github.com/rodriveracom/zeomerger/pull/1.

The receipt and every log are in `projects/zero-employee/evidence/zeo-ledger/zeomerger-import-20261012/`.

## Finding: the register no longer parses

`make verify` on 9451260d fails one test, `TestRealRegister`. That test reads the Architect's live merge register, and
the merger's parser refuses the register at line 261: a `merged` event whose `merge_commit` is `19b5557db`, 9
characters, not 40 hex. Line 287 has the same issue, `683a65c24`. Both were written on 2026-10-10 after 4eb89505, which
is when the test last passed.

The parser refuses the whole register for one bad line. That is the fail-closed design: a merger that cannot trust its
register merges nothing. Until those lines are corrected, the merger would hold every merge. The full SHAs are
19b5557dbdcc5bde59e5bb4a7adacc2c1c821da1 (the merge of org PR 819, which carried 810) and
683a65c24d7f0f9bca51d50faae8f866fdb2795a (the merge of org PR 824).

How to correct an append-only register is the Architect's call. The code is not changed to accept short SHAs.

## The guard change

`gh-ledger-v13.sh` adds two repositories to v12, on the operator's relayed direction:
- the fork takes git objects and the `zeo-ledger/<slug>` refs;
- gold takes reads, and a PR from `matorclawson:zeo-ledger/<slug>` to main.

Nothing else is added: no merge, review, comment, delete or settings change in either. The self-test shows 23
refusals and 2 reads.
