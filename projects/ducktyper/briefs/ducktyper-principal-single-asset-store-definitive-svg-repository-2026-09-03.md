---
brief: ducktyper-principal-single-asset-store
n: 02
slug: definitive-svg-repository-and-raster-source-promotion
project: ducktyper
genre: brief
created: '2026-09-03'
updated: '2026-09-03'
status: ACTIVE
supersedes: ducktyper-principal-single-asset-store-release-closure-2026-09-03.md
prepared_by: 'Principal (DuckTyper)'
provenance: >-
  Operator decision and hard-byte recon at DuckTyper
  c3da054f18db8335d7c95bd5f67d5bc1300885af and org
  7782b20a2dd1d03b190798406163a52989d90619. Measurements were made on
  matormini-01 on 2026-09-03. This successor narrows brief 01's generic
  catalog/backend proposal: definitive image payloads are real SVG files in a
  dedicated versioned repository; raster sources remain in SA_Media. It moves
  no bytes, creates no repository, and makes no paid Recraft request.
---

# Principal brief: DuckTyper's definitive art is a versioned genuine-SVG repository

## 1. Decision and outcome

Create one private repository named `ducktyper-assets` for DuckTyper's
definitive image art. The repository versions the actual promoted SVG bytes,
not raster payloads, pointer files, or raster images hidden inside SVG
containers.

`SA_Media` remains the correct home for raster source inputs, paid generation
outputs, rejected candidates, caches, contact sheets, and other production
working material. It is not the definitive version history. A raster source
becomes definitive only after the existing Recraft pipeline vectorizes it, a
structural gate proves it is genuine vector data, Operator eyes approve the
rendered result, and the exact approved SVG is committed to `ducktyper-assets`.

The repository boundary is:

```text
SA_Media source raster
  -> source SHA-256
  -> Recraft vectorization cache
  -> untrusted staged SVG candidate
  -> genuine-vector structural gate
  -> rendered comparison and Operator approval
  -> exact promoted SVG in ducktyper-assets
  -> immutable asset tag and manifest
  -> DuckTyper assets.lock.json
  -> engine release asset pack
```

Brief 01's one-copy development projection and immutable release closure still
stand. This successor changes the authoritative payload: the catalog repository
stores pristine SVG bytes directly, while the local content-addressed view
deduplicates those bytes across DuckTyper worktrees.

## 2. Hard-byte ground

All source-art measurements below are from DuckTyper
`c3da054f18db8335d7c95bd5f67d5bc1300885af`.

| Measurement | Result |
|---|---:|
| Files named `.svg` under `packages/assets/src/assets` | 110 |
| `.svg` files containing `<image>` or a PNG/JPEG/WebP data URI | 107 |
| Total bytes across those 110 `.svg` files | 286,896,149 |
| Bytes in the 107 raster-wrapper `.svg` files | 286,893,466 |
| Direct raster files in the same tree | 2 PNG files, 7,320,849 bytes |
| Marker-clean `.svg` files | 3 files, 2,683 bytes total |
| Existing `zeroemployeeorg/ducktyper-assets` GitHub repository | not found |

The two direct raster files are:

- `profrod/profrod-stuff-himself-cookies.png` — 5,843,309 bytes;
- `profrod/profrod-flying-forward.png` — 1,477,540 bytes.

The three marker-clean SVGs are `props/signpost-backdrop.svg`,
`spike1placeholder/default.svg`, and `spike1placeholder/speaking.svg`. Marker
absence is not admission: each still has to pass the parsed structural gate.

The measured implication is decisive. Merely moving the current tree into a
new repository would call 107 raster containers “definitive SVG” and preserve
the defect almost byte for byte. The migration must classify and promote; it
must never bulk-copy by extension.

## 3. Existing implementation to reuse

DuckTyper already owns most of the expensive path:

- `recraftVectorizeAdapter.ts` calls Recraft's vectorization endpoint and reads
  the returned bytes;
- `verifyGenuineVector` counts real path elements and rejects embedded
  PNG/JPEG/WebP data URIs;
- `vectorizeCache.ts` keys results by SHA-256 of the source bytes, so the same
  source is not paid for twice;
- `stagingPath.ts` keeps candidates under
  `$SA_MEDIA_ROOT/cast-art-staging/.vectorize`, outside runtime asset
  resolution; and
- `proveVectorizationSample.ts` extracts raster bytes from two existing SVG
  wrappers, exercises the real provider, re-reads the staged output, proves a
  cache hit on the second run, and explicitly does not promote.

