---
genre: principal-recon
project: zero-employee
scope: "fleet:github-actions-cost; runtime:local-ci-control-plane; delivery:APP-V0; host:matormini; operations:COK0"
created: 2026-09-05
updated: 2026-09-05
status: SPARRING_REVIEW_REQUESTED
authority: "Principal zep4 hard-byte and primary-source recon under Operator direction. This brief authorizes review and packet preparation only; it grants no workflow edit, ruleset change, runner registration, credential, dependency, install, deployment, merge, release, publication, or external-effect authority."
correlation_id: corr_ci_spend_census_20260905
org_provider_main: 1c3d3b246ae4b70e4a7ded65d2cc63a79f715f91
work_provider_main: c09813e4936c3c3d97b8398f3c9da9f4214671e6
supersedes_measurements: "brief 60 sections 1-3 only"
preserves_architecture: "briefs 48, 49, 59 and 60 sections 4-12 except where this dated delta is more specific"
related_programs: [CI-C0, LC0, APP-V0, COK0, Unit-2C, Unit-5, Unit-7, Unit-11]
---

# Principal recon — GitHub Actions spend census and local CI cutover

**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `SPARRING_REVIEW_REQUESTED`

## Outcome

The fleet is paying for three different things under the single label “GitHub Actions”:

1. required candidate verification that must continue until APP-V0 can project equivalent
   exact-head evidence;
2. duplicated or superseded verification that can be removed immediately without weakening
   the protected branch; and
3. recurring business operations, such as scheduled publication, that are not CI and belong
   in ZEO's governed continuous-operations path.

The immediate decision is therefore not “switch Actions off.” It is:

```text
CI-C1  remove provable duplication and obsolete generations now
CI-C2  make cost and evidence consumption measurable
LC0    install an isolated local execution plane behind APP-V0
LC1    shadow hosted and local results at exact candidate generations
LC2    move required contexts from GitHub Actions to APP-V0 one repository at a time
COK0   move recurring business loops out of CI without giving the CI engine effect authority
```

The existing engine decision stands: Woodpecker 3.18.x is the preferred execution plane only
if the already-required no-forge proof succeeds. Its built-in GitHub integration requires a
user OAuth application and explicitly does not support the fleet's GitHub App boundary.
APP-V0 remains the only GitHub-facing identity. If a narrow, stable no-forge adapter cannot be
proved, Buildbot is the fallback; the fleet does not weaken APP-V0 to preserve a product choice.

This recon raises urgency substantially. The Operator's new billing snapshot totals **$19.91**
month-to-date. At a purely linear five-day rate that is **$3.98/day** or **$119.46 per 30 days**.
Those are planning signals, not forecasts. The top two private repositories account for
**78.45%** of the supplied spend.

## 1. Evidence cutoff and method

The census was taken on 2026-09-05. It binds these provider heads:

| Repository | Exact `main` at observation |
|---|---|
| `org-zeroemployeeorg` | `1c3d3b246ae4b70e4a7ded65d2cc63a79f715f91` |
| `zero-employee` | `c09813e4936c3c3d97b8398f3c9da9f4214671e6` |
| `ducktyper` | `8456c73c60f2a17ec52460159a4c21e101967ea8` |
| `org-profrodai` | `33e2e5672287dcc4eba3233fb7dba53d694175a2` |
| `profrod-site` | `16403ed07ced412a5502cae9d24f1bb5d3eb85ed` |

The instrument enumerated Actions runs created on or after 2026-09-01, fetched every run's
jobs through the provider API, and calculated elapsed job time from `started_at` and
`completed_at`. It also grouped workflows by exact `head_sha`, event, conclusion and runner
label. Workflow files and branch rulesets were then read independently from their exact
provider heads.

Limits are explicit:

- the org corpus query reached GitHub's 1,000-run search ceiling, so its run count and elapsed
  minutes are lower bounds;
- elapsed job time is not billed time—GitHub rounds each job and applies runner-specific prices;
- skipped jobs were counted as jobs but not attributed a charge;
- the Operator's billing view is the ground for dollars because this credential cannot access
  the organization billing-usage endpoint; and
- no claim below treats a workflow name, green badge or elapsed-time estimate as proof of the
  predicate the workflow was intended to test.

