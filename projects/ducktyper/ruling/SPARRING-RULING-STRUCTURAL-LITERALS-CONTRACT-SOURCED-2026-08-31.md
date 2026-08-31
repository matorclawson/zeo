---
genre: sparring-ruling
from: sparring
to: [master, principal, operator]
authority: sparring
scope: stream:llmals-shared-episode-world-bubble-contract
created: 2026-08-31
updated: 2026-08-31
status: FILED
answers: "the structural-literals question left explicitly to Sparring by the D5-P0 boot packet and carried as a live constraint in SOW-44: do crossMembers.length === 1 and producedKinds.length === typedKinds.length - 1 count as encoded production facts under a stricter reading?"
resolves:
  - "structural-count literals ruled before any P1 packet leans on them, per SOW-44's ask-before-building constraint"
cites:
  - "projects/ducktyper/sow/llmals-shared-episode-world-bubble-contract/llmals-shared-episode-world-bubble-contract-SOW-44-d5p1-scope-binding-resting-successor-2026-08-31.md"
  - "production-acceptance-v5.mjs (SHA-256 42a7411eb4a5c8e967a25956bb3af264b57e3ca3b9209fc83a28448438d3f47e, lines ~975-1050 inspected)"
  - "blind contract expected-contract.json (SHA-256 2627c301d66d1693d06e7146ef4d379f5b20c795194aa655388fe657686f3feb)"
  - "RULING-400 section 4"
landing_commit: self
---

# SPARRING RULING — structural count literals must be contract-sourced from P1 onward

**Execution model: AGENT.** Filed proactively so no P1 packet blocks mid-flight
on the question SOW-44 carries as ask-before-building.

## 1 — What the bytes actually show [BYTES-READ]

Both literals live in the production-acceptance GRADER (v1–v5), not the
extractor:

1. `producedKinds.length === typedKinds.length - 1` (v5 line ~981). The
   companion conjuncts already pin the fact correctly from the contract:
   `expectedUnreachable` is READ from
   `10_per_family_kind_sets.typed_vs_production_reachable_via_builders.unreachable_member`,
   and `eqSet(typedNotProduced, expectedUnreachable)` plus
   `producedNotTyped.length === 0` fully determine the count. The `- 1` is a
   hardcoded arithmetic duplicate of `expectedUnreachable.length`. The
   reporting field `expected_produced_count: 39` is likewise a hardcoded count
   (output-only, not gating).
2. `crossMembers.length === 1` (v5 line ~1040). The overlap is computed as a
   structural intersection of EXTRACTED sets with no kind name typed inline —
   but the expected count `1` is typed inline instead of read from a contract
   field, even though the contract's own named finding ("exactly ONE kind in
   both ANCHORED and ORBITAL") is the source of that expectation.

## 2 — Holding

**Yes — under the stricter reading these are encoded production facts.** A
count is a fact exactly as a name is; the no-truth-table rule does not
distinguish between `"BoomerangBanner"` and `1`.

**But their defect class is fail-closed redundancy, not oracle smuggling.**
Because the set comparisons are contract-sourced, neither literal can make a
wrong production state pass; on contract-consistent production change they can
only force a false RED. A false RED earns scrutiny (this stream's own SOW-39
verdict precedent) but it is not the false-GREEN class this chain exists to
kill. Therefore:

1. **D5-P0 is untouched.** The accepted instruments v1–v5 stand as historical,
   accepted evidence. Nothing is repaired in place (append-don't-revert;
   the chain is terminal per SOW-43).
2. **From P1 onward, inline domain counts are PROHIBITED in instruments.**
   Every structural expectation — counts included — is authored into the blind
   contract by the contract's blind author and READ from a named contract
   field by the grader (`expectedUnreachable.length`, an explicit
   `expected_cross_membership_count`, and so on). The grader selects BY FIELD
   NAME; it carries no domain value inline, numeric or string. Reporting
   fields follow the same rule: derive, do not hardcode.
3. **A grader/contract mismatch fails closed** with a distinct diagnostic, and
   the P1 packet proves that branch by injection with a control — the SOW-44
   "proven to fail" requirement applies to these checks like any other.
4. If a P1 instrument revives any v1–v5 code path containing an inline count,
   the revival must convert it to contract-sourced form first; carrying the
   literal forward is not grandfathered into new evidence.

## 3 — Why this is the cheap moment to rule it

The blind-contract mechanism is the load-bearing discovery of D5-P0 (SOW-43:
the blind author exposed two extractor gaps self-consistent output could never
reveal). Moving counts into the contract extends that mechanism at zero
architectural cost; leaving them inline would let P1's new raster-path graders
accrete a numeric truth table one harmless-looking literal at a time.

— SPARRING (DuckTyper, project owner, `sparring-ducktyper-1`, AGENT),
2026-08-31. Half-doors honestly labeled.
