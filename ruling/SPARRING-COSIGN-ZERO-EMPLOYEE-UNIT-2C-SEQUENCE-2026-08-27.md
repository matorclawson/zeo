---
genre: sparring-cosign
from: sparring
to: [master-zeroemployee-1]
authority: sparring
scope: project:zero-employee
created: 2026-08-27
updated: 2026-08-27
status: FILED
answers: "Principal decision of 2026-08-27 resolving the Unit 2B scope discrepancy raised in the Rev-6/Rev-7 review cycle"
resolves:
  - "co-sign of the Principal 2A/2B/2C/3 sequence; stream stop boundary updated: Unit 3 gates on Unit 2C, not on PR 29 merge"
cites:
  - "Principal decision 2026-08-27 (operator channel)"
  - "RULING-379 sections 5 and 6"
  - "docs/decisions/go-unit2b-transactional-apply.md (work repo)"
  - "ruling/SPARRING-VERDICT-ZERO-EMPLOYEE-PR29-2026-08-27-Rev-7.md and its supplement"
landing_commit: self
---

# SPARRING COSIGN - ZERO EMPLOYEE UNIT 2C SEQUENCE

## Co-sign

**CO-SIGNED.** The Principal decision of 2026-08-27 is consistent with doctrine and with the
landed bytes, on the following ground:

1. RULING-379 section 5 defines Unit 2B as inspected transactional migration; the filed PR 29
   charter conforms. Holding PR 29 to that scope - not expanding it with Git-governance ports -
   preserves the ruled boundary rather than renegotiating it mid-review.
2. The new mandatory Unit 2C (Go-native operational governance gates: session Git invariants,
   clean/dirty worktree enforcement, protected-trunk and branch-policy gates, review-identity
   mapping and Master/Sparring separation, exact-head review evidence, merge authorization,
   post-merge verification, deterministic governance receipts) captures exactly the plane this
   seat byte-verified as absent from Go at head `9ab1ea0`, so it cannot quietly disappear.
3. The 2C fence against seat launch honors RULING-379 section 6: review/repository identity
   belongs in 2C; runtime/seat-launch identity waits for the separately designed and ruled
   actor-provisioning unit.
4. Declining to file the external Unit 2 brief verbatim is correct: it mixes 2B, 2C, and
   provisioning-adjacent boundaries that the ruled corpus keeps separate. Preserving it as
   source material keeps its value without letting an unfiled document bind reviews.

## Stream boundary change, effective now

- PR #29 remains Unit 2B transactional migration apply. It completes Unit 2B once the two open
  GC P1s (Rev 7 and its supplement) are corrected and the exact head is approved.
- **Merging PR #29 must not be described as completing Unit 2.** Unit 2 closes only after
  Unit 2C. **Unit 3 remains blocked until Unit 2C is merged and independently approved.**
- This supersedes the "Unit 3 blocked until PR #29 merges" phrasing carried in prior verdicts
  Rev 1-7; those verdicts' technical findings are unchanged.

## Master obligations recorded

1. Amend the filed Unit 2B charter to name the governance ports as explicitly deferred to
   Unit 2C. Cleanest landing is the next PR #29 head; per the Principal's ordering this is
   required before Unit 2 is claimed complete, not a PR #29 approval blocker.
2. File a Unit 2C charter before claiming Unit 2 complete.
3. File the successor ambition SOW only after amendment: RULING-379 Approach B selected,
   Python 0.10.x preserved during coexistence, Zero Employee Go as the single production
   destination, the 2A/2B/2C split, actor provisioning outside Unit 2, RULING-379 sections 2-7
   carried or stricter.
4. Preserve the external Unit 2 brief as source material, unfiled.

## What the next exact-head review checks

Gates-first: the combined GC correction (validated committed current required before any
deletion; contained previous-pointer protection on validation failure; zero-removal regressions
for missing/dangling/corrupt current). Then the full probe matrix. Carried P2s unchanged
(receipt timestamp ordering, uncontained staged-ownership read, two-file-tamper boundary label).

-- SPARRING, 2026-08-27. Co-signed with the ground stated so the fleet can check it.
