Prepared pending-ruling projection and managed read route

The authoritative work-ledger design comment5745116008 was re-read. Its rulings
query requires open requests oldest first. QueryPendingRulings now reconstructs
exact original request references rather than treating a later SOW copy as a new
request. Ordering uses original sequence, independent of current row order.

The lane-specific projection validates complete committed history before returning
at most128 locators, with a512KiB response bound. Resolved questions and terminal
lanes return no pending obligation. Changed source questions and corrupt history
refuse the whole result. Runtime answer authority is still independently admitted.

ledger.rulings accepts endpoint/session/scope and an empty closed query object.
It uses the canonical managed peer/session read path and durable AuditRead before
response. Its managed helper fixture verifies the original request after handover,
refuses foreign organization and unknown fields, and reads the retained audit's
method, session, seat and commit. Existing request/answer socket tests remain.

New storage fixtures cover original-vs-copied request, handover, one answer removing
only its obligation, offline clone reconstruction, corrupt historical charter,
changed question, foreign scope, empty/terminal lanes and reordered question rows.
New contention fixtures from9d use two real processes for duplicate and competing
answers, requiring one commit and complete receipt/history agreement.

This is not automatic Architect delivery: packet/session admission, durable
provider dispatch/reconciliation and restart sweep remain. No live store, owner,
controller, provider, credentials, activation or act9 operations are included.
New projection/socket changes require their own exact-head gate; older9d receipts
do not qualify them. Full717719scope remains outstanding.
