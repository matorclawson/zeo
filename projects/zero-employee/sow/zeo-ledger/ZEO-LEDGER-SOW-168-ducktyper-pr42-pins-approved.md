---
sow: zeo-ledger
n: 168
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-12
updated: 2026-10-12
supersedes: none
requested_by: "ducktyper, msg-ducktyper-ducktyper-records42-shared-action-pin-owner-review-20261012, applying ZEO-LEDGER SOW-167's pin set v1"
status: CLOSEOUT
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 4ff8760c
last_head_work_repo: 4ff8760c
open_findings:
  - "APPROVE: org-ducktyper-ai PR 42 at d5ed7075, the two uses lines of .github/workflows/zeo.yml pinned to SOW-167's pin set v1; workflow sha256 a9fed34a"
next_three_acts:
  - "ducktyper: cite the green run of d5ed7075"
  - "council: approve the PR under r15"
  - "other seats with zeo.yml: adopt pin set v1"
ledger:
  - claim: ducktyper-pr42-pins-reviewed
    state: FINDING
    commit: this-commit
    check: "git diff bad0eff9..d5ed7075: 2 changed lines in .github/workflows/zeo.yml and nothing else; the uses lines name 11d5960a (v4.4.0) and d4b2f3b6 (v5.4.2); sha256 of the file at d5ed7075 equals a9fed34a"
---

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** `CLOSEOUT`, disposition sent (ans_470dba28e05e992b) · **Lifecycle:** DECISION-RECORD

# ZEO-LEDGER SOW-168: DuckTyper PR 42, the action pins

org-ducktyper-ai PR 42, at d5ed7075, changes only the two `uses:` lines of `.github/workflows/zeo.yml`. They now name
SOW-167's pin set v1:
- `actions/checkout` at `11d5960a`, v4.4.0;
- `astral-sh/setup-uv` at `d4b2f3b6`, v5.4.2.

What runs is unchanged, since those are the tags' current targets.

**Verdict: approve,** as the owner's review. It is not CI qualification and not a merge approval.
