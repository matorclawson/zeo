sow: zeoconnect scheduled-operations v1 (ask msg-zeoconnect-20261016T174929Z-136e8c). Council DESIGN review of /Volumes/ZeoWork/zeoconnect/design/scheduled-operations-20261016/DESIGN-SOW-scheduled-operations-v1.md (sha256 364d26aa1ecd9412dd6f2f056b6c623f795cb3a5507bf43639cd37264ed5531c, 49 lines, read back). Context: connect-by-button-v0 (now sha256 bdb0cae3d10141ed72994de334fa1dd156d771fd631dc0ab60b98a3f577e5fcb) and zeoconnect main d328a608. Verdict id zc-zcsched-364d-v1.
GROUNDING (zeoconnect main d328a608):
- MemberBroker._effect runs an effect only with an approved, unexpired browser_approvals row for the key (else it creates a pending row and returns APPROVAL_REQUIRED), and it needs a DeviceGrant.
- The Broker role HAS select, insert, update on browser_approvals (migration 20260921210000:64; Council confirmed), and no trigger restricts status.
- The Broker has USAGE on schema private (20260906010000:265), and there's no default-privileges revoke, so a new private function is EXECUTE-able by PUBLIC unless revoked.
- The #146 forced-RLS GUC trap applies (fix pattern: 20261016060000).
- private.web_decide_approval requires membership, NOT the owner role, and there's no signed-in-at session column.
- The Bluesky connector sends no rkey and its reconciler is always UNRESOLVED.
- v0 safeguards dropped in v1: re-hash before send, per-application caps, crash resolution from the execution record.
P1 (CHANGES REQUIRED before PR A):
1) THE EXECUTION-TIME APPROVAL GATE IS UNDEFINED, AND THE ONE THAT EXISTS IS BROKER-WRITABLE (§1 l.5, §2 l.10, §3 l.15). "Calls the existing handler" means it runs only if browser_approvals holds an approved row, and the design never says how a schedule's approval gets there. Whatever the bridge, the Broker can INSERT or UPDATE an approved row today, so "unreachable by construction, twice" is false at the gate that actually releases the provider call. Fix:
   - spec the bridge (the approve function writes one approved row per schedule: request_digest = the schedule digest, a namespaced key, expires_at = run_at + window);
   - in PR A, a status trigger on browser_approvals: only the approver role sets approved or refused; the Broker may only insert pending rows and move approved → consumed (this also hardens today's per-write approvals);
   - spec the DeviceGrant at run time (from the proposer's grant; revoked or expired → failed: proposer_revoked);
   - APPROVAL_REQUIRED at run time → failed: approval_unavailable, not uncertain.
   - Tests as zeoconnect_broker_login: inserting an approved row and updating pending → approved both RAISE. Mutant: drop the trigger.
2) THE DB GUARD CONTRADICTS ITSELF (§2 l.10, §6 l.33). "The Broker's role has no UPDATE on those columns" can't hold: the worker (the Broker user) must write state, and so must a seat's cancel, and column grants can't restrict values. Fix with the ledger pattern:
   - tables owned by a NOLOGIN zeoconnect_schedule_owner, with no table grants to runtime roles;
   - the Broker functions (propose, cancel, claim, settle, reap, sweep) are SECURITY DEFINER, owned by it, with `set search_path = ''`;
   - the approve function is owned by a separate NOLOGIN zeoconnect_schedule_approver;
   - ONE BEFORE INSERT OR UPDATE row trigger:
     - → approved only when current_user = approver; every other write only when current_user = owner;
     - INSERT only with state proposed, attempts 0, and null approval_ref, lease and receipt;
     - an explicit transition table;
   - BEFORE DELETE and TRUNCATE triggers refuse;
   - the idempotent POST is ON CONFLICT DO NOTHING plus a digest compare, never DO UPDATE;
   - REVOKE ALL ON FUNCTION … FROM PUBLIC, anon, authenticated, service_role, zeoconnect_broker, then GRANT EXECUTE on approve to zeoconnect_web only.
   - Tests under the real login roles: has_function_privilege('zeoconnect_broker', approve, 'EXECUTE') = false; the Broker can't SELECT human_browser_sessions (the digests would allow impersonation); INSERT, COPY or upsert arriving approved RAISES.
   - Mutants: the REVOKE; the trigger events; the current_user check.
3) THE WORKER, REAPER AND WINDOW SWEEP REPEAT THE #146 TRAP (§3 l.15; §6 "Broker functions without an organisation argument"). A cross-org claim under forced RLS keyed on zeoconnect.organization_id silently sees NOTHING: approved rows never run, never reach window_passed, and nothing alerts. Fix:
   - an owner-role SELECT/UPDATE policy that matches only while a function-set GUC (e.g. zeoconnect.schedule_sweep = on) is set, as in 20261016060000;
   - the approver gets its own policy (session_digest + owner membership);
   - every write checks the affected row count equals the expected count, else RAISE.
   - Test in a FRESH transaction with the GUC never set (the #146 test passed only because an earlier call left the GUC set), claiming rows from 2 organisations. Mutant: drop the sweep policy.
4) WHAT "APPROVE THE WEEK" BINDS IS INCOMPLETE (§2 l.10, §5 l.30).
   - The click approves EXACTLY the displayed set: the form posts the (schedule_id, digest) pairs; WEB RECOMPUTES each digest from the arguments it displayed (never trusting a Broker-written digest column); all or nothing.
   - The digest binds: org and account; the connection revision and external account (a re-bound Bluesky account fails rather than posting; make expect mandatory for schedules); the expect fence; the namespaced key; the proposer; the payload bytes (restore v0's re-hash before send).
   - Require the OWNER role (document->>'role' = 'owner', as owner_only_disconnect does) and fresh authentication checked IN THE DB. That needs a signed-in-at session column, so connect-by-button A is a hard dependency of PR C.
   - Cap run_at at 14 days out and the window at 24 h.
   - Tests: a row proposed after render is not approved; a non-owner is refused; a stale session is refused.
P2:
5) LEASE AND IN-FLIGHT:
   - claim ONE row per transaction: compare-and-set to running, attempts + 1, a lease token, the window checked on the DB clock (clock_timestamp());
   - the lease outlives TimeoutStartSec/RuntimeMaxSec plus the handler timeouts (so expiry means the worker is dead);
   - completion is a compare-and-set on (id, lease token, state = running); if it loses to the reaper, the receipt is kept as evidence on the uncertain row;
   - CHECK (attempts between 0 and 1), and the trigger requires OLD.attempts = 0 to enter running;
   - a crash between the lease and the provider call → uncertain + p1; the reaper may read the execution record read-only to label it, and NEVER auto-fails.
