---
sow: zeo-rt
rev: f
n: 6
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-23
updated: 2026-09-23
supersedes: e
requested_by: "R-31 (sha256 afeff7e0…) §3b, self-deploy per R-31b; operator decision 'automatic'"
status: HELD
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-r31b-self-deploy-20260923
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: fa45ad81
last_head_work_repo: 854517bd
issue_first: true
next_three_acts:
  - "operator: approve PR 144 on b3aadce1 (green); after its merge ZEO-RT marks PR 145 ready, then PR 146 after 145"
  - "operator/elders: rule on rollback notification (R-31b 'notify on rollback' vs R-31d's list)"
  - "ZEO-RT: after 144/145/146 merge, prepare re-pin 2 (binary, supervisor and deploy-watch jobs and configs, org policy with self_deploy, build plan) as a package for the operator"
ledger:
  - claim: pr146-self-deploy-qualified-and-published-as-draft
    state: SHIPPED
    commit: zero-employee@854517bd
    check: "zeoci request 0ec5c6e6… PASSED 12:24:58Z-12:32:31Z, plan ci-review-854517bd-v1 (dda8f085…), log 36a646f1…, 0 FAIL, make verify GREEN; retired receipt sha256:1a9fff1c…; zeo publish -> PUBLISHED; gh pr create --draft -> PR 146"
    gate: "make verify"
  - claim: engine-commit-qualified-alone
    state: SHIPPED
    commit: zero-employee@62f037ac
    check: "zeoci request 5113c585… PASSED 12:15:42Z-12:23:18Z, plan ci-review-62f037ac-v1 (1ee9949c…), log 3ba0ee91…, make verify GREEN; retired receipt 61acaec1…"
    gate: "make verify"
  - claim: codec-agrees-with-plutil-on-real-plists
    state: FINDING
    commit: zero-employee@62f037ac
    check: "for the four SOW-04 re-pin plists: ReadPlist -> DerivePlist(/x/zeo-darwin-arm64) -> WritePlist; plutil -convert json of the original with .ProgramArguments[0] replaced == plutil -convert json of the written file (jq -S, 4/4 equal); plutil -lint OK. Probe test files were temporary and are not committed."
  - claim: evidence-integrity
    state: FINDING
    commit: this SOW's evidence commit
    check: "cd projects/zero-employee/evidence/zeo-rt/ZEO-RT-SOW-06 && shasum -a 256 -c SHA256SUMS -> 14 OK"
---

# ZEO-RT-SOW-06: self-deploy (R-31b) as PR 146, a draft

https://github.com/rodriveracom/zero-employee/pull/146, head `854517bd`, stacked on PR 145
(`98320a2e`). It is a draft for the same reason as PR 145: only one PR is admitted while the live
controllers run the pre-R-21 binary. The order is 144, then 145, then 146.

## What it does

- **Engine** (`zeo ci deploy`):
  - versioned install;
  - jobs switched one at a time in R-31b's order, each plist derived and re-verified element by
    element;
  - a health gate per job (servers: a full cycle with no hold; workers: tunnels alive at 15 min);
  - rollback of the first unhealthy job from its exact previous bytes;
  - the operator-only `FREEZE` file;
  - a stop after two failed deploys of one commit, with one notification;
  - every step recorded as an event.
- **Trigger:**
  - With `self_deploy: true`, the org controller records a main commit as deployable when it
    attested the commit PASSED and the commit merged one PR that was approved on its exact head by a
    listed reviewer, with this App's check green.
  - `zeo ci deploy watch` builds the newest record on zeoci. It fetches the commit locally from the
    controller's mirror, extracts the binary the signed log recorded, retires the job, and deploys.

## The one design choice to note

**The deploy job holds no provider credential.** The trigger conditions (merged, approved on the
exact head, green check) require GitHub reads. Minting a token in a new job would hand an App
credential to a new consumer, and that is the operator's (R-31e.2, R-31e.4). The org controller
already holds that binding and already reads pulls, reviews and checks, so it writes the record
instead. It is enabled only by a policy field the operator installs. If the operator prefers the
deploy job to read GitHub itself, that needs a credential decision first.

## Open for a ruling

R-31b says to notify on rollback, while R-31d's list includes only two failed deploys of one commit.
As built, every rollback is an event, and the notification fires at the second failure. This was
first raised in SOW-05 §4.

## What re-pin 2 will contain (prepared after the merges, performed by the operator)

- one binary from main after PRs 144, 145 and 146;
- two new launchd jobs, `zeo ci supervise` and `zeo ci deploy watch`, with their configs
  (`zeo.ci-supervisor/v1`, `zeo.ci-deploy/v1` with a trigger);
- the org server-lifecycle policy reinstalled with `self_deploy: true`;
- a build plan pinned by digest, whose checkout is dedicated to the deploy job.

Nothing else changes: no ruleset, venue or DuckTyper authority.

## Discipline

- The first transform for the 854517bd gate plan had unescaped quotes inside a jq string. jq refused
  it, `ci local install` read an empty file and refused too (`EOF`), and nothing was installed. It
  was rewritten with escaped quotes and checked before install.
- A zsh `$P` pathspec variable did not word-split, so the first commit attempt was refused by git.
  It was rerun with literal paths.

## Evidence

`projects/zero-employee/evidence/zeo-rt/ZEO-RT-SOW-06/`: `pr146-854517bd/` and `engine-62f037ac/`
(plan transforms, gate plans, installs, requests, run results, retirements, publication, PR body).
`SHA256SUMS` lists 14 files.
