**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING — design assessment awaiting implementation and isolated evidence

# Money read reuse architecture assessment

Reviewed existing source `c00db4d94ffeb5e27b56ce2d9abc43590a2f98ad` and the worker's
proposed exact-byte decoded-state reuse. No new implementation was available at
the inspected checkpoint. No candidate or test was executed. The Principal
reports hosted run `34693501390` failed the unchanged opening/record 500 ms p95
targets under race instrumentation; this document does not independently certify
that log or infer a CPU profile from those route timings.

## Comparison and recommendation

`Store.transaction` takes the existing file lock, reads current private state
bytes, unmarshals the complete typed State, validates required schema fields,
then invokes its callback. Every bounded read repeats that decoding. Reusing
only a previously validated decode of identical freshly read bytes can preserve
this contract; it must not become a response, permission, or freshness cache.

Selective view decoding is not evidently simpler for the failing routes.
Opening and record share readiness, opening metrics and coverage, consuming
accounts, periods, import batches and rows, and questions. Record additionally
consumes observations, documents, captures, allocations, obligations and
corrections. Narrowly decoding a requested record would silently omit these
existing output dependencies. Skipping unused typed fields, including Applied,
would also change the existing refusal of malformed typed state unless an
equivalent whole-state validation remained. Source inspection alone does not
establish that either selective decoding or caching meets the target.

A simpler local opportunity exists: one query recomputes periodCoverage through
readiness, opening, and its direct coverage response. Sharing that computation
would avoid repeated work without retained process state. Its contribution has
not been measured. Recommendation: use isolated component timings or a CPU
profile to establish the dominant cost before selecting the final correction;
do not change the dataset, sampling, race mode, response bounds or latency target
to obtain a pass. An exact-byte cache is acceptable for implementation review
under the following concrete constraints, not preaccepted as qualified code.

## Required boundaries of decoded-state reuse

- Keep the existing directory, lock and privateRead checks before every lookup.
  Canonical state path and exact current byte equality are both required. Same
  revision, size, mtime or inode is insufficient. Changed, malformed, deleted or
  no-longer-private files must follow existing refusal/initial-state behavior,
  never return the previous snapshot as fallback.
- Retain a fixed small number of snapshots, preferably one process-wide slot.
  An 8 MiB serialized input limit bounds admission, not the exact decoded heap:
  maps, slices and strings add overhead, and concurrent active readers can retain
  old snapshots after eviction. Document this distinction; avoid an unbounded
  per-project map or a claim of an 8 MiB total memory ceiling.
- Cache synchronization should protect lookup/publication without holding its
  mutex during project I/O or callbacks. The existing file lock remains the
  authority for reads versus writers. Cached State must remain immutable after
  publication, including any nested map, slice, pointer and raw JSON bytes.
- Mutations must continue to use a fresh decode and the existing durable commit
  path. Do not expose a cached State to a callback capable of reporting a write,
  including legacy callers of transaction. The scope and device authorization
  in the actual service caller must run for each request.
- Detach returned projections recursively while preserving their concrete Go
  types and nil semantics. Concrete aliases in current output include
  Coverage.Closing pointing to ImportBatch.Closing, Document.Fields maps,
  Observation slices, and Correction raw JSON byte slices. A shallow struct copy
  or a generic JSON round trip does not preserve this contract. Caller mutation
  must not affect a later read or concurrently executing projection.

`writingBody` can migrate a legacy explanation into the writing store during a
record read and deliberately rereads original Money bytes while holding the
Money lock. `money.file` rereads and hashes the requested actual file. Reuse must
preserve those real calls; the phrase read-only snapshot does not mean these
existing ancillary actions disappear or their data may be cached.

## Qualification needed for the final source

Retain the original large-dataset acceptance test. Add direct behavior controls
for changed bytes with unchanged superficial metadata, deletion/malformed state,
permission change, different project paths, fresh mutation and operation replay,
concurrent read/write access, and nested returned-value mutation. Include cold
and warm read measurements so a hot-cache result is not presented as first-load
latency. A bounded input larger than the cache threshold must still take the
existing uncached route, not refuse otherwise valid state. An isolated race run
must establish the absence of shared snapshot mutations. These controls qualify
the actual optimization; authored tests alone do not close this finding.
