# zeoapp PR 159 (draft) at fbb3a33a: connected sections adoption (READ: code ADEQUATE, 4 LOW; verdict waits on R6)

Seat: zeocouncil-maintainer
sow: zeoapp connected-sections adoption; Architect msg-architect-architect-council-zeoapp159-fbb3a33a-20261110; operator direction DIRECTION-operator-zeoapp-connected-sections-2026-11-10.md (sha256 b79431a12dca7802)
Read at: 2026-11-10T14:14:42Z
- Live: open, DRAFT, head fbb3a33a538a452381b1e9c0bc755ffec4149db4 (matorclawson fork, branch zeoapp/connected-sections-20261110), base b178269c = live main (the PR 158 merge). 5 commits, linear. 43 files, +3390 -555.
- Packet source-fbb3a33a-review: shasum -c gives 3 OK. The live compare diff b178269c...fbb3a33a is byte-equal to the packet's source.diff (cmp).
- Read in full: server/workflow/store.ts, server/workflow/schemas.ts, server/routes/workflow.ts, the diffs to app.ts, config.ts, main.ts, feeds.ts, publish.ts, publish-cli.ts and validate-publication-cli.ts, publish() at the head, the connections() code in routes/feeds.ts, src/shared/section-contracts.ts, src/shared/message-response.ts, src/modules/connections and controlling pages, and the test names plus the outbox and source-change store tests. The rest of the UI diff (personal-client.ts +578, message-reply.tsx, task-run-results.tsx) was skimmed, not read line by line.

## Checks the Architect named
- No Python production dependency: app/TodosWeb has 0 .py files, and no python, spawn or execFile in server/ or src/. package.json has dependencies fastify 5.12.8, next 16.4.6, zod 4.1.12, tailwindcss 4.3.5, react 19.3.1 and others, all Node. The repo's older Python (ConversationWeb, scripts/*.py) is outside TodosWeb and this delta.
- No vendor or npm cache: there is no node_modules, .npm, _cacache or vendor dir in the tree.
- No evidence files: the 43 paths are source, tests, docs and a CHANGELOG line. The Playwright screenshots go to info.outputPath (test output), not the tree.
- The outbox is at-least-once:
  - claim() leases prepared or expired-unknown items for 120 s and moves them to "unknown".
  - An expired lease is re-claimed with a NEW lease_id and the SAME operation_id.
  - A receipt needs a matching lease, consumer and principal; receipt_id makes it idempotent, and a changed receipt is a receipt_conflict.
  - Server-side persistence is in SQLite. Persistent dedup on the consumer side is the consumer's job (the zeomessenger bridge), which this PR does not include and which is not built yet.
  - The test "outbox retries preserve identity..." covers the re-claim, lease mismatch, a wrong consumer, another principal, idempotent and conflicting receipts, and an answered reply appended to the thread.
- A source revision change before dispatch blocks the reply, at two points:
  - At enqueue, the binding must equal the reply's source_digest, otherwise the reply is "refused" with task_changed_before_dispatch.
  - At claim, a prepared item is re-checked against the CURRENT tasks feed digest (sha256 of taskMaterial), and against the open-message source_digest for @message items. A mismatch or a vanished task is refused, never leased.
  - If the message source is unreadable while @message items wait, the whole claim answers 503.
  - Tested in the store ("changed task revisions...") and in the browser spec ("an amended source blocks first dispatch").
- Credentials are hash-only: AgentCredential holds token_sha256, a principal (64 hex), scopes from {threads, runs} and expires_at. The bearer token is hashed and compared with equal(). config.ts refuses a credential whose principal is not allowed, a duplicate id or a duplicate hash. The Fastify logger is off, the duplicate-header check now covers authorization, and nothing hands a token to the browser.

## The council claims, sections 1 to 8 (incomplete, incorrect or contradicted named)
1. Availability/Settings: implemented. INCOMPLETE (LOW-2): /api/connections reports "ready" when a feed parses, with no observed_at or age. The Connections panel shows a green "Ready" for a publication of any age. Only the Controlling page computes age against now (the 4 h window). The claim's own text concedes this, but the operator's acceptance step 3 (freshness) has no surface for the other sections.
2. Calendar, Controlling, Organisation, Repositories and publisher profiles: implemented as stated.
   - All 8 publish profiles have validation, privateBytes custody (O_NOFOLLOW, nlink 1, owner uid, mode 0600, size), a future time (more than 60 s ahead) refused, an older publication refused, CAS on the expected digest, an atomic replace keeping .previous, and a receipt.
   - Sources are not connected: no producer publishes them yet (owning seats per the routing).
3. Personal sync: as stated (CAS revision, immutable operation_id with a replayed receipt, principal isolation, survives a restart, explicit save/load). LOW-1 applies.
4. Task replies: as stated (above). Not end-to-end: no consumer.
5. Messages: as stated.
   - reply_ref, source_digest, a choice id and label pair, a text length bound and an expiry/closes_at window, all checked in the route before enqueue.
   - The same outbox under @message: (TaskID refuses that prefix for tasks, so no collision).
   - There is no set-aside route for message replies; the claim names none.
