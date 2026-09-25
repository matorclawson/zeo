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
done_when: "every repo the operator owns carries no .github/workflows, each removal merged by the operator; the four repos whose tests or trust checks read workflow files, and RasaHQ and DuckTyper, decided by the operator"
restaufwand: "operator merges of 13 PRs; his decision on 4 repos with tests or checks (zero-employee, zeocore, profrodai-resources, sovereign-agent-private) and on RasaHQ and DuckTyper; then about 1 h of ZEO-RT work"
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-no-actions-20260925
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: 4da32746
last_head_work_repo: dc270d7e
issue_first: true
next_three_acts:
  - "operator: merge the 13 removal PRs; for ffmpeg-zeo, homework-pub-booking and org-profrodai, first drop the required checks named in each PR; merge org-zeroemployeeorg #738 before #739"
  - "operator: decide the four repos whose tests or trust checks read workflow files, and whether RasaHQ and DuckTyper are in scope"
  - "ZEO-RT: finish those as decided; update #739 after #738 merges (automatic)"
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
