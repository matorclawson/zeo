---
genre: principal-recon
project: zero-employee
scope: "runtime:local-ci-control-plane; fleet:continuous-integration; host:matormini; delivery:APP-V0"
created: 2026-09-03
updated: 2026-09-03
status: SPARRING_REVIEW_REQUESTED
authority: "Principal zep4 hard-byte recon under Operator direction; architecture and acceptance criteria only, with no install, credential, provider-setting, deployment, or implementation authority."
correlation_id: corr_local_ci_woodpecker
org_provider_main: eb88fed18ae1ed603c99d96e586a81082ecd1dd7
work_provider_main: c0732cea5ade754fe7abc07e604cedd185503c1d
recommended_engine: woodpecker-ci
recommended_topology: "Woodpecker server and Linux container agent in Colima; dedicated unprivileged macOS local agent for trusted native jobs; ZEO owns admission and receipts"
related_programs: [APP-V0, APP-V1, Unit-2C, Unit-5, Unit-7, Unit-11, zeo-app]
---

# Principal recon — local CI on matormini, with Woodpecker as executor and ZEO as governor

**Created:** 2026-09-03 · **Last-updated:** 2026-09-03 · **Status:** `SPARRING_REVIEW_REQUESTED`

## Outcome

Adopt **Woodpecker CI** as the fleet's local open-source CI execution engine, beginning
with `zero-employee` on matormini. Do not adopt it as an authority system, release
system, or second organizational ledger.

The durable boundary is:

```text
GitHub event or ZEO candidate transition
                 |
                 v
ZEO CI admission and scheduler adapter
  exact repo/head/base/plan + trust class
                 |
                 v
Woodpecker execution plane on matormini
  Linux container agent       trusted macOS agent
  Go/Python/TypeScript        Swift/Xcode/native gates
                 |
                 v
Woodpecker run record + logs + artifacts
                 |
                 v
ZEO verifier re-fetches and validates the exact run
  -> durable VerificationReceipt
  -> GitHub App projects App-owned check runs
                 |
                 v
existing APP-V0 review and integration authority
```

Woodpecker answers **whether declared commands ran in a declared environment and what
they returned**. ZEO answers **whether that evidence is admissible for this exact
candidate**. GitHub stores source and receives check projections. None of these facts
alone authorizes review, merge, release, or an external effect.

This decision does not mean "turn GitHub Actions off now." The migration is shadow
first, falsification first, repository by repository. Hosted Actions remain an
independent canary until local execution demonstrates equivalence and failure behavior.
Publication and signing remain separate capability-controlled effects.

## 1. What continuous integration means here

For this fleet, CI is not a green badge and it is not "the tests I ran in my current
worktree." Continuous integration means that every proposed candidate generation is
automatically:

1. fetched by exact remote object identity into a fresh workspace;
2. provisioned from committed lockfiles and declared toolchain versions;
3. checked through the repository's canonical gates;
4. bound to its exact head, target, base/merge-base, plan, platform and executor;
5. recorded with complete results, including skips, timeouts and infrastructure faults;
6. rechecked after protected-trunk integration; and
7. made available to the delivery controller as evidence, never as self-issued authority.

The Operator should eventually see "verification passed" or a useful business
consequence. The Operator should not operate runners, re-run jobs, compare SHAs, inspect
YAML, or click merge.

## 2. Hard-byte census

### 2.1 Matormini

Read-only host probes on 2026-09-03 establish:

| Fact | Observed value |
| --- | --- |
| Hardware | Mac mini `Mac16,11` |
| CPU | Apple M4 Pro, 12 cores: 8 performance + 4 efficiency |
| Memory | 64 GB |
| Architecture | Apple silicon / arm64 |
| Data volume | 460 GiB total, 310 GiB used, 113 GiB available, 74% used |
| Container client | Docker client 29.7.2 installed |
| Linux VM/container substrate | Colima installed |
| Woodpecker | not installed |
| Buildbot | not installed |

The host is large enough for a small local CI fleet, but disk is already the limiting
resource. A Kubernetes cluster is unjustified. Unlimited caches, retained clones and
parallel Xcode builds would turn 113 GiB of free space into an availability incident.

