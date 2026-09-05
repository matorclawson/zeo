---
genre: brief
project: zero-employee
scope: "program:INFRA-G0; services:ci,zeo-runtime,profrod-site,zeoconnect,zeo-site,supabase,newsroom; decision:failure-domain-and-capacity-sequence"
created: 2026-09-05
updated: 2026-09-05
status: SPARRING_REVIEW_REQUESTED
authority: "Operator-directed infrastructure recon. This brief authorizes exact-head review only; it grants no server purchase, migration, DNS, database, backup, deployment, credential, runner-registration, or production mutation authority."
correlation_id: corr_infra_failure_domains_20260905
predecessor: projects/zero-employee/briefs/ZEO-RUNTIME-PRIVATE-FLEET-CI-POST-MERGE-AUDIT-AND-CUTOVER-DECISION-2026-09-05.md
---

# Principal recon — compute hosting and failure domains before Hetzner

**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `SPARRING_REVIEW_REQUESTED`

## Outcome

Do not move the fleet onto one large server. First lower the GitHub-hosted CI rate,
leave working Vercel and Supabase production paths in place, and measure the actual
workloads. The first Linux infrastructure purchase, when authorized, should be an
isolated CI executor—not a combined CI, database, website, and ZEO worker host.

The recommended starting topology is:

1. **Vercel remains the public web edge** for `profrod-site`, `zeoconnect`, and
   `zeo-site` until each application has a measured migration case.
2. **Existing Supabase projects remain the data plane** until backup, restore,
   storage, auth, mail, RLS, and rollback are proved. A local Supabase CLI stack is
   not production evidence.
3. **One isolated Linux CI host** runs only candidate-code execution. It receives no
   production credentials and cannot route to production data networks.
4. **A later production worker host** runs continuous ZEO jobs, the future newsroom,
   schedulers, and other trusted long-lived services. It is not a CI agent.
5. **Matormini remains the native macOS execution plane** for Swift, launchd, audio,
   and other Apple-only evidence, under a dedicated identity and workspace.
6. **A dedicated database host is a later, separate decision.** If Supabase is
   self-hosted, it never shares a host with CI and it receives an independent offsite
   backup and restore proof before cutover.

This is initially two Linux failure domains only after both are needed: CI first;
trusted production workers second. Databases stay managed during that transition.
Buying one large dedicated server now would concentrate candidate code, customer
data, deployment control, and continuous ZEO operation into one outage and one
credential boundary.

## 1. Hard-byte inventory at the cutoff

Cutoff: 2026-09-05T20:00:00Z. Provider or local facts observed after this cutoff need
fresh verification.

### 1.1 GitHub Actions cost surface

The Operator's billing view reported USD 22.76 month-to-date across the displayed
private-repository buckets. The observed pre-containment slope was approximately USD
3–5/day, or USD 90–150 over 30 days if unchanged.

CI-C1 already removed repeated same-PR generations and draft execution from the
reachable fleet. The next canary moves only short governance jobs to GitHub's
one-core `ubuntu-slim` runner. GitHub currently lists `ubuntu-slim` at USD
0.002/minute versus USD 0.006/minute for standard private Linux, with each partial
job-minute rounded upward. The largest-corpus canary succeeded in 25 and 63 seconds;
five smaller candidates also succeeded in 13–32 seconds.

This makes immediate cost containment possible without procuring or trusting a new
server. It does not remove the macOS cost, heavyweight product tests, or the
intentional final candidate and protected-main certifications.

### 1.2 `profrod-site`

Provider repository `rodriveracom/profrod-site` was reachable at default-branch head
`ba6d45a407a8bcfbf656bb4acf46447f38b798c0`. GitHub reports the homepage as
`https://profrod-site.vercel.app`.

At that exact head:

- `vercel.json` builds Astro into `dist`;
- Vercel cron routes run daily registration cleanup and Kit synchronization;
- the repository contains a full Supabase migration chain plus browser, server, and
  SSR clients;
- `Makefile` binds deployment to Vercel project `profrod-site` and a dedicated
  Supabase project reference;
- the README says production deployment is an explicit clean-main, provider-identity,
  migration-ledger, full-gate, and live-readiness operation; and
- the recurring GitHub scheduled-publication workflow calls a Vercel deploy hook.

The site is therefore not merely static files. Its migration plan must preserve
server behavior, cron semantics, auth, database policy, and deployment receipts.

### 1.3 `zeoconnect`

Provider repository `rodriveracom/zeoconnect` was reachable at default-branch head
`b9f8c52cf4843567789dea3a2ff4008f1f8e1afd`.

At that exact head:

- `vercel.json` deploys `app/main.py` as a function in London region `lhr1` with a
  300-second maximum duration;
- the deployment tooling names Vercel project `zeoconnect` and requires selection of
  a dedicated Supabase project and organization;
- the database URL shape targets the Supabase pooler;
- a Supabase Postgres 17 migration exists; and
- the repository has no active GitHub Actions workflow.

ZEO Connect is presently a serverless/API plus data-plane workload. Its future
continuous connectors may outgrow a request-bounded function, but that future shape
must not be back-projected onto the current deployment.

