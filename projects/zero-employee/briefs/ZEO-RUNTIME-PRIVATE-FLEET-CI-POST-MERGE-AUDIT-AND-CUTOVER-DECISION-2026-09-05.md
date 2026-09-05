---
genre: principal-recon
project: zero-employee
scope: "program:CI-C1-C2-LC0; fleet:rodriveracom-private-repositories; decision:hosted-cost-containment-and-local-cutover"
created: 2026-09-05
updated: 2026-09-05
status: SPARRING_REVIEW_REQUESTED
authority: "Operator-directed post-merge verification of CI optimization across the private rodriveracom fleet and a grounded next-step decision. This brief authorizes exact-head review only; it grants no merge, ruleset, credential, runner registration, server purchase, scheduler, hosted-check retirement, or provider-permission authority."
correlation_id: corr_ci_spend_census_20260905
predecessor: projects/zero-employee/briefs/101-principal-fleet-github-actions-cost-containment-implementation-record-2026-09-05.md
---

# Principal post-merge audit — private fleet CI and the fastest safe local cutover

**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `SPARRING_REVIEW_REQUESTED`

## Outcome

CI-C1 is materially landed but is not fleet-complete. Five optimization candidates reached their
default branches. Two remain open: org PR #506 carries the path-scoped seat-watchdog optimization
and this record; DuckTyper Assets PR #3 carries its verify-workflow optimization. Three named
private repositories have no active Actions workflow and therefore need no synthetic workflow.
The listed `zeo-site` cannot be reached under the identity shown by the Operator or by its stale
local remote, so its current provider state is `UNKNOWN`, never “optimized”.

The current month-to-date dashboard total is USD 22.76 across the displayed buckets. It is a
cumulative meter: merging CI-C1 cannot refund prior executions, and each CI-C1 pull request plus
protected-main integration itself generated one final pair of runs. The next useful observation is
the slope after the changes, not whether the cumulative number falls.

The largest remaining avoidable charge is structurally clear before another census: the runtime
runs one GitHub-hosted Apple Silicon job on every non-draft pull-request generation and every main
integration. GitHub's current standard rates are USD 0.062 per macOS minute and USD 0.006 per Linux
minute, and partial job-minutes round upward. The native job is valuable evidence and must not be
deleted merely because it is expensive. Move its execution to an isolated native executor while
preserving the exact required context.

Adopt a two-stage cutover:

1. **Emergency cost plane:** repository-scoped GitHub self-hosted runners on isolated Linux and
   macOS substrates, retaining the existing workflow/check contracts. This is a time-bounded bridge
   that stops hosted compute charges without pretending GitHub is no longer the scheduler.
2. **Target control plane:** the already-ruled APP-V0-governed Woodpecker no-forge adapter, or
   Buildbot if that adapter fails LC0-P0. APP-V0 remains the only GitHub-facing status and delivery
   authority; the executor receives no GitHub OAuth user credential.

## 1. Billing evidence and present economics

The Operator's 2026-09-05 dashboard reported:

| Repository bucket | Month-to-date gross |
|---|---:|
| `org-zeroemployeeorg` | USD 11.18 |
| `zero-employee` | USD 6.37 |
| `profrod-site` | USD 2.25 |
| `ducktyper` | USD 1.66 |
| `org-profrodai` | USD 0.63 |
| all other repositories | USD 0.67 |
| **Displayed total** | **USD 22.76** |

At USD 5 per day, the uncorrected slope is about USD 150 per 30-day month. At the previously
observed USD 3 per day, it is about USD 90. Both are planning projections, not promises about the
post-CI-C1 slope.

GitHub's current primary documentation states:

- standard Linux two-core hosted execution is USD 0.006/minute;
- standard macOS M1/Intel execution is USD 0.062/minute;
- jobs are rounded up to whole minutes; and
- self-hosted execution does not consume GitHub-hosted runner charges.

Sources:

- <https://docs.github.com/en/billing/reference/actions-runner-pricing>
- <https://docs.github.com/en/billing/concepts/product-billing/github-actions>
- <https://docs.github.com/en/actions/reference/workflows-and-actions/workflow-syntax#concurrency>

