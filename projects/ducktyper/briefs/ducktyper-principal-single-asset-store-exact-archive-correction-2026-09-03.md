---
brief: ducktyper-principal-single-asset-store
n: 03
slug: exact-archive-census-correction
project: ducktyper
genre: brief
created: '2026-09-03'
updated: '2026-09-03'
status: ACTIVE
supersedes: ducktyper-principal-single-asset-store-definitive-svg-repository-2026-09-03.md
prepared_by: 'Principal (DuckTyper)'
provenance: >-
  Corrective hard-byte recon from an isolated git archive of DuckTyper
  c3da054f18db8335d7c95bd5f67d5bc1300885af, prompted by Sparring's exact-head
  review on org PR #396. Brief 02 is preserved as evidence of the invalid
  unmanaged-working-tree measurement. This correction makes no provider call,
  moves no asset, and changes no DuckTyper byte.
---

# Principal brief: exact-archive correction to the definitive SVG repository program

## 1. Correction

Brief 02's repository invariant stands: definitive DuckTyper image art belongs
as actual, pristine SVG bytes in a dedicated, versioned `ducktyper-assets`
repository; raster sources remain in SA_Media; immutable engine releases lock
and package an exact asset version.

Its migration census and pilot premise do not stand. I measured an unmanaged
working-tree view and attached the commit identity afterward. That produced two
false claims at the named commit: 110 SVGs instead of 159, and 107
raster-wrapper SVGs instead of zero marker-positive SVGs. The resulting “one
legacy raster-wrapper” pilot was grounded in a population that does not exist at
the pinned commit.

One correction to the correction also matters. Brief 02's two named PNGs were
real and correctly counted outside `quackster/imported/`. The additional 37
PNGs are not evidence that two was arithmetically wrong; they expose an unstated
scope boundary. This successor brings that subtree into the census explicitly.

## 2. Reproducible ground

The corrected measurement was made from an isolated archive, not any checkout:

```text
git archive c3da054f18db8335d7c95bd5f67d5bc1300885af \
  packages/assets/src/assets packages/cast-art-pipeline/src \
  | tar -x -C <fresh-temp-directory>
```

Every count below was then made only inside that extracted directory.

| Exact-archive measurement | Result |
|---|---:|
| SVG files | 159 |
| SVG bytes | 54,020,908 |
| SVGs matching case-insensitive `<image>` or PNG/JPEG/WebP data URI preflight | 0 |
| SVGs with at least one `path`, `polygon`, `polyline`, `rect`, `circle`, `ellipse`, or `line` marker | 159 |
| Direct raster files | 39 PNGs |
| Direct raster bytes | 217,444,453 |
| PNGs under `quackster/imported/` | 37 files, 210,123,604 bytes |
| Raster files outside `quackster/imported/` | 2 files, 7,320,849 bytes |
| Other files in the image tree | 2 JSON manifests |

The two outside-import PNGs remain:

- `profrod/profrod-stuff-himself-cookies.png` — 5,843,309 bytes;
- `profrod/profrod-flying-forward.png` — 1,477,540 bytes.

The complete current image population is therefore 198 payload files: 159 SVG
candidates and 39 raster sources/intermediates. The two JSON files describe the
Quackster import/vectorization pipeline and belong to provenance, not the image
payload count.

These are preflight facts, not final admission. Zero cheap raster markers does
not prove that all 159 SVGs are safe, portable, self-contained, or pristine.
The parsed admission predicate from brief 02 remains necessary.

## 3. What had already happened

The exact archive shows that substantial vector recovery predates this program.
The two historical sample assets are now genuine SVG candidates, and the
historical proof script explicitly says so: it calls
`inspectVectorizationSourceWrapper`, which must refuse those already-promoted
SVGs before any provider call. That is a useful safety property and contradicts
brief 02's proposal to treat those samples as live wrappers.

The Quackster `vector-manifest.json` records a completed paid pipeline over 37
planned raster sources: 72 provider calls, 720 credits, final vector hashes,
path counts, and `containsEmbeddedRaster: false`. The neighboring import
manifest records original source hashes and the 37 processed PNG outputs.
Those records are evidence that raster sources and promoted vector candidates
already have distinct roles, even though the raster working files still sit in
the DuckTyper repository.

The repository program is therefore not primarily “vectorize 107 wrappers.” It
is:

1. validate and version the 159 existing SVG candidates as the initial
   definitive corpus;
2. move the 39 raster sources/intermediates to the durable SA_Media source tier
   only after their provenance and consumers are reconciled;
3. vectorize only a raster source proven to lack an approved definitive SVG;
4. lock the admitted corpus into development views and immutable releases; and
5. remove repeated tracked payloads only after the replacement path is proven.

## 4. Corrected scope boundary

