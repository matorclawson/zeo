# Zeo: owned CI execution and complete GitHub Actions retirement

**TO:** Principal (zeo-runtime / zero-employee), coordinating the affected repository owners  
**PREPARED FOR:** Rod, Operator  
**DATE:** 2026-09-13  
**VERSION:** 1.0  
**TYPE:** Operating policy, infrastructure architecture, implementation and acceptance commission  
**STATUS:** Operator-requested prepared handoff. This is a target contract, not a claim that another actor received it, that provider settings were inspected, or that any migration has been accepted.  
**COMMISSION:** Make the existing Woodpecker deployment the operational CI entrypoint for the commissioned repositories. Execute tests, builds and governed delivery on qualified infrastructure we control. Preserve independent review and protected-merge guarantees. Remove every GitHub Actions execution dependency, including couriers and dispatchers. Prove the replacement with Actions disabled and sustained real operation.  
**PRIORITY:** Runtime and its org repository first; then the remaining named repositories and the resolved remainder of the supplied billing scope.  
**AUTHORITY:** This document translates the Operator's explicit direction into an implementation contract. Use existing standing implementation and deployment grants where applicable. It grants no new financial limit, credential access, branch-policy bypass or independent acceptance authority.

**Reading map:** Sections 1–5 establish scope, economics and ownership; 6–12 specify trusted execution, identity and pipeline semantics; 13–19 specify evidence, recovery, release and operations; 20–24 define cutover, rollout and concrete scenarios; 25–28 define acceptance and handoff. Appendices provide wire examples and evidence limitations. Read the whole document before changing a protected production path.

## 1. The operating decision

GitHub remains the source host, collaboration surface and protected merge enforcement point. Woodpecker owns CI pipeline orchestration. Qualified Linux and Mac workers execute admitted jobs. The existing trusted Zeo qualification machinery, extended where necessary, owns evidence verification and publication of the protected result. Runtime owns organizational authority and shared resource entitlement; it must not become a second competing CI scheduler.

The end state is **zero GitHub Actions workflow execution in each completed repository**. Moving Actions jobs to self-hosted Actions runners is not this outcome. Leaving an Actions workflow to forward a request to Woodpecker, publish a status, notarize a binary, run a timer, deploy a site or fetch a receipt is also not this outcome.

We are buying predictable execution capacity and operational control. We are not buying permission to weaken tests or replace native evidence with cross-compilation. Saving money while making failed changes mergeable is failure. Installing Woodpecker while the old workflows continue to run is incomplete. Building a custom replacement for Woodpecker is unnecessary scope expansion.

MUST and MUST NOT are acceptance requirements. SHOULD is the default; any departure requires a written reason and equivalent tested behavior. Names in this document are semantic contracts: map them onto existing types, services and commands instead of duplicating owners. Numeric limits are initial qualification policy, not claims of current capacity or spending authorization.

### 1.1 Non-negotiable outcomes

1. Repository events reach actual Woodpecker pipelines without Actions intermediaries.
2. Required evidence runs against explicit immutable source, policy and toolchain identities.
3. Failed, absent, incomplete, stale or untrusted evidence cannot produce the protected success result.
4. Branch review rules, identity checks, and required-check provenance remain enforced throughout cutover.
5. Untrusted job code cannot publish protected success, sign a release, administer workers or access production actors and credentials.
6. Actual macOS behavior receives actual macOS evidence where required.
7. Worker death, coordinator restart, lost messages and disk pressure recover without fabricated success or duplicate external effects.
8. Every old workflow responsibility is mapped, replaced, explicitly retired under authority, or recorded as blocking completion.
9. Cost reporting separates compute, storage, hardware, operations and historical billing lag.
10. The Operator does not become a webhook courier, pipeline dispatcher, log collector or routine CI recovery agent.

## 2. Ground and evidence limits

The supplied September usage is the motivation, not an audited live provider inventory. The daily figures sum to approximately $52.28 gross and $33.62 billed through the partial September 13 entry. September 5–12 averaged $4.1525 billed per day, a $124.575 thirty-day scenario if repeated. These are calculations from supplied rounded values, not a forecast or provider invoice reconciliation.

The repository snapshot totals $52.27 gross. Its one-cent difference from the daily sum is unresolved snapshot/rounding evidence; do not silently adjust either source to force agreement.

| Supplied repository label | Gross USD | Approximate share | Initial sequencing |
| --- | ---: | ---: | --- |
| zero-employee | 23.56 | 45.1% | Wave 1: product/runtime qualification |
| org-zeroemployeeorg | 16.70 | 31.9% | Wave 1: governance and supporting workflows |
| profrod-site | 5.87 | 11.2% | Wave 2: website and delivery responsibilities |
| org-profrodai | 2.85 | 5.5% | Wave 2: governance responsibilities |
| ducktyper | 2.36 | 4.5% | Wave 2: build/test/render responsibilities actually discovered |
| All other repositories | 0.93 | 1.8% | Wave 3: resolve the complete billed repository list |

Runtime and its org account for about 77% of the supplied gross usage. macOS is materially more expensive per minute in the supplied rates, but this does not prove signing caused the expense. The daily sample also contains substantial Linux usage. Attribute by job and event before optimizing.

The local inference REV2 packet reports a final qualification at runtime `2c08eb0592454c32b410d0bd0fed627c8f4c83df`, with executor label `woodpecker-local-colima-zeoci`, signed receipt, pinned image/worker and complete logs. This is evidence of reported local qualification. The label alone does not prove server enrollment, webhook delivery, autonomous scheduling, correct branch rules or complete replacement of Actions. Those must be observed.

Existing staffing/inference records explicitly leave shared-consumer resource integration open. A pure capacity function and an inference-specific aggregate are not a proven host-wide reservation system. The CI integration MUST reconcile this gap, not claim an existing shared admission fence without a live caller trace.

This brief does not reopen Go/Swift architecture, authorize Python reintroduction into the migrated Runtime, reopen accepted inference corrections, or waive staffing, provider, installer, native custody or production cutover obligations. Other repositories retain their legitimate existing languages; a CI migration is not an organization-wide language rewrite.

## 3. Scope and inventory contract

### 3.1 Resolve identities before mutation

Resolve each supplied repository label to provider host, immutable repository ID, current owner/name, installation ID, default branch, visibility, responsible domain and current authority. Historical owner aliases in earlier packets are not current authorization. Resolve the “other repositories” from the same billing account and period; do not interpret this as permission to alter every repository visible to an account.

Principal is accountable for the cross-repository contract and first qualified path. Each repository's existing Principal owns its command and delivery semantics. Master implements bounded changes. Sparring independently reviews evidence and forbidden-success cases. Steward preserves historical commitments and reports retirement gaps. No new permanent CI actor quartet is commissioned.

### 3.2 Required inventory artifacts

Produce machine-readable inventories with a human-readable table projection. Every row includes observation time, repository/source identity, observer, authoritative source and evidence reference. Unknown values are explicit, not empty strings interpreted as defaults.

| Inventory | Required contents |
| --- | --- |
| Repository | ID, slug, ownership, visibility, default/protected branches, rulesets, classic branch rules, review requirements, merge queue, bypass actors, Actions enabled state |
| Workflow | Path and SHA, triggers, reusable/local workflow dependencies, jobs/matrices, conditional logic, schedules, manual inputs, environment gates, concurrency and cancellation |
| Work responsibility | Purpose, exact command contract, platform requirement, success/failure semantics, artifacts, publishing effects, replacement owner |
| Trust and credentials | Credential purpose and reference, scope, current custodian, expiry/rotation, fork exposure, token issuer; no secret values |
| Provider features | Pages build source, deployment environments, package publishing, OIDC, attestations, code/security scanning, dependabot-related integration, check reruns |
| Runtime/CI deployment | Actual Woodpecker server/agent versions, DB, backend, URLs, authenticated webhook path, worker identity, source receiver, signer/publisher, scheduled services |
| Capacity | CPU architecture, RAM, disk filesystem and free bytes, native capabilities, isolation, existing commitments, uptime and network limits |
| Cost | Account/repo/workflow/job/run/attempt, trigger, execution venue, wall and billed time, SKU, currency, gross/credits/net, storage and timestamp |

Inventory disabled workflows and workflows on active non-default branches that could become runnable again. Follow referenced reusable workflows across repositories. Search embedded shell, Go, JavaScript, configuration, cron, launchd, systemd and external webhooks for Actions API dispatch, run polling, artifact download and OIDC assumptions. Include organization-required workflows outside the product tree.