## 2. Spend ground

The Operator supplied:

| Repository | Gross amount | Share of supplied total |
|---|---:|---:|
| `org-zeroemployeeorg` | $10.74 | 53.94% |
| `zero-employee` | $4.88 | 24.51% |
| `profrod-site` | $1.66 | 8.34% |
| `ducktyper` | $1.58 | 7.94% |
| `org-profrodai` | $0.52 | 2.61% |
| all other repositories | $0.53 | 2.66% |
| **Total** | **$19.91** | **100%** |

Brief 60 recorded $11.06 on 2026-09-04. The supplied views therefore increased by $8.85
between observations. The snapshots do not carry precise billing cutoff timestamps, so this
brief does not call that an exact 24-hour burn.

GitHub's current public baseline is $0.006 per minute for a standard two-core Linux runner and
$0.062 per minute for a standard macOS runner. Each job's partial minute is rounded upward.
That means a fleet of short duplicated jobs and a required macOS job on every candidate are
structurally expensive even when raw wall time looks small. The public rate table is a moving
upstream contract and must be checked again at cutover.

## 3. Actual run and elapsed-job census

### 3.1 Fleet totals since 2026-09-01

| Repository | Runs | Jobs | Elapsed job minutes | Skipped jobs | Commits with >1 workflow |
|---|---:|---:|---:|---:|---:|
| `org-zeroemployeeorg` | **1,000+** | 1,494 | **530.75+** | 494 | 492 |
| `zero-employee` | 133 | 321 | 211.37 | 76 | 56 |
| `profrod-site` | 140 | 140 | 199.85 | 0 | 57 |
| `ducktyper` | 146 | 146 | 176.88 | 0 | 19 |
| `org-profrodai` | 77 | 77 | 46.95 | 0 | 0 |
| **Measured floor** | **1,496+** | **2,178** | **1,165.80+** | **570** | **624** |

No repository reported a canceled job in the measured interval. That is consistent with the
workflow bytes: none of the general PR workflows declares a candidate-generation concurrency
policy. Superseded work is allowed to finish.

### 3.2 `org-zeroemployeeorg`: the main waste is two ordinary workflows

| Workflow | Runs | Jobs | Elapsed minutes | Events |
|---|---:|---:|---:|---|
| `zeo` | 495 | 495 | 419.82 | 417 PR, 78 push |
| `zeo-sow-ruling-gate` | 494 | 988 | 108.55 | 416 PR, 78 push |
| watchdog fixture | 11 | 11 | 2.38 | path-scoped |

At the exact head, both general workflows trigger on every pull request and push to `main`,
both check out full history, both install uv and `zero-employee`, and both run a CLI smoke.
The ordinary `zeo` job then performs the changed-file commit gate. The ordinary
`zeo-sow-ruling-gate` job only lists changed governance files and says verbatim that PR CI
“intentionally does not run per-file SOW/ruling validation.” Its genuinely deep job is already
restricted to explicit `workflow_dispatch`.

This is not independent verification. It is a second setup and a summary around a predicate the
first workflow already checks. Because short jobs round upward, 494 summary jobs may cost much
more than their 108.55 elapsed minutes suggest.

**Disposition:** preserve one required ordinary `zeo` workflow. Convert the deep corpus gate to
a manual/explicit or APP-V0-requested plan without an ordinary PR job. Do not touch the
path-filtered watchdog fixture.

### 3.3 `zero-employee`: macOS is necessary evidence, but not for every path forever

| Workflow | Runs | Jobs | Elapsed minutes | Material runner shape |
|---|---:|---:|---:|---|
| `CI` | 56 | 168 | 190.37 | 112 Ubuntu, 56 `macos-14` |
| `zeo` | 76 | 152 | 14.17 | Ubuntu plus skipped manual-deep jobs |
| dynamic task | 1 | 1 | 6.83 | one-off |

The CI file launches Python, Go and real Apple-Silicon launchd jobs on every PR and every push to
`main`. The macOS job runs `make go-unit1-gate-macos`; it is real platform evidence and must not
be deleted merely because it costs more. But running it for a documentation-only or unrelated
project path is not a durable end state.

