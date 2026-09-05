---
sow: hosted-readiness-zeoconnect-alpha
n: 1
schema_rev: 17
project: zeocore
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-05'
updated: '2026-09-05'
genre: sow
done_when: '`make verify` → exit 0 in each changed repository with deliberately failing
  gate controls proven non-vacuous; Exact released ZeoCore artifacts install from
  PyPI and expose the admitted Notion effect and hosted contracts without leaking
  credential material.; ZEOconnect failure-injection evidence proves callback replay,
  cross-tenant access, unexposed operations, conflicting idempotency, revocation,
  and post-dispatch uncertainty fail closed.; Paused Master and Sparring can reconstruct
  every shipped head, review boundary, remaining operator credential action, and live-demo
  result from the SOW chain alone.'
restaufwand: 1
sow_repo: example-org/org
work_repo: example-org/zeocore
requested_by: intake:2026-09-05-zeocore-hosted-readiness-and-zeoconnect-alpha
---

# SOW-01: ZeoCore hosted readiness and ZEOconnect alpha

_Promoted from intake `intake/2026-09-05-zeocore-hosted-readiness-and-zeoconnect-alpha.md` (grounded proposal)._

## Problem

ZeoCore's present release checks include a broken TestPyPI smoke and ambiguous coverage law; several local test, packaging, and documentation defects remain; its effect store is SQLite-coupled, reads lack governed orchestration, Google lacks hosted credential/client ports, and Notion has no admitted page-upsert dispatcher/reconciler. ZEOconnect is an empty repository and cannot safely be built by wrapping concrete local classes.

## Desired invariant

No hosted credential or arbitrary provider request crosses a public result; every observation or mutation is tenant-, connection-, revision-, operation-, argument-, and idempotency-bound; mutation confirmation and ambiguity are durable; ZEOconnect imports released ZeoCore and never becomes an authority plane.

## Approach

- Repair and behaviorally falsify ZeoCore's release gate, proxy isolation, async warning, fixture warnings, package extras, and documentation truth.
- Add the admitted notion.page.upsert operation with exact schema, dispatcher, deterministic reconciliation, positive controls, and timeout/idempotency proofs.
- Publish adapter-neutral broker storage and evidence contracts, a separate observation orchestrator, Google credential/client injection ports, and explicit hosted scope construction.
- Release the smallest semantically correct ZeoCore version only after TestPyPI and production exact-version smoke tests pass.
- Build the private ZEOconnect alpha with FastAPI, PostgreSQL/KMS ports, hosted enrollment/custody/broker APIs, member confirmation, tenant isolation, device pairing, and direct Google Drive/Docs and Bluesky adapters.
- Migrate only connection-bearing resource examples to local/hosted profiles and preserve offline examples unchanged.
- File incremented closeout evidence with exact commits, tests, known absences, and operator-only credential/deployment prerequisites.

## Files expected to change

- `profrodai/zeocore`
- `zeroemployeeorg/zeoconnect`
- `profrodai/sovereign-agent-resources`
- `projects/zeocore/sow/hosted-readiness-zeoconnect-alpha`

## Non-goals

- Postiz integration or dependency
- Generic connector marketplace or arbitrary HTTP execution
- Public signup, billing, native application, webhooks, or broad connector catalogue
- Moving ZEO Go authority, policy, planning, or retry decisions into ZeoCore or ZEOconnect
- Broad Google Drive scopes for the hosted alpha

## Grounded observations

- The canonical architecture requires one public connection/execution kernel imported by ZEOconnect rather than copied. (`projects/zeocore/briefs/ZEOCORE-PRINCIPAL-BRIEFING-LOCAL-TO-ZEOCONNECT-2026-09-02-Rev-2.md:1284-1288`)
- Business effects must be immutable allow-listed operations with explicit idempotency and reconciliation semantics. (`projects/zeocore/briefs/ZEOCORE-PRINCIPAL-BRIEFING-LOCAL-TO-ZEOCONNECT-2026-09-02-Rev-2.md:1309-1315`)
- The shipped ZC0 closeout preserves the credential and durable-execution kernel as completed groundwork. (`projects/zeocore/sow/zc0-kernel-seam/zc0-kernel-seam-SOW-09-ruling423-receipt.md:56-71`)
- The Operator's current commission requires ZeoCore remediation, the Notion effect path, hosted seams, ZEOconnect, and resumable evidence. (`intake/2026-09-05-zeocore-hosted-readiness-and-zeoconnect-alpha.md:13-31`)

## Interpretations

- The implementation can extend the existing ZC0 domain instead of creating a second broker model.
- ZeoCore must be completed and released before ZEOconnect accepts real credentials.

## Done when

- command: `make verify` expect exit 0 in each changed repository with deliberately failing gate controls proven non-vacuous
- inspection: Exact released ZeoCore artifacts install from PyPI and expose the admitted Notion effect and hosted contracts without leaking credential material.
- inspection: ZEOconnect failure-injection evidence proves callback replay, cross-tenant access, unexposed operations, conflicting idempotency, revocation, and post-dispatch uncertainty fail closed.
- inspection: Paused Master and Sparring can reconstruct every shipped head, review boundary, remaining operator credential action, and live-demo result from the SOW chain alone.