Each old job gets a disposition: REPLACE_EQUIVALENT, REPLACE_STRONGER, RETIRE_OBSOLETE_WITH_AUTHORITY, or BLOCKED. “Not found in new YAML” is not retirement. Changes in test count alone do not prove lost or preserved semantics; map assertions and external outcomes that matter.

### 3.3 Exact baseline

Capture immutable source snapshots and provider rule snapshots before editing. Establish the applicable baseline after already-accepted product corrections; do not freeze an obsolete failure as desired behavior. Preserve original failed runs and the reason a fixture or production behavior changed. Any mandatory native gate inherited from another commission retains that commission's acceptance owner.

## 4. Ownership and architecture

| Component | Owns | Does not own |
| --- | --- | --- |
| GitHub | Source refs, PRs, reviews, branch/ruleset enforcement | Required execution after retirement |
| Woodpecker server | Accepted event-to-pipeline mapping, CI scheduling, pipeline/run records, worker dispatch | Organizational grants, independent acceptance, release authorization |
| Zeo policy/qualification integration | Trusted requirement manifest, shared-resource admission integration, receipt validation, protected result decision | A second general pipeline scheduler |
| Worker supervisor | Assigned attempt custody, isolation, execution observation, cleanup evidence | GitHub admin, release approval, arbitrary success publication |
| Job payload | Run the bounded commands and produce candidate outputs | Controller credentials, signing keys, scheduling other privileged jobs |
| Protected result publisher | Verify complete required evidence and publish to bound repository/SHA/context | Invent tests, run repository scripts with its credential, approve PRs |
| Release lane | Sign/publish exact approved artifacts under separate effect authority | Treat a test pass or tag name as permission to release |
| Artifact/evidence store | Immutable payloads and logs with retention and verified receiving | Establish authority just by holding bytes |
| Swift app | Calm work/status/exception projection if already integrated | A required UI to keep CI running |
| ZeoConnect | Existing governed connector/approval services where applicable | A new assumption that social login authorizes CI policy edits |

Prefer the actual existing trusted controller and receipt format after inspection. Separate functions do not require separate network services. However, privilege separation must be real: different credentials and execution boundaries where the job is untrusted. Do not duplicate receipt signers because a package name differs.

```mermaid
flowchart TD
    G["GitHub events and refs"] --> W["Woodpecker orchestration"]
    P["Trusted policy and resource admission"] --> W
    W --> L["Isolated Linux attempts"]
    W --> M["Isolated Mac attempts"]
    L --> E["Verified evidence store"]
    M --> E
    E --> R["Protected result publisher"]
    R --> G
    E --> S["Authorized release lane"]
```

The arrows represent logical handoffs, not a prescription to let raw job outputs reach a signing key. Woodpecker's native informational statuses may remain useful. Only the explicitly selected trusted publisher may satisfy the authoritative merge gate.

## 5. Deployment and procurement policy

Start by qualifying the installed Woodpecker deployment. Do not install a second instance merely because its current configuration is unclear. If replacement is necessary, preserve DB, identity, pipeline history and a controlled migration epoch.

Target topology: one durable Woodpecker control plane, independently allocated Linux execution capacity, a qualified Mac execution lane, restricted signing, and off-worker evidence storage. A small control-plane VM may be adequate after measurement; do not select hardware from obsolete prices or make an unapproved purchase. A dedicated Linux host is appropriate when kernel virtualization or sustained build capacity requires it. A dedicated Mac worker becomes appropriate when native workload or isolation requirements conflict with the production Mini.

The M4 Pro 64-GB Mini already has production and local-inference commitments. It MUST NOT host arbitrary PR code under the production actor user. A directory, worktree or separate Unix user alone is not the required hostile-code boundary. Temporary CI there requires a qualified disposable guest and measured reservation; required host-level tests need a dedicated qualified venue. No shared actor home, login keychain, SSH agent, tmux socket, runtime journal or source worktree is mounted into jobs.

Initial maximum concurrency is one test attempt per newly qualified worker. Increasing it requires measured peak memory, disk growth, CPU pressure, job duration, cleanup and effects on existing commitments. A machine name is not a capacity grant. Cross-workload admission must serialize CI with any inference or other job sharing the same physical pool, or use demonstrably exclusive dedicated capacity under a documented reservation until shared integration is qualified.

Procurement handoff, if needed: measured queue and native hours, current hardware constraints, priced alternatives with date/currency/tax, backup/storage costs, payback scenario, and recommendation. No spend is created by an example threshold. Do useful authorized engineering while a genuine purchase or credential grant is pending.

## 6. Job classes and qualified venues

| Class | Default execution | Acceptance distinction |
| --- | --- | --- |
| Governance/content checks | Linux guest | Actual repository contracts; documentation can still change executable policy |
| Go unit/vet/race | Linux guest of required architecture | Linux evidence, not macOS behavior |
| Darwin cross-build | Linux where actual toolchain/dependencies support it | Binary construction only; cgo/native dependencies need their own route |
| Swift/app build | Qualified macOS environment | Build is not installation, UI or native service receiving |
| launchd/Keychain/native kernel | Disposable macOS venue with required capabilities | VM evidence cannot substitute where a test specifically requires host hardware/session |
| Installer and upgrade/recovery | Clean receiving Mac venue | Prior installed state and failure recovery must be represented |
| Rendering/browser/media | Qualified Linux/Mac/GPU profile as discovered | Preserve codec, browser, font and artifact correctness contracts |
| Release signing | Restricted Mac signing lane for Apple artifacts | Exact approved input; receipt signing and Apple signing are separate |
| Notarization/publishing | Governed external-effect lane | Record remote submission IDs and reconcile ambiguous results |

Pin OS image/version, architecture, toolchain and native entitlements per profile. Apple Silicon success is not Intel native success. Emulated x86 execution must be labelled emulated. Require only the architectures actually in each product support contract, but do not silently narrow that contract to save money.

### 6.1 Linux ephemeral execution and Firecracker