The current ruleset requires all four contexts—`python`, `go`, `macos-unit1`, and `zeo`—from
GitHub Actions integration ID `15368`. A local executor emitting matching text names would not
satisfy that identity-bound rule. Until APP-V0 owns the contexts, path-filtering the whole
workflow risks leaving required checks pending and job-level “skips” risk laundering “not run”
into an accepted green.

**Disposition:** keep the current macOS evidence during the transition. LC0 must define a typed
`NOT_APPLICABLE` result whose path predicate is tested and which APP-V0, not YAML convention,
projects. Move macOS execution to the dedicated trusted local macOS executor only after that
contract and its refusal probes exist.

### 3.4 `profrod-site`: verification and hourly business execution are mixed

| Workflow | Runs | Elapsed minutes | Events |
|---|---:|---:|---|
| `verify` | 56 | 155.63 | 32 PR, 24 push |
| `zeo` | 56 | 13.25 | the same 32 PR, 24 push |
| `scheduled publication` | 28 | 30.97 | hourly schedule |

The protected branch requires only the GitHub-Actions-owned `verify` context. The parallel `zeo`
workflow is not required by the ruleset. Its own bytes first test for `claude-md/CLAUDE.md`; this
work repository does not carry the org corpus. It then exits successfully when no SOW/ruling
files changed. It is a candidate for removal after one exact changed-path census proves it has
no other consumer.

The publication workflow checks out the repository, provisions Node and runs `npm ci` before
deciding whether today contains a publishable article. Its decision script imports
`gray-matter`, so simply moving the existing step before dependency installation would break it.
The correct cure is not an unsafe YAML shuffle: compile or provision a small immutable decision
artifact, then move the hourly wake and authorized deployment effect to COK0. Woodpecker may
verify that artifact; it must not acquire publication authority.

### 3.5 `ducktyper`: hosted release runs became the debugger

| Workflow | Runs | Elapsed minutes | Result shape |
|---|---:|---:|---|
| `engine-release` | 14 | 98.60 | 12 failed, 2 succeeded |
| `zeo` | 125 | 65.45 | all succeeded |
| content lint | 7 | 12.83 | bounded |

The 14 release runs span seven tag pushes and seven manual dispatches. The failures are not proof
that the release gate is unnecessary: the workflow history records successive real environment,
tag, artifact-retention and private-asset problems. The defect is that expensive hosted release
runs were repeatedly used to discover conditions that should first have been rehearsed locally
against the exact tag in an equivalent container.

**Disposition:** keep the release predicate and evidence bundle. Require a local, exact-tag
release rehearsal receipt before either a tag push or re-attestation dispatch. A failed hosted
release opens one bounded repair generation; it does not license unbounded click-debugging.

### 3.6 `org-profrodai`: no duplicate workflow, but every candidate is still hosted

The repository ran 77 `zeo` jobs for 46.95 elapsed minutes: 70 PR events and seven pushes. It has
one workflow and its ruleset requires that exact GitHub-Actions-owned context. There is no
duplicate workflow to delete. It is a clean early LC1 shadow candidate after the zero-employee
control-plane canary because its gate is small and deterministic.

## 4. The protected-branch cutover constraint

Every inspected protected branch binds required checks to GitHub Actions integration ID `15368`:

| Repository | Required contexts |
|---|---|
| `org-zeroemployeeorg` | `zeo` |
| `zero-employee` | `python`, `go`, `macos-unit1`, `zeo` |
| `ducktyper` | `zeo` |
| `org-profrodai` | `zeo` |
| `profrod-site` | `verify` |

All five rulesets use strict required checks and have no bypass actor. Therefore:

- local success is not yet merge-admissible evidence;
- merely posting a context with the same name is insufficient;
- disabling hosted workflows before changing the ruleset would deadlock delivery; and
- changing the ruleset first would create a period with no required evidence.

The cutover must be one fenced transaction per repository:

```text
1. local exact-head run completes under the accepted plan
2. ZEO admits a signed VerificationReceipt
3. APP-V0 posts and re-fetches the App-owned check at that same head
4. negative controls prove wrong head/app/plan/executor/skip cannot satisfy it
5. Operator changes the ruleset from Actions-owned to App-owned context
6. a known-bad candidate is refused under the new rule
7. a known-good candidate passes and is integrated
8. hosted workflow moves to shadow/canary, then retires after the observation window
```