6) NO EXIT FROM UNCERTAIN/TERMINAL; NO IN-PLACE EDITS. "Any edit returns to proposed" could resurrect an uncertain or failed row and double-send on the next approve-the-week.
   - A reschedule = cancel + a new row with a new key; running, done, failed, uncertain and cancelled are immutable.
   - Uncertain exits ONLY by an owner's WEB resolution (resolved_sent / resolved_not_sent), never back to runnable.
   - If edits are kept, compare to_jsonb(NEW) − mutable columns with OLD, and only from proposed or approved.
7) DRY-RUN IS UNDERSPECIFIED.
   - It must NOT go through invoke (that would create pending approvals, or consume one and record a kernel execution under the real key, replaying a fake "confirmed" later). Dry-run = admission + validation + preview only; the real dispatcher is never constructed.
   - Live comes only from a positive DB control (e.g. schedule_live): a missing row means dry-run, and an unreadable control means nothing is claimed. It's read in the claim transaction and recorded on the row.
   - No request field, environment variable, CLI flag or OpenAPI dry_run field selects it. Dry-run rows end in a distinct terminal state. Only zeoconnect_admin writes controls.
   - Note: dry-run never exercises the approval bridge or consume.
8) IDEMPOTENCY: namespace the key (sched_<schedule_id>; it collides with direct :invoke keys otherwise). State plainly that slice 1 has NO provider key (Bluesky sends no rkey and can't reconcile), so every ambiguous Bluesky outcome is a human-checked p1.
9) Restore DB caps (proposals per day per application, live sends per day per connection in the claim, payload bytes); over the cap → failed: over_cap + p1 (this matches summons' "over-budget = p1").
10) DEAD-MAN: alert rows carry reported_at; the reporter p1s on a stale worker heartbeat (over 5 min) and on approved rows past run_at + window. Alert payloads carry ids, state, reason and receipt id only (no argument text, no provider_detail).
11) SEAT READS: GET scoped to the device's granted connections; receipts via _wire_error (strip provider_detail); the approver as an opaque id, not an email; define "own" for cancel.
12) PAYLOAD STORE: key (org, sha256); check sha256 in the DB on insert; sweep only unreferenced AND settled rows; there's no upload route in §4. Slice 1 (Bluesky text) needs no payloads, so defer it.
13) TESTABILITY: every guard is in Postgres, and the SQLite twins can't prove grants, RLS or triggers. List the Postgres tests run under zeoconnect_broker_login and zeoconnect_web_login, each with a mutant (REVOKE, trigger events, current_user, sweep policy, attempts check, lease compare-and-set, DO NOTHING vs DO UPDATE, the live-control default, GET scoping), and make that suite part of the gate.
P3s:
- AUDIT: written by the trigger in the same transaction (covering the reaper and approve); never-change, no-delete and no-truncate triggers; actor = current_user beside the claimed actor; optionally a per-org hash chain via ledger_entry_hash.
- Drop the persisted `due` state (claim approved → running directly).
- DUPLICATES/DST:
  - deterministic producer keys per occurrence;
  - a partial unique index on (org, connection, operation, request digest, run_at), with same-digest rows flagged on the approval page;
  - UTC instants: refuse non-existent local times, and make the user pick an offset for ambiguous ones.
