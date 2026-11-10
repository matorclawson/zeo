# Architect handoff — Next.js / Tailwind CSS / Fastify

The operator explicitly rejected the custom SPA routing, hand-written HTTP server and custom CSS cascade. This package replaces those decisions. It supersedes zeoapp-typescript-20261110.zip as the web framework candidate. No production deployment or live-provider acceptance is claimed.

## What changed in this migration

1. **Next.js App Router 16.4.6** replaces Vite, ReactDOM bootstrapping and the central view switch. Explicit page files cover Needs you, tasks, work, delegation, Organisation, seats, repositories, projects, notes, commitments, messages and settings. Next owns document rendering, deep links, browser navigation, loading/error states and 404s. Components use Next Link/navigation. The remaining URL helper validates query values, builds URLs and restricts auth return paths; it does not implement routing or browser history.
2. **Actual initial server rendering**: request cookies authenticate reads through Fastify; task and Organisation data is validated and hydrated into TanStack Query. Integration checks prove authenticated HTML includes task/seat content before JavaScript, while unauthenticated HTML does not. Pages are not a catch-all `ssr:false` SPA wrapper.
3. **Tailwind CSS 4.3.5** replaces the previous stylesheet cascade. The only application stylesheet imports Tailwind/local font, defines the font theme and base form/accessibility rules. Responsive utility classes style feature components. A shared Button uses clsx/tailwind-merge. Desktop sidebar, mobile navigation, task cards, full-width task/thread sections, Organisation and Settings use the new styling. Some inline values remain for data-driven geometry and small legacy layout details; no claim of completely eliminating every `style` prop is made.
4. **Fastify 5.12.8** replaces the raw Node HTTP dispatcher and static-shell server. Authentication and feed routes are encapsulated plugins. Official cookie and Helmet plugins handle standard primitives. Zod type-provider compilers validate route inputs; bounded domain validation and pinned JSON Schema validators remain. API injection tests cover request validation, cookies, Host, CSRF, session revocation and no-store responses.
5. **Two standard processes**: standard Next server on loopback 4173 and Fastify on loopback 4380. Same-origin rewrites or the existing ingress route API/auth requests to Fastify. No custom Next/Fastify server hybrid, Python runtime, ORM migration or separate Python service was introduced.
6. **Security/persistence continuity**: SQLite web-sessions.sqlite3 and existing session-table semantics remain. No bearer is added to browser props. Session/principal/expiry enforcement, callback consumption and publisher custody remain. Next has per-request nonce CSP and private no-store responses; schema pins remain unchanged. A retirement worker at /sw.js unregisters the former SPA worker.
7. **Tooling and documentation**: updated package/lockfile, framework-native config, Node TypeScript API/publisher entrypoints, architecture/runbook documents, tests, exact offline dependency cache, and patches. Global appearance preferences now apply on every initial route. Source observation/freshness and partial-feed warnings remain visible.

## Validation and limits

- Production Next build: passed, explicit routes listed as dynamic server-rendered pages.
- TypeScript/Node unit tests: **84 passed**, including the additional Fastify boundary case.
- Standalone Fastify startup/authentication smoke: passed.
- Authenticated Next SSR integration: passed for queue, task, Organisation, seat and Settings; private-data isolation, nonce CSP presence, API rewrite and 404 checks also passed.
- Clean offline install/build/unit/service/SSR: see evidence/offline-verification.log.
- Browser acceptance: attempted, blocked before page execution. Chromium reports `socket() failed: Operation not permitted`. The four current Playwright cases are runnable but are not reported as passed. No screenshot/visual/mobile QA result is claimed.
- Earlier browser suites are preserved as migration references. They still contain old SPA selectors/workflows and are not certified by the new suite. The default playwright.config.ts selects framework-navigation.spec.ts; playwright.legacy.config.ts retains the earlier configuration. Do not count legacy suites as passed or silently treat this as the complete historical UI gate.
- No live Connect exchange, Tailscale ingress, service host installation, terminal attach or macOS gate was exercised.

## Features this does not finish

The prior candidate's unavailable terminal transport, authenticated seat messaging, thread writes/delivery, completion events, doorbell ingestion and recurring publisher installation remain unavailable. No draft is represented as delivered. The Organisation schema is still a candidate pending canonical adoption. This package is a framework migration, not evidence that those integrations now work.

## Apply and qualify

Review framework-migration.patch if the preceding TypeScript candidate has already been adopted. Otherwise use cumulative-from-872c7e85.patch against the originally supplied main. These are alternative application paths: do not apply both. The complete source tree is provided for comparison. Reconcile with subsequent maintainer changes before merging.

Read source/app/TodosWeb/README.md for exact commands. Build and start with Node 24.22.1. Keep ZEO_API_ORIGIN consistent at build and runtime. Keep the production Fastify account private and dedicated, and keep both listeners behind the existing Tailscale/HTTPS ingress. No ingress or host was changed here.

Back up state and retain a rollback deployment. The previous TypeScript session database can be retained; moving directly from Python requires fresh sign-in and must not delete unrelated stored work. Do not deploy fixture-api.ts as a service. Complete a real browser pass on desktop and iPhone, valid/denied/slow/expired Connect flows, preserved deep-link return, notes/recovery, source failure and stale-seat states before promoting.

Report each separately: merged commit, installed release, host/URL, live acceptance evidence and remaining work. Hold this return accountable to the source changes and evidence logs, not merely these claims.