No device serial, hardware UUID, provisioning identifier or account secret belongs in
this record.

### 2.2 Existing CI surface

At the recorded provider heads:

| Repository | Workflow files on `origin/main` | Current hosted execution shape |
| --- | ---: | --- |
| `rodriveracom/org-zeroemployeeorg` | 3 | Ubuntu governance, watchdog and ZEO gates |
| `rodriveracom/zero-employee` | 3 | Ubuntu Python + Go, native `macos-14`, publish, ZEO |
| `zeroemployeeorg/zeocore` | 3 | Ubuntu Python matrix, publish, ZEO |
| `profrodai/sovereign-agent` | 3 | Ubuntu Python/product gates, publish, ZEO |
| `rodriveracom/ducktyper` | 3 | Ubuntu Node/content and release gates, ZEO |

The important favorable fact is that current workflows mostly call repository-owned
commands such as `make verify`, `make verify-python`, `make verify-go`, and the real
macOS gate. The workflows are generally adapters around a gate rather than the only
place the gate exists. `CLAUDE.md` section 6a already makes `make verify` the uniform
project contract. Local CI can therefore change execution providers without redefining
done.

`zero-employee` is the correct first repository because it already spans the target
platforms: Linux-compatible Go/Python gates and a real Apple-silicon macOS gate. It is
also where APP-V0 already verifies exact-head check evidence.

### 2.3 Observed hosted workload

A GitHub REST census sampled the most recent 100 completed workflow runs per repository
from 2026-08-27 onward. These are **elapsed workflow minutes, not billable job-minutes**;
matrix jobs and concurrent jobs make the two differ, and the 100-run cap understates
total volume.

| Repository | Sampled runs | Success | Failure | Approx. elapsed workflow minutes |
| --- | ---: | ---: | ---: | ---: |
| org corpus | 100 | 100 | 0 | 106.8 |
| zero-employee | 100 | 96 | 4 | 103.9 |
| zeocore | 100 | 95 | 3 | 101.5 |
| sovereign-agent | 100 | 92 | 7 | 169.3 |
| ducktyper | 100 | 89 | 11 | 126.5 |
| **Capped sample** | **500** | **472** | **25** | **608.0** |

The sample proves frequency and hostable workload, not a precise invoice. GitHub's
current documentation says standard hosted runners are free and unlimited for public
repositories, while private hosted minutes are quota-bound and then billed; listed
macOS hosted time is materially more expensive than Linux. Self-hosted Actions are not
charged runner minutes, but remain dependent on GitHub Actions as scheduler and control
plane. Therefore the case for local CI is control, latency, reproducibility and native
capacity first; savings are real for private/macOS load but must not be fabricated for
public repositories.

### 2.4 Existing delivery boundary

Work main `c0732cea5ade754fe7abc07e604cedd185503c1d` already carries APP-V0 Sections
A-C:

- `internal/delivery/authority.go` defines the one shared `TrustedCheckRun` and
  `RequiredChecksEvidence` representation;
- evidence is bound to exact head and trusted publisher App integration ID;
- a right-named check from the wrong App ID refuses;
- `internal/delivery/checks.go` emits and then re-fetches
  `zeo/review-accepted` and `zeo/integration-authorized`;
- the re-fetch consumes the existing read-side types rather than minting a second check
  representation.

Local CI must extend this model, not route around it. Woodpecker's own GitHub status is
navigation. The ZEO GitHub App remains the sole publisher of authoritative ZEO check
projections after it validates a local CI receipt.

## 3. Candidate evaluation

### 3.1 Selection criteria

The engine must satisfy the actual fleet, not a generic CI feature checklist:

1. genuinely open-source and self-hostable;
2. low operational burden for one Operator and one Mac mini;
3. Linux container execution for Go, Python and TypeScript;
4. native macOS/arm64 execution for SwiftUI and launchd behavior;
5. exact repository/head triggerability and a readable API;
6. labels and serialization so native work cannot land on the wrong executor;
7. no forced migration away from GitHub;
8. repository-owned configuration and canonical command reuse;
9. observable queues, logs and health;
10. a clean boundary where ZEO can own admission, receipts and provider projections.

### 3.2 Decision matrix

