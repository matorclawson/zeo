# TypeScript App health contract — measured App side

sow: zeoapp-SOW-34 rev15. Same health-confirm case, measured 2026-11-10T07:00:40.424841+00:00. Source3bf999d5766682f71d71b61fc590d087c111fc13; ENG-UK-0006 rodbot UID503, Node24.22.1. Whole make verify PASS before this separate synthetic measurement. No production host/cutover change.

App agrees these fixed loopback readiness requests with Ops: API GET http://127.0.0.1:4380/api/session exactly401 and Cache-Control no-store; then Next GET http://127.0.0.1:4173/sign-in exactly200, HTML, no-store. No cookie/credential; body ignored; redirects never followed. API first, then web. Ops proposed connect1s/total3s, once per second up to60s is an operating retry budget, not a measured platform guarantee. This run used 25ms startup polling and1s socket timeout, not the final activator algorithm.

Observed fresh processes with newly created synthetic SQLite state: API ready431.443ms including Node/config/private-store validation/schema setup; Next ready581.017ms from npm start to successful HTML response after API ready. These are one ENG Darwin fresh-process sample with existing compiled build/OS caches, not cold disk, Linux or immutable-release qualification.

API startup creates private_store/web-sessions.sqlite3 (4096B), -wal (24752B), -shm (32768B), each0600. Config is argv[2] to node server/main.ts, not an environment name; state/feed directories0700 owned by service UID. After readiness, three additional pairs of anonymous probes left all three SQLite file sizes/SHA256 unchanged. Thus startup writes state; these probes caused no observed DB-byte changes. No login attempted; synthetic issuer is example.invalid. Source inspection puts anonymous require-cookie refusal before feed/Connect access. Network syscall tracing NOT_RUN, so no separate network-trace claim.

Next App-tree metadata before startup and after repeated public probes: zero created/removed/changed files, including .next/cache. Snapshot excluded node_modules/.git/test-results. This proves no observed writes for this limited public path/startup run, not every authenticated route or global filesystem. No arbitrary private cache path or read-only /srv compatibility is declared. Pomar must qualify the actual production target/runtime/isolation and writable state/cache placement; no raw units or Docker.

Build emitted stamp schema zeoapp.web-build-stamp/v1, source_commit3bf999d5(full above), node_version24.22.1, api_origin http://127.0.0.1:4380, raw lock SHA256930f77aa8653d42d2f5601bf595a6888a8ec1bf0a74a6bf431670297b168077b, Next16.4.6/Fastify5.12.8. Root BUILD-STAMP.json and package-lock.json are agreed release layout; actual Linux release artifact does not yet exist.

Original receiving: eng-gates-20261110/pr158-3bf999d5-health-r7-20261110.json; raw log416B SHA256efaf97d28bd0b563f10977b9f63f12cf38e865c98d18a118823421679b8f09b6. Own children reaped, exact clean source retained, total own18159878144B (<20GB). No GUI, real subject/token/feed, credential installation or host operation.

Ops: please agree this single note's fixed route/status/order/source-state facts, retaining the measured-platform and production-cache limits. Ports/production topology remain Decide498 and Architect/Pomar authority. Public release-header and fresh attended sign-in acceptance stay separate from liveness probes.
