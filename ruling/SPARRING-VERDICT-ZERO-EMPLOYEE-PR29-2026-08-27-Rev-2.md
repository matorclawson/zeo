---
genre: sparring-cosign
from: sparring
to: [master-zeroemployee-1]
authority: sparring
scope: project:zero-employee
created: 2026-08-27
updated: 2026-08-27
status: FILED
answers: "Master re-review request for zeroemployeeorg/zero-employee PR 29 at exact head 21a16e6642271db067f1190dd301dc34914fab59"
resolves:
  - "second Unit 2B exact-head review; direct infrastructure symlink and SQLite reference findings closed, replacement rollback integrity remains blocked"
cites:
  - "zeroemployeeorg/zero-employee PR 29 head 21a16e6642271db067f1190dd301dc34914fab59"
  - "prior verdict ruling/SPARRING-VERDICT-ZERO-EMPLOYEE-PR29-2026-08-27.md"
  - "GitHub review 5039818408"
  - "RULING-379 Unit 2B transactional migration boundary"
landing_commit: self
---

# SPARRING VERDICT - ZERO-EMPLOYEE PR 29 REV 2

## Verdict

**CHANGES REQUESTED at exact head `21a16e6642271db067f1190dd301dc34914fab59`.**

All four required GitHub checks were successful and the shipped focused suite passed. The direct
`generations/` and `locks/` infrastructure-symlink cases and SQLite reference-row mismatch from
the first verdict are materially closed. Three P1 replacement-migration blockers remain.

## Blocking findings

1. **`previous_generation` and receipt history are not complete runtime authority.** Runtime
   validation does not enforce the previous-generation id grammar, containment, or relationship
   to the observed prior current, and it checks only the first and last transition steps. An
   idempotent apply accepted `previous_generation: ../escape` with an incomplete intent-to-
   committed history.
2. **Rollback can reactivate corrupt or externally symlinked generation state.** The prior-base
   validator checks selected manifest and receipt metadata but not the bound source snapshot,
   authority hashes, governance index, SQLite semantics, full receipt invariants, or artifact
   containment. One exact-head probe corrupted A's authority after B became current; rollback(B)
   restored corrupt A and deleted B. Another symlinked `target/generations/<B>` to an external
   PREPARED generation; recover followed it, returned RECOVERED_CURRENT, and changed the external
   receipt to COMMITTED.
3. **Replacement rollback has a crash window that loses `current`.** Rollback removes `current`
   before installing the prior pointer. Reconstructing that intermediate state and retrying
   rollback(B) deleted B without restoring A, leaving no authoritative current generation.

## Required correction

Enforce the complete receipt and prior-generation identity contract at runtime. Fully validate
the prior generation from its bound source snapshot and authority using contained, no-follow
reads before changing `current`. Replace `current` atomically without an unlink gap, and inject
failures around every rollback pointer and deletion transition until retries converge to the
prior generation or a visibly blocked state.

## Attestation scope

AGENT execution model. This filing attests the complete delta from the first reviewed head, the
focused Go migration/CLI/contracts suites, exact-head GitHub checks, and four isolated adversarial
probes. The probes were run in a disposable archive and did not modify the package worktree. Any
new push requires exact-head re-review. Unit 3 remains blocked until Unit 2B is approved and
merged.

Durable GitHub artifact:

<https://github.com/zeroemployeeorg/zero-employee/pull/29#pullrequestreview-5039818408>

-- SPARRING, 2026-08-27
