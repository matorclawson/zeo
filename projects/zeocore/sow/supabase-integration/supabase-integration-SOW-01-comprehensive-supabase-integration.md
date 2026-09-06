---
sow: supabase-integration
n: 1
schema_rev: 17
project: zeocore
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-06'
updated: '2026-09-06'
genre: sow
done_when: '`make verify` → exit 0 with format, lint, strict mypy, architecture, secret,
  and test/coverage gates green; `uv run pytest tests/test_integrations/database/supabase
  -q` → all Supabase behavioral, protocol, negative, async lifecycle, and secret-canary
  tests pass; The built wheel contains the Supabase package and entry point, and a
  fresh zeocore[supabase] install imports it without unrelated extras.; Public results
  and exceptions contain no configured key, access token, refresh token, or credential
  canary; Vault plaintext access is absent from the public surface.'
restaufwand: 1
sow_repo: zeroemployeeorg/org
work_repo: profrodai/zeocore
requested_by: intake:2026-09-06-build-comprehensive-supabase-integration-in-zeocore
---

# SOW-01: Comprehensive Supabase integration

_Promoted from intake `intake/2026-09-06-build-comprehensive-supabase-integration-in-zeocore.md` (grounded proposal)._

## Problem

Each Python consumer currently must recreate Supabase client construction, models, error normalization, pagination, storage bounds, auth/session handling, function invocation, Realtime lifecycle, and least-privilege rules.

## Desired invariant

Zeocore may expose typed Supabase capabilities and accept caller-supplied publishable or server keys, but it never serializes keys or sessions into IntegrationResult, never exposes vault.decrypted_secrets or arbitrary SQL/URLs, and never turns a service-role key into implicit authorization.

## Approach

- Add the maintained supabase-py client as an optional bounded dependency and register a supabase integration entry point.
- Implement typed configuration, secret-owning auth/client construction, normalized public models, and runtime-checkable Database, Auth, Storage, Functions, Realtime, and aggregate integration protocols.
- Expose bounded semantic operations for PostgREST CRUD/RPC, user auth/session status, object storage, Edge Functions, and async Realtime subscriptions with injected-client seams for deterministic tests.
- Make Vault deliberately unavailable through the generic integration and document service-role, RLS, Storage-policy, and server-only boundaries.
- Add mocked behavioral tests, protocol checks, secret-channel canaries, docs, examples, and full project verification.

## Files expected to change

- `pyproject.toml`
- `uv.lock`
- `.env.example`
- `src/zeo_core/integrations/database/supabase/`
- `tests/test_integrations/database/supabase/`
- `docs/tutorials/supabase-integration.md`
- `examples/supabase_usage.py`
- `README.md`
- `GET-STARTED.md`
- `CHANGELOG.md`

## Non-goals

- No ZEOconnect tenancy, envelope custody, database roles, migrations, browser UI, or deployment automation.
- No raw SQL execution, management API, arbitrary URL calls, decrypted Vault view, or admin-key return path.
- No claim that local mocked tests prove a production project's RLS or role grants.

## Grounded observations

- Zeocore 0.8.0 has no Supabase optional dependency. (`/private/tmp/zeocore-zcp1-supabase-20260906/pyproject.toml:46-94`)
- Zeocore has no Supabase integration entry point. (`/private/tmp/zeocore-zcp1-supabase-20260906/pyproject.toml:212-225`)
- The changelog explicitly records Supabase as not built because its then-only consumer was architecturally unreachable from Python. (`/private/tmp/zeocore-zcp1-supabase-20260906/CHANGELOG.md:426-434`)
- Zeocore's public integration architecture already uses runtime-checkable protocols and a stable IntegrationProtocol lifecycle. (`/private/tmp/zeocore-zcp1-supabase-20260906/src/zeo_core/integrations/core/protocols.py:110-152`)
- The operator's current intake requires a comprehensive Supabase integration across the fleet and forbids credential disclosure and product-specific custody migration into Zeocore. (`intake/2026-09-06-build-comprehensive-supabase-integration-in-zeocore.md:13-27`)

## Interpretations

- RULING-323's hold was contingent on lack of a Python consumer; ZEOconnect and the fleet-wide Supabase decision invalidate that premise without requiring a generic database abstraction redesign.
- The implementation should be a normal optional Zeocore integration with public protocols and injectable clients, not embedded ZEOconnect infrastructure.

## Done when

- command: `make verify` expect exit 0 with format, lint, strict mypy, architecture, secret, and test/coverage gates green
- command: `uv run pytest tests/test_integrations/database/supabase -q` expect all Supabase behavioral, protocol, negative, async lifecycle, and secret-canary tests pass
- inspection: The built wheel contains the Supabase package and entry point, and a fresh zeocore[supabase] install imports it without unrelated extras.
- inspection: Public results and exceptions contain no configured key, access token, refresh token, or credential canary; Vault plaintext access is absent from the public surface.
