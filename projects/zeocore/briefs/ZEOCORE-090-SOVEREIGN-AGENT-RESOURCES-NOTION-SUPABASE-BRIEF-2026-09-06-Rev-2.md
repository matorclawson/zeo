---
brief: zeocore-090-sovereign-agent-resources-notion-supabase
n: 02
slug: implementation-complete-held-for-protected-review
project: zeocore
genre: brief
created: '2026-09-06'
updated: '2026-09-06'
status: HELD
supersedes: ZEOCORE-090-SOVEREIGN-AGENT-RESOURCES-NOTION-SUPABASE-BRIEF-2026-09-06.md
prepared_by: 'Principal (zeocore), zcp2'
provenance: >-
  Operator-directed implementation against profrodai/zeocore v0.9.0 at
  5d84344cbba3ff4752365bbc6e68eada1eac32f8 and
  profrodai/sovereign-agent-resources main at
  79ad97f1282e0d072a574c0e9b1b31c072ecf852. Three exact-head review
  branches were pushed and hosted CI was re-read on 2026-09-06. No
  independent acceptance occurred because the designated review seats were
  offline; this brief records implementation evidence, not merge authority.
---

# Zeocore 0.9.0 Resources showcase — implementation handover

**Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `HELD`

## Executive outcome

The Zeocore 0.9.0 catalog update and the Notion and Supabase showcase resources
are implemented, pushed, and green at their exact review heads. The work is
intentionally stopped before merge because Resources `main` requires review and
this session had no independent reviewer.

| Unit | Pull request | Exact head | Hosted verdict |
|---|---|---|---|
| Catalog migration | `profrodai/sovereign-agent-resources#12` | `df893d5c2e46e1031e221aed0733e2863dccc8d2` | required checks pass; review required |
| Notion governed upsert | `profrodai/sovereign-agent-resources#13` | `488e0b441b8596ad434bc9583ae389ec0c13e279` | required checks pass; stacked diff clean |
| Supabase bounded data | `profrodai/sovereign-agent-resources#14` | `84fbe5a33c3b92fbb42db2459297c74d21ca8417` | required checks pass; stacked diff clean |

The catalog migration is the base of both example PRs. This preserves the
repository's one-resource-per-PR rule without duplicating or hand-editing the
governed version migration.

## Delivered behavior

### Catalog migration

The repository-owned migration command moved every maintained Zeocore pin and
lock from 0.6.0 to the published 0.9.0 package. The migration head passes
`make validate` and `make check-all KEEP_GOING=1` across all maintained catalog
projects.

The gate did not catch one stale tutorial output line: its dependency was 0.9.0
while its displayed `zeo_core.__version__` result remained 0.6.0. Direct
execution returned 0.9.0. The observed-output line was corrected and both full
gates were rerun. No migration tooling was changed in this resource-scoped
delivery; the blind spot remains a recorded follow-up finding.

### Notion governed upsert

The new resource composes Zeocore 0.9's strict Notion request contracts without
constructing a provider or dispatcher. Its runnable smoke path proves the
operation and connector revision, deterministic destination-bound marker,
source citations, destination-change behavior, strict extra-field rejection,
and zero provider calls.

Its output ends with `mode=SIMULATED_CONTRACT_ONLY`. This is deliberate: the
example teaches safe request construction and governance facts, not a fabricated
claim that an external Notion page was written.

### Supabase bounded data

The new resource injects an in-memory SDK-shaped provider into the released
`SupabaseClient`, then passes the real client into `SupabaseIntegration`. Its
runnable path performs bounded select, insert, and upsert operations through
the public integration surface. It also proves that invalid table identifiers
and excessive row limits fail before execution.

The path records three SDK executions, zero refused-query executions, and zero
network calls. A synthetic credential-shaped canary is absent from results and
representations; a positive control demonstrates that the same detector fires
when deliberately shown the canary. Its output ends with
`mode=IN_MEMORY_PROVIDER_BOUNDARY`.

## Verification receipts

Each branch passed focused smoke execution, `make validate`, and full
`make check-all KEEP_GOING=1` locally. Each exact pushed head then passed the
hosted `offline gate`, `install every project`, and `zeo` jobs. The hosted
certification and upstream-release jobs were skipped by policy, not counted as
passes.

Final audits found no TODO/TBD/elision placeholder, absolute host path, editable
local source, or credential in the changed resource surfaces. Lockfiles resolve
Zeocore 0.9.0 from the package registry.

These receipts prove the repository-defined offline and install contracts. They
do not prove live Notion tenancy, live Supabase RLS, hosted mutation semantics,
or independent design acceptance. No credential was requested because those
claims are outside the brief and unnecessary for the zero-account core paths.

## Disposition and merge order

1. Independently review and merge PR #12 at exactly `df893d5`.
2. Retarget PRs #13 and #14 to updated `main`; reject any diff that contains
   the other example or migration-only files.
3. Require hosted CI at each retargeted exact head, then independently review
   and merge each resource PR.
4. From fresh Resources `origin/main`, run `make check-all KEEP_GOING=1` and
   record the post-merge result.

Head movement invalidates the cited verdict until the changed head is reviewed
and checked. Review protection must not be bypassed to convert this green
implementation evidence into an acceptance claim.

## Durable record

The fuller resume record is
`projects/zeocore/sow/zeocore-resources-integration-showcase/zeocore-resources-integration-showcase-SOW-01-held-for-review.md`.
The initial design brief remains in place and is superseded by this append-only
revision; neither document binds the absent reviewer.
