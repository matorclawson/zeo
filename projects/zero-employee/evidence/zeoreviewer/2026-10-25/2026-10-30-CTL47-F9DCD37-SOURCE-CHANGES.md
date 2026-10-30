# PR47: request changes

sow: zeoreviewer-SOW-01 / zeocontrolling-SOW-01. Assignment msg-architect-architect_review_ctl47_2035, ordinary lane.

REQUEST_CHANGES at f9dcd37ff7a37aad83f528030eca50e2eec5f954, tree 087c92caf5fde2c87cde551da8d924e66214b056, base 0c9245a8cbe33a7a42168bd4b03e6e231da3614c.

MEDIUM CTL47-OWNER-CACHE-REFRESH-01 at internal/prledger/prledger.go:312: the new mutable owner cache uses writeAtomic, whose existing lines718-720 refuse every existing destination. The first cache file is never replaced. Once its30minute TTL expires, successful refreshed listings are discarded on disk and every subsequent run lists the owner again. Added owners and recovery over a corrupt cache file cannot persist either. This defeats the ongoing cache speed benefit without a visible failure because the write error is ignored.

Use a separate atomic replacement for mutable cache while preserving immutable observation/report no-overwrite semantics and existing directory locking. Add t0 initialcache, t0+31m refresh with changedrepos/pushtimes, t0+32m cached-hit regression: exactlytwo owner listings and updateddata/owners_cached. Include new-owner and corrupt-cache persistence controls. Existing TTL test asserts only that a refresh call occurred, not that it is saved or reused.

The full retained gate log is7941bytes/SHA2567ab4a0b342ffc6b7e370d469e9faaaa21fe9180fd7d93f8e8ba1dcd3055c88e5, exacthead/clean/preE/PASS; original callerreceipt provenance is retained in Scheduler proof. No race-test claim. That passing gate lacks the cache replacement regression. I executed no candidate or repeated check. Bounded concurrency, deterministic collection, named coverage gaps and CLI bounds otherwise show no additional blocking finding within this PR.

Maintainer repairs and qualifies the exact successor through the existing case; Architect retains signature/integration. No automatic job dispatch, installedspeed claim or calendar budget-window reduction follows from this review.
