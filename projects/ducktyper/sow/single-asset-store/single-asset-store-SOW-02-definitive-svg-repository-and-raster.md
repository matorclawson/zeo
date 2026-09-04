---
sow: single-asset-store
n: 2
schema_rev: 17
project: ducktyper
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-03'
updated: '2026-09-03'
genre: sow
done_when: The private ducktyper-assets repository exists with protected trunk, textual
  provenance manifests, and image payloads consisting only of admitted real SVGs.;
  `make verify` → The asset repository exits 0 on its real payload census and every
  planted renamed-PNG, embedded-raster, external-href, foreignObject, script, malformed
  XML, geometry-empty, and font-dependent control exits nonzero.; One real legacy
  raster-wrapper completes source-hash verification, cached Recraft vectorization,
  parsed admission, production/mobile contact-sheet review, Operator approval bound
  to digest, exact-byte promotion, and an immutable asset tag.; `dt asset doctor --json`
  → Exit 0 only when the engine lock, asset tag and full commit, manifest digest,
  shared view, and every required SVG digest agree; missing, corrupt, wrong-tag, wrong-manifest,
  and cross-brand controls refuse.; Two clean DuckTyper worktrees at the same lock
  use one physical asset payload view and materialize no regular copy of the definitive
  asset tree.; `dt release-current --json` → The frozen engine refuses unless its
  exact admitted asset snapshot and deterministic portable asset pack are verified
  and published; a fresh extracted release renders the approved pilot without SA_Media.;
  All 112 current legacy image files have an explicit promoted, rejected/pending-in-SA_Media,
  or retired-with-provenance disposition; none disappear by silence.
restaufwand: 1
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper-assets
requested_by: intake:2026-09-03-ducktyper-definitive-svg-asset-repository-and-raster-source
branch: principal/dtp1/single-asset-store-brief-20260903
last_head_sow_repo: 7782b20a2dd1d03b190798406163a52989d90619
last_head_work_repo: c3da054f18db8335d7c95bd5f67d5bc1300885af
sow_worktree: /private/tmp/org-principal-single-asset-store-brief-20260903
work_worktree: /private/tmp/ducktyper-assets-bootstrap-20260903
---

# SOW-02: Definitive SVG repository and raster-source promotion boundary

_Promoted from intake `intake/2026-09-03-ducktyper-definitive-svg-asset-repository-and-raster-source.md` (grounded proposal)._

## Problem

DuckTyper's current source-art tree mixes two direct PNGs with 107 SVG containers that embed raster data, so neither copying it to a new repository nor symlinking it from SA_Media would satisfy the Operator's requirement for pristine, versioned definitive SVG art.

## Desired invariant

Every definitive DuckTyper image payload is an actual, parsed, raster-free SVG committed to the protected ducktyper-assets repository with source and approval provenance; raster sources and candidates remain outside it; each engine release locks and packages one exact admitted asset snapshot.

## Approach

- Packet A: create the private ducktyper-assets repository with manifest schema, protected trunk, parsed SVG admission gate, and planted raster-wrapper and active-content refusal fixtures.
- Packet B: extend the existing cached Recraft path with digest-bound promotion and prove one representative legacy raster-wrapper through structural validation and Operator eyes before committing its exact bytes.
- Packet C: add DuckTyper assets.lock.json, logical resolution, materialize and doctor commands, and a shared content-addressed view so two engine worktrees use one physical asset payload.
- Packet D: close immutable release identity over asset tag, asset commit, manifest digest, every admitted SVG, and a deterministic portable asset pack proven without SA_Media.
- Packet E: classify the complete 112-file legacy census and migrate in small reviewed batches, removing old payloads only after registry replacement and render acceptance.

## Files expected to change

- `zeroemployeeorg/ducktyper-assets/**`
- `packages/cast-art-pipeline/src/adapters/recraftVectorizeAdapter.ts`
- `packages/cast-art-pipeline/src/core/**`
- `packages/cast-art-pipeline/src/scripts/**`
- `packages/assets/src/**`
- `packages/render-cli/src/**`
- `packages/cli/src/**`
- `assets.lock.json`
- `.github/workflows/**`
- `Makefile`
- `docs/OPERATOR-SHIP.md`

