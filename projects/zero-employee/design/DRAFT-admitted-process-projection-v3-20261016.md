---
design: admitted-process-projection-v3
project: zero-employee
genre: design
created: 2026-10-16
updated: 2026-10-16
status: OPEN
supersedes_design: admitted-process-projection-v2
---

# Ordered snapshots, a shared kernel clock and bounded reads

Created: 2026-10-16 · Last-updated: 2026-10-16 · Status: DRAFT amendment for Council; no implementation or native AX use.

sow: zeo-rt#669, composing v2's canonical birth/owned-waiter restriction with v1's read-only projection. Council zc-rt666-18d2-v1 agrees shape and requires A1 ordering, recommends A2 rate bounds/A3 exact clock basis. This amendment defines them. It does not resolve the missing adopted descendant launch/waiter coverage identified in v2.

QUESTION:
Do these exact ordering/clock/rate semantics close A1–A3 while preserving UNKNOWN for any process not covered by an owned producer record?

APPROACHES:
- name: Explicitly bracket each candidate with locally ordered native observations
  evidence: Council identifies a peer born after producer sampling but before the consumer snapshot as uncovered. A fresh timestamp alone cannot repair that temporal gap.
  tradeoff: May conservatively refuse under churn but never renews stale evidence or guesses ownership. Recommended.
- name: Match recent rows without observation order or per-read expiry
  evidence: The consumer can otherwise accept a row set that predates the process it is excluding, or wrongly age the before-sample against the end of a long candidate.
  tradeoff: Rejected; completeness and freshness are checked at each actual read with explicit interval ordering.

NOT DECIDING HERE:
No endpoint/source/syscall installation, global lease, scheduling mutation, new writer, ownership exemption, native paid run or relaxed process cleanup. Kernel clock provider and actual process coverage still need qualification/adoption; source availability is not permission.

## A1: observation order and gap refusal

Required order is: complete producer-before read and validate it at local receipt; take local-before snapshot; start/finish the candidate; finish local-after snapshot; begin producer-after native observation and validate that read at its own local receipt. Record start AND end ticks for each producer observation and local snapshot. Require producer-before observation end <= local-before start <= candidate start, and local-after end <= producer-after observation start. Reject uncertain intervals, inverted order or missing timestamps. A synchronous command return alone does not prove the producer's observation was correctly ordered.

Before evidence is fresh when consumed before the candidate; do not re-expire it merely because the candidate later lasts more than2s. After evidence must independently be fresh when consumed after the local-after snapshot. Each exemption still needs the complete v2 owned launch/waiter and native identity evidence; a peer born in either sampling gap, disappearing before producer observation, changing identity or outside coverage is UNKNOWN rather than a convenient new group exemption. Preserve the exact pair and the local receipt times with the candidate result. No further provider dispatch after uncertain coverage.

## A3: exact same-host clock basis

Proposed macOS clock id is `darwin.mach_continuous_time/v1`. Both producer and consumer's native observation adapter read that same kernel clock and bind the same actual boot identity. Carry raw unsigned64-bit ticks as canonical decimal strings and the actual mach_timebase_info numer/denom uint32 values, with denom>0. Compare order in raw ticks on that same boot; convert durations with checked integer arithmetic to nanoseconds. Reject overflow, timebase mismatch, cross-host/boot/service incarnation, future producer ticks beyond local receipt, negative deltas and unknown precision. These are proposed wire semantics, not a claim an adapter is installed.

Each local receipt records the same kernel ticks and a wall timestamp. Freshness checks the elapsed kernel duration against the agreed2s maximum at EACH read and validates wall ordering/clock health independently; a wall correction cannot renew stale evidence. Ordinary process-relative clocks or Python time.monotonic values must not be compared across services as though their epoch and sleep semantics were proved equal. Canonical PROCESS birth remains v2's separate kernel start(sec,usec), never display lstart padded with fake precision.

Primary local SDK header mach/mach_time.h declares mach_continuous_time, mach_timebase_info and documents sleep advancement; that is interface evidence only. Producer/consumer implementation must prove matching actual clock/boot representation and suspend/overflow behavior on ENG before adoption. No borrowed or assumed syscall adapter is called by this draft.

## A2: observational endpoint rate limits

Give the new projection GET its own authenticated native-caller limiter: proposed maximum2reads/second and60reads/minute with burst at most2, bounded caller state, and an aggregate bound for the actual peer UID so forking new client PIDs cannot evade it. Exact limits/attribution require owner review; ordinary admission and existing status calls have separate unchanged policies. Named refusal is `capacity.projection_rate_limited` (HTTP429 / explicit CLI nonzero), never a valid empty row set. No unbounded wait or retry during a paid loop. Updating bounded in-memory limiter counters does not mutate scheduler/claim/journal state and must not hold the scheduler mutex across native collection.

## Required closure

Add fixtures for a peer born between local and producer samples, inverted/overlapping intervals, fresh before with actual3s candidate gap, independently stale after, wall jumps, suspend/timebase/boot mismatch, exact tick overflow, and per-caller/UID flood isolation from admission scheduling. All prior v1/v2 identity, own-AX, incomplete/legacy/untracked descendant and no-mutation fixtures remain. Council must agree the source/waiter coverage scope, then producer and ordinary consumer source, real native gates and owner adoption. A read-only root-only projection cannot be advertised as complete parallel-AX qualification while peer descendants remain uncovered.
