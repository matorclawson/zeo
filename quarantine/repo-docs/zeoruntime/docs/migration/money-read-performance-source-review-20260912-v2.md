**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** DONE — source review; isolated behavior and latency pending

# Exact-byte Money snapshot implementation review

Reviewed the complete production and test changes at
`60d34f26626ee7a1f946cdc20cd44467cccc4e5f`, following
[the design assessment](money-read-performance-design-review-20260912-v1.md).
Also descended through all current Money read projection branches, their
coverage/readiness/opening, prepared-work, cash-flow, relation, package-change and
effort helpers, file reads, and the writing.Body result schema. No candidate or
test was executed in this review.

**Verdict:** no concrete source-level freshness, scope, aliasing or retained
memory-cardinality defect found in this implementation. This permits isolated
qualification; it does not establish the performance target or an installed
runtime admission.

## Freshness and mutation separation

`Execute` routes only money.get and money.file to the read callback of withState.
The existing canonical scoped directory, file-lock acquisition and bounded
privateRead occur before snapshot lookup. A hit requires the same scoped path
and byte-for-byte equality with newly read bytes. A miss uses the same full
typed State decoder and Version/Entities/Applied validation as the existing
transaction. Malformed unused replay fields therefore still refuse.

An unavailable/private-permission failure returns before cache access. A missing
state file follows the existing newState path, so it cannot return the previous
cached scope. An old retained allocation can remain in the bounded slot after a
failed read, but is not used as fallback. A later successful read still has to
match current private bytes. This distinction preserves behavior without
claiming immediate in-memory erasure.

All mutation callbacks continue through transaction into withState with no read
callback, so they receive a fresh decode and keep the original revision,
operation-replay and atomic commit behavior. Service-level per-request device
capability and scope admission is unchanged. Per-query entity selection and
input validation still occur in the actual projection on every cache hit.
Writing-store reads and legacy migration, and file-byte reads and hash checks,
also remain actual per-request calls.

## Immutable data and result aliases

The read helpers inspected allocate derived maps and slices or modify local
value copies; they do not write back into retained State. The cached decode is
not passed to the general mutation callback. Publication/lookup is mutex
protected; JSON decoding, file I/O and projection callbacks occur outside that
mutex while the caller retains its original scoped file lock.

detachProjection recursively copies interfaces, pointers, string-keyed maps,
slices, arrays and exported struct fields while preserving concrete types.
RawMessage and other byte slices are copied; pointer values such as coverage's
closing Amount receive separate storage. Nil maps/slices/pointers and allocated
empty collections remain distinct. Integer amounts never pass through generic
floating-point JSON numbers. Current Money projection types and nested writing
document/source types fit this supported type set. No current projection returns
an unexported-field struct or a cyclic object graph that the copier cannot handle.
The copier explicitly refuses unsupported kinds rather than silently retaining
their aliases; future result-type additions must preserve this contract.

There is one process-wide retained slot with an 8 MiB serialized input admission
limit. Larger valid state uses the same decoder and clears the slot. The source
correctly states that this is not an 8 MiB total heap guarantee: decoded object
overhead and snapshots held by concurrent active readers remain additional
memory. Scope changes replace a slot, not grow an unbounded project registry.

## Test evidence and its limits

The new tests contain independent nested-mutation assertions for record slices,
document maps, closing-amount pointers and correction raw bytes, including 12
concurrent response mutators. They check exact amounts above 2^53 and nil versus
empty collection encoding. Other controls exercise identical-byte reuse,
different-scope identity, oversized valid input eviction, changed content with
the same length/revision/mtime, permission refusal, malformed unused Applied
state, deletion, post-mutation visibility, scope refusal and query bounds.

Ten actual read views compare the new path against the existing fresh-decode
projection. This is a useful differential regression control for an unchanged
projection, not independent proof that the original business output was correct.
The original business and large-dataset acceptance tests remain necessary.

The concurrent test exercises the snapshot component with a controlled callback;
it does not directly exercise interleaved Store reads and writes through the
real scoped file lock. A bounded integration control would strengthen that
boundary. The change contains no isolated profile or separate first-load timing
result. Its unchanged large-dataset acceptance test remains the p95 verdict;
passing warm reads alone must not be described as a new first-load guarantee.
No 500 ms target, dataset or sampling requirement was weakened in this source.
