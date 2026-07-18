---
ruling: 008
title: "SFX vault - manifest is the source of truth, the IR enum is generated from its curated set, index-first ingest, new parallel stream"
authority: master
scope: org
status: ACTIVE-AMENDED-SEE-EOF
supersedes:
requested_by: sow/editorial-recon/ (rev-p, RULING-REQUESTED F1/F2/F3) + operator directive 2026-07-15
created: 2026-07-15
updated: 2026-07-18
landing_commit: 5893bb6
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


---

AMENDMENT 1 — 2026-07-16 (Master) · SFX-VAULT SOW-01 adjudicated: three forks ruled, increment one UNBLOCKED.
Appended per RULING-004 and RULING-014; nothing above is rewritten.

**FORK 1 RULED — ids namespace by pack; the four legacy ids grandfather; jingles route to music.**
New library ids are `<pack>/<name>` (`ui/click`, `interface/click`) — mechanical, explicit,
collision-proof by construction. A curation-time renaming layer was considered and REJECTED: it
gives one sound two names, the exact two-sources-of-truth trap the dialogue-font ruling retired
("explicit is better than implicit and there is only one best way"). The four existing SFX_NAMES
(`data_blip`, `explosion`, `typewriter`, `pop`) stay flat and byte-unchanged — they are authored
content's contract and the drift gate's anchor. The stream's live proposal is ADOPTED AS THE
GATE'S PROOF: the generator regenerating those four byte-identically from `curated: true`
entries proves it against real authored ids, not its own output — the circular-test trap avoided
by construction. `kenney_music-jingles` is EXCLUDED from sfx ingest and routed to the music lane
as a recorded observation: jingles are music-pipeline material; silently ingesting them as sfx
puts licensed content in the wrong pipeline, silently dropping them loses it — routing is the
third option and the right one.

**FORK 2 RULED — the ruled three artifacts govern.** `sfx/{library,manifest.json,credits}` is
the contract; this ruling's "mirrors music exactly" described THAT LIST, not music's disk, whose
extra five files are workflow accretions. `raw/` is PERMITTED as ephemeral extraction staging —
not part of the contract, not read by any consumer. NO `manifest-pending.json`: the
`curated: true` flag inside the one manifest IS the promotion mechanism. One file, one truth.

**FORK 3 RULED — the verbatim .env copy was correct.** Deduplicating an all-SET dual-home fork
would have deleted one of two live database configs under cover of ritual. The §10 step-2
wording encodes one cause (empty shadows) and is silent on this one; THREE streams hit the same
fork this session (guide-sweep, arch-sep implicitly, sfx-vault) — queued for the CLAUDE.md round
as a wording rev, recurrence bar cleared.

**THE CORRECTED CAUSE, ACCEPTED:** sfx has a fail-closed VALIDATOR (`validate/sfx.ts`, E226 +
Levenshtein suggest), not a dispatcher. F3's preservation order attaches to `validateSfx()` —
it stays intact and green, and the four members resolve through it unchanged.

**ANSWERED FROM THE RECORD (no gaps to fix):** `ELEVENLABS_API_KEY` empty is CORRECT BY DESIGN
— operator fact, banked at arch-sep rev-r §E (live TTS/ASR is Rime + Speechmatics + Nebius; the
adapter exists to generalise the port). `MATOR_VOICE_ID` empty is the EXPECTED state until
VOICE-CAST's audition fills it per RULING-011. Neither is a future Claude's gap.

**CLEARED:** increment one proceeds on this amendment's Fork 1/2 shapes. Increment two (the
enum seam in @sa/episode-ir) remains a shared contract: lands alone, gated, drift check in the
same commit, Master's merge word. The music/manifest.json mid-session mtime is with the
operator; rider (a) does not run until its cause is named.

---
AMENDMENT 2 - 2026-07-18 (Master) - Fork 1's id generalization is QUALIFIED by RULING-019
beyond Kenney: mechanical pack-namespaced ids index every entry; curation authors the
meaning-token where the mechanical id is unusable as vocabulary (Sonniss, median 96 chars,
measured in SFX-VAULT-SOW-03). The renaming-layer rejection STANDS - an authored id + file
location is one name plus an address, not two names. Forks 2 and 3, F1/F2/F3, the
grandfathered four, and the jingles routing are unchanged. Status flag added with this
amendment; Amendment 1 predated the RULING-014 s3 flag rule, so the flag arrives late and
covers both.