The required outcome is fresh, bounded, isolated execution. Firecracker is an eligible Linux implementation, not an assumed existing Woodpecker backend. Its upstream architecture relies on Linux KVM; it does not provide a native macOS/Swift execution environment. [Firecracker upstream](https://github.com/firecracker-microvm/firecracker)

First qualify a disposable VM boundary using the supported local infrastructure. Containers may run inside that guest. If Firecracker is chosen, prove host virtualization support and access to KVM, pinned kernel/root image, network controls, jailer/cgroup confinement as applicable, resource enforcement, per-attempt identity and guest teardown. A Hetzner VPS name or nested-virtualization assumption is not proof; verify the actual host before purchase-dependent deployment.

Implement a narrow reviewed backend adapter only if the pinned Woodpecker release needs one. Do not build a fleet manager or general cloud platform. No Docker socket, host root mount or privileged container is exposed to repository steps. A rootful Docker service inside an isolated disposable guest does not authorize access to the worker host's daemon.

### 6.2 Native execution

Qualify the selected macOS virtualization/native mechanism on supported Apple hardware and actual licensing/entitlement constraints. A Woodpecker local backend that runs directly on the host is not by itself an isolation boundary. Run its job-facing execution inside the qualified venue; keep its control credential outside repository reach.

Tests requiring host user sessions or destructive service installation get an explicit isolated native lane and restoration contract. If no venue can supply required evidence, the check is blocked. Do not mark it successful because a Darwin cross-build passed. Preserve Principal and existing production services during every canary.

## 7. Trust boundary and credential custody

Treat all PR payloads, including same-repository branches written by agents, as untrusted relative to the CI control plane. Review permission to execute code is not permission to expose signing keys. Forks get no privileged execution automatically; they require scoped read access and a qualified isolation profile or remain blocked without consuming privileged resources.

The following MUST be unavailable inside ordinary job payloads: GitHub App private keys or write tokens, Woodpecker administrator/agent enrollment credentials, receipt signing keys, Apple signing/notarization credentials, deployment secrets, production runtime/connector stores and unrestricted artifact-store write access. Where a short-lived scoped fetch token is necessary, use a trusted acquisition phase and remove it before repository commands; test that logs, Git config and process environment do not retain it.

Trusted policy comes from a protected revision outside the candidate's unilateral control. A PR may propose changes to its test manifest, but cannot approve its own smaller required test set. Protected configuration changes require independent review and activation as a new policy revision. Toolchain/worker/publisher changes are validated by an already trusted version or independently provisioned bootstrap venue, not only by the candidate validating itself.

Pin dependencies used in privileged control paths. Review plugins as executable code. Repository-provided plugins cannot run with controller secrets. Persist secrets in approved stores, rotate them through existing custody, and record public key IDs rather than private bytes. A key's signature authenticates the signer and signed statement; it does not prove an arbitrary test script is truthful.

Allowlist outbound destinations by job class. Default-deny access to production/private management networks and cloud metadata endpoints. DNS rebinding, redirects and IPv6 must not bypass policy. Allow dependency retrieval through an explicit controlled route with pinned integrity checks. Public dependency network access is not a grant to contact arbitrary organizational services.

## 8. Event intake and source identity

Use the pinned Woodpecker GitHub integration where it satisfies the contract. Otherwise add a small trusted ingress adapter and document its exact ownership. Do not claim generic documentation proves the installed version's event behavior.

Verify webhook signatures against original request bytes before parsing; enforce body limits and authenticated repository/installation enrollment. GitHub documents HMAC-based delivery verification. [GitHub webhook validation](https://docs.github.com/en/webhooks/using-webhooks/validating-webhook-deliveries)

Persist accepted delivery identity before acknowledgment. Duplicate delivery IDs are idempotent; conflicting bodies under one ID refuse and alert. Distinct deliveries for the same logical test request coalesce only when source, policy, event semantics and requested evidence match. Reordered events must not restore an older head as current.

### 8.1 Source tuple

Every qualification binds: provider/repository ID, PR number if relevant, base commit, head commit, actual tested commit, tree identity, source bundle digest, required-policy revision/digest, toolchain/profile identity, event class and attempt generation. A tree match does not automatically transfer receipt identity to another commit. If reuse is allowed, it requires an explicit signed reuse decision preserving the original execution identity and all relevant inputs.

Fetch exact objects through the authorized repository route. Refuse a ref that moved between event observation and source capture; reconcile the current request. Freeze source input before execution. Capture submodules, LFS objects and generated inputs when required, with their own identities and access decisions. Do not inherit developer Git hooks, URL rewrites, credential helpers, global config or ambient shell startup files.

PR titles, branch names, webhook fields and paths are data. Never interpolate them into shell commands. Use structured argv and bounded typed inputs. Archive extraction must reject traversal, symlink escape, special files and decompression expansion beyond the declared profile.

### 8.2 Event matrix

| Event | Required behavior |
| --- | --- |
| PR opened/reopened/synchronized | Qualify the exact current candidate and policy; preserve independent review semantics |
| PR marked ready | Ensure required full scope is scheduled; draft status must not create a false pass |
| New commit on an open PR branch | Coalesce duplicate push/PR validation, not release semantics |
| Default branch changes | Invalidate candidate compatibility evidence where required; schedule distinct post-merge obligations |
| Merge queue group | If enabled, qualify the exact synthetic group source; a PR-head result is insufficient |
| Tag/release request | Verify authorized immutable target and release intent; tag existence alone is insufficient |
| Schedule | Durable occurrence ID, bounded catch-up and no Actions cron |
| Manual rerun | Authenticate requester; new attempt generation; preserve original failed evidence |
| Check rerun requested in GitHub | Route through the same authority and deduplication path, or publish an honest supported alternative |
| PR closed/branch deleted | Cancel eligible test work; preserve evidence and reconcile running effects |
| Webhook outage/missed delivery | Periodic bounded provider reconciliation recovers required work without a burst of duplicates |

## 9. Canonical qualification plan and required checks

The trusted plan expands each requirement into exact commands, inputs, venue, dependencies, timeout, artifact contract and success predicate. Freeze the expanded plan and hash it before execution. A candidate cannot replace the plan with a JSON assertion that it passed.

One authoritative required aggregate per policy is preferred, with optional component checks for visibility. Reuse `ci/zeo/runtime` only if its actual existing publisher and semantics are verified and deliberately retained. Do not create collisions between a commit status and a check run with the same name. GitHub can require both when their names collide. Required checks must match the expected source and relevant SHA. [GitHub required-check semantics](https://docs.github.com/en/pull-requests/how-tos/merge-and-close-pull-requests/troubleshooting-required-status-checks)

The aggregate succeeds only when every required leaf has valid evidence for the current plan. Empty, missing, timed-out, canceled, unknown, quarantined or stale leaves are not success. An applicability exclusion is a trusted deterministic decision with a rule digest and input evidence; it is not a worker's skipped step. The aggregate may pass when excluded leaves are genuinely not applicable, but must enumerate them explicitly.

Protected checks are published by a dedicated GitHub App identity where current account capabilities permit expected-source binding. Scope it to enrolled repositories and minimum check/status permissions. Jobs do not receive its token. If the existing publisher is a user token and protected-source binding is unavailable, qualify a stronger supported integration before claiming spoof resistance. The Operator's independent review requirement remains separate from CI.

Native Woodpecker statuses cannot satisfy the protected aggregate unless the qualified integration establishes identical trusted semantics and custody. An informational green pipeline does not compensate for a failed native or receiving requirement.

## 10. Test selection and avoiding wasted execution

First remove duplicate triggering, not test coverage. Select tests with a versioned deterministic dependency map owned by protected policy. Changes to build scripts, CI config, toolchains, dependency locks, shared libraries, generated resources, governance rules or unknown paths widen the relevant test set. A documentation-only path rule must account for embedded executable instructions and governance consumers.

Preserve full qualification required by existing commissions. Focused checks are useful during iteration; they do not become final-head full-gate evidence. Do not rerun unchanged immutable qualification merely because a documentation packet was published elsewhere, unless its contract requires that source relationship to be revalidated.

Coalesce equivalent push and PR test requests into one logical qualification with several trigger receipts. A release, deployment or merge-group request is not equivalent merely because the tree matches. Cancel superseded ordinary tests after durable cancellation intent; retain their partial logs and non-success result. Do not cancel or resubmit an ambiguous signing/deployment effect as if it were disposable computation.

Cache dependency downloads and build intermediates by trust domain, architecture, OS/toolchain, lockfile and relevant build options. Never use a cache hit as proof that tests ran. Untrusted jobs cannot populate caches later treated as trusted release inputs. Validate cache archives and enforce size limits. A cold-cache qualification must work without a developer checkout.

Qwen may summarize costs or failure logs under the existing bounded inference contract. It MUST NOT choose mandatory gates, authorize a skip, approve a policy change or publish a success. CI must operate while inference is unavailable.

## 11. Worker admission, leases and shared resources

Woodpecker schedules the pipeline; the trusted integration obtains the actual execution entitlement before a worker launches. Map onto an existing admission hook/adapter after inspection. Do not independently reserve the same machine in two ledgers.

A reservation binds host pool, worker incarnation, job attempt, CPU/memory/disk limits, native exclusive capabilities, expiry, cleanup budget and current grant. Queued, reserved, running and physically reclaimed are distinct. Timeout or lease expiry does not prove the old process stopped. Fencing prevents stale publication; cleanup verifies physical absence before releasing capacity or reusing exclusive native state.

On the production Mini, include actors, model memory, KV/cache memory, VM memory and native test overhead in the same real host accounting or allocate a dedicated nonoverlapping host under explicit policy. Preserve protected actor/inference commitments. No reservation can rely on inference arithmetic that has no shared production caller.

Initial policy: one active ordinary attempt per worker, one active attempt per PR/evidence class, ten queued candidates per repository and fifty globally. A full queue records deferred demand with a bounded retained pointer and reschedules latest eligible work; it does not silently lose a required check. Reserve an operations lane for recovery so heavy builds cannot prevent worker cleanup. Fair rotation across repositories prevents a busy runtime branch starving site fixes.

## 12. Durable records and state transitions

Reuse Woodpecker's pipeline persistence for native scheduling facts. Reuse Zeo's trusted qualification store for source/receipt/authority facts where already canonical. Explicitly define the transaction/outbox joining them; no distributed exactly-once claim follows from two local databases.

| Record | Minimum identity and purpose |
| --- | --- |
| Enrollment | Repo ID, owner, installation, policy revision, enabled trigger classes, authorized scope |
| Source snapshot | Exact commit tuple, complete input digests, acquisition provenance |
| Qualification request | Stable logical ID, event receipts, plan digest, required evidence set |
| Attempt | Unique generation, worker identity, reservation, deadlines, execution start and end |
| Result receipt | Source/plan/venue/output/log bindings, honest outcome, signer identity |
| Publication intent | Repo ID, target SHA, check context/App, decision digest, monotonic revision |
| Release intent | Exact artifact lineage, destination, authority, external idempotency/submission IDs |
| Cleanup record | Owned resources, physical observations, retained artifacts, release of reservation |
| Cutover record | Old/new policy snapshots, migration epoch, observed provider states, recovery phase |

Logical qualification states: OBSERVED → VALIDATED → QUEUED → RESERVED → RUNNING → VERIFYING → PASSED or FAILED. BLOCKED, CANCELED, SUPERSEDED and UNKNOWN are explicit alternatives. GitHub publication is separate: PENDING_PUBLICATION → PUBLISHED or RETRYABLE/HELD. A successful test receipt survives a publisher outage without rerunning tests; it is not yet a visible merge gate until publication is observed.

Persist intent before dispatch. Lost dispatch acknowledgment creates an ambiguous attempt, not permission to launch a duplicate. Reconcile via worker incarnation and durable assignment. Pure tests may be retried after confirmed termination or qualified isolation fencing; signing and deployment require effect-specific reconciliation. Repeated delivery may be at-least-once, but logical state and effect decisions must be idempotent.

Cancellation persists a state transition first, fences future success, requests stop, retains evidence and verifies teardown. A late successful process exit must not overwrite canceled/superseded status. A newer PR commit must not inherit the older result. Historical evidence remains readable within access policy.

## 13. Receipt and protected publication contract

A receipt records schema version, repository ID, source tuple, policy/plan digests, attempt ID/generation, worker/controller identity, architecture/OS/toolchain, command contract, timestamps, exit state, required leaf outcomes, log digest/length, artifact digests, cleanup observation and signing key ID. Distinguish full suite, focused suite, cross-build, native execution, live receiving and externally observed outcome.

The trusted supervisor observes the run; the payload cannot replace its receipt. A signing service must reject arbitrary payload-supplied success statements. It verifies an admitted attempt and actual trusted observations under current policy before signing. This is still a trust claim about the worker/control plane, not mathematical proof of correct code or independent review.

Freeze and verify source at execution boundaries. Bind generated inputs and mutation policy; a build that legitimately generates outputs must not mutate the committed inputs used for grading. On post-grade source mutation, refuse promotion and preserve the original state/log. Preflight committed-input enforcement inherited from the Go migration remains mandatory.

Publication verifies signature, schema, source, policy, expected worker profile, complete required leaves, artifact availability and current request generation. A receipt from another repository, head, toolchain or policy cannot satisfy this request. Recheck current PR/base requirements before selecting the visible result. Serialize publication per repo/SHA/context; delayed pending/failure/success events cannot regress a newer authoritative decision.

Use a durable outbox for GitHub publication with bounded retries and readback after ambiguous API replies. Do not rerun the build merely because GitHub was unavailable. Retain API response identity and externally read-back context, source App and SHA. No check conclusion is fabricated to unblock a merge during outage.

## 14. Recovery, fault handling and disk safety

| Failure | Required response |
| --- | --- |
| Server restart after webhook acknowledgment | Recover persisted request or reconcile provider; no lost qualification |
| Worker disappears after dispatch | Mark uncertain, fence result authority, reconcile custody before replacement |
| Result stored but publisher dies | Replay publication intent without rerunning successful work |
| Key revoked while a job runs | Preserve evidence; refuse new protected publication until qualified key policy resolves it |
| GitHub API rate limit/outage | Bounded backoff, durable queue, visible pending/held state |
| Disk full before launch | Refuse admission with an actionable capacity record |
| Disk full during work | Fail honestly, preserve diagnostic reserve, quarantine/cleanup owned resources |
| Artifact upload partial | No complete artifact receipt; retry content-addressed transfer |
| Unknown native process after timeout | Quarantine venue; no automatic reuse or release of exclusive capacity |
| Dependency outage | Retry only under declared infrastructure policy; no test success |
| Test assertion failure | Fail the candidate; no automatic repeated runs until one happens to pass |
| CI policy mismatch after restart | Keep mutation/publication closed until supported policy is loaded |

Reserve capacity for logs, cancellation, accounting, outbox and cleanup before admission. A full evidence database must still permit recovery of admitted work. Reuse the storage-reserve principle reviewed in the inference writer; do not apply that unintegrated writer as though it already controls CI.

Ephemeral directories are removed only by verified ownership/attempt manifests after retained evidence is durable. No broad Docker prune, deletion of other worktrees or cleanup by guessed path. Verify volume identity and mount presence; a missing external disk must not redirect writes into the host root. The supplied migration logs already show disk exhaustion causing qualification failures: this must become a controlled admission condition.

Inject faults at individual state transitions and execute real process-kill tests. Label before/after-commit tests honestly; they do not establish every fsync/rename interruption. Use rendezvous tests for real lock contention. Power-loss claims require suitable separate evidence and are not inferred from SIGKILL.

## 15. Signing, notarization and release

Signing is not necessarily the largest macOS cost, and it should not run on every iterative PR. Separate ordinary build/test from approved release-candidate qualification. A signing-policy change may require a controlled signing canary, but arbitrary PR code does not gain credentials.

Apple Developer ID application signing, Installer signing, notarization, stapling where applicable, and clean receiving are distinct steps. A signed executable does not prove the package is signed; notarization acceptance does not prove launcher/service authority. Record exact input/output digests and Apple submission identity through the chain. Apple's workflow is documented separately from CI orchestration. [Apple notarization documentation](https://developer.apple.com/documentation/security/notarizing-macos-software-before-distribution)

The signing lane consumes immutable admitted artifacts or rebuilds from an explicitly qualified release source/profile when required. If signing changes bytes, preserve pre-sign and post-sign lineage. Packaging and notarization further transformations also receive distinct digests. Never relabel a PR artifact receipt as evidence for a different rebuilt release.

Acquire keys through existing approved custody. Do not export production keys into general Woodpecker repository secrets. Restrict signer access to authorized identity and fixed reviewed signing operations; no candidate-provided shell command, entitlements, arbitrary input path or destination may be executed under signer authority without validation against release policy. Retain required human/keychain authorization as a real gate when automation lacks permission. Do not bypass it by widening key access.

Submission timeout is UNKNOWN until reconciled. Store the remote request ID as soon as available and query it after reconnect; do not blindly repeat publication. A release tag is an input to authority checking, not an authorization grant. Branch protection success is not permission to publish a package, website or App release.

Inventory Actions OIDC and GitHub-hosted provenance/attestation dependencies. A Woodpecker worker cannot mint GitHub Actions OIDC identity. Replace each consumer with a supported authorized identity and provenance contract, prove receiving, or hold that release path. Do not silently replace short-lived identity with a broad personal token. Public package trusted-publishing requirements are per provider; qualify each actual destination rather than assume portability.

## 16. Websites, governance and non-runtime repositories

Org repositories may contain checks that inspect exact product revisions or receive product binaries. Preserve that relationship: a green product pipeline does not prove org governance passed, and an org check must not consume an artifact selected by a mutable branch name.

For `profrod-site`, discover the actual framework and deployment path. Preserve preview isolation, production authorization, environment configuration, routing, generated assets and rollback. If Vercel's Git integration deploys without Actions, classify it as an external service that may remain; retiring Actions does not automatically commission a hosting migration. If an Actions job deploys, replace that job's authority and outcome checks. No silent duplicate production deployment from both integrations.

For Ducktyper, discover actual browser, rendering, fonts, native tools, GPU and artifact requirements. Do not migrate a visual test by retaining only a compile step. Retain meaningful golden/visual receiving evidence and current tool licenses. For legitimate Python repositories elsewhere in scope, execute their tests in isolated workers without inserting Python into Runtime's active product tree.

Inventory security/scanning and dependency automation. Actions-backed scanning is an execution dependency even when configured outside visible workflow files. Replace mandatory capability through a supported route or leave repository completion held. GitHub-native alerts that do not depend on Actions may remain, explicitly classified.

## 17. Cost controls and service defaults

Maintain a single cost view by repository and job class. Report gross, credits and actual billed amounts separately. Add worker allocation hours, hardware amortization assumptions, electricity, storage, backup, egress, paid licenses and operator maintenance time. Do not add USD and EUR without a dated conversion source. Do not claim savings from replacing billed compute with hidden uncompensated maintenance.

Show cost per qualified candidate and per accepted/merged outcome alongside absolute cost. A low bill during an outage is not an efficiency gain. Compare similar workload windows, source changes and native requirements. Mac build, native test, signing, notarization wait and receiving time are separate categories.

| Policy | Initial value and interpretation |
| --- | --- |
| Active test attempts | 1 per worker until measured qualification permits more |
| Duplicate coalescing | Immediate for identical logical validation tuple |
| Superseded candidate debounce | 30 seconds for ordinary test demand; never delay incident/release reconciliation |
| Ordinary Linux deadline | 30 minutes default; longer existing gates get explicit finite qualified profiles |
| Native test deadline | 60 minutes default; receiving/custody gates preserve proven required budgets |
| External notarization wait | Separate finite polling window, initially 60 minutes, then HELD/reconcile, not automatic resubmit |
| Worker heartbeat | 15 seconds; 90 seconds missing is SUSPECT, not proof of termination |
| Infrastructure retries | At most 2 new attempts, with reason and generation; assertion failures do not auto-retry |
| Provider publication retries | Exponential backoff with jitter, 5 seconds to 5 minutes; alert after 15 minutes, retain intent |
| Event reconciliation | Every 5 minutes while service is healthy; bounded catch-up per repository |
| Free disk admission floor | Greater of 20% volume capacity and declared peak job scratch plus cleanup/evidence reserve |
| Warm queue observation | Report p50/p95 by class; initial target p95 under 10 minutes for ordinary jobs |
| Budget | No invented currency grant; operate within existing explicit limits and propose measured changes |

These defaults must not shorten existing correctness-critical timeouts without proof. Deadlines apply across retries rather than resetting forever. Record elapsed useful work separately from queue, network and service wait.

Billing goal: zero new Actions execution after each repository's cutover. Historical storage and delayed usage can continue to appear; classify them separately with retention disposition. Cost observations should report newly started runs and billed usage over the same UTC interval. Final acceptance does not depend on a provider dashboard updating instantly, but cannot claim a reconciled zero bill before records support it.

## 18. Evidence storage, retention and disaster recovery

Keep artifacts off ephemeral workers before claiming durable completion. Address objects by digest and include source/plan/attempt metadata. Enforce repository access boundaries in logs and artifacts; private PR contents must not become public through a check detail link. Filter secrets before persistence where feasible and prevent them at source; redaction is not permission to execute with unnecessary credentials.

Initial retention: disposable caches up to 7 days; ordinary successful run logs/artifacts at least 30 days; failed/security/qualification logs at least 90 days; migration acceptance packets, protected-result receipts and released artifact provenance at least 365 days or longer existing policy. Preserve legal/incident holds and existing archive obligations. Explicit authority is needed to shorten inherited retention. Long-term IDs and tombstones must prevent retry/republication confusion after bulky payloads expire.

Cache GC and evidence retirement are different operations. Retiring an artifact needed by an active release, held review or unresolved recovery is refused. A manifest of retired objects records policy, identities and date. Never delete original failed logs merely to lower storage charges.

Back up control-plane configuration, DB, public trust roots, enrollment, publication outbox and retained artifact indexes using consistent snapshots. Store encrypted backups independently of the worker host. Keep credential recovery in the approved secret store, not plaintext archives. Initial targets: daily consistent backup and two-hour restore exercise; accepted terminal receipts and critical cutover/release intents require durable off-worker persistence before success. A restore may lose recent scheduling observations only if reconciliation recovers them without duplicating effects.

Test restoration onto a fresh environment using documented tools, without a development checkout or Actions. Fence the previous controller and worker generation before enabling restored publication. An old DB snapshot cannot resurrect release authority, superseded results or retired credentials. Record the backup's coverage time and reconcile provider state before mutating it.

## 19. Operational experience and actor workflow

Actors submit ordinary reviewed code and receive CI state through current GitHub/Runtime integration. They should not have to paste a plan into a second terminal for every PR. Preserve authorized manual debugging without making it the production route.

Expose: queued reason, executing venue, relevant test failure, infrastructure failure, source/policy identity, superseded state, result publication pending, native venue unavailable and expected next automatic action. A completed process is not necessarily a completed qualification. Show an actual evidence link rather than a generic “CI healthy” badge.

Principal decides policy changes under the commission. Master fixes failures and proposes changes with exact receipts. Sparring reviews the result and cannot substitute self-review for independent approval. Steward tracks costs, dropped obligations and drift. The Operator sees consolidated exceptions requiring authority or investment; missing tokens and hardware proposals must identify the exact pending action and evidence already completed.

Integrate into the existing Swift work projection if available, without making a new dashboard or app work a blocker to CI replacement. GitHub plus existing status tooling is sufficient for the first operational increment. ZeoConnect social approval is not a substitute for repository App installation, release authority or key custody.

## 20. Protected cutover protocol

GitHub permits disabling Actions for a repository; inherited organization or enterprise policy can affect the available setting. Observe actual settings and capabilities before planning mutation. [GitHub Actions repository settings](https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/enabling-features-for-your-repository/managing-github-actions-settings-for-a-repository)

Cutover is a durable multi-step operation, not an assumed atomic GitHub API transaction. Assign a repository migration ID/epoch, retain before/desired snapshots and record each applied/read-back step. Serially enforce one policy writer. Use supported API preconditions where available and detect external edits; never overwrite a concurrent administrator change.

### 20.1 Required sequence per repository

1. Complete the responsibility map and qualify the replacement publisher/worker path in an isolated canary repository with analogous protections.
2. Run bounded production-source shadow qualification with no release effects. Compare required evidence, not merely green icons. Default limit: three representative candidates and seven calendar days; if parity is still open, report a blocking case and stop automatic duplicate shadow execution pending a scoped extension.
3. Snapshot all effective rules, required checks, source bindings, reviews, bypass permissions, Actions settings and active runs. Identify branch/ruleset overlap.
4. Establish a merge freeze enforced by provider rules or an equivalent qualified mechanism. Merely asking actors not to merge is insufficient. If provider controls cannot establish the needed freeze under available authority, hold before weakening anything.
5. Add and externally verify the new required result and expected source while retaining old required checks. Demonstrate missing/failing replacement evidence blocks merge. Preserve review requirements and bypass policy.
6. Under the freeze, disable Actions execution for this repository and reconcile queued/running workflows. Do not assume changing enabled state terminates already-running effects. Cancel ordinary obsolete tests; reconcile releases/deployments individually.
7. Replace obsolete Actions-specific required checks with the qualified result and verify the complete effective rule set. Do not remove unrelated checks or review gates. Keep the freeze if any mutation/readback fails.
8. Qualify the current candidate through Woodpecker with Actions disabled. Verify actual status identity/SHA, a deliberate failing candidate and unavailable-worker behavior. Use harmless canary changes; do not test publication against production destinations without release authority.
9. Lift the freeze only after independent acceptance of the cutover evidence and effective rules. Perform an authorized real protected PR merge using the replacement path; observe post-merge responsibilities.
10. Remove obsolete active workflow/dispatcher configuration through reviewed source changes, revoke unused credentials after dependency checks, and verify no remaining Actions invocations. Preserve history.

Adding a new protected check may require a recent observed result in GitHub. Establish it before changing the rules, never solve a pending-check problem by making the branch unprotected. Merge queue, if enabled, requires its own exact synthetic-group support and witness; do not silently disable it.

### 20.2 Rollback

Default rollback pauses merges/new effects and restores the last qualified Woodpecker/publisher version. It does not automatically re-enable Actions. A temporary Actions rollback requires existing explicit authority or a concrete approval, bounded repository/time/spend scope and recorded reason; it is an exception that reopens Actions-retirement acceptance.

Never restore rules from a stale snapshot without reconciling current grants and intervening changes. Never create a window with neither old nor new checks enforced. If restart occurs between provider mutations, reconcile actual current state against the durable cutover phase, keep the freeze and continue or hold safely. Do not infer completion from the last request sent.

## 21. Platform constraints and finite escalation

Distinguish implementation gaps, permissions, unsupported platform capabilities and absent hardware. For each blocker supply the exact attempted action, refusal/status, affected acceptance IDs, proposed safe remedy, owner and work that can continue. No generic “need credentials” without an operation and scope.

Routine reversible engineering, read-only tracing, test fixes, isolated canaries and preparation proceed under existing commission authority. Real branch protection and external independent approval remain gates. Do not repeatedly request authorization already granted, but do not infer missing repository admin access from write permission. Never use another account to evade a refusal.

If the pinned Woodpecker integration cannot supply a mandatory feature, implement a bounded reviewed adapter or qualify another supported route within Woodpecker orchestration. If neither works, the repository remains incomplete; do not retain an invisible Actions exception while claiming zero dependency. An independently approved reduction in a product requirement is a separate decision, not a CI optimization.

## 22. Worked scenarios

### S-01 — Four rapid commits on one PR

Persist all trigger observations, coalesce duplicate events and schedule only current eligible test demand. Cancel superseded ordinary attempts under custody rules. Retain original failures. The newest head remains pending until its own required evidence exists; an old green result never transfers by branch name.

### S-02 — Runtime and org validate the same release

Product produces a qualified immutable binary. Org qualification receives that exact binary and runs its own governance contract. Reuse product receipts for provenance, not as a replacement for org assertions. No second product build is required merely to fetch identical bytes unless the receiving contract requires an independent rebuild.

### S-03 — A documentation PR edits the test selector

The protected policy classifies this as an execution-policy change. The candidate's path filters do not apply to its own acceptance. Run the trusted full relevant policy checks and independently review the proposed selector.

### S-04 — Fork modifies a pipeline to mount the host

Refuse the privileged mount/worker profile before execution. The fork cannot access signer, publisher or private caches. Where no qualified untrusted venue exists, remain blocked with a capacity/trust reason.

### S-05 — Mac venue unavailable

Linux checks can finish; native-required aggregate remains non-success. Do not report all tests passed or substitute cross-build. Queue within limits or surface a concrete capacity exception. Production Principal and Qwen are not stopped to make room without current authority.

### S-06 — Worker exits after result upload

Recover trusted supervisor observations and immutable artifacts. Verify whether complete qualification was recorded. Publish the valid recorded result or rerun only after custody reconciliation. Uploaded files alone are insufficient success evidence.

### S-07 — GitHub fails after accepting success publication

Keep the publication intent and read back by bound repository/SHA/context/App. Resolve whether the effect exists; do not start another build. Duplicate equivalent status delivery cannot change the logical result or defeat a newer generation.

### S-08 — Disk nearly full

Refuse new work while preserving capacity to finish logs and cleanup for admitted work. Retire only policy-eligible owned cache/terminal scratch. An active release artifact or unresolved failure log is not disposable cache.

### S-09 — Notarization request times out

Retain the approved artifact and observed submission ID. Query the existing request. If its identity cannot be established, hold and investigate rather than blindly creating another release or asserting success.

### S-10 — Default branch advances during qualification

Retain the exact original receipt. Recompute whether base compatibility is still valid under policy. Qualify the new merge candidate or group as required; do not relabel the old result.

### S-11 — Check publisher key rotates

Old historical receipts remain verifiable under retained public-key policy. New publication uses the enrolled current identity. Unknown/revoked keys cannot satisfy a fresh gate. Rotation does not silently change the expected GitHub App source.

### S-12 — Cutover process crashes after disabling Actions

Merge freeze remains enforced. Restart reads provider state and durable intent, completes new required-check binding or holds. It never removes the remaining protection just to make the branch mergeable.

### S-13 — Billing still shows charges after shutdown

Separate run start time, usage interval, ingestion date and artifact retention. A delayed charge for a pre-cutover run is historical; a new post-cutover workflow is a retirement defect. Publish both observations without claiming either proves the other.

### S-14 — Clean host must recover CI

Restore the protected control-plane release and backup without GitHub Actions or a developer worktree. Verify public trust roots, fence old workers, reconcile provider state and complete a failing and passing canary before resuming protected publication.

## 23. Implementation sequence

### Increment 0 — Ground, account and map

Resolve all repositories and actual owners, billing scope, workflow responsibilities, server/agent topology, trust/publisher path and rule constraints. Produce the existing-source reuse map and exact insertion point. Trace one current local receipt from source acquisition to check publication and explicitly state whether Woodpecker actually orchestrated it. Prepare the cutover test repository and versions/compatibility matrix. No new production bypass or duplicate server.

### Increment 1 — One real Linux pipeline

Connect authenticated events to actual Woodpecker execution in an isolated venue, trusted plan, bounded resource reservation, immutable receipt and protected publisher. Demonstrate pass, failure, duplicate event, source drift, worker death and publisher outage in the canary repository. Actions must not be its trigger or courier. Existing production gates remain intact.

### Increment 2 — Native and delivery parity

Qualify actual Mac execution, exclusive native custody, cache isolation and recovery. Map signing/notarization/release and external OIDC dependencies. Demonstrate the required native and receiving cases, with signer secrets absent from ordinary PR jobs. Any inherited native blocker stays open under its existing owner.

### Increment 3 — Runtime and org cutover

Complete the protected sequence for zero-employee and org-zeroemployeeorg after resolving their actual IDs. Read back disabled Actions state, current protections, success source, failed candidate block and real protected merge. Preserve cross-repository exact artifact receiving and reviews. This increment delivers the primary cost reduction without waiting for every repository.

### Increment 4 — Remaining repository rollout

Reuse qualified shared infrastructure with per-repository policy and isolation. Migrate profrod-site, org-profrodai, ducktyper and resolved remaining scope. Preserve each delivery responsibility. A repo without active workflows still gets verified disabled state and a no-hidden-dependency inventory, not a fake pipeline for counting purposes.

### Increment 5 — Sustained operation, restore and retirement

Complete observation, cost reconciliation, disaster recovery and credential/config retirement. Produce the consolidated acceptance matrix. All repositories in the frozen scope manifest must either be complete or explicitly block whole-commission completion. Do not redefine the scope after seeing a difficult repository to claim success.

Each increment returns concrete evidence and remaining work. Principal dispositions findings and continues authorized work during external review; it does not self-accept or substitute this document for protected platform approval.

## 24. Qualification methods and observation

Tests must establish behavior, not only schema presence. Use unit tests for policy logic, integration tests for real Woodpecker/controller/worker connections, real separate processes with rendezvous for races, actual killed processes for interruption, and actual provider observations for protected checks/cutover. Native tests execute on their declared Mac venue. Synthetic receipts and clocks are labelled fixtures.

Run all unchanged existing mandatory gates plus the applicable cases below. Retain initial failures, diagnostic hypotheses, corrections and final exact-head results. A corrected fixture failure is neither proof of a production defect nor permission to discard the original log.

Sustained gate: seven consecutive actual UTC days after the final in-scope repository cutover, at least twenty real qualification requests across at least five real PRs, including every actively developed named repository. If real work is insufficient, extend the observation window; do not fabricate work, dates or commits. At least one authorized release/receiving path must be observed for each distinct active release mechanism; if no production release is appropriate, use an authorized isolated destination with identical mechanism and keep actual production release acceptance separately open.

During the window: zero post-cutover Actions workflow starts in scope; zero unauthorized protected successes; no lost required requests; no unaccounted duplicate privileged effects; no production actor/key exposure; all outages and manual interventions recorded. Report queue latency, actual native minutes, worker utilization, infra failures, assertion failures, cost and maintenance effort. An infrastructure repair may restart observation for affected invariants; ordinary product test failures do not invalidate CI correctness.

## 25. Acceptance suite

Every CI case starts NOT_RUN. Principal records applicability, method, exact source/profile, artifact, outcome and independent reviewer. N/A requires a source-backed reason accepted by the scope owner; it cannot exclude the core no-Actions, authority, failure-blocking or real-cutover requirements.

| ID | Scenario | Required pass condition |
| --- | --- | --- |
| CI-01 | Resolve billed scope | Immutable repo IDs and all remainder rows accounted for; unknowns block final scope closure |
| CI-02 | Map workflows | Every job/trigger/reusable dependency has an explicit responsibility disposition |
| CI-03 | Reconcile billing | Gross/net/credits/currency and snapshot difference retained; no fabricated signing attribution |
| CI-04 | Inspect actual deployment | Server, agent, backend, versions and publisher path observed; label alone not counted |
| CI-05 | Existing local receipt trace | Source → actual execution → receipt → provider check independently mapped |
| CI-06 | Hidden Actions callers | API dispatch, timers, OIDC, artifacts, Pages/scanning and reusable dependencies accounted for |
| CI-07 | Signed webhook | Valid original bytes admitted; modified/unsigned deliveries refuse before work |
| CI-08 | Duplicate webhook | One logical qualification and bounded execution; original event receipts retained |
| CI-09 | Reordered events | Older head cannot become current or replace new qualification |
| CI-10 | Repository spoof | Wrong repo/installation identity refused despite familiar slug |
| CI-11 | Missed webhook | Reconciliation schedules required work once without Actions |
| CI-12 | Hostile metadata | Branch/title/path strings cannot execute shell or escape source root |
| CI-13 | Exact source | Moved refs, missing objects and changed bundles refuse |
| CI-14 | LFS/submodules | Exact authorized inputs captured; absent/private objects not silently omitted |
| CI-15 | Startup environment | Hostile Git/shell config cannot alter source or credentials |
| CI-16 | Trusted policy | Candidate cannot reduce its required evidence manifest |
| CI-17 | CI policy change | Independently reviewed protected activation; old trusted gate tests candidate policy |
| CI-18 | Pipeline execution | Actual Woodpecker run/agent correlation retained, no manual-dispatch-only substitute |
| CI-19 | Linux isolated worker | Host runtime, credentials, sockets and unrelated work inaccessible |
| CI-20 | Privileged payload | Host mount/Docker socket/privilege request refused before launch |
| CI-21 | Fork execution | No privileged secrets/caches; unsuitable venue remains blocked |
| CI-22 | Worker identity | Unenrolled or stale worker cannot accept authoritative attempt or publish result |
| CI-23 | Shared capacity | Two real contenders for final capacity rendezvous; exactly one admitted |
| CI-24 | Mini commitments | CI cannot consume reserved production/inference capacity or alter Principal |
| CI-25 | Native exclusive state | Concurrent jobs cannot share mutable service/keychain/test custody |
| CI-26 | Disk admission | Insufficient scratch/recovery headroom refuses before start |
| CI-27 | Disk failure during work | Honest failure and recoverable cleanup; no false pass or unrelated deletion |
| CI-28 | External volume missing | Refuses fallback onto unintended root filesystem |
| CI-29 | Cancellation | Durable cancel fences late success; physical teardown observed |
| CI-30 | Superseded commit | Old result retained but cannot satisfy latest candidate |
| CI-31 | Duplicate push/PR | Equivalent tests coalesce; distinct release/group obligations remain |
| CI-32 | Unknown changed path | Selector widens checks rather than guessing exemption |
| CI-33 | Mandatory full gate | Focused run cannot satisfy full qualification |
| CI-34 | Cache poison | Untrusted cache cannot supply trusted release evidence or escape extraction |
| CI-35 | Cold cache | Fresh qualified venue completes without developer state |
| CI-36 | Darwin cross-build | Labelled build-only and cannot satisfy native predicate |
| CI-37 | Actual Mac tests | Required Swift/launchd/native behaviors execute on qualified declared venue |
| CI-38 | Architecture distinction | Wrong architecture/emulated evidence refused for native-specific requirement |
| CI-39 | Native unavailable | Aggregate remains non-success; no cross-build or skip substitution |
| CI-40 | Artifact integrity | Modified, incomplete or wrong-source output rejected on receiving |
| CI-41 | Post-grade mutation | Committed input changes invalidate promotion and preserve diagnostic |
| CI-42 | Receipt forgery | Payload-authored success lacks trusted observation and is refused |
| CI-43 | Receipt substitution | Wrong repo/head/base/plan/profile/generation/key refuses |
| CI-44 | Required leaf absent | Missing/skipped/unknown leaf cannot become aggregate success |
| CI-45 | Policy exclusion | Only trusted deterministic applicability proof excludes a leaf |
| CI-46 | Check source spoof | Unapproved publisher's green result cannot satisfy protected source requirement |
| CI-47 | Check name collision | No unintended status/check dual-context ambiguity |
| CI-48 | Late publication | Old pending/success cannot override current selected decision |
| CI-49 | GitHub outage | Retained publication intent recovers without rerunning successful tests |
| CI-50 | Lost publication reply | Readback resolves actual effect without false state or duplicate build |
| CI-51 | Worker SIGKILL | Real death preserves honest outcome, no duplicate custody or premature resource release |
| CI-52 | Server restart | Durable work and pipeline mapping recover without manual relay |
| CI-53 | Timeout vs absence | Expired lease does not prove stopped process; quarantine until reconciled |
| CI-54 | Assertion failure | Failing candidate stays failed; no retry-until-green policy |
| CI-55 | Bounded retry | Infrastructure attempt count and total deadline enforced across restarts |
| CI-56 | Recovery storage | Near-capacity state still permits admitted cleanup and publication accounting |
| CI-57 | Signer isolation | Ordinary PR cannot read/use signing, notarization or check-publisher credentials |
| CI-58 | Release authority | Tag/test pass alone cannot authorize signing or destination mutation |
| CI-59 | Signing lineage | Pre/post signing/package/notarization digests and exact source retained |
| CI-60 | Ambiguous notarization | Existing request reconciled; no blind duplicate submission |
| CI-61 | OIDC replacement | Every Actions identity consumer has qualified supported replacement or explicit blocking state |
| CI-62 | Native receiving | Clean install/upgrade/recovery meets inherited contract, not just successful build |
| CI-63 | Cross-repo receiving | Org checks consume pinned product bytes and execute their own assertions |
| CI-64 | Site deployment | Preview/production separation and exact release outcome preserved; no duplicate integration effect |
| CI-65 | Render/media parity | Relevant fonts/codecs/browser/golden obligations retained |
| CI-66 | Schedule/rerun | Actual non-Actions occurrence and authenticated rerun work with durable dedupe |
| CI-67 | Merge queue | If used, exact synthetic group passes; individual PR result cannot substitute |
| CI-68 | Protection snapshot | Effective rules/reviews/source bindings/bypasses captured and preserved |
| CI-69 | Cutover interruption | Kill between provider mutations; restart retains enforced freeze and reconciles |
| CI-70 | Failure blocks merge | Actual failing canary cannot merge under replacement rules |
| CI-71 | Worker outage blocks merge | No fabricated success or protection removal to resolve pending state |
| CI-72 | Actions-disabled merge | Real authorized PR passes and merges with Actions disabled |
| CI-73 | No dispatcher dependency | Actual webhook/schedule/status/release route has no Actions courier |
| CI-74 | Other branch triggers | Disabled provider setting prevents old workflow copies from running |
| CI-75 | Rollback | Last qualified owned CI restored or merges paused; no silent Actions reenablement |
| CI-76 | Backup restoration | Fresh control plane recovers without Actions/checkouts and fences old authority |
| CI-77 | Secret/log access | Cross-repo/public access and secret-bearing logs refused or contained with evidence |
| CI-78 | Retention/cleanup | Only eligible owned data retired; active/release/failure evidence obligations preserved |
| CI-79 | Seven-day real operation | Required real workload, zero new Actions starts and intervention record completed |
| CI-80 | Final accounting | Every scope row closed, costs reconciled honestly, remaining external acceptance separately named |

### 25.1 Deliberate-defect suite

Introduce each defect only in an isolated test variant, show the named behavioral case fails, and restore clean source. Mutation tests do not replace live external witnesses. A mutation that does not compile does not prove the behavioral defense.

| ID | Deliberate defect | Required detection |
| --- | --- | --- |
| CM-01 | Ignore webhook signature | CI-07 rejects forged admission |
| CM-02 | Deduplicate by branch name only | CI-09/30 detect old-head reuse |
| CM-03 | Let candidate select policy revision | CI-16 detects self-exemption |
| CM-04 | Treat skipped required leaf as passed | CI-44 fails |
| CM-05 | Ignore receipt head or repository | CI-43 fails |
| CM-06 | Give payload publisher credentials | CI-42/57 detect forbidden authority reachability |
| CM-07 | Remove final-capacity serialization | CI-23 rendezvous test detects oversubscription |
| CM-08 | Release resources on timeout alone | CI-53 detects surviving owned process |
| CM-09 | Permit late success after cancellation | CI-29 fails |
| CM-10 | Share untrusted cache with release lane | CI-34 detects poisoned input promotion |
| CM-11 | Count cross-build as native evidence | CI-36/39 fail |
| CM-12 | Publish before artifact integrity check | CI-40 fails |
| CM-13 | Ignore post-grade source drift | CI-41 fails |
| CM-14 | Drop outbox on publisher restart | CI-49/50 detect lost visible result |
| CM-15 | Blindly repeat notarization on timeout | CI-60 detects duplicate effect |
| CM-16 | Remove all checks during cutover | CI-69/70 detect mergeable unqualified interval |
| CM-17 | Restore stale controller without fencing | CI-76 detects dual publication authority |
| CM-18 | Allow new admission to consume cleanup reserve | CI-56 detects stranded recovery |
| CM-19 | Accept same-named check from wrong publisher | CI-46 fails |
| CM-20 | Reintroduce Actions courier after cutover | CI-73/79 detect execution/dependency regression |

## 26. Principal's required handoff

Return one self-contained Markdown packet with inline evidence sufficient for an offline reviewer. Large binary artifacts may be supplied through authorized immutable storage, but the packet must contain their manifests, provenance, receiving observations and exact retrieval contract. Do not embed private keys, bearer tokens, signed temporary download URLs or live secrets.

Required contents:

1. Achieved increment, exact source heads, deployed component versions and current acceptance state.
2. Frozen repository scope and full original-to-replacement workflow responsibility map.
3. Current source/ownership map: actual Woodpecker orchestration, trusted controller, workers, storage and publisher; no labels masquerading as proof.
4. Trust, credential, isolation, release and shared resource contracts with known boundaries.
5. Complete relevant source/config changes and baseline bytes, including protected policy and provider before/after snapshots.
6. Exact plans, signed receipts with public verification material, complete raw logs, failed candidates and corrections.
7. Actual Linux/Mac, webhook, fork/hostile input, protected-failure, outage and Actions-disabled merge witnesses.
8. Signing/release/receiving and OIDC migration dispositions, with unsupported cases explicitly held.
9. Every CI-01–CI-80 and CM-01–CM-20 disposition, method, evidence identity and review owner.
10. Cutover phase log, rule source identity, rollback test, backup restoration, retained old-run/effect reconciliation.
11. Seven-day observation and billing reconciliation, hardware/maintenance assumptions and remaining costs.
12. Retired workflows/credentials/schedules and surviving external dependencies, with ownership and reason.

Provide byte counts and SHA-256 digests for every embedded body and for the complete packet in its delivery message. Include an offline verifier and corruption tests for source, attribution, missing required bodies and altered evidence. Internal digest consistency is not independent source provenance or signature trust; state those layers separately. Preserve the original claim and its correction instead of editing history into a clean narrative.

Do not claim another actor has received or accepted the packet until actual acknowledgment exists. Publish through established authorized review channels. This prepared brief itself does not send a message or change provider settings.

## 27. Completion and limits

The commission is complete only when every repository in the approved scope has mapped responsibilities, a qualified Woodpecker path, preserved protected merges, disabled Actions, verified absence of dispatch/artifact/OIDC dependencies on Actions, retired unused configuration/credentials, recovery evidence and the actual sustained observation gate.

A native prerequisite still blocked by venue or authorization keeps the corresponding repository open. A necessary external service such as GitHub source hosting, Apple notarization or the existing website host may remain; list it honestly. Zero Actions execution is not zero external dependencies or zero infrastructure cost.

The Operator should be able to work normally: code enters review, the right tests run on the right venue, failures remain blocked, successful qualified changes merge under independent review, and routine outages recover without manual relaying. The bill must reflect that migration rather than a duplicate CI deployment.

## 28. Decision register

| Decision | Binding disposition |
| --- | --- |
| CI orchestrator | Woodpecker; qualify existing deployment first |
| GitHub role | Source/review/protected merge retained; Actions execution retired |
| Product architecture | Go organizational control, Swift app; existing non-runtime repo languages preserved |
| Required result | Trusted exact-source aggregate; external review remains separate |
| Linux execution | Qualified disposable VM boundary; Firecracker optional implementation after KVM proof |
| Native execution | Actual qualified Mac lane; cross-build never substitutes for native requirement |
| Signing | Restricted effect-authorized lane, not ordinary PR secrets |
| Qwen | Optional advisory log/cost assistance only; no gate or authority decisions |
| Procurement | Measured proposal under existing spend authority; no purchase assumed |
| Cutover | Enforced freeze, durable phased mutation/readback, no unprotected interval |
| Rollback | Pause/restore owned CI; Actions reenablement is explicit bounded exception |
| Success | All scope closed plus real protected merges and seven-day observation |

## Appendix A. Illustrative wire shapes

These are semantic examples, not deployed schemas or valid credentials. `example-*` identities and digests are placeholders. Map to existing receipt formats and publish versioned actual schemas during Increment 0; do not create an incompatible parallel ledger just to copy this example.

```json
{
  "schema": "zeo.ci-qualification-request/v1",
  "repository_id": "example-provider-repository-id",
  "logical_id": "example-qualification-id",
  "event_class": "pull_request",
  "source": {
    "base_sha": "example-full-base-sha",
    "head_sha": "example-full-head-sha",
    "tested_sha": "example-full-tested-sha",
    "bundle_sha256": "example-source-digest"
  },
  "policy_sha256": "example-protected-policy-digest",
  "plan_sha256": "example-expanded-plan-digest",
  "required_evidence": ["linux-go-full", "macos-native-required"],
  "trust_class": "untrusted-pr",
  "release_authority": null
}
```

```json
{
  "schema": "zeo.ci-publication-intent/v1",
  "repository_id": "example-provider-repository-id",
  "target_sha": "example-full-tested-sha",
  "context": "example-protected-qualification",
  "expected_app_id": "example-enrolled-app-id",
  "decision_revision": 2,
  "qualification_id": "example-qualification-id",
  "verified_receipts": ["example-linux-receipt-digest"],
  "missing_requirements": ["macos-native-required"],
  "decision": "BLOCKED",
  "reason": "qualified_native_venue_unavailable"
}
```

A BLOCKED internal decision maps to a provider representation that cannot satisfy the required gate. Do not map it to neutral/skipped success. Exact provider status/check APIs and supported rerun behavior must be qualified against the installed integration.

## Appendix B. Evidence basis and source limits

- **Operator direction in this conversation:** retire Actions entirely where Woodpecker supplies the required behavior; prioritize Runtime/org; preserve owned Mac/Linux capacity and protected review; make a detailed Principal brief at the supplied staffing brief's level.
- **Reference document:** `ZEO-RUNTIME-STAFFING-AND-ALLOCATION-PRINCIPAL-BRIEF-2026-09-11(2).md`. Used for role, authority, durable work, capacity, staged delivery and evidence depth. It is not modified by this commission.
- **Supplied local inference packet:** `ZEO-RUNTIME-LOCAL-INFERENCE-IMPLEMENTATION-2026-09-13-REV-2.md`, SHA-256 `b1167db78e8ba8aa334ad2e33805c323a9118ac0c0d705245e81da6fad13a55e`. Its reports of local qualification and unresolved shared-resource integration inform the baseline; they do not establish current provider enrollment or all-repository coverage.
- **Supplied billing snapshots:** approximate gross/net calculations are explicitly based on the Operator's figures. No authenticated billing export was obtained in writing this brief.
- **Primary technical references checked for this document:** GitHub required-check semantics, webhook validation and disabling Actions; Woodpecker upstream project; Firecracker upstream architecture. Links appear at the relevant claims. Apple documentation is provided for implementation qualification; this brief does not certify a particular installed signing workflow.
- **Version limitation:** direct Woodpecker backend/forge documentation pages were not retrievable in this preparation. No exact current backend support, flag syntax, GitHub App mode, merge-queue compatibility or automatic cancellation feature is asserted from those unavailable pages. Principal must pin and inspect the actual installed release and its source/docs, then prove behavior. The selected architecture does not depend on inventing a built-in feature.
- **Scope of preparation:** this document is a specification. It does not claim live repository inspection, procurement, independent signature verification, CI execution, receipt publication, branch setting changes, another actor's acknowledgment or acceptance.

**Prepared outcome:** a bounded, verifiable migration from paid Actions execution to owned Woodpecker execution, with all original correctness and authority obligations preserved.

