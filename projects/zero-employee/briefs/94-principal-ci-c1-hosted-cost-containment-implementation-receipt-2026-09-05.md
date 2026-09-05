---
genre: principal-disposition
project: zero-employee
scope: "fleet:ci-cost-containment; repository:org-zeroemployeeorg; workflow:governance"
created: 2026-09-05
updated: 2026-09-05
status: IMPLEMENTED_PENDING_REVIEW
authority: "Principal zep4 implementation receipt under the Operator direction to follow Brief 92. It authorizes exact-head review only; it grants no integration, ruleset, credential, runner, APP-V0, Woodpecker, macOS-gate, or provider-settings authority."
correlation_id: corr_ci_spend_census_20260905
plan_pr: "rodriveracom/org-zeroemployeeorg#488"
plan_head: 41256ea7bcd1dba1b29b8389b9a832d41578b707
implementation_pr: "rodriveracom/org-zeroemployeeorg#490"
implementation_head: 705fc8466484ff9a0c015d7cd88fa7162b830805
related_programs: [CI-C1, CI-C2, LC0, APP-V0]
---

# Principal receipt — CI-C1 hosted cost containment

**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `IMPLEMENTED_PENDING_REVIEW`

## Outcome

The first subtractive packet from Brief 92 is implemented at org PR #490 without changing the
protected-branch ruleset or its required `zeo` predicate.

The candidate:

1. converts `zeo-sow-ruling-gate` to explicit deep dispatch only;
2. deletes its ordinary PR/push summary job, which the measured interval ran 494 times;
3. preserves the real required changed-governance check in `zeo`;
4. cancels superseded PR generations by PR number;
5. gives non-PR events unique run keys so a main certification is not canceled by another main
   event; and
6. keeps draft PRs runner-free while explicitly subscribing to `ready_for_review` so the required
   gate appears when review begins.

No required context name, integration identity, review rule, credential, runner, production
service, local executor or macOS gate changed.

## 1. Candidate bytes

| Object | Exact identity |
|---|---|
| Plan | Brief 92, PR #488, `41256ea7bcd1dba1b29b8389b9a832d41578b707` |
| Implementation | PR #490, `705fc8466484ff9a0c015d7cd88fa7162b830805` |
| Base | org main `1c3d3b246ae4b70e4a7ded65d2cc63a79f715f91` |
| Paths | `.github/workflows/zeo.yml`; `.github/workflows/zeo-sow-ruling-gate.yml` |

The diff contains seven insertions and 66 deletions. Subtraction is the point: no replacement
ordinary workflow or second required context was introduced.

## 2. Local proof

A YAML structural probe asserts:

- `zeo` retains only PR and main-push triggers;
- PR activity includes `opened`, `synchronize`, `reopened`, and `ready_for_review`;
- the concurrency group is the exact PR number or a unique run ID;
- cancellation is true only for PR events;
- the runner job refuses draft PRs; and
- the deep workflow has only `workflow_dispatch` and only the deep job.

The corpus-wide check reported zero ruling-number collisions across 374 ruling files and zero SOW
number collisions across 2,513 SOW files. `git diff --check` passed.

## 3. Live provider rehearsal

PR #490 was opened as a draft deliberately.

- Run `33969654342` recorded the `zeo` workflow as skipped; no runner job started.
- The old ordinary `zeo-sow-ruling-gate` workflow did not run.
- Marking the PR ready generated the explicit `ready_for_review` event.
- Run `33969665424` then ran exactly the required `zeo` job and passed in 11 seconds.
- No `zeo-sow-ruling-gate` PR run appeared after readiness.

This proves the trigger shape against GitHub itself, not only a YAML parser. It does not yet prove
superseded-run cancellation because manufacturing two unnecessary commits merely to spend more
hosted time would contradict the packet's purpose. The first natural rapid-update pair must be
recorded in the observation receipt.

## 4. Expected cost effect

The measured floor in Brief 92 assigns 494 ordinary jobs and 108.55 elapsed job-minutes to the
removed summary path. GitHub rounds partial job minutes upward, so elapsed minutes understate its
likely billable impact. Exact savings remain unknown until the organization billing export or
post-integration usage receipt supplies runner-SKU billable quantities.

This packet does not claim a 50% dollar reduction. The heavier retained `zeo` workflow consumed
419.82 measured elapsed minutes and is required today. CI-C1 removes obvious duplication; LC0 and
the APP-V0 context transition address the remaining hosted cost.

## 5. Review and integration gates

Before integration, an exact-head reviewer must verify:

1. the protected ruleset still requires `zeo` from GitHub Actions integration ID `15368`;
2. the retained `zeo` bytes still run the full changed-governance predicate;
3. the deleted ordinary job performed no predicate absent from `zeo`;
4. deep manual dispatch still runs corpus-wide and changed-file validation;
5. draft-to-ready creates the required context; and
6. protected-main events cannot share a cancelable concurrency key.

After integration:

1. observe one PR update and one protected-main push;
2. dispatch the deep gate once and demonstrate a known-bad control before its clean result;
3. record the first natural superseded-run cancellation;
4. compare seven days of run count, rounded billable quantity and dollars to Brief 92's cutoff;
5. file the CI-C1 observation receipt; and
6. proceed to CI-C2/LC0 without generalizing this workflow shape blindly to another repository.

## 6. Boundary

CI-C1 is not local CI and does not make Woodpecker operational. It removes waste from the working
provider while APP-V0 and the isolated `zeoci` executor path are prepared. It cannot weaken a
failing gate, infer `NOT_APPLICABLE`, authorize a merge or run a business effect.

`zeo --commit-check` does not grade `principal-disposition`; its expected skip is an unclosed
mechanical content gap. Exact-head review remains mandatory before this receipt or implementation
is called accepted.
