---
brief: ducktyper-principal-single-asset-store
n: 01
slug: single-asset-store-release-closure
project: ducktyper
genre: brief
created: '2026-09-03'
updated: '2026-09-03'
status: ACTIVE
prepared_by: 'Principal (DuckTyper)'
provenance: >-
  Operator-directed hard-byte recon at DuckTyper
  c3da054f18db8335d7c95bd5f67d5bc1300885af and org
  37ad8d42cc08bbb4568304ddb983aa351b741b1c. Local measurements were made
  on matormini-01 on 2026-09-03. External comparisons use only official
  Git, Git LFS, Epic Unreal Engine, Pixar OpenUSD, OpenAssetIO, and Perforce
  documentation. This Principal brief proposes a program; it does not move,
  delete, install, publish, or rewrite asset bytes.
---

# Principal brief: one asset store in development, immutable asset closure in releases

## 1. Outcome

DuckTyper should adopt **one logical asset repository backed by one local
content-addressed store**, while keeping source code and lightweight asset
descriptors in the DuckTyper repository. Every DuckTyper worktree receives a
small, immutable projection into that store; it never receives another physical
copy of the asset payloads. Every production engine release names and verifies
an exact asset snapshot and publishes a portable asset pack alongside the source
receipt.

The governing identity becomes a conjunction, never a mutable path:

```text
ProductionRelease =
  engine_tag
  AND engine_commit
  AND asset_catalog_commit
  AND asset_manifest_sha256
  AND every_payload_sha256_verified
  AND portable_asset_pack_sha256
  AND release_attestation_green
```

`SA_MEDIA_ROOT` remains the machine-local substrate. It is not release identity.
Symlinks remain a development projection. They are not provenance.

## 2. Hard-byte ground

All figures below were measured from DuckTyper
`c3da054f18db8335d7c95bd5f67d5bc1300885af` on 2026-09-03.

| Measurement | Result | Re-runnable probe |
|---|---:|---|
| Entire `/Users/rodbot/code/zeroemployeeorg/ducktyper` directory | 12,740,984 KiB, approximately 12.15 GiB | `du -sk /Users/rodbot/code/zeroemployeeorg/ducktyper` |
| Shared Git packed object database | 461.71 MiB | `git count-objects -vH` |
| Tracked `packages/assets` tree | 415 files, 274,199,135 bytes, 261.50 MiB | `git ls-tree -r -l HEAD packages/assets` with byte sum |
| Tracked source-art payload subtree | 200 path entries, 271,544,712 bytes, 258.97 MiB | `git ls-tree -r -l HEAD packages/assets/src/assets` with byte sum |
| Payload mix across the repository | PNG 219,701,044 bytes; SVG 54,023,401 bytes | extension aggregation over `git ls-tree -r -l HEAD` |
| Current linked worktrees measured | 5 | `git worktree list --porcelain` |
| Repeated checked-out `packages/assets` across those worktrees | approximately 1.28 GiB | each measured at 268,804–268,868 KiB |
| Machine-local `SA_Media` vault | approximately 28 GiB | `du -sh /Users/rodbot/Documents/SA_Media` |
| Git LFS available on this host | no | `git lfs version` returns “not a git command” |

The 12 GiB headline has three distinct causes:

1. **Git history is not the main multiplier.** Linked worktrees share the
   repository and its object database. A branch is a ref, not another checkout.
2. **Every worktree materializes tracked payload files.** The current five
   worktrees each carry approximately 262.5 MiB under `packages/assets`, even
   when their content is identical.
3. **Dependencies dominate some provisioned worktrees.** The main tree has
   approximately 851 MiB at root `node_modules`, plus multi-gigabyte nested
   package dependency trees. This is a separate dependency-layout problem and
   must not be mislabeled as an asset-store defect.

The existing design already proves the one-copy technique for seven live
families. Provisioned worktrees symlink `media`, `anchors`, `compiled`, `music`,
`recordings`, `sfx`, and `fonts` into the shared `SA_Media` vault. The unresolved
class is the 258.97 MiB source-art payload subtree imported directly by
TypeScript registries from `packages/assets/src/assets`.

## 3. Prior DuckTyper decisions that constrain the answer

RULING-354 already establishes the relevant policy vocabulary:

