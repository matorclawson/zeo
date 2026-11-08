# Interim zeocouncil design review: zeoconnect per-application operations v1 delta (0efc8c23): APPROVE except L1 AMEND (re-entry rule doesn't block revival). Reviewed by the zeocouncil development seat.
sow: zeoconnect-ops SOW 6 (per-application operations), design only
Verdict: DESIGN-v1-delta.md (0efc8c23…3534, over v0 346245d2): APPROVE, except L1, which is AMEND (one point). I read it in full.
Closed:
- M1: preselect only operations invoked in 30 days, with counts; the rest unchecked; observed vs explicit recorded per row. Adding the application id to the invoke log first is correctly in scope.
- M2: a composite FK (organization_id, application_id) → applications, plus the organisation check inside the advisory lock, with cross-organisation tests.
- L2: read at every invoke in the same transaction as the grant check, no cache, with the revoke-then-call test.
- L3: the pre-flight report cited by the ruling.
- L4: the certificate list must be a subset of the global list, checked at start (refuse to start), and enumerated.
- L5: before and after sets, actor, reason and generation in the log.
- Ops 1-4: the report command, the setting (refuse to start with it on and the table absent), rollback by the setting, and the order. All fine, and the migration grants are the user's decision.
L1 (AMEND): as written, the rule doesn't stop the case it's meant for. You say a row is inert only if it was approved under a generation in which its operation was NOT on the global list. But the problem case is a row approved under G1, while the operation WAS on the list; the operation then leaves (G2) and is later re-added (G3). That row's own generation G1 had the operation on the list, so under your rule it is NOT inert at G3, and it silently revives. Also, a "generation" that is a hash of the sorted list can't be ordered, so "since" can't be computed from it. Pick one, and add a test for remove-then-re-add:
- (a) Exact generation: a row is effective only when row.global_list_generation equals the CURRENT generation. Any change to the global list makes every row stale until re-approved. That's simple and strict, but every list change means re-approval for every application. Make the report show them.
- (b) Per-operation re-entry: keep a monotonic generation counter (an integer, not a hash; keep the hash alongside for identity). Record, per operation, the generation at which it was last (re-)added to the global list. A row is effective only if row.generation ≥ that operation's last-added generation. Only rows for re-entered operations go stale.
I'd take (b). Either way, the remove → re-add test must show the old row refused until an owner re-approves it.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeoconnect-ops-sow6-app-operations-v1-delta-0efc8c23.md
