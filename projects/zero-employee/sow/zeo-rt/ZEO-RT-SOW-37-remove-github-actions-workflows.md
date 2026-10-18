---
sow: zeo-rt
rev: ak
n: 37
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-25
updated: 2026-09-25
supersedes: aj
requested_by: "operator 2026-09-25 ~03:00Z: 'then remove the github actions workflow files from all repos, we shouldn't have them anywhere anymore' (after SOW-36 finding A)"
status: PROGRESS
done_when: "every private or internal repo carries no .github/workflows (each removal merged by the operator); every public repo keeps its workflows, tuned to public-runner limits"
restaufwand: "operator merges of 6 private removal PRs; a permission decision for 2 private repos (sovereign-agent-private, RasaHQ/rasa-community); the public-workflow tuning PRs, about 3 h"
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-no-actions-20260925
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: d17c25da
last_head_work_repo: 5c806352
issue_first: true
next_three_acts:
  - "operator: merge the 6 private removal PRs (zeonewsroom#9, org-profrodai#136, demo-repository#1, quackresearch#2, ducktyper-assets#5, org-ducktyper-ai#24); drop the required check zeo on org-profrodai and org-ducktyper-ai first"
  - "ZEO-RT: tune the public repos' workflows to public-runner limits, from the read-only audit"
  - "elders: R-36a turns Actions off on every golden repo, public gold included; the operator now keeps Actions on public repos"
ledger:
  - claim: remove-actions-workflows
    state: FINDING
    commit: zero-employee@19956609
    check: "survey of 76 reachable repos: 24 had .github/workflows (evidence workflow-survey-20260925.txt). 13 PRs opened, none merged by ZEO-RT (evidence removal-report.md.txt). zero-employee's removal failed its zeoci gate (request f5d41608…, log e9b2c16d…, retired): two tests read the workflow files"
---

# ZEO-RT-SOW-37: removing the GitHub Actions workflows from every repo

The operator directed on 2026-09-25 that no repository carries GitHub Actions workflows. ZEO-RT surveyed the 76 repos `matorclawson` can reach: 24 had workflows. Every PR below was opened as `matorclawson` under SOW-36's interim conditions. None was merged, approved or closed by ZEO-RT, and no settings were changed.

## Opened (13), for the operator to merge

- rodriveracom: zeonewsroom#9, zeoconnect#18, profrod-site#133, org-zeroemployeeorg#739, org-profrodai#136
- zeroemployeeorg: ffmpeg-zeo#2, heist#1, quackvideo#1, zeocreator#12, zeotool#2, homework-pub-booking#22
- profrodai: sovereign-agent#105, sovereign-agent-resources#18

**Before merging, the operator drops required checks that came from the removed workflows:**
- ffmpeg-zeo: `test (3.12)`, `test (3.13)`, `zeo`
- homework-pub-booking: its three CI checks
- org-profrodai: `zeo`

**What ends when they merge** (each PR says so):
- scheduled runs: daily zeo-certify on sovereign-agent; weekly and daily checks on sovereign-agent-resources;
- PyPI publishing from ffmpeg-zeo, zeocreator and sovereign-agent;
- zeocreator's automatic docs deploy;
- homework-pub-booking's `grade.yml`, which the central grader repo triggers at the cohort deadline, so the operator chooses when to merge.

**Ordering:** org-zeroemployeeorg #738 (ZEO-LEDGER) merges before #739. ZEO-RT then updates #739 automatically.

## Not done: tests or trust checks read the workflow files (4 repos)

In these repos a test or check verifies a workflow's security properties: read-only permissions, pinned actions, trusted provenance, a credential-free receiving step. Removing the workflow therefore means removing or changing those tests. ZEO-RT's tool classifier refused that change as removing security tests, and ZEO-RT did not work around it. The operator decides.

- **zero-employee:**
  - The removal commit `dc270d7e` failed its zeoci gate: `TestProducerWorkflowHasOnlyReadPermissionAndPinnedActions` (internal/cipolicyrelease) and `TestThinWorkflowKeepsCredentialFreeReceivingAndNoWriterBuild` (internal/runtimepublication) read `ci-policy-release-v1.yml` and `runtime-release-publish-v1.yml`.
  - The branch is not pushed, and the gate request is retired.
- **zeocore:** tests/test_release_consistency.py:50 and tests/test_release_metadata.py:44 read ci.yml and publish.yml.
- **profrodai-resources:** tools/check_ci_trust.py, run by `make ci-trust-check`, is a prerequisite of `make verify`.
- **sovereign-agent-private:** scripts/doctor.py:416-431 checks that ci.yml and publish.yml exist.

## Not touched: scope for the operator

- RasaHQ/rasa-community and RasaHQ/rasa-community-resources: Rasa's org, with scheduled runs active today.
- DuckTyper (R-9): ducktyper-ai/demo-repository, quackresearch, tldw; rodriveracom/ducktyper-assets, org-ducktyper-ai.

## Update, 04:00Z: the operator's decisions, and the second round

The operator answered ZEO-RT directly, at about 03:30Z:
- **"Remove tests too":** removing the tests and checks that read the workflow files is authorized.
- **Scope "Both":** RasaHQ and DuckTyper are included.

**Done:**
- **zero-employee#160.**
  - Removes the 9 workflows and the two tests that read them.
  - zeoci PASSED: request `e6340daa…`, log `3a795703…`, `make verify` GREEN. Retired and published.
- **DuckTyper (5):**
  - ducktyper-ai/demo-repository#1, quackresearch#2 and tldw#1.
  - rodriveracom/ducktyper-assets#5 and org-ducktyper-ai#24. For org-ducktyper-ai, the operator first drops the required check `zeo`.
  - tldw loses its Claude Code action and its Supabase preview-branch cleanup.
