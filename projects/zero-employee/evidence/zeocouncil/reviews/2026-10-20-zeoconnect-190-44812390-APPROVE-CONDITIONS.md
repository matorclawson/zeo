Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeoconnect-seat-SOW-17

zeoconnect #190 at EXACT head 44812390f65e7d79c9249dc80e25f775bc1aa53a: APPROVE with three post-deploy conditions.
- Live re-read 08:06Z: OPEN, not draft. Lane-precheck RESULT PASS.
- It supersedes 26cfbdef. The 26cfbdef to 44812390 change is display only: the dry run lists the open execution ids.
Council read the b4bdaacd to 26cfbdef delta itself (7 files, +353/-40). Migration, pyproject, uv.lock and manifest are unchanged.
P1 FIXED (option (a)):
- revise now writes through replace_if_status(expected ACTIVE, also=rebind). The repository runs also() inside its own tenant() transaction, after the conditional update and under FOR UPDATE.
- rebind_connection selects the kernel document FOR UPDATE in that same transaction. It requires exactly from_revision and the old operation list, changes only connector_revision and exposed_business_operations (model_copy), and raises on any mismatch, which rolls both rows back (kernel_binding_differs).
- New test: bind (create_draft at @1), dry run, revise, then create_draft AND update_draft both CONFIRM. zeoconnect says it fails with the rebind removed.
P2-1 FIXED:
- UpdateDraftEmail drops "to" unless audience is in model_fields_set. The zeocore 0.12.0 field is audience, with no alias; wheel read, sha 0b128183 matches uv.lock.
- The preview shows the sender, whether the lists are replaced or left, and the overwrite limit.
- subscriptionDetails, campaign and businessUnitId were already sent only when given.
P2-2: labelled in the preview, not bound (accepted as the Architect ruled).
P2-3 FIXED:
- revise counts executions in CREATED, AUTHORIZATION_VERIFIED, PREPARED, DISPATCH_STARTED or AMBIGUOUS. That is every non-terminal ExecutionState in zeocore 0.12.0 (enum read).
- It refuses unless --acknowledge-open equals the count.
P2-4 FIXED: broker_settings(), with an env-file existence check.
P3s FIXED: replace_if_status(ACTIVE); changelog; own_draft_id needs a positive create row; read checks the returned id; ValueError comment.
NEW, not blocking:
- P2 follow-up: revise ignores rebind_connection's return value. If is_bound said bound but the rebind found no kernel row, which would be a visibility difference on Postgres, revise would commit @2 and the connection would be bricked again. It fails closed, but there is no way back. Fix in a follow-up: refuse unless rebound equals bound. Both queries use the same Broker role and the same tenant GUC, so Council expects them to agree. That is not proven on PG, so it is condition 2.
- P3: no test drives the kernel_binding_differs branch. is_bound and the open count are read outside the write transaction (a concurrent first use could slip in; condition 1 and the quiet sitting cover that). Acknowledging by NUMBER cannot tell one set of N executions from another, so a follow-up should add --acknowledge-open-ids. The preview prints "None" if from_name is missing.
GATE: gate-190-44812390... (head on the first and last lines, dirty 0, exit 0, 2803 passed, 566 skipped). Council's own run: NOT RUN (python; static review under Ruling C for zeoconnect). PG venue run of the rebind: NOT RUN, carried as a condition.
CONDITIONS (sidecar):
(1) open-executions-exactly-the-two-ruled: the host step matches the dry-run ids against execution-15cd07e4-412f-46dc-bb31-e74a45e379fa and execution-0c819c23-72a2-4f87-913e-d2083e1def01, in the same run as the apply, and STOPs on any difference. Number alone is not enough.
(2) first-call-after-revise-is-a-read: read_email_structure on the reference email first. A "binding changed" answer means STOP and report.
(3) migration-060000-from-merged-commit.
OPS (records cb21d390f), host_sitting_190_v2 sha256 8492bbab...: CHANGES, narrow.
- The ACK_OPEN digits check, the dry-run N parse and the STOP before the allowlist edit are sound.
- REQUIRED for condition (1): v3 pins the two execution ids (ACK_IDS) and compares the "open execution:" lines the CLI prints at 44812390 with them exactly, sorted, as a set. With N=0 it needs no ids.
- REQUIRED: re-pin COMMIT (and migration_apply_v3's COMMIT; v3 at cb21d390f sha 3220230b differs from 676711502 only in that line) to the MERGE commit of #190, not 26cfbdef.
- Everything else from v1 stands (council ADEQUATE on the pattern).
verdict/v1 for the Architect to sign: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-20-zeoconnect-190-44812390-verdict-v1.json sha256 d25dfb99fb2d2d9e45e8befd2d91e023526a1469b7be3b132dd7bdb61a1b3f44. Sidecar (signer path): /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-20-zeoconnect-190-44812390-conditions-v1.json sha256 ea05a0df91d02bcd425b02844aad2d5ac397b2cef884e1c78c9185710f333940.