This machinery is extended, not reimplemented. The current validator is a good
provider-response check, but it is not yet sufficient as a repository admission
gate: it can miss ordinary `<image href="file.png">`, remote raster references,
`foreignObject`, active content, malformed XML, and some vector primitives that
are legal without a `<path>`.

## 4. Repository contract

### 4.1 Payload policy

`ducktyper-assets` may contain textual governance and tooling—README, licenses,
schemas, manifests, tests, and validation configuration—but every **image
payload** in the repository must be an admitted `.svg`. It contains no `.png`,
`.webp`, `.jpg`, `.jpeg`, GIF, TIFF, AVIF, PSD, or other raster/binary image.

The proposed tree is deliberately boring:

```text
assets/
  <brand>/
    cast/<character>/<pose>.svg
    props/<logical-id>.svg
    marks/<logical-id>.svg
manifest/asset-manifest.v1.json
schema/asset-manifest.v1.schema.json
tools/validate-assets.*
tests/
LICENSES/
README.md
```

Every manifest entry records logical ID, relative path, SVG SHA-256, byte size,
brand, role, source SHA-256, vectorizer/model identity, promotion timestamp,
Operator approval receipt, license/provenance, and the first asset release tag
that contains it. Paths are conveniences; logical ID plus digest is identity.

### 4.2 Genuine-SVG admission predicate

An image enters the repository only when all terms are true:

```text
ADMITTED_DEFINITIVE_SVG =
  extension_is_svg
  AND file_magic_is_xml_text_not_raster
  AND xml_parses
  AND document_root_is_svg
  AND contains_vector_geometry
  AND contains_no_image_element
  AND contains_no_data_image_uri
  AND contains_no_external_raster_href
  AND contains_no_foreignObject_or_canvas
  AND contains_no_script_or_event_handler
  AND contains_no_external_network_reference
  AND contains_no_unresolved_font_dependency
  AND manifest_digest_matches_bytes
  AND reviewed_render_receipt_matches_bytes
```

Allowed geometry includes `path`, `polygon`, `polyline`, `rect`, `circle`,
`ellipse`, and `line`. Definitions, groups, clipping paths, masks, gradients,
patterns made from vector geometry, and filters are allowed if all references
resolve within the same SVG and contain no raster payload.

Text in definitive illustration assets is outlined to vector geometry before
promotion. A live `<text>` element depends on fonts and layout engines and can
render differently across machines—the exact class exposed by the Studio font
release gate. Brand wordmarks remain their approved vector outlines. This rule
does not prevent DuckTyper from composing live editorial text at render time;
it prevents an illustration asset from smuggling a font dependency into its
definitive bytes.

The validator parses XML and walks the element and attribute graph. Regex may
provide a fast preflight, never the final proof. Planted controls include a real
PNG renamed `.svg`, base64 PNG and WebP wrappers, relative and HTTPS raster
`href` values, a `foreignObject`, malformed XML, script/event attributes, an
SVG with no geometry, and an external font reference. Each must refuse before
commit and before release packing.

### 4.3 What remains in SA_Media

Raster sources remain durable pipeline inputs under a named, inventoried source
tier, for example:

```text
$SA_MEDIA_ROOT/source/ducktyper-art/<brand>/<logical-id>/<source-sha>.<ext>
$SA_MEDIA_ROOT/cast-art-staging/.vectorize/<source-sha>.svg
$SA_MEDIA_ROOT/cast-art-staging/.vectorize/manifest.json
```

The source inventory records hash, format, byte size, origin, license, and
intended logical ID. Source files are never imported by the production renderer
and never enter the definitive repository or an engine release pack. Staging
remains untrusted and invisible to runtime resolution.

## 5. Promotion algorithm

Promotion is refuse-or-idempotent and is keyed by bytes:

1. Resolve one source from the SA_Media source inventory and verify its SHA-256.
2. If the legacy input is a raster-in-SVG wrapper, extract the raster payload
   and record both wrapper and extracted-source hashes.
3. Call the existing cached Recraft vectorizer. A cache hit performs no paid
   request.
4. Run the parsed genuine-SVG admission gate on the staged candidate.
5. Normalize only serialization known to be semantics-preserving; never
   auto-simplify paths or change art during promotion.
6. Render the candidate at production sizes and a mobile-small size beside the
   current source. Record candidate SHA-256 in the contact-sheet receipt.
7. Ask Operator eyes to approve or reject that exact digest. Approval of a
   render produced from different bytes is invalid.
8. On approval, copy the exact gated SVG into `ducktyper-assets`, add manifest
   provenance, and rerun the repository-wide admission and uniqueness gates.
