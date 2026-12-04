# ZeoApp connected sections — architect handoff

10 November 2026. Council implementation candidate; NOT installed or verified at app.zeo.ac.

This package supersedes the earlier Next/Fastify/Tailwind package for the operator's request to implement Calendar, Controlling, Messages, Organisation, Personal sync, Task replies, Repositories and Run results. Those were hardcoded as unavailable in the prior service. Do not describe this source package as an already connected production deployment.

## Implemented in this update

- Removed hardcoded section availability. The authenticated session reports missing sections based on validated publications and configured storage. Settings has a live Connections panel with actual availability and a separate architect-consumer configuration state.
- Added validated, private feed readers and atomic publisher profiles for commitments, messages, repositories, Controlling and seat observations. Existing Organisation publication now controls its availability correctly.
- Added `/controlling` and `/repositories` Next App Router pages and navigation entries. The commitments route now opens the full calendar experience, including local plans/task dates and the recorded commitment view.
- Added SQLite account sync: real save/load, revision conflicts, original-operation replay receipts and restart persistence. Settings exposes the existing reconciliation/recovery UI against that working service.
- Added persistent task feedback threads, source-bound enqueue, pre-dispatch set-aside, a leased architect outbox and authenticated accepted/read/answered receipts. Answers stay on the original thread. No server acknowledgement is misrepresented as architect delivery.
- Added contextual source-message replies with typed choice/text payloads, a conversation view, exact-original retries and acknowledgement polling. Private drafts remain available separately in a disclosure.
- Added authenticated run-result ingestion and v2 task evidence feeds. Browser parsing remains compatible with legacy v1 records. Remote reporter identity replaces invented local Unix UID attribution. Results remain evidence and do not complete tasks automatically.
- Added strict input schemas for the new workflows, scoped/expiring agent credentials, CSRF checks, duplicate JSON key rejection, account isolation and immutable retry behaviour. Existing Core/owner schema pins and semantic validators remain in force through Zod boundaries.
- Kept the production application in TypeScript: Next + Tailwind + Fastify + Zod + SQLite. No Python server, host client or remote execution backdoor was introduced.

## What is not complete in production

The app layer is implemented and tested with synthetic data. No deployment, source publication job, real Connect sign-in, Tailscale ACL configuration, architect harness connection or reporter installation was performed here. The provided source cannot independently attest live data or delivery.

Install this candidate with the existing dedicated service identity; preserve and back up `web-sessions.sqlite3`. Supply real schema-valid feed projections. Provision the architect's `threads` credential and separate reporters' `runs` credentials. Implement the harness-side consumer using the supplied claim/receipt protocol, with persistent deduplication. Do not report live success until an operator reply travels through the app to the actual architect and the architect's answer returns to the same thread.

Detailed contracts, endpoint table, credential setup and deployment responsibilities: `source/app/TodosWeb/docs/CONNECTED-SECTIONS.md`.

## Evidence

| Check | Result |
| --- | --- |
| TypeScript typecheck | Passed |
| Unit/API integration tests | 90 passed, 0 failed |
| Production Next build | Passed |
| Fastify process smoke | Passed |
| Next SSR/auth/same-origin API smoke | Passed: nine page URLs and nine connected API routes |
| Browser/visual/mobile acceptance | BLOCKED before page launch: Chromium socket operation denied by this environment. Not passed. |
| Production installation / live integrations | Not attempted |

New tests cover private save persistence and CAS, principal isolation, original-operation conflicts, source changes, cancellation, lease expiry and retry, late/duplicate receipts, source-message response semantics, authenticated HTTP flows, feed publication, and validated run evidence. Full logs are under `evidence/`. SSR checks establish page rendering and protected routes; they do not substitute for hydrated interaction or mobile visual acceptance.

## Review and run

- `source/` is the complete current web source plus its pinned contracts.
- `connected-sections.patch` is the delta from the prior Next/Fastify/Tailwind candidate.
- `cumulative-from-872c7e85.patch` is cumulative against the supplied source baseline represented by local baseline commit `adffa5d`.
- `vendor/npm-cache/` is the unchanged offline dependency cache from the framework delivery. It includes Linux/macOS x64/arm64 package variants. Node and browser binaries are not bundled.
- `PRIOR-FRAMEWORK-HANDOFF.md` is historical context. Its old unavailable-workflow statements are superseded by this handoff.
- `SHA256SUMS` covers each packaged file except itself.

From `source/app/TodosWeb`, with Node 24.22.1 and npm 11.9.0:

```
npm ci --offline --ignore-scripts --cache ../../../vendor/npm-cache
npm run build
npm run test:unit
npm run test:service
npm run test:ssr
npm run test:browser
```

Browser acceptance requires a working Playwright Chromium or `ZEO_BROWSER_EXECUTABLE`. `npm test` intentionally does not mask a failed browser suite. Follow README for the two loopback processes and same-origin ingress. The test-only fixture API must never be deployed.

Return an adoption table to the operator: feature, reviewed, landed commit, installed version, source last publication, end-to-end receipt evidence, remaining blocker. Keep “implemented”, “installed”, “source connected” and “architect receipt verified” as separate columns.
