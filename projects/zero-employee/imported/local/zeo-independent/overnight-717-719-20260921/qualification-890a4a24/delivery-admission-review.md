Durable automatic ruling admission: source findings

Current canonical answer admission is implemented, but no automatic dispatcher
creates its packet/session. Do not replace that boundary with IssueArchitectMessage
alone: that method deduplicates a lifecycle command but admits no work session.

Source findings at890a4a24:
- organization/work.go:166 OpenSession validates a retained packet, then claims
  ownership before writing the session. Recovery must preserve the original
  OpenedAt and session identity, not generate different bytes on every scan.
- organization/ownership.go:333 claimOwnership returns an existing HELD claim for
  the same session. If a head exists but is RELEASED, it deliberately mints the
  next HELD epoch. A ruling dispatcher must not use that generic behavior to
  reopen a completed/released request merely because its pending scan is stale.
  Check/claim/session publication must serialize against release under the
  ownership lock, with binding lock acquired first, and refuse non-HELD history.
- organization/binding_guard.go:11 WithCurrentBinding holds the binding fence;
  WithOwnershipClaims holds exact retained ownership. Never nest methods that
  reacquire these locks from their callbacks.
- organization/work.go:276 writeWork and organization/organization.go:529
  writeExclusive provide immutable identity checking but do not themselves fsync
  the file/directories. Existing review execution/call intent code explicitly
  establishes durability. An automatic dispatch intent must not be acknowledged
  or used to authorize a provider call before durable readback and directory sync.
  This is an identified dependency, not a claim that power-loss is qualified.
- organization/analysis_work.go:85 readAnalysisWork uses no-follow/nonblocking IO,
  regular-file/owner/mode/link checks, bounded canonical decoding. Use this kind
  of retained reader for authority; LoadSession's ordinary projection reader is
  insufficient for a delivery intent's admission proof.

Implementation boundary for the next step:
One stable dispatch identity per exact organization/repository/request/question;
immutable intent pins the selected canonical Architect binding, packet, session,
original timestamp and bounded request references. The initiating managed seat's
admitted request is data for routing; no caller-supplied grant or operator identity
is accepted. Revalidate current request eligibility and binding around contention.
Complete intent/packet/claim/session recovery with exact bytes before dispatch;
refuse changed binding, released ownership, corrupt retained records or another
holder. Lifecycle command submission retains its existing UNKNOWN/no-repeat
semantics. A restart sweep needs a bounded admitted-lane inventory; the current
lane-specific rulings query is not such an inventory.

Required proof: interrupted admission at each durable boundary, exact concurrent
retry, different-target collision refusal, release-vs-retry contention, binding
replacement, changed/resolved question, and actual managed ask -> dispatch ->
Architect answer with one provider submission after a lost acknowledgment.
No implementation or completion claim for this delivery path is made here.
