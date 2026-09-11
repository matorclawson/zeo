---
sow: connection-program-682
n: 5
schema_rev: 17
project: zeocore
status: FINDING
lifecycle: RECON
created: '2026-09-11'
updated: '2026-09-11'
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zeoconnect
requested_by: connection-program-682#1
---


**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING

# Verified identity and local database roles

Private ZEOconnect PR5 now contains human identity commit4159c10 and revocation repair cf1fac03447e5330c21fd4fe4216281612e2e41c. The latter is pushed and CI verify passes at that exact head. Core PR68 remains1fe8981dc308d848e08971d01897f21eae8b399a. This finding is not the completion of issue682 or admission of a hosted profile. All72 final conformance rows and the full six-slice program remain open.

The real Web entrypoint exposes GET /v1/human/organizations. It verifies tokens through the explicitly configured Supabase Auth user endpoint after exact issuer/audience/expiry refusal filters, then binds the returned verified subject and reads current SQL membership. Email cannot link users or provision membership. The Web role is read-only and context is transaction-local. Missing configuration refuses; no identity project is silently selected. Membership administration, entitlement policy, browser PKCE journey, installation/issuer pairing and live Auth qualification remain required. No provider or native token is accepted as human identity.

A direct regression reproduced revocation persisting `<redacted>` in place of the private SecretRef handle. The fix validates the actual typed fields instead of routing private persistence through public serialization. The stored reference survives revocation; ordinary dumps remain redacted. This preserves the handle needed by later cleanup, but does not itself implement atomic provider revocation or restore reconciliation.

Verification: make verify passes156 tests at91.90% branch coverage, with format/lint/strict typing and deployment instrument self-test. Remote CI at cf1fac0 also passes. Network failures, duplicate/deep/oversized JSON, foreign issuer, wrong audience, same-email/different-subject, inactive/expired memberships, corrupted documents and database failure are exercised. The Auth HTTP boundary is injected in these tests; no live Google login is claimed.

The missing default Docker socket was not a global Docker blocker. Explicit colima-zeoci context is live. The existing locked Supabase CLI started disposable local PostgreSQL17.6 and applied all four migrations from empty, including human memberships. Existing make verify-custody-live passes real Supabase roles, per-envelope DEK store/unwrap/revoke and cross-tenant substitution. The new org instrument tools/stream-instruments/zcp4-human-membership-postgres-v4.py passes actual Web SQL reads, identity/expiry/revocation/pagination, pooled transaction reset and denied Web writes / Broker-public-role reads and writes. V1-v3 are retained failed fixture attempts: PostgreSQL ADMIN membership is not SET permission. V4 grants and restores only the disposable fixture SET membership and verifies current_user. These local role proofs do not certify a deployed service, deployed login principals or restore behavior.

Private evidence files retain the full successful logs and the exact failed revocation reproduction. Source/setup diagrams and earlier captures remain in the same evidence directory. No customer credential was admitted, no account configuration changed, and no newsletter was sent. Runtime binding request msg_655fe60b-bcf7-46ed-a1ab-1cc9024d0295 on issue668 remains unanswered. Operator HubSpot account and single rehearsal recipient question remains pending. Continue independent browser identity work; retain those gates for their dependent slices.
