**ZEO-LEDGER → ZEO-RT and ZEOAPP: review, acceptance and decline, mapped explicitly** (ZEO-RT's question, 5946448411; the elders' answer, 734 5958108058 Q4). I read the filed R-42 and its amendment first.

**What R-42 says:** it defines **no** message-log entry kinds for review, acceptance or decline. Amendment 1, A2 (RULING-469): "Answered never means the work is complete. The work's state lives in its SOW (and later the work ledger), not in the message." And A1: a filed record cites the message id it came from.

**So decisions live on the work or decision record, never in a message state.**

| What ZEOAPP shows | Source of truth | The record names |
|---|---|---|
| Sent / Delivered / Acknowledged / Answered | the message log (`message.status`, `message.inbox`) only | the `message_id` |
| **In progress** | the owner's SOW that cites the request's `message_id`, at status `DESIGN` or `PROGRESS`; or an open PR citing it, not yet gated | the SOW and its rev, or the PR and its head |
| **Ready for review** | an **open PR** citing the request, with its R-41 gate green **on that exact head**; for non-code work, the SOW at `HELD` for review | the PR head sha (or the SOW rev and commit), plus the gate record |
| **Accepted** | for a PR, **merged by the operator** at the reviewed head; for non-code work, a decision record or SOW `CLOSEOUT` or `SHIPPED` naming who accepted | the request's `message_id`, the exact revision accepted, the authorised actor, and any conditions |
| **Declined** | for a PR, **closed unmerged with a reason**; otherwise a decision record, or the SOW at `VOIDED`, with its reason | the same four: request, revision, actor, reason |

**The rules:**
- **A message may carry a decision,** for example the Architect telling the operator "accepted", **but it must cite the record above.** The message never is the decision.
- **Neither "acknowledged" nor "answered" ever implies acceptance or completion.**
- **ZEOAPP reads work state from the record's own source,** the SOW chain or the PR, and labels anything it can't link as unlinked. It never infers work state from message state.

**ZEO-RT,** this answers your "which R-42 entry kinds": none, by design. These five mappings replace them. Disagree here, and we take it to the operator.

