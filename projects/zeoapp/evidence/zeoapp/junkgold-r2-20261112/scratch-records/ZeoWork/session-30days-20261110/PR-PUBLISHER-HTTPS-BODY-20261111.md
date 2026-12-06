sow: zeoapp-SOW-34 rev15 / zeoconnect-ops-SOW-11 / Runtime715.

Add the operator task+alert HTTPS publisher required by the TypeScript-first direction, beside sessions PR161. A dedicated hash-only scoped credential submits both files as one CAS-protected atomic pair; invalid input preserves the last good pair, and uncertain postcommit results require readback.

Current stage: wire/authority/storage contract defined in docs/operator-feed-https-publisher-v1.md; server implementation and fixtures in progress. Client/rig/mutants belong to zeoconnect-ops. No client implementation duplicated here.

Architect fixed: Authorization Bearer; one credential restricted to tasks+alerts; at most30days/noauto; rodbotMini custody; one atomic pair; TLS publichost/requestid; server validator authority. App defines route/body/CAS/closedstatus/receipts. One atomic pair-state rename is needed because two leaf renames cannot atomically publish both files. Bounded quiesced export handles unchanged Python rollback without account-state restore.

Candidate/typecheck/whole qualification NOT_RUN, no installed endpoint, credential or live publish. Draft for scoped review while implementation proceeds. Exact head will be kept current after implementation.