The same dashboard moved upward while CI-C1 was being reviewed and integrated. That is expected:
concurrency cancels superseded generations only after the updated workflow exists on the candidate,
and it cannot eliminate the final PR run plus main certification. CI-C1 reduces multiplication; it
does not make required evidence free.

## 2. Exact post-merge fleet census

This table was read from GitHub's default branches and Actions workflow API on 2026-09-05. Main
heads are exact 40-hex identities.

| Repository | Default-branch head | Active workflow disposition | CI-C1 state |
|---|---|---|---|
| `org-zeroemployeeorg` | `15f8a5ad15611847e49572da040183d69e62e845` | `zeo`; manual-only `zeo-sow-ruling-gate`; path-scoped `seat-watchdog-fixtures` | core `zeo` optimization landed; watchdog optimization open on #506 |
| `zero-employee` | `67fe59d5c2cb8997cb8e953caa98ec707692fbca` | `CI`; `zeo`; release-only `Publish` | PR #68 merged; optimized |
| `org-profrodai` | `952096c2d6de2e9c0ee418410c95da7bb1780ee8` | `zeo` | PR #72 merged; optimized |
| `zeoconnect` | `b9f8c52cf4843567789dea3a2ff4008f1f8e1afd` | none | no workflow to optimize |
| `org-ducktyper-ai` | `93606f862242f87008d14edcca6345a249691fe2` | `zeo` | PR #13 merged; optimized |
| `org-rasahq` | `774034ffe27b9d976a6727aa8a1b6f625b6ff7e5` | none | no workflow to optimize |
| `ducktyper` | `f24a8314c91de084745fb1dc7e569937651987aa` | `content-lint`; `zeo`; release-only `engine-release` | PR #135 merged; optimized |
| `profrod-site` | `ba6d45a407a8bcfbf656bb4acf46447f38b798c0` | `verify`; operational `scheduled publication` | PR #46 merged; redundant `zeo` removed |
| `ducktyper-assets` | `b72d40dc0e5891032252a16bcc7accb231b6c5f4` | `verify` | optimization open on PR #3 |
| `zeo-site` | unknown | unknown | provider identity/access unresolved |

The reachable repository configurations prove the following:

- retained PR workflows use a workflow-specific concurrency group keyed by pull-request number;
- cancellation applies to PR generations, never protected-main push certification;
- draft PRs do not run the retained verification jobs and `ready_for_review` wakes them;
- release/tag workflows were not made cancelable;
- `profrod-site` keeps its recurring publication effect separate from source verification; and
- no workflow was added to a repository that had no CI surface.

Two exceptions are exact and bounded:

1. `org-zeroemployeeorg` PR #506 is now merge-updated at a new exact head and needs fresh review.
2. `ducktyper-assets` PR #3 remains at
   `87d4091fb431f3d00ad795b9a790a05c66db0db4`, locally and remotely verified with all 12 tests
   passing, but no independent review is filed.

The org rebase exposed a legitimate concurrent prefix collision between the cost record and the
integrated ZEO App installer record. Both Brief 101 paths remain byte-identical. The new
`tools/brief-registry/dispositions/zero-employee-101-20260905.md` registers their exact paths and
digests without substantively approving either; the combined brief-number gate now passes.

## 3. What “optimized” means and does not mean

For CI-C1, optimized means:

1. obsolete same-PR generations are canceled;
2. draft candidates do not consume full verification;
3. main certification cannot be canceled by a later event;
4. workflow and required-check names remain stable;
5. inert duplicate workflows are removed only after a five-part absence proof; and
6. releases and business effects retain their noncancelable semantics.

It does not mean:

- removing PR or main verification;
- replacing a native macOS behavior test with Linux;
- using path filters that leave a required check pending forever;
- interpreting a skipped or absent job as success;
- canceling a publication or release effect;
- registering a runner on Rod's interactive account;
- letting a self-hosted runner touch the production `coolify` Docker context; or
- accepting an identically named status from the wrong GitHub App integration.

## 4. Why another hosted-workflow micro-optimization is not the next lever