| Candidate | Strength | Disqualifying or material cost | Disposition |
| --- | --- | --- | --- |
| **Woodpecker CI** | Apache-2.0; lightweight Go server/agent; GitHub forge support; Docker and native macOS local backends; labels, workflows, concurrency, CLI/API | GitHub integration needs a broad user OAuth token plus reachable webhook/callback; macOS local backend has no isolation | **Adopt conditionally, with a dedicated machine user, ZEO admission and split trust lanes** |
| Buildbot | Mature open source; highly programmable; native workers; polling can avoid inbound webhook | Configuration becomes a bespoke Python application; more controller code and maintenance before a beginner gets a useful fleet | Reserve as fallback if Woodpecker cannot pass LC0 |
| Jenkins | Mature open source; macOS agents; huge ecosystem | Java controller and mutable plugin estate add a second maintenance product and a broad supply-chain/configuration surface | Reject for this fleet |
| Forgejo Actions | Open source; familiar Actions-style workflows | Requires operating or mirroring into a second forge, creating a competing repository/provider truth before that migration is governed | Reject now; reassess only with a forge-migration decision |
| GitHub self-hosted runner | Fastest workflow reuse; outbound-only; no hosted runner-minute charge | The scheduler, workflow semantics and availability remain GitHub Actions; public forks can execute dangerous code on the host | Transitional fallback only, not the target local CI |

### 3.3 Why Woodpecker wins

Woodpecker is the smallest complete engine that matches both halves of the monorepo.
Official current documentation establishes:

- a server plus one or more agents, with embedded SQLite available for a small install;
- GitHub push, pull-request, release and metadata support;
- multiple workflows, dependencies, matrices, labels and concurrency controls;
- agent selection by `platform`, `backend`, `repo` and custom labels;
- a default agent concurrency of one, adjustable explicitly;
- API and CLI operations to create/start and inspect pipelines;
- Linux container execution and a macOS Apple-silicon agent using its local backend;
- Apache-2.0 licensing.

It is also mostly Go, aligning operationally with zeo-runtime without making a fork or
embedding Woodpecker into the product.

The choice is conditional. LC0 must prove current signed/pinned artifacts run on
matormini, the GitHub integration can be scoped to named repositories, and the API
returns enough exact identity to build a non-circular ZEO receipt. Failure of any of
those conditions reopens the engine decision; it does not invite a silent workaround.

One upstream limitation is especially important: Woodpecker 3.18's GitHub driver
requires a GitHub OAuth App and explicitly says not to substitute a GitHub App. GitHub
documents that OAuth repository scopes apply at user level and that private source-code
access cannot be made read-only. That is weaker than APP-V0's fine-grained GitHub App
boundary. LC0 is admissible only with a dedicated CI machine user whose GitHub access is
limited to the enrolled repositories and which holds no review, merge, administration
or release role after one-time webhook installation. Rod's, Master's and Sparring's
accounts are forbidden. GitHub documents machine users as an accepted CI automation
pattern, but acceptance by GitHub does not make the credential least-privileged.

If Woodpecker cannot operate after repository activation without retaining capability
beyond clone/event receipt, or if a dedicated machine-user OAuth credential is rejected
by security review, Woodpecker fails LC0. The fallback evaluation is Buildbot with a
ZEO-owned GitHub App/poller adapter; the response is not to grant a personal account to
the service.

## 4. Target topology on matormini

### 4.1 Control plane

Run the Woodpecker server as an exact-version, digest-pinned rootless container inside
Colima. Start with its embedded SQLite database on a named persistent volume. Bind its
UI and API to loopback except for a separately governed TLS ingress needed for the
GitHub OAuth callback and webhook.

The ingress mechanism is not selected by this brief. Tunneling a private callback,
opening a router port or publishing a hostname is an external security decision. LC0
must present the exact endpoint, authentication, certificate, webhook validation and
revocation plan before enabling it.

Woodpecker does not provide database backups or archival. A launchd-supervised backup
job must create a consistent SQLite backup and test restore it. ZEO receipts, however,
remain the durable organizational record; loss of the Woodpecker database may lose CI
navigation and logs but must never rewrite what ZEO has already accepted.

### 4.2 Linux container agent

Run one Woodpecker Docker-backend agent inside Colima with labels equivalent to:

```text
platform=linux/arm64
backend=docker
trust=untrusted-verification
host=matormini
```

Initial concurrency is two workflows, not twelve. Reserve host capacity for active
actors and zeo-runtime. Record CPU, memory, disk and queue latency during dogfood before
raising it. Apply explicit CPU and memory limits, no privileged plugins, no host Docker
socket inside steps, no broad host mounts, and no repository or organization secrets in
ordinary verification jobs.

Every image is pinned by immutable digest and must support arm64. A tag such as
`latest`, `v3`, `python:3`, or `golang:latest` is not a reproducible toolchain.

### 4.3 Trusted native macOS agent

Woodpecker's official local backend warning is load-bearing: commands execute directly
as the agent user on the same filesystem with no isolation. A malicious pipeline can
read the agent's configuration and secret. Therefore the macOS agent:

- runs under a dedicated non-admin local account such as `zeoci`, never Rod's account;
- has its own home, temporary root, caches and Keychain;
- cannot read operator, Claude, Codex, GitHub CLI, App-key or production-secret files;
- has no sudo, login shell customization, personal SSH agent or shared worktree access;
- accepts only `trust=internal-native` workflows for explicitly registered private or
  internally authored repository refs;
- uses `WOODPECKER_MAX_WORKFLOWS=1`;
- receives no publishing/signing/deployment secrets;
- removes the fresh job workspace after receipt collection, subject to forensic hold;
- exposes health to the external watchdog and refuses new jobs under disk pressure.

No fork pull request and no arbitrary public contributor branch may schedule this
agent. Native verification for public contributions remains hosted until an ephemeral
macOS virtualization boundary is separately proven. A queue is cheaper than allowing
untrusted code to own matormini.

SwiftUI build/unit tests and command-line Xcode tests belong here. Perceptual UI,
microphone, notification, accessibility and real-device judgments remain their existing
render/listen/operator gates; a headless green build cannot certify experience.

### 4.4 Service supervision and failure truth

The server, agents, backup and disk janitor are launchd-supervised services with
health/heartbeat projection into the existing watchdog/presence program. CI states
must distinguish:

```text
QUEUED
RUNNING
SUCCEEDED
FAILED
CANCELED
TIMED_OUT
INFRASTRUCTURE_UNAVAILABLE
EVIDENCE_INVALID
```

`INFRASTRUCTURE_UNAVAILABLE` is never rewritten as a code failure or a success. One Mac
mini is a single point of availability. When matormini is asleep, offline or broken,
integration waits or uses an explicitly governed hosted fallback; it does not infer a
result.

## 5. ZEO runtime contract

### 5.1 Provider-neutral objects

Add one provider-neutral execution seam rather than importing Woodpecker vocabulary
through the runtime:

```text
CIProvider
  Trigger(exact request) -> ExternalRunReference
  Observe(reference) -> ExternalRunObservation
  FetchArtifacts(reference) -> artifact observations
  Cancel(reference, reason) -> effect receipt
```

The initial adapter is `WoodpeckerProvider`. A future Buildbot, hosted Actions or other
adapter can satisfy the same contract without changing organizational meaning.

The requested run is a `VerificationRequest` containing at minimum:

```text
request_id
repository_id
project_id
trusted_remote
head_sha
target_ref
target_sha
merge_base_sha
candidate_generation
plan_path
plan_digest
required_workflows
required_platforms
trust_class
requested_at
expires_at
causation_id
```

No floating branch name can substitute for `head_sha`. No pipeline's self-reported
environment can substitute for the request.

### 5.2 Verification receipt

After completion, zeo-runtime re-fetches the Woodpecker record and artifacts through a
read-only credential and creates a `VerificationReceipt`:

```text
receipt_id
request_id
provider_kind
provider_instance_id
external_run_id
repository_id
head_sha
target_sha
merge_base_sha
candidate_generation
plan_path
plan_digest
workflow_results[]
platforms[]
executor_ids[]
toolchain_digests[]
source_checkout_digest
started_at
finished_at
conclusion
log_manifest_digest
artifact_manifest_digest
observed_at
observer_identity
```

