---
sow: props
project: ducktyper
rev: a
n: 1
schema_rev: 16
created: 2026-07-24
updated: 2026-07-24
supersedes:
status: RULING-REQUESTED
lifecycle: DESIGN-MEMO
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: <the-props-stream-worktree — provision per BOOT block 1>
branch: <feat/props — set at provision>
last_host: ENG-UK-0006
last_head_sow_repo: b955b6f
last_head_work_repo: <read at provision>
issue_first: true
ledger:
  - claim: props-are-a-distinct-category-not-characters-not-bare-assets
    state: FINDING
    commit: b955b6f
    check: "none — DESIGN finding. A prop is a non-character rendered SURFACE (id + art + optional dataRegion). It has NO bible/voice/relationships/agent (character machinery) and is NOT a bare sprite (it may carry a data region + role). Confirmed against assetRegistry.ts which today has ASSETS (image chars) + VIDEO_ASSETS (video chars), keyed lookup + resolveAsset(id,variant) — props are a third table of the SAME shape."
  - claim: region-must-be-fractional-not-pixel-the-two-rasters-differ-in-size
    state: FINDING
    commit: b955b6f
    check: "tars-1x1.svg = 2048px PNG in a 750-viewBox square; zeppelin-1x1.svg = 2816px PNG in a 750-viewBox square. Different raster resolutions -> a pixel region is meaningless across props; dataRegion MUST be normalized fractions {x,y,w,h} of the prop's own box. Aspect ratios measured: tars 0.59 (vertical slot), zeppelin 2.24 (horizontal slot) — the vertical/horizontal information split, confirmed."
---

# CHARTER / DESIGN-MEMO — the `props` category and data-surface props (RULING-REQUESTED)

> **Created:** 2026-07-24 - **Status:** RULING-REQUESTED to MASTER. This is a design proposal a
> little Claude can BUILD from, but it opens two decisions above a stream's authority (create the
> `props` category; migrate existing SVG backdrops into it). Build the unambiguous parts; HOLD the
> two ruled parts until Master rules. ASCII-only (§2). Do NOT self-authorize the category.

