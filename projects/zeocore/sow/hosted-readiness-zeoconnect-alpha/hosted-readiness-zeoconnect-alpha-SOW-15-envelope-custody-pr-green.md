---
sow: hosted-readiness-zeoconnect-alpha
n: 15
schema_rev: 17
project: zeocore
status: HELD
lifecycle: DESIGN-MEMO
created: '2026-09-06'
updated: '2026-09-06'
genre: sow
done_when: ZEOconnect PR 4 receives independent exact-head review and merges; then
  distinct Web and Broker deployment identities are provisioned before product composition
  or credential admission.
restaufwand: 1
sow_repo: zeroemployeeorg/org
work_repo: rodriveracom/zeoconnect
requested_by: msg_02ef44eb-d9ce-460c-aa04-201751c420e9
supersedes: hosted-readiness-zeoconnect-alpha-SOW-14-platform-decisions-hard-byte-disposition.md
---

## Authority and correction

Operator explicitly rejected repository transfer on 2026-09-06: canonical ownership remains `rodriveracom/zeoconnect` because the private-repository rulesets and Vercel deployment depend on it. This closes SOW-14's only Operator checkpoint and corrects the forwarded Principal message's still-HELD ownership wording.

Decision `msg_02ef44eb-d9ce-460c-aa04-201751c420e9` accepted the custody finding and ordered envelope custody and role isolation before product composition. The implementation is reviewable as ZEOconnect PR 4 at exact head `9cbf3b43d9c63745fe2e3dcddca4393fb0e19f93`.

## Implemented

The direct provider-secret `SupabaseVaultCustody` implementation is removed. The existing `CredentialVault` is now the only provider custody path: it creates a random DEK, encrypts provider material with AES-256-GCM and tenant/object/version/schema associated data, stores the ciphertext envelope through `SqlCredentialEnvelopeRepository`, and delegates only the DEK to `SupabaseVaultKeyWrapper`.

Migration `20260906010000_envelope_custody_roles.sql` adds the ciphertext envelope table, non-login web, broker, migrator and custody-owner roles, tenant RLS, private DEK-reference and sanitized access-event tables, and exact store/unwrap/revoke functions. Every security-definer function has an empty search path and schema-qualified objects. The legacy direct-secret table is dropped only when empty; a used table makes the migration refuse rather than orphan custody evidence.

Runtime settings now distinguish Web, Broker and Preview. Web refuses a Broker database URL. Preview refuses credential admission or Broker access. Broker requires a distinct Supavisor identity. Deployment credential provisioning and the distinct Vercel Broker project remain the next ordered slice; this PR establishes and proves the code/database boundary but does not claim deployment-secret separation is live.

## Verification

`make verify` passed: 91 tests, 90.58 percent branch coverage, Ruff and strict mypy clean. GitHub Actions run `34003479154` passed the same gate at the exact head.

A fresh disposable Supabase database applied all three migrations from empty. `make verify-custody-live` then proved:

- Web, `anon`, `authenticated`, migrator and `service_role` cannot execute any custody function.
- Broker alone can execute the three exact functions, but cannot select `vault.decrypted_secrets`.
- Exact binding unwraps once; substituted organization binding returns no DEK; revoked DEK stays unavailable.
- The sanitized access sequence is `store`, `unwrap`, `revoke`.

Supabase's built-in `service_role` still has effective direct access to the decrypted Vault view in the local stack through its platform privileges even after a table-level revoke. This confirms why it is prohibited as any ZEOconnect runtime identity. It cannot execute the custody functions, and no application configuration accepts a Supabase service key.

## Current boundary

Credential admission remains false. No provider credential, production deployment or live effect was admitted. PR 4 requires independent exact-head review before product composition proceeds.
