---
ruling: "107"
title: "THE MUSIC LIBRARY IS MEASURED, NOT LABELLED - RULING-096's sidecar doctrine extends one seam over: 95 tracks sit on disk and 15 hand-written keys point at a different tree entirely, so a generated music-sidecar.generated.json carries every MEASURABLE field per track (duration, peak/mean dBFS, tempo, key, spectral centroid, head/tail silence) while mood stays OPTIONAL and HUMAN-ONLY; acquisition becomes drop-and-generate with no labelling step, and selection reads the sidecar instead of writing a rotation cursor into the compiled IR"
authority: operator
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: "operator directive 2026-08-03, session record: 'I never have time to label all of them and this is very inefficient'"
created: 2026-08-03
updated: 2026-08-03
landing_commit: self
binds: [music-sidecar]
genre: ruling
conformance: "the implementing stream's first SOW records the generated entry count and the operator's ear verdict on one selection made WITHOUT a mood field"
---
# RULING-107 — the music library is measured, not labelled

## 1 — WHAT IS TRUE ON DISK TODAY (measured, DT-MUSIC-SIZE-521 / DT-MUSIC-BYTES-522)
- **95 audio files exist** under `$SA_MEDIA_ROOT/music/` — 89 in `raw/`, 6 in `library/`. **Nothing
  is missing.** This is a wiring problem, not an acquisition problem.
- **71 are tagged and PENDING** in `manifest-pending.json`, carrying `moods`, `intensity` and
  `reasoning` — an LLM's mood guess with its justification. **Generated 2026-05-13. Nearly three
  months pending.**
- **15 keys are wired** in `BGM_LIBRARY` (`packages/voice/src/registries/index.ts:44`), a
  hand-written `Record<string, BgmBundle>` pointing at **`audio/bgm/*.mp3` — a synthesized tree,
  not the vault library.**

**So the pipeline stalled between tagging and landing, and the operator has been the bottleneck by
design.** The stated cost: *"I never have time to label all of them and this is very inefficient."*

## 2 — THIS IS THE SFX SEAM, ONE LAYER OVER
`SFX-VAULT` went from 12 hand-written ids to **590 measured entries with a drift gate**, and the
per-sound operator cost went to zero. `BGM_LIBRARY` is `SfxTrack`'s twin: hand-written, pointing at
a synthesized tree, with a real library beside it that nothing can reach. `SFX-VAULT SOW-22` ledger
4 already named both as legs of one three-way sync.

**RULING-096 §3b is the governing precedent and it extends without amendment:** *a field belongs
only if a script can recompute it FROM THE BYTES.*

## 3 — THE FIELDS, SPLIT BY WHO CAN KNOW THEM
**MEASURED (a script computes these; no human, no model):** `durationSec` · `peakDb` / `meanDb`
(ffmpeg `volumedetect`, proven deterministic for sfx and therefore drift-gateable) · `tempoBpm` ·
`key` · `spectralCentroid` (the bright/dark axis) · `headSilenceMs` / `tailSilenceMs` (where a bed
can start and stop cleanly) · `loopCandidate`.

**MANIFEST-DERIVED (already present, PRESERVED not regenerated):** `filename` · `artist` · `album` ·
`year` · `genre` · `packId` · `credit`. **The 71 tagged entries carry real attribution and it is
not thrown away** — re-deriving credit from bytes is impossible and re-tagging is the cost this
ruling exists to remove.

**HUMAN-ONLY, OPTIONAL, AND NEVER MODEL-ASSIGNED:** `mood`. **A track with no mood is fully
usable.** The operator vetoes; the operator does not label.

## 4 — WHY `mood`-BY-MODEL IS DROPPED, AND THE PRECEDENT THAT DECIDES IT
`manifest-pending.json` carries a `reasoning` field — a model explaining its mood guess. **That is
`single_shot_needs_sequence` in a different costume.** SFX-VAULT built that flag, measured it at
**88% spill** (128 of 590 fired, 113 non-footstep), and DROPPED it rather than tuning, because *"the
flag measured a numbered sibling group and NAMED it a compositional conclusion."*

**`mood` names a conclusion the audio only suggests.** `spectralCentroid` and `tempoBpm` are what
the bytes actually say; "contemplative" is a verdict. A field that asserts more than it measured is
worse than an absent field, because it looks measured.

**The 71 existing mood tags are KEPT as human-reviewable hints, flagged `moodSource: model`** — not
deleted (append-don't-revert), not trusted, and never regenerated.

## 5 — SELECTION READS THE SIDECAR, AND STOPS MUTATING THE IR
`RULING-105` §5 found the music-bed rotation cursor (`@sa/music` `pickTrack`/`recordUse`) writes
into the compiled IR, **moving its sha on fields unrelated to content** — which breaks the
byte-identity provenance `RULING-082` and `RULING-099` §5 both rest on.

**RULED: selection is a QUERY over the sidecar, and writes nothing into the compiled record.** A
query looks like *"instrumental, 90–110 bpm, dark, over two minutes, clean head"* and returns
candidates. If rotation state must persist, it lives beside the sidecar, never inside an IR.

## 6 — ACQUISITION BECOMES DROP-AND-GENERATE
`make music-sidecar` — drop files into the vault, run it, they are usable. **No labelling step
between a download and a usable track.** Beside `make sfx-sidecar` and `make sfx-sidecar-check`,
with the same two properties that made those work: the generated artifact is COMMITTED (so a fresh
clone with no vault still builds), and a `--check` verb gates drift (committed == generated).

**And DELIBERATELY NOT in `make verify`**, for `RULING-096`'s stated reason: regeneration is a
long ffmpeg pass and the check would red on a machine with no vault.

## 7 — RECON BEFORE BUILD (the implementing stream's first act)
1. **Do the 95 files' bytes match the 71 pending entries?** `manifest-pending.json` is dated
   2026-05-13; the vault has moved. Match by hash, not filename.
2. **Are `tempoBpm` and `key` DETERMINISTIC** for the chosen library? The sfx sidecar is
   drift-gateable *because* `volumedetect` returns byte-identical values on repeat runs. **Run each
   extractor twice on the same file and compare before committing to a drift gate** — if tempo
   detection wobbles, it is a hint field, not a gated one.
3. **What does `BgmBundle` require** (`registries/index.ts:44` — rhythm/melody stems appear in the
   wired keys)? A vault track is one file; a bundle may be three. **That seam decides whether the
   sidecar feeds `BGM_LIBRARY` or replaces it.**
4. **`packages/music/src/types.ts:5`'s mood vocabulary** is Sparring's sync cluster E — *"keep in
   sync with music-tag.mjs and the compiler's frontmatter"*, unchecked. Do not extend it; this
   ruling shrinks its role.

## 8 — WHAT THIS RULING DOES NOT DECIDE
The extractor library (librosa, essentia, aubio — the stream measures and picks), the query API's
surface, whether `library/` and `raw/` merge, the licence-compliance workflow for copyright-free
acquisition, and whether the 15 synthesized `audio/bgm/*` tracks are retired or kept alongside.

**One line:** the operator has ninety-five tracks and can use six, because the pipeline asks a human
for an opinion before it will let a file exist — and every opinion it asks for is one the bytes
could have answered or one that no render has yet needed.

— filed by the DUCKTYPER/GOVERNANCE Master on the operator's authority, 2026-08-03
