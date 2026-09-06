---
sow: zeocore-resources-integration-showcase
n: 1
schema_rev: 17
project: zeocore
status: HELD
lifecycle: HANDOVER
created: '2026-09-06'
updated: '2026-09-06'
genre: sow
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-zcp2-zeocore-resources-showcase-20260906
work_repo: profrodai/sovereign-agent-resources
work_worktree: /private/tmp/sovereign-agent-resources-zcp2-notion-supabase-20260906
branch: principal/zcp2/zeocore-resources-showcase-20260906
last_host: matormini-01.local
last_head_sow_repo: 273ae7cd2b3e326605c38445928e02bbae8eff97
last_head_work_repo: 84fbe5a33c3b92fbb42db2459297c74d21ca8417
requested_by: operator directive 2026-09-06
issue_first: true
restaufwand: 1
standdown_cause: GATE-CLOSED
standdown_ground: "Resources PR #12 is OPEN at df893d5 with all required checks green and reviewDecision REVIEW_REQUIRED; protected review is unavailable in this session"
next_three_acts:
  - "verify PR 12 head is df893d5 and obtain independent review"
  - "merge PR 12, retarget PRs 13 and 14 to main, and rerun their hosted checks"
  - "merge the two independently reviewed example PRs and run make check-all on updated main"
---

# SOW-01: Zeocore 0.9 Resources showcase held for protected review

## Outcome

The requested implementation is complete on remotely preserved review branches. The Sovereign Agent Resources catalog migration to Zeocore 0.9.0 and two runnable integration examples each have an exact-head PR with hosted CI green. Nothing has been merged or independently accepted: the session had no Master or Sparring reviewer, and the operator's instruction to implement independently did not remove repository review protection or authorize self-approval.

## Exact review surfaces

1. **Catalog migration — PR #12**
   - URL: `https://github.com/profrodai/sovereign-agent-resources/pull/12`
   - Head: `df893d5c2e46e1031e221aed0733e2863dccc8d2`
   - Base: `main`
   - State at filing: `OPEN`, `BLOCKED`, `REVIEW_REQUIRED`
   - Hosted proof: `offline gate`, `install every project`, and `zeo` succeeded. The certification and upstream-release jobs were skipped by their workflow policy.

2. **Governed Notion upsert — stacked PR #13**
   - URL: `https://github.com/profrodai/sovereign-agent-resources/pull/13`
   - Head: `488e0b441b8596ad434bc9583ae389ec0c13e279`
   - Base: the PR #12 branch
   - State at filing: `OPEN`, `CLEAN`
   - Hosted proof: `offline gate`, `install every project`, and `zeo` succeeded.

3. **Bounded Supabase data path — stacked PR #14**
   - URL: `https://github.com/profrodai/sovereign-agent-resources/pull/14`
   - Head: `84fbe5a33c3b92fbb42db2459297c74d21ca8417`
   - Base: the PR #12 branch
   - State at filing: `OPEN`, `CLEAN`
   - Hosted proof: `offline gate`, `install every project`, and `zeo` succeeded.

These are three PR units because the live Resources instructions require one resource per PR. The two examples therefore cannot be collapsed into the catalog migration or into each other.

## What the examples prove

The Notion resource uses Zeocore 0.9's released `CitedText`, `NotionPageUpsertRequest`, and `notion_page_upsert_revision` contracts. It binds a deterministic content marker and byte digest into a governed page-upsert request, retains source citations, rejects an extra field, and proves that changing the destination does not change the content marker. Its zero-account path constructs no dispatcher or provider and reports `provider_calls=0`.

The Supabase resource passes an in-memory SDK-shaped boundary through the released `SupabaseClient` and `SupabaseIntegration`. It executes typed select, insert, and upsert paths; refuses an invalid table and an over-limit request before query execution; and asserts three provider-boundary executions with zero network calls. A synthetic credential-shaped canary is absent from results and representations, while a positive control proves the same detector would catch the canary if present.

Both examples are runnable with no credentials or external account. Neither claims live provider acceptance. The must-NOT boundary is explicit: no secrets, no raw credential leakage, no arbitrary table names, no over-limit query, and no provider or network call in the core demonstration path.

## Catalog migration and paid finding

The repository-owned migration writer updated the root Zeocore pin, all maintained project pins, all maintained lockfiles, and the tutorial dependency declaration from 0.6.0 to 0.9.0. `make validate` and `make check-all KEEP_GOING=1` passed across the migrated catalog.

Adversarial diff review found a blind spot in that writer and both gates: the tutorial's displayed runtime version remained `0.6.0` even though the dependency line and lock were updated. Running the tutorial's actual version command returned `0.9.0`; the stale observed-output line was corrected on the migration branch, then both full gates passed again. This is a tooling finding, not silently expanded tooling scope: the resource PR does not modify the migration machinery.

## Verification boundary

The exact branches have passed repository-local `make validate`, full `make check-all KEEP_GOING=1`, focused example smoke execution, secret/placeholder/path audits, and hosted CI. Those instruments establish deterministic behavior and installability at the cited heads. They do not establish independent design acceptance, live Notion behavior, live Supabase behavior, or post-merge main behavior.

Per the exact-head review doctrine, any head movement invalidates these recorded CI facts until the new head is inspected and re-run. Per the protected-trunk doctrine, the absence of an available reviewer is not authority to bypass review.

## Resume pointer

Begin with PR #12 at exactly `df893d5`. After independent approval and merge, retarget PRs #13 and #14 to `main`; verify that each diff contains exactly one resource plus its index row; then require hosted checks at the new exact heads before separate review and merge. Finally run `make check-all KEEP_GOING=1` from fresh `origin/main` and file the resulting acceptance or any regression as a new SOW revision.

All decisions and ruling-requests this session are filed in the SOW chain: yes. The only live disposition is protected review and merge; no unresolved design fork is being hidden in chat.
