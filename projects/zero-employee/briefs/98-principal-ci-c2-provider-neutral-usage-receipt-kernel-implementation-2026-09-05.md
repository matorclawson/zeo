---
genre: principal-disposition
project: zero-employee
scope: "program:CI-C2; repository:zero-employee; component:ci-usage-receipt-kernel"
created: 2026-09-05
updated: 2026-09-05
status: IMPLEMENTED_PENDING_REVIEW
authority: "Principal zep4 implementation under the Operator direction to continue the ruled CI plan after the governance repairs landed. This receipt authorizes exact-head review only; it grants no integration, credential, GitHub-permission, scheduler, runner, hosted-check-retirement, APP-V0, or provider-settings authority."
correlation_id: corr_ci_spend_census_20260905
plan_brief: projects/zero-employee/briefs/92-principal-github-actions-spend-census-and-local-ci-cutover-2026-09-05.md
governance_gate: projects/zero-employee/briefs/95-principal-brief-number-collision-census-and-ci-review-gate-disposition-2026-09-05.md
implementation_repo: rodriveracom/zero-employee
implementation_pr: 66
implementation_base: ac8c72aab33cc507008cb11e70658f4d466fd6e4
implementation_head: 62f6807a543b85a60b412bfeae3f090f18dce2f2
related_programs: [CI-C2, CI-C1, LC0, APP-V0]
---

# Principal implementation receipt — CI-C2 provider-neutral usage kernel

**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `IMPLEMENTED_PENDING_REVIEW`

## Outcome

The credential-free half of CI-C2 is implemented at `rodriveracom/zero-employee` PR #66. It turns
an explicitly sourced provider snapshot into a validated, content-addressed, append-only daily
`CIUsageReceipt`, exposes the operation through `zeo ci usage`, and documents the complete local
walkthrough in the runtime README, Makefile and docs.

This is the measurement kernel, not the observer. It makes no provider network call, adds no
GitHub permission to APP-V0, installs no scheduler, and retires no hosted check. Those omissions
are explicit gates, not silently reduced scope.

## 1. Exact candidate

| Object | Exact identity |
|---|---|
| Plan | Brief 92, SHA-256 `dfa9b170e71400e85c252a67780b2677930f342c357ad599990e5f8a7f399f7f` |
| Governance release | Brief 95 at org main merge `d771d212687cdfaeb1deaa3c9e599dc2055d0b09` |
| Runtime base | `ac8c72aab33cc507008cb11e70658f4d466fd6e4` |
| Runtime candidate | `62f6807a543b85a60b412bfeae3f090f18dce2f2` |
| Runtime PR | `rodriveracom/zero-employee#66` |

The candidate changes exactly these ten paths:

1. `.release/ci-c2-usage-receipts.md`
2. `Makefile`
3. `README.md`
4. `cmd/zeo/ci.go`
5. `cmd/zeo/main.go`
6. `docs/ci-usage.md`
7. `docs/examples/ci-usage-snapshot.json`
8. `internal/ciusage/store.go`
9. `internal/ciusage/types.go`
10. `internal/ciusage/types_test.go`

## 2. Contract implemented

Every provider execution is classified as exactly one of:

- `REQUIRED`;
- `SHADOW`;
- `CANARY`;
- `SUPERSEDED`;
- `REHEARSAL`;
- `RELEASE`; or
- `CONTINUOUS_OPERATION`.

A required execution must name the downstream consumer that makes it necessary. An accepted or
integrated candidate must name a generation and carry a full 40-hex head. The receipt groups by
repository, workflow, job, runner SKU, event, conclusion, candidate generation, consumer,
classification, and candidate outcome instead of hiding unlike executions in one total.

The receipt records:

- execution count and elapsed milliseconds;
- known billable minutes and whether the measurement is complete;
- known cost in micro-US dollars and whether the measurement is complete;
- unique accepted candidate and integrated-change counts;
- cost per accepted candidate and per integrated change only when cost evidence is complete; and
- budget states `WITHIN`, `EXCEEDED`, or `UNKNOWN`.

A budget result is an alert. It cannot make a required predicate pass, cancel protected-main
certification, authorize integration, or suppress the underlying receipt.

## 3. Completeness and anti-laundering rules

The source window is either `COMPLETE` or `LOWER_BOUND`. A reached provider search ceiling cannot
claim `COMPLETE`. `items_read` must equal the supplied execution count, and provider run/job pairs
must be unique.

When the window is `LOWER_BOUND`, the receipt refuses all complete-billing claims, derived cost
ratios, and passing budget results even if every observed row happened to include billing fields.
Unknown executions cannot be laundered through complete observed rows.

