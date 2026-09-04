---
sow: single-asset-store
n: 3
schema_rev: 17
project: ducktyper
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-03'
updated: '2026-09-03'
genre: sow
done_when: '`dt asset census --treeish c3da054f18db8335d7c95bd5f67d5bc1300885af --json`
  → Reports exactly 159 SVG candidates, 39 PNG sources/intermediates, and two provenance
  JSON files from Git objects, independent of the current working directory.; `make
  verify` → ducktyper-assets passes its admitted corpus and every planted raster,
  external-content, active-content, malformed-XML, geometry-empty, and font-dependent
  control refuses.; All 159 SVG candidates have parsed admit/refuse dispositions,
  and one existing high-use admitted SVG completes exact-byte promotion, immutable
  asset tagging, engine locking, shared-view resolution, and release packing with
  zero provider calls.; All 39 PNGs have source hash, consumer, definitive counterpart,
  and disposition; the 37 Quackster rows reconcile against import and vector manifests
  without repeat paid calls.; `dt asset doctor --json` → Refuses missing, corrupt,
  wrong-tag, wrong-manifest, and cross-brand states and passes two worktrees sharing
  one physical locked asset view.; `dt release-current --json` → A fresh immutable
  engine release verifies and renders from its exact SVG asset pack without SA_Media,
  an asset checkout, or network access.; Tracked SVG and PNG payload removal occurs
  only after every consumer resolves an accepted locked replacement; history reclamation
  remains separate.'
restaufwand: 1
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper-assets
requested_by: intake:2026-09-03-ducktyper-definitive-svg-repository-exact-archive-census-correct
branch: principal/dtp1/single-asset-store-brief-20260903
last_head_sow_repo: 31aaf13b0a7b6243d331b60b0ef3d2a8b34d76c1
last_head_work_repo: c3da054f18db8335d7c95bd5f67d5bc1300885af
sow_worktree: /private/tmp/org-principal-single-asset-store-brief-20260903
work_worktree: /private/tmp/ducktyper-assets-bootstrap-20260903
---

# SOW-03: Exact-archive census correction and zero-cost SVG pilot

_Promoted from intake `intake/2026-09-03-ducktyper-definitive-svg-repository-exact-archive-census-correct.md` (grounded proposal)._

## Problem

The definitive-assets design was sound but its migration census came from an unmanaged working tree and falsely described the pinned commit as holding 107 raster-wrapper SVGs, which would authorize the wrong pilot and unnecessary paid work.

## Desired invariant

The dedicated ducktyper-assets repository contains only parsed, admitted, pristine SVG image payloads; all raster sources remain outside it; current assets are classified from exact Git objects; and every engine release locks and packages one exact asset snapshot.

## Approach

- Packet A: bootstrap ducktyper-assets and run its parsed validator over the exact 159-SVG census with planted refusal controls.
- Packet B: promote one existing admitted SVG at zero provider cost and prove asset tagging, engine locking, one-copy development resolution, and portable release packing.
- Packet C: produce a 39-row raster disposition table, reconcile all 37 Quackster rows against both manifests, and move source bytes to SA_Media only after hash and consumer proof.
- Packet D: conditionally vectorize only raster sources with no admitted or cached counterpart, under separate authorization and digest-bound Operator approval.
- Packet E: migrate remaining admitted SVGs, replace consumers through the locked resolver, close immutable release identity, and remove tracked payloads only after acceptance.

## Files expected to change

- `zeroemployeeorg/ducktyper-assets/**`
- `packages/assets/src/**`
- `packages/cast-art-pipeline/src/**`
- `packages/render-cli/src/**`
- `packages/cli/src/**`
- `assets.lock.json`
- `.github/workflows/**`
- `Makefile`
- `docs/OPERATOR-SHIP.md`

## Non-goals

- No edit or deletion of brief 02 or SOW 02.
- No provider call in the repository/release pilot.
- No assumption that marker-free SVGs pass parsed admission.
- No raster movement or deletion before hash, consumer, and counterpart reconciliation.
- No history rewrite or production dependency on SA_Media.

