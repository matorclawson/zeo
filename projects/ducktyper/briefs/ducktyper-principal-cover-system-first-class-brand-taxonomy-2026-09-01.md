---
brief: ducktyper-principal-cover-system-first-class
n: 02
slug: cover-compiler-brand-taxonomy-reconciliation
project: ducktyper
genre: brief
created: '2026-09-01'
updated: '2026-09-01'
status: ACTIVE
supersedes: ducktyper-principal-cover-system-first-class-2026-09-01.md
prepared_by: 'Principal (DuckTyper), current binding seated 2026-08-31'
provenance: >-
  Successor to the first-class cover-system brief, reconciled with Sparring
  artifact-writer census msg_e28db653-ae0b-46bb-9ae1-aab3ebf92a35 at org
  branch head 8318f61535eab51968c458c15d18c2870c662a2d. Both audits bind to
  DuckTyper 3234da3ec9f6e0b6d9b74fbdec55ecf763677ace. This is a nonbinding
  Principal working brief; decisions travel as separately linted envelopes.
---

# Principal brief successor: cover compiler inside the brand-first render taxonomy

## 1. Why this successor exists

The first brief correctly found that `@sa/covers` already exists, classified
seven live cover vocabularies, and proposed one compiler contract. During its
filing, the mandatory mailbox poll delivered Sparring's independent census of
every artifact writer. That census proves a load-bearing fact the first brief
had not yet incorporated:

**DuckTyper already has one canonical render-output resolver.** RULING-354
centralized it in `@sa/render-cli` (`paths.mjs`: `renderOutDir`, `makePaths`,
and `nestedRunOutDir`), and `media-root-lint` enforces resolver-only path
construction. The brand-first taxonomy must extend that existing seam. A
cover-owned output resolver would recreate the very fragmentation this program
is meant to remove.

This successor supersedes only that placement and the packet ordering it
affects. The seven-vocabulary census, cover-compiler model, common legality
chain, exact target registry, backend-adapter split, and migration principle
remain adopted as the proposal.

## 2. Corrected ownership map

| Concern | Canonical owner | Cover compiler responsibility |
|---|---|---|
| Content grammar and dialect | `@sa/covers` | Normalize title, dek, subject, cast, chrome and CTA semantics |
| Exact cover target registry | `@sa/covers` | Declare dimensions, aspect, safe areas, mobile review size and compatibility |
| Layout and legality | `@sa/covers` | Plan, fit, assert, probe and select |
| Rendering | backend adapters | Produce pixels from an already-legal plan |
| Brand descriptor | `@sa/brand-descriptor` | Require explicit brand ID; resolve and hash descriptor through the canonical seam |
| Render path taxonomy | `@sa/render-cli` | Receive explicit brand plus artifact family/dialect/source/target; return the only legal path |
| Artifact receipt | `@sa/covers`, using canonical path result | Record request/plan/backend/gate/hash/path provenance |
| Legacy migration | brand-taxonomy lane | Read a per-item attribution manifest; preserve bytes; never guess |

The corrected dependency rule is:

```text
@sa/covers -> @sa/brand-descriptor
@sa/covers -> @sa/render-cli path contract
@sa/covers -> generic image/Remotion backend ports

@sa/render-cli -/-> @sa/covers design or policy code
@sa/image      -/-> @sa/covers design or policy code
```

The path resolver remains lower-level and cover-agnostic. It knows a brand and
an artifact taxonomy; it does not know title fitting, design selection, or
cover taste.

## 3. Reconciled artifact algorithm

```text
compileCover(request):
  1. require request.brandId; ambient default is invalid for production
  2. resolve brand through @sa/brand-descriptor and retain its digest
  3. resolve exact cover target and dialect in @sa/covers
  4. enumerate, plan, hard-gate, render, painted-probe and select as in brief 01
  5. ask @sa/render-cli for the canonical path using:
       brand + family=covers + dialect + source-id + target + run identity
  6. atomically publish artifact and cover receipt at that returned path
  7. fail when any caller constructs a renders/ path without the resolver
```

The proposed logical shape remains:

```text
renders/<brand>/covers/<dialect>/<source-id>/<target>/<run-or-request-id>/
```

but the exact physical spelling is decided once in `@sa/render-cli`, not
duplicated as a `@sa/covers` helper.

## 4. Four bypasses and their disposition

Sparring's census found four writer classes outside the canonical path seam.
They are not one migration packet:

