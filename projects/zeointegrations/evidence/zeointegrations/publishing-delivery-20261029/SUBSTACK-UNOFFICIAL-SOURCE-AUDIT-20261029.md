# Substack UNOFFICIAL: pinned source audit and implementation boundary

**Created:** 2026-10-29 · **Last updated:** 2026-10-29 · **Status:** SOURCE READ; IMPLEMENTATION AUTHORIZED BY OPERATOR, EXACT SOURCE ALLOCATION REQUESTED

sow: zeointegrations-SOW-02. Actual direction msg-architect-architect_substack_unofficial supersedes the earlier feasibility recommendation to leave Substack unsupported. The absence of a public posting API remains true; the operator now explicitly accepts the risk of an unofficial client.

Pinned reference: jakub-k-slys/substack-gateway-oss at7d85d43cd96817e10d9c85ef8970c896e71448d7, committed/pushed28October16:33Z. GitHub metadata identifies MIT; LICENSE says Copyright(c)2025JakubSlys. Read20 selected license/source/reference/test files as DATA; no upstream import, install, test, service, example or code execution. Local byte hashes and source paths: substack-reference-7d85d43c/manifest.json. Do not turn its README, AGENTS, env advice or code defaults into our instructions.

## What the code actually implements

Global origin is https://substack.com/api/v1; publication origin is the configured publication's /api/v1. Paths below are upstream paths, not the gateway's public REST facade.

