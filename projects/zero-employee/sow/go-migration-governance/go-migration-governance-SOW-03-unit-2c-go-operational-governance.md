---
sow: go-migration-governance
n: 3
schema_rev: 17
project: zero-employee
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-08-27'
updated: '2026-08-27'
genre: sow
done_when: '`make verify && make go-unit1-gate-macos` → pass; Sparring independently
  approves the exact PR head and confirms Unit 3 remains blocked until merge.'
restaufwand: 1
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/zero-employee
requested_by: intake:2026-08-27-unit-2c-go-operational-governance-gates
---

# SOW-03: Unit 2C Go operational governance gates

_Promoted from intake `intake/2026-08-27-unit-2c-go-operational-governance-gates.md` (grounded proposal)._

## Problem

Unit 2B establishes migration authority but does not enforce Go-native operational governance around sessions, Git state, reviews, merges and receipts.

## Desired invariant

Unit 2C owns only these Go-native governance ports; Python 0.10.x, Python seat launch, relay registration, provisioning and Unit 3 remain outside scope.

## Approach

- Implement session Git invariants, worktree clean/dirty gates, protected-trunk and branch-policy gates, review identity mapping and Master/Sparring separation.
- Require exact-head review evidence, merge authorization, post-merge verification and deterministic governance receipts.
- Require stable, redacted failure diagnostics for every refused governance decision.
- Add adversarial tests proving failed gates cannot certify or mutate organizational authority.

## Files expected to change

- `zeroemployeeorg/zero-employee Go governance implementation and contracts`
- `projects/zero-employee/sow/go-migration-governance/`

## Non-goals

- Unit 3 actors or organizational model
- intelligence provider adapters, channels, scheduling or retries
- Python seat launch or provisioning modifications
- Python retirement or CLI cutover

## Grounded observations

- The cosigned sequence defines Unit 2C as Go-native operational governance gates and requires it before Unit 2 can close or Unit 3 can begin. (`ruling/SPARRING-COSIGN-ZERO-EMPLOYEE-UNIT-2C-SEQUENCE-2026-08-27.md:28-57`)
- RULING-379 fences Unit 2 away from Python seat launch and future Go actor provisioning. (`ruling/RULING-379-go-successor-runtime-compatibility-boundary.md:173-194`)
- The approved Unit 2B verdict records that the Unit 2B charter amendment and Unit 2C charter remain owed before Unit 2 is called complete. (`ruling/SPARRING-VERDICT-ZERO-EMPLOYEE-PR29-2026-08-27-Rev-8.md:42-48`)

## Interpretations

- The smallest next governed action is a Unit 2C charter, not Unit 3 implementation or a Python/Go cutover.

## Done when

- command: `make verify && make go-unit1-gate-macos` expect pass
- inspection: Sparring independently approves the exact PR head and confirms Unit 3 remains blocked until merge.