### 1.4 `zeo-site`

The Operator identifies the canonical repository as
`https://github.com/rodriveracom/zeo-site` and the production domain as
`https://zeroemployee.org`.

Both configured GitHub identities returned `404` for that repository at the cutoff.
The local directory `/Users/rodbot/code/zeroemployeeorg/zeo-site` points instead to
the retired remote `sovereignagents/sa-site` at local head
`63ae4dabcf3d93f029bf8181848760b3b218d2a6`. Those local bytes describe a Vite/React
site, but they are not admissible evidence of the current provider repository,
workflow, deployment project, or production head.

Disposition: record the Operator-supplied identity, classify current implementation
and CI as `UNKNOWN`, and require read access plus exact provider and live-deployment
receipts before any migration plan includes this service.

### 1.5 Current local container substrate

Matormini's active Docker context is `colima-coolify`. The only Colima profile is
`coolify`, with 4 CPUs, 8 GiB memory, and 100 GiB disk. At the cutoff it hosted two
Supabase-named stacks:

- 10 `zeoconnect` containers, most started about one minute before observation; and
- 12 `profrod-site` containers, with mixed uptime from 23 hours to two weeks.

The instantaneous sample was low-CPU but already included Postgres, Studio, Kong,
Auth, Realtime, Storage, REST, metadata, mail capture, edge runtime, analytics, and
vector components. One instantaneous sample is not a capacity forecast, and container
names do not prove production routing.

Supabase's primary documentation states that its CLI local stack is for development
and testing, is not hardened for production, and must not be exposed to external
traffic. Therefore these running containers are evidence of local workload and blast
radius only—not proof that either product has a lawful self-hosted production data
plane.

## 2. Workload classes that must not be collapsed

| Plane | Examples | Trust and failure shape |
|---|---|---|
| Public web edge | Prof Rod, ZEO site, ZEO Connect HTTP | Internet-facing, deploy/rollback, bursty requests |
| Product data | Separate Supabase projects, auth, storage | Customer data, RPO/RTO, migrations, backup/restore |
| Trusted continuous work | ZEO runtime, newsroom, schedulers, connectors | Long-lived, durable queues, internal credentials |
| Candidate execution | GitHub/Woodpecker CI agents | Runs changing branch code; assume compromise |
| Native Apple evidence | SwiftUI, audio, launchd | macOS-only, local hardware and privacy boundary |
| Control and delivery | APP-V0, CI scheduler, status projection | Authorizes nothing by itself; signs and reports exact state |

Network separation follows the trust boundary, not the repository name. In
particular, CI candidate execution cannot share a Docker daemon, Unix socket,
credential store, or unrestricted network with product databases or trusted ZEO
workers.

## 3. Recommended staged topology

### Stage A — contain spend without infrastructure migration

1. Land the reviewed `ubuntu-slim` substitutions for lightweight jobs.
2. Preserve product, native, release, deployment, and scheduled-effect checks.
3. Record daily GitHub gross amount and run counts for seven days using one fixed UTC
   cutoff; measure the post-change slope rather than the cumulative total.
4. Obtain read access to `rodriveracom/zeo-site` and inventory its exact workflows and
   Vercel project.
5. Inventory current Vercel and Supabase plan cost, traffic, execution duration,
   storage, database size, connection count, backup policy, and restore capability.

No server is needed for Stage A.

### Stage B — isolated CI pilot

Provision one Linux cloud instance only for CI execution. A CPX32 is currently listed
at USD 41.99/month excluding VAT in Germany/Finland; a CCX13 with dedicated vCPU is
USD 50.49/month. The pilot chooses from measured queue and CPU data, not brand or
maximum advertised capacity.

The CI host must:

- run unprivileged, ephemeral per-job containers;
- start at concurrency one;
- receive repository read material and short-lived job credentials only;
- have no route to production databases, Matormini's `coolify` context, or deployment
  secrets;
- clean positively owned workspaces after a retention period;
- keep caches non-authoritative;
- expose queue, CPU, memory, disk, duration, failure, and cleanup metrics; and
- retain a hosted rollback check until three representative good and known-bad
  comparisons agree.

Woodpecker's own architecture separates a server that receives webhooks and schedules
pipelines from agents that execute work. Multiple agents can coexist, and an agent's
default maximum workflow concurrency is one. Preserve that separation: the execution
agent belongs on the CI host; APP-V0 remains the GitHub-facing delivery authority.

### Stage C — trusted continuous-work host

Only when the newsroom, ZEO runtime, connectors, or scheduled business loops need
24/7 Linux availability, add a second Linux instance for trusted production workers
and optionally stateless web services. It may run Coolify, but it must not run a CI
agent or mount the CI Docker socket.

Start with shared-vCPU cloud if measurements show low-to-medium CPU and bursty traffic.
Use dedicated vCPU only when sustained CPU, latency, or queue evidence justifies it.
Hetzner itself characterizes shared instances for low-to-medium traffic and dedicated
vCPU instances for constantly high CPU or high-traffic business workloads.

