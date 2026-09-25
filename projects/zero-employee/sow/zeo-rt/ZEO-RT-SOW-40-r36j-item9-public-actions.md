---
sow: zeo-rt
rev: an
n: 40
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-25
updated: 2026-09-25
supersedes: am
requested_by: "R-36 amendment 3 §R-36j item 9 and the elders' ruling on SOW-37 ('The R-36j item 9 finding lists each public repo's current state first'); operator 2026-09-25: 'Public workflow tuning follows R-36a's five conditions. File the R-36j item 9 finding first.'"
status: FINDING
lifecycle: RECON
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-token-watch-20260925
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: 1ad7783a
last_head_work_repo: afc0e6ac
issue_first: true
next_three_acts:
  - "ZEO-RT: one tuning PR per public repo, bringing every non-canon workflow within the five conditions (top-level read token, every action SHA-pinned, job timeouts, concurrency on push/PR workflows); the four drafts are reworked into these"
  - "operator (a read only he can do): each public repo's existing Actions secrets, the repo default token setting where unreadable, and the fork-PR approval setting"
  - "canon owner: zeo.yml (v1 and v2.2) gets permissions and SHA pins in the canon (org #276), then each copy is re-synced"
ledger:
  - claim: r36j-item9
    state: FINDING
    commit: zero-employee@afc0e6ac
    check: "read only, 2026-09-25 ~11:30Z: 65 public, non-fork, active repos of rodriveracom, profrodai and zeroemployeeorg (evidence public-repos.txt); 12 carry workflows (27 files); each file checked by check.rb against the five conditions (item9-table.md.txt). DuckTyper and RasaHQ excluded per the ruling"
---

# ZEO-RT-SOW-40: R-36j item 9, public gold's Actions settings

**Scope:** every public, non-fork, non-archived repo owned by `rodriveracom`, `profrodai` or `zeroemployeeorg`, 65 in all. DuckTyper (R-9) and RasaHQ (not the operator's) are excluded. **12 carry workflows (27 files).** The table in evidence lists every file against each condition.

## Per condition

1. **Read-only default token.**
   - The repo default is readable only for `profrodai-resources` and `zeocore` (both `read`). For the other 10 the API refuses without admin, so the finding cannot state it.
   - **16 of the 27 files declare no top-level `permissions`.** They inherit that unknown default.
   - Two raise write where it isn't needed:
     - zeocore `docs.yml` gives its job `contents` and `pages` write, and the job also runs on pull requests;
     - zeocreator `docs.yml` has top-level `contents: write`. It is push-only, so the only fix is to narrow it to the job.
   - **The fix does not depend on the default:** every workflow declares `permissions: contents: read` at the top, and a job raises it only where needed.
2. **No `pull_request_target`, and no `workflow_run`: all 27 pass.**
3. **Actions pinned to full SHAs.**
   - Only ffmpeg-zeo (`ci`, `publish`), zeocore `docs` and zeocreator are fully pinned.
   - The rest use tags. The third-party ones: `astral-sh/setup-uv` (v3–v6), `pypa/gh-action-pypi-publish@release/v1` (in `id-token: write` jobs, sovereign-agent and zeocore). GitHub's own `actions/*` are on tags too.
   - ZEO-RT reads "every third-party action" to include `actions/*` and pins them as well, since a tag can move either way.
4. **Timeouts and concurrency.**
   - Most jobs have no `timeout-minutes`, so they get GitHub's default of 360.
   - Most push and PR workflows have no `concurrency`.
   - zeocreator's Verify runs 14 minutes against a 15-minute limit.
5. **Secrets.**
   - **No PR-triggered workflow references a secret: pass as far as the files show.**
   - Secrets are referenced only by `profrodai-resources/trusted-provenance` (push, schedule) and `homework-pub-booking/grade` (manual dispatch).
   - **Which secrets exist, and the fork-PR approval setting, cannot be read without admin.** That part of condition 5 needs the operator's read.

## Also found

- **heist `lint.yml` is not a workflow** (no `on:`, no `jobs:`), and GitHub records a failure for it on every push.
- **The `zeo.yml` copies are the org's canon.**
  - Versions: v1 in ffmpeg-zeo, homework-pub-booking and zeocore; v2.2 in sovereign-agent and sovereign-agent-resources.
  - They are adopted byte-identical, so pinning them repo by repo would break canon conformance. The fix belongs in the canon (org #276): top-level `permissions`, SHA pins and concurrency. Each copy is then re-synced.
  - Until then they fail condition 3, and condition 1 where the default is unknown.
- **Old personal repos.** `rodriveracom/HMLTS` and `cdtm_appliednlp` run `actions/checkout@v1` on push, with nothing else to fix.

## What follows

Under R-36j, any repo that fails is fixed by a PR before its fork is made:
- one tuning PR per repo, covering every non-canon workflow in it;
- the four draft PRs (zeocreator#13, heist#2, sovereign-agent#106, zeocore#75) are folded into those;
- the canon fix is asked of its owner.