Acceptance is conjunctive. Every required workflow exists exactly once, ran on an
allowed executor/platform, did not skip a required gate, exited successfully, refers
to the exact head and plan digest, and has internally consistent artifact/log digests.
Unknown or duplicated required results refuse.

The receipt is evidence consumed by the existing delivery authority. It is not a
`ReviewVerdict`, `IntegrationAuthorization`, `PrincipalRelease`, `MergeReceipt` or
`PostMergeCertification`.

### 5.3 Check projection

Woodpecker may publish `ci/woodpecker/...` statuses for navigation during LC0/LC1, but
APP-V0 never trusts those as organizational authority. After receipt validation, the
existing ZEO GitHub App projects exact-head checks such as:

```text
zeo/verify-linux
zeo/verify-macos
zeo/verify-trunk
```

Those checks bind `VerificationReceipt` ID and digest in their external ID/details, use
the same trusted App integration ID as the existing delivery checks, and are re-fetched
through the existing `RequiredChecksEvidence` / `TrustedCheckRun` path. Then, and only
then, `zeo/review-accepted` and `zeo/integration-authorized` may become reachable.

This preserves Section C's single-representation rule. Do not create
`WoodpeckerCheck`, `LocalCheckRun` or another authority-side copy of a check run.

### 5.4 Canonical plans, thin provider adapters

The repository gate remains canonical:

```text
make verify
```

Project-specific targets may partition work for feedback and platform truth, for
example:

```text
make verify-runtime
make verify-app
make verify-protocol
make go-unit1-gate-macos
```

Woodpecker configuration is a thin checked-in adapter that selects a pinned environment
and invokes those targets. It must not duplicate test lists, lint flags or product
meaning already owned by Makefiles/scripts. A later provider-neutral CI-plan schema may
generate adapters only after its digest, renderer determinism and failure probes are
separately accepted.

Path filters may shorten early feedback but cannot redefine completion. Candidate and
protected-trunk certification run every gate required by the repository's governed
plan. Optional dependencies are forbidden for required gates because Woodpecker
documents that absent optional workflows are silently ignored.

### 5.5 Fresh workspaces and dependencies

Every run uses a new clone/workspace. It never symlinks `node_modules`, `.venv`, Go
build output, DerivedData or generated artifacts from an actor's worktree. The fleet has
already paid twice for borrowed dependency trees producing phantom or falsely green
results.

Provision from exact lockfiles before the gate. Cache keys bind at least platform,
architecture, toolchain and lockfile digest. Cache contents accelerate a run; they do
not become evidence. A cache miss or detected corruption retries once from a clean
cache namespace and records that fact.

## 6. Security boundary

### 6.1 Verification is hostile-code execution

CI runs repository code. For public repositories, a pull request may be controlled by
an unknown contributor. GitHub itself recommends against attaching self-hosted runners
to public repositories because fork code can execute dangerous commands on the runner.
Woodpecker gives the same warning for secrets, and gives a stronger warning for its
unisolated local backend.

Therefore trust is an admission fact, not a YAML claim:

| Trust class | Linux container | Native macOS | Secrets/effects |
| --- | --- | --- | --- |
| public fork | allowed only in restricted ephemeral container or hosted fallback | forbidden | none |
| internal candidate | allowed | allowed under dedicated `zeoci` account | verification-only clone credential |
| protected trunk | allowed | allowed | verification-only clone credential |
| publish/release | not a CI lane | not a CI lane | separately authorized Unit 7 effect |

The pipeline cannot promote its own trust class. Admission reads repository policy and
candidate provenance from governed state.

### 6.2 Credential separation

Use three separate identities:

1. Woodpecker forge OAuth/webhook identity: a dedicated GitHub machine user, never a
   human seat account, whose repository membership is restricted to enrolled repos;
   its OAuth scope is still broader than desired and is a declared residual risk;
2. ZEO CI observer: read Woodpecker runs/log manifests, no pipeline mutation except
   separately authorized cancel;
3. ZEO GitHub App: publish ZEO checks and later perform already-governed APP-V0 effects.

No agent receives the GitHub App private key. No verification workflow receives publish,
signing, package-registry or production credentials. Secrets never enter model context,
CI configuration, logs or receipts.

### 6.3 Supply chain and updates