### Stage D — database decision

Keep managed Supabase through Stages A–C unless its measured cost, data-control need,
or capability boundary justifies self-hosting. Self-hosting moves responsibility for
hardening, upgrades, Postgres maintenance, monitoring, availability, backups, and
disaster recovery to ZEO. Supabase also notes that managed backups do not include
Storage objects, so database and object recovery must be proven separately in either
model.

If self-hosting is selected:

1. add a separate data host or managed Postgres service;
2. isolate each organization/project logically and by credential;
3. use private networking; expose only the governed gateway through TLS;
4. perform encrypted offsite database and object backups;
5. prove restoration into a clean environment before cutover;
6. define RPO, RTO, patching, monitoring, disk-growth, and failover policy; and
7. retain the old managed project until reconciliation proves the new system complete.

## 4. Why one large dedicated server is not the first purchase

Hetzner lists the AX42-1 dedicated server at USD 117.10/month excluding IPv4, VAT, and
a USD 59 setup fee. That is numerically comparable to the uncorrected GitHub Actions
projection, but the comparison is incomplete:

- GitHub compute is metered only while jobs run; a server is charged continuously;
- the server also needs backups, monitoring, patching, incident response, and operator
  time;
- one physical machine is one power, disk, kernel, Docker, and credential failure
  domain;
- candidate CI code is intentionally less trusted than production workloads; and
- a backup stored on the same server is not a recovery boundary.

A dedicated server can become economical later if sustained CI plus trusted worker
load exceeds multiple VPS prices. Even then it requires separate virtual machines and
an off-machine backup/control plane, and CI still must not reach the production/data
VMs. Virtual separation reduces blast radius; it does not remove the physical outage
domain.

## 5. Decision matrix

| Choice | Adopt now? | Reason |
|---|---|---|
| Keep everything on Vercel/Supabase while measuring | Yes | Preserves working production paths during CI containment |
| Use `ubuntu-slim` for proven lightweight GitHub jobs | Yes, after exact-head review | Immediate two-thirds rate reduction per unchanged billed minute |
| One isolated CI VPS | Pilot after Stage A | Cheapest safe infrastructure experiment; no product migration |
| One trusted worker VPS | Later | Needed for 24/7 newsroom/runtime, not justified by CI alone |
| One VPS for CI plus production DB | Refuse | Candidate code and customer data share a failure boundary |
| One large dedicated server for everything | Refuse now | Capacity unmeasured; concentrates outage and compromise |
| Self-host both Supabase projects immediately | Refuse | Backup, restore, storage, auth, mail, monitoring, and HA unproved |
| Keep Matormini for native macOS jobs | Yes | Linux hosts cannot provide Apple-native ground |

## 6. Acceptance evidence before procurement

The infrastructure purchase packet must contain:

1. seven daily GitHub cost/run snapshots after lightweight-runner integration;
2. p50/p95 job duration, queue time, peak concurrency, CPU, memory, and disk by job;
3. Vercel request/function/build/cron usage and current cost by project;
4. Supabase database size, storage size, connection load, backup tier, and tested
   restore receipt by project;
5. current `zeo-site` repository and deployment proof;
6. forecasted newsroom and continuous-runtime CPU, memory, disk, queue, and egress;
7. a network diagram proving CI cannot route to production/data;
8. a credential matrix proving CI receives no production secret;
9. offsite backup destination and a clean-host restoration result; and
10. monthly price including VAT, IPv4, backup storage, object storage, and expected
    operator maintenance—not the server headline alone.

## 7. Primary sources

- GitHub runner specifications and slim limitations:
  <https://docs.github.com/en/actions/reference/runners/github-hosted-runners>
- GitHub runner pricing and whole-minute rounding:
  <https://docs.github.com/en/billing/reference/actions-runner-pricing>
- Hetzner June 2026 cloud and dedicated price table:
  <https://docs.hetzner.com/general/infrastructure-and-availability/price-adjustment/>
- Hetzner shared versus dedicated workload guidance and private networking:
  <https://www.hetzner.com/cloud/>
- Supabase self-hosting boundary and operator responsibilities:
  <https://supabase.com/docs/guides/self-hosting>
- Supabase backup and Storage-object caveat:
  <https://supabase.com/docs/guides/platform/backups>
- Woodpecker server/agent topology:
  <https://woodpecker-ci.org/docs/administration/general>
- Woodpecker agent concurrency and authentication:
  <https://woodpecker-ci.org/docs/next/administration/configuration/agent>

## 8. Review questions

Sparring must attack:

1. whether any current production fact was inferred from local container names;
2. whether the CI host can reach production through an overlooked control-plane or
   cache path;
3. whether the proposed two-host progression creates hidden shared credentials;
4. whether managed Supabase retention creates an unowned cost or recovery gap;
5. whether the newsroom belongs with trusted workers or needs its own data boundary;
6. whether the Woodpecker server itself can remain isolated from untrusted agents;
7. whether a dedicated server becomes economical at a measurable threshold; and
8. whether the plan preserves a rollback path for every migrated service.
