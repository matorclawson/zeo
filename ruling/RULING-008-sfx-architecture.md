---
ruling: 008
title: "SFX vault - manifest is the source of truth, the IR enum is generated from its curated set, index-first ingest, new parallel stream"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: sow/editorial-recon/ (rev-p, RULING-REQUESTED F1/F2/F3) + operator directive 2026-07-15
created: 2026-07-15
updated: 2026-07-15
landing_commit:                  # filled by the follow-up ack commit
binds: [all-streams]
genre: ruling
---

# RULING-008 — the SFX vault forks, ruled

**F1 — SCOPE: a NEW dedicated stream (operator-ruled, ratified here).** EDITORIAL-DESIGN's lean
was correct: this is an asset pipeline + a new @sa/sfx package, not the linter's surface. The
stream builds in parallel; its only shared-contract touch (the generated enum, below) lands as
its own gated increment. EDITORIAL-DESIGN hands over the rev-p recon and is DONE with sfx.

**F3 — ARCHITECTURE (the binding decision): fail-closed enum PRESERVED, manifest becomes the
SSOT, the enum is GENERATED from the manifest's curated set.** The voice.yaml pattern applied
to sound: sfx/manifest.json is the single source of truth (id, file, tags, duration, license,
sourceUrl, uses); SFX_NAMES in episode-ir becomes a build artifact regenerated from the
manifest entries flagged `curated: true` (a make target + a drift check in the gate: the
committed enum must equal the generated one, or verify reds). Consequences, deliberately:
an unknown sfx id stays a COMPILE ERROR (art-direction-as-type-system holds); growing the
palette is a CURATION act (flag an entry curated, regenerate, commit) not a code edit; the
uncurated thousands remain searchable library, present but unreferencable. A runtime pickSfx
over the open library is explicitly NOT built now — authored names only, matching how sfx is
actually used (per-moment intent, unlike the ambient music bed). Revisit via supersession if
a real need for stochastic sfx selection appears.

**F2 — INGEST: index-first (the stream's lean, confirmed).** Kenney (8.8MB, curated .ogg)
lands whole immediately. Sonniss (22GB) is INDEXED without bulk extraction: per-part
Filelist.xlsx + UCS filename codes populate manifest tags; extraction/transcode happens
per-file at curation time (masters stay archived in the zips). Layout mirrors music exactly:
SA_MEDIA_ROOT/sfx/{library,manifest.json,credits}. License + sourceUrl are populated AT
INGEST from the bytes each pack ships (Kenney License.txt, Sonniss license PDF) - never from
memory. Path hazard from the recon is binding: slugify to ASCII (Sonniss carries em-dashes
and spaces); every path quoted.

**Riders routed with the charter:** (a) music/manifest.json license backfill (same manifest
shape, same stream, bounded); (b) the misleading link-media preflight message (one-line fix,
same stream, flagged not silently bundled); (c) the fresh-worktree link-media scaffold gap is
NOT this stream's - it feeds the R-MG1 render-output probe charter and a section-10 ritual
fold (a named paid failure). (d) Sparring rider: F3's authoring-contract decision travels to
Sparring for awareness with the next drop; the enum-stays-fail-closed direction is the
conservative one and does not gate the stream starting.

**Non-deterministic bed selection (rev-p finding, routed NOT to this stream):** pickTrack
rotates by use-count, so re-materializing the same episode yields a different bed - the audio
track is not reproducible run-to-run. Routed to the render-diagnostics / IR-identity surface
as a named determinism item (either the picked track pins into the materialized IR', making
re-renders reproducible, or the exclusion list names audio explicitly - A/A-diagnosed, not
grown by convenience).
