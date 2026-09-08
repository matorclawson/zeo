---
sow: hubspot-marketing
n: 1
schema_rev: 17
project: zeocore
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-07'
updated: '2026-09-07'
genre: sow
done_when: make verify passes; HubSpot capabilities dispatch verified marketing requests;
  main plus one principal worktree; normal protected merge
restaufwand: 4
sow_repo: example-org/org
work_repo: profrodai/zeocore
requested_by: operator directive 2026-09-07
---

**Created:** 2026-09-07 · **Last-updated:** 2026-09-07 · **Status:** DESIGN

# HubSpot marketing automation and workspace reconciliation

Operator explicitly seats the Principal and authorizes implementation and normal integration by this runtime while other zeocore workers are unavailable. This overrides advisory-only role text for this session. The current instruction prioritizes HubSpot over the inherited Resources, meeting and ZEOconnect queue; those remain preserved, not restarted.

## Reconciliation
Fresh origin/main is 0a65423154c0d25384c19f534e88ee3598fef89e. All twelve named principal/zcp1 branch tips are ancestors, with zero unique commits. Local main fast-forwarded from 5d9182c0c320c459102c937d3d25c445a8d97cd0. Obsolete missing-directory registrations were pruned. The one extant detached worktree was clean and its head reachable, then removed. Branches were deleted with git branch -d. Original head inventory is preserved at recovery/zeocore-cleanup-20260907/local-refs.json outside the repo. Machine-local .claude configuration is preserved through local exclude. Zeocore now has only main and principal/zcp3/hubspot-marketing-20260907 in two worktrees.

## Scope and implementation decision
Implement a first-class HubSpot marketing integration: newsletter draft creation/update/clone, recipient targeting, publish/schedule/cancel and performance, campaign management and marketing asset associations, email subscription preferences, and contact-based email workflow creation/enrollment. Marketing audience identifiers are required by these APIs; general CRM objects, sales sequences, deals, pipelines, tickets and transactional-send fallback are excluded. Use existing httpx dependency, secret-safe errors, bounded pages, deterministic transport, no automatic mutation retries, typed request models, registered integration and agent capabilities. Verify exact API shapes against official HubSpot documentation and record account-tier and beta constraints.

## Proof and edges
make verify must pass with request-level contract tests and real capability invocation through injected HTTP transport. Empty and duplicate audiences, page limits/cursors, schedule timezone/range, credentials, 401/403/429, malformed responses, timeouts and possible duplicate sends are explicit checks. No live mailing is authorized by an implementation request. Provider delivery and operator render remain unproven without a configured test portal and reviewed recipients.

## Continuity
Predecessor zcp2 digest verified: e14158401c9aff2c77b31cb7f882e2e9060ef615c30299d0a27be9e3159df1df. Issue 533 and registry 182 consumed. zcp2 released; zcp3 has no prior registry row. Resources PRs 16 and 14 are still open at their recorded heads and require review. No unrelated inherited program is resumed. The public zeocore repository disables issues; review packets go in the private org issue tracker as authorized by the operator.
