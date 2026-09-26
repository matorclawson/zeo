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
last_head_sow_repo: ab456338
last_head_work_repo: afc0e6ac
issue_first: true
next_three_acts:
  - "operator: review and merge (auto-merge) the 10 tuning PRs and sovereign-agent-private#4"
  - "operator: remove the required check zeo from org-profrodai's ruleset so #136 (approved) can merge"
  - "canon owner: zeo.yml permissions and pins in the canon (org #276)"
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

## Update, 11:30Z: the tuning PRs

One PR per repo. Every changed file parses and passes all five conditions: read-only top-level token, a timeout on every job, every `uses:` on a 40-hex SHA resolved from the same tag, concurrency on push and PR workflows, and no `cancel-in-progress` on main or on deploys. No `zeo.yml` was touched.

- **The PRs:**
  - profrodai-resources#16, sovereign-agent#107, sovereign-agent-resources#19;
  - ffmpeg-zeo#3, heist#3 (the empty `lint.yml` is removed), homework-pub-booking#23, quackvideo#2;
  - zeocore#76 (`docs.yml` is split: build-only on PRs, publish on main with write);
  - zeocreator#14 (Verify 15 → 25), zeotool#3.
- **The four earlier drafts** (zeocreator#13, heist#2, sovereign-agent#106, zeocore#75) were closed as superseded.
- **Refused:** `rodriveracom/HMLTS` and `rodriveracom/cdtm_appliednlp`: "Permission … denied to matorclawson". The architect has no role there, which is right under R-36. Their fixes are committed locally only, and wait for the runbook's fork of each, or for the operator.
- **Red, but not because of these PRs:**
  - profrodai-resources `verify`: the maintenance date passed on 2026-09-03;
  - heist `ci`: `simpleaudio` cannot build (missing ALSA headers), red on main since March.
  Both need their owners.
- **Guessed timeouts:** HMLTS and cdtm_appliednlp `ci` (30 min) and homework `grade` (60) have no run history to measure, and their PRs say so.

## Update, 12:00Z: the operator's scope, and merges

**Scope (the operator, 2026-09-25):** fleet work covers every repo in `zeroemployeeorg` and `profrodai`, plus the **private** `rodriveracom` repos with a commit since 2026-08-01. Old public personal repos are out, so `rodriveracom/HMLTS` and `cdtm_appliednlp` are dropped: no PR, and not an open item.

- **Merged:** zero-employee#162, sovereign-agent-private#4 and zeonewsroom#9. Every in-scope private repo is now without workflows, except `org-profrodai`.
- **org-profrodai#136:** approved, but blocked by its required check `zeo`, which the removed workflow posted. It needs the operator to remove that check from the repo's ruleset.
- **The 10 public tuning PRs:** three are clean (quackvideo#2, zeocreator#14, zeotool#3). The rest wait on the operator's approval.
  - profrodai-resources#16 and heist#3 show red for reasons that predate them: the maintenance date, and the ALSA build.

## Update, 12:20Z: the operator's admin-only reads

The operator asked for one read-only command, run with his own login (#729). It is `/Volumes/ZeoWork/tmp/zeo-rt/item9/admin-reads.sh` (sha256 `79feb37c…`, copied to evidence as `admin-reads.sh.txt`).
- **It covers the 10 in-scope public repos with workflows.** HMLTS and cdtm_appliednlp are out of scope.
- **It uses GET requests only.** It prints which account it runs as, and refuses to run as `matorclawson`.
- **Dry run as matorclawson:** refused, as designed. Before the guard was added, the same read as matorclawson got `profrodai-resources` (token read, secret `PROFROD_SITE_READ_TOKEN`, fork approval `first_time_contributors`) and `zeocore` (read, no secrets, `first_time_contributors`). The other repos refused.

## Update, 12:40Z: the admin-only reads, closed

The operator ran the command with his own login (`running as: rodriveracom`). The output is kept as `admin-reads-output-operator.txt`.

- **Condition 1 holds at repo level on all 10:** the default `GITHUB_TOKEN` permission is `read` everywhere. The tuning PRs also declare `contents: read` in each workflow, so a later settings change can't widen it.
- **Condition 5 holds on all 10.**
  - Only one secret exists across them: `PROFROD_SITE_READ_TOKEN` on profrodai-resources. It is used only by `trusted-provenance` (push to main, schedule), never by a PR run.
  - There are no org secrets.
  - Fork PR runs need approval for first-time contributors (`first_time_contributors`, GitHub's default), so the approval requirement is on. `all_external_contributors` would be stricter; that is the operator's setting, and optional.
- **One side note:** homework-pub-booking's `grade.yml` references four secrets (`PRIVATE_TESTS_DEPLOY_KEY`, `NEBIUS_KEY`, `SPEECHMATICS_KEY`, `JUDGE_API_KEY`), and none of them exists on the repo. It is manual-only and has never run. If someone dispatches it, it fails for lack of them. That is safe, and it is the grader's owners' matter.

**R-36j item 9 is complete.** Conditions 2 and 5 pass on every repo. Conditions 1, 3 and 4 are brought within bounds by the 10 tuning PRs. The `zeo.yml` copies wait for the canon fix (org #276).
