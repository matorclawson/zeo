# Indexed snapshots and bounded reconciliation

The journal and register formats remain unchanged. Cold start validates history.
Unchanged descriptor identities reuse immutable snapshots. When bytes change,
the old prefix hash must match before only the suffix is decoded; otherwise the
full file is validated. A growth in file size is not treated as proof of append.
Incomplete journal tails fail closed. Register readers now share the file lock,
and writers read through the descriptor on which they hold the exclusive lock.

Journal queries are indexed by consultation and source key. Public event results
copy mutable data. Register no-op writes avoid whole-history map copies when the
repository identity is already known; new aliases still use a private adoption
state. Every write still fsyncs before returning.

Reconcile selects consultations with repair work, obtains one lane-lock lease at
a time, and reads that consultation afresh under the lease. A foreground verdict
between leases therefore cannot be overwritten using stale cached events. Each
repair receives a five-second context; cancellation reaches cooperating remote
clients. Errors are collected and later consultations still run. Startup still
waits for the first reconciliation before admitting decisions.

This does not implement a durable pending-effects queue. Historical candidates
are still enumerated, and changed files still require prefix I/O and index work.
Do not call this O(delta) storage. The external review recommends PostgreSQL head
state plus a transactional outbox, with per-head generation fencing and separate
bounded drift audits. That migration needs its own permissions, crash recovery,
concurrent-worker and PostgreSQL 17 qualification.

Validation includes production-size and ten-times-production fixtures, nested
mutation isolation, history rewrite plus append, indexed/full replay equivalence,
parallel readers/writers, and the existing signing and condition tests. The
mutation runner uses short mode only for mutated copies; full scale tests run in
make verify's normal test stage and the unmutated mutation baseline. This avoids
repeating scale benchmarks hundreds of times without removing guard assertions.
