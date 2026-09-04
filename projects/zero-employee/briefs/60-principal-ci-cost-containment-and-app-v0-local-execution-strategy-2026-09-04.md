---
genre: principal-recon
project: zero-employee
scope: "fleet:ci-cost-containment; runtime:local-ci-control-plane; delivery:APP-V0; host:matormini"
created: 2026-09-04
updated: 2026-09-04
status: SPARRING_REVIEW_REQUESTED
authority: "Principal zep4 hard-byte and primary-source recon under Operator direction. This brief authorizes review and sequencing only; it grants no workflow edit, ruleset change, runner registration, credential, dependency, install, deployment, merge, or external-effect authority."
correlation_id: corr_ci_cost_containment
org_provider_main: 941cd0eb4aef3d3710b96ced3c7823e5c8a4565d
work_provider_main: c0732cea5ade754fe7abc07e604cedd185503c1d
supersedes: "none; narrows the immediate operating sequence under briefs 48 and 49"
related_programs: [APP-V0, LC0, Unit-2C, Unit-5, Unit-7, Unit-11, COK0]
---

# Principal brief — contain CI cost now, then move execution behind APP-V0

**Created:** 2026-09-04 · **Last-updated:** 2026-09-04 · **Status:** `SPARRING_REVIEW_REQUESTED`

## Outcome

The current GitHub Actions spend is not yet evidence that the fleet needs more compute.
It is evidence that the fleet is asking hosted runners the same questions too often.

The immediate plan is:

1. consolidate duplicate governance workflows in `org-zeroemployeeorg`;
2. run hosted gates once per frozen review candidate rather than on every exploratory
   update;
3. cancel obsolete in-flight runs deterministically;
4. retain only checks whose result changes admission, review, integration or recovery;
5. finish APP-V0 D/E before connecting a local CI provider to GitHub;
6. shadow local execution against hosted Actions and prove equivalence and failure
   behavior; and
7. migrate private repositories one by one, keeping hosted execution for public,
   untrusted contributions and a bounded transitional canary.

Woodpecker remains the preferred local executor only if its no-forge seam survives the
LC0-P0 comparison required by brief 49. APP-V0 remains the only GitHub-facing control
plane. If Woodpecker requires a broad GitHub OAuth identity or an unsafe adapter, use
Buildbot rather than weaken APP-V0.

This brief creates two distinct packets:

- **CI-C0 — cost containment:** remove duplication and control trigger cadence using the
  existing hosted provider. This may be implemented before APP-V0 D/E because it reduces
  existing behavior and adds no provider credential.
- **LC0 — local execution:** the already-defined APP-V0-backed Woodpecker/Buildbot
  program. It remains gated behind APP-V0 D/E.

## 1. Operator cost ground

The Operator supplied this four-day GitHub billing view:

| Repository | Gross amount |
|---|---:|
| `org-zeroemployeeorg` | $7.98 |
| `ducktyper` | $1.22 |
| `zero-employee` | $0.83 |
| `org-profrodai` | $0.49 |
| `profrod-site` | $0.47 |
| all other repositories | $0.07 |
| **Total** | **$11.06** |

The billing snapshot is Operator evidence. This seat did not independently retrieve a
billing export, so it does not attribute every cent to a particular job. A linear
projection is approximately $2.77/day or $83 per 30-day month; that projection is a
planning signal, not a forecast of future workload.

`org-zeroemployeeorg` accounts for about 72.2% of the supplied gross amount. It is the
first optimization target.

## 2. Workflow-run census

Observed through the GitHub Actions API on 2026-09-04 for runs created on or after
2026-08-31. All five repositories report `PRIVATE` through the repository API.

### 2.1 Totals

| Repository | Runs | Material breakdown |
|---|---:|---|
| `org-zeroemployeeorg` | 1,000 | 497 `zeo`; 497 `zeo-sow-ruling-gate`; 6 watchdog fixtures |
| `ducktyper` | 125 | 107 `zeo`; 7 content lint; 11 failed release runs |
| `zero-employee` | 75 | 44 `zeo`; 27 CI; 2 publish; 2 dependency graph |
| `org-profrodai` | 79 | 79 `zeo` |
| `profrod-site` | 55 | 23 scheduled publication; 16 `zeo`; 16 verify |
| **Total** | **1,334** | |

