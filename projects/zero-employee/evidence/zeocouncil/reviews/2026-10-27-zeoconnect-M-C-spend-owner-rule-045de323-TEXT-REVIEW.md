# zeoconnect M-C (20261028120000_model_spend_owner_rule.sql, 3222978e) at 045de323: first full text read

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR: a zeoconnect worker, filed by zeoconnect. REVIEWER: zeocouncil-maintainer.
sow: zeoconnect-seat-SOW-19

Read by me:
- The migration IN FULL: 961 lines, 52430 B, sha256 3222978e recomputed.
- Mechanical diffs against the prior definitions:
  - owner_allowable_operations() against 20261027120000: every row unchanged, plus exactly the one moonshot row;
  - application_operation_allowed, web_set_application_operations and web_application_operation_choices against G (20261016090000): only the stated changes, plus STABLE dropped on the admission boolean;
  - owners match G section 8 (grant_owner, approver, approver).
- In full: the Python diff 032ea4af..045de323 for application_operations.py, web_applications.py and owner_allowable.py.
- Test names for the venue file and the unit file. How the venue fixture makes a moonshot connection: connections.provider has no check, and the row is retyped in SQL.
- For context:
  - ledger_scope (part2:58-70);
  - ledger_enter_application_cap's answers (M-D: invalid only no_organisation_cap and above_organisation_cap; stale; entered; argument errors raise).

Nothing was run.

## Verdict: ADEQUATE AS TEXT for a venue run once RC-1 is done

Correct on reading:
- Three layers of default deny:
  - the deferred guard: allowed rows only; the provider is taken from the list, not from the connection;
  - the admission boolean: `effect_class <> 'model_spend' or cap_live`;
  - the reserve, which stays authoritative.
  The Python twin fails closed when no SpendCapLive source is supplied.
- The save, step by step:
  - order: shape, then the session, then the application (row security), then the advisory lock (same key as G), then freshness;
  - the actor comes from the session, checked against the ledger pattern before any lock;
  - range checks on both numbers;
  - the connection was given, is live and is of the provider; the operations are a subset of the provider's spend list;
  - a zero cap with operations is refused.
- Compare-and-set:
  - The cap revision and every spend grant row of the connection are checked before any write.
  - Both are stable under the advisory key, because the definer is the only cap-entry writer.
- Typed confirmation:
  - required to allow or to raise, never to lower, clear or revoke;
  - matched by a regex, then exact numeric × 10^6 equality;
  - compared only, never stored or echoed.
- Writes, then the ledger LAST:
  - The sub-block runs on ZS001; a non-entered ledger answer rolls back the grant writes and their queued deferred events.
  - The advisory lock is xact-level and stays.
- No ledger lock before the cap call. No lock on the app cap row (L1).
- No deadlock cycle:
  - the save holds the advisory lock and grant rows, then waits on the ledger row;
  - the reserve holds the ledger row and touches no grant row;
  - the operator's entries touch no grant row.
- web_set_application_operations refuses a spend id (the count excludes the class) and never revokes a spend grant. The list hides the class. The Python twins match (plain_allowable_for, and the skip in the revoke loop).
- Privileges:
  - the two ledger reads go to grant_owner and approver only (the state read to approver only);
  - the guard function is revoked from runtime roles;
  - the save is executable by zeoconnect_web only;
  - the cap function is executable by the approver only.

## REQUIRED before the venue run is accepted
- RC-1 (P2): M-C's organisation-ceiling pre-check (step 12) contradicts M-D at 032ea4af.
  - M-C checks EVERY non-zero save. A LOWER above a since-cut organisation cap is therefore refused (above_organisation_daily_*), and so is a lower when the organisation row is gone (organisation_cap_missing).
  - M-D now admits both, and its test `test_a_lower_or_a_clear_is_never_blocked_by_the_organisation_caps` asserts it. Through the ONLY writer (this definer) that M-D behaviour is unreachable.
  - Fix: apply step 12 only to a first set (no app row) or a raise in either number, the same predicate as M-D. Compute v_raises before step 12.
  - Add the venue case: the organisation caps are cut below the app cap; the owner lowers (above the new ceiling) and the answer is saved. A raise is still refused.

## Decisions on the open items
- (1) Placeholder operation id and provider (`moonshot.chat.create`, `moonshot`): ACCEPTED as placeholders. The names are Q9 for the Architect. A rename is a new migration plus the Python row plus the exact-set pin, as the file says.
- (2) Provider.MOONSHOT not added: ACCEPTED. The rule is ready and activates nothing; key intake D-1 comes first.
- (3) Execute on the cap function for the existing approver role: ACCEPTED, with a pin test instead of a new role.
  - The catalog test asserts that among functions owned by zeoconnect_grant_approver, only web_set_application_spend's prosrc names ledger_enter_application_cap.
  - It also asserts has_function_privilege on the cap function is false for every role but the approver (and its owner).
  - That gives the dedicated role's guarantee without widening who writes the grant table.
- (4) The deferred constraint trigger: ACCEPTED (no marker any WEB caller could set). Add a venue case: with `set constraints all immediate` before a first allow, the save fails closed and nothing is written.
- (5) The typed amount by numeric equality (5 = 5.0 = 5.00): ACCEPTED. The WEB page shows the amount in one canonical rendering. A calls-only raise asks for the amount: ACCEPTED.
- (6) An unchanged save appends no chain entry and keeps the revision: ACCEPTED. Grant changes are audited on the grant rows (decided_at, granted_by).
- (7) Grant revisions compared as the strict set of every spend row on the connection: ACCEPTED.
- (8) A jsonb answer rather than G's text: ACCEPTED (the reasons and the readback revision need it).

## P3
- P3-1: After a ledger 'invalid', the reason is rebuilt from a re-read of the organisation caps. If the operator moved them again in between, the mapping can name a cap that is no longer exceeded. Take missing vs above from `v_failure->>'detail'`, and use the re-read only to say which dimension.
- P3-2: A clear revokes allowed spend grants of the application on OTHER live connections as well. Those rows are outside this save's grant compare-and-set. That is the safe direction, so it is accepted; say so in the answer or have the readback re-read all connections.
- P3-3: For a half-zero save (spend 0, calls raised), v_raises asks the owner to type "0". Consider `v_raises := not v_dead and (...)`.
- P3-4: Both ledger reads leave `zeoconnect.ledger_organization_id` set in the caller's transaction. That is harmless, because ledger_scope() re-derives it from zeoconnect.organization_id on every ledger call (part2:58-70). Say so in a comment.
- P3-5: application_operation_allowed goes from STABLE to VOLATILE. The venue run should confirm that no Broker query, policy or index relied on STABLE.

Venue-only unknowns:
- Row security on applications and connections inside the approver-owned definer (G's pattern).
- Deferred-event discard on the ZS001 sub-transaction rollback.
- `create or replace` under `set role` for each owner.
- jsonb `is distinct from` with integer revisions.

Next: RC-1, then the later venue session for M-B and M-C (zeoconnect: not in the 04:15Z session), the receipt, and the operator's migration decision.
