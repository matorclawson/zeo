---
sow: llmals-shared-episode-world-bubble-contract
n: 3
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: HANDOVER
created: '2026-08-26'
updated: '2026-08-26'
genre: sow
done_when: RULING-381 receipt resolves through check_ruling_receipts and this resting correction is committed and delivered
restaufwand: 1
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: "ruling: RULING-381"
resolved_by: "ruling: RULING-381"
---

# SOW-03: Typed RULING-381 receipt correction

## Problem

SOW-02 used the untyped string `RULING-381`. The corpus receipt gate requires
the typed ruling reference, so the draft ruling cannot commit even though the
ordinary SOW doctor accepts SOW-02.

## Desired invariant

This append-only successor contains the exact typed resolution byte:
`resolved_by: "ruling: RULING-381"`. It retains the real org and DuckTyper
repository identities and is a resting receipt, not implementation authority.

## Approach

- Preserve SOW-02 as the historical first receipt; do not mutate it.
- Record the typed ruling reference required by `check_ruling_receipts`.
- Deliver this path and commit to Sparring so RULING-381 can be filed.

## Done when

- `check_ruling_receipts` recognizes the typed resolution.
- RULING-381 is committed and delivered.
- This SOW stays `HELD` until the separately chartered implementation stream
  begins its cross-episode work.