The earlier inline estimate of “approximately 998” org runs is corrected here: the
complete count is exactly 1,000. The two governance workflows contribute 994 of them.

### 2.2 The dominant duplication

At org main `941cd0eb4aef3d3710b96ced3c7823e5c8a4565d`:

- `.github/workflows/zeo.yml` triggers on every pull-request update and every push to
  `main`, installs uv and `zero-employee`, and runs the changed-governance commit check.
- `.github/workflows/zeo-sow-ruling-gate.yml` triggers on the same events, installs the
  same tools, but its ordinary job explicitly says it does not perform per-file SOW or
  ruling validation. Its deep job runs only through explicit dispatch.
- Neither workflow declares a concurrency group or `cancel-in-progress` policy.
- `seat-watchdog-fixtures.yml` is path-filtered and accounts for only six runs. Its
  trigger shape is proportionate and is not the cost problem.

The two general workflows ran 397 times each for pull requests and 100 times each for
pushes. Every qualifying event therefore creates two Linux jobs with overlapping setup
and partially overlapping purpose.

Retiring one duplicate would remove 497 of 1,000 org runs—49.7% of the run count. Exact
dollar savings require the billing usage export because run duration and rate, not run
count alone, determine cost. Given the similar Linux setup paths, a provisional savings
range of $3-$4 per four days is reasonable enough to prioritize but must be replaced by
measured post-change evidence.

### 2.3 Other visible inefficiencies

- Each merge causes new push-to-main runs even when the reviewed head already passed.
  Post-merge certification is valuable, but it should be one deliberate check rather
  than the whole pre-merge suite repeated through two workflows.
- Every push to an open PR triggers checks, including intermediate correction and
  merge-update heads that are not yet frozen review candidates.
- The fleet has no shared concurrency convention, so superseded heads may continue to
  consume runner time.
- `profrod-site` uses Actions scheduling for 23 publication runs. Scheduling and
  deployment must be reviewed separately: a recurring business operation belongs to
  COK0, while a deterministic publication executor belongs behind an authorized effect.
  Moving a cron merely to save money would not settle that authority boundary.
- `ducktyper` shows eleven failed release-workflow executions. Failure can be legitimate
  evidence, but repeated release attempts need classification before any trigger is
  weakened.

## 3. Provider facts and limits

Primary-source facts observed 2026-09-04:

1. GitHub says standard hosted execution is free for public repositories and self-hosted
   runners, while private repositories consume included minutes and then bill by runner
   processing time.
2. GitHub currently lists baseline hosted prices by runner type, with macOS materially
   more expensive than Linux. The Operator billing view, not a hand calculation from the
   public price table, remains the ground for this fleet's accrued amount.
3. GitHub workflow filters can restrict branches and paths. Multiple triggering events
   can create multiple workflow runs.
4. GitHub concurrency groups allow one current run per key, and
   `cancel-in-progress: true` cancels an obsolete running member when a newer member of
   the group starts.
5. Woodpecker is Apache-2.0 licensed. Its server coordinates workflows; agents execute
   them through Docker, Kubernetes or local backends; SQLite is the default database.
6. Woodpecker's standard Docker Compose GitHub example requires a forge OAuth App and
   mounts the Docker socket into the agent. Both facts are unacceptable as an unexamined
   production topology for this fleet.

Sources:

- GitHub Actions billing:
  <https://docs.github.com/en/billing/concepts/product-billing/github-actions>
- GitHub workflow triggers, filters and concurrency:
  <https://docs.github.com/en/actions/reference/workflows-and-actions/workflow-syntax>
- Woodpecker architecture:
  <https://woodpecker-ci.org/docs/next/administration/general>
- Woodpecker Docker Compose deployment:
  <https://woodpecker-ci.org/docs/administration/installation/docker-compose>
- Woodpecker upstream and license:
  <https://github.com/woodpecker-ci/woodpecker>

These are moving upstream contracts and must be rechecked at implementation time.

