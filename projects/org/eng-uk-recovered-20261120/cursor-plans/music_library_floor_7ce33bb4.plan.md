---
name: Music library floor
overview: Elevate Vault → Music from a thin make-button + accept/reject list into a Pixar-grade music library floor (Prep · Tag · Review · Library) that faces the existing make/file contracts—never reimplementing extract/prep/tag—and wire `make:music-*` in the capability census to `vault`.
todos:
  - id: ops-api
    content: "Extend music vault ops + Hono APIs: prep/library/failures/credits/pending-patch; fix hasPrep status"
    status: completed
  - id: music-floor
    content: Build MusicFloor stage rail + Prep/Tag/Review/Library stages with StudioAudioTransport
    status: completed
  - id: review-room
    content: "Listening room: SplitPane queue, keyboard Y/N/S, pre-accept mood/intensity edit"
    status: completed
  - id: capabilities
    content: Map make:music-* (and link-music) to studioSurface vault; regenerate census; palette deep links
    status: completed
  - id: tests
    content: Pin ops contracts (patch, credits, status) in studio-web music-review-ops tests
    status: completed
isProject: false
---

# Music library floor (Vault → Music)

## Current gap

[`Vault.tsx`](apps/studio-web/src/app/routes/Vault.tsx) already shells `music-extract` / `music-prep` / `music-tag` / `link-music` and accept/reject via [`music-review-ops.mjs`](scripts/lib/music-review-ops.mjs). That is Wave 1 coverage, not a music library.

What’s missing for prep / tag / review / library ops:

- No visibility into `prep.json`, pack distribution, or credit gaps (the real human work of `music-prep`)
- No tag progress / `tag-failures.json` surface while `music-tag` runs
- Review is a flat scroll list with native `<audio controls>` — not a listening room
- No browser for approved `manifest.json` (usage, moods, listen from `library/`)
- `make:music-*` still read **UNWIRED** in Library → Capabilities because [`generate-capabilities.mjs`](scripts/generate-capabilities.mjs) only maps `OPS_TARGETS` → `ops`; vault wiring lives on duplicate `vault-tool:*` rows
- Status bug: `hasPrep` checks `manifest-pending.json`, not `prep.json` ([`vault.ts`](apps/studio-web/src/server/vault.ts) ~311)

Iron rule (RULING-116): studio faces certified make/file contracts. Extract/prep/tag stay `runMakeTarget`; accept/reject stay shared ops; UI adds **read/inspect + credit write + review ergonomics**.

```mermaid
flowchart LR
  raw["raw/"] --> extract["make music-extract"]
  extract --> prep["make music-prep"]
  credits["credits/*.yaml"] --> prep
  prep --> prepJson["prep.json"]
  prepJson --> tag["make music-tag"]
  tag --> pending["manifest-pending.json"]
  pending --> review["Vault Review room"]
  review --> library["library/ + manifest.json"]
```

## Target UX

Stay on [`/vault`](apps/studio-web/src/app/routes/Vault.tsx) (Music | SFX). Replace the stacked “Readiness / Pipeline / Review queue” cards with a **full-height Music floor**:

**URL:** `/vault?tab=music&stage=prep|tag|review|library`

**Default stage** (when `stage` omitted): pending > 0 → `review`; else prep exists and pending empty → `tag` if untagged remain, else `library`; else `prep`.

### Stage rail (always visible)

Horizontal stepper with live counts from enriched vault status:

| Stage | Count signal | Primary action |
|-------|--------------|----------------|
| Prep | candidates / missing credits | Run extract → prep |
| Tag | tagged / remaining / failures | Run `music-tag` |
| Review | pending | Listening room |
| Library | manifest tracks | Browse + `link-music` |

Readiness chips (`SA_MEDIA_ROOT`, `NEBIUS_API_KEY`) sit in the rail, not a separate panel.

### 1. Prep — credit join station

- Table of `prep.json` rows: title, artist source, packId, duration, BPM, credit status
- Filters: missing credit, unknown artist, pack
- Pack distribution summary (from prep data / summary)
- **Credit editor:** create/update `credits/<packId>.yaml` (id, author, license, sourceUrl, aliases) then re-run `music-prep`
- Empty / missing-extracted states that point at extract → prep

### 2. Tag — LLM progress

- Progress: prep count vs pending count vs failures
- List `tag-failures.json` with error text; clear path to re-run (idempotent skip of already-tagged)
- Disable Tag when `NEBIUS_API_KEY` missing; show active run via existing runs/toast pattern after `runMakeTarget`
- Poll vault status while a music-tag run is active (invalidate `["vault"]`)