There is no interval in which both enforcement systems are absent. Rollback restores the old
required context and hosted workflow together; it never leaves a decorative green check.

## 5. APP-V0 has hands now, but production admission is still unproved

Briefs 48–60 correctly recorded that APP-V0 lacked a live provider client. That measurement is
stale. At `zero-employee` main `c09813e4936c3c3d97b8398f3c9da9f4214671e6`:

- `internal/delivery/github_client.go` contains the concrete bounded HTTP client;
- `cmd/zeo/delivery.go` exchanges a GitHub App installation token from Keychain;
- it re-fetches base, identities, touched paths and required checks;
- it emits and re-fetches exact-head delivery checks;
- it performs or reconciles an exact-SHA merge; and
- it persists post-merge certification.

Brief 84 records APP-V0 D/E's code path as complete while explicitly refusing to claim that the
production key, installation and App-owned ruleset contexts are live. That distinction governs
LC0: the interface is buildable now, but no hosted check is retired until the live App fixture and
ruleset transaction above pass.

## 6. Local execution topology

### 6.1 Current host ground

| Probe | Observation at 2026-09-05 cutoff |
|---|---|
| Woodpecker server/CLI | not installed |
| Buildbot | not installed |
| Colima profiles | only `coolify`, running, 4 CPU / 8 GiB / 100 GiB |
| Active Docker context | `colima-coolify` |
| Other context | `orbstack` also installed |
| Data volume | 460 GiB total, 335 GiB used, 88 GiB free, 80% used |

The production Coolify/Supabase profile is not spare CI capacity. No CI command may use an
implicit Docker context. LC0 remains blocked on a dedicated `zeoci` profile, explicit
`colima-zeoci` context, resource budget, cleanup policy and disk-pressure refusal. The 88 GiB
free observation is lower than the prior brief's 99 GiB and strengthens the cleanup requirement.

### 6.2 Required separation

```text
GitHub webhook/event
  -> APP-V0 verifies source identity and candidate generation
  -> provider-neutral VerificationRequest
  -> local queue
       Linux trusted-private jobs -> dedicated colima-zeoci container backend
       macOS trusted-native jobs  -> dedicated unprivileged macOS account/local backend
  -> immutable logs/artifacts/result digest
  -> signed VerificationReceipt
  -> APP-V0 re-fetches and projects the result to GitHub
```

The Woodpecker local backend executes directly as the agent user with no isolation; upstream
warns it can expose agent configuration and secrets. It is therefore limited to allow-listed,
trusted private commits under a dedicated unprivileged account. Public pull requests and
untrusted pipeline changes remain on isolated hosted runners unless a separate disposable
sandbox is proven.

Woodpecker's built-in GitHub forge is prohibited here. Upstream 3.18.x requires a GitHub OAuth2
application, operates with user forge permissions, and warns that a GitHub App does not work
correctly. LC0-P0 must prove one of:

1. APP-V0 drives Woodpecker through a narrow provider-neutral API/addon without giving
   Woodpecker GitHub credentials; or
2. Buildbot receives the same request and emits the same receipt with a smaller, more stable
   seam.

The executor is replaceable. `VerificationRequest` and `VerificationReceipt` are ZEO contracts.

## 7. Continuous integration is not continuous operation

CI answers: “Do these exact candidate bytes satisfy the declared verification plan?”

Continuous operation answers: “Is a governed business loop due, and is its bounded effect
authorized now?” Examples include scheduled publication, bookkeeping reconciliation, meeting
follow-up and cohort outreach. These require clocks, business state, idempotency, capability
leases, effect receipts and reconciliation after ambiguity. A green build does not authorize
them.

Woodpecker may execute a pure verification command used by either lane. It does not own either
lane's authority:

```text
candidate change -> CI controller -> VerificationReceipt
business clock   -> COK0 scheduler -> WorkPacket/effect authorization -> EffectReceipt
```

This is the boundary that lets Lucy and David run permanent company functions without turning a
CI server into an unreviewed employee with credentials.