The remaining per-candidate floor is intentional. The org needs one governance result for each
candidate and protected-main integration. Runtime needs Linux/Python, Go, governance, and native
launchd evidence. The site needs build and content evidence. Concurrency cannot remove a final
candidate's evidence, and splitting or path-filtering required workflows can strand required
contexts.

The runtime's `macos-unit1` job is the strongest economic signal. At the current standard price it
costs more than ten times a Linux minute. Its current three-minute wall-clock shape is consistent
with the runtime's dashboard share, but this brief does not claim exact billed minutes because the
available Actions timing endpoint returned zero-valued billable durations. CI-C2 must measure from
an authoritative billing-capable source or mark cost incomplete, exactly as its integrated kernel
requires.

The hourly Prof Rod publication workflow is not source CI. It implements retryable business
operation semantics. Changing its cadence to save cents without a publication-SLA decision would
be scope reduction, not optimization. COK0 should eventually own that obligation and receipt.

## 5. Fastest safe cost cut: a bounded self-hosted bridge

The target remains local open-source CI under ZEO, but the fastest safe bridge reuses the current
workflow and required-context contracts on self-hosted compute.

### 5.1 Linux bridge

Provision one isolated x86-64 Linux host or VM for private-repository verification. A Hetzner CPX32
is currently listed at USD 41.99/month excluding VAT in Germany/Finland after the June 2026 price
adjustment; a CCX13 dedicated-vCPU instance is listed at USD 50.49/month. Either is below the
uncorrected USD 90–150/month Actions projection. Start with the smaller bounded pilot supported by
measured queue and runtime data rather than buying a “massive” host by intuition.

Source: <https://docs.hetzner.com/general/infrastructure-and-availability/price-adjustment/>

The runner must be:

- repository-scoped or allow-listed to exactly the named private repositories;
- an unprivileged service identity;
- single-concurrency initially;
- clean-workspace per job;
- denied production credentials and deployment authority;
- configured with `permissions: contents: read` unless a separately governed job needs more;
- refused if repository visibility becomes public or a fork-origin candidate is admitted; and
- unable to reach the Matormini `coolify` Docker socket or production networks.

### 5.2 Native macOS bridge

The native executor stays on Matormini because Hetzner cannot supply Apple Silicon launchd/Swift
ground. It runs under a dedicated non-admin `zeoci` macOS account, not Rod's account and not the
existing production `coolify` VM. It accepts only allow-listed, exact-head private candidates and
starts with concurrency one. Its workspace and derived data are positively owned and removed after
a retention window; caches accelerate but never become evidence.

### 5.3 Admission and rollback

Run hosted and self-hosted jobs against the same exact heads for at least three representative
candidates and these known-bad controls:

1. a failing test fails on both substrates;
2. a canceled required step cannot report success;
3. a wrong repository, public fork, wrong runner label, or wrong head refuses;
4. the Linux runner cannot address production `coolify`;
5. the macOS runner cannot read Rod's home or credentials;
6. a stale workspace cannot affect a later job; and
7. the required check is still emitted by the expected integration at the exact head.

Only then change `runs-on` labels repository by repository. Keep one hosted protected-main canary
during the bridge. Rollback is the reviewed workflow change back to hosted labels; runner removal
alone must not silently turn required evidence green.

GitHub warns that self-hosted runners can execute untrusted workflow code and recommends tight
repository-group policy, especially around public forks. Every currently targeted repository is
private; visibility drift is therefore an admission failure.

Source: <https://docs.github.com/en/actions/how-tos/manage-runners/self-hosted-runners/manage-access>

## 6. Target state: Woodpecker executes, APP-V0 governs

Woodpecker 3.18.x remains the preferred executor only if LC0-P0 proves the no-forge seam. Its
standard GitHub integration explicitly requires a GitHub OAuth2 application and operates through
the user's OAuth permissions; upstream also says not to substitute a GitHub App. That is
incompatible with the fleet's least-privilege boundary.

Sources:

- <https://woodpecker-ci.org/docs/administration/configuration/forges/github>
- <https://woodpecker-ci.org/docs/administration/configuration/server>
- <https://woodpecker-ci.org/docs/administration/configuration/forges/overview>

Therefore:

