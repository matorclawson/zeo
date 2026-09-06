---
sow: hosted-readiness-zeoconnect-alpha
n: 13
schema_rev: 17
project: zeocore
status: PROGRESS
lifecycle: DESIGN-MEMO
created: '2026-09-05'
updated: '2026-09-05'
genre: sow
done_when: '`make verify` → exit 0 with the literal coverage gate and all custody,
  identity, browser, broker and deployment tests passing; A live Operator journey
  completes sign-in through revocation, and the next device or connection operation
  refuses.; Two tenant identities cannot read, dispatch, approve, fetch artifacts
  or redeem credential material across their boundary.; Preview deployment, ordinary
  web database role, public Data API roles, logs, receipts, errors and backups cannot
  reveal a provider credential canary.; Credential admission remains false until callback
  replay, wrong-state, wrong-account, conflicting idempotency, post-dispatch timeout
  ambiguity, restore and rollback evidence are all durable.'
restaufwand: 1
sow_repo: zeroemployeeorg/org
work_repo: rodriveracom/zeoconnect
requested_by: intake:2026-09-05-zeoconnect-0-1-0a2-usable-member-loop
supersedes: hosted-readiness-zeoconnect-alpha-SOW-12-shareable-changelog-pr-open.md
---

# SOW-13: ZEOconnect 0.1.0a2 usable member loop

_Promoted from intake `intake/2026-09-05-zeoconnect-0-1-0a2-usable-member-loop.md` (grounded proposal)._

## Problem

ZEOconnect has a secure and durable connector engine but no composed member product, and its current Supabase Vault adapter gives the ordinary database engine direct decrypted-secret access contrary to the accepted platform decision.

## Desired invariant

A named alpha member can complete the exact sign-in, pairing, selected-resource observation, confirmed Bluesky effect, receipt, and revocation loop while credential admission stays false until narrow custody roles and every listed live gate are proven.

## Approach

- Reconcile repository and deployment identity without transferring the repository absent explicit Operator authorization.
- Retain application-level AES-256-GCM envelopes and make Supabase Vault hold only the wrapping authority, exposed through allow-listed tenant-bound functions and a broker-specific role; preview and ordinary application access remain denied.
- Compose the existing SQL repositories, custody, connectors, device service, observation and effect brokers, artifact store, and member API in the production FastAPI root.
- Add Supabase Auth browser identity, server-side session and manual alpha-email entitlement with one personal workspace per admitted member.
- Add the minimal responsive Connections, Google enrollment and Picker, Bluesky enrollment, device approval, exact effect confirmation, receipt, repair, privacy and revocation pages.
- Add the hosted client/pairing surface needed by the two connection-bearing Sovereign Agent examples without placing bearer or provider credentials in .env.
- Prove the entire Operator loop, then the cross-tenant, replay, idempotency, ambiguity, canary, restore, rollback and revocation gates before changing credential admission.

## Files expected to change

- `app/main.py`
- `app/config.py`
- `app/custody/`
- `app/identity/`
- `app/web/`
- `app/api/`
- `app/broker/`
- `supabase/migrations/`
- `templates/`
- `static/`
- `tests/`
- `README.md`
- `CHANGELOG.md`

## Non-goals

- additional connectors
- billing or public signup
- ZEO Go authorization integration
- queues, scheduled jobs or webhooks
- native applications
- Supabase Edge Functions or a TypeScript rewrite
- repository transfer without explicit Operator authorization

## Grounded observations

- The production entrypoint composes only the root and database health routes; it does not mount the existing member API or browser services. (`/private/tmp/zeoconnect-zcp1-member-loop-20260905/app/main.py:12-38`)
- The current Supabase custody adapter base64-encodes raw provider material and stores that material directly in Vault. (`/private/tmp/zeoconnect-zcp1-member-loop-20260905/app/custody/supabase.py:60-98`)
- The same ordinary SQLAlchemy engine can query vault.decrypted_secrets and receive the complete credential before invoking the provider callback. (`/private/tmp/zeoconnect-zcp1-member-loop-20260905/app/custody/supabase.py:100-136`)
- A separate AES-256-GCM CredentialVault implementation exists, creates a fresh DEK, binds tenant and credential metadata as associated data, and stores only an encrypted envelope through its repository protocol. (`/private/tmp/zeoconnect-zcp1-member-loop-20260905/app/custody/envelope.py:135-199`)
- Production configuration already denies credential admission by default and carries the alpha email allow-list needed for the first cohort. (`/private/tmp/zeoconnect-zcp1-member-loop-20260905/app/config.py:24-42`)
- The canonical private GitHub repository is presently rodriveracom/zeoconnect; transferring it is an ownership mutation outside an inferred implementation act. (`/private/tmp/zeoconnect-zcp1-member-loop-20260905/README.md:1-8`)

## Interpretations

- Product composition is the critical path because the tested domain services exist but the deployed entrypoint does not invoke them.
- The current Supabase custody path does not satisfy the newly binding narrow-role and retained-envelope requirements; the existing envelope implementation should be reused rather than replaced.
- Repository transfer must remain an explicit Operator checkpoint while deployment-identity reconciliation can be prepared and tested without transferring ownership.

## Done when

- command: `make verify` expect exit 0 with the literal coverage gate and all custody, identity, browser, broker and deployment tests passing
- inspection: A live Operator journey completes sign-in through revocation, and the next device or connection operation refuses.
- inspection: Two tenant identities cannot read, dispatch, approve, fetch artifacts or redeem credential material across their boundary.
- inspection: Preview deployment, ordinary web database role, public Data API roles, logs, receipts, errors and backups cannot reveal a provider credential canary.
- inspection: Credential admission remains false until callback replay, wrong-state, wrong-account, conflicting idempotency, post-dispatch timeout ambiguity, restore and rollback evidence are all durable.