## 8. Executable packet sequence

### CI-C1 — immediate hosted containment

1. On `org-zeroemployeeorg`, remove the ordinary PR/push job from
   `zeo-sow-ruling-gate`; preserve its explicit deep-dispatch capability.
2. Add per-workflow, per-PR concurrency that cancels superseded PR generations. Give non-PR
   events a unique run key so protected-main certification is never canceled as collateral.
3. Keep draft PRs runner-free until they are marked ready, while ensuring the required check is
   produced when they enter review.
4. On `profrod-site`, prove whether `zeo` consumed any changed governance path in the measured
   period. Retire it only if the complete census is empty and no ruleset/downstream consumer
   exists.
5. Add the exact-tag local rehearsal requirement to DuckTyper's release admission. Do not weaken
   the release checks or silently remove either tag or re-attestation semantics.
6. Do not path-skip `zero-employee`'s required macOS check until typed APP-V0
   `NOT_APPLICABLE` admission exists.

### CI-C2 — measurement

1. Persist a daily `CIUsageReceipt` by repository, workflow, job, runner SKU, event, conclusion,
   rounded billable quantity where available, candidate generation and downstream consumer.
2. Record the API's pagination/search ceiling and mark partial censuses `LOWER_BOUND`.
3. Add budgets and alerts; never let a budget silently turn a required check green or suppress a
   required main certification.
4. Report cost per accepted candidate and cost per integrated change, not only total runs.
5. Classify every execution as `REQUIRED`, `SHADOW`, `CANARY`, `SUPERSEDED`, `REHEARSAL`,
   `RELEASE`, or `CONTINUOUS_OPERATION`.

### LC0/LC1 — isolated local shadow

1. Provision the dedicated `zeoci` Colima profile and macOS service account; refuse the
   `coolify`, default and OrbStack contexts.
2. Run the Woodpecker-no-forge versus Buildbot P0 using identical ZEO requests and receipts.
3. Implement the provider-neutral queue, signed receipt and artifact-retention contract.
4. Shadow `org-profrodai`, then `org-zeroemployeeorg`, then Linux portions of
   `zero-employee`; compare results and durations against hosted runs at identical heads.
5. Add the trusted macOS executor only after local-backend escape, secret, cleanup and
   cancellation probes pass.
6. Run known-bad controls before every positive equivalence claim.

### LC2 — repository-by-repository cutover

Cut over in this order:

1. `org-profrodai`—single small deterministic gate;
2. `org-zeroemployeeorg`—largest spend, after duplicate removal has stabilized;
3. `zero-employee` Linux contexts, then macOS context;
4. `profrod-site` verification; and
5. DuckTyper ordinary CI, with release/public-untrusted policy handled separately.

Each repository gets its own ruleset transaction and rollback proof. Disjoint repositories do
not create a second executor or authorize hidden parallelism.

## 9. Acceptance and refusal probes

CI-C1:

1. One org PR generation creates one ordinary governance job, not two.
2. The retained job fails on a known-bad changed SOW/ruling before it passes the known-good
   control.
3. The manual deep corpus gate remains invocable and fails on an injected collision.
4. Two rapid commits to one PR cancel the older PR run; neither protected-main run is canceled.
5. A draft PR consumes no runner and produces its required check after `ready_for_review`.
6. Removing `profrod-site` `zeo` is refused if any measured head used it for a material path or a
   downstream consumer names it.
7. A failed DuckTyper hosted release without a matching local rehearsal receipt refuses another
   dispatch rather than weakening the predicate.

LC0/LC1:

8. A job aimed at `colima-coolify`, `default` or `orbstack` refuses before creating a container.
9. Disk below the accepted floor refuses admission and does not evict another project's data.
10. A public-fork or untrusted pipeline change never reaches the local macOS backend.
11. Wrong repository, head, base, plan, executor, toolchain or expired/replayed receipt is
    rejected by APP-V0.
12. A locally forged green result without the executor signature cannot create an App-owned
    check.
13. Cancellation produces `SUPERSEDED`, never success, and cleanup removes only positively
    owned workspace/cache objects.
14. Hosted and local gates are each demonstrated red on the same known-bad fixture before
    equivalence is claimed on the known-good fixture.
