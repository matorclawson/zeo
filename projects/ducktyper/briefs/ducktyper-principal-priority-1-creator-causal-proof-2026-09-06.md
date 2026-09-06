---
brief: ducktyper-principal-priority-1-creator-causal-proof
project: ducktyper
genre: brief
created: '2026-09-06'
updated: '2026-09-06'
status: ACTIVE
prepared_by: 'Principal (DuckTyper) dtp2'
provenance: 'Org origin/main f6d47afba727dd9c93a9885eac2ca26a5e0a1391; DuckTyper origin/main adaefe33b98a1b20b84494888c86b4ce046dfed0; live GitHub and retained-attempt bytes rechecked 2026-09-06.'
---

# Principal priority 1: finish the ZEO Creator causal proof

## Decision

This is the highest-value DuckTyper stream because it is the immediate immutable-release and production-causality boundary. It stays `HELD`, not SHIPPED: the product code is admitted, but the released P0B conjunction has never passed.

The durable board successor is `projects/ducktyper/sow/zeo-creator-causal-proof/zeo-creator-causal-proof-SOW-05-successor-recon-holds-p0b-on.md`.

## Hard-byte state

- PR #141 is the sole open DuckTyper PR at exact head `dc8ef854a66067f01683b8e0f79286bd82086d31`.
- Its `zeo` check is green, but it is `REVIEW_REQUIRED` and GitHub reports `BEHIND`.
- PR #140's model repair is already on trunk at merge `3186892250cdc419bcdee4474c28daf0ebb7c1a2`.
- `engine/v0.1.9` does not exist.
- `engine/v0.1.8` is immutable, attested, and published, but both released attempts failed closed; neither produced positive causal evidence or a provider publication effect.
- Every retained input and failure receipt named by the predecessor was re-hashed during dtp2 boot and matched.

## Exact path to SHIPPED

1. Returning Sparring independently reviews PR #141 at the exact unchanged head. A branch update creates a new review head; the old approval boundary cannot be carried forward by badge.
2. Returning Master integrates only reviewed bytes. Once the reviewed content is on protected trunk, Master cuts annotated `engine/v0.1.9`, waits for the complete tag-owned release workflow, and publishes only after full green.
3. Execute a new attempt through `packages/cli/bin/dt.mjs` from the immutable release. Reusing either v0.1.8 output directory is forbidden.
4. Re-read produced bytes and receipts, run every SOW-04 negative control, validate with the installed Creator wheel, and assert zero provider effects.
5. File SOW-06 as SHIPPED only if the complete conjunction holds.

## Authority while peers are offline

Principal will not self-review, merge, or substitute a prose acceptance for the missing released proof. Operator may route the exact head for independent review. Until then, writers-room implementation remains sequenced behind the release identity.

## Cold-start instrument finding

The current `zeo cold-start` remains a partial five-of-ten survey. Its attempt to write a current successor collided with the 2026-08-27 SOW-01 instead of allocating a new number, and its scaffold still defaults `sow_repo` to `example-org/org`. No stale SOW was overwritten. Board ranking therefore used live `zeo work`, `zeo triage`, GitHub state, repo code, tags, and release receipts directly.