## 4. Fleet CI policy

### 4.1 A CI run must have one governed purpose

Every required workflow declares:

```text
plan_id and owner
repository and path scope
event and candidate state that trigger it
canonical local command
environment/trust class
maximum duration and concurrency key
evidence consumed by which downstream gate
failure and infrastructure classifications
retirement condition
```

A workflow that cannot name a downstream consumer is informational and cannot be
required. A second workflow that answers the same predicate is a duplicate unless it is
explicitly an independent canary on a different substrate.

### 4.2 Candidate generations

The desired cadence is:

```text
draft work and correction pushes
  -> local fast feedback only

frozen review candidate
  -> one complete exact-head CI generation

head changes after review
  -> prior generation becomes historical
  -> one new exact-head generation after the candidate is frozen again

protected-main integration
  -> one post-merge certification generation
```

CI evidence always binds repository, head, base or tested merge candidate, plan version,
toolchain, executor and complete result. A green badge at another generation cannot
transfer itself.

### 4.3 Repository classes

| Class | Target policy |
|---|---|
| Private org corpus | Local deterministic governance gate once per frozen candidate; one post-merge integrity check |
| Private Go/Python runtime | Local `make verify` against exact candidate; hosted canary until equivalence is proven |
| Private Swift/macOS app | Dedicated unprivileged matormini account and local macOS executor; no public-fork workload |
| Public open-source repository | Standard GitHub-hosted runner may remain because it is free and isolates untrusted contributions from matormini |
| Production deployment | Separate delivery authorization and effect receipt; CI green never deploys by implication |
| Recurring business work | COK0 obligation/occurrence/reconciliation; never CI cron as authority |

### 4.4 No generic GitHub self-hosted runner as the target

A GitHub self-hosted runner could reduce billed minutes, but it would keep GitHub as the
execution control plane and bring a provider runner credential plus arbitrary workflow
execution onto local infrastructure. It therefore does not solve the architectural
problem APP-V0 and brief 49 define.

It may be evaluated only as a time-bounded emergency bridge inside the same dedicated
`colima-zeoci` isolation and trust restrictions as LC0. It is not the default plan and
cannot touch the Coolify profile, OrbStack, production volumes, personal GitHub config,
or the macOS operator account.

## 5. CI-C0 — immediate cost-containment packet

### 5.1 Scope

CI-C0 is a narrow org-repository change. It does not install Woodpecker, implement
APP-V0, change business workflow semantics or migrate other repositories.

Required design:

1. Select one canonical required org-governance check.
2. Preserve the actual changed-governance validation from `zeo.yml`.
3. Preserve append-only delete/rename refusal.
4. Preserve separately invokable corpus-deep validation without running it on every PR.
5. Retire the ordinary duplicate workflow only after the repository ruleset points to
   the surviving check.
6. Add per-PR/head concurrency and cancel superseded in-progress runs.
7. Define the review-ready trigger transition. Until APP-V0 can issue it, use the
   smallest provider-side bootstrap that binds the exact head and is reversible.
8. Keep one post-merge integrity check with a narrower plan than the pre-merge job.
9. Record run count, runner time and gross amount for seven days before and after.

The ruleset change and workflow retirement must be one fenced transition: there must be
no interval with no required governance check, and no interval requiring a context that
can no longer be emitted.

### 5.2 What CI-C0 does not do

- It does not weaken validation to achieve savings.
- It does not skip review heads based on filename heuristics alone.
- It does not infer that a successful workflow graded an ungraded document genre.
- It does not remove post-merge certification without a replacement.
- It does not move production publication schedules.
- It does not register any local or self-hosted runner.
- It does not change other projects' workflows in the same packet.

### 5.3 Expected result

The first target is at least a 45% reduction in `org-zeroemployeeorg` hosted run count
without reducing the set of predicates enforced on a frozen candidate. This is below the
mechanical 49.7% duplicate ceiling to avoid promising perfect proportionality.

The second target is a measured fleet hosted cost below $1/day before LC0 migration. If
that cannot be achieved through trigger and duplication repair, the evidence informs LC0
priority; it does not authorize a rushed runner deployment.

