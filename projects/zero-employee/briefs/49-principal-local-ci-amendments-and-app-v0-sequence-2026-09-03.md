---
genre: principal-disposition
project: zero-employee
scope: "runtime:local-ci-control-plane; host:container-substrate-isolation; delivery:APP-V0-sequence"
created: 2026-09-03
updated: 2026-09-03
status: SPARRING_REVIEW_REQUESTED
authority: "Principal zep4 disposition of the exact-head Sparring verdict on brief 48 plus Operator direction that local CI use APP-V0; no install, credential, provider-setting, merge, or implementation authority."
correlation_id: corr_local_ci_woodpecker
supersedes_for_execution: "brief 48 sections 2.1, 3.2-3.3, 4.1-4.2, 6.2, 7 and 12 where this disposition is more specific"
org_provider_main: a9e4adf1628ed1c9115a476966c6b5e5504f701f
work_provider_main: c0732cea5ade754fe7abc07e604cedd185503c1d
sparring_verdict: "rodriveracom/org-zeroemployeeorg PR #379 comment 5520057377"
related_programs: [APP-V0, LC0, Unit-2C, Unit-7, zeo-app]
---

# Principal disposition — isolate local CI and put APP-V0 in front of GitHub

**Created:** 2026-09-03 · **Last-updated:** 2026-09-03 · **Status:** `SPARRING_REVIEW_REQUESTED`

## Outcome

Both Sparring amendments to brief 48 are adopted. The Operator's subsequent direction
is also adopted and sharpens the credential decision:

> APP-V0 is the only GitHub-facing control plane for local CI. Woodpecker's built-in
> GitHub OAuth driver is prohibited for this program.

Woodpecker remains the preferred execution engine only if LC0 proves it can operate
behind APP-V0 without holding a GitHub user OAuth credential. The admissible candidate
is an APP-V0-backed adapter/addon or an equally narrow no-forge execution path. Current
Woodpecker forge addons are explicitly experimental upstream. If that seam is not small,
stable and fail-closed, the engine decision falls to Buildbot. We do not weaken APP-V0
to save the preferred product choice.

Local CI does not begin provider-connected operation before APP-V0 has hands: a concrete
GitHub App client, real check-run emission and re-fetch, exact-head merge effect,
packaging/custody, and a live end-to-end fixture. Until then, GitHub Actions remains the
working CI provider.

The revised topology is:

```text
GitHub
  |
  | GitHub App events and short-lived, down-scoped installation tokens only
  v
APP-V0 concrete provider boundary
  |-- validates exact repository/head/base/candidate generation
  |-- requests local verification
  |-- re-fetches VerificationReceipt
  |-- projects App-owned check runs
  |-- later performs separately authorized exact-head merge
  v
provider-neutral ZEO CI adapter
  v
Woodpecker candidate OR Buildbot fallback
  v
dedicated colima-zeoci Linux VM + dedicated zeoci macOS account

EXCLUDED:
  colima-coolify production VM
  OrbStack
  Rod/Master/Sparring GitHub identities
  Woodpecker GitHub OAuth
```

Brief 48 remains the reviewed architecture record. This brief is the operative delta;
where they differ, this disposition governs implementation.

## 1. Disposition of Amendment 1 — blocking substrate isolation

### 1.1 The original capacity claim was false

Brief 48 recorded that Colima was installed and proposed running the Woodpecker server
and Linux agent in it. It did not enumerate profiles or Docker contexts. The Sparring
did, and the Principal repeated the probes at 2026-09-03T03:53:53Z:

```text
colima status
  FATAL: colima is not running

colima list
  coolify  Running  aarch64  4 CPU  8 GiB  100 GiB  docker

docker context show
  colima-coolify

docker context ls
  colima-coolify *  unix:///Users/rodbot/.colima/coolify/docker.sock
  default            unix:///var/run/docker.sock
  orbstack            unix:///Users/rodbot/.orbstack/run/docker.sock
```

The apparent contradiction is itself instructive: unqualified `colima status` inspects
the default profile while another named profile is live. A presence check for the
binary, or even an unqualified status check, is not capacity evidence.

The active `colima-coolify` context contained twelve running containers, including the
profrod-site Supabase database, Studio, Kong, Auth, Realtime, Storage, Analytics and
supporting services. Several reported thirteen days of uptime. Docker reported 17.9 GB
of images. This is a foreign production substrate, not spare fleet capacity.

