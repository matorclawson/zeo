---
sow: hosted-readiness-zeoconnect-alpha
n: 14
schema_rev: 17
project: zeocore
status: HELD
lifecycle: DESIGN-MEMO
created: '2026-09-05'
updated: '2026-09-05'
genre: sow
done_when: Operator authorizes or rejects the repository transfer; custody isolation
  and the composed 0.1.0a2 member loop are implemented and independently verified
  before credential admission.
restaufwand: 1
sow_repo: zeroemployeeorg/org
work_repo: rodriveracom/zeoconnect
requested_by: msg_f207629d-39f4-4aac-a95d-a49a116dd634
supersedes: hosted-readiness-zeoconnect-alpha-SOW-13-zeoconnect-0-1-0a2-usable.md
---

## Authority

This disposition binds `msg_f207629d-39f4-4aac-a95d-a49a116dd634` and superseding platform decision `msg_7121c74f-67fd-4fde-93f7-f17d223f84b1` to live ZEOconnect bytes at `3b3ee89d82d254f59db37eb883ddafe77fcce309dc`.

## Hard-byte outcome

The product-composition finding is confirmed. `app/main.py` exposes only `/` and database-backed `/healthz`, while the tested member API, enrollment, device, connection, observation, effect and artifact services remain uncomposed.

The custody qualification is not merely an open question: the current production Supabase adapter violates the newly binding boundary. `app/custody/supabase.py` base64-encodes raw provider material into Vault, then uses the same ordinary SQLAlchemy engine to select `vault.decrypted_secrets` and return the complete credential to Python. The separate AES-256-GCM `CredentialVault` exists and is tested, but the Supabase adapter bypasses it; `credential_envelopes` is not present in the production migrations. Mock tests prove tenant predicates and sanitized exceptions, not database-role isolation.

Credential admission therefore remains correctly false. The repair is bounded: reuse the existing envelope vault and SQL envelope repository; make Vault hold only wrapping authority; expose wrap and unwrap of DEKs through allow-listed security-definer functions to a broker-specific role; deny ordinary application, preview, `anon` and `authenticated` roles; and record access without returning provider credentials from SQL.

## Repository ownership checkpoint

GitHub identifies the canonical private repository as `rodriveracom/zeoconnect`. The proposed target is `zeroemployeeorg/zeoconnect`. Transfer changes ownership, Actions trust, deployment identity checks, advisory administration and canonical OAuth/privacy URLs. No transfer was inferred from a forwarded finding.

Operator authorization is required for exactly one destructive/external act: transfer the private repository to `zeroemployeeorg` and update the deployment identity from `rodriveracom`. Product and custody implementation may proceed independently, but OAuth verification and customer credential admission remain barred until the canonical owner is settled.

## Current state

The accepted decisions are promoted as SOW-13 and remotely contained at org commit `b879dd63e352bd93b20fa6e17dceb0f2a65d0bb6`. The fresh implementation worktree is clean at ZEOconnect `3b3ee89d82d254f59db37eb883ddafe77fcce309dc`. No customer credential, production deployment or live provider effect was admitted.