Pin server, agent, clone plugin and build images by version plus image/binary digest.
Record upstream source, license and signature/checksum evidence. A release upgrade is a
reviewed infrastructure candidate with shadow tests and rollback bytes; Woodpecker's
rolling tags are not an update policy.

The upstream 2026 release history includes a security fix for agent-ID spoofing. That is
direct evidence that agent identity must be revalidated at the ZEO receipt boundary and
that unattended floating upgrades are unacceptable.

## 7. Fleet rollout

### LC0 — bounded installation and threat-model spike

Owner: Runtime Master after a specific lease and SOW; Runtime Sparring reviews exact
heads. No repository required-check or merge setting changes.

Deliver:

- pinned Woodpecker server in Colima;
- one restricted Linux/arm64 Docker agent;
- one dedicated-account macOS/arm64 local agent;
- loopback UI/API, proposed governed webhook ingress, health and launchd supervision;
- SQLite backup and restore proof;
- disk quotas/retention and low-space refusal;
- read-only `zeo ci doctor` reporting server, agent, queue, disk, backup and clock state;
- a provider adapter spike that triggers and re-fetches one exact run;
- no CI-to-merge or CI-to-release capability.

### LC1 — zero-employee shadow CI

Run local and hosted gates on the same candidate heads without making local checks
required. Compare:

- exact head and plan;
- required job census, including skips;
- conclusions and known-bad controls;
- logs/artifact digests where deterministic;
- queue time, execution time, CPU, memory and disk growth;
- clean provisioning behavior;
- Linux/arm64 versus hosted Linux/x64 platform deltas;
- native matormini versus hosted macOS deltas.

Shadow acceptance requires at least twenty consecutive candidate/trunk pairs spanning
Python, Go and native macOS, plus every adversarial probe in section 8. The number is a
bounded evidence sample, not a claim of statistical certainty. Any unexplained
divergence resets the consecutive run count after cure.

### LC2 — ZEO receipt and App projection

Implement `VerificationRequest`, `VerificationReceipt`, the Woodpecker adapter and the
three App-owned verification checks. Extend the existing Section C types; do not create
a rival check model. Required-check settings do not change yet.

### LC3 — zero-employee cutover

After exact-head Sparring acceptance:

1. add App-owned local verification contexts to protected-branch requirements;
2. retain hosted Actions as a non-authoritative scheduled and release canary;
3. observe a governed dogfood window;
4. remove duplicate hosted per-push verification only after the local required path,
   outage fallback and post-merge certification are proven;
5. keep publish workflows separate until a release-controller packet replaces them.

The Operator performs at most one provider-settings ceremony at this gate. Routine
operation afterward is unattended.

### LC4 — fleet enrollment

Enroll one repository at a time: org corpus, zeocore, sovereign-agent, ducktyper, then
other registered organizations. Each repository has a committed CI policy declaring
canonical gates, platforms, trust classes, timeouts, resource ceilings, retention and
hosted fallback. A green zero-employee pilot grants no automatic authority over another
organization.

Public repositories keep public-fork native jobs hosted until isolated ephemeral macOS
execution exists. Organization independence is preserved: an org may refuse enrollment
or pin an older accepted local-CI release under its doctrine-distribution policy.

## 8. Acceptance and refusal probes

Each refusal probe is A/A-tested: first prove the known-good fixture can pass, then
introduce only the named defect and prove it cannot yield an admissible receipt.

1. A green run for another head refuses.
2. A green run for the right head but old target/candidate generation refuses.
3. A changed plan digest after trigger refuses.
4. A required workflow absent or skipped refuses; optional syntax cannot launder it.
5. A right-named GitHub check from Woodpecker or the wrong App ID refuses.
6. A Woodpecker run reporting success while one required step is canceled or timed out
   refuses.
7. Duplicate workflow results with divergent conclusions refuse.
8. A forged webhook or injected provider callback creates no admitted run.
9. A provider run ID rebound to another repository/head refuses.
10. Public-fork code cannot acquire the native macOS label or agent.
11. A trusted macOS test proves it cannot read operator GitHub, Claude/Codex, App-key,
    SSH-agent or personal Keychain material.
