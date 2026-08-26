---
sow: determinism-identity-audit
n: 1
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: DESIGN-MEMO
created: '2026-08-26'
updated: '2026-08-26'
genre: sow
done_when: RULING-381 composition work has landed and the subsequent ProductionRun implementation can replace production randomness and absolute source identity without invalidating historical IR or concealing visual-regression debt
restaufwand: 1
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: 'ruling: RULING-382'
depends_on:
  - "ruling: RULING-381"
  - "ruling: RULING-382"
---

# SOW-01: Determinism and source-identity migration design

## Status and boundary

**Status: HELD — design complete; implementation is sequenced after the shared
semantic composition plan required by RULING-381.** This is a cross-surface
ProductionRun tranche, not an Episode 004 repair. It owns no production code in
this filing and deliberately introduces no episode-specific seed, path, visual
baseline, or bubble exception.

## Grounded findings

1. `packages/brand/src/primitives/SovereignGrid.tsx:25` and
   `packages/brand/src/primitives/RadarSweep.tsx:21` create SVG definition IDs
   with `Math.random()` during React render. `packages/render-remotion/src/adapters.tsx:19-63`
   exports both through production Remotion adapters, so this is not test-only
   randomness.
2. `packages/dynamics/src/rng.ts:24-29` allows `createRng(undefined)` to seed
   itself from `Math.random()`. There are currently no zero-argument call sites,
   but the exported optional signature permits a future production caller to
   cross the boundary silently.
3. The compiler writes the caller's path verbatim to IR at
   `packages/episode-compiler/src/orchestrator.ts:431-439`; the later actions
   sidecar derives filesystem paths from it at
   `packages/episode-compiler/src/stages/07-emit-actions-json.ts:59-69`.
   On the audited `origin/main` tree, 76 committed IR fixtures carry absolute
   `sourcePath` values: 75 in `packages/assets/public/episodes` and one in
   `packages/episode-visuals/tests/fixtures`. This is the current byte count;
   it is higher than the 56 sampled in RULING-382 and must not be silently
   rounded down.
4. `packages/run-contract/src/canonical.ts:97-126` already requires sorted,
   safe relative `selectedInputs` with hashes. Conversely,
   `packages/run-contract/src/types.ts:184-193` stores absolute
   `canonicalRunSpecPath`, `fullLogPath`, and `worktreePath` in `RunRecordV1`.
   These are useful host observations, but cannot be RunSpec identity inputs.
5. `packages/office-hours-scenes/tests/visual-regression/scenes.test.ts:180-184`
   disables the entire visual suite with `describe.skip` because the baselines
   are non-reproducible. The normal green test result therefore does not expose
   this absence as named debt.

## Required invariant

For every production episode, comic deck, and HUD, a RunSpec must be stable
between clean worktrees that contain the same selected repository-relative
inputs, code SHA, semantic composition plan hash, brand, format, and explicit
seed map. Production render execution must have no path to ambient randomness
or an absolute source identity. Host paths and wall-clock observations remain
append-only RunRecord evidence and never change the RunSpec hash.

## Safe migration order

1. **After RULING-381 only**, add a surface-neutral `DeterminismContextV1` to
   the common ProductionRun builder. It accepts an explicit, typed seed map
   keyed by stable namespaces (`composition`, `cover`, `background`,
   `svg-defs`), records it in the immutable RunSpec, and exposes no ambient
   fallback.
2. Split the RNG API without breaking diagnostics: make production callers use
   `createSeededRng(seed: number)`; retain an explicitly named
   `createEphemeralRng()` only for non-production tools/tests. Deprecate the
   optional `createRng(seed?)` export, then remove it after its callers have
   migrated. This changes an accidental omission into a type/runtime failure.
3. Replace the two SVG random-ID sites with deterministic IDs derived from the
   frozen `svg-defs` seed plus a stable caller instance key. Require that key
   through their production adapters; do not use render-order counters,
   `useId`, timestamps, or a module-global counter as a substitute.
4. Introduce a `RepositoryInputV2` normalizer at the compiler and adapter
   boundary: resolve an input against declared `repoRoot`, reject paths outside
   it, normalize separators, and emit only a repository-relative path plus
   SHA-256. Make action-sidecar resolution consume that canonical identity plus
   the explicit repository root rather than reconstructing host paths from IR.
5. Add read compatibility before write enforcement. Existing IR with absolute
   `sourcePath` remains readable under an explicitly labelled legacy adapter;
   a one-shot checked migration rewrites only repository-contained entries to
   relative form and reports irreducible legacy entries. New production RunSpecs
   reject absolute paths. Historical IR is not silently edited as a side effect
   of rendering.
6. Evolve RunRecord additively: retain V1 absolute `worktreePath`/log locations
   as noncanonical host provenance, add repository-relative artifact identities
   and hashes, and version the record when making that distinction typed. Do
   not place host observation fields in `canonicalRunSpec()`.
7. Replace the whole-suite `describe.skip` with a named visual-debt registry
   consumed by the normal gate. Until reproducible baselines exist, the gate
   reports `office-hours-scenes` as quarantined debt with owner, cause, and
   expiry/review condition; production acceptance cannot count that package as
   visual coverage. Re-enable the suite only after a controlled baseline and
   a repeat-render probe are committed.

## Negative and compatibility tests

| Case | Required proof |
| --- | --- |
| Same source in two different absolute worktrees | Compiler emits identical relative `sourcePath`, input hash, deterministic plan, and RunSpec hash. |
| `../` or absolute production input | RunSpec/input normalizer fails before render and names the offending field. |
| Missing production seed | Production builder and production RNG throw; no random fallback is observed. |
| Deterministic SVG definitions | Two clean renders of Grid/Radar with the same RunSpec produce the same IDs and frame hashes; different declared `svg-defs` seed changes only that namespace. |
| Legacy absolute IR | Read path remains explicit and emits migration-needed diagnostic; fresh production rendering refuses it until normalized. |
| Host-path variance | Changing `worktreePath`/log directory alters RunRecord host evidence only, never canonical RunSpec bytes or hash. |
| Quarantined visual suite | The normal gate prints the named debt and its count; it cannot appear as unqualified visual-regression green. |
| Historical diagnostics | Explicit ephemeral RNG remains allowed only under diagnostic/test intent and is rejected by the production adapter. |

## Implementation seams and non-goals

- The shared composition resolver owns semantic scene seeds first; this tranche
  consumes its frozen plan and must not invent a competing E04 seed scheme.
- `@sa/run-contract` is the common identity home. Surface adapters may map
  their source formats into it, but may not keep an independent hash policy.
- This SOW does not bless a mass IR rewrite, visual baseline refresh, or removal
  of legacy metadata. Each requires its own checked implementation SOW and
  exact before/after counts.

## Handover

The next implementation stream should start with the RULING-381 plan's typed
seed/input interfaces, then execute the migration order above across all three
surface adapters. It must prove one non-004 episode as well as E04, and it must
file the resulting ProductionRun evidence before any final render claim.
