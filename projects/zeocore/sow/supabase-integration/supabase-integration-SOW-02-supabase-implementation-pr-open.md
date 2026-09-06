---
sow: supabase-integration
n: 2
schema_rev: 17
project: zeocore
status: HELD
lifecycle: DESIGN-MEMO
created: '2026-09-06'
updated: '2026-09-06'
genre: sow
done_when: PR 51 receives independent exact-head review and merges without moving from
  commit 5c6636f7; a later release commission versions and publishes the capability.
restaufwand: 1
sow_repo: zeroemployeeorg/org
work_repo: profrodai/zeocore
requested_by: operator-directive-2026-09-06-comprehensive-supabase-integration
supersedes: supabase-integration-SOW-01-comprehensive-supabase-integration.md
---

# SOW-02: Supabase implementation PR open

## Outcome

The comprehensive Supabase integration is implemented, committed, remotely preserved,
and open for independent review as [profrodai/zeocore PR #51](https://github.com/profrodai/zeocore/pull/51)
at exact head `5c6636f7`. Protected trunk has not been bypassed and this SOW makes no
merge or release claim.

## Implemented

- Added the maintained `supabase>=2.31,<3` Python SDK as the optional
  `zeocore[supabase]` extra and registered the `supabase` integration entry point.
- Added runtime-checkable Database, end-user Auth, Storage, Edge Functions,
  Realtime, and aggregate protocols with injectable SDK seams.
- Added typed and bounded PostgREST CRUD and named RPC; update and delete reject
  an empty filter set, and no API accepts raw SQL.
- Added secret-free user/session dispositions, project-origin-bound OAuth start,
  bounded object operations, credential-header-resistant Function invocation,
  and explicit async Realtime lifecycle.
- Added configuration, environment template, README/GET-STARTED guidance, a
  complete tutorial, a credential-free runnable example, changelog, and lockfile.

## Security boundary

Publishable keys are the default. Privileged keys require explicit server-only
opt-in, which changes connectivity but never grants application authority. Config
and public result models contain no project key or session token. Upstream exception
text is discarded, Realtime holds its lazy key as `SecretStr` and releases it after
SDK construction, and OAuth authorization URLs must remain on the configured project
origin.

The public surface has no raw SQL, arbitrary provider URL, signed bearer URL,
Management API, `vault.decrypted_secrets`, or credential-store interface. ZEOconnect
tenancy, RLS migrations, database roles, encrypted-envelope custody, deployment
identity, and credential admission remain product-specific downstream work.

## Verification

- `make verify` passed twice after the final implementation and once in the pre-push
  hook: 3,447 tests passed, 4 skipped, literal coverage 90.04 percent; Ruff, strict
  mypy over 661 files, five import-linter contracts, hygiene, secret, and plugin
  gates all passed.
- The targeted Supabase suite passed 45 tests with 90.17 percent coverage of the
  integration package. Negative controls covered unsafe URL shapes, credential
  headers, path traversal, unbounded mutation, cross-origin OAuth, raw-SQL-shaped
  RPC input, provider exception canaries, uninitialized composition, and lazy-key
  retention.
- `make test-docs` passed 6 tests and the credential-free example exited cleanly.
- `make build` produced the 0.8.0 development wheel and sdist. A fresh isolated
  install of that wheel with only the `supabase` extra imported both public classes
  and resolved the plugin entry point. This is package-content proof, not a release.
- Wheel inspection found all ten Supabase modules, the extra metadata, the exact
  SDK bound, and the entry point.

## Done when

PR #51 receives independent exact-head review and merges without moving from
`5c6636f7`. Publishing requires a separate version and release commission because
the current build still identifies as 0.8.0 and the changelog entry is Unreleased.