12. A pipeline cannot alter its own trust class, required workflow census or receipt.
13. A known-bad source mutation makes the intended gate fail; restoring it passes.
14. A symlinked or borrowed `.venv`, `node_modules`, DerivedData or worktree dependency
    is absent from the fresh job workspace.
15. Cache corruption cannot produce success; a clean-cache rerun is separately recorded.
16. Linux/amd64-only images refuse scheduling on arm64 rather than silently emulating or
    skipping.
17. Agent death mid-run becomes infrastructure-unavailable/failed with no success
    receipt; restart does not duplicate authority.
18. Server restart recovers queued/running state honestly and does not invent completion.
19. Loss of webhook delivery is recovered by ZEO/provider reconciliation without a
    duplicate admissible receipt.
20. Base movement invalidates the candidate generation and its prior verification.
21. Protected-trunk post-merge gate runs against the integrated head, not the session
    branch.
22. A failed trunk certification prevents closure and raises a technical incident.
23. Low disk refuses new work before the host volume is exhausted; cleanup targets only
    positively owned CI workspaces/caches under retention policy.
24. SQLite backup restores into a clean test instance and preserves run identity.
25. Woodpecker database loss cannot erase or change a durable ZEO VerificationReceipt.
26. Secrets planted as canaries never appear in logs, artifacts, receipts or model
    messages.
27. Publishing, signing, merge and deployment remain unreachable from both agents.
28. One internal zero-employee candidate reaches required local Linux and macOS checks,
    independent review, APP-V0 integration and post-merge certification with no Operator
    command, CI retry, GitHub Actions inspection or merge click.

## 9. Capacity, retention and availability policy

Initial budgets, to be measured rather than assumed:

```text
Linux workflows concurrently running: 2
Native macOS workflows concurrently running: 1
Repository integration queues: 1 per protected target
CI disk high-water admission stop: 85% data-volume use
CI disk emergency stop: 90% data-volume use
Ordinary successful logs: short governed retention
Failed/incident logs: longer governed retention or explicit forensic hold
Caches: bounded LRU under CI-owned roots only
```

The percentages are proposed starting thresholds, not universal doctrine. LC1 measures
their effect. Cleanup must enumerate and positively prove CI ownership; it never runs a
broad delete against `/`, a user home, the workspace root, or actor worktrees.

Queue priority is: protected-trunk certification, accepted integration candidate,
internal branch feedback, scheduled canary. Priority does not confer authority and
cannot interrupt a running irreversible effect because CI owns none.

Matormini maintenance, sleep and power loss are expected operational conditions. The
status board shows the last completed run, queue age, agent liveness, disk headroom and
next retry. Silence is not success. A vacant/offline agent is not a failed codebase.

## 10. What this brief refuses

- No immediate deletion of GitHub Actions workflows.
- No migration of repositories from GitHub to Forgejo.
- No Kubernetes installation on one Mac mini.
- No public pull-request code on the unisolated macOS backend.
- No runner under Rod's login or with access to agent credentials.
- No Woodpecker authorization through Rod's, Master's or Sparring's GitHub identity.
- No borrowed dependency tree or shared actor worktree.
- No CI-held merge, publish, signing or production credential.
- No Woodpecker status accepted as a ZEO authority receipt.
- No provider YAML becoming a rival definition of `make verify`.
- No green result whose exact head, base, plan, platform, executor and required-job
  census cannot be re-fetched.
- No claim of high availability from one physical host.
- No claim that public-repository hosted Actions currently cost money without billing
  evidence.

## 11. Required Sparring attacks

Runtime Sparring should attempt to falsify:

1. Woodpecker rather than Buildbot is the lowest total operating burden once webhook
   ingress, OAuth and the machine-user residual risk are included.
2. A dedicated macOS account is a sufficient v0 boundary for internally authored code,
   or whether even internal native jobs require a VM.
3. The existing APP-V0 check-run representation can consume the proposed verification
   checks without semantic duplication.
4. The twenty-pair shadow gate is large enough to expose platform/provisioning drift
   and small enough to be actionable.
5. The trust classification cannot be influenced by repository-controlled YAML.
6. SQLite backup/restore plus durable ZEO receipts is adequate for v0 recovery.
7. The ingress proposal can receive GitHub events without placing the Woodpecker UI,
   API or matormini generally on the public internet.