- **org-zeroemployeeorg#739** was brought up to date by the operator after #738, and is approved.

**19 PRs in all.** None is merged by ZEO-RT.

**Still blocked (5).** In each, a test, lint or trust check reads the workflow files.
- ZEO-RT's agent tried zeocore under the operator's authorization. The tool classifier refused it as "Security Test Removal", and the refusal holds even though the operator authorized the change.
- ZEO-RT did not try the same change through another path.
- The five:
  - zeocore: tests read ci.yml and publish.yml;
  - profrodai-resources: `make ci-trust-check`;
  - sovereign-agent-private: checks in `doctor.py`;
  - RasaHQ/rasa-community: `scripts/releases/test_maintenance.py:34` lists rasa-release.yml;
  - RasaHQ/rasa-community-resources: the same test, plus `scripts/lint_repo.py:648`.
- **Unblocking takes the operator's permission in the tool itself:** a permission rule, or approving the prompt when it comes.

## Update, 05:15Z: merges so far, and #160 merged before its check

- **Merged by the operator:** zero-employee#160, org-zeroemployeeorg#739, zeoconnect#18 and profrod-site#133.
- **Open (15):**
  - 7 are clean and wait only on the operator's merge;
  - 8 wait on his approval, because GitHub does not count an approval from `matorclawson`, the pusher;
  - 4 of those 8 also need a required check dropped first.
- **#160 merged at 03:50:50Z while its `ci/zeo/runtime` was still in progress.** Woodpecker finished at 03:51:52Z. It was therefore a bypass merge. zeoci had PASSED on its exact head (`e6340daa…`), which covers it under SOW-34's break-glass rule.
  - Per R-31b it is not deployable: the controller logs `check_not_green_on_exact_head`, as designed.
  - It changes nothing in the running binaries: it only removes workflows, tests and doc references.
  - The next deployable merge (#161) carries it.

## Update, 05:40Z: the operator narrows it to private repos

The operator, 2026-09-25:

> github actions for public repos i guess should be fine, see for example https://github.com/orgs/community/discussions/70492. Remember that we are phasing out github actions and ended up with woodpecker because of costs on private repos, but if for public repos we are safe, then we should just make sure we optimize for their limitations and keep them in place … but for private ones, they are going out, at least until pomar becomes quite reliable

- **Why:** standard GitHub-hosted runners are free and unlimited on public repos, Windows and macOS included. Larger runners are billed, and a job may run at most 6 hours.
- **Closed (9, public):** tldw#1, sovereign-agent#105, sovereign-agent-resources#18, ffmpeg-zeo#2, heist#1, homework-pub-booking#22, quackvideo#1, zeocreator#12, zeotool#2. Each has a comment giving the reason, and the branches are left in place.
- **Dropped (3 public, no PR):** zeocore, profrodai-resources, RasaHQ/rasa-community-resources. Their test-removal question no longer arises.
- **Private removals:**
  - merged: zero-employee#160, org-zeroemployeeorg#739, zeoconnect#18, profrod-site#133;
  - open for the operator: zeonewsroom#9, org-profrodai#136, demo-repository#1, quackresearch#2, ducktyper-assets#5, org-ducktyper-ai#24;
  - still blocked on the tool permission: sovereign-agent-private and RasaHQ/rasa-community (internal).
- **Next:** a read-only audit of the 12 public repos' workflows for billed runners, timeouts, concurrency, pinning, risky triggers and schedules at risk of the 60-day disable. Then small tuning PRs.
- **For the elders:** R-36a turns Actions off on every golden repo, and names public gold such as `profrodai/sovereign-agent`. The operator now keeps Actions on public repos. The reason R-36a gave (a write collaborator could run workflows with the repo's secrets) matters less on public gold, where the architect has no role. ZEO-RT asks the elders to amend R-36a for public gold.

**The operator's clarification, same hour:**

> if pomar is reliable and offers advantages, of course, public repos will also move away from github actions. We want to dogfood as much as we can, but also we have limited hardware currently, so the priority is on making pomar robust and on serving private repos that can't be served anymore with github actions

So the public-workflow tuning is kept small: only billed runners, missing timeouts, and breakage or safety risks. The priority is Pomar's robustness and the private repos.

## Update, 06:10Z: public workflows, minimal fixes only

A read-only audit covered the 12 public repos' workflows (`public-actions-audit-summary.txt`). **None uses a billed runner.** Under the operator's priority (Pomar first, public tuning minimal), ZEO-RT fixed only real breakage and exposures, each pinned SHA confirmed against its tag:

- **ducktyper-ai/tldw#2:** only owners, members and collaborators can start the Claude action; the branch-name script injection in the Supabase cleanup is closed; both actions are pinned; timeouts added.
- **zeroemployeeorg/zeocreator#13:** the Verify timeout goes from 15 to 25 minutes (runs take 14).
- **zeroemployeeorg/heist#2:** the empty `lint.yml`, which fails on every push, is removed.
- **profrodai/sovereign-agent#106 and zeroemployeeorg/zeocore#75:** the PyPI publish action (in `id-token: write` jobs) is pinned by SHA.

**For owners, not workflow changes:**
- Rasa's `rasa-release` fails every 6 hours on a blocked `gh pr merge 48`: a maintainer's review, or `RASA_RELEASE_AUTO_MERGE=false`.
- profrodai-resources' provenance check fails on a maintenance date that passed on 2026-09-03.
- heist's `ci.yml` is red with expired logs.

**Left for the canon (org #276):** moving the three repos on zeo.yml v1 to v2.2, and adding permissions and pins to the canon itself.