1. APP-V0 discovers and admits an exact candidate.
2. APP-V0 sends a provider-neutral verification request to Woodpecker or the Buildbot fallback.
3. The executor clones through a transaction-scoped, read-only capability and returns logs,
   artifact digests, environment identity, step conclusions, and exact head.
4. ZEO validates and persists the VerificationReceipt.
5. APP-V0 publishes the trusted exact-head check run and, only under independent organizational
   authority, performs delivery.

Woodpecker holds no GitHub OAuth user credential, App private key, review authority, merge
authority, or ruleset authority. If a small maintained no-forge adapter cannot satisfy that shape,
Buildbot wins without another architecture round.

## 7. Ruled execution order

### CI-C1 closeout — now

1. Obtain exact-head independent review for org PR #506 and DuckTyper Assets PR #3.
2. Integrate each only at its accepted head and verify the expected main workflow bytes.
3. Resolve the `zeo-site` provider identity or explicitly remove it from the reachable fleet
   census; do not infer from its stale local checkout.

### CI-C2-B — next 24 hours

1. Implement the read-only exhaustive GitHub run/job observer against the integrated provider-
   neutral CI usage kernel.
2. Record pagination ceilings, runner SKU, event, conclusion, generation, elapsed time, and billing
   completeness.
3. Install a durable daily schedule only after its credential custody and missed-run detector are
   reviewed.
4. Produce seven consecutive daily CIUsageReceipts. Dashboard totals remain operator evidence until
   the observer can retrieve authoritative cost fields.

### ECI0 — emergency self-hosted bridge

1. Decide Hetzner pilot versus another isolated Linux host.
2. Provision Linux and macOS `zeoci` identities and refusal boundaries.
3. Run exact-head hosted/self-hosted shadow equivalence.
4. Move runner labels one repository at a time with a retained hosted main canary.

### LC0/LC1/LC2 — target cutover

1. Falsify Woodpecker's no-forge adapter against Buildbot.
2. Dogfood provider-neutral VerificationReceipts.
3. Let APP-V0 project exact-head checks.
4. Retire GitHub-hosted required execution only after the local evidence consumer, negative
   controls, missed-run recovery, and rollback all pass.

## 8. Acceptance floor

1. Org PR #506 and DuckTyper Assets PR #3 are either integrated at reviewed exact heads or visibly
   held; no summary calls them merged while provider state says open.
2. Every reachable private repository is classified as optimized, intentionally exempt, or no-CI.
3. `zeo-site` remains `UNKNOWN` until a reachable canonical identity is produced.
4. Month-to-date cumulative spend is never used to falsify a forward-only optimization.
5. A known-bad superseded PR generation is canceled; the final generation and main certification
   both run.
6. No required context is stranded by path filtering or draft suppression.
7. Release and continuous-operation workflows cannot be canceled by source-CI concurrency.
8. The self-hosted bridge cannot address production `coolify`, Rod's home, or a public fork.
9. Exact-head hosted/self-hosted shadow tests include at least one deliberately failing control.
10. A local executor's green result creates no organizational authority.
11. APP-V0 accepts only the expected integration identity and receipt digest.
12. Removing or losing a local runner cannot produce a successful required check.
13. CI-C2 marks provider billing fields incomplete when the provider supplies no trustworthy value.
14. The first seven daily receipts expose cost per accepted candidate and integrated change only
    when their source window and billing evidence are complete.

## 9. Review request

Sparring should attack:

1. whether all reachable private repositories and active workflows were actually enumerated;
2. whether PR #506 and DuckTyper Assets PR #3 are the only CI-C1 integration gaps;
3. whether the self-hosted bridge preserves exact check identity without making Actions permanent;
4. whether Hetzner Linux plus local native macOS is safer than a second Colima profile on the
   production Matormini host;
5. whether the Woodpecker no-forge boundary remains faithful to Briefs 48, 49, 60, 92, 95, and 101;
6. whether any proposed optimization weakens a required, release, or business-operation gate; and
7. whether the acceptance floor can catch an ornamental local runner that is configured but cannot
   execute a known-bad control.

No infrastructure or provider-setting mutation is authorized by this brief.
