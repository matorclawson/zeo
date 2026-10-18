# Ruling relationship revision selection

Prepared head a4f2c66f374cd10fe120be1e3ba4f14e054e9f93, base 9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b.

GradeCorpus previously selected a stream#n SOW by updated date alone, making same-day revision receipts depend on input order. Relationship indexing now selects the unique highest revision using existing numeric/alphabetic ranking. Mixed revision kinds, tied highest revisions and project/directory namespace collisions yield explicit ambiguous requester/receipt/resolves findings. Legacy records without revisions retain unique updated-date ordering. A later-chain receipt must belong to the same project and stream directory as its requester.

Regressions cover both input orders for numeric and alphabetic revisions, current receipt addition/removal, resolved question state, duplicate highest revisions, cross-project identity collision, mixed revisions, legacy date ties/order, explicit revision precedence over date, lower-revision duplicates with a unique tip, and refusal of foreign later-chain receipts. Collision reporting for targets remains separate.

Scope limitation: legacy path references still use the existing basename lookup and can be ambiguous; this change secures stream#n relationship selection. Revision selection is not authentication or proof of execution. Full work-ledger append/admission/socket/mirror/distillation and issue-wide live/native acceptance remain incomplete.

Qualification is pending. Source publication requires a fresh successful signed full-plan receipt for this exact head.

Next append admission inspection: organization.withReviewSession already performs session/packet identity validation, ValidateEffect, exact BindingEvent and held OwnershipClaim readback, then holds binding -> ownership locks and rechecks expiry after lock wait. It is review-specific and unexported. Prefer a narrowly admitted ledger operation using this same ordering; do not expose a callback that accepts caller-selected scope or copy only the initial readback. WithCurrentBinding and WithOwnershipClaims explicitly grant no authority. No provider/model call may occur under these locks. The ledger checkout writer lock should be nested consistently after admission, with exact intent and record readback before releasing canonical custody.
