---
genre: brief
project: zero-employee
scope: "program:CI-C1; repository:org-zeroemployeeorg; change:ubuntu-slim-governance-canary"
created: 2026-09-05
updated: 2026-09-05
status: SPARRING_REVIEW_REQUESTED
authority: "Operator-directed immediate GitHub Actions cost containment. This record authorizes exact-head review only; it grants no merge, ruleset, runner registration, credential, deployment, server purchase, workflow-retirement, or provider-permission authority."
correlation_id: corr_ci_spend_census_20260905
predecessor: projects/zero-employee/briefs/ZEO-RUNTIME-PRIVATE-FLEET-CI-POST-MERGE-AUDIT-AND-CUTOVER-DECISION-2026-09-05.md
---

# Principal implementation record — GitHub `ubuntu-slim` governance canary

**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `SPARRING_REVIEW_REQUESTED`

## Outcome

Move exactly two lightweight `org-zeroemployeeorg` jobs from `ubuntu-latest` to
`ubuntu-slim`: the ordinary `zeo` governance gate and the stdlib-only
`seat-watchdog-fixtures` gate. Preserve their workflow names, job names, triggers,
concurrency, timeouts, commands, permissions, and required-check identities.

This is a live canary, not a fleet-wide assumption. The pull request must exercise
both changed workflows on `ubuntu-slim`. A green hosted result proves only that these
exact jobs ran successfully at the exact candidate head. It does not prove that
heavyweight builds, release jobs, deployment jobs, native macOS evidence, or other
repositories fit the runner.

## 1. Economic ground

The Operator's 2026-09-05 billing view reports USD 22.76 month-to-date across the
displayed private-repository buckets, with `org-zeroemployeeorg` alone at USD 11.18.
GitHub's current pricing states that job minutes round upward and lists:

| Hosted Linux runner | Rate |
|---|---:|
| 1-core x64 `ubuntu-slim` | USD 0.002/minute |
| 2-core x64 `ubuntu-latest` | USD 0.006/minute |

For a job whose elapsed billed minutes do not increase, the runner substitution cuts
the hosted compute rate by two thirds. It cannot refund past usage, remove the
whole-minute floor, or guarantee a two-thirds invoice reduction because a slower
single-core job may cross additional rounded minutes.

Primary sources:

- <https://docs.github.com/en/billing/reference/actions-runner-pricing>
- <https://docs.github.com/en/actions/reference/runners/github-hosted-runners#single-cpu-runners>

## 2. Why these two jobs qualify

GitHub documents `ubuntu-slim` as a one-core, 5 GB RAM, 14 GB storage, x64,
container-based runner for lightweight automation, issue operations, and short jobs.
It has a hard 15-minute job limit, a minimal tool image, and no privileged mounts,
Docker-in-Docker, or low-level kernel access.

The selected jobs satisfy the static admission floor:

1. both timeouts are at or below 15 minutes;
2. neither builds the product or a release artifact;
3. neither needs Docker, a mount, privileged execution, macOS, signing, or deployment;
4. `seat-watchdog-fixtures` is explicitly stdlib-only and installs Python 3.12;
5. `zeo` performs checkout, `uv` installation, package smoke, brief-number identity,
   and changed-governance checks; and
6. neither workflow gains write permissions or secrets through this change.

The `zeo` job is the stronger compatibility probe because it also exercises
`actions/checkout`, `astral-sh/setup-uv`, a `uv tool` install, direct `python3`, full
history, and shell-based diff inspection on the largest corpus.

## 3. Exact refusal boundary

This canary does **not** migrate:

- zero-employee Python, Go, or native macOS tests;
- DuckTyper or Prof Rod Node builds;
- any publish, release, scheduled-publication, deployment, or credentialed effect;
- the manual deep `zeo-sow-ruling-gate`, whose configured timeout exceeds the slim
  runner's platform maximum; or
- any job whose observed slim run exceeds its timeout, lacks a required tool, or
  produces behavior different from its standard-runner control.

No green result may be generalized merely from a matching workflow name. The exact
commands, exact head, runner label, conclusion, and logs are the evidence.

## 4. Acceptance and known-bad controls

The canary is accepted only if:

1. both workflows start on the pull request because their own workflow paths changed;
2. both report success at the exact candidate head on `ubuntu-slim`;
3. logs prove the intended tests and governance commands actually ran;
4. job elapsed time remains below 15 minutes;
5. the brief-number and changed-governance gates retain their fail-closed behavior;
6. a local known-bad duplicate-brief fixture still makes the identity gate nonzero;
7. a local known-bad non-dry-run watchdog invocation still refuses; and
8. the protected-main certification also succeeds after an independently authorized
   merge.

If either hosted job fails due to runner capability or time, revert its label to
`ubuntu-latest`; do not weaken, skip, or rename the check to make slim green.

## 5. Fleet continuation after this canary

Only after the exact-head result is reviewed may the same substitution be proposed
for the smaller lightweight `zeo` jobs in `zero-employee`, `org-profrodai`,
`org-ducktyper-ai`, and `ducktyper`, and the stdlib verification in
`ducktyper-assets`. Each repository still receives its own exact-head hosted proof.

`zeo-site` is not included. The Operator identifies its canonical provider location
as `rodriveracom/zeo-site` and production deployment as `zeroemployee.org`, but both
configured local GitHub identities returned `404` for the repository on 2026-09-05.
Its workflows, Vercel linkage, and present CI state remain `UNKNOWN` until an
authorized identity can read them.

## 6. Infrastructure decision remains separate

This canary buys time; it does not decide the future hosting topology. Vercel sites,
Supabase databases, continuous ZEO workloads, CI executors, and the native macOS
runner have different availability, isolation, backup, and hardware requirements.
The capacity decision therefore begins with a measured service inventory and failure
domains. It must not infer that one large machine is safer or cheaper merely because
its monthly price is below today's GitHub Actions slope.

The next infrastructure brief must compare at least:

- one shared compute host with isolated services;
- separate production and CI hosts;
- a production database host separated from stateless web/worker compute; and
- Matormini retained as the native macOS executor.

Until that evidence exists, no migration away from Vercel or hosted Supabase is
authorized by this record.
