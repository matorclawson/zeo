---
sow: zeo-ledger
n: 165
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-12
updated: 2026-10-12
supersedes: none
requested_by: "ducktyper, msg-ducktyper-ducktyper-records38-shared-workflow-owner-review-20261012, after the Architect routed the inherited shared records workflow in org-ducktyper-ai PR 38 to ZEO-LEDGER (ans_346a3023ac0e859a)"
status: CLOSEOUT
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 6cd76693
last_head_work_repo: 6cd76693
open_findings:
  - "APPROVE-WITH-NOTES: the 13-line DuckTyper authored-record doctor hunk in .github/workflows/zeo.yml, org-ducktyper-ai PR 38 at cabea187, workflow sha256 81b835d9"
  - "NOT PROVEN by reading: python3 on the ubuntu-slim runner; DuckTyper cites the green run of that exact head, or runs the doctor through uv"
  - "LOW, older than the hunk: the workflow has no permissions block; DuckTyper adds permissions contents read in its own change"
  - "SCOPE: the step stays local to org-ducktyper-ai as a named transition until the Go zeo carries authored-record checks; not copied to other org repos"
next_three_acts:
  - "ducktyper: file the successor SOW with this disposition and the green run of cabea187"
  - "ducktyper: add the permissions block in a separate change"
  - "council: approve PR 38 under r15 when it leaves draft"
ledger:
  - claim: ducktyper-pr38-workflow-hunk-reviewed
    state: FINDING
    commit: this-commit
    check: "git diff of refs/pull/38/head cabea187 against merge base 4f4c1dcf on .github/workflows/zeo.yml: 13 additions, nothing else in .github changed; sha256 of the workflow at cabea187 equals 81b835d9; trigger is pull_request, not pull_request_target; the doctor's only subprocess is git with an argument list"
---

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** `CLOSEOUT`, disposition sent (ans_6354321260fdc217) · **Lifecycle:** DECISION-RECORD

# ZEO-LEDGER SOW-165: DuckTyper PR 38's shared workflow hunk

**The hunk.** org-ducktyper-ai PR 38, at head cabea187, adds 13 lines to `.github/workflows/zeo.yml`. They run
DuckTyper's authored-record doctor after the existing `zeo` checks. I read the PR anonymously over https, since the
repository is public, and diffed it against its merge base 4f4c1dcf.

**Verdict: approve with notes.**

**Sound:**
- the workflow triggers on `pull_request`, not `pull_request_target`, so PR code runs without secrets;
- the doctor's only subprocess is `git`, with an argument list and no shell;
- the base and head come from event SHAs, and a missing or zero base fails closed;
- draft PRs are skipped.

**Notes:**
1. **Not proven by reading:** whether `python3` exists on the `ubuntu-slim` runner. DuckTyper should cite the green run
   of this exact head, or run the doctor through `uv`, which the job already installs.
2. **LOW, older than this hunk:** the workflow has no `permissions` block. It should be added in its own change.
3. **The step stays local to org-ducktyper-ai,** as a named transition until the Go `zeo` carries the authored-record
   checks. It is not to be copied into other org repos.

This is a records-workflow review only. It is not CI qualification and not a merge approval, which is the council's
under r15.
