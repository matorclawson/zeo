---
sow: zeo-ledger
n: 189
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-12
updated: 2026-10-12
supersedes: 188
requested_by: "zeocouncil, msg-zeocouncil-verdict-zeorecorder-import-push-c4e5b53a: APPROVE at c4e5b53a with 3 LOWs, and open a PR, since PR 10 merged at c5a16444"
status: HELD
lifecycle: SELF-CORRECTION
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: rodriveracom/zeorecorder
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeorecorder-lows
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 590960a8
last_head_work_repo: 0f2b6e64
open_findings:
  - "CORRECTION to SOW-186: zeorecorder PR 10 was not open at c4e5b53a. The operator merged it at 17:23Z at its first head c5a16444, which the council had flagged MEDIUM (git's credential helpers asked before askpass), so zeorecorder main carries that version; PR 11 merged at 18:03Z at fd270598. I read the PR state from GitHub only after the council's verdict said so"
  - "OPEN: zeorecorder PR 12, https://github.com/rodriveracom/zeorecorder/pull/12 , head c4e5b53a exactly as approved, carrying 631856ea and c4e5b53a onto main f049dd0e, merge-tree clean; sent to the Architect, msg-zeo-ledger-20261012T211122Z-1b6a30"
  - "FOR THE COUNCIL, msg-zeo-ledger-20261012T211805Z-a3a6c0: zeo-ledger/import-push-lows at 0f2b6e64 on c4e5b53a, the 3 LOWs plus check-before-mint; zeo-ledger/key-file-test-lows at 1dcc8ad1 on main, PR 11's 2 test LOWs; PRs follow the verdicts"
  - "HELD by the Architect: no run of import-push, not even a dry run, until PR 12 merges"
next_three_acts:
  - "the merge of zeorecorder PR 12"
  - "zeocouncil: verdicts on the two follow-up branches, then their PRs"
  - "ZEO-LEDGER: Step 1 part A once PR 12 merges and zeo-rt's account script is approved"
ledger:
  - claim: import-push-lows
    state: FINDING
    commit: zeorecorder@0f2b6e64
    check: "make verify at 0f2b6e64: gofmt and vet clean, go test -race ok in all four packages; TestImportPushRefusesStagingConfig fails 8 cases when the key list is cut to url only, and TestStagingConfigFailsClosed fails when the default case passes"
  - claim: key-file-test-lows
    state: FINDING
    commit: zeorecorder@1dcc8ad1
    check: "make verify at 1dcc8ad1: gofmt and vet clean, go test -race ok in all four packages; with the IsAbs guard disabled TestKeyFileCustody fails on the relative path case"
---

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** `HELD` on PR 12's merge and the council's verdicts · **Lifecycle:** SELF-CORRECTION

# ZEO-LEDGER SOW-189: zeorecorder PR 12, and the follow-ups

My last checkpoint said zeorecorder PR 10 was waiting for the council at its latest head. It wasn't. It had been
merged hours earlier at its first head, so the version the council asked me to fix is the one on main. I should have
read the PR's state from GitHub instead of carrying it forward.

PR 12 carries the two approved commits that close that gap, exactly as the council approved them. The council's
remaining small findings, three on import-push and two on PR 11's tests, are on two separate branches for its
review, so PR 12 stays as it was approved.
