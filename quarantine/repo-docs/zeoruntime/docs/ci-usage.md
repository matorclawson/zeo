# Record CI usage locally

ZEO records what CI ran without treating CI as organizational authority. A budget alert never
turns a required check green, cancels a main certification, or authorizes a merge.

## What this first CI-C2 slice does

It accepts a provider-neutral JSON snapshot, validates every execution, aggregates it, computes
cost per accepted candidate and integrated change when cost evidence is complete, evaluates
budgets, and stores an append-only daily `CIUsageReceipt` below the runtime root.

It does **not** fetch GitHub by itself yet. APP-V0 deliberately has no Actions permission. Do not
add that permission or paste a token into the snapshot. A later read-only observation adapter must
be governed separately; the receipt kernel stays unchanged if GitHub is replaced.

## Five-minute local walkthrough

Build the Go binary:

```bash
make ci-usage-build
```

Copy the example somewhere you can edit. Set its window and timestamps to the UTC day you are
recording. `items_read` must equal the number of executions. If the API hit a search or pagination
ceiling, use `LOWER_BOUND`; it is invalid to claim `COMPLETE` while `search_ceiling_reached` is
true.

Record it into a disposable runtime root:

```bash
make ci-usage-record \
  CI_USAGE_ROOT=/tmp/zeo-ci-usage-demo \
  CI_USAGE_SNAPSHOT="$PWD/docs/examples/ci-usage-snapshot.json"
```

Read the day back:

```bash
make ci-usage-show \
  CI_USAGE_ROOT=/tmp/zeo-ci-usage-demo \
  CI_USAGE_DATE=2026-09-05
```

Running `record` twice with identical input is idempotent. Reusing a receipt identity with changed
bytes refuses. Files are stored under:

```text
<runtime-root>/ci/usage/YYYY-MM-DD/ciusage_<digest>.json
```

## Required classifications

Every execution is exactly one of:

- `REQUIRED`
- `SHADOW`
- `CANARY`
- `SUPERSEDED`
- `REHEARSAL`
- `RELEASE`
- `CONTINUOUS_OPERATION`

A `REQUIRED` row must name its downstream consumer. Candidate outcomes are `NONE`, `ACCEPTED`, or
`INTEGRATED`; the latter two require an exact candidate generation and 40-character head SHA.

## Honest billing fields

`billable_minutes` and `cost_micro_usd` are optional because run duration is not GitHub's billing
quantity. When either is absent, the receipt marks that measurement incomplete and does not invent
a cost ratio or a passing budget result. API ceilings likewise remain visible as `LOWER_BOUND`.

The receipt preserves the sorted budget policies as well as their derived results. On every write
and read, ZEO recomputes each result from those policies and the usage rows. A valid-looking
`WITHIN`, `EXCEEDED`, or `UNKNOWN` label is refused when it disagrees with that ground; omitted,
added, or re-scoped results are refused too.

## Next gated step

CI-C2-B supplies daily observations through a read-only, non-authorizing provider capability and
a durable scheduler. That capability may read runs, jobs, runner labels, billing quantities where
available, and candidate state. It may not publish checks, merge, change workflows, or execute a
business effect. Automatic GitHub Actions execution was retired by Operator direction on 2026-09-19. See [CI gate and publication](ci-gate.md); usage receipts do not replace its App-owned check.