### 4.1 Definitive candidates

All 159 SVG files are candidates for `ducktyper-assets`. None enters by
extension or preflight grep. Each must pass the parsed repository predicate:
valid SVG XML, vector geometry, no image/raster embedding, no active or external
content, no unresolved font dependency, manifest hash identity, and a matching
review/provenance receipt.

### 4.2 Raster sources and intermediates

All 39 PNGs are in migration scope but out of the definitive repository:

- the 37 `quackster/imported` PNGs are classified as paid pipeline
  sources/intermediates with existing manifests;
- the two ProfRod PNGs require consumer and definitive-counterpart tracing; and
- every raster byte moves to SA_Media only through hash-verified copy,
  independent readback, and consumer replacement—never deletion-first.

If a PNG has an admitted SVG counterpart, no new Recraft request is made. If it
does not, it becomes a separately authorized vectorization candidate. The
existing source-hash cache is checked before any paid call.

### 4.3 Provenance metadata

The two Quackster JSON manifests are preserved as migration evidence. Their
machine-local absolute paths must be normalized into durable logical references
or source digests before entering the new repository's provenance manifest; a
path under one operator's home directory is evidence of where a run happened,
not portable asset identity.

## 5. Corrected packets

### Packet A — bootstrap and parsed census

Create the private `ducktyper-assets` repository, its protected trunk,
manifest schema, parsed genuine-SVG gate, planted refusals, and a deterministic
census tool. Run the tool over the 159 candidates and publish an explicit
admit/refuse table. A refusal remains in DuckTyper until its replacement is
accepted; it is never silently omitted.

### Packet B — existing-SVG migration pilot

Select one already-vectorized, high-use SVG with existing source/provenance
evidence. Promote its exact admitted bytes into `ducktyper-assets`, tag an asset
release, lock DuckTyper to it, and prove rendering from one shared local view and
one portable release pack. This pilot makes zero provider calls. Its purpose is
to prove repository, resolver, and release identity—not vectorization quality.

### Packet C — raster disposition and conditional vectorization

Build a 39-row table linking each PNG to consumers, source hashes, existing
vector hashes if any, and disposition. Copy verified raster sources to SA_Media.
For any row lacking an accepted definitive vector, file a bounded Recraft
candidate packet; check the cache first; bind Operator approval to the output
digest; promote only after structural and perceptual gates.

### Packet D — corpus migration

Migrate the remaining admitted SVGs in reviewed batches. Preserve logical IDs,
brand roles, licenses, source hashes, and review receipts. Replace registry
imports through the locked logical resolver. Prove two worktrees share payload
objects and that old and new resolution produce the intended renders.

### Packet E — immutable release closure

Require the asset tag, full asset commit, manifest digest, every SVG digest, and
portable pack digest in `release-current`, CI attestation, and the published
release receipt. A fresh extracted engine release must render without SA_Media,
the asset-repository checkout, or network access.

### Packet F — tracked-payload removal

Only after Packets A–E are green and Operator-eyed, remove the 159 SVG and 39
PNG payloads from the DuckTyper repository. History reclamation remains a
separate destructive decision.

## 6. Corrected acceptance gates

The program is complete only when:

1. the exact-archive classifier reproduces 159 SVG, 39 PNG, and two provenance
   JSON files at `c3da054f`;
2. all 159 SVG candidates have a parsed admit/refuse disposition and no admitted
   payload trips any raster, external-content, active-content, font, or XML
   control;
3. one existing SVG completes exact-byte repository promotion, immutable asset
   tagging, engine locking, shared-view resolution, and portable release packing
   without a provider call;
4. all 39 PNGs have source hash, consumer, counterpart, and disposition fields;
   the 37 Quackster rows reconcile against both existing manifests;
5. no Recraft request occurs for a raster whose source hash already maps to an
   admitted or cached vector;
6. conditional new vectorization, if needed, is separately authorized and binds
   Operator approval to the exact candidate digest;
7. two clean DuckTyper worktrees at one lock use one physical asset view;
8. a fresh immutable engine release includes and verifies the locked SVG pack
   without SA_Media or network access; and
9. tracked payload removal happens only after every consumer resolves its
   accepted locked replacement.

## 7. Banked process law

Commit identity must be part of the measurement instrument, not metadata added
after observation. For a tree census used to authorize migration, acceptable
grounds are an isolated `git archive`, detached clean worktree, or direct Git
object traversal. An unmanaged working directory can diagnose its own current
bytes, but it cannot substantiate a claim about a named commit.

The correction reduces expected paid work and increases confidence in the
existing recovery effort. It does not weaken the Operator's central decision:
SA_Media keeps raster sources; `ducktyper-assets` versions only admitted,
pristine SVG image payloads; releases close over exact asset bytes.
