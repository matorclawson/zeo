---
sow: hosted-readiness-zeoconnect-alpha
n: 3
schema_rev: 17
project: zeocore
status: HELD
lifecycle: HANDOVER
created: '2026-09-05'
updated: '2026-09-05'
genre: sow
incarnation: a154f77a
supersedes: hosted-readiness-zeoconnect-alpha-SOW-02-zeocore-080-pr-open.md
done_when: 'ZeoCore 0.8.0 is reviewed, merged, published, and installed by exact version before ZEOconnect accepts credentials; then the private alpha and connection-bearing resource examples satisfy SOW-01 evidence.'
restaufwand: 2
issue_first: true
resume_cost: 2
requested_by: 'operator commission on 2026-09-05 to fix every ZeoCore readiness finding, add notion.page.upsert dispatch and reconciliation, then build ZEOconnect under Principal-only ownership'
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-zcp1-zeocore-zeoconnect-commission-20260905
work_repo: rodriveracom/zeoconnect
work_worktree: /private/tmp/zeoconnect-zcp1-hosted-alpha-20260905
branch: principal/zcp1/hosted-alpha-20260905
last_host: rodbot
last_head_sow_repo: e00693d07f38b39d5229232ebd88d5b616043266
last_head_work_repo: 8aad2cac5f887a728a6e03c6e12f36070f8b2908
next_three_acts: ['add browser member identity, exact approval pages, and CSRF-protected connection UI', 'add PostgreSQL BrokerExecutionStore plus Alembic migration and restart/concurrency proofs', 'after ZeoCore PR 50 independent merge, publish 0.8.0 and replace the temporary Git pin before any real credential admission']
ledger:
  - claim: zeoconnect-private-repository-and-draft-transport-exist
    state: VERIFIED
    commit: zeoconnect@8aad2cac
    check: 'The canonical private repository resolves as rodriveracom/zeoconnect. Draft PR 1 carries only the private hosted product; the original checkout was not mutated. The development lock pins profrodai/zeocore exact head 1140eee4 and project metadata requires 0.8.0 with google and bluesky extras.'
    gate: 'gh repo view visibility; git remote; uv lock; draft PR 1'
  - claim: customer-credential-envelope-is-tenant-bound-and-durable
    state: VERIFIED
    commit: zeoconnect@792185c
    check: 'Each credential version receives a fresh AES-256-GCM data key, tenant and object bindings are authenticated data, the DEK is wrapped by a KMS port, and SQL stores ciphertext, nonce, wrapped key, KMS key version and AAD digest with no plaintext, material or data-key column. Restart, tamper, delete, cross-tenant and canary proofs pass.'
    gate: 'tests/test_custody.py; make verify'
  - claim: google-oauth-device-and-browser-approval-state-is-durable
    state: VERIFIED
    commit: zeoconnect@0caa929
    check: 'OAuth state and PKCE are one-time and atomic in SQL; repeated callback returns the terminal safe disposition. Device storage contains hashes only, refresh rotates both hashes, and revocation survives restart. Browser approvals use an organization-scoped idempotency tuple, exact digest, five-minute expiry and compare-and-swap consume.'
    gate: 'tests/test_enrollment.py; tests/test_devices.py; tests/test_member_broker.py; make verify'
  - claim: member-operations-delegate-to-zeocore-durable-orchestrators
    state: VERIFIED
    commit: zeoconnect@2bf1687
    check: 'Selected reads flow through ObservationOrchestrator and dispatch once. Public effects first return approval-required and only execute after exact browser approval. Identical replay does not repost, conflicting idempotency reuse refuses, cross-tenant and unselected resources refuse before dispatch, and timeout after dispatch remains AMBIGUOUS with one reconciliation attempt.'
    gate: 'tests/test_member_broker.py; make verify'
  - claim: bounded-artifact-storage-is-tenant-and-integrity-bound
    state: VERIFIED
    commit: zeoconnect@897efbc
    check: 'Observation bytes have a fixed size ceiling, SHA-256, tenant and connection binding, safe filename, fifteen-minute expiry and content-addressed ZeoCore reference. Cross-tenant lookup, oversize, expiry, unsafe filename and database tamper all refuse.'
    gate: 'tests/test_artifacts.py; make verify'
  - claim: alpha-provider-dispatch-is-custody-internal-and-explicit
    state: VERIFIED
    commit: zeoconnect@c7541fa
    check: 'Google Docs and selected Drive reads redeem credentials only inside the vault. Drive streams through the injected ZeoCore Google client factory in bounded chunks and never accepts a caller path. Bluesky disables ambient proxies and returns a confirmation digest, not the provider body. Guided app-password enrollment verifies DID and handle, encrypts once, and never renders the password.'
    gate: 'tests/test_connectors.py; make verify'
  - claim: paired-device-api-derives-tenant-from-authenticated-context
    state: VERIFIED
    commit: zeoconnect@8aad2cac
    check: 'The caller cannot submit organization or account identity. Authorization is derived from the bearer grant; operation path and body must agree; connection listing and artifact fetch are tenant-scoped; revocation blocks the next request. The full gate passes 64 tests at 90.51 percent.'
    gate: 'tests/test_api.py; make verify'
  - claim: production-alpha-is-not-yet-credential-ready
    state: HELD
    commit: zeoconnect@8aad2cac
    check: 'Missing load-bearing surfaces are browser OIDC and entitlement, CSRF-protected approval and connection UI, a PostgreSQL implementation of the complete BrokerExecutionStore, Alembic migration and deploy/rollback assets, health and repair journeys, Google Picker selection, resource-catalogue dual-profile migration, and live provider evidence. Two third-party TestClient deprecation warnings remain visible. ZeoCore PR 50 is green but still REVIEW_REQUIRED; 0.8.0 is not published.'
    gate: 'No real member credential acceptance until the remaining P0 matrix and operator cloud prerequisites are complete'
---

# SOW-03: ZEOconnect hosted-alpha foundation checkpoint

## Outcome

ZeoCore remediation remains remotely preserved at `1140eee4924b2037fa1d4c27decff63f6e482b70`; PR 50 is green on `zeo`, `verify (py3.14)`, and `verify-all`, but is correctly blocked on independent approval. No release has been published.

The private ZEOconnect repository now has a durable, tested foundation through `8aad2cac5f887a728a6e03c6e12f36070f8b2908` on draft PR 1. It contains fail-closed configuration, SQL tenant records, envelope custody, Google web OAuth state, device pairing, exact browser approval persistence, ZeoCore observation/effect delegation, bounded artifacts, direct Google and Bluesky provider boundaries, guided Bluesky enrollment, and a tenant-derived paired-device API.

## Paid correction

The first concrete hosted Drive proof falsified the initial implementation. Calling ZeoCore's local `GoogleDriveService.download_file` with a broker temporary absolute path invoked the local project-path policy and refused. The correction did not weaken that policy. ZEOconnect now uses ZeoCore's injected Google client-factory seam, reads the fixed selected-file endpoint in 256 KiB chunks, enforces the hosted size limit during transfer, and stores only the bounded artifact.

## Honest hold

This is not a deployable or credential-admitting alpha yet. PostgreSQL does not yet implement ZeoCore's complete broker execution store, browser sign-in and confirmation pages do not exist, migrations/deployment/rollback have not been exercised, and no live Google or Bluesky credential has entered the service. The two current warning lines come from FastAPI/Starlette's TestClient dependency deprecations and remain reported rather than described as warning-clean.

When Master and Sparring resume, review begins at the exact commits in the ledger and must not infer completion from the breadth of the foundation. The P0 acceptance matrix remains conjunctive.
