---
genre: brief
project: zero-employee
scope: "program:INFRA-G0; repository:rodriveracom/zeo-site; amendment:provider-access-ci-and-deployment-ground"
created: 2026-09-05
updated: 2026-09-05
status: SPARRING_REVIEW_REQUESTED
authority: "Operator-directed closure of the zeo-site UNKNOWN in the integrated infrastructure recon. This amendment authorizes exact-head review only; it grants no workflow, ruleset, deployment, Vercel, DNS, credential, merge, or production mutation authority."
correlation_id: corr_infra_failure_domains_20260905
predecessor: projects/zero-employee/briefs/ZEO-RUNTIME-COMPUTE-HOSTING-FAILURE-DOMAIN-RECON-2026-09-05.md
---

# Principal amendment — ZEO Site provider access and deployment ground

**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `SPARRING_REVIEW_REQUESTED`

## Outcome

The `zeo-site` access UNKNOWN in the predecessor is resolved. Both configured GitHub
identities can now read and write the canonical private repository
`rodriveracom/zeo-site`. Its default branch and the local checkout are byte-identical
at `63ae4dabcf3d93f029bf8181848760b3b218d2a6`.

The cost disposition is **NO ACTIONS WORK TO OPTIMIZE**: the repository has no GitHub
Actions workflows and no Actions run history. It contributes zero current Actions
runner executions.

The deployment disposition is **LIVE ON VERCEL, PROVENANCE UNKNOWN**:
`zeroemployee.org` is served by Vercel, but neither GitHub nor the checkout records a
deployment object or Vercel project link that binds the live bytes to the repository
head. Do not add a synthetic workflow solely to make the repository look governed.
Before the next production deployment, create the verification and deployment-receipt
path deliberately, with cost controls present from its first run.

## 1. Provider ground

Observed 2026-09-05 after the Operator restored access:

| Fact | Evidence |
|---|---|
| Canonical repository | GitHub API resolves `rodriveracom/zeo-site` |
| Visibility | `PRIVATE` |
| Default branch | `main` |
| Viewer permission | `WRITE` for both configured GitHub identities |
| Canonical head | `63ae4dabcf3d93f029bf8181848760b3b218d2a6` |
| Commit date | 2026-08-26T23:50:06Z |
| Open pull requests | zero |
| Active Actions workflows | zero |
| Actions run history | zero |
| GitHub deployment objects | zero returned |
| Repository homepage field | empty |

The branch-protection endpoint returned `404`. This amendment records only that no
protection object was readable under the current permission; it does not fabricate
whether the cause is absent protection or insufficient administrative visibility.

## 2. Source shape

The exact provider tree is a Vite/React/TypeScript content site. `package.json` defines
build, typecheck, ESLint, and Vitest commands. The repository has a `Makefile` and
locked npm dependency graph, but no `.github/workflows/` directory and no
`vercel.json`.

The local checkout originally pointed at the retired
`git@github.com:sovereignagents/sa-site.git` remote. After the canonical SSH endpoint
was independently shown to expose the same exact `main` head, the local remote was
corrected to `git@github.com:rodriveracom/zeo-site.git`, fetched, and rechecked:

```text
local HEAD  = 63ae4dabcf3d93f029bf8181848760b3b218d2a6
origin/main = 63ae4dabcf3d93f029bf8181848760b3b218d2a6
worktree    = clean
```

The remote correction changes local Git configuration only. It does not change or
publish repository bytes.

## 3. Live deployment ground

At the observation cutoff:

- `https://zeroemployee.org` returns HTTP 308 to
  `https://www.zeroemployee.org/`;
- the canonical `www` URL returns HTTP 200;
- both responses carry `server: Vercel` and London `x-vercel-id` values;
- DNS resolves the apex to `216.198.79.1` and the `www` name through a Vercel DNS
  target; and
- the live response reported `last-modified: Wed, 02 Sep 2026 02:39:44 GMT`.

This proves the live hosting provider and route. It does **not** prove which Vercel
project owns the deployment, what source commit produced it, whether the deployment
passed the repository's `make verify`, or whether the live bytes equal current
`main`.

The repository contains no GitHub deployment objects. The checkout contains no local
`.vercel/project.json`. The repository homepage does not name `zeroemployee.org`.
Therefore live-deployment provenance remains unknown even though provider hosting is
proven.

## 4. Cost and governance decision

### 4.1 Do not add CI merely for uniformity

With no Actions workflow or run history, `zeo-site` is not part of the current GitHub
Actions bill. A new workflow would increase cost. Uniform appearance is not evidence
and does not justify that increase.

### 4.2 Before the next candidate or production deployment

The first active delivery packet must establish:

1. a deterministic `make verify` contract that actually runs format/lint, typecheck,
   tests, content validation, and production build;
2. a pull-request check with same-PR cancellation and draft suppression from its first
   revision;
3. a final protected-main certification that cannot be canceled;
4. no heavyweight build on `ubuntu-slim` merely because it is cheaper—GitHub defines
   that runner for lightweight automation, not ordinary product builds;
5. exact Vercel project/team identity and the `zeroemployee.org` domain assignment;
6. source commit, build result, deployment ID/URL, observed readiness, and live-byte
   receipt;
7. APP-V0 projection when its production publisher and admission path exist; and
8. a rollback to the previously certified Vercel deployment.

Until that packet, the correct public statement is:

```text
SOURCE_REACHABLE
ACTIONS_NOT_CONFIGURED
LIVE_PROVIDER_VERIFIED
DEPLOYED_SOURCE_UNPROVEN
```

### 4.3 Hosting topology consequence

This evidence strengthens the predecessor's staged decision. `zeo-site` is currently
a web-edge workload that Vercel already serves; it is not evidence for buying a large
combined server. Its first infrastructure need is delivery provenance, not compute
capacity. It remains on Vercel while CI, trusted continuous workers, and any future
data plane are measured and separated by failure domain.

## 5. Acceptance probes

1. Both configured GitHub identities resolve the canonical private repository.
2. `git ls-remote` returns the exact canonical `main` head.
3. Local HEAD and canonical `origin/main` are equal after the remote correction.
4. The workflow API returns zero active workflows.
5. The run API returns total count zero.
6. The deployments API returns no deployment objects.
7. The live apex redirects to the canonical `www` URL.
8. The live canonical URL returns HTTP 200 with Vercel headers.
9. A reviewer refuses any claim that the live response proves the deployed commit.
10. A future CI packet refuses to place the Vite production build on
    `ubuntu-slim` without a separate compatibility and workload ruling.

## 6. Review questions

Sparring must determine:

1. whether the evidence is sufficient to close repository access while retaining
   deployment provenance as unknown;
2. whether absence of workflows and runs is correctly separated from missing
   verification;
3. whether the local remote correction was bounded and recoverable;
4. whether any live-provider header was over-read as source identity;
5. whether the first-delivery acceptance floor is adequate without forcing an idle
   repository to begin spending Actions minutes; and
6. whether `zeo-site` remains correctly classified as web edge rather than a reason
   to co-locate CI, databases, or continuous workers.
