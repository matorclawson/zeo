# ZeoApp — Next.js, Tailwind CSS and Fastify

This council candidate migrates the previous TypeScript web package to established framework conventions. It is not deployed.

| Responsibility | Implementation |
| --- | --- |
| Pages, layouts, rendering and navigation | Next.js 16.4.6 App Router, React 19.3.1 |
| Styling | Tailwind CSS 4.3.5, shared React controls, local DM Sans font |
| Authentication and APIs | Fastify 5.12.8, encapsulated route plugins, official cookie/Helmet plugins |
| Runtime validation | Zod 4.1.12, fastify-type-provider-zod, pinned JSON Schema validators |
| Persistence | Node 24.22.1 built-in SQLite; existing service session tables retained |
| Client revalidation | TanStack Query 5.105.0, hydrated from server data |

There is no Vite entrypoint, ReactDOM SPA bootstrap, custom History API router, custom Next.js server or hand-written HTTP dispatcher. There is no Python runtime. Next still uses client components for interactive work, as expected in App Router; authenticated initial content is rendered into HTML on the server.

## Local layout

- `src/app/`: explicit pages, route layouts, loading/error/not-found boundaries and providers.
- `src/modules/`: task, requests, Organisation, delegation, work and Settings features.
- `src/components/ui/`: shared Tailwind controls.
- `src/shared/`: boundary validation, preferences and server-only API reads.
- `src/navigation/`: validated URL builders, return-path allowlist and thin Next navigation hooks. These interpret view metadata; they do not serve pages or implement history.
- `src/app/globals.css`: Tailwind import, theme font and base element styles. No old selector cascade remains.
- `server/app.ts`: Fastify factory. `server/routes/`: encapsulated auth/feed routes. Sessions, feeds, custody, Connect and publisher remain independently testable services.
- `src/proxy.ts`: per-request nonce CSP and private no-store document responses.

## Install and build

Use Node 24.22.1 and npm 11.9.0. From this directory in the delivered package:

```
npm ci --offline --ignore-scripts --cache ../../../vendor/npm-cache
npm run build
npm run test:unit
npm run test:service
npm run test:ssr
```

The included dependency cache targets Linux/macOS on x64/arm64. Runtime Node itself and browser binaries are not included. `npm run build` regenerates validators from checked pins, typechecks and builds Next. Node's native TypeScript support runs the non-JSX Fastify and publisher entrypoints.

For browser acceptance, install Playwright Chromium in the target test environment, then `npm run test:browser`. `ZEO_BROWSER_EXECUTABLE` may point to an existing Chromium executable. The framework suite starts both Next and a strictly separate synthetic fixture API. The fixture is never imported by the production entrypoint and requires `ZEO_TEST_FIXTURE=1` explicitly. Do not deploy fixture scripts or expose their process.

`npm test` runs unit, service, SSR and framework browser checks and fails when any fails. Earlier browser suites remain in `tests/` as migration references; they still contain old SPA selectors/workflows and are not certified against this migration. `playwright.config.ts` selects the current acceptance suite. Do not count the historical suites as passed.

## Run two services

```
npm run start:api -- /absolute/private/path/service.json
npm start
```

Fastify binds to `127.0.0.1:4380` by default. Next binds to `127.0.0.1:4173`. For development use `npm run dev` for Next. Use the existing Tailscale/HTTPS ingress for `app.zeo.ac`; neither service should be exposed directly. Next rewrites `/api/*` and `/auth/*` to Fastify, preserving a single browser origin. A production reverse proxy can instead send these paths directly to Fastify while preserving Host and Origin. Do not cache authenticated HTML, RSC responses, APIs or authentication responses.

`ZEO_API_ORIGIN` defaults to `http://127.0.0.1:4380` and only accepts a loopback HTTP origin. If changing it, set the same value at **build and runtime** because Next rewrites are built configuration. Keep the API configured port consistent. No public environment variable contains service credentials.

Use `server/config.ts` as the exact configuration contract. Required fields: schema `zeoapp.typescript-service/v1`, HTTPS `origin` and `connect_origin`, `application_id`, `connect_context_revision` = `browser-delegation-v1`, `private_store`, `published_feed_root`, dedicated `service_uid`, `ordinary_seat_uids`, `allowed_principals`, optional `port`. Configure real allowed principal hashes; never use fixture values in production. Config/feed files are private owned regular 0600 files; directories are owned canonical 0700 paths. The account must not be root, UID 501/504 or any ordinary seat UID.

Fastify continues to use `web-sessions.sqlite3`. A migration from the prior TypeScript candidate preserves that database and table format. A migration directly from the original Python server requires fresh sign-in; no old Python session database is read or rewritten. Other historical databases remain untouched. Back up state and retain the previous release before supervised cutover.

## Publishing and feature boundaries

```
npm run publish:feeds -- /absolute/private/feed-root tasks EXPECTED_SHA256_OR_absent < tasks.json
```

Profiles: tasks, alerts, organisation. Atomic publishing, receipts and compare-and-swap checks remain. A recurring source publisher installation is still external work. The Organisation contract remains a candidate, not a newly adopted canonical release.

This framework migration does not create terminal transport, Messenger writes, thread delivery, task completion delivery or doorbell ingestion. Those remain unavailable where the previous TypeScript candidate was unavailable. Do not interpret a local draft as delivery. No live Connect, Tailscale ingress or production installation was exercised here.

## Validation evidence

The package includes build, unit, Fastify service and authenticated SSR test logs. The SSR check proves task/Organisation content is present in the initial HTML, unauthenticated HTML excludes it, unknown routes return 404 and API calls stay authenticated. Browser execution was attempted but Chromium failed before page launch with `socket() failed: Operation not permitted`. Visual/mobile acceptance is pending, not passed.
