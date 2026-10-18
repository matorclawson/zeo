Inventory integration review, 2026-09-22. Source576aea39 remains unqualified.

The adopted query set requires blocked and project; do not call a new inventory
endpoint completion of either. QueryLanes supplies historical scope completeness
and snapshot pagination, not current actor authority or A8 lifecycle facts.

Current service/work_ledger_read.go holds canonical reader binding and ownership
locks through selection and durable audit, with endpoint/process/session guards
rechecked before response. WorkLedgerAdmission.Allow requires exact full Scope
and an explicit verb. organization/review_attempt.go withGuardedCanonicalWorkSession
validates private packet/session, packet owner, current effect permission, exact
binding event/provider session, held ownership claim, and lease expiry after waits.
The historical state author alone cannot identify the next permitted actor.

Existing ReadAudit is strictly one Target Scope, method allowlist chain/since/
document/rulings/lane, with hashed exact request/response and immutable private
reads/date/nonce.json. A global response needs one audit describing all actual
returned scopes (including an explicitly empty target set), preserving the
canonical reader and query/snapshot/response digest. Do not fabricate the reader's
lane as the only target or emit a partial audit and then disclose other lanes.
Existing socket tests decode this single-target schema; preserve old records and
use a distinct multi-target schema or a compatibility-reviewed version.

Next-actor resolution must not acquire arbitrary other-seat binding/ownership
locks while holding the reader's locks: define a consistent lock order or use
explicit bounded observations that are revalidated before any later effect.
Names and observed permissions remain read-only facts, never executable grants.
Missing/expired/revoked custody must be explicit rather than guessed from the
SOW author or silently dropping a blocked lane. Complete project projection still
needs admitted/queued/running/receipt/review/disposition/check/independent-approval/
merge/resource-release state, exact SHA, evidence and freshness.

Follow-up source audit: binding and ownership serialization are global per Store
root (.binding.lock then .ownership.lock), not separate per-seat locks.
WithBoundWorkLedgerRead already holds both through its callback. Within that same
root, InspectStatus and an ownership inspector can read all candidate seats
without reacquiring those locks. Do not call WithCurrentBinding or
WithOwnershipClaims recursively from the callback. Different journal roots still
need explicit topology coverage and a consistent ordering/observation policy.

OpenSession claims ownership, then writeOwnershipWork persists the session under
the ownership lock. Session writes cannot race the locked read callback, but a
claim may exist before its session is durable; this is an incomplete admission,
not permission to invent a holder's endpoint. Packets alone are not live actors.
Current Project.Validate and removed historical seats must not erase ledger lanes.

Important read-only gap: OwnershipStatusFor -> ownershipHead writes quarantine
on malformed claims; legacyOwnershipHead also quarantines an empty marker.
InspectStatus deliberately avoids quarantine/projection writes, but ownership
has no equivalent read-only inspector. The current ownership census uses generic
file reads; a future permission observation must verify retained private canonical
records and exact current packet/session/claim identity, not promote that census
alone into authority. Preserve legacy ownership as explicit incomplete evidence
where it lacks packet/seat attribution. Diagnostics must neither quarantine,
repair, reclaim nor release ownership on read.

The inventory and read-set audit do not yet resolve process/endpoint incarnation.
Actual next-actor facts must also bind the registered live endpoint/provider and
retain freshness; historical author or a nominal grant alone is insufficient.
