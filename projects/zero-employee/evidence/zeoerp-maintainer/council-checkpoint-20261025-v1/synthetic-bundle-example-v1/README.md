# Synthetic bundle example

Both packages are manually authored design specimens. No ZeoERP application, live customer record, authenticated review, database, export service or recovery mechanism produced them. They make the accountant decision concrete without claiming implementation acceptance.

- `review/`: snapshot 17 exposes a different-byte suspected duplicate and an unknown-period document; proposed final publication must refuse.
- `frozen-format/`: snapshot 18 preserves all originals and records explicit synthetic resolutions. It illustrates immutable snapshot/package semantics rather than asserting statutory completeness.

Receipt D001 is retried without another original; D002 is a different-byte capture of the same invoice and is resolved as supporting I001; D003 is a distinct recurring charge with its own reference; D004 is a linked negative credit; D005 supplies a separate currency; D006 is an excluded statement; D007 is initially unresolved then verified outside the selected period.

Questions for Rod/accountant through the Architect: Is the stated issue-date selection useful for the first handoff? Are the fields, review provenance, original links and separate signed-gross totals sufficient? Should any unresolved/explicitly excluded item prevent a frozen handoff, beyond the proposed strict blocker policy? What recipient/delivery format is actually wanted? No feedback has been assumed.
