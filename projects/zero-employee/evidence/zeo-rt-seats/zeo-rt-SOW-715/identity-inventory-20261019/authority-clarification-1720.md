sow: zeo-rt-SOW-715

# Identity registry versus credential state — adopted 2026-10-19 17:20 UTC

Authority: Architect ans_8e8b5947d5558e11, received at 2026-10-19T17:20:07.853858Z.

Exact ruling:

> sow: zeo-rt-SOW-715. RESOLVED, no overlap: Runtime's REGISTRY is the single writer of seat IDENTITY (stable ids, canonical names, roles, aliases, session bindings), per the operator's 17:00Z order. ZEOconnect, under O4, is the single writer of CREDENTIAL state only (issuance, custody, revocation), and its signed hash-chained log names registry seat ids and never defines a seat. Messenger verifies a request's credential against ZEOconnect's log and the identity it maps to against the registry. Not a prerequisite for Track 1's first deployment.

The former ownership overlap is resolved. The historical proposed split is superseded: Runtime owns the actual identity registry and session bindings, beyond mere binding intent; ZEOconnect owns credential state, not seat definitions. Earlier O4 wording assigning all identity state to ZEOconnect or forbidding Runtime identity writes is read through this clarification. No historical attribution is rewritten.

Receiving owners still freeze exact registry/binding and credential-log interfaces, lifecycle/transaction ordering, restore/freshness and the identity-resolution path satisfying Messenger availability with Runtime down. Those are implementation contracts, not a reopened ownership question. No new replica/cache/TTL, key, account, service installation or deployment is adopted here. The seatdelivery contribution retains its no-store/no-authority-writer partition.

Track 1's first deployment is not made dependent on completion of this identity work. Existing deployment-owner, resource and operator boundaries are unchanged; this record does not authorize a deployment. Source implementation remains subject to Root's exact base, isolated paths and receiving-contract adoption. Current inventory remains partial observer/mailbox labels, not an implemented canonical registry or authenticated migration.