| Bypass | Relation to covers | Disposition |
|---|---|---|
| `@sa/image` cover CLI requires raw `--out` | Direct; caused the brandless fixture | First cover-compiler adopter: replace production raw-out with canonical resolver output; allow explicit scratch output only under a typed non-production mode that cannot produce a publish receipt |
| `dt` comic-slides command constructs `outDir` | Direct adjacent product | Fix in the brand-taxonomy packet; carousel cover receipt consumes the returned product directory |
| Brandless `generated/` family | Direct for HUD platform covers and animated-comic manifests | Classify each writer; production artifacts move behind resolver, true intermediate/cache artifacts stay non-publishable and receipt-ineligible |
| Voice output path authored upstream in IR | Not a cover concern | Separate materializer-contract decision; cover packets must not absorb it |

Adjacent cast-art staging, temporary files, caches, compiled products and
source vaults stay outside the cover charter until Principal separately decides
whether brand scoping applies beyond publishable `renders/` artifacts.

## 5. Corrected packet sequence

### A — active cover containment, unchanged

Proceed with the already-ratified containment correction. It must pin the brand
explicitly and use the current canonical path seam for its fixture. It may
introduce the pure layout descriptor and shared legality contract that the
compiler needs. It must not wait for legacy media migration.

### B — brand-path substrate

Before the cover compiler publishes through a new canonical command:

1. add required brand input to the existing `@sa/render-cli` resolver contract;
2. thread the descriptor-derived brand through every governed render caller;
3. fix the four bypass classes within their ruled boundaries;
4. update `vault-links.ts`, path snapshots/contracts, Makefile and documentation
   in the same change;
5. extend `media-root-lint` so a planted brandless `renders/` write is red;
6. keep `dt doctor` green; and
7. move no legacy file.

This is a shared product substrate packet, not a cover-owned refactor.

### C — cover compiler contract nucleus

Land `CoverRequest`, exact targets, registry compatibility, stable refusal
codes and `CoverReceipt`. The receipt consumes the canonical path returned by
Packet B. `@sa/covers` owns no parallel path builder.

### D — adapters and front-door convergence

Continue the first brief's Playwright, Remotion, carousel and `dt cover`
adapters. Every production alias must resolve to the same cover request and
canonical path receipt.

### E — legacy migration

Only after attribution data exists, read a per-item manifest containing old
path, brand ID, provenance ground and expected hash. Copy into canonical paths,
verify byte identity, update governed links, run `dt doctor`, then retain the
manifest as the receipt. Unknown attribution is `HELD`, never inferred.

## 6. Integrated acceptance predicates

```text
BRAND_PATH_READY =
  required_brand_parameter
  AND descriptor_resolution
  AND all_governed_writers_use_render_cli
  AND media_root_lint_red_on_planted_brandless_write
  AND vault_links_current
  AND path_contract_tests_green
  AND docs_makefile_current
  AND dt_doctor_green

COVER_COMPILER_READY =
  brief_01_cover_legality_predicates
  AND BRAND_PATH_READY
  AND receipt_path_equals_render_cli_result
  AND zero_cover_local_output_builders
```

Neither predicate is replaced by moving directories or observing files under a
new prefix.

## 7. Corrected must-not invariants

DuckTyper MUST NOT:

1. create a second render-path resolver under `@sa/covers`;
2. interpret a raw `--out` path as a production cover destination;
3. let an ambient brand mint a production receipt;
4. move legacy media without an attribution manifest and byte-identity proof;
5. update path code without the vault links, snapshot/contracts, lint and docs
   that name the same topology;
6. widen this cover program into voice/materializer path architecture;
7. classify caches, temporary files or source vaults as publishable renders by
   directory resemblance; or
8. block the current Operator-rejected containment fix behind the full taxonomy
   migration.

## 8. Principal recommendation

Adopt both investigations as one compatible architecture:

- Sparring's census owns the factual artifact-writer and path-seam ground.
- Principal brief 01 owns the product boundary and cover-compiler proposal,
  except where this successor corrects path ownership.
- `@sa/render-cli` is the one path taxonomy.
- `@sa/covers` is the one cover-policy compiler.
- `@sa/brand-descriptor` is the one brand source.
- Playwright and Remotion are backend adapters.

Master should charter active containment and the brand-path substrate as
separate packets with a shared contract seam. The compiler nucleus follows the
brand-path contract but may prepare pure request/layout/gate types in parallel.
No later adapter packet is authorized until the two exact-head reviews return.

This brief does not authorize implementation by itself.