OrbStack 2.0.5 is also installed and exposes a Docker context. Its presence creates a
second accidental scheduling target. Nothing in brief 48 selected or excluded it.

### 1.2 Binding cure

LC0 gets a dedicated Colima profile and Docker context:

```text
Colima profile: zeoci
Docker context: colima-zeoci
Expected socket: an exact path below ~/.colima/zeoci/
Owner: dedicated local CI service account/control process
Initial Linux workflow concurrency: 1
```

The exact socket path must be observed from the created context; the example above is
not authority to invent it. Every service command addresses `--context colima-zeoci`
or an equivalent service-local `DOCKER_CONTEXT=colima-zeoci`. No implementation relies
on the interactive user's active Docker context.

Initial requested ceiling for the spike is at most 4 CPU, 12 GiB memory and 40 GiB
virtual disk. LC0 must measure whether those values are sufficient before adopting
them. The profile may be made smaller; any increase requires a new capacity observation
because disk is already constrained. The native macOS agent remains outside Colima and
under its separately isolated `zeoci` account.

The following are categorically excluded:

- profile `coolify`;
- context `colima-coolify`;
- context `orbstack`;
- context `default` unless a later packet proves what endpoint it resolves to;
- any Docker socket not equal to the registered `colima-zeoci` endpoint;
- host mounts into profrod-site, Coolify, Supabase, actor worktrees or personal homes;
- shared networks, volumes, images-as-authority, container names or Compose projects
  with the production profile.

No LC0 command may stop, restart, prune, inspect for cleanup, alter, or otherwise act on
the Coolify profile. Read-only census in this disposition is evidence, not continuing
authority to monitor that project.

### 1.3 New refusal probes

Add these before any Woodpecker/Buildbot workload runs:

29. With the interactive active context deliberately set to `colima-coolify`, LC0 still
    targets only the exact registered `colima-zeoci` endpoint, or refuses before a
    Docker API call.
30. A configured context of `default`, `orbstack`, a missing context, or a context whose
    endpoint differs from the registered socket refuses with
    `ci.substrate.context_mismatch`.
31. A missing/stopped `zeoci` profile becomes `INFRASTRUCTURE_UNAVAILABLE`; the runner
    does not fall back to another context.
32. Before/after censuses prove container IDs, start times, networks and volumes in
    `colima-coolify` are unchanged by the LC0 fixture.
33. Cleanup and low-disk recovery enumerate only positively owned resources from
    `colima-zeoci`; an attempted broad Docker prune is unreachable.
34. A forged workflow label cannot select a foreign Docker endpoint.
35. `zeo ci doctor` reports every profile/context independently and refuses the phrase
    "Colima available" without naming the admitted profile and endpoint.

## 2. Disposition of Amendment 2 — moving host observations

Adopted. A host-capacity number must carry its observation time and must be re-read at
admission.

At 2026-09-03T03:53:53Z, the repeated observations were:

| Fact | Brief 48 observation | Repeated observation |
| --- | ---: | ---: |
| Docker client | 29.7.2 | 28.5.2 |
| Docker server on active context | not recorded | 29.5.2 |
| Data volume used | 310 GiB | 324 GiB |
| Data volume available | 113 GiB | 99 GiB |
| Data volume use | 74% | 77% |

The values moved materially during one review window. The bytes do not establish why;
APFS accounting, production workload and other host activity remain possible causes.
They do establish that a static number in a brief is not an admission fact.

LC0 therefore re-observes at least:

```text
timestamp
data-volume total/used/available/use-percent
all Colima profiles and their resource ceilings
all Docker contexts and exact endpoints
target profile state
CI-owned image/volume/cache use
foreign-profile exclusion result
```

The earlier proposed 85% admission stop and 90% emergency stop remain ceilings for
review, not accepted law. With only about 99 GiB reported free and a proposed 40 GiB CI
VM disk, LC0 must model sparse-image growth and demonstrate that refusal happens before
host pressure affects production or actor sessions.

## 3. APP-V0 state — what is real and what is not

### 3.1 Real, integrated decision machinery

Work main `c0732cea5ade754fe7abc07e604cedd185503c1d` contains APP-V0 Sections A-C:

- App JWT and installation-token request construction;
- durable exact-head authority validation;
- trusted publisher App integration-ID checks;
- deterministic Check Run specifications;
- external-ID/details-digest convergence;
- re-fetch verification through the one shared `TrustedCheckRun` and
  `RequiredChecksEvidence` model.

