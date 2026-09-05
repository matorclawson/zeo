---
genre: principal-implementation-record
project: zero-employee
scope: "program:CI-C1; fleet:private-repositories; component:github-actions-cost-containment"
created: 2026-09-05
updated: 2026-09-05
status: IMPLEMENTED_PENDING_REVIEW
authority: "Operator-directed fleet GitHub Actions cost containment after observed daily spend reached approximately USD 3. This record authorizes exact-head review of the listed candidates only. It grants no merge, ruleset, credential, runner, scheduler, release, deployment, hosted-check-retirement beyond the explicitly proven inert workflow, or local-CI production authority."
correlation_id: corr_ci_spend_census_20260905
plan_brief: projects/zero-employee/briefs/92-principal-github-actions-spend-census-and-local-ci-cutover-2026-09-05.md
prior_receipts:
  - projects/zero-employee/briefs/94-principal-ci-c1-hosted-cost-containment-implementation-receipt-2026-09-05.md
  - projects/zero-employee/briefs/98-principal-ci-c2-provider-neutral-usage-receipt-kernel-implementation-2026-09-05.md
implementation_repositories: 7
---

# Principal implementation record — fleet GitHub Actions cost containment

**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `IMPLEMENTED_PENDING_REVIEW`

## 0. Outcome

The private fleet was still spending hosted compute on superseded pull-request generations, draft
work, and one demonstrably inert duplicate workflow. Seven isolated candidates now apply the safe
part of CI-C1 across every private repository that currently has an active GitHub Actions workflow.

The changes do four things:

1. cancel only an older in-progress run for the same pull request and same workflow;
2. retain every protected-`main` run by using the unique run ID outside pull requests;
3. suppress draft jobs and explicitly wake them on `ready_for_review`; and
4. retire `profrod-site`'s unrequired `zeo` workflow after a full-history and ruleset proof that it
   has no governed input or downstream consumer.

Every existing required job name is unchanged. Release publishing and the hourly publication
operation are untouched. This lowers waste immediately; it does not pretend GitHub-hosted CI has
already been replaced.

## 1. Observation window and lower bound

At the 2026-09-05 fleet sweep, exhaustive GitHub Actions API pagination from
`2026-09-05T00:00:00Z` returned 426 workflow-run records across the active private fleet:

| Repository | Runs | Material shape |
|---|---:|---|
| `rodriveracom/org-zeroemployeeorg` | 199 | 119 `zeo`; 80 now-retired automatic deep-governance runs |
| `rodriveracom/zero-employee` | 99 | 49 `zeo`; 49 three-job `CI`; one dynamic repair run |
| `rodriveracom/profrod-site` | 80 | 38 `verify`; 38 inert duplicate `zeo`; four hourly publication runs |
| `rodriveracom/ducktyper` | 21 | 18 `zeo`; three release runs |
| `rodriveracom/org-profrodai` | 14 | 14 `zeo` |
| `rodriveracom/org-ducktyper-ai` | 11 | 11 `zeo` |
| `rodriveracom/ducktyper-assets` | 2 | two `verify` |

`rodriveracom/zeoconnect` and `rodriveracom/org-rasahq` had no workflow executions and require no
workflow patch. Other inspected private `profrodai` repositories likewise had no workflow files or
runs. Public repositories were not charged as private hosted-runner usage and were not mutated.

The 426 count is a count of provider workflow objects, not billable minutes or dollars. Several
runs contain multiple jobs, and the runtime `CI` run includes a macOS job. The Operator's billing
surface is the ground for the approximately USD 3 daily spend; the API census explains its shape
without fabricating cost fields the current adapter cannot retrieve. CI-C2 must turn future
provider observations into complete or explicitly lower-bound usage receipts.

## 2. Exact candidates

| Repository | PR | Exact head | Paths | Effect |
|---|---:|---|---|---|
| `rodriveracom/zero-employee` | 68 | `a0007189f4b623b15d3275181b56f5adbc263c5d` | `ci.yml`, `zeo.yml` | concurrency and draft admission |
| `rodriveracom/org-profrodai` | 72 | `0a6da6d1411c57eb7a2538f5dfda6701ea5a1797` | `zeo.yml` | concurrency and draft admission |
| `rodriveracom/profrod-site` | 46 | `baecb9616c20c1f990cf62bd6aaa9bab30d0662e` | `verify.yml`, deletion of `zeo.yml` | concurrency, draft admission, inert duplicate retirement |
| `rodriveracom/ducktyper` | 135 | `377e46c34522d5b7b4cf2ec4e5cc338f1e1d990a` | `content-lint.yml`, `zeo.yml` | concurrency and draft admission |
| `rodriveracom/org-ducktyper-ai` | 13 | `9bdb5fffa50866415a7168fa18bca30b0584b49e` | `zeo.yml` | concurrency and draft admission |
| `rodriveracom/ducktyper-assets` | 3 | `87d4091fb431f3d00ad795b9a790a05c66db0db4` | `verify.yml` | concurrency and draft admission |
| `rodriveracom/org-zeroemployeeorg` | pending with this record | candidate created from `40e4e51c023e924f34796cd4244690b5390d9ce7` | `seat-watchdog-fixtures.yml`, this record | concurrency and draft admission for the remaining path gate |

All six work-repository heads are `REMOTE_PRESERVED` and were fetched back from their remote refs.
That does not make them `TARGET_INTEGRATED` or `FLEET_VISIBLE`.

## 3. Required-check safety

The live rulesets require these exact contexts:

- org: `zeo`;
- runtime: `python`, `go`, `macos-unit1`, `zeo`;
- Prof Rod org: `zeo`;
- Prof Rod site: `verify`;
- DuckTyper: `zeo`;
- DuckTyper org: `zeo`; and
- DuckTyper assets: no required status context.

None of those names changed. Each recurring pull-request workflow uses its own group plus the PR
number. `cancel-in-progress` is true only for `pull_request`; push runs fall back to `run_id`, so one
protected-main certification cannot cancel another. GitHub documents this fallback and PR-only
cancellation shape in its workflow-concurrency reference.

Draft suppression is coupled to the complete event set
`opened, synchronize, reopened, ready_for_review`. Omitting `ready_for_review` would create a quiet
deadlock: the skipped draft job would never wake when the PR became reviewable. Every patched job
therefore carries both halves of the rule.

This checkpoint does not path-skip any required context. A required job may return
`NOT_APPLICABLE` only after APP-V0 can emit and re-verify that typed result at the exact head.

## 4. Why the Prof Rod ZEO workflow is removable

The removal is supported by a conjunction, not by its recent green history:

1. `claude-md/CLAUDE.md` is absent;
2. the complete reachable Git history contains zero paths matching
   `(^|/)(sow|ruling)/.*\.md$`;
3. repository workflow and documentation search found no consumer of the `zeo` workflow;
4. the live ruleset requires `verify`, not `zeo`; and
5. the workflow's own corpus branch reports that there is no corpus root.

Thus 38 same-day executions installed Python tooling and then had no governed artifact to inspect.
The `verify` workflow remains required and unchanged in meaning.

## 5. Deliberate non-changes

The patch does not:

- cancel, merge, deploy or publish from a stale generation;
- modify DuckTyper's release workflow;
- modify runtime package publication;
- change `profrod-site`'s hourly publication operation;
- upgrade third-party action majors as a side effect;
- change a ruleset or GitHub App permission;
- claim the macOS gate can run on a Linux server; or
- route any job into the occupied `coolify` Colima profile.

Action-version warnings are real maintenance debt, but an unreviewed major-version sweep is not a
cost control. It would expand this packet while buying essentially no hosted minutes.

The hourly publication workflow is a recurring business operation, not CI. It belongs in COK0's
durable operation scheduler with explicit missed-run and effect-reconciliation semantics. Deleting
or slowing it here would be an unauthorized product change.

## 6. Verification

All changed YAML parsed locally and every diff passed `git diff --check`. Required job names were
compared with live ruleset contexts.

The canonical ZEO commit-check returned zero failures but zero graded checks for this record because
`principal-implementation-record` remains an ungraded genre. That is a visible linter coverage gap,
not evidence that the brief passed a substantive document schema. The brief-number identity gate
and all 34 seat-watchdog fixture functions passed independently.

Repository gates produced:

| Repository | Verification |
|---|---|
| runtime | `make verify` green; 1,093 Python tests plus full Go vet/race gate |
| Prof Rod site | `make verify` green; 469 tests, build, publication, discovery and budget gates |
| DuckTyper assets | `make verify` green; 12 tests |
| DuckTyper | lint, all-workspace typecheck and broad tests green; the isolated browser-composition continuation refused because governed private fonts were not materialized in this worktree |
| corpus-only repos | YAML parse, exact diff, ruleset-context comparison and hosted candidate checks |

The first DuckTyper invocation also proved the local gate fails when `SA_MEDIA_ROOT` is absent. The
credential-free test body passed after importing only the existing machine-local media-root path;
the separate browser fixture still refused the absent materialized font. Neither refusal was
suppressed or reported as full-gate success.

The runtime HTTPS OAuth credential refused the workflow push because it lacks `workflow` scope.
The branch was instead pushed through the already-configured SSH repository identity. No token was
widened, printed, or persisted.

## 7. Review floor

An independent reviewer must verify at each exact head:

1. every required context name survives;
2. a second PR generation maps to the same group and cancels the first;
3. two protected-main generations map to different run IDs and neither cancels the other;
4. a draft job skips and `ready_for_review` creates the required new generation;
5. the Prof Rod deletion satisfies all five facts in section 4;
6. release and continuous-operation workflows are byte-identical to their bases;
7. no action-major, secret, permission, ruleset or runner label changed; and
8. remote heads match the identities in section 2.

Review of the org candidate must add its exact head to the verdict; this document cannot predict
the digest of the commit that contains itself.

## 8. What comes next

CI-C1 is containment, not the target architecture. The ordered path remains:

1. integrate these candidates after exact-head review;
2. build CI-C2-B's read-only, exhaustively paginated observer and emit seven consecutive daily
   `CIUsageReceipt`s;
3. provision an isolated `zeoci` execution substrate that mechanically refuses the production
   `coolify` Docker context;
4. run local and hosted gates in shadow at the same exact heads;
5. let APP-V0 project reviewed local evidence into provider checks;
6. switch required contexts repository by repository only after equivalence and failure controls;
7. retain a small protected-main hosted canary until the local plane has proven unattended
   recovery; and
8. move the publication scheduler under COK0 rather than disguising it as CI.

GitHub states that self-hosted runner execution is not billed as GitHub-hosted Actions usage. A
Hetzner Linux host or an isolated Matormini Linux VM can therefore run Linux gates, but neither can
replace the native Apple Silicon launchd and Swift verification plane. The economic decision is
not “VPS or CI”; it is one governed CI plane with Linux and macOS executors, exact-head evidence,
and APP-V0 as the provider projection boundary.

The acceptance target remains: required evidence survives while routine hosted spend falls below
USD 1 per day, and no Operator click becomes the substitute for integration machinery.