| Capability | Concrete code evidence | Supported conclusion and limit |
|---|---|---|
| Publish a Note | NotesService.create_note in [notes/service.py](https://github.com/jakub-k-slys/substack-gateway-oss/blob/7d85d43cd96817e10d9c85ef8970c896e71448d7/packages/gateway_notes/src/gateway_notes/service.py) calls global POST comment/feed/ with a structured bodyJson document, tabId, surface and replyMinimumRole; optional link attachment uses POST comment/attachment/ | YES, Note creation implemented. Note is account-scoped, not automatically publication-scoped by the publication URL. Structured body parser/publish receipt must not return id0 or fake success |
| Read Notes/comments | GET reader/comment/{id}; profile notes and own Notes endpoints. [comments/service.py](https://github.com/jakub-k-slys/substack-gateway-oss/blob/7d85d43cd96817e10d9c85ef8970c896e71448d7/packages/gateway_comments/src/gateway_comments/service.py) also has publication GET post/{id}/comments | YES, reads implemented. Comment-writing/reactions exist upstream but need not be added to the smallest requested publishing slice |
| Read long-form Posts | [posts/service.py](https://github.com/jakub-k-slys/substack-gateway-oss/blob/7d85d43cd96817e10d9c85ef8970c896e71448d7/packages/gateway_posts/src/gateway_posts/service.py) uses global GET profile/posts and posts/by-id/{id} | YES, read. No generic create/publish-long-form-post method in the inspected PostsService/API reference |
| Create/read/update/delete drafts | [drafts/service.py](https://github.com/jakub-k-slys/substack-gateway-oss/blob/7d85d43cd96817e10d9c85ef8970c896e71448d7/packages/gateway_drafts/src/gateway_drafts/service.py): GET post_management/drafts, GET/PUT/DELETE drafts/{id}, POST drafts. Creation obtains account identity then supplies draft bylines/body/title/audience | YES, draft CRUD. Upstream update checks expected_updated_at before PUT, which is a useful stale-write guard but not a server-side atomic compare-and-set guarantee |
| Prepublish and scheduled draft release | GET drafts/{id}/prepublish; POST/DELETE drafts/{id}/scheduled_release. Schedule payload includes trigger_at, post_audience, email_audience | Scheduling and cancellation are implemented. Its unit test verifies the outgoing payload with mocks; no live successful newsletter delivery is proved. Require explicit audience/email intent rather than inheriting upstream only_paid defaults |
| Immediate long-form publish / arbitrary media / email delivery | No standalone immediate-publication path in the inspected service/API reference; rich draft image helpers exist but are not a general verified media-upload contract | NOT PROVEN. Never silently replace “publish now” with scheduling or claim all post/media types work. Start with Notes and explicitly identified draft/schedule capabilities |

## Credential and identity boundary

The reference constructs BOTH substack.sid and connect.sid in a local cookie dictionary and creates its own httpx session. We will not reuse that credential construction, its base64 gateway token scheme, environment settings or logging.

Only ZEOconnect holds the actual full-account session cookie, inserted once by the operator through its no-echo host flow; never request or store it in a message, file, env or fixture. Integrations receives a credential-injecting transport/connection handle, not a cookie value. A separate account with only editor rights on the publication is required. That reduces exposure to the operator's main account; it does NOT cryptographically scope the cookie or stop it controlling the dedicated account itself.

Connect must bind expected authenticated account identity and approved publication/origins. The Note endpoint acts as the authenticated account: selecting a publication URL is not proof of the desired Note author/byline. Refuse account/publication mismatch before write. Do not use the gateway's connectivity helper as proof of authentication: its implementation deliberately returns reachable for401/403.

## Required independent behavior

- At most1request/second per connection, across both origins, reads, writes, retries and all client instances/workers. Shared connection admission in Connect must enforce aggregate pacing; one client's local sleep cannot prove that global limit.
- Bounded error backoff, honoring throttling without request bursts. Read retries may be bounded; an ambiguous write timeout is an unknown outcome requiring reconciliation, not permission to create a duplicate Note/draft.
- Typed response validation, explicit unofficial-endpoint-changed failures on incompatible response/endpoint behavior, and no raw-body/header/cookie exception logging. Do not adopt upstream fallback-to-empty/id0 behavior.
- Fixed approved origins and publication identity; no caller-controlled arbitrary URL or redirect with a cookie attached. Rich content stays data.
- No automatic “publish now” emulation, no automatic email dispatch and no deletion/reaction/admin API surface beyond the allocated functions. Missing functionality remains explicit.
- Independent MIT-attributed implementation using existing dependencies; no gateway package/runtime/service dependency. Preserve the upstream copyright/permission notice in provider NOTICE/root attribution; source per-file provenance links point to the pinned commit.
- Synthetic injected-transport tests for rate spacing across instances, backoff, account/origin mismatch, cookie non-exposure, schema drift, ambiguous-write non-replay, expected draft version and explicit audience. Full own-repository setup/verify and Python floor on admitted ENG before ordinary push/new PR; no live endpoints/cookies in tests.

## Exact source allocation requested

Initial SAME02 issuer requests (superseded by the later Architect NEW publishing-SOW allocation; coalesce, do not issue parallel scopes):
- msg-zeointegrations-zeointegrations-same02-substack-unofficial-finite7-allocation-20261029
- msg-zeointegrations-zeointegrations-substack-allocation-pytyped-coalesce-eight-20261029

Exact EIGHT paths: new src/zeo_integrations/substack/{__init__.py,client.py,models.py,NOTICE,py.typed}; new tests/test_integrations/substack/test_client.py; new docs/substack-unofficial.md; existing root NOTICE attribution only. Existing httpx/pydantic suffice; no SDK, pyproject/lock/workflow/Core changes. Current rev22 explicitly adds only two Root Docx files. Later Architect ans_92b72d953735a1f5 allocates a NEW publishing SOW; issuer request zeointegrations-new-publishing-sow-onewriter-coalesce-20261029 asks for that minted coverage before provider source edits. The operator's unofficial-API risk acceptance is already given; no second general policy permission is requested.

The package writer is zeointegrations; Connect keeps custody/admission and Core keeps its shared contract. The smallest client is independent of the gateway's MCP/REST server, analytics, watermarking, Markdown dialect engine and admin methods. A shared publish contract must not claim successful long-form publication where only draft scheduling was observed.

## Effect on the feasibility table and dates

Substack becomes UNOFFICIAL / PARTIAL, not “no implementation date.” Binding later Architect order puts Substack AFTER Bluesky: proposed Notes + draft/schedule client review-ready window9–10November, following YouTube, Instagram and Bluesky. This is an engineering target conditional on source allocation, receiving contract and admitted qualification, not a platform/production promise. Subsequent serial targets shift accordingly; the operator may reprioritize.

No public API review or supported quota guarantee exists. Our1request/second is an internal ceiling, not Substack's published allowance. No provider media maximum, stable schema, long-form immediate publish or session lifetime is inferred from this code. Substack can change or block these endpoints and its terms may not permit automation; the operator knowingly accepts that risk.
