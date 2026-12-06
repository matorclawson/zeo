# App interim switch contract R1 — source facts and unresolved migration

sow: zeoapp-SOW-34 rev15. Architect Decide498 INTERIM and finish/deploy direction, 10 Nov16:26Z. This is a reviewable plan and finite source review, not a switch line or execution grant.

Python urgent successor205008ea is based on7043d1bd; PR160 fullR3 is running. TypeScript parity branch currentlycaed8b4 is based on merged10efd and has source checks only; no Linux artifact exists. Both readers and Architect sequence precede any operator line.

## Closed source bindings for Runtime/Ops

- Source package root: app/TodosWeb. Node must be24.22.1, npm11.19.1 and exact root package-lock.json. write-build-stamp.mjs rejects a different Node patch. Linux native ABI/tuple and tar SHA remain measured inputs, not supplied by this plan.
- API WorkingDirectory is the immutable App root; argv is the pinned absolute node binary followed by server/main.ts and an absolute private config path. No npm invocation, package installation or compilation on production. Listen127.0.0.1:4380.
- Web uses the same immutable root/runtime: node node_modules/next/dist/bin/next start --hostname127.0.0.1 --port4173. This source uses ordinary Next output, NOT standalone output. Do not silently substitute a different entry.
- Build and runtime ZEO_API_ORIGIN is http://127.0.0.1:4380. BUILD-STAMP.json is zeoapp.web-build-stamp/v2, with platform{os,cpu,libc}, source_commit,node_version,api_origin,lockfile_sha256,next_version,fastify_version. Build facts describe the actual environment, never a requested target. The Next routes manifest must have one /api and one /auth rewrite to that exact origin. Next16.4.6/Fastify5.12.8; API first.
- Config schema zeoapp.typescript-service/v1: origin,connect_origin,application_id,connect_context_revision=browser-delegation-v1,private_store,published_feed_root,service_uid,ordinary_seat_uids,allowed_principals; optional/default agents[] and port4380. Agents contain hashes only. privateDirectory requires canonical same-service-owner exact0700; config single-link regular0600 <=16384B. The existing750 feed root is incompatible until the owning publisher/reader agree and qualify a transition.
- TS SQLite file private_store/web-sessions.sqlite3 with -wal/-shm; each existing file must be same-service-owner regular single-link0600. Sessions sets WAL/FULL/busy_timeout3000. Auth tables login_attempts and web_sessions. Workflow tables personal_documents,personal_operations,thread_operations,thread_receipts,task_runs plus indexes. Source does not establish any real production SQLite schema or migration compatibility.
- The API health probe is unauthenticated GET /api/session exactly401, no-store, no redirect; web /sign-in exactly200. These plus service identity and release proof establish readiness only, not attended sign-in or eight live sources.

## Critical correction: Python auth custody is NOT the TS SQLite schema

Python7043d1bd's todos_service.application constructs Sessions(PrivateStore(...)). sessions.py stores bounded private JSON files whose names hash logical keys, with a session-index, session:<sid>, login-index and login:<state> under one global private-store lock. It does not open web-sessions.sqlite3. Python205008ea retains this storage and adds app_expires_at for identity-only sessions. Therefore a backup/restore of a guessed SQLite file alone cannot preserve Python login state. Preserve the whole actual Python private namespace as well as any actual SQLite store and browser personal data; no empty replacement or silent cookie loss.

Before migration code/line: obtain metadata-only actual config/store/schema inventory via the reviewed custodian route. The service identity alone reads payloads; no tokens, raw cookies, principals or document contents in evidence. Agree the source/destination roots and current deployment preimage.

Proposed forward session mapping for review: while both services are quiesced under the existing actuator lock, import only ready identity-only Python rows with an index entry, empty classes/refresh credential, allowlisted principal and valid local app expiry into SQLite web_sessions. Keep the same raw browser sid (store only its SHA256 in SQLite), same CSRF, principal partition and expiry; no token becomes wire authority. Do not import login attempts or uncertain/revoked states. Compare collisions, refuse mismatched principal/CSRF/deadline rather than overwrite. Existing ready7043 rows without app_expires_at need an explicit reviewed policy consistent with the new30-day rule. Preserve originals, map/count/hash receipts and idempotent operation identity; raw import material stays private.

Rollback needs its own session reconciliation: TS-created sessions are absent from Python files; TS logout/revocation must not resurrect an older preserved Python row. Restoring a pre-switch backup alone could resurrect a logged-out session or discard new data. The migration design must address forward and reverse state, single writer, the logout/revocation ledger, failure/UNKNOWN and changed live state before a switch line. No current test proves this transition.

The operator names7043d1bd as the tested fallback, while urgent205's30-day successor is the next Python release. Keep7043 as the explicit required fallback until Architect changes that binding; do not silently name205 or claim7043 has the new lifetime.

## Cutover/rollback acceptance, not yet executed

1. Review exact main/source/lock/platform/artifact/stamp and private input metadata, actual preimage and fallback pins; refuse Darwin tree, missing native closure, wrong Node patch/origin, writable immutable root or unknown source outcome.
2. Match Linux build/rehearsal venue with the measured target. Prove cold start with immutable read-only release files and an explicit bounded Next cache policy; App does not currently have measured Linux cold-start/write evidence.
3. Existing actuator takes its lock, fences feed writers, quiesces the owned services and proves ports/PIDs gone. Capture a protected consistent backup of every actual state namespace, not a cp of a live SQLite main file. Disposable restore must pass integrity/schema/count checks. Complete and review session forward/reverse migration controls.
4. Activate the exact immutable root, start API then web, prove same release/runtime/config custody, exact health, preserved old sessions, logout/revocation and durable state. On any refusal use the reviewed rollback transaction, retain ambiguity and never replay an UNKNOWN switch.
5. Rehearse failed API startup, failed web startup, wrong release, redirecting/false-green health, rollback after a new session/logout, stale backup, migration collision, crash between stages and changed live state. Rig results are not production results.
6. Then operator desktop/iPhone sign-in and eight-section checks, real producer freshness, one Architect reply round trip with stable receipt and one actual reporter result. Update the adoption table only with observed stage/evidence.

Receiving ownership: Ops owns actuator/manifest/archive/operator activation+rollback lines; Runtime owns admitted Linux venue/runtime/units/private backup+restore; App owns candidate and session migration design/tests/switch acceptance; Pomar future backend; each producer owns its snapshot, Messenger owns bridge identity/consumer. No duplicate switcher, transport or host identity.
