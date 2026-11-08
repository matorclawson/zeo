sow: zeoconnect scheduled-operations (re-review on ans_5a21647a4838d6c8, following zc-zcsched-364d-v1). Council DESIGN re-review of /Volumes/ZeoWork/zeoconnect/design/scheduled-operations-20261016/DESIGN-SOW-scheduled-operations-v2.md (sha256 fbadb32e1be95cc76881a56533ceb0e31921d6d655767cf67511d0cb2f791527, 54 lines, read back), against main d328a608. Verdict id zc-zcsched-v2-fbad-v1.
GROUNDING, confirmed by Council:
- the Postgres approval store loads the gate from the `document` jsonb column (app/broker/approvals.py:177-187: select approvals.c.document → ApprovalRecord.model_validate), so status and request_digest come from the DOCUMENT, not the status column;
- for_request accepts APPROVED AND CONSUMED (member.py:336-341);
- the Broker holds select, insert and update on browser_approvals, and no DELETE.
P1 STILL OPEN, P1-1 (§A l.6): restricting the status COLUMN does not close the gate. Broker writes that pass your listed tests but still forge or retarget an approval:
- (a) UPDATE a pending row's `document` to {"status": "approved", …} with the status column left pending;
- (b) approved → consumed while ALSO changing request_digest, idempotency_key, expires_at, expected_binding or connector_revision (in the columns or the document); consumed still passes for_request, so the approval is retargeted;
- (c) a same-status UPDATE of an approved or consumed row's other columns.
Fix, written precisely in the trigger:
- zeoconnect_broker:
  - INSERT only with status = 'pending' AND document->>'status' = 'pending', no decided_at, and NEVER a key beginning sched_;
  - UPDATE only approved → consumed, with NEW.document − '{status,decided_at}' = OLD.document − '{status,decided_at}', every other column = OLD, and NEW.document->>'status' = NEW.status;
  - no other UPDATE.