### 3. Review — listening room (replaces CLI `y/n/s/q`)

SplitPane layout:

- **Left rail:** remaining queue (compact), current highlighted
- **Main:** focused track — title/artist/album, moods, intensity, LLM reasoning, credit, custom transport (space play/pause; optional simple AnalyserNode level meter — no waveform library)
- **Actions:** Accept / Reject / Skip with keyboard `Y` / `N` / `S` (and `←`/`→` for skip nav)
- **Pre-accept tag fix:** edit moods (from `@sa/music` `MUSIC_MOODS`) + intensity before accept — patch pending entry via new shared op so bad LLM tags don’t enter the library

Same file mutations as today (`acceptTrack` / `rejectTrack`).

### 4. Library — approved catalog

- Search + filter by mood / intensity / artist
- Columns: title, moods, intensity, duration, uses, last episode, license
- Preview from `/api/media/music/library/...`
- `link-music` control; show manifest count / lastReviewedAt
- Read-only for v1 (no remove-from-library unless we later add an ops delete)

### Command palette

Add entries: Music Prep / Tag / Review / Library → deep links with `stage=`.

## Backend / shared ops

Extend [`apps/studio-web/src/server/vault.ts`](apps/studio-web/src/server/vault.ts) + [`shared/api.ts`](apps/studio-web/src/shared/api.ts) + [`app/lib/api.ts`](apps/studio-web/src/app/lib/api.ts):

| Endpoint | Role |
|----------|------|
| `GET /api/vault` | Fix `hasPrep` → `prep.json`; add `prepCount`, `taggedCount`, `failureCount`, `untaggedCount`, `hasCredits` |
| `GET /api/vault/music/prep` | `prep.json` candidates |
| `GET /api/vault/music/library` | `manifest.json` tracks (+ library stream URLs) |
| `GET /api/vault/music/failures` | `tag-failures.json` |
| `GET/PUT /api/vault/music/credits/:packId` | Read/write credit YAML under `music/credits/` |
| `PATCH /api/vault/music/pending/:filename` | Moods/intensity patch before accept |
| Existing accept/reject/pending | Unchanged contract |

Prefer extending [`scripts/lib/music-review-ops.mjs`](scripts/lib/music-review-ops.mjs) (or a sibling `music-vault-ops.mjs` imported by vault + tests) for reads/credit write/pending patch — keep CLI and UI byte-identical on accept/reject.

Serve library audio the same way raw is served today (`/api/media/music/...`).

## UI structure

Split the Music tab out of the monolithic Vault route:

- [`apps/studio-web/src/app/routes/Vault.tsx`](apps/studio-web/src/app/routes/Vault.tsx) — shell + Music/SFX tabs
- `components/vault/MusicFloor.tsx` — stage rail + stage switch
- `MusicPrepStage.tsx`, `MusicTagStage.tsx`, `MusicReviewRoom.tsx`, `MusicLibraryBrowser.tsx`
- `StudioAudioTransport.tsx` — shared player for review + library + SFX later
- Keep SFX tab behavior as-is (minor polish only if transport is shared)

Preserve studio design tokens (`sa.*`, `Panel`, `Badge`, `SplitPane`); avoid dashboard clutter — each stage has one job.

## Capabilities census

In [`scripts/generate-capabilities.mjs`](scripts/generate-capabilities.mjs), map make targets `music-extract`, `music-prep`, `music-tag`, `music-review`, `link-music` → `studioSurface: "vault"` (same pattern as `OPS_TARGETS` → `ops`). Regenerate with `make capabilities` so Library no longer shows those `make:*` rows as UNWIRED. Keep `vault-tool:*` rows (redundant but already part of census).

Optional small UX: Capabilities rows with `studioSurface` become links to `/vault` (or stage-specific for music).

## Tests

- Extend [`apps/studio-web/tests/music-review-ops.test.ts`](apps/studio-web/tests/music-review-ops.test.ts): pending patch, credit write round-trip, prep/library loaders
- Fix/assert vault status `hasPrep` against `prep.json`
- No change to Nebius/tagger scripts beyond reading their outputs

## Out of scope (deliberate)

- Reimplementing prep filters or Nebius tagging in the server
- Waveform editors / DAW features
- Removing tracks from the approved library
- New top-level `/music` nav item (Vault remains the surface named by the census)