## Grounded observations

- Brief 02's unmanaged-working-tree census and raster-wrapper pilot premise are invalid, while its dedicated genuine-SVG repository invariant remains unchanged. (`projects/ducktyper/briefs/ducktyper-principal-single-asset-store-exact-archive-correction-2026-09-03.md:22-39`)
- An isolated archive of c3da054f contains 159 SVG files totaling 54,020,908 bytes, zero cheap raster-marker matches, 39 PNGs totaling 217,444,453 bytes, and two provenance JSON files. (`projects/ducktyper/briefs/ducktyper-principal-single-asset-store-exact-archive-correction-2026-09-03.md:41-77`)
- The 39 PNG population separates into 37 Quackster imported sources/intermediates and two ProfRod files; the two-file claim was accurate outside the previously unstated imported subtree. (`projects/ducktyper/briefs/ducktyper-principal-single-asset-store-exact-archive-correction-2026-09-03.md:59-73`)
- The historical vectorization samples are already SVG candidates and the Quackster manifest records 72 completed provider calls over 37 planned raster sources with final vector hashes and raster-free checks. (`projects/ducktyper/briefs/ducktyper-principal-single-asset-store-exact-archive-correction-2026-09-03.md:79-105`)
- All 159 SVGs require parsed admission, while all 39 PNGs are migration scope but must remain outside the definitive repository and avoid repeat provider calls when an admitted or cached counterpart exists. (`projects/ducktyper/briefs/ducktyper-principal-single-asset-store-exact-archive-correction-2026-09-03.md:107-137`)
- The corrected sequence proves the repository and release mechanism with an existing SVG at zero provider cost, then dispositions raster sources and conditionally vectorizes only demonstrated gaps. (`projects/ducktyper/briefs/ducktyper-principal-single-asset-store-exact-archive-correction-2026-09-03.md:139-183`)
- A commit-grounded census must derive identity from an isolated archive, detached clean worktree, or direct Git object traversal rather than attach a commit name after observing an unmanaged directory. (`projects/ducktyper/briefs/ducktyper-principal-single-asset-store-exact-archive-correction-2026-09-03.md:209-220`)

## Interpretations

- The existing vector recovery makes the initial repository program smaller and cheaper: validate and version current SVGs before generating new ones.
- The 37 Quackster PNGs are an explicit source/provenance migration class, not definitive payload candidates and not an arithmetic error in the two-file outside-import count.
- Paid vectorization is conditional on a counterpart gap demonstrated after hash and manifest reconciliation.

## Done when

- command: `dt asset census --treeish c3da054f18db8335d7c95bd5f67d5bc1300885af --json` expect Reports exactly 159 SVG candidates, 39 PNG sources/intermediates, and two provenance JSON files from Git objects, independent of the current working directory.
- command: `make verify` expect ducktyper-assets passes its admitted corpus and every planted raster, external-content, active-content, malformed-XML, geometry-empty, and font-dependent control refuses.
- inspection: All 159 SVG candidates have parsed admit/refuse dispositions, and one existing high-use admitted SVG completes exact-byte promotion, immutable asset tagging, engine locking, shared-view resolution, and release packing with zero provider calls.
- inspection: All 39 PNGs have source hash, consumer, definitive counterpart, and disposition; the 37 Quackster rows reconcile against import and vector manifests without repeat paid calls.
- command: `dt asset doctor --json` expect Refuses missing, corrupt, wrong-tag, wrong-manifest, and cross-brand states and passes two worktrees sharing one physical locked asset view.
- command: `dt release-current --json` expect A fresh immutable engine release verifies and renders from its exact SVG asset pack without SA_Media, an asset checkout, or network access.
- inspection: Tracked SVG and PNG payload removal occurs only after every consumer resolves an accepted locked replacement; history reclamation remains separate.
