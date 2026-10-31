# Group B1: reused and mirrored mail reads

sow: zeoreviewer-SOW-01 rev17 / Runtime715

Current main: a0cf7195d40d643a77fb7e3cac6c6228290ab161. Static source review; no prior Council findings read, no live mail/store/host inspection or candidate execution.

MEDIUM ZM-MIRROR-UNCERTAIN-REPLY-RECIPIENT-01: an uncertain reply whose original sender is absent from the SQLite projection invalidates only the replying actor. cmd/zmsgd/main.go treats an execution error/nonzero result as uncertain and calls mirrorNoteWrite; mirror.go noteWrite finds the original sender only through m.st.Sender and deliberately skips allGen when that lookup fails under uncertainty. Both the immediate and delayed note use the same possibly unrefreshed projection.

Concrete sequence: warm mirrors for A and B; B sends new mail to A through the server, making A dirty but not importing its new message. A reads that new message via the ordinary CLI path, which does not refresh A's projection. A replies; the reply is stored for B, then execution returns a timeout or write-possible error. The new original still has no Sender row in the projection, so B is not marked dirty. B's next mirrored inbox/pending can omit the stored reply until audit or sampler divergence, despite the write passing through this server. Scan cache invalidation clears CLI reuse but does not dirty the mirror recipient.

Repair: resolve a real original's sender from an authoritative validated source when absent from the projection, or invalidate all mirrors when a reply may actually have written and the recipient cannot be established. Retain the cheap no-write path for proven nonexistent/refused replies. Add a served-path control with a newly arrived original not yet imported, a reply that stores then returns uncertain, and a next recipient read requiring the reply without waiting for audit. Existing TestAnUncertainReplyMarksTheActorOnly covers a nonexistent id and does not cover a real newly arrived original.

Read: scanflight.go complete; ownindex.go partition, unread inspection/build and generation/list validation; mirror.go complete; shadow.go refresh/pruning/render/comparison and seat-name imports; main.go action and read/write invalidation call sites; storeimport parsing and delivery projection; deliverystore/storeview rendered seat predicates; mirror review tests and unread test controls. Seat and argument list are included in scan keys, and SQLite views predicate d.seat; no cross-seat disclosure was established in this bounded read.

Not read/tested: live flags or mirror state, live message contents, all listener admission paths, full durable store transaction implementation (next area), and actual concurrent execution. Out-of-server writes have an explicitly documented audit window; the finding concerns an actual server-mediated reply being missed, not that documented external-writer limitation.

Result sent to Council and Architect with this file reference. Next: Group B2 durable store/pending-state read. Product source remains unchanged.
