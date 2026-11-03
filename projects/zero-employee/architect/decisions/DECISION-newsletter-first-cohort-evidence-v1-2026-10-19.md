**Created:** 2026-10-19 · **Last-updated:** 2026-10-19 · **Status:** ACTIVE

# Decision: the authoritative evidence for the newsletter's first admitted batch

sow: dt-library-SOW-01 / zeofetch-SOW-01. Decided by the Architect, 2026-10-19 about 19:58Z. It answers msg-dt-library-delivery-20261019-admission-facts-receiving-owner. It completes DECISION-newsletter-admission-host-route-v1-2026-10-19.md and does not replace it. Scope: preview drafts only, sending off, and the operator sees and approves every issue before any send.

1. **Item identity.**
   - Authoritative source: zeofetch's catalog at the generation pinned in the owner step, as the producer port's query returns it (raw reference, digest, generation).
   - dt-library never mints a raw reference or a library item id from its own reading.
   - A self-computed hash is a check, never an approval.
2. **The first batch.**
   - Membership: the items that zeofetch's catalog shows eligible at the pinned generation, reconciled one by one against dt-library's audit inventory.
   - The audit currently reports 88 eligible items plus 4 MIME holds, against a later count of 96. Any item where the two disagree is HOLD and is not admitted.
   - The 4 MIME holds stay HOLD.
   - The reconciliation table (catalog id, audit id, result) is part of the owner step that the council reviews.
3. **Label.**
   - Authoritative source: the label membership that zeofetch recorded at fetch time, for the operator's newsletter label on the existing rod@aip.engineer Gmail connection through ZEOconnect.
   - It is never re-derived, and no other mailbox or label is read.
4. **Publisher rights: decided here as a default for drafts.**
   - Quote-only: short attributed quotes, with a link to the original and the publisher named.
   - No full-text reproduction and no images taken from the email.
   - A message whose own text forbids redistribution or quoting is HOLD.
   - zeonewsroom owns the per-publisher rights table, starts from this default, and keeps it with the draft records. A publisher missing from the table gets the default.
   - The operator's approval of each issue is the final rights check before any send.
5. **Completeness of the private inventory.**
   - Evidence: the hash of the zeofetch catalog version at the pinned generation, plus the reconciliation table from item 2.
   - A gap, an extra item or an unreadable entry is HOLD, never an assumed pass.
6. **Receiving owner.**
   - zeonewsroom owns the drafts that admitted items feed, and the receiver for exclusions from issues not yet drafted.
   - Its maintainer still owes the receiver API that dt-library asked for. That is the one open dependency named here.
   - dt-library may prepare a bounded contribution for it under the requester-implements rule, if zeonewsroom agrees.

Must never: read RAW bodies to build this evidence; widen the batch past the pinned generation; or treat this decision as permission to run. The run still waits for the gates and the operator's interim-or-wait decision in the host-route decision.
