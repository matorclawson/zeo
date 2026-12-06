# Controlling contract and integration

sow: zeocontrolling-SOW-01. Implemented against supplied source
`3c07414e067e990e1243abd64ed5bc50f47f9682`, 31 October 2026.
The operator requested implementation of estimation, token visibility, German
controlling and enforcement tools. This adds a local policy evaluator; it does
not activate operational enforcement or supersede source owners.

## Ownership and five-record linkage

| Component | Responsibility |
|---|---|
| Agenda / authoritative work store | Work, phase, acceptance, dependencies, required date, calendar |
| Controlling | Budget interpretation, estimates, actual/plan comparison, cost attribution, policy decisions |
| Runtime / scheduler | Verify policy and budget authority; reserve resources; admit, dispatch, checkpoint and stop |
| Pomar | Measure/enforce worker resource limits and produce attempt receipts |
| ZEOconnect / provider | Credential scope, provider meters, actual spend and available spend controls |

The existing `zeo.phase-budget/v1` is embedded unchanged. Existing
`zeo.actual/v1-set` files are read through the existing budget reader. Stable
work_id, full phase_id, budget revision, reservation ref, attempt_id, source_id
and policy revision provide the joins. This release does not invent a second
execution queue or authoritative SOW database.

`zeo.controlling-input/v1` is an **export/projection**. It is not a work creation
API. Produce it from the owning services; retain their source references and
observation times. Copying a stale source now does not refresh its observation.
The complete executable example in `examples/controlling/input.json` documents
all fields. All keys are required; use null for unknown optional quantities and
empty arrays for known empty collections. Unknown fields, case aliases,
duplicate keys, invalid types, negative counters, future observations and
conflicting IDs are refused. Budgets retain their own validator.

## Estimation and scheduling

History compares exact `(class, profile)` cohorts; profile should include model,
tools and allocated resource configuration. Units must represent a meaningful,
linearly scalable work unit. Do not mix research, routine fixes and deployment
waiting into one cohort. The configured minimum is at least three samples;
this is a floor, not a claim that three samples are statistically sufficient.

Each accepted sample represents the **whole comparable phase**, including every
attempt/retry. Incomplete samples are excluded; failures and abandonments are
counted separately. Samples are not individual successful CI attempts cherry
picked from an unsuccessful job. Historical ranges are nearest-rank empirical
P50/P80/P95, not guaranteed completion probabilities. Sparse or noncomparable
history stays unknown. No model predicts useful effort from message count.

Compare an actor's active-effort estimate to the historical P80 for high values
and P50 for low values using the policy's explicit ratio. These are review
findings, not accusations or automatic time cuts. Queue delay, reviews, blocked
time and approvals must not be smuggled into active effort. Runtime determines
resource availability and Agenda carries the resulting schedule.

Remaining work is a sequence of observations in seconds and tokens, carrying
scope revision, evidence and one of the recovered sow-lint reason codes:
`AS-PLANNED`, `SCOPE-CHANGED`, `ESTIMATE-WRONG`, `BLOCKED-EXTERNAL`,
`DISCOVERED-WORK`. Compare only the same scope revision. Report the trend, never
an activity-derived completion percentage. Estimate at completion is measured
complete token usage plus fresh remaining tokens. Missing either leaves it
unknown. A held phase still retains its missed original deadline.

Conditional earliest serial finish requires an explicit reservation and start,
a fresh remaining-effort estimate, an active phase, and no blocker. It excludes
unmodelled interruptions/parallelism and never replaces the original due date
or owner-declared forecast.

## Token measurement

A usage record identifies a stable session, meter kind, provider, model,
request/counter ID, optional phase/attempt binding, activity and evidence.

- `request`: cumulative revisions for one request, not additive streaming deltas.
- `session_cumulative`: successive snapshots of the same whole-session meter.
  These replace one another; they are never summed or labelled request counts.

A source_id/revision may repeat identically. Conflicting duplicates, changed
attribution, regressing counters, incompatible source identities, and overlapping
request/session meters for the same provider/session are errors. A session
counter reset requires an explicit upstream reconciliation; silently treating
it as new consumption would double-count. The export retains canonical latest
observations; repeated reads do not multiply token use.

Input tokens exclude cache read/write tokens. Output includes provider-reported
output; reasoning is not added again. Unknown categories are null, explicit
zero is zero. `known_total` is a lower bound unless all fields and coverage are
complete. Token totals are integer and overflow-checked. Token budget comparison
uses exact rational comparison even beyond floating-point integer precision.
`subscription_token_balance` is never inferred from transcript usage.

### Native adapters

`usage import` reads one explicitly supplied JSONL file, at most 2 GiB and
64 MiB per line (raised from 256 MiB and 4 MiB on 31 Oct after a real 285 MB session file was refused). It emits only metadata; source content, tool text and credentials
are not exported or used to infer task identity.

Claude: assistant `message.id`, `message.model`, `message.usage` counters and
`stop_reason`. Repeated message IDs resolve by monotonically increasing
observations; missing stop or category remains incomplete.

Codex: rollout `event_msg` / `token_count` cumulative usage, explicit source
session/model binding. Cached input and cache writes are separated from input;
reasoning is not added to output. Older protocol missing cache writes defaults
that counter to zero. Total must reconcile with input plus output; synthetic
context-window counters, resets and ambiguous totals fail closed and require an
upstream normalized meter. Session model changes require a mixed label or a
proper per-model upstream export. These adapters are tested format profiles,
not a promise to understand every historical/provider variant.

