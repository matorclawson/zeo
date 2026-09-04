---
sow: single-asset-store
n: 1
schema_rev: 17
project: ducktyper
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-03'
updated: '2026-09-03'
genre: sow
done_when: The asset catalog is exhaustive over the current source-art payload tree
  and every entry records logical ID, SHA-256, bytes, media type, role, brand scope,
  and provenance.; `dt asset doctor --json` → Exit 0 only when the engine lock, catalog
  commit, manifest digest, immutable view, and every required payload hash agree.;
  `dt worktree-provision --skip-create --path <two-clean-worktrees>` → Both worktrees
  resolve the same manifest view and no regular source payload file is materialized
  inside either engine worktree.; The Quackster pilot preserves file census and produces
  decoded-pixel-identical registry renders from old tracked bytes and the resolved
  view; Operator eyes accept the pilot.; `dt release-current --json` → The released
  engine refuses unless the asset catalog commit and manifest digest match the engine
  lock, all payload hashes verify, and the portable asset-pack receipt is published.;
  `make verify` → Exit 0 after the complete migration and release-contract changes,
  with planted missing, corrupt, wrong-view, unavailable-payload, and cross-brand
  controls all red.
restaufwand: 1
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: intake:2026-09-03-ducktyper-single-asset-store-and-immutable-release-snapshot
branch: principal/dtp1/single-asset-store-brief-20260903
last_head_sow_repo: 37ad8d42cc08bbb4568304ddb983aa351b741b1c
last_head_work_repo: c3da054f18db8335d7c95bd5f67d5bc1300885af
sow_worktree: /private/tmp/org-principal-single-asset-store-brief-20260903
work_worktree: /private/tmp/ducktyper-principal-single-asset-store-recon-20260903
---

# SOW-01: Single asset store and immutable release closure

_Promoted from intake `intake/2026-09-03-ducktyper-single-asset-store-and-immutable-release-snapshot.md` (grounded proposal)._

## Problem

DuckTyper tracks approximately 259 MiB of source-art payload as ordinary Git files, so every worktree materializes another copy; moving those bytes behind mutable local symlinks alone would make production releases incomplete and non-reproducible.

## Desired invariant

Each distinct source payload is stored once per machine by verified SHA-256; every worktree resolves an immutable asset manifest through links; every released engine tag names, verifies, extraction-tests, and publishes the exact asset snapshot it needs.

## Approach

- Packet A: produce an exhaustive classified manifest and compatibility path map for packages/assets/src/assets without moving bytes.
- Packet B: add one logical asset resolver plus materialize, doctor, and receipt commands over a SHA-256 object store and immutable manifest views.
- Packet C: pilot the Quackster imported source family, proving old-versus-resolved byte and decoded-pixel identity plus fail-closed red controls and Operator eyes.
- Packet D: migrate the remaining cataloged source payloads into the dedicated asset repository while preserving registry behavior through the compatibility view.
- Packet E: extend release-current and the release workflow so the annotated engine tag closes over the asset catalog commit, manifest digest, verified payloads, deterministic portable pack, extraction test, and published receipt.
- Packet F: consider Git history reclamation only as a separately authorized destructive program after the new path has survived multiple releases.

## Files expected to change

- `packages/assets/src/assets/**`
- `packages/assets/src/characters/**`
- `packages/assets/src/props/**`
- `packages/render-cli/src/**`
- `packages/cli/src/commands/**`
- `packages/cli/src/ops/media/**`
- `assets.lock.json`
- `.github/workflows/release.yml`
- `Makefile`
- `docs/OPERATOR-SHIP.md`

## Non-goals

- No Git history rewrite in this program.
- No change to RULING-354 cache keys or source, store, cache, renders, compiled, and diagnostics retention semantics.
- No relocation of generated renders, paid caches, vendor archives, or unrelated dependencies.
- No Git LFS installation or durable backend choice without the required dependency and storage-contract decision.

## Grounded observations

- The DuckTyper directory measures 12,740,984 KiB, while the shared packed Git object database is 461.71 MiB; the tracked packages/assets tree is 261.50 MiB and is materialized again in every measured worktree. (`projects/ducktyper/briefs/ducktyper-principal-single-asset-store-release-closure-2026-09-03.md:49-76`)
- DuckTyper already symlinks seven live media families into one SA_Media vault, but 258.97 MiB of source-art payload remains tracked and directly imported from packages/assets/src/assets. (`projects/ducktyper/briefs/ducktyper-principal-single-asset-store-release-closure-2026-09-03.md:78-82`)
- RULING-354 already defines source, retained store, disposable cache, render, compiled, and diagnostics as distinct policy tiers and requires one shared media-root resolver with fail-closed path handling. (`projects/ducktyper/briefs/ducktyper-principal-single-asset-store-release-closure-2026-09-03.md:84-113`)
- Official Unreal, OpenUSD, OpenAssetIO, Perforce, and Git LFS documentation converges on separating lightweight identity from bulk payload, resolving logical asset identifiers at use time, separating authoritative source from disposable derived data, and centralizing non-mergeable binary source. (`projects/ducktyper/briefs/ducktyper-principal-single-asset-store-release-closure-2026-09-03.md:115-181`)
- The proposed topology uses a dedicated private asset catalog, a SHA-256-addressed persistent payload store, immutable manifest views made of links, a small engine lock, and a deterministic release asset pack verified in an empty environment. (`projects/ducktyper/briefs/ducktyper-principal-single-asset-store-release-closure-2026-09-03.md:183-283`)

## Interpretations

- Branch count is not the asset multiplier; checked-out worktree payloads are. Removing branches cannot solve the disk problem while source art remains an ordinary tracked tree.
- A raw symlink-only change would save disk but break release provenance. The asset resolver and release lock must land before payload removal.
- DuckTyper can adopt the production-proven pattern without replacing SA_Media or RULING-354: extend the existing resolver substrate with logical IDs, a content-addressed store, and immutable release closure.

## Done when

- inspection: The asset catalog is exhaustive over the current source-art payload tree and every entry records logical ID, SHA-256, bytes, media type, role, brand scope, and provenance.
- command: `dt asset doctor --json` expect Exit 0 only when the engine lock, catalog commit, manifest digest, immutable view, and every required payload hash agree.
- command: `dt worktree-provision --skip-create --path <two-clean-worktrees>` expect Both worktrees resolve the same manifest view and no regular source payload file is materialized inside either engine worktree.
- inspection: The Quackster pilot preserves file census and produces decoded-pixel-identical registry renders from old tracked bytes and the resolved view; Operator eyes accept the pilot.
- command: `dt release-current --json` expect The released engine refuses unless the asset catalog commit and manifest digest match the engine lock, all payload hashes verify, and the portable asset-pack receipt is published.
- command: `make verify` expect Exit 0 after the complete migration and release-contract changes, with planted missing, corrupt, wrong-view, unavailable-payload, and cross-brand controls all red.