## 0. FOR THE LITTLE CLAUDE PICKING THIS UP
Read CLAUDE.md (prepended) + BOOT-LITTLE-CLAUDE.md first. Provision your worktree (BOOT block 1).
Your DoD: a `props` category exists, TARS + zeppelin render with data in their declared region, and
the existing SVG backdrops have a home — BUT the category-creation and the backdrop-migration are
RULING-gated (see §6). Recon before build: grep the live assetRegistry.ts before trusting §3's
description of it (§3 the bytes at time of writing; the repo wins if they've drifted).

## 1. THE PROBLEM
The operator created in-universe data-display props: a retro TARS unit (vertical screen) and a
zeppelin (horizontal banner) — ways to present data inside the comic world. Question: how do we
render data onto them without hardcoded pixel coordinates, and where do these props live in the
code? They are NOT characters. There is also a PRE-EXISTING set of pure-SVG BACKDROP props
(Claude-generated) with no current formal home. TARS + zeppelin are the first RASTER props.

## 2. THE MODEL (art / region / data — three layers)
A data-surface prop is three composited layers:
  1. ART (bottom) — the prop image, unchanging. For TARS/zeppelin this is a raster PNG wrapped in
     an SVG shell (a single <image>, NO internal slots — confirmed, nothing to target inside).
  2. dataRegion (middle) — an INVISIBLE declared rectangle in NORMALIZED FRACTIONS {x,y,w,h} of the
     prop's own box. Declared ONCE, by eye, against a render. This is the "screen"/"banner".
  3. DATA (top) — the actual content (text, metrics, mini-chart) rendered INTO the region via normal
     layout, positioned RELATIVE to the region, never absolute pixels. The region's aspect ratio
     drives layout: tall region -> vertical stack (TARS); wide region -> horizontal row (zeppelin).
Because the region is fractional, data tracks the prop through any scale/reposition. The IR/beat
supplies WHAT to show; the prop supplies WHERE and in what frame (same seam as spoken-bubble
RULING-87: the beat says what, the surface says where).

## 3. WHERE THINGS LIVE (the proposed shape — grep assetRegistry.ts to confirm the seam)
As of writing, packages/comic-primitives/src/assetRegistry.ts holds:
  - ASSETS: Record<string,Record<string,string>>       (image characters -> sprite art)
  - VIDEO_ASSETS: Record<string,Record<string,string>> (video characters -> mp4 paths)
  - resolveAsset(id,variant), resolveVideoAsset(id,variant)
PROPOSAL — props are a THIRD table of the same shape, NOT a new mechanism:
  - content/definitions/props/<id>.yaml   — prop definitions (id, kind, role, art, orientation, dataRegion)
  - packages/assets/src/assets/props/<id>.svg — the art, beside existing sprite dirs
  - PROP_ASSETS + resolveProp(id) in assetRegistry.ts, beside ASSETS/VIDEO_ASSETS
  - a <Prop id=... data=.../> component in comic-primitives that: resolves {art,role,dataRegion} ->
    draws art -> if role=data-surface, renders data clipped to dataRegion.
HARD RULE (the partition discipline from RULING-86): props are NOT characters. Do NOT put them in
content/definitions/characters/ and do NOT let them into the character loader. One-meaning-per-id.

## 4. THE SVG-vs-RASTER QUESTION (answered: ONE category, format is a field)
The existing SVG backdrops and the new raster props live in the SAME category. Format (.svg vs
raster-in-svg) is an ATTRIBUTE of the `art` field, NOT a directory split. Reasons:
  - Both are displayable props: id + art + (maybe) dataRegion; both resolved by keyed lookup; both
    non-characters; both consumed by the same component. The ONLY difference is one field (art
    format) and one render branch (inline the svg vs <image> the raster) — a rendering detail, not
    a taxonomy.
  - Splitting svg-props/ and raster-props/ = two registries, two resolvers, two places a future
    stream looks, and NO home for a prop that is both (an svg frame with a raster texture). That is
    the two-sources-of-truth trap.
The REAL distinction to encode is ROLE, not format:
  - role: backdrop      — static scenery, displays nothing dynamic, NO dataRegion. (the existing SVG props)
  - role: data-surface  — has a dataRegion, shows live data. (TARS, zeppelin)
resolveProp returns dataRegion only for data-surfaces; the component branches on `role`
(draw-only vs draw-then-fill) and on art-extension (inline-svg vs image). One dir, one registry.

## 5. THE DATA REGIONS (provisional — FREEZE only after render-nudge)
Operator measured region corners via macOS screen capture (image at top-left). These are SCREEN
pixels, not image pixels, so the ASPECT is trustworthy but the OFFSETS are shifted by window
chrome/scale. Treat as a STARTING rectangle, then render the prop with the region drawn as a
VISIBLE DEBUG rect and nudge until it sits on the screen/banner, then FREEZE. (This is the
operator-eye-judgment verdict the doctrine already sanctions: check "none — human render verdict".)
  tars.yaml     (vertical):   provisional dataRegion { x: 0.51, y: 0.45, w: 0.36, h: 0.60 }  aspect 0.59
  zeppelin.yaml (horizontal): provisional dataRegion { x: 0.49, y: 0.71, w: 0.53, h: 0.24 }  aspect 2.24
Each prop yaml records the art SHA the region was frozen against (provenance, like stream-instruments
proven-at): if the art is re-exported at a different crop, the region needs re-eyeing.

Example prop definition:
  # content/definitions/props/tars.yaml
  id: tars
  kind: prop
  role: data-surface
  art: assets/props/tars.svg
  orientation: vertical
  dataRegion: { x: 0.51, y: 0.45, w: 0.36, h: 0.60 }   # PROVISIONAL — render-nudge then freeze
  region_frozen_against_art_sha: <fill after freeze>

## 6. WHAT IS RULING-GATED (do NOT self-authorize — HOLD these for Master)
  A. CREATING the `props` category (new content/definitions/props/ dir + PROP_ASSETS registry +
     <Prop> component + role enum). This adds a fleet concept; it is a Master ruling, not a stream act.
  B. MIGRATING the existing SVG backdrops into the new category. Touching artifacts a stream doesn't
     own = cross-scope; needs the ruling + a migration note so nothing is orphaned.
Build-safe WITHOUT the ruling (recon + a throwaway spike): confirm the assetRegistry seam by reading
its bytes; render TARS/zeppelin standalone with a debug region to FREEZE the two dataRegions (pure
measurement, commits nothing to the category). Everything that LANDS the category waits on the ruling.

## 7. WHAT THIS ASKS
MASTER: rule (A) create the `props` category with role: backdrop | data-surface, one registry, format
as a field not a dir-split; and (B) authorize migrating the existing SVG backdrops in (with a
migration note). Confirm props are a peer category to characters (one-meaning-per-id), not under them.

## 8. RESUME POINTER / BUILD ORDER (once ruled)
  1. Provision worktree; grep assetRegistry.ts to confirm the ASSETS/VIDEO_ASSETS seam (§3).
  2. Render TARS + zeppelin standalone with a visible debug dataRegion; nudge; FREEZE the two
     regions + record the art sha. (This is pure measurement — safe pre-ruling.)
  3. [ruled] content/definitions/props/ + tars.yaml + zeppelin.yaml + backdrop yamls.
  4. [ruled] PROP_ASSETS + resolveProp(id) in assetRegistry.ts, beside ASSETS/VIDEO_ASSETS.
  5. [ruled] <Prop> component: resolve -> draw art -> if data-surface, render data clipped to region.
  6. Wire ONE real data example onto TARS (vertical stack) and the zeppelin (horizontal row); render;
     operator eye-verdict is the DoD's perceptual half.
  7. gate green x2, ending on frames. File the SOW ledger with real shas.

## CHANNEL AUDIT
All decisions/findings/ruling-requests this session filed in this SOW: yes. Provisional regions are
FINDINGs (measurement), not SHIPPED claims — they freeze at render-nudge, not before.
