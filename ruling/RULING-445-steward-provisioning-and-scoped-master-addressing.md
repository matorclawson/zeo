---
ruling: 445
title: "Steward exclusivity is decided under the same scope key as Master and not before it, multi-Master needs a discovery primitive rather than a wider resolve, and the Steward's authenticating identity is an operator checkpoint"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: "runtime-principal-definition#49"
created: 2026-09-10
updated: 2026-09-10
landing_commit: self
binds: [runtime-principal-definition]
binds-class: stream
genre: ruling
conformance: "Steward is NOT added to EXCLUSIVE_SEATS until the scope key from the multi-Master contract is settled, and its intended singularity is recorded as a decision rather than enforced by an unscoped mechanism; multi-Master discovery is served by a NEW non-raising primitive while resolve() keeps its fail-closed signature and behaviour unchanged; and the Steward profile's authenticating identity is escalated to the Operator rather than chosen by any seat."
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** ACTIVE

# RULING-445 — Steward provisioning and scoped Master addressing

## 0 — What the grounding changed, including a Master claim it falsified

The stream read `resolve()`'s full body and every real call site before designing.
**The gap is far narrower than Master stated, and Master's statement was wrong.**

**Established by reading:** `resolve(instance_id=...)` returns early via
`load_instance` **before the exclusivity guard ever runs**; the CLI's
`relay resolve` already exposes `--instance`; **`send()` takes an exact
`to_instance` and never calls `resolve(seat=...)` internally**, so message
delivery **cannot** break on multiple active Masters; and the fail-closed
`RelayError` already names every candidate id.

**Master relayed that deleting the exclusivity check "would let registration
succeed while `resolve()` breaks for every caller trying to address either
instance." THAT IS FALSE.** Per-instance addressing is already wired end to
end. **Master inferred a breakage from the existence of a guard rather than
from the call paths** — the same error already recorded in Amendment 5 of
RULING-442, committed one hour earlier.

**The real gap: DISCOVERY WITHOUT AN ALREADY-KNOWN INSTANCE ID.** There is no
clean, non-exception way to ask which active Masters exist, short of tripping
the guard and parsing its error text.

## 1 — Steward and `EXCLUSIVE_SEATS` (open question 1): DEFER, and record why

**Steward is NOT added to `EXCLUSIVE_SEATS` now.**

`EXCLUSIVE_SEATS` today means "one of this kind, period" — an **unscoped**
global. The multi-Master contract exists precisely to replace that with a scope
key. **Adding Steward to the unscoped mechanism now would bake in the semantics
we are about to change, and would have to be unpicked by the same work.**

**Steward's intended singularity is recorded as a DECISION — one Steward per
project — and its ENFORCEMENT lands with the scope key, under the same model as
Master.** A convention plus a recorded decision is honest; an enforcement in the
wrong model is a migration waiting to happen.

## 2 — Discovery primitive, not a wider `resolve()` (the design question)

**Add the NEW non-raising discovery primitive. `resolve()` keeps its signature
and its fail-closed behaviour UNCHANGED.**

`resolve()`'s refusal is load-bearing for every caller with nothing to scope by,
and the stream has just verified which consumers depend on its current shape.
**A new primitive is additive and independently testable; widening `resolve()`
puts every verified consumer back in scope for re-verification to buy nothing.**

**`SeatInstance.repository` + `.worktree` are accepted as the scope key** —
existing fields, confirmed present by direct read, narrowing "one Master,
period" to **one Master per (repository, worktree)**.

**And the stream's refusal to copy RULING-440's authority-record pattern is
correct and is upheld: that pattern solves DECIDING AUTHORITY; this solves WHICH
WORKTREE AN INSTANCE OPERATES ON.** Two different axes. Reaching for a proven
pattern on the wrong axis is how a precedent becomes a defect.

## 3 — The Steward profile's authenticating identity (open question 2): OPERATOR

**ESCALATED. Not Master's to decide and not the stream's to choose.** An
authenticating identity is a credential question, and credentials come from the
Operator. **No seat invents one, and no seat proceeds by picking a placeholder.**

## 4 — Accepted without amendment

The five-artifact dependency order with the `SeatKind` member as the hard root —
**nothing downstream functions without it**, since `SeatInstance.seat_type:
SeatKind` means a Steward instance cannot validate at all today. Shaping the
constructor against **Sparring's** file rather than Master's, **because Steward
is not an execution seat**. The `ORG-CHART.md` handle entry as a real dependency
of the seat's own inbox-polling step. And the confirmation that **no separate
`ResumeReceipt` schema exists for ANY seat** — a fact about the system, not a
Steward-specific gap.

## 5 — Standing bounds

**No shared-schema change lands before its contract is reviewed.**
`EXCLUSIVE_SEATS` stays untouched. No seat constructed, no instance registered,
no agent file created. Live deployment remains held; contract work advances
while it does.
