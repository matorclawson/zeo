---
design: admitted-process-projection-v2
project: zero-employee
genre: design
created: 2026-10-16
updated: 2026-10-16
status: OPEN
supersedes_design: admitted-process-projection-v1
---

# Canonical process identity and owned launch membership

Created: 2026-10-16 · Last-updated: 2026-10-16 · Status: DRAFT amendment; coverage/source review held.

sow: zeo-rt#667, amendment to666's v1 read-only design. Consumer owner msg-rasa-bench-ax-peer-contract-v2-v3-kernel-membership-20261016 carries Council zc-ax-succ-v5-e4ef-v1 V2/V3. It exposes a concrete limitation in v1's broader group/parentage language. This amendment overrides that membership language; other read-only, bounds, clock/incarnation/revision, own-AX exclusions, no-paid-use and adoption gates remain.

QUESTION:
Which already-adopted coordinator-owned launch/waiter records can establish each exempted process, and what exact missing coverage must remain UNKNOWN without expanding the read-only scope into a new writable registration/control system?

APPROACHES:
- name: Expose only actual coordinator-owned tracked process identities
  evidence: The existing admission client spawns and waits its original process, registers its group through the existing start occurrence, and reports the same original terminal. No complete qualified descendant launch/wait record API was observed in dbe1ef99.
  tradeoff: Honest partial coverage; required untracked peer descendants remain gaps and may conservatively block AX. Recommended until actual owner evidence closes coverage.
- name: Infer eligible processes from group/session/parent-chain snapshots
  evidence: PGID/session and current ancestry do not themselves prove a process was spawned and remains tracked by the admitted coordinator; identities can change, escape or be reused.
  tradeoff: Rejected as exemption authority even with matching UID and fresh process-table rows.

NOT DECIDING HERE:
No new writer/registration endpoint, broad descendant observer, global lease, profile mutation, peer signal, installed syscall adapter or native/paid AX run. No representation that a narrow root-only projection already solves all peer activity. Extra producer instrumentation requires explicit Council/Architect scope agreement before source.

## Canonical identity

Both producer and benchmark native snapshot use the same canonical kernel process start pair: integer seconds and microseconds, e.g. native kinfo_proc p_starttime. Type/range validation is exact; include UID/PID and native membership fields as in v1. Display lstart is evidence for humans only. Parsing it and padding zeros does not establish microsecond identity. Unknown or unavailable native birth, reused PID or incompatible platform representation refuses. Source implementation must name/reuse a qualified native identity provider and prove the exact field semantics; this draft does not invent a callable adapter or infer availability from a helper hash.

## Owned membership, not topology inference

An eligible row must reference the coordinator-owned authenticated launch occurrence and waiter/tracking record of the process actually spawned, with exact original claim/generation, native identity and current lifecycle. A current numeric group/session match, parent traversal, environment claim id, requester JSON/file, unowned descendant scan or candidate-produced record is insufficient. Native observation corroborates identity/liveness; it does not mint missing launch ownership.

The own AX original and candidate worker/evaluator/session remain ineligible under every projection. Escapes, reparenting without retained owned tracking, unknown writer state and reader failure still stop the loop. Producer and consumer preserve explicit per-row coverage and whole-observation completeness; no missing set is accepted as healthy empty. Read-only is literal: do not add a hidden registration POST, mutate the journal, tick scheduling or grant another authority while servicing a read.

Existing helper evidence covers original start/end/group and authenticated request owner. It does not currently establish a complete adopted launch/waiter set for every peer npm/browser/grandchild. Those uncovered processes yield MEMBERSHIP_NOT_ADOPTED/UNKNOWN and cannot be ignored. If a fully useful consumer requires additional trusted membership capture, name the exact existing owner/waiter extension and its write occurrence separately for approval. An additive metadata field on an existing start occurrence is still a write-path source delta that must be reviewed, not called a read effect. No implementation or general parallel-AX readiness is asserted until the required native coverage is demonstrated.

## Freshness and tests

Validate freshness independently at each read using recorded producer and local monotonic/wall observations and the agreed same-host clock basis. A fresh before-read does not keep a stale after-read valid. Include an actual at-least3s gap regression against the proposed2s maximum, future clock/cross-incarnation/revision rejection, native birth precision mismatch, reused PID and matching-group-but-unowned process refusal. Prove missing producer/waiter coverage and own-AX membership never produce exemptions. Mocks remain unit-only; actual native integration/adoption remains separately held.

Council/Runtime producer owner must agree the exact qualified source and process coverage before requester consumer implementation connects to any native port. No borrowed credentials, invented endpoint, paid approval or relaxed cleanup follows from this amendment.
