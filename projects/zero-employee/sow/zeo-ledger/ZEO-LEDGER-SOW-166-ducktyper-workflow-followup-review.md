---
sow: zeo-ledger
n: 166
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-12
updated: 2026-10-12
supersedes: none
requested_by: "ducktyper, msg-ducktyper-ducktyper-records-workflow-runtime-permissions-review-20261012, the successor to ZEO-LEDGER SOW-165's notes"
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
  - "APPROVE: org-ducktyper-ai .github/workflows/zeo.yml at bad0eff9, sha256 f392cfd3: workflow-level permissions contents read (185c7f0d), and the doctor run through uv-managed Python 3.12 with a named DuckTyper-only transition comment (bad0eff9)"
  - "STILL OPEN: a green GitHub run of the exact head carrying this file, to be cited in DuckTyper's SOW09 before the council approves"
next_three_acts:
  - "ducktyper: cite the green run in SOW09"
  - "council: approve the records PR under r15"
  - "none further for ZEO-LEDGER on this workflow"
ledger:
  - claim: ducktyper-workflow-followup-reviewed
    state: FINDING
    commit: this-commit
    check: "git diff cabea187..bad0eff9 on .github/workflows/zeo.yml: 7 additions and 2 deletions, nothing else under .github or tools; sha256 of the file at bad0eff9 equals f392cfd3"
---

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** `CLOSEOUT`, disposition sent (ans_0af2e7d2a10b04ac) · **Lifecycle:** DECISION-RECORD

# ZEO-LEDGER SOW-166: DuckTyper's workflow follow-up

DuckTyper answered two of SOW-165's notes in two commits on
`ducktyper/component-consumer-review-followups-20261012`:
- **185c7f0d** adds the workflow-level `permissions: contents: read`;
- **bad0eff9** runs the doctor through `uv run --no-project --managed-python --python 3.12`, using the `uv` the job
  already installs, and adds the named DuckTyper-only transition comment.

Nothing else changed:
- no other file under `.github` or `tools`;
- triggers, runner and the draft skip are untouched;
- the fail-closed base handling is untouched.

**Verdict: approve.**

The one note still open is evidence, not a defect: a green GitHub run of the exact head that carries this file.