- zeoconnect_web_definer: only pending → approved or refused, with the same freeze.
- zeoconnect_schedule_approver: INSERT only of APPROVED sched_ rows, in the same transaction as the schedule approval, as a PLAIN INSERT (never ON CONFLICT DO UPDATE, or a Broker-pre-inserted pending sched_ row would be approved with the Broker's digest).
- Any other current_user: refuse. A BEFORE DELETE refusal trigger, plus a test that has_table_privilege('zeoconnect_broker', 'browser_approvals', 'DELETE') = false.
- Tests and mutants: the document-only forgery; a digest change during approved → consumed; a same-status update; a pre-inserted sched_ row; dropping the document-equality clause.
- BRIDGE DIGEST: with expect mandatory, the handler compares identity_digest(canonical_json(arguments), expect), the FENCED identity (member.py _effect: approval_digest = identity or request_digest), not the plain request digest. Spec it as the fenced identity, stored as a bound column covered by D and derived by approve in the same transaction from the same stored bytes (a plain digest would make every live run approval_unavailable).
- The bridge document must be a COMPLETE ApprovalRecord (apr_<uuid>, connector_revision, expected_binding, preview, issued_at, account_id = the proposer's account), with a conformance test that the Broker's ApprovalRecord.model_validate accepts an approver-written row.
P1-2, P1-3 and P1-4 are APPLIED, with the items below.
P2:
- P2-A, PER-ROLE TRANSITIONS: "→ approved only for the approver; every other write only for the owner" leaves WEB unable to cancel or resolve (or pushes those into owner functions the Broker can EXECUTE). Define a per-role transition table:
  - approver: proposed → approved; {proposed, approved} → cancelled; uncertain → resolved_sent / resolved_not_sent;
  - owner/Broker functions: INSERT as proposed; the seat's cancel of its OWN {proposed, approved}; approved → running, failed (window_passed / over_cap) or dry_run_done; running → done, failed or uncertain.
  The Broker NEVER reaches resolved_*.
- P2-B, THE SWEEP GUC IS A BUG GUARD, NOT A BOUNDARY: any session can set a custom zeoconnect.* GUC. A seat has no DB session, but the Broker process can set_config('zeoconnect.schedule_sweep', 'on', true) and then call a tenant-scoped owner function (list, cancel, propose), where the sweep policy then matches. The existing threat model already concedes a hostile Broker can name any tenant, hence P2. Fix:
  - key cross-organisation access on a ROLE: a NOLOGIN zeoconnect_schedule_sweeper owns ONLY claim, reap, sweep and heartbeat, with the cross-org policy;
  - tenant-scoped functions are owned by schedule_owner, with only the tenant policy plus explicit org and device predicates;
  - at minimum, every non-sweep definer clears the GUC on entry;
  - test: as the Broker login, set the GUC, call list and cancel, and see only your own organisation.
  (The same weakness exists in zeoconnect.ledger_sweep, 20261016060000: noted for the ledger owner.)
- P2-C, "SQL RECOMPUTES A THIRD TIME" IS RISKY: the kernel's digest is Python json.dumps(sort_keys, separators, ensure_ascii=False) (not JCS), while Postgres jsonb::text differs in spacing, key order (length-first) and number normalisation (1e2 → 100). Fix:
  - store the canonical request BYTES (request_body) exactly as the kernel will receive them;
  - define D as sha256 over a fixed-format, length-prefixed record (org, account, connection, revision, external account, operation, sha256(request_body), the expect digest, key, proposer, payload shas, run_at, window);
  - SQL only hashes stored bytes, with no JSON canonicalisation in SQL;
  - the worker passes json.loads(request_body); prove dumps(loads) stability on shared vectors.
- P2-D, AN IMMUTABILITY CONTRADICTION: "the receipt is kept as evidence on the uncertain row" and "the reaper may LABEL the row" both update a row §E declares immutable. Use fill-once (null → value) evidence and label columns for the owner or sweeper, frozen after, or an append-only scheduled_operation_evidence table.
P3s:
- FRESH AUTH: the signed-in-at column is set ONLY by an interactive IdP authentication (id_token auth_time), never bumped by a session refresh.
- The approver role needs its own SELECT policies on human_browser_sessions and organization_memberships (else it fails closed via the row-count raise).
- approve refuses if the connection's CURRENT revision ≠ the stored one.
- Dry-run leaves bridge approvals live until expiry: write bridge rows only for live-mode rows, or have the reporter list the residue.
- Name where the cap values live (an audited zeoconnect_admin-written row) and their defaults.
- Say who notices if the reporter itself stops.
- "64 per click" is fine for draft-class; for publish-class, lower it (e.g. 14) or require a typed count confirmation.
- The partial unique index must exclude cancelled rows (a reschedule may keep run_at).
- Add the P1-1 document/freeze mutants and the P2-B GUC-forgery test to §H.
- Resolution leaves the kernel's ambiguous execution for the old key untouched; a re-send is a new row with a new key.
§J, WHO OWNS v2 RECURRENCE: ONE register, zeo-rt.
- zeoconnect stays permanently INSTANT-ONLY: drop "recurring rules" from §9, and keep approval per concrete instant. Two recurrence engines would mean two DST and occurrence-key implementations, plus a "standing approval" of future content nobody has seen.
- BUT the operator's original requirement is deterministic sends "with no seat and no model". So zeo-rt's entry for deterministic effects fires a DETERMINISTIC, MODEL-FREE producer job (e.g. `zeo connect schedule add` with a per-occurrence key <rule>/<UTC occurrence instant>), not a summoned seat; a summoned seat is used only where content needs judgment. If summons v1 can run only pomar seats, that job kind is a zeo-rt requirement to add.
- Deterministic keys make a restart or DST re-fire an idempotent repeat; DST is evaluated only in zeo-rt.
- If zeo-rt is down, nothing is proposed: the approval page is visibly empty and the summons-side p1 fires.
RULINGS (§K): both adopted as Council recommended; nothing to add.
Verdict: ADEQUATE WITH CHANGES. The open P1-1 is a precise trigger paragraph, not a redesign. Make P1-1 and P2-A to P2-D BINDING ACCEPTANCE CONDITIONS of PR A, with the listed tests and mutants, or put them in a short v3 if you want a clean design record. Design only; no source or PR approval.
