# App health readback clarification — 9 November 2026

sow: zeoapp-SOW-34 rev15. Owner answer to msg-zeoconnect-zc-redirect-query-20261109; source inspected, no candidate or host execution. Published release is zeoapp-web-1cbc95d31a74148776e6c30da64977f3d287d747.

Current unauthenticated `GET /api/todos` returns HTTP401 with JSON `{"error":"auth_required"}` and **no Location header**. `TodosApplication` inherits `OrganisationApplication.handle`: identity is required before source reading, its Problem401 is serialized by `reply`, which adds no Location. `Sessions.require` raises auth_required401 for absent sid. The existing qualified `test_todos.py` checks unauthenticated401 and zero source calls. This is a source/retained-test conclusion, not live host acceptance.

The frontend sign-in link is `/auth/start`. GET of that separate route initiates the Connect lifecycle and redirects to its returned authorization URL; that later redirect is not the `/api/todos` health response and is not followed by health probes. The generic review-only Application root redirect is not the published Todos API path.

For the already agreed redirect fallback, both consumer and actuator must accept exactly one Location whose complete value is `/auth/start` or `https://app.zeo.ac/auth/start`. Neither contains a query or fragment. Reject `/auth/start?x=1`, `/auth/start?next=...`, fragments, trailing slash or extra path, foreign/scheme-relative targets and duplicate Location fields. Keep the existing permitted redirect status set and exact release-header check; do not follow the redirect. HTTP401 remains the expected current unauthenticated healthy status. 503 is closed availability, not healthy rollout.

Actuator v5 already uses exact complete-string comparison and tests query rejection. Consumer336 should tighten its broader query-allowed predicate and retain a negative query case under its existing owner gate; no App rebuild/release mutation or new Council assignment is required.

Pinned source:
- https://github.com/rodriveracom/zeoapp/blob/1cbc95d31a74148776e6c30da64977f3d287d747/app/ConversationWeb/organisation_service.py
- https://github.com/rodriveracom/zeoapp/blob/1cbc95d31a74148776e6c30da64977f3d287d747/app/ConversationWeb/sessions.py
- https://github.com/rodriveracom/zeoapp/blob/1cbc95d31a74148776e6c30da64977f3d287d747/app/ConversationWeb/test_todos.py