Before persistence and again on read, the runtime verifies:

1. receipt schema, provider, time window, pagination state and content-derived ID;
2. every row's controlled classification, outcome, identity and non-negative quantities;
3. required-consumer and candidate-generation constraints;
4. uniqueness of the aggregated row key;
5. totals recomputed independently from the rows; and
6. budget identity, controlled state, limits and quantities.

A caller that changes totals or budget state and recomputes the digest still fails semantic
validation. The digest is integrity evidence, not permission to persist nonsensical bytes.

## 4. Storage and CLI behavior

`zeo ci usage record` validates a single snapshot, builds the receipt, and persists it at:

```text
<runtime-root>/ci/usage/YYYY-MM-DD/ciusage_<digest>.json
```

Installation uses a `0600` temporary file, file sync, same-directory hard-link installation and
directory sync. Replaying identical bytes is idempotent. Changed bytes under an existing identity
refuse. `zeo ci usage show` revalidates stored bytes, filename identity and semantic totals before
returning the day's sorted receipts.

The Makefile exposes:

```text
make ci-usage-help
make ci-usage-build
make ci-usage-record CI_USAGE_SNAPSHOT=/absolute/snapshot.json
make ci-usage-show CI_USAGE_DATE=YYYY-MM-DD
```

`docs/ci-usage.md` is the step-by-step operator runbook. The supplied example deliberately uses a
`LOWER_BOUND` window and absent billing quantities so the first walkthrough demonstrates honest
unknown state rather than a decorative green budget.

## 5. Verification

The exact candidate passed:

- `go test ./internal/ciusage ./cmd/zeo`;
- `go vet ./internal/ciusage ./cmd/zeo`;
- `git diff --check`; and
- `make verify`.

The full gate reported 1,092 Python tests passed, one documented structural skip, isolated Python
wheel/sdist coexistence passed, and every Go package passed vet and race testing. The new
`internal/ciusage` package passed under `go test -race ./...`.

A live CLI rehearsal in a fresh temporary runtime root proved:

| Probe | Observed result |
|---|---|
| First record | installed `ciusage_281a80764f2fbf9d` |
| Exact replay | idempotent, one stored receipt |
| Lower-bound billing | `cost_measurements_complete: false` |
| Lower-bound budget | `UNKNOWN` |
| Stored mode | `0600` |
| Read path | receipt ID and semantic validation reproduced |

Unit probes also construct and refuse:

- a required execution without a consumer;
- a reached search ceiling presented as complete evidence;
- an unknown execution classification;
- incomplete billing laundered through a lower-bound window;
- a self-consistent forged totals object;
- a self-consistent invalid budget state; and
- changed stored bytes under the same receipt identity.

## 6. What is not implemented

This candidate does not:

1. enumerate GitHub Actions runs or jobs;
2. obtain billing data from GitHub;
3. install a daily LaunchAgent or another durable scheduler;
4. define the read-only credential custodian;
5. publish APP-V0 checks;
6. operate Woodpecker or a `zeoci` executor;
7. change a ruleset or required context; or
8. retire any hosted workflow.

APP-V0 remains deliberately without Actions permission. Expanding that App merely to collect cost
data would couple delivery authority to observation and widen its credential floor. CI-C2-B must
choose and govern a separate read-only observer capability, then feed this unchanged kernel.

## 7. Exact-head review gate

Before integration, an independent reviewer must falsify at least:

1. a complete claim at an API ceiling;
2. a required row with no consumer;
3. an accepted/integrated generation without a full head;
4. duplicate provider run/job identity;
5. a lower-bound window producing a cost ratio or passing budget;
6. a receipt whose digest matches but whose totals do not match its rows;
7. changed bytes reusing a stored receipt identity;
8. a persisted receipt becoming admissible after tampering; and
9. any hidden provider call, APP-V0 permission expansion, scheduler, or authorization effect.

The reviewer must separately inspect the operator documentation and verify that it calls this
CI-C2's credential-free kernel rather than the completed daily observation system.

## 8. Next sequence

After exact-head acceptance and integration of PR #66:

1. define the CI-C2-B observer credential and repository allow-list;
2. build a read-only GitHub adapter with exhaustive pagination and explicit ceilings;
3. install a durable daily collection schedule with missed-run detection;
4. dogfood seven consecutive daily receipts;
5. compare classified execution cost with Brief 92's baseline; and only then
6. decide which remaining hosted work moves to isolated local CI.

LC0 and Woodpecker remain separate. Measurement can show what to move; it cannot declare a runner
safe, provide another executor, or replace APP-V0's delivery authorization.
