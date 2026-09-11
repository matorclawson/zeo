---
sow: connection-program-682
n: 6
schema_rev: 17
project: zeocore
status: PROGRESS
lifecycle: DESIGN-MEMO
created: '2026-09-11'
updated: '2026-09-11'
genre: sow
done_when: Browser PKCE initiation, one-use exchange, verified session and organization
  display have behavioral proof with production qualification kept explicit
restaufwand: 6
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zeoconnect
requested_by: connection-program-682#1
---


**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** PROGRESS

# Browser identity composition

Continue the independent Web identity slice after SOW05. Reuse the existing FastAPI/Jinja, httpx, SQLAlchemy and Supabase Auth stack; no dependency or hosting change. This remains part of the full issue682 program, not a replacement scope. Runtime wire/issuer ratification, canonical organization enrollment, actual HubSpot qualification and recipient approval remain open.

The browser starts a human sign-in by explicit same-origin POST with CSRF protection. Supabase Google social login uses PKCE S256, its fixed configured Auth origin and the service's fixed callback path. Each bounded short-lived flow has separate verifier custody in a Secure HttpOnly host-only browser cookie and a digest-only durable Web claim; callbacks bind to that original flow. No business-provider credential is put in Web custody. Auth code exchange is claimed once before outbound I/O; an unknown response requires fresh sign-in rather than another exchange. Concurrent tabs must not overwrite each other's verifier.

Verified human sessions remain separate from native and Runtime credentials. Human access/refresh cookies are Secure HttpOnly host-only and never persisted in plaintext in SQL, templates, logs or artifacts. The durable session stores digests and verified issuer/subject only, checks current state on each use, and keeps refresh rotation atomic; a lost refresh response cannot silently retry. Organization presentation reads current explicit membership and never mints organization identity or grants entitlement. Signing in or choosing a displayed organization cannot itself pair a device or approve an effect.

Configuration is explicit and disabled by default until actual Auth project, Google provider, exact redirect settings and deployment access-log redaction are qualified. Official source consulted: Supabase Auth REST OpenAPI at https://github.com/supabase/auth/blob/master/openapi.yaml and PKCE guidance at https://supabase.com/docs/guides/auth/sessions/pkce-flow . Browser code exchange and refresh use the documented Auth endpoints; local token parsing remains refusal-only and Auth user verification remains mandatory.

Required proof includes wrong Origin/CSRF, repeated/different code callbacks, parallel tabs, consumed/expired/uncertain states, wrong verified user, no credential material in SQL/public output, current membership on organization display, refresh rotation/replay and logout. Run the private full gate and actual migrated PostgreSQL paths. Native return, accessibility, deployed Auth and human trial verdicts remain required and cannot be claimed from local HTTP fixtures.
