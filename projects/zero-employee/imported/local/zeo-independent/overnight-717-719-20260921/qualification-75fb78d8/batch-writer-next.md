Next: AppendGuardedRuling must strictly decode caller RuleCommand, take canonical
RulingAdmission/session, clone payload, and acquire existing checkout lock inside
held organization admission. Compute parent key with operationKey(scope,parentID).
One shared active.json dispatches closed v1/v2 intents; a different active operation
refuses before lookup or preparation. Unknown schemas refuse, no overwrite.

For new operation, query verified index for transaction_id=parentID before preparing.
If present, verify request digest and return complete batch receipt from the same
introducing commit; reject single operation collisions. This is fresh-clone replay.
Otherwise prepareRulingRecords at fixed UTC now, retain canonical v2 active then
archive intent before any Git effect. Guard before intent and before commitRecords.

For recovery, exact active/archive byte equality, canonical decodeRulingIntent,
parent scope/session/grant/command digest equality and retained old-head validation
are required. No selecting from the newer current head or re-running a provider.
Archived intent without active must have exact v2 receipt and committed ancestry/
record proof before returning or rematerializing. Preserve v1 bytes and behavior.

commitRecords installs both in one deterministic commit/CAS and materializes both.
Write immutable v2 receipt then clear only exact active bytes; interruption never
clears unknown intent. Boundaries for intent/git-ref/record-1/record-2/receipt/clear
need actual child-process-death tests, competing writers, fresh clone replay,
changed requests/sessions/grants, stale/ref/index/number-collision boundaries.
The source has no public ledger.rule route yet; route only through exact canonical
organization Architect grant, never ordinary project rule verb or operator seat.
