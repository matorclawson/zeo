sow: zeo-rt-SOW-745 rev4 / zeo-rt-sched-SOW-04

DECISION REQUEST: reserve-before-publication contract versus one-store acceptance
State: PROPOSED AMENDMENT, NOT APPROVED. Root/Council consistency acceptance OPEN.

Issued sentence: "At acceptance, record existing Request.CommandHash and
 authenticated kernel owner UID immutably in the EXISTING original registry,
 atomically with acceptance under the existing consistency boundary."
The current source DOES NOT implement a cross-store atomic transaction. A mutex
serializes live readers/writers, but SQLite commit and fsync+rename+directory-fsync
of claims.json are independent durable effects. Failure/termination can split
these stores. No-token-on-error and a passing regression do not satisfy that
issued atomicity requirement by themselves. Root's objection is accepted.

Requested bounded amendment (Architect decision + independent Council review):
"Before publishing a new claim snapshot or returning an acceptance token,
permanently reserve the original ID with authenticated kernel peer UID and the
validated request's command digest in existing original_ids. This records an
immutable authenticated request/reservation association, not proof of successful
acceptance. Return successful submission only after existing claim snapshot
publication completes. A committed reservation may outlive failed/uncertain
snapshot publication or a lost response; never delete/reuse it or recreate the
operation. Expose only retained associated evidence through the read-only lookup.
Reservation without available claim/outcome is COMPACTED_OR_UNKNOWN, never
successful acceptance, NEVER_STARTED or native completion/quiescence. A retained
valid claim can be observed independently of whether its response was received;
its state is not proof of native execution. Legacy NULL attribution remains
unproved. Uncertain index/snapshot/custody refuses or remains UNKNOWN. Existing
holds, authentication, no-replay, resource accounting and owner disposition stay."

Why propose this explicit amendment:
- Fits the existing permanent-ID SQLite registry and claims.json lifecycle without
  a second journal/store, fabricated linkage or changes to auth/token semantics.
- Preserves a safe refusal to reuse an uncertain ID, at a deliberate liveness cost:
  a reservation can strand an ID without a successfully acknowledged claim.
- Does NOT resolve stranded reservations, ProfRod v13, missing legacy attribution,
  physical custody or unobserved native demand. No timeout/absence permits release.
- The existing COMPACTED_OR_UNKNOWN response intentionally cannot distinguish an
  unpublished reservation from expired/compacted attributed history. Its command
  binding is reservation attribution, not an acceptance certificate. This semantic
  change MUST be accepted explicitly, not smuggled through the field name/docs.

Failure/recovery matrix (source requirements, not executed observations):
1. Before registry commit: registry may have no reservation; no native outcome or
   NEVER_STARTED inference. If commit completion is uncertain, retain uncertainty.
2. After committed reservation, before snapshot publication: old valid snapshot
   may contain no claim. On reopening, immutable reservation remains and lookup
   returns unavailable attributed history; resubmission refuses; no allocation.
3. Snapshot write/rename/directory-fsync fails: publication may be old, new or
   uncertain depending on point. Do not assume a failure means nothing reached
   disk. Fault live server and return no usable successful acceptance response;
   recovery must inspect existing valid state through adopted owner boundaries.
4. Snapshot publication succeeds, response is lost: retained claim may be ACTIVE
   or later terminal; lookup observes it without replay. Outcome is not inferred
   from which response the client observed.
5. Archive expires: association persists; unavailable outcome is not index absence.
6. Legacy NULL row: no caller/currentUID backfill and no retained detail disclosure.

If strict atomic acceptance is required, reject this amendment. Coherent alternate
architecture: make the EXISTING SQLite database the transactionally authoritative
claim+UID/hash acceptance store and treat claims.json as a derived compatibility
snapshot. That requires migration/recovery and ALL claim-state writer/reader,
projection/reconcile/archive/retention consumers to agree which store is authority.
It is not accomplished by reversing the write order, deleting reservations on
failure, adding a second journal, or an "accepted" bit committed separately from
claims.json. Root must design current integrated-base ownership and issuer must
cover the actual expanded hunk/consumer set before implementing that migration.
No such migration, second store or authority transfer is implemented here.

Current concrete source response:
LOOKUP745-3 corrected at4f075628; a64d4ee2 adds an authored process-crash/reopen
control at the actual handler's committed-registry/failed-publication boundary.
A child private fixture uses the real submit handler and SQLite COMMIT, forces
snapshot publication failure, verifies no returned claim and faults, then os.Exit77
without deferred DB cleanup. Parent restores the prior valid snapshot, reopens
SQLite and asserts unavailable outcome and no replay/reallocation. This tests one
specific failed-publication/process-exit point; it is NOT power loss, all fsync
failure points, real kernel-peer acquisition, installed service recovery or native
execution. All candidate tests remain NOT_RUN pending actual admitted worker.
The earlier same-process model remains distinct, not relabeled as process death.

Decision requested once in existing745 receiving: Root recommend explicit bounded
reservation amendment above or strict one-store architecture; Architect rule and
Council independently review the chosen semantics. Issuer then records exact
contract/scope. No sensitive verdict/docket or approval is inferred from transport.
Current745 source stays unqualified; no publisher/install/client activation and
no v13 backfill/replay/cancel/new original/release. Frozen738 remains separate.
