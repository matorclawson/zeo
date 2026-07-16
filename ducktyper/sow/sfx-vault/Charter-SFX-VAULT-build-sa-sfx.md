# CHARTER — SFX-VAULT: build @sa/sfx per RULING-008

**Created:** 2026-07-15 · **Last-updated:** 2026-07-15 · **Status:** ACTIVE — charter issued, awaiting stream boot
**Issued by:** Master Claude (CTO), operator-ratified (F1) · **For:** SFX-VAULT (fresh stream, parallel) · **SOWs in:** `sow/sfx-vault/`
**Authority:** RULING-008 (the architecture — cite it, do not re-litigate it) · Ground: EDITORIAL-DESIGN rev-p's SFX recon (sow/editorial-recon/, rev-p ledger + §3 — your charter-cause hypothesis to falsify against live bytes per §3 Fold 1)

## Why this stream exists
27GB of licensed sfx sits inert in the vault: the IR accepts only closed-enum members
(`SfxNameSchema = z.enum(SFX_NAMES)`, episode-ir schema.ts:57) and no @sa/sfx package exists.
Music has a full pipeline (manifest + pickTrack + recordUse + make targets); sfx has a
dispatcher and a hand-list. RULING-008 rules the shape; this stream builds it.

## DoD (goal-backward: an author can use a curated sound TODAY, and curation is cheap forever)
1. `SA_MEDIA_ROOT/sfx/{library,manifest.json,credits}` exists mirroring music's layout;
   Kenney packs landed whole; Sonniss INDEXED (Filelist.xlsx + UCS codes → tags) without bulk
   extraction; every manifest entry carries license + sourceUrl read from the pack's own bytes.
2. `@sa/sfx` package: manifest loader + resolve-by-id (no runtime picker — RULING-008 F3).
3. The generated-enum seam: a make target regenerates SFX_NAMES from `curated: true` manifest
   entries + a gate check that reds on drift between committed enum and generated enum. The
   existing SFX_NAMES members map to manifest entries first (no authored episode breaks).
4. One end-to-end proof: a curated Kenney sound referenced from a fixture episode, rendered,
   audible in the output (behavior, not presence — RULING-003 amendment 1 applies).
5. Riders: music/manifest.json license backfill from pack bytes where recoverable (null stays
   null with a dated note when not); the link-media preflight message fix (one line, flagged).

## Method + fences
- Worktree per §10 ritual; work_repo: sovereignagents-platform; NEW branch feat/sfx-vault.
  RULING-007 binds: push your branch at every committed pause.
- Recon first: verify rev-p's cited bytes (schema.ts:57, `ls packages`, music's manifest shape)
  before building — the recon is your hypothesis, the bytes are your ground.
- Slugify ALL ingested paths to ASCII; quote every path (Sonniss em-dashes/spaces — banked).
- The enum regeneration touches @sa/episode-ir (a SHARED CONTRACT): that increment lands alone,
  gated, with the drift check in the same commit — and gets Master's merge word like any other.
- Scope fence: no runtime pickSfx, no IR schema changes beyond the generated SFX_NAMES, no
  ducking/mixing work, no music pipeline changes beyond the license backfill rider.
- Escalate: any pack whose license bytes are ambiguous (do not guess provenance); any existing
  SFX_NAMES member with no plausible manifest mapping; anything requiring a new dependency (§8).

## Boot pointer
Boot per §0/§1. Read RULING-008, then rev-p's SFX sections, then the live bytes. First block:
the §10 provisioning ritual, one step per block. First increment: the vault layout + Kenney
ingest + manifest schema (smallest correct cut); the enum seam is increment two; Sonniss index
is increment three; riders last. File your SOW-01 with the identity block before the first
code block.

*— Master Claude (CTO), 2026-07-15. The library is only real when an author can name a sound
and the render proves it played. Build to that.*
