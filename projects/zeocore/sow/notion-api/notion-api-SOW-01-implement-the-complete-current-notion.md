---
sow: notion-api
n: 1
schema_rev: 17
project: zeocore
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-05'
updated: '2026-09-05'
genre: sow
done_when: '`uv run pytest tests/test_integrations/notion -q` → All Notion behavioral,
  pagination, error, retry, version, endpoint-inventory, and secret-disclosure tests
  pass with no credentials or network access.; `make verify` → The repository gate
  exits 0.; `uv run python examples/notion_demo.py --simulated` → The credential-free
  demo exits 0 and exercises current page, block, data-source, comment, and pagination
  contracts without network access.; A method-by-method matrix maps every public notion-client
  2026-03-11 endpoint to a ZeoCore client/service operation or a documented explicit
  exclusion, and a negative probe confirms no token is disclosed through repr, str,
  model_dump, JSON, exceptions, logs, or demo output.'
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: profrodai/zeocore
requested_by: operator directive 2026-09-05
---

# SOW-01: Implement the complete current Notion API integration

_Promoted from intake `intake/2026-09-05-implement-the-notion-api-fully-in-zeocore.md` (grounded proposal)._

## Problem

ZeoCore documents a real Notion integration but its shipped contract targets an older API generation and exposes only ten high-level operations. It omits current resources and retains removed wire fields, so callers cannot use the full current Notion API through the governed integration surface.

## Desired invariant

For Notion API 2026-03-11, every public resource exposed by the pinned official SDK is reachable through ZeoCore with explicit pagination, current in_trash and block-position semantics, normalized non-secret errors, bounded SDK retry behavior, backward-compatible convenience methods where honest, and no credential in result, repr, logs, models, or demo artifacts.

## Approach

- Pin the existing notion-client extra to the first version whose SDK surface covers API 2026-03-11 and construct it with an explicit notion_version rather than accepting its older default.
- Replace token-bearing ordinary configuration and client attributes with ZeoCore secret references or private non-serializable custody, keeping NOTION_TOKEN as an environment ingress and validating through users.me without returning the credential.
- Add common typed resource and pagination models while retaining raw payloads so newly introduced Notion fields remain reachable without a ZeoCore release.
- Cover pages and page-property items, blocks and children including position and trash, search, users, comments, database containers, data sources and templates, views and view queries, file-upload lifecycle including multipart send, and the SDK's markdown and meeting-notes operations.
- Expose one-page methods with cursor metadata plus explicit iterate-all helpers; validate page sizes and request-size boundaries before network calls.
- Normalize official SDK response errors, timeouts, transport failures, and rate-limit exhaustion into stable ZeoCore errors without token or response-body disclosure; rely on and behaviorally prove the SDK retry policy and Retry-After handling.
- Preserve existing public methods with deprecation-compatible aliases where the 2026 contract changed archived to in_trash, and reject ambiguous multi-source database convenience calls rather than silently choosing the first source.
- Add behavioral SDK-double tests, negative secret-disclosure tests, mutation-sensitive retry and pagination tests, loader coverage, current-version contract tests, docs, and a credential-free simulated demo; reserve an optional credential-gated read-only smoke test and perform no live write in this scope.

## Files expected to change

- `pyproject.toml`
- `uv.lock`
- `src/zeo_core/integrations/notion/__init__.py`
- `src/zeo_core/integrations/notion/auth.py`
- `src/zeo_core/integrations/notion/client.py`
- `src/zeo_core/integrations/notion/config.py`
- `src/zeo_core/integrations/notion/models.py`
- `src/zeo_core/integrations/notion/protocols.py`
- `src/zeo_core/integrations/notion/service.py`
- `tests/test_integrations/notion/`
- `docs/integrations/notion.md`
- `examples/notion_demo.py`
- `.env.example`

## Non-goals

- Do not implement Notion's private or deprecated API surfaces.
- Do not perform live Notion mutations or store an operator token in the repository.
- Do not hand-roll HTTP for endpoints the official SDK exposes; raw transport is limited to a documented escape hatch only if required for a current public endpoint absent from the pinned SDK.
- Do not claim webhook delivery end to end without an externally reachable callback and operator-controlled Notion subscription.

## Grounded observations

- The operator requires current production-grade coverage including authentication, pages, data sources and databases, blocks, pagination, search, users, comments, typed models, rate limiting, error normalization, tests, docs, and a credential-free demo without unauthorized live mutation. (`intake/2026-09-05-implement-the-notion-api-fully-in-zeocore.md:10-11`)
- The historical implementation was explicitly scoped to a small read and write surface: page and block reads, search, database and data-source query, and five write operations. (`projects/quackverse/sow/zeocore-notion-integration/zeocore-notion-integration-SOW-01-real-read-write-integration.md:66-75`)
- The historical design deliberately wrapped the official notion-client SDK and reused ZeoCore's existing config, auth, service, protocol, entry-point, and IntegrationResult architecture. (`projects/quackverse/sow/zeocore-notion-integration/zeocore-notion-integration-SOW-01-real-read-write-integration.md:106-137`)
- The historical compatibility method resolves a database container to its first data source, while direct data-source methods remain necessary for multi-source databases. (`projects/quackverse/sow/zeocore-notion-integration/zeocore-notion-integration-SOW-01-real-read-write-integration.md:152-174`)

## Interpretations

- This is an in-place evolution of a shipped plugin, not a second integration or a branch salvage: current main is authoritative and the stale feature branch is historical evidence only.
- Completeness must be measured against the current public Notion API endpoint inventory, with old convenience calls retained only where they do not misrepresent multi-source behavior.

## Done when

- command: `uv run pytest tests/test_integrations/notion -q` expect All Notion behavioral, pagination, error, retry, version, endpoint-inventory, and secret-disclosure tests pass with no credentials or network access.
- command: `make verify` expect The repository gate exits 0.
- command: `uv run python examples/notion_demo.py --simulated` expect The credential-free demo exits 0 and exercises current page, block, data-source, comment, and pagination contracts without network access.
- inspection: A method-by-method matrix maps every public notion-client 2026-03-11 endpoint to a ZeoCore client/service operation or a documented explicit exclusion, and a negative probe confirms no token is disclosed through repr, str, model_dump, JSON, exceptions, logs, or demo output.