- Compute the digest and preview from the NORMALISED request (Kit's published_at defaults to now() at execution).
- Naming: channel vs connection_id; Q4's undefined "64 per batch".
- bluesky.post.create is publish-class, so enabling it on a connection stays the operator's (connect-by-button C).
AGAINST SCHEDULED-SUMMONS (zeo-rt; QUEUED until the ProfRod release and batch 1):
- Two schedulers, with no v1 conflict IF both designs write the boundary: zeoconnect schedules only concrete, approved EFFECT instants and never summons a seat; a summoned seat may PROPOSE, never approve; zeo-rt never times an effect by summoning a seat to :invoke.
- The real overlap is v2 recurrence (§9): rule now which register owns recurrence.
- Align the p1 fields (kind, id, state, reason, receipt ref) so the Architect gets one format.
RULING 1 (public vs tailnet): RECOMMEND THE TAILNET BROKER HOST.
- No device-token API goes public; seats already reach /v1 on the tailnet.
- Above all: on connect.zeo.ac the schedules API would be served by the WEB process and role, which holds EXECUTE on approve, so the proposer and approver processes collapse into one.
- WEB and the Broker are separate OS users, env files and login roles.
- The SDKs take a base URL, so moving later is configuration plus a review.
- Residual risk: an agent driving the owner's signed-in browser. Mitigate with step-up at the click (prompt=login / max_age), with that auth time bound into the approval.
RULING 2 (slice-1 operation): RECOMMEND kit.newsletter.create_draft AS THE FIRST LIVE OPERATION.
- It's draft-class: zeocore forces public: false and send_at: null, so it reaches no audience; a duplicate is one extra deletable draft.
- Build bluesky.post.create in slice 1 but DRY-RUN ONLY. Take it live only after clean live draft runs have exercised the bridge, consume, kernel claim, lease and reaper, and first to a TEST account (it's public at once, federates and is effectively irreversible, and has no idempotency key).
- Q2 "approve-the-week as per-write approval for publish-class" is acceptable only with P1-4.
- NOT checked: the scheduled-summons requirement text wasn't found by my reviewer (used from the Architect message as recorded in zeo-rt's sow680 evidence).
Verdict: CHANGES REQUIRED. P1-1 to P1-4 go in a v2 of the design before PR A; the P2s should go in the same revision. A design review only; no source or PR approval.