## Non-goals

- No bulk paid vectorization in the bootstrap packet.
- No deletion, relocation, or history rewrite of current assets before accepted locked replacements exist.
- No raster payload, disguised raster wrapper, or live-font illustration dependency in ducktyper-assets.
- No duplicate vectorization provider, cache, or media-root resolver.
- No production release dependency on SA_Media or network retrieval.

## Grounded observations

- The intended ducktyper-assets repository does not exist yet, while 107 of 110 current SVG-named payloads contain raster embedding markers and two direct PNGs remain in the same source-art tree. (`projects/ducktyper/briefs/ducktyper-principal-single-asset-store-definitive-svg-repository-2026-09-03.md:58-85`)
- DuckTyper already has a Recraft vectorization adapter, source-hash cache, out-of-repo staging path, structural response check, and two-asset real-pipeline proof that stops before promotion. (`projects/ducktyper/briefs/ducktyper-principal-single-asset-store-definitive-svg-repository-2026-09-03.md:87-108`)
- The definitive repository can contain text manifests, licenses, tests, and validation tooling, but every image payload must be an admitted SVG and no raster image format may enter. (`projects/ducktyper/briefs/ducktyper-principal-single-asset-store-definitive-svg-repository-2026-09-03.md:110-138`)
- Admission needs a parsed conjunction proving SVG structure, vector geometry, no raster or active content, no unresolved font or network dependency, and byte identity with manifest and review receipts. (`projects/ducktyper/briefs/ducktyper-principal-single-asset-store-definitive-svg-repository-2026-09-03.md:140-180`)
- Raster sources and untrusted vector candidates remain in named SA_Media source and staging tiers and are excluded from production resolution and release packs. (`projects/ducktyper/briefs/ducktyper-principal-single-asset-store-definitive-svg-repository-2026-09-03.md:182-196`)
- Promotion is a digest-bound sequence from source verification through Recraft, parsed admission, mobile render review, Operator approval, exact-byte commit, immutable asset tag, engine lock, shared view, and release pack. (`projects/ducktyper/briefs/ducktyper-principal-single-asset-store-definitive-svg-repository-2026-09-03.md:198-226`)
- The safe migration sequence bootstraps the repository and negative gates, proves one paid pilot, wires the engine lock and shared view, closes immutable release identity, then migrates the measured legacy census in reviewed batches. (`projects/ducktyper/briefs/ducktyper-principal-single-asset-store-definitive-svg-repository-2026-09-03.md:228-267`)

## Interpretations

- Copying the current source-art tree into a new repository would version the raster-wrapper defect rather than establish a definitive SVG corpus.
- The existing vectorization pipeline should be extended with repository admission and promotion, not replaced or duplicated.
- A dedicated repository solves authoritative versioning only when coupled to a one-copy development view and an exact asset lock in every immutable engine release.

## Done when

- inspection: The private ducktyper-assets repository exists with protected trunk, textual provenance manifests, and image payloads consisting only of admitted real SVGs.
- command: `make verify` expect The asset repository exits 0 on its real payload census and every planted renamed-PNG, embedded-raster, external-href, foreignObject, script, malformed XML, geometry-empty, and font-dependent control exits nonzero.
- inspection: One real legacy raster-wrapper completes source-hash verification, cached Recraft vectorization, parsed admission, production/mobile contact-sheet review, Operator approval bound to digest, exact-byte promotion, and an immutable asset tag.
- command: `dt asset doctor --json` expect Exit 0 only when the engine lock, asset tag and full commit, manifest digest, shared view, and every required SVG digest agree; missing, corrupt, wrong-tag, wrong-manifest, and cross-brand controls refuse.
- inspection: Two clean DuckTyper worktrees at the same lock use one physical asset payload view and materialize no regular copy of the definitive asset tree.
- command: `dt release-current --json` expect The frozen engine refuses unless its exact admitted asset snapshot and deterministic portable asset pack are verified and published; a fresh extracted release renders the approved pilot without SA_Media.
- inspection: All 112 current legacy image files have an explicit promoted, rejected/pending-in-SA_Media, or retired-with-provenance disposition; none disappear by silence.