## 6. LC0 — APP-V0-backed local execution

Briefs 48 and 49 remain governing. The target is:

```text
GitHub event
    |
    v
APP-V0 concrete provider boundary
  verifies repository, event, head, base and candidate generation
    |
    v
provider-neutral VerificationRequest
    |
    v
Woodpecker candidate or Buildbot fallback
  Linux: dedicated colima-zeoci VM and context
  macOS: dedicated unprivileged zeoci account
    |
    v
digest-bound VerificationReceipt and retained logs
    |
    v
APP-V0 re-fetches, verifies and projects App-owned check runs
```

### 6.1 Isolation

- `colima-zeoci` is a separately named profile with explicit CPU, memory and disk limits.
- `colima-coolify`, OrbStack and the default Docker context are refusal targets.
- Worker startup proves its expected context and refuses any other context.
- Linux workers receive no host Docker socket beyond the dedicated CI VM boundary.
- The macOS worker uses a dedicated local account, dedicated workspace roots and no
  Operator keychain or interactive session.
- Caches are accelerators, never evidence; lockfiles and exact toolchain identities remain
  authoritative.
- Workspaces are fresh, fenced and conservatively retired after durable receipts.

### 6.2 Credential boundary

- No Woodpecker GitHub OAuth App.
- No personal Master, Sparring, Principal or Operator token.
- APP-V0 validates webhooks and owns short-lived, down-scoped GitHub App tokens.
- The local executor receives only the bounded candidate material and callback capability
  required for that run.
- A forged local success cannot make APP-V0 emit an accepted check without matching
  request, head, plan, executor identity and digest.

### 6.3 Engine decision

Woodpecker wins LC0-P0 only if a small, maintained no-forge adapter can:

1. accept an APP-V0-originated request without holding the App private key;
2. execute and expose immutable-enough run evidence for independent re-fetch;
3. refuse undeclared repositories, refs, secrets and worker classes;
4. support the Linux/macOS split without routing untrusted work to macOS; and
5. recover from server/agent restart without laundering a lost run as success.

If not, Buildbot becomes the implementation candidate. Engine preference never outranks
credential and evidence boundaries.

## 7. Migration sequence

```text
CI-C0-G0  Sparring review of this brief and exact run census
CI-C0-A   One org workflow and one required context designed
CI-C0-B   Ruleset + workflow transition executed as one fenced change
CI-C0-C   Seven-day cost, run-count and predicate-equivalence receipt

APP-V0-D  Concrete provider client and SHA-fenced merge effect
APP-V0-E  Packaging, installation, custody and live end-to-end fixture

LC0-P0    Woodpecker no-forge seam versus Buildbot comparison
LC0-P1    Dedicated colima-zeoci and macOS account isolation
LC0-P2    Shadow zero-employee verification; hosted Actions still authoritative
LC0-P3    Failure-injection and byte-equivalence battery
LC0-P4    One repository changes required context to APP-V0 projection
LC0-P5    Repository-by-repository migration and hosted-canary retirement
```

CI-C0 does not wait for APP-V0 because it removes an existing duplicate without creating
a new provider boundary. LC0 does wait.

## 8. Acceptance probes

Every refusal probe is first demonstrated against a known-bad control.

### CI-C0

1. A frozen org candidate runs one ordinary governance workflow, not two.
2. The surviving workflow rejects a changed invalid SOW/ruling that the current `zeo.yml`
   rejects.
3. The surviving workflow rejects SOW/ruling deletion and rename.
4. A document genre the linter skips remains visibly skipped; CI cannot report it graded.
5. Two quick pushes to one PR cancel the superseded generation and retain the newest.
6. Two different PRs do not cancel one another.
7. A merge-update invalidates the prior exact-head generation.
8. A direct push to main cannot escape the one post-merge integrity check.
9. During ruleset transition, at least one live required context is always emit-able.
10. After transition, no deleted workflow context remains required.
11. Deep corpus validation remains explicitly runnable and its receipt names its larger
    scope.
12. Seven-day measurements report run count, runner time, failures, cancellations, gross
    amount and any predicate lost or added.