- `source/` is name-keyed, human-curated canon;
- `store/` is hash-keyed, retained and never wipe-safe;
- `cache/` is hash-keyed and reproducible, therefore wipe-safe;
- output, compiled material, diagnostics and archives have different policies;
- one shared resolver owns media-root path construction; and
- path changes must preserve paid or irreplaceable bytes, keep cache keys
  untouched, and fail closed when the media root is absent.

The release program separately establishes immutable annotated engine tags,
detached operations worktrees, source receipts, and tag-owned CI attestation.
The source receipt currently uses `git archive`, so it includes tracked source
art but has no separate asset identity. Moving the payload without extending
that receipt would make a release smaller but incomplete. Therefore this is not
a symlink cleanup; it is a release-contract change.

The correct extension is additive:

```text
RULING-354 path resolver
        + logical asset resolver
        + immutable asset lock
        + release asset pack
```

It must not introduce a second media-root resolver or change the existing
source/store/cache retention semantics.

## 4. What production animation and game tooling converges on

Public documentation does not expose every private studio implementation, so
this brief does not claim that all named studios use one identical stack. It
extracts the common architecture from official production-oriented systems.

### 4.1 Separate lightweight identity from heavyweight payload

Epic's Virtual Assets system removes bulk payload data from asset packages and
stores it in persistent and cache backends. Epic names reduced workstation
storage and deduplication across multiple workspaces as explicit benefits, and
reports that a fivefold or greater reduction is common on suitable projects.
Its backend graph distinguishes reliable persistent storage from faster cache
storage.