9. Commit through review, then tag an immutable `assets/vX.Y.Z` release.
10. Update DuckTyper's `assets.lock.json` to the full asset-repository commit,
    asset tag, and manifest SHA-256.
11. Materialize one shared, hash-verified local view for all matching engine
    worktrees. No worktree checks out another full asset repository.
12. Package the locked real SVGs into the engine release asset pack and prove
    extraction plus hashes in an empty environment.

Two logical IDs with byte-identical art may share an object locally, but remain
separate manifest entries when their semantic roles differ. One logical ID may
not silently change bytes: it requires a reviewed commit and a new asset tag.

## 6. Migration sequence

### Packet A — repository and admission gate

Create the private repository, branch protection, manifest schema, parsed SVG
validator, pre-commit/CI gate, and planted negative fixtures. Seed no legacy
payload merely because its extension is `.svg`.

### Packet B — one paid pilot

Select one representative raster-wrapper character asset already covered by
the two-sample pipeline. Reuse its cached output if present and valid; otherwise
make one authorized Recraft request. Prove structural admission, render it at
production and mobile sizes, obtain Operator approval, promote the exact digest,
and tag the first asset release. A pilot rejection returns to staging; it does
not weaken the predicate.

### Packet C — engine lock and one-copy development view

Add `assets.lock.json`, the logical resolver, materialize/doctor commands, and
the immutable link view described in brief 01. Prove two clean DuckTyper
worktrees use one physical copy of the pilot SVG and refuse missing, corrupt,
wrong-manifest, and cross-brand objects.

### Packet D — immutable release closure

Extend `release-current`, source receipt, CI attestation, and release publisher
to require the asset tag, full commit, manifest digest, verified SVG payloads,
and deterministic portable asset pack. Prove a fresh extracted release renders
without SA_Media and contains no raster image payload.

### Packet E — measured catalog migration

Classify all 112 current image files before vectorizing anything. Promote in
small reviewed batches, preserving source hashes and approval receipts. Remove
legacy tracked payloads from DuckTyper only after every registry consumer has a
locked replacement and the old-versus-new render set has passed gates and
Operator eyes.

History reclamation remains a later, separately authorized destructive program.

## 7. Release identity

The production conjunction becomes:

```text
ProductionRelease =
  engine_annotated_tag
  AND engine_commit
  AND asset_annotated_tag
  AND asset_repository_commit
  AND asset_manifest_sha256
  AND every_definitive_svg_admitted_and_hash_verified
  AND portable_asset_pack_sha256
  AND source_and_asset_receipts_published
  AND release_attestation_green
```

Development resolves a symlinked immutable view for efficiency. Production
ships the locked SVG bytes in a portable pack. A mutable symlink, branch name,
latest tag, or local SA_Media path can satisfy none of these identity terms.

## 8. Non-goals and safety fences

- No bulk paid vectorization in the repository/bootstrap packet.
- No deletion, relocation, or history rewrite of current DuckTyper assets
  until locked replacements are accepted and released.
- No raster fallback inside `ducktyper-assets`, including disguised wrappers.
- No new vectorization provider or duplicate cache/promotion implementation.
- No Git LFS dependency: definitive SVGs are ordinary versioned Git files.
- No claim that the three marker-clean legacy files are genuine until they pass
  the parsed gate.
- No release dependency on SA_Media, a developer checkout, or network fetch at
  render time.

## 9. Acceptance gates

The program is complete only when:

1. the dedicated private repository exists with protected trunk and the
   genuine-SVG gate runs locally and in CI;
2. its full image-payload census contains only admitted SVGs and all planted
   raster/container/active-content controls refuse;
3. one real legacy raster-wrapper completes source → Recraft → staging →
   structural proof → Operator approval → exact-digest promotion;
4. two DuckTyper worktrees at the same asset lock resolve one physical payload
   view and contain no regular copy of the definitive asset tree;
5. DuckTyper refuses absent, corrupt, wrong-tag, wrong-manifest, and cross-brand
   asset states;
6. one immutable engine release includes and verifies the locked asset pack in
   a fresh environment with no SA_Media dependency;
7. the extracted pack contains genuine SVG only, and the approved pilot renders
   from it at production and mobile sizes; and
8. the 112-file legacy census has an explicit disposition per file: promoted,
   rejected/pending in SA_Media, or retired with provenance—never omitted by
   silence.

This is the smallest sequence that meets the Operator's actual invariant. A
repository created by copying extensions would be fast but false; a source
vault without versioned promoted SVGs would be durable but not definitive; and
a versioned SVG repository without an engine lock would still make releases
move midflight.