These are tested, integrated bytes. They are not a live service.

### 3.2 Missing hands

The non-test `internal/delivery` package contains no concrete live HTTP provider client.
`EmitDeliveryChecks` accepts a `CheckRunPublisher` interface; its own comment says the
production implementation would call GitHub and that tests use fakes. No concrete
publisher, executable delivery command, running daemon, or Section D merge effect exists
on work main. No APP-V0 D/E remote branch was observed in the current ref census.

Therefore APP-V0 cannot merge PR #379, post a real check run, or trigger local CI today.
Using `gh` manually and calling it APP-V0 would be false attribution.

### 3.3 App registration and installation truth

Corpus main records in
`projects/zero-employee/sow/autonomous-delivery-t1/autonomous-delivery-t1-SOW-03-app-v0-permission-floor-and-receipt-routing.md`
that GitHub App ID `4796237` was registered and verified by message
`msg_7b3d8e52`. That is durable evidence and contradicts a categorical claim that no App
was registered.

The repeated command:

```text
gh api /repos/rodriveracom/zero-employee/installation
```

returned `401` with "A JSON web token could not be decoded" under the active
`matorclawson` OAuth token. GitHub documents that this endpoint requires GitHub App JWT
authentication. `/user/installations` also refused because the token was not a GitHub
App user token. These observations prove the current credential cannot inspect the
installation. They do **not** prove installation absence.

The honest state is:

```text
App registration: durably recorded as complete, App ID 4796237
Live selected-repository installation: UNKNOWN_FROM_CURRENT_CREDENTIAL
Concrete APP-V0 provider implementation: ABSENT_ON_WORK_MAIN
APP-V0 executable end-to-end effect: NOT_AVAILABLE
```

APP-V0 D/E must verify installation through the App's own credential boundary without
exposing the key to an actor or model.

## 4. APP-V0 becomes the exclusive GitHub boundary

Brief 48's dedicated machine-user OAuth proposal is withdrawn. It was an honest attempt
to fence Woodpecker's upstream requirement, but it would still introduce a second,
broader GitHub authority beside the already-governed App.

The local CI system must instead consume these APP-V0 services:

1. GitHub webhook/event authentication and reconciliation;
2. repository, ref, pull-request and candidate observation;
3. a short-lived installation token down-scoped to the selected repository and
   read-only contents for source fetch;
4. exact `VerificationRequest` admission;
5. App-owned check-run creation and re-fetch;
6. separately authorized exact-head merge and post-merge certification.

Woodpecker receives no GitHub OAuth client, user token, webhook, merge permission,
status permission, review identity or installation private key. Its job is local
execution and run observation only.

### 4.1 Woodpecker compatibility gate

Woodpecker normally links permissions, repository discovery, clone credentials and
events to a forge. Its official custom forge-addon interface can replace that seam, but
the same documentation labels addons experimental and warns they may access sensitive
authentication material.

LC0 therefore begins with a no-mutation compatibility spike, **LC0-P0**, before any
server is commissioned:

- prove whether a Woodpecker 3.18-compatible addon can implement the minimum forge
  interface by calling APP-V0 without receiving the App private key;
- prove APP-V0, not the addon, validates webhooks and mints each short-lived down-scoped
  clone token;
- prove the addon cannot emit GitHub statuses, request reviews, merge, enumerate
  unregistered repositories or persist the clone token after the job;
- pin the addon API/version and demonstrate fail-closed behavior on Woodpecker upgrade;
- measure the code and maintenance surface against a Buildbot adapter performing the
  same provider-neutral `VerificationRequest` contract.

If the Woodpecker addon requires user OAuth, durable GitHub credentials inside
Woodpecker, a public Woodpecker webhook, or a large fork of Woodpecker, P0 refuses
Woodpecker. Buildbot becomes the selected engine without another Principal round,
provided its adapter passes the same APP-V0 and worker-isolation probes. If neither
passes, the packet returns for ruling.

This is not indecision. The execution engine is subordinate to the established security
boundary, and the moving upstream integration fact cannot be settled honestly without a
small executable probe.

## 5. Revised sequence

The dependency map must show one executor and this order:

```text
G0     Integrate brief 47 candidate-freshness disposition
APP-D  Concrete GitHub App provider clients + SHA-fenced merge effect
APP-E  Packaging, launchd/service boundary, key custody, runbook
APP-L0 Emit and re-fetch real App-owned checks on a no-merge fixture
APP-L1 Execute one governed exact-head merge + post-merge certification fixture
LC0-P0 Falsify Woodpecker APP-V0 addon seam against Buildbot fallback
LC0-S  Create isolated zeoci substrate + doctor + backup/retention
LC1    Shadow local CI against hosted Actions
LC2    VerificationReceipt and App-owned local-CI projections
LC3    Required-check cutover
```

APP-D and APP-E remain Master work under their existing packet; this disposition does
not silently expand their lease. Operator participation is limited to the already-known
key-custody/install verification and required-context settings ceremonies when exact
accepted bytes are ready. The Operator does not hand a key to a model or run routine
effects.

LC0-P0 may be researched before APP-L1 only as read-only source/API work. It may not
connect a repository, create OAuth credentials, register a webhook, start a persistent
CI server, or call a live GitHub effect. No local CI clock starts while APP-V0 is still a
kernel without hands.

## 6. Additional acceptance probes

Add to brief 48's original twenty-eight and section 1.3 above:

36. A Woodpecker built-in GitHub OAuth configuration is rejected by policy and by the
    deployment gate.
37. Rod's, Master's, Sparring's or a CI machine user's OAuth token cannot satisfy the
    APP-V0 provider credential contract.
38. The CI engine receives a per-job, repository-selected, contents-read token and no
    broader installation token.
39. Token expiry or revocation during clone fails the job without retrying under a
    broader identity.
40. The CI engine and addon cannot create a Check Run or commit status directly.
41. A forged CI success cannot cause APP-V0 to emit `zeo/verify-*` without a matching
    durable `VerificationReceipt` at the exact candidate generation.
42. An addon crash, version mismatch or RPC protocol drift becomes
    `INFRASTRUCTURE_UNAVAILABLE`, never a hosted-OAuth fallback.
43. APP-L0 proves the real publisher and fetcher against GitHub; deleting the concrete
    network call makes the fixture fail before it is restored.
44. APP-L1 proves the accepted head, not merely the provider merge commit, is contained
    on protected trunk and post-merge gates certify the integrated state.
45. The installation-inspection probe authenticates as the App and distinguishes
    not-installed, not-selected-for-repository, insufficient-permission and credential
    failure without conflating their status codes.

## 7. Immediate disposition

1. Brief 48 is co-signed only through this delta. The blocking amendment is discharged
   in design, pending exact-head Sparring attestation.
2. PR #379 must be updated after rebasing onto current `origin/main`; the old verdict
   remains historical evidence at its old head and cannot approve the new generation.
3. Runtime Sparring reviews only this delta and the resulting PR head.
4. Runtime Master adds the sequence and exclusive ownership rows to the dependency map.
5. No actor uses `gh pr merge`, Woodpecker OAuth, `docker` against the active user
   context, `colima-coolify`, or OrbStack for this program.
6. PR #379 remains integration-pending until APP-V0 can execute its merge. If APP-V0 is
   not yet live, that is a truthful blocked dependency, not permission to restore a
   manual merge path.

## 8. Primary external references

- Woodpecker, [GitHub OAuth requirement and GitHub App exclusion](https://woodpecker-ci.org/docs/administration/configuration/forges/github)
- Woodpecker, [experimental forge addons and security warning](https://woodpecker-ci.org/docs/administration/configuration/addons)
- Woodpecker, [developing a forge addon](https://woodpecker-ci.org/docs/development/addons)
- Woodpecker, [unisolated local backend](https://woodpecker-ci.org/docs/administration/configuration/backends/local)
- GitHub, [repository installation endpoint authentication](https://docs.github.com/en/rest/apps/apps#get-a-repository-installation-for-the-authenticated-app)
- GitHub, [installation-token repository and permission down-scoping](https://docs.github.com/en/apps/creating-github-apps/authenticating-with-a-github-app/generating-an-installation-access-token-for-a-github-app)

## 9. Evidence limits

This disposition verifies local host state, repository bytes and current upstream
documentation. It does not claim the `zeoci` profile exists, Woodpecker can satisfy
LC0-P0, Buildbot already has a compliant adapter, the GitHub App installation is live,
APP-V0 D/E is implemented, a real Check Run was emitted, or any local CI job ran. Those
are the named gates.