Source: [Epic, Overview of Virtual Assets](https://dev.epicgames.com/documentation/en-us/unreal-engine/overview-of-virtual-assets-in-unreal-engine) and
[Epic, Backend Graphs for Virtual Assets](https://dev.epicgames.com/documentation/unreal-engine/backend-graphs-for-virtual-assets-in-unreal-engine?lang=en-US).

### 4.2 Resolve logical identity to physical location at use time

Pixar OpenUSD's `Ar` library lets tools access an asset without knowing how it
is physically stored. A resolver maps logical identifiers to resolved paths and
can target a filesystem, database, or another storage system. OpenAssetIO makes
the same host/manager split for media pipelines: store an entity reference
where a file path used to be, then resolve it immediately before use.

Sources: [Pixar OpenUSD, Asset Resolution](https://openusd.org/release/api/ar_page_front.html) and
[OpenAssetIO, An Introduction](https://docs.openassetio.org/).

### 4.3 Separate authoritative source from disposable derived data

Unreal's Derived Data Cache is explicitly regenerable and therefore kept out of
source control. It searches cache tiers from fastest to slowest, promotes hits
into the fastest local tier, and rebuilds only on a miss. Unreal Cloud DDC uses
content-addressed blob identifiers so identical payloads can be detected and
deduplicated.

Sources: [Epic, Derived Data Cache](https://dev.epicgames.com/documentation/en-us/unreal-engine/derived-data-cache?application_version=5.3) and
[Epic, Cloud DDC](https://dev.epicgames.com/documentation/unreal-engine/how-to-set-up-a-cloud-type-derived-data-cache-for-unreal-engine).

### 4.4 Version binary source centrally; do not pretend it merges like code

Perforce documents centralized depots plus per-user workspaces and recommends
exclusive locking for non-mergeable images, movies, models, and game-engine
binary assets. Git LFS implements the corresponding pointer/payload split for
Git by storing small pointer text in Git and large payloads on a separate
server.

Sources: [Perforce, workspace model](https://help.perforce.com/helix-core/quickstart/current/Content/quickstart/create-workspace.html),
[Perforce, game-engine binary typemap](https://help.perforce.com/helix-core/quickstart/current/Content/quickstart/admin-create-typemap.html), and
[Git LFS](https://git-lfs.com/).

### 4.5 What this means for DuckTyper

The common pattern is not “put a symlink in Git.” It is:

```text
stable logical identifier
  -> immutable catalog/version
  -> resolver
  -> persistent payload store
  -> optional fast local cache
  -> derived outputs kept separately
```

DuckTyper already owns most of the substrate. It needs to make source art a
first-class managed asset family and then close releases over it.

## 5. Proposed topology

### 5.1 One dedicated asset repository

Create one private `zeroemployeeorg/ducktyper-assets` repository. It owns:

- `catalog/asset-manifest.v1.json` — logical IDs, version, SHA-256, byte size,
  media type, role, brand scope, license/provenance, and payload locator;
- small review metadata and generated registries;
- immutable asset release tags; and
- large source payloads through a pluggable durable backend.

The first backend decision is intentionally a gate, not an implicit package
installation. Git LFS is compatible with this shape but is not installed on the
current host, and LFS alone does not provide the one-local-copy property if each
DuckTyper worktree checks out the asset repository. Whichever durable backend is
selected, DuckTyper worktrees never clone or checkout it independently.

### 5.2 One machine-local content-addressed payload store

Extend the existing vault without changing RULING-354's tier semantics:

```text
$SA_MEDIA_ROOT/
  source/
    asset-catalog/                 # the one asset-repo checkout
  store/
    asset-objects/sha256/aa/<hash> # authoritative local payload bytes
    asset-views/<manifest-hash>/   # immutable tree of links to objects
  cache/                           # disposable derived forms, unchanged
  renders/                         # outputs, unchanged
```

Objects are written atomically and addressed by SHA-256. Two names with the
same bytes share one object. A manifest view contains links, not copies. A
worktree contains one symlink from its expected asset root to the view selected
by its lock file.

### 5.3 One small lock in the engine repository

DuckTyper retains code-facing registries and adds `assets.lock.json`:

```json
{
  "schema": 1,
  "catalog_repo": "zeroemployeeorg/ducktyper-assets",
  "catalog_commit": "<40-hex>",
  "manifest_sha256": "<64-hex>",
  "asset_release": "assets/vX.Y.Z"
}
```

Registries refer to logical IDs such as
`asset://cast/quackster/pose/automation`, not relative physical paths. The
resolver receives the engine lock and returns a path only after validating the
manifest entry and object hash. Existing static imports can be preserved during
migration through the manifest view's compatibility tree; the final state may
use explicit resolver calls or a bundler resolver adapter, but there is only
one resolution contract.

### 5.4 Development projection algorithm

```text
asset materialize(engine_worktree):
  1. read and schema-validate assets.lock.json
  2. verify the asset catalog commit and manifest digest
  3. for each manifest entry:
       if object absent: fetch once into a temporary file
       verify byte count and SHA-256
       atomically rename into store/asset-objects
  4. build an immutable manifest view from links to verified objects
  5. atomically point this worktree's asset-root symlink at that view
  6. write a receipt containing engine SHA, catalog SHA, manifest SHA,
     view path, object count, total bytes, and verification result
```

Running the command twice is a no-op after verification. Two worktrees at the
same asset lock share one view. Two different asset releases share unchanged
objects by hash and create only new links plus changed payloads.

### 5.5 Production release closure

An engine tag is not releasable until its asset lock closes:

```text
release-asset-pack(engine_tag):
  1. checkout the annotated engine tag detached
  2. resolve the exact catalog commit from assets.lock.json
  3. materialize and hash-verify every required payload
  4. emit deterministic assets-<asset_release>.tar.zst
  5. emit asset-release-receipt.json and SHA256SUMS
  6. test extraction into an empty directory with no SA_MEDIA_ROOT links
  7. run a representative source-only render from extracted bytes
  8. publish source tar, asset pack, lock, receipt and checksums together
```

The local pinned production worktree may still use the shared read-only view to
avoid duplication. The published pack is the portable inclusion mechanism: a
fresh machine can reconstruct the exact release without access to mutable local
paths. “Included in the release” therefore means hash-closed and published
together, not copied into every source checkout.

## 6. Why the tempting alternatives are insufficient

| Alternative | Decision | Reason |
|---|---|---|
| Keep binary art in ordinary DuckTyper Git | Reject | Every worktree materializes it; current measured repeat is approximately 262.5 MiB per tree |
| A Git submodule in every DuckTyper worktree | Reject | It changes repository ownership but still creates a payload checkout per worktree |
| Git LFS alone | Insufficient alone | It moves payloads out of Git objects, but normal smudged worktrees still materialize files; use only as a durable backend behind one catalog checkout and shared store |
| Raw symlinks directly to mutable `SA_MEDIA_ROOT/source` | Reject as identity | Saves space but cannot prove which bytes a release used and permits midflight drift |
| Put source art in wipe-safe cache | Reject | Violates RULING-354; human-curated source is not regenerable |
| Bake source art back into every engine source tar | Reject | Restores the same duplication at the release layer and couples asset churn to code history |
| Rewrite current Git history now | Defer to separate destructive program | It may reclaim remote history size, but it is unnecessary to stop future worktree duplication and requires explicit backup/coordination |

## 7. Migration program, ordered to preserve behavior

### Packet A — census and manifest, no moves

1. Classify every entry under `packages/assets/src/assets` as canonical,
   generated, imported source, test fixture, or duplicate.
2. Hash every file and generate the v1 catalog plus a compatibility path map.
3. Assert the catalog is exhaustive and detect same-byte/different-name files.
4. Keep current imports untouched.

### Packet B — resolver and fail-closed view

1. Add the logical asset resolver beside the existing media-root resolver.
2. Add `asset materialize`, `asset doctor`, and `asset receipt` commands.
3. Build an immutable compatibility view matching current relative paths.
4. Prove a missing object, wrong size, wrong hash, unknown logical ID, mutable
   manifest, or view outside the selected manifest fails before rendering.

### Packet C — one-family pilot

Pilot one bounded family with high bytes and complete registry coverage: the
Quackster imported PNG/source family. Measure before/after file count and bytes,
render the same registry cases from the old checkout and the resolved view, and
require decoded-pixel identity plus operator eyes before widening.

### Packet D — full source-art migration

Move each cataloged payload to the dedicated asset repository and remove its
ordinary Git working-tree copy only after Packet C passes. Preserve code-facing
registry behavior through the compatibility view. No history rewrite.

### Packet E — release asset closure

Extend the release workflow and `release-current` predicate with the asset
conjunction in section 1. Produce and extract-test the deterministic asset pack.
Only a successor engine tag containing these bytes can attest; existing engine
tags remain immutable and honestly incomplete under the new predicate.

### Packet F — optional storage reclamation

After multiple releases prove the new pipeline, separately inventory whether a
history rewrite is worth its risk. It requires mirrors/backups, tag/PR impact
analysis, operator authorization, and a coordinated reclone. It is not an
implicit cleanup step.

## 8. Acceptance predicates

```text
ONE_COPY_DEVELOPMENT =
  zero_tracked_payloads_in_engine_worktree
  AND one_catalog_checkout_per_machine
  AND objects_addressed_by_verified_sha256
  AND worktree_projection_is_links_not_copies
  AND same_lock_two_worktrees_same_view
  AND different_locks_share_unchanged_objects

RELEASE_CLOSED =
  annotated_engine_tag
  AND origin_durable_engine_commit
  AND origin_durable_asset_catalog_commit
  AND manifest_digest_matches_engine_lock
  AND all_payload_hashes_match
  AND deterministic_asset_pack_published
  AND empty_machine_extraction_test_green
  AND release_receipt_published

BEHAVIOR_PRESERVED =
  registry_census_unchanged
  AND old_vs_resolved_render_decoded_pixels_identical
  AND brand_scope_mismatch_refuses
  AND missing_or_corrupt_payload_refuses
  AND operator_eyes_accept_pilot
```

The suite must include red controls for a changed payload under the same logical
ID, a manifest that declares the wrong size, a worktree pointed at the wrong
view, a release with an unavailable payload, and a ProfRod/zero-employee brand
scope crossover.

## 9. Principal recommendation

Adopt the **catalog + resolver + content-addressed store + immutable release
pack** architecture. It is the smallest design that satisfies both halves of
the Operator's request without creating a new half-door:

- development stores each source payload once per machine;
- worktrees link to immutable manifest views;
- code refers to stable logical identities;
- release identity includes exact asset identity;
- a fresh machine receives the actual asset bytes through a verified pack; and
- RULING-354's source/store/cache policies remain intact.

Do not start by moving files. Start with Packet A's exhaustive manifest and red
controls. The first deletion from the engine checkout is earned only after the
resolver can reproduce the old bytes and the first-family render proves the
pipe.