Primary format references consulted 31 October 2026:
- https://raw.githubusercontent.com/openai/codex/main/codex-rs/protocol/src/protocol.rs
- https://platform.claude.com/docs/en/build-with-claude/prompt-caching

`--usage FILE` joins the metadata export into the projection. Its observation
must not be newer than the projection's source cutoff. Import warnings carry
through as coverage gaps. The effective projection and parsed actuals are
hashed separately in output; generator revision is included when built with
Go VCS metadata.

## Kostenrechnung

Three views remain independent:

- Kostenarten: `resource` (e.g. model tokens, VM time, storage) and valuation basis.
- Kostenstellen: stable responsibility centres, surviving actor replacement.
- Kostenträger: deliverables, including incomplete, failed and abandoned work.

Activities (implementation, review, coordination, retry, rework, recovery,
context, idle, other) are owner-supplied classifications. No idle or waste claim
is inferred from a quiet terminal. Failed/reworked attempts remain charged.

Money is supplied by Runtime/provider billing, not repriced here. Amounts are
integer currency micro-units. `billed` and `estimated_valuation` never combine;
there is no currency conversion. A source ID counts once; conflicting evidence
fails. Costs without mappings remain visible in an unallocated bucket.

Shared expenses require an explicit allocation reference and positive integer
shares totalling 1,000,000. Distribution conserves the original amount. Floor
rounding residuals are assigned in sorted centre/object order (at most one
micro-unit per row). Do not include the original invoice as an additional
expense after importing its allocated event. Provider export must assign the
same economic source identity to alternate representations.

Cost plans use fixed plus variable cost per integer unit. Output preserves:

1. Original plan = fixed + original quantity × standard unit cost.
2. Authorized plan = fixed + authorized quantity × standard unit cost.
3. Flexible plan = fixed + observed actual volume × standard unit cost.
4. Volume variance = flexible minus authorized plan.
5. Consumption variance = complete actual minus flexible plan.

A changed authorized quantity needs a change reference. Actual costs absent or
partially covered never become zero or a definitive variance. No causal
PRICE/MODEL_MIX decomposition is fabricated without separate quantity and rate
evidence. Cost-per-accepted-result is not derived by dividing an unrelated
organizational cost total by a count of successful PRs.

## Policy evaluator and safe integration

`control report` is an explanatory read; `control lint` supports local/CI
quality checks. `control check --phase-id ID` evaluates **one named phase**,
including global freshness/coverage gaps, and refuses fixtures/observe policies.
Only ready/running phases are eligible. A held, blocked, completed or abandoned
phase is not admitted accidentally. The full report remains visible while its
`decision_phase_id` makes the decision scope explicit.

Enforced budget exhaustion and the configured attempt allowance return deny.
Monitored/estimated overrun returns a finding; it does not silently become a
hard cap. Unknown enforced meters, stale source, missing scope, missing budget,
missing reservation or missing remaining work prevent a passing decision.
Retry allowance prevents another attempt; it is not a command to kill the
currently executing attempt. Admission/continuation distinctions must be
honoured by the Runtime caller.

Runtime integration must:

1. Obtain fresh observations and stable work/phase/attempt joins from authorities.
2. Verify policy authority, signed budget approval and exact revision/phase binding
   **outside this CLI**. `authority_verified` is always false here.
3. Evaluate for the requested phase. Treat exits 1/2/3/20 as non-admission.
4. Recheck reservations and atomically reserve/debit remaining allowances in its
   own store. Two callers must not spend the same remaining budget based on the
   same report. This evaluator is not an atomic reservation service.
5. Pass the resource envelope to Pomar/provider controls, meter actual usage and
   re-evaluate at checkpoints. Record the decision, input hashes and action receipt.
6. Surface exhausted/unknown/failed runs through Agenda and the App; do not rely
   on a live Controlling actor to notice them.

A configured enforced tag or an exit code alone is not proof of live enforcement.
No running ZEO services or credentials were changed by this source release.

## Known limits found in review on 31 October (not changed by this release)

- `--now` exists so fixtures and tests are reproducible. A caller wiring `control check` into admission must not pass it: `--now` equal to the projection's `observed_at` defeats the staleness rule. Actuals and usage files carry no time or hash binding to the input; Runtime must supply them from the same observation.
- The retry limit counts only attempt IDs that appear in usage or actuals; a dispatched attempt with neither is not counted. `max_attempts: 0` disables the rule.
- Exhausting a monitored or estimated limit is a warning, an enforced limit is a deny: this is the documented policy, not an oversight.
- A Codex line without `cache_write_input_tokens` is counted with cache writes of 0 (the older protocol has no such meter); that default is stated here, not measured.
- Findings carry the accountable `owner` of a phase. They are evidence for the Architect's allowances, not a ranking of seats; cohort `profile` should never name a single seat.

## Importer changes after council and reviewer reads of PR 49 (next PR)

- Member names are compared with the same Unicode simple folding that `encoding/json` uses (a long-s `input_tokenſ` is the same name as `input_tokens`); a repeated name or an alias of a field the importer reads, at the line top level, in the Claude `message` and `usage` objects and in the Codex `payload`, `info` and `total_token_usage` objects, refuses the import. Content under `message.content` or tool results is skipped and never examined, so a repeated name inside a tool result no longer refuses the import. The strict projection reader uses the same fold.
- Claude lines with model `<synthetic>` carry no billable request: when every counter is zero they are skipped and counted in a warning; a `<synthetic>` line with a nonzero counter is refused, not dropped.
- `control --usage FILE` reads at most 128 MiB; a larger file is refused by name (split it by session).
- `usage import --source-ref LABEL` sets the evidence label written into the export; without it the input file's base name is used. A directory path is never written.
