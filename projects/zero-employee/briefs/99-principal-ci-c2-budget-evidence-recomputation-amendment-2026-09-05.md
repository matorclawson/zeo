---
genre: principal-recon-amendment
project: zero-employee
scope: "program:CI-C2; repair:budget-evidence-recomputation; review:exact-head"
created: 2026-09-05
updated: 2026-09-05
status: SPARRING_REVIEW_REQUESTED
authority: "Principal zep4 repair of blocking verdict msg_a190ba38-e7ed-465c-8daa-f84c1e1360ad. This amendment authorizes delta review only; it grants no integration, provider, credential, scheduler, runner, APP-V0, or hosted-check-retirement authority."
correlation_id: corr_ci_spend_census_20260905
prior_brief: projects/zero-employee/briefs/98-principal-ci-c2-provider-neutral-usage-receipt-kernel-implementation-2026-09-05.md
review_verdict: msg_a190ba38-e7ed-465c-8daa-f84c1e1360ad
implementation_repo: rodriveracom/zero-employee
implementation_pr: 66
prior_head: 62f6807a543b85a60b412bfeae3f090f18dce2f2
repaired_head: 8d42c5ee72a3ab2fac036762d83c4a4c7151c247
current_base: 0d1c33e181ac0409ab59f36cc755d594839eb768
---

# Principal amendment — CI-C2 budget evidence is recomputed, not trusted

**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `SPARRING_REVIEW_REQUESTED`

## Outcome

The blocking budget-laundering defect found in the exact-head review of Brief 98 and runtime PR
#66 is repaired at `8d42c5ee72a3ab2fac036762d83c4a4c7151c247`.

The original candidate independently recomputed receipt totals but merely enum-validated budget
results. Its known-bad archive changed a genuinely `EXCEEDED` result to valid `WITHIN`, zeroed its
observed values, recomputed the content-derived ID, and proved `Validate`, `Persist`, and `LoadDay`
all accepted the lie. The prior `MYSTERY` test proved only that an unknown enum was rejected.

## Repair

The receipt now preserves its canonical, name-sorted `budget_policies` alongside derived budget
results. On every write and read, ZEO:

1. validates each policy's identity, repository scope and non-negative limits;
2. refuses duplicate policy names or noncanonical policy ordering;
3. recomputes every result from the policies, usage rows and window completeness; and
4. requires byte-structural equality between derived and presented results before checking the
   content-derived receipt identity.

Changing the digest cannot make an invented result true because the result has a second ground:
the policy plus measured rows. Omitting or adding only one side likewise fails the conjunction.

## New known-bad controls

The repaired tests first construct valid receipts, then mutate and re-digest them. They refuse:

- a genuinely exceeded budget presented as `WITHIN` with zero observations;
- a genuinely exceeded budget presented as `UNKNOWN`;
- a genuinely within budget presented as `EXCEEDED`;
- an omitted result;
- an added result;
- an omitted policy;
- an added policy;
- a result with a changed repository scope; and
- a policy with a changed repository scope.

The live CLI rehearsal now emits `ciusage_0c7d18b8ba205478`, retains the named policy, derives
`UNKNOWN` from the example's lower-bound window, replays idempotently, and stores mode `0600`.

## Current-base convergence

The repair branch was merge-updated from runtime main
`0d1c33e181ac0409ab59f36cc755d594839eb768`, which integrated ZEO App PR #65. The resulting head
`8d42c5ee72a3ab2fac036762d83c4a4c7151c247` passed the full combined repository gate:

- 1,092 Python tests passed;
- one pre-existing documented structural test skipped;
- Python wheel/sdist coexistence passed;
- every Go package passed vet and race testing; and
- `internal/ciusage` passed with the new adversarial budget probes.

## Delta review

The reviewer must reproduce the original valid-enum false-green first, then prove it fails at the
repaired head. Review must also cover false `EXCEEDED`, false `UNKNOWN`, result and policy
omissions/additions, and both repository-scope mutations. The prior verdict's gates 1–9 remain
binding; this amendment does not transfer that verdict across changed code.

Brief 98 remains the immutable record of the initial candidate and review target. This append-only
amendment records the requested repair; it does not edit history or represent the prior head as
accepted.