15. The macOS `NOT_APPLICABLE` path is tested both ways; an affected path cannot escape the real
    native gate.

LC2/COK0:

16. The old Actions-owned required context remains enforced until the App-owned check has been
    created, re-fetched and falsification-tested.
17. The cutover's known-bad PR cannot merge; the known-good exact head can.
18. Rolling back restores hosted enforcement without an unguarded interval.
19. A CI success cannot invoke publication, email, calendar, Notion or any other business effect.
20. A COK0 publication retry proves prior-effect reconciliation before sending another request.

## 10. Cost and operational targets

Within seven days of CI-C1 integration:

- ordinary org governance jobs per qualifying PR generation fall from two to one;
- obsolete PR generations are canceled automatically;
- `profrod-site` no-op governance and publication executions have an explicit disposition;
- release debugging is measured separately from release certification; and
- every remaining hosted workflow names the downstream gate that consumes it.

Within the first LC1 shadow window:

- local and hosted result equivalence is measured at exact heads;
- local median queue-to-result time is below hosted median for the same plan;
- no CI job enters the production Coolify VM;
- no Woodpecker GitHub OAuth credential exists; and
- a daily cost receipt makes the billing slope visible before the Operator opens GitHub.

The target remains below **$1/day** of hosted Actions for the private fleet after cutover, with
hosted use retained only for public/untrusted work, bounded canaries, and a documented fallback.
The target is not achieved by suppressing evidence: a required expensive check either moves to a
trusted local equivalent or stays hosted.

## 11. Primary sources checked

Moving upstream claims were checked on 2026-09-05:

- GitHub Actions billing and included usage:
  <https://docs.github.com/en/billing/concepts/product-billing/github-actions>
- GitHub hosted-runner prices and per-job rounding:
  <https://docs.github.com/en/billing/reference/actions-runner-pricing>
- GitHub workflow concurrency and cancellation:
  <https://docs.github.com/en/actions/how-tos/write-workflows/choose-when-workflows-run/control-workflow-concurrency>
- Woodpecker 3.18.x GitHub forge requirements and GitHub App warning:
  <https://woodpecker-ci.org/docs/administration/configuration/forges/github>
- Woodpecker server forge/user permission model:
  <https://woodpecker-ci.org/docs/administration/configuration/server>
- Woodpecker local backend isolation warning:
  <https://woodpecker-ci.org/docs/administration/configuration/backends/local>
- Woodpecker forge/addon support status:
  <https://woodpecker-ci.org/docs/administration/configuration/forges/overview>

These sources inform implementation. The exact repository bytes and provider rulesets above are
the ground for what this fleet is doing now.

## 12. Immediate disposition

1. Sparring attacks the measurements, the claim that the org's second ordinary workflow is
   redundant, the ruleset transition, the Woodpecker no-forge boundary and the COK0 separation.
2. After exact-head co-sign, Master prepares **CI-C1** as the first bounded packet. It does not
   wait for local CI because subtracting duplicate hosted work adds no credential or effect.
3. In parallel only if another explicitly seated executor exists, Principal prepares the LC0
   contract delta against current APP-V0 D/E bytes. Disjoint paths alone do not invent capacity.
4. No one installs Woodpecker, creates OAuth credentials, changes a required context, touches
   `colima-coolify`, or disables a required macOS check under this brief.
5. The Operator receives one future credential/settings request: the fenced App-owned ruleset
   cutover after the live fixture passes—not a sequence of workflow merge clicks.

## 13. Evidence limits and self-grade

This brief proves the workflow/ruleset shapes at five exact provider heads, a dated lower-bound
run/job census, current host substrate state, and the existence of APP-V0's concrete provider
path. It does not prove exact billed minutes by SKU, future cost, local executor equivalence,
production App credential custody, a live App installation, or a safe Woodpecker adapter.

Those unknowns are gates, not implied successes. No repository, provider setting, host service or
credential was mutated during recon.

`zeo --commit-check` was run against this file before filing. It returned zero failures but
explicitly skipped the `principal-recon` genre because that genre has no grader. Therefore the
green command is transport evidence only; it is not a mechanical content grade. The exact-head
Sparring review requested above remains the substantive floor.