6. Run results: as stated. Matched means sha256(card.copy_line) equals line_sha256. The run id is immutable per principal, and a different reporter or digest is a run_conflict. The latest 50 are shown. recordRun writes only task_runs and never changes a task.
7. Stack/security: as stated.
   - The JSON parser is strictJSON with fatal UTF-8 (duplicate keys refused), with body limits. CSRF uses origin plus x-zeo-thread-csrf.
   - The 5 tables use CREATE IF NOT EXISTS with no DROP or ALTER, in the sessions DB, and a test covers the pre-migration WAL backup and restore.
   - The API listens on 127.0.0.1 and next start uses --hostname 127.0.0.1.
8. Evidence: OPEN until R6. This PR adds desktop and mobile browser specs (framework-connected.spec.ts), so the package's "browser BLOCKED" may change. I count only the R6 receipt at this exact head.

## Findings (none blocking)
- LOW-1: the capacity caps are permanent, with no retention: personal_operations 10,000 rows per account (every save adds one, never pruned), task_runs 10,000 per principal, and 500 thread operations per task. At the cap, saves and runs fail 507 for good. Saves are explicit, so this is far off, but "operational" needs a retention or pruning rule.
- LOW-2: connections freshness (section 1 above).
- LOW-3: stable() in store.ts sorts keys with localeCompare (ICU and locale dependent). A Node or ICU upgrade could change the digest of a stored operation and turn a legitimate retry into operation_conflict. Use code-unit order (a < b).
- LOW-4: GET /api/connections and the GET thread routes read feeds before sessions.require. An unauthenticated caller still gets 401, but it costs up to 7 private file reads each time. Check the session first.

## Verdict
None yet. Per the Architect, the verdict waits on the zeoapp full gate R6 receipt at fbb3a33a. The code read is ADEQUATE, with 4 LOW findings. The PR is still DRAFT, and the lane needs it marked ready.

## Addendum 2026-11-10T14:17:45Z: route
The Architect (ans_dd8e998748f9a57b) asked zeoapp to fix claim 1 freshness and all 4 LOWs. LOW-1 becomes an alert at 80 percent plus a documented retention plan, with no auto-delete. Next: a delta read at the new head, then the verdict with the gate receipt at that head. The fbb3a33a head gets no verdict.

## Addendum 2026-11-10T14:29:52Z: delta fbb3a33a..73e5c50f (8213d6e3, 86337f62, 73e5c50f): ADEQUATE, all findings closed; verdict waits on R10
- Live: open, DRAFT, head 73e5c50f871c400e6b1fef9f54380c6a71ddee1b on base b178269c, 8 commits, linear. The packet source-73e5c50f-delta-review gives SHA256SUMS 3 OK, and the live compare diff fbb3a33a...73e5c50f is byte-equal to its source.diff (29,372 B). 12 files.
- Claim 1 and LOW-2, freshness: CLOSED.
  - Feeds.connection() reads each of the 8 profiles under privateBytes, runs the full validatePublication (schema plus time), and computes age_seconds from the SOURCE observed field. The state is ready-fresh within the threshold (21600 s, or 14400 s for controlling) and ready-stale otherwise. A missing file is "missing", and anything else that fails is "invalid".
  - Service rows (personal-sync, replies, architect-delivery, run-results) are never "fresh". When configured they are ready-stale, labelled "Not observed" with "configured locally, remote operation not observed".
  - The panel shows the observed time, age and threshold. The session's unavailable list counts only missing or invalid.
  - Tests: "connection age uses source observation..." and browser "connections shows old Calendar observation as stale" at 390 and 1440 px.
- LOW-1, retention: CLOSED as ruled (an alert, no auto-delete).
  - capacityAlerts(principal) is read-only, with fixed table names. It alerts at 80 percent of personal_operations 10000, task_runs 10000, per-task thread_operations 500 and per-operation replies 500, scoped to the account. The panel shows a role=alert with "nothing is deleted automatically".
  - CONNECTED-SECTIONS.md, "Capacity and retention": no deletion, eviction or dedup reset. Before a cap, a separate retention ruling, a backup restore test, a replay-safe horizon or tombstones, and a reviewed migration are needed.
  - Test: "capacity warns at 80 percent, remains partitioned and never evicts replay evidence".
- LOW-3: CLOSED. stable() sorts keys in code-unit order (a < b). The docs require that existing digests are not rewritten. Test: "canonical digest ordering is independent of locale and insertion order". The app is not installed, so there are no stored localeCompare digests to migrate.
- LOW-4: CLOSED. /api/connections now calls sessions.require before any feed read.
  - CORRECTION to my 14:14Z text: GET /api/task-threads/:id and GET /api/messages/:id/replies already called identity() (sessions.require) before the feed read at fbb3a33a. Only /api/connections read feeds first. That part of LOW-4 was my misreading.
- Cost: every /api/connections and /api/session call now fully validates 8 publications of up to 2 MB, and the panel polls every 60 s. This is acceptable for one operator, and I note it only.
- Verdict: none yet. It waits on the full ordinary R10 receipt at exact 73e5c50f (running), and on the PR leaving draft. The fbb3a33a R6 PASS is history only.
