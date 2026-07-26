---
sow: animated-variants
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
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/worktrees/assets
branch: feat/asset-additions
last_host: ENG-UK-0006
last_head_sow_repo: 8c56bf7
last_head_work_repo: dedd4810
issue_first: true
ledger:
  - claim: animation-is-three-classes-not-one
    state: FINDING
    commit: ducktyper@dedd4810
    check: "none — DESIGN finding. (1) frame-sequence: N whole stills cycle (rope-jump, 5 frames exist). (2) region-overlay: base + animated sub-region (blink). (3) transform: rotate/move a sub-element (helix). Confirmed classes 2+3 need targetable sub-elements."
  - claim: current-art-supports-ONLY-class-1
    state: FINDING
    commit: ducktyper@dedd4810
    check: "DT-ANIM-STRUCTURE-RECON-70: helicopter-hat + face-excited svgs are WRAPPED RASTERS (<image> data:image/png, 0 <path>, only auto clip-path ids) — no helix/eyes to target. rope-jump-00..04 are 5 separate whole stills (2.7-3.6MB each). Class 1 buildable now; 2+3 blocked on the raster->svg + Recraft pipeline (separate project)."
---

# ANIMATED-VARIANTS SOW-1 — build frame-sequence (class 1) now; record the taxonomy (RULING-REQUESTED)

> **Created:** 2026-07-24 - **Status:** RULING-REQUESTED to MASTER. Builds ONLY class 1 (frame
> sequence) against art that EXISTS (rope-jump's 5 stills). Classes 2 (region-overlay/blink) and 3
> (transform/helix) are RECORDED in the taxonomy but NOT built — the current art is wrapped rasters
> with no targetable sub-elements, and layered art comes from a separate raster->svg + Recraft
> pipeline project. Do NOT build 2 or 3 against today's rasters. ASCII-only.

## 0. FOR THE LITTLE CLAUDE
Read CLAUDE.md + BOOT-LITTLE-CLAUDE.md. The worktree is the OPEN assets worktree (dedd4810). Your
DoD: the rope-jump variant plays its 5-frame loop in the render, driven by a schema that expresses
"this variant is animated" — WITHOUT breaking the 60 static variants. Recon before build: the
schema shape is RULING-gated (§4); confirm the ruling landed before changing the value type.

## 1. THE TAXONOMY (recorded; only class 1 is built now)
Three animation classes, three mechanisms — do not collapse them:
  1. FRAME-SEQUENCE (cel): N whole stills cycle. Art = N separate SVG files. Ex: rope-jump (5).
     >>> BUILDABLE NOW — art exists. THIS SOW builds this.
  2. REGION-OVERLAY: static base + a small sub-region that animates (blink, mouth). Needs the base
     and the region as SEPARATE layers. BLOCKED: current art is flat rasters. Future pipeline.
  3. TRANSFORM: one sub-element rotates/translates (helix spin) via CSS/SMIL transform. Needs the
     sub-element as a targetable node. BLOCKED: current art is flat rasters. Future pipeline.
Classes 2+3 are recorded so the schema (§4) leaves room; they are NOT this SOW's work and MUST NOT
be built against the current wrapped-raster art (DT-ANIM-STRUCTURE-RECON-70 proved no sub-elements).

## 2. THE CONCRETE CASE (ground — build against this, not a hypothesis)
rope-jump: 5 stills on disk, profrod-rope-jump-00.svg .. -04.svg (2.7-3.6MB each, verified present
+ committed in dedd4810). Today the "rope-jump" key falls back to default.svg (static) — the frames
exist but nothing cycles them. The DoD is: rope-jump plays 00->01->02->03->04->00... looping.

## 3. THE PROBLEM THIS SOLVES
PROFROD_ASSETS is typed { [K in ProfRodVariant]: string } — ONE variant -> ONE string. An animated
variant is N strings + timing (fps, loop mode). It cannot be expressed in a string-valued map without
growing the type. That type-growth is the design decision this SOW escalates.

## 4. THE SCHEMA FORK (RULING-REQUESTED — do not self-authorize)
Two clean options for expressing "this variant is animated":
  A. PARALLEL MAP: keep PROFROD_ASSETS {[K]:string} for statics; add
     PROFROD_ANIMATIONS: {[K]: {frames: string[], fps: number, loop: 'forward'|'pingpong'}}.
     A variant lives in ONE map. Pro: non-breaking, statics untouched. Con: two lookup points;
     resolver must check both.
  B. TAGGED-UNION VALUE (Master lean): PROFROD_ASSETS: {[K]: string | AnimatedVariant} where
     AnimatedVariant = {frames: string[], fps, loop}. One map, one lookup; resolver/component
     branches on typeof value === 'string'. Pro: one source of truth; the taxonomy extends
     cleanly (string=static, {frames}=sequence, later {base,overlay}=region, {el,transform}=spin).
     Con: touches the value type every consumer reads (but the branch is a 1-liner: string -> <img>,
     object -> <AnimatedPose>).
MASTER LEAN: B — one lookup point, and classes 2+3 slot in as new union members later without a
second parallel map each. But this is an architecture decision above a stream; RULE it.

## 5. BUILD (once ruled — scoped to class 1)
  1. [ruled] Grow the value type per §4 (A or B). Add AnimatedVariant type to ProfRodTypes.ts.
  2. Wire rope-jump: import the 5 frames (currently commented out in ProfRodRegistry.ts), set
     rope-jump -> {frames:[00,01,02,03,04], fps: (pick by render verdict, ~8-12), loop:'forward'}.
     Remove the _todoProfRodFallback for rope-jump.
  3. The render component: if value is a string -> render one <img> (unchanged path, all 60 statics).
     If value is AnimatedVariant -> cycle frames at fps (Remotion: useCurrentFrame % frames.length,
     or interpolate). Renderer stays dumb: it reads the schema, it does not decide timing.
  4. The variant GUARD / KNOWN_VARIANTS derives from PROFROD_POSES (already does) — rope-jump is
     already an authorable pose, so no new authorable surface; only its RESOLUTION changes.
  5. VERDICT: render rope-jump; operator eyes on the loop (does it read as jumping, is fps right?).
     fps is a TASTE call — check: "none — operator render verdict on the loop cadence". Freeze fps
     by render, like the props dataRegion.
  6. gate green x2; the 60 statics MUST still render (regression check — the type grew under them).

## 6. WHAT THIS SOW DOES NOT DO
- Does NOT build region-overlay (class 2) or transform (class 3) — blocked on layered art.
- Does NOT touch the raster->svg / Recraft / loopy-louie pipeline (separate project).
- Does NOT add new authorable poses — rope-jump already exists; only its resolution becomes animated.

## 7. WHAT THIS ASKS
MASTER: rule the schema shape (§4 A or B) for expressing an animated variant, so class 1 builds on a
ruled contract that classes 2+3 can extend later. Confirm the renderer-stays-dumb principle
(schema drives timing, per RULING-053 §2 lineage) holds for animation.

## CHANNEL AUDIT
All decisions/findings/ruling-requests filed here: yes. fps is a render-frozen taste value, recorded
as a FINDING at freeze, not a SHIPPED claim before the render verdict.
