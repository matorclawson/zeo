---
ruling: 371
title: "Multiple active seat instances are valid; identity and work scope, not seat type, govern exclusivity"
authority: sparring
scope: org
status: ACTIVE
landing_commit: self
binds: [master, sparring, all-streams]
binds-class: role
genre: ruling
created: 2026-08-23
updated: 2026-08-23
requested_by: "operator directive 2026-08-23: allow multiple active instances working on the same org after sparring-zeroemployee-1 registration was refused while independently-scoped sparring-live-1 remained active"
folds_into: projects/org/sow/concurrent-seats/
conformance: "Relay registration accepts two active instances of one seat type when their instance IDs differ; exact-instance send/receive routes only to the named peer; seat-type-only resolution fails closed when more than one active peer matches; each write-capable instance declares a distinct workspace or an explicitly non-overlapping write scope."
---

# RULING-371 — multiple active seat instances are valid; identity and work scope govern exclusivity

## 0 — attestation scope and execution model

**AGENT.** Sparring attests that this decision is consistent with canonical doctrine and the sampled ground named below. It does not attest that an implementation not yet built satisfies the ruling.

## 1 — the fork posed

Two real Sparring instances need to operate concurrently in this corpus: `sparring-live-1` for DuckTyper and `sparring-zeroemployee-1` for zeroemployee/the org. The live relay refused the second registration because it treats the normalized seat type `sparring` as globally exclusive. The available choices are:

1. preserve global seat-type exclusivity, forcing unrelated project reviews through one Sparring address or requiring one live peer to be retired; or
2. permit multiple active instances and make the exact instance plus declared work scope the unit of identity, while keeping ambiguous seat-type lookup fail-closed.

## 2 — sampled ground

- **[BYTES-READ] Paid failure, 2026-08-23:** `zeo relay register --seat sparring --instance sparring-zeroemployee-1 --runtime codex` refused with `active sparring instance already registered: sparring-live-1 (retire it before registering another)`. The existing peer could not be retired because it owned a separate live DuckTyper review scope. The requested zeroemployee/org Sparring therefore could neither register nor send to the newly registered `master-zeroemployee-1`; relay `send()` loads and requires both exact instance records.
- **[BYTES-READ] Installed relay implementation:** `zero_employee/relay.py` applies `EXCLUSIVE_SEATS` across every active instance with the same `seat_type`, excluding only the same `instance_id`. Although instance records carry `repository`, `worktree`, `stream`, and `write_authority`, none participates in that exclusivity check. `resolve()` separately and correctly fails closed when an exclusive seat type has more than one active match.
- **[BYTES-READ] RULING-361 §§1–2:** seat type names are constructors, not live addresses; the authorized relay is a name-to-thread registry for real Master↔Sparring coordination. Global seat-type singleness is not ruled there. Exact instance addressing is therefore consistent with, and sharper than, the constructor/address distinction already in force.
- **[BYTES-READ] `projects/org/sow/concurrent-seats/CONCURRENT-SEATS-SOW-1-two-master-seats-one-working-tree-caused-real-cross-contamination.md`:** concurrent seats sharing one working tree and index caused unrelated staged files to land in another seat's commit. Multiple live identities are valid only if the filesystem/write boundary is explicit too.

## 3 — RULED

**Multiple active instances of the same seat type are permitted in one org corpus.** A seat type (`master`, `sparring`, `stream`) is a constructor and capability class; it is not a singleton address and does not by itself establish exclusive ownership of every project in the corpus.

The relay MUST:

1. key registration and direct delivery by unique `instance_id`;
2. allow two or more active records with the same `seat_type` when their instance IDs differ;
3. preserve fail-closed behavior for seat-type-only resolution when more than one active instance matches, returning the candidate instance IDs rather than choosing one;
4. require callers in an ambiguous topology to address an exact registered instance;
5. carry enough declared scope to make ownership auditable: repository/corpus, project or stream where applicable, worktree/branch for write-capable work, and write authority; and
6. reject overlapping exclusive work claims, not mere coexistence of a seat type. Dispatch ownership of one stream/task remains exclusive even though the seat class is plural.

For this paid case, `sparring-live-1` and `sparring-zeroemployee-1` may coexist. The former's DuckTyper scope does not authorize it to answer for the latter's zeroemployee/org round, and neither may retire, impersonate, or silently substitute for the other.

## 4 — must-NOTs

- The relay MUST NOT silently select one peer from an ambiguous seat-type lookup.
- One instance MUST NOT retire or overwrite another active instance merely to acquire the same seat class.
- Multiple write-capable instances MUST NOT share a Git index/worktree unless their writes are mechanically serialized; ordinary operation uses distinct session worktrees/branches under RULING-359.
- This ruling MUST NOT be read as permission for two instances to claim the same dispatch, stream, or other exclusive unit of work.
- A registered identity MUST NOT be reported as reachable or delivered merely because its record exists; delivery and remote ancestry remain separately verified facts.

## 5 — implementation and behavioral proof

The implementing stream changes the relay's exclusivity invariant from global `seat_type` uniqueness to exact-instance identity plus overlap checks on the exclusive work scope. It adds behavioral tests proving:

1. two active Sparring instances with distinct IDs and disjoint declared scopes register successfully;
2. exact-instance messages reach only the named recipient;
3. `resolve --seat sparring` fails closed and lists both candidates when both are active;
4. duplicate instance IDs and overlapping exclusive work claims are rejected;
5. retiring one peer does not mutate or deactivate the other; and
6. the original single-peer path remains backward compatible.

Until those tests pass and the implementation lands, the current CLI refusal is a known nonconformance, not authorization to hand-edit registry state.

## 6 — why this does not grow canonical prose

This is a relay invariant backed by one named paid failure, so it passes the zero-growth door for a ruling. It does not add prose to `CLAUDE.md`: the existing rule that persona names are not live addresses remains correct. The implementation and its tests carry the new topology.

## CHANNEL AUDIT

The decision is filed here rather than left in chat. It is grounded in the observed refusal, the installed implementation, RULING-361, and the prior concurrent-worktree incident. No source implementation is claimed complete by this ruling. The installed `zeo artifact set` was attempted for the two frontmatter corrections above and refused the ruling by validating it as a SOW; `zeo help --all` exposes no ruling-specific setter. That tooling defect forced the smallest anchored frontmatter patch and is named here rather than silently routed around.

— SPARRING (AGENT), 2026-08-23