8. The separation of CI from release leaves no current publish workflow silently
   treated as migrated.
9. The disk thresholds and concurrency preserve active seat work on a 113 GiB-free host.
10. Public/open-source fleet enrollment has a complete hosted fallback for jobs barred
    from local native execution.
11. The dedicated machine user's repository membership and OAuth scopes are the minimum
    Woodpecker actually needs, and any write capability is either removed or fenced from
    organizational use.

## 12. Immediate disposition

1. Add this program to the Runtime dependency map as **LC0 Local CI substrate**, not as
   another delivery controller.
2. Keep APP-V0 D/E and current runtime-unit sequencing unchanged until the Master maps
   the new dependency. LC0 can be designed on disjoint org/infra paths, but disjoint
   paths do not create a second executor.
3. After Sparring verdict, commission one LC0 SOW limited to install/runbook, security
   probes, provider adapter spike and doctor output.
4. Do not alter required checks, repository settings or workflows in LC0.
5. Return the one-time OAuth/webhook ingress and later required-context changes to the
   Operator as explicit credential/settings ceremonies only when the mechanisms are
   ready to demonstrate.

The end state is not "our tests run on the Mac mini." It is:

> Every governed candidate is verified continuously in fresh, declared environments;
> ZEO can prove which exact bytes passed which exact plan; native Apple behavior is
> tested locally without granting untrusted code the machine; and the Operator does not
> operate CI.

## 13. Primary external references

- Woodpecker, [general architecture and SQLite](https://woodpecker-ci.org/docs/next/administration/general)
- Woodpecker, [supported platforms](https://woodpecker-ci.org/docs/next/administration/installation/supported-platforms)
- Woodpecker, [GitHub forge integration](https://woodpecker-ci.org/docs/administration/configuration/forges/github)
- Woodpecker, [workflow syntax, labels and platform routing](https://woodpecker-ci.org/docs/usage/workflow-syntax)
- Woodpecker, [workflow dependencies and concurrency](https://woodpecker-ci.org/docs/usage/workflows)
- Woodpecker, [agent configuration](https://woodpecker-ci.org/docs/next/administration/configuration/agent)
- Woodpecker, [Docker backend resource controls](https://woodpecker-ci.org/docs/next/administration/configuration/backends/docker)
- Woodpecker, [local backend and no-isolation warning](https://woodpecker-ci.org/docs/administration/configuration/backends/local)
- Woodpecker, [secrets and pull-request warning](https://woodpecker-ci.org/docs/usage/secrets)
- Woodpecker, [server configuration, storage and status contexts](https://woodpecker-ci.org/docs/administration/configuration/server)
- Woodpecker, [pipeline API](https://woodpecker-ci.org/api)
- Woodpecker upstream, [source and Apache-2.0 license](https://github.com/woodpecker-ci/woodpecker)
- Buildbot, [worker setup and separate-account guidance](https://docs.buildbot.net/current/manual/installation/worker.html)
- Jenkins, [using agents](https://www.jenkins.io/doc/book/using/using-agents/)
- Forgejo, [Actions overview](https://forgejo.org/docs/latest/user/actions/overview/)
- GitHub, [self-hosted runner security warning](https://docs.github.com/en/actions/how-tos/manage-runners/self-hosted-runners/manage-access)
- GitHub, [OAuth scopes and their repository breadth](https://docs.github.com/en/apps/oauth-apps/building-oauth-apps/scopes-for-oauth-apps)
- GitHub, [machine users for CI automation](https://docs.github.com/en/get-started/learning-about-github/types-of-github-accounts)
- GitHub, [Actions billing and usage](https://docs.github.com/en/actions/concepts/billing-and-usage)
- GitHub, [hosted runner specifications and public-repository policy](https://docs.github.com/en/actions/reference/runners/github-hosted-runners)

## 14. Evidence limits

This brief validates architecture against repository bytes, provider observations,
host inventory and primary upstream documentation. It does not attest that Woodpecker
is installed, that the proposed account isolation is sufficient in practice, that
webhook ingress is configured, that a local run matches hosted Actions, that any
required check has changed, or that unattended operation exists. Those are the LC0-LC3
proofs.