### LC0

13. A worker refuses when Docker context is `colima-coolify`, `orbstack` or `default`.
14. Public-fork and untrusted code cannot select the local macOS worker.
15. No worker can read an Operator, Master, Sparring or Principal GitHub credential.
16. Woodpecker/Buildbot holds no GitHub OAuth credential or App private key.
17. APP-V0 rejects a receipt for the wrong repository, head, base, plan or executor.
18. APP-V0 rejects a replayed receipt from an earlier candidate generation.
19. Cached dependencies altered after lockfile resolution cannot become admissible
    evidence.
20. Worker crash leaves the run failed or indeterminate, never successful.
21. Server restart reconstructs or honestly loses execution state without changing ZEO
    authority.
22. Hosted and local executions agree on a green fixture and each known-red fixture.
23. A local false green is caught by the hosted canary before provider migration.
24. A hosted/provider outage does not turn absent CI evidence into acceptance.
25. Post-merge certification binds the actual integrated tree, not merely the reviewed
    branch head.
26. Workspace cleanup occurs only after remote preservation and receipt durability.
27. Disk pressure refuses new work before damaging Coolify or another project.
28. A malicious workflow cannot mount production volumes or the host Docker socket.
29. macOS execution proves dedicated account, workspace and keychain boundaries.
30. Disabling the local provider leaves GitHub source and ZEO authority records intact.

## 9. Cost and service objectives

The objectives are deliberately layered:

| Gate | Objective |
|---|---|
| CI-C0 | Reduce org hosted run count by at least 45% with predicate equivalence |
| Seven-day fleet follow-up | Bring hosted gross run cost below $1/day or explain exact residual owners |
| LC0 shadow | Local result available within the same review window as hosted result |
| LC0 migration | Routine private Linux and macOS verification incurs no hosted-runner charge |
| Reliability | No missed required candidate, no false acceptance and no cross-project host impact |

Cost is not allowed to weaken a safety predicate. The correct optimization is to run the
right proof once, not to stop proving the thing that matters.

## 10. Questions for Sparring

1. Do `zeo.yml` and `zeo-sow-ruling-gate.yml` contain any non-overlapping ordinary-PR
   predicate that prevents consolidation?
2. Is a 45% org-run reduction a truthful target given the measured 49.7% duplicate
   ceiling?
3. What exact bootstrap should mark a candidate review-ready before APP-V0 can emit that
   transition?
4. Does removing ordinary push cadence lose any post-merge proof not restored by the
   proposed narrow certification?
5. Can the ruleset/workflow transition be made fail-closed as one operation?
6. Does CI-C0 improperly jump ahead of APP-V0 or is its subtractive scope genuinely
   independent?
7. Which local-execution probe still permits code from one project to affect another?
8. Is the hosted canary retirement rule strong enough to catch substrate-correlated false
   greens?
9. Which failed DuckTyper release runs and profrod-site scheduled runs require separate
   packets rather than fleet-wide trigger rules?

## 11. Immediate disposition

1. File this brief in the governed corpus and request exact-head Sparring review.
2. Do not edit workflows or rulesets until that verdict is disposed.
3. If accepted, Master prepares one CI-C0 SOW limited to the org repository and one
   explicit ruleset transition plan.
4. Preserve the existing runtime frontier and APP-V0 D/E sequence.
5. Do not install Woodpecker, register a runner, create a GitHub OAuth App, mint a token,
   or touch Docker/Colima under this brief.
6. After CI-C0, file a seven-day receipt before generalizing changes to another repo.

## 12. Evidence limits and self-lint

This brief proves the repository visibility, workflow definitions and Actions run counts
observed through the GitHub API at the stated time. It records the Operator's cost table
without claiming independent billing-export verification. It does not prove billed time
per job, future cost, local-provider suitability, a safe adapter, APP-V0 D/E, or any
unbuilt acceptance probe.

The primary-source descriptions are observations of moving upstream documentation and
must be rechecked at implementation time.

If `sow-lint` reports `principal-recon` as ungraded, a successful workflow proves only
that the linter ran. It does not substitute for exact-head Sparring review.
