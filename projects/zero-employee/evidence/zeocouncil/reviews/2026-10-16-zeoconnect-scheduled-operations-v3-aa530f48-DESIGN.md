sow: zeoconnect scheduled-operations (re-review on ans_76bd6a9325eeefc7, following zc-zcsched-v2-fbad-v1). Council DESIGN re-review of /Volumes/ZeoWork/zeoconnect/design/scheduled-operations-20261016/DESIGN-SOW-scheduled-operations-v3.md (sha256 aa530f48c8b67d9532bf8574a3bceef896ab66a529c202ef0900ca663af4c4c4, 24 lines, read back; a delta on v2 fbadb32e, which still hashes the same). Checked against main d328a608. Verdict id zc-zcsched-v3-aa53-v1.
- Nothing in v2 is removed or weakened.
- P1-1 is CLOSED, word for word:
  - Broker INSERT: pending status and document status, no decided_at, never sched_;
  - Broker UPDATE: only approved → consumed, with document − {status,decided_at} equal, every other column = OLD, document status = status, and no other UPDATE;
  - web_definer: pending → approved or refused, with the same freeze;
  - approver: a PLAIN INSERT of approved sched_ rows only (no ON CONFLICT DO UPDATE, rationale stated);
  - any other current_user refused; BEFORE DELETE refuses, plus the has_table_privilege test;
  - mutants exactly as specified;
  - the bridge digest = the FENCED identity, as a bound column derived from the same stored bytes; a complete ApprovalRecord plus a model_validate conformance test.
  - Council re-grep at d328a608: no live Broker route calls decide_approval today; the only browser_approvals writers are approvals.py (the Broker) and private.web_decide_approval, so the trigger breaks no live path.
- P2-A to P2-D are APPLIED (the transition table; the NOLOGIN sweeper with the GUC cleared on entry plus the forgery test; stored request_body plus a length-prefixed D with no SQL JSON canonicalisation plus vectors; the append-only evidence table).
- The P3s are applied:
  - auth_time only from interactive sign-in; approver SELECT policies; a changed current revision refused;
  - bridge rows only for live mode; caps in an audited admin row (missing caps → no live send: the correct default);
  - heartbeat staleness read by zeoconnect-ops health; 14 per publish-class click plus a typed count;
  - the partial index excludes cancelled; resolution leaves the kernel record untouched.
- Recurrence is instant-only, with zeo-rt as the single register (the Architect to confirm with zeo-rt).
NEW P2-E (introduced by v3; make it BINDING with the others): §2.A gives approved → running, approved → failed (window_passed/over_cap), approved → dry_run_done and running → done/failed/uncertain to "Owner/Broker functions", but §2.B gives claim, reap and sweep to the new zeoconnect_schedule_sweeper. With a current_user trigger, either the sweeper is refused (broken) or owner and sweeper get lumped together, and the tenant-scoped owner functions the Broker calls for seats can then move rows to running. Fix: ONE THREE-ROLE transition table:
- OWNER: INSERT as proposed; a seat's own {proposed, approved} → cancelled; and, if completion stays tenant-scoped, running → done/failed/uncertain by compare-and-set on the lease token;
- SWEEPER: approved → running (claim), approved → failed (window_passed/over_cap), approved → dry_run_done, running → uncertain (reap);
- APPROVER: as in §A.
Sweeper functions take no row-selecting argument other than the secret lease token. Tests: the owner cannot claim; the sweeper cannot cancel or insert.
P3s (put them in PR A; not blockers):
- (a) the approver's bridge INSERT is checked IN THE TRIGGER (not only the function) against a matching schedule row in this transaction (key 'sched_' || id, state approved, digest = the stored fenced-identity column, account = the proposer's, expires_at = run_at + window). Test: a mismatched digest RAISES.
- (b) at the Broker's pending INSERT, require the key columns to equal their document fields (request_digest, idempotency_key, org, account, connection, operation).
- (c) restate NEW.document->>'status' = NEW.status for web_definer in the trigger (today only RLS WITH CHECK holds it).
- (d) a BEFORE TRUNCATE trigger on browser_approvals for parity.
- (e) "any other current_user: refuse" also catches zeoconnect_migrator and superuser fixtures (triggers fire for superusers): state that a repair is a reviewed migration, and that PG test fixtures create rows through the real roles.
- (f) in D's fixed record, encode run_at and window as integer epoch microseconds and seconds, never timestamp text.
- (g) the evidence table gets never-change, no-delete and no-truncate triggers, with INSERT only for owner and sweeper.
- (h) approved → dry_run_done is a compare-and-set on state = 'approved' with the mode recorded, like the claim.
Verdict: DESIGN ADEQUATE, with BINDING acceptance conditions on PR A: P1-1 and P2-A..D as written in v3, PLUS the new P2-E (one three-role transition table across owner, sweeper and approver) with its tests. The P3s (a)–(h) go into PR A. Design only; no source or PR approval.
