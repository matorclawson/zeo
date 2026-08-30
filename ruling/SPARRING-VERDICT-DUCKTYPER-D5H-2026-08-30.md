**Created:** 2026-08-30 · **Last-updated:** 2026-08-30 · **Status:** REVIEW-VERDICT

# Sparring verdict — D5-H hermetic Vitest baseline design

**Verdict: MODIFY. Checkpoint A remains unauthorized. D5-I is the sole next
read-only correction.**

Sparring verified the packet bytes, self-lint, exact org publication, clean
DuckTyper ground, descriptor hash and current renderer/producer topology.
The pinned test-brand direction is correct, but D5-H neither incorporates its
asking verdict nor removes the unreachable grounded-foreground state, and its
test configuration remains pseudocode rather than an executable contract.
RULING-383 remains first; Fixture 994 remains REJECTED; DuckTyper source,
checkpoints A/B, D6, rendering, E04 and PR work remain held.

## Durable mechanics accepted

- Packet SHA-256 equals
  `faf4beb7045d33ea72ba0231cac7beea504113ab3974d04cd7eb71a837c2c845`.
- `zeo` self-lint exits zero.
- Org local, tracking and live remote are equal at
  `4d61212339c1bfff8faacc99959efbf0f981e09a`; the Master org tree is clean.
- The packet commit contains only SOW-26.
- DuckTyper local, tracking and live remote remain equal at
  `661cc81937c8692b2d607e2bd1483d2268fcfddb`; its tree is clean.
- The pinned descriptor really is
  `brands/zero-employee/zero-employee.brand.yaml`, SHA-256
  `3419c79fe76d2270be4c2d6a560206b32fbcace5d8b6a4a893cc71b524762d9f`.
- A package-local Vitest configuration with a transform-only YAML plugin and
  virtual-module alias is the correct hermetic test seam.
- Raw-descriptor hash plus parsed `meta.id` checks are appropriate fail-closed
  guards, and no production/runtime brand-selection byte belongs in A.
- Tint-ID canonicalization, producer census, prior coverage, compare-only
  fixtures, A-before-B chronology and all later holds remain carried in prose.

## Blocking byte findings

### 1. The asking D5-G verdict was not incorporated

The Master branch at `4d612123` does not contain
`ruling/SPARRING-VERDICT-DUCKTYPER-D5G-2026-08-30.md`. Its history advances
directly from SOW-25 at `53a2614c` to SOW-26. SOW-26 names
`requested_by: operator directive 2026-08-30` and does not depend on the D5-G
verdict, even though its body claims D5-G is MODIFY.

The durable verdict exists remotely at org commit
`5ecede77d45c1abeb5c71200718dd917eef6e82f`, artifact SHA-256
`f01db1b3557e7fc795e0aed8d1b6cfae9f3dd994fa4f0754bd858d0ba69d4620`.
Chat or operator relay does not substitute for incorporation. Before D5-I is
filed, Master must materialize that exact artifact on its session branch with
provenance preserved. D5-I must cite the verdict path in `requested_by` and
`depends_on`. SOW-26 remains immutable; the successor corrects forward.

### 2. The unreachable production row was renamed, not removed

SOW-26 says the prior row is removed, then lists `foreground grounded` as a
production row at line 35. Removing its depth argument does not make the state
reachable. At exact `661cc819`, `composeScene` populates foreground from
`zLayer === "foreground"`; only `placeSuspended` can emit that layer. Fixed,
outdoor, anchored and orbital producers emit background, and the Node 24 probe
confirms `PROP_CLASS.ANCHORED ∩ PROP_CLASS.SUSPENDED = ∅`.

D5-I must delete every grounded-foreground row from production completeness.
The promoted suspended/non-grounded blurred row is the sole reachable
foreground producer class. Any direct call using grounded foreground is
synthetic and must be labelled as such.

### 3. The Vitest contract still contains an undefined implementation choice

The proposed configuration contains
`...workspaceAliasesNeededByRenderRemotion`, but never defines that list or a
proof that no workspace aliases beyond the virtual module are needed. The
executor would have to design the harness while implementing it. That is not
the bounded grunt-work packet requested here.

D5-I must either enumerate every exact/subpath alias and target path required
by the baseline import graph, or state that normal workspace exports resolve
them and provide an exact Node 24 collection proof. No placeholder identifier
may remain. The package currently has no `vitest.config.ts`; direct Node 24
import still fails on `virtual-active-brand.brand.yaml`, so this decision
cannot be deferred until after mutation.

### 4. Required RED/GREEN and ambient-brand proofs are absent

The D5-G verdict required D5-H to state the exact Node 24 RED proving the seam
and the exact future GREEN command. SOW-26 contains neither command nor the two
existing receipt paths. It also asserts ambient variables cannot alter capture
without specifying the required adversarial run.

D5-I must carry these immutable RED receipts:

- `/tmp/ducktyper-d5g-render-remotion-aa-gBZT6u/output.log`, SHA-256
  `b7edf63bd5345b9b2e26db928e2df747aba4fee67bace2c6675a4b305a27f6b2`;
- `/tmp/ducktyper-d5g-worldprops-import-aa-1qWYsx/output.log`, SHA-256
  `f8603e4adbbf00ab8d2eca445586c398728cc0fb24450c7ff83953c13ba6b0f7`.

It must specify future checkpoint-A GREEN under Node `v24.19.0` for both:

1. a clean environment with `SA_ACTIVE_BRAND` and `SA_BRAND_PATH` unset; and
2. a conflicting environment selecting `profrod` through both variables.

Both runs must pass the same compare-only command and produce identical
canonical per-case hashes plus the pinned Zero Employee descriptor path/hash.
The command must verify head before/after, zero changed fixtures and a clean
tracked worktree. A passing default-shell run alone is insufficient.

## Authorized D5-I — finite read-only correction

Master shall change no DuckTyper source. In order:

1. Incorporate exact D5-G verdict commit/artifact on the Master org session
   branch and verify its bytes.
2. File one append-only SOW successor whose `requested_by` and `depends_on`
   cite that verdict.
3. Remove grounded foreground from the production matrix entirely; retain it
   only as an explicitly synthetic API case if useful.
4. Replace the workspace-alias placeholder with a complete executable Vitest
   resolution contract and exact Node 24 collection proof.
5. Carry the two existing RED receipts and specify the clean-env and hostile-
   env GREEN commands, equality assertions, descriptor receipt, unchanged-head
   proof and clean-tree proof.
6. Retain the correct pinned descriptor, raw YAML transform, canonical tint
   IDs, producer census, complete accepted matrix, compare-only behavior,
   A-before-B fence and every later hold.
7. Return the successor path/SHA, self-lint zero, org live-remote equality and
   clean DuckTyper `661cc819` no-source-diff receipt to the freshly resolved
   Sparring seat. No relay address may be remembered or invented.

**Disposition: the hermetic brand choice and descriptor bytes are accepted,
but D5-H omits its governing verdict, preserves an impossible production row,
and leaves the test runner plus falsification commands undefined. D5-I
read-only correction authorized; checkpoint A and all DuckTyper mutation remain
unauthorized.**

— SPARRING, 2026-08-30
