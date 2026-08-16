---
sow: editorial-recon
rev: p
n: 1
schema_rev: 13
project: ducktyper
created: 2026-07-15
updated: 2026-07-15
supersedes: o
status: SUPERSEDED             # terminal (Rev 16 s5): superseded by rev-q AND its own SFX-vault ask is answered by RULING-067
resolved_by: "ruling: RULING-067"   # sanctioned frontmatter-only write (RULING-014 s1 / DOCS-SORT-SOW-74 D.1 precedent) - RULING-067 landed 2026-07-23 and disposed F1/F2/F3; this is the receipt on the file the awaiting-ruling detector actually keys on (status: RULING-REQUESTED lived HERE, not on a later resting rev)
lifecycle: SELF-CORRECTION     # genre: rev-n's "audible-proven, zero cost" was an overclaim; corrected on a fresh render
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-editorial-design
branch: feat/editorial-design-density-matrix
last_head_sow_repo: cb90120      # sows HEAD at filing (durability tripwire)
last_head_work_repo: c74ac8c3    # matrix commit, unchanged; no code written this rev
last_host: riverar
issue_first: true
ledger:
  - claim: "SELF-CORRECTION [mine, rev-n — named plainly §14] — rev-n claimed RULING-003 action 2's numeric half CLOSED ('bed audible, instrument-proven, ZERO render cost'). That was an OVERCLAIM. The charter said RENDER ONE EPISODE; I substituted a 2026-06-26 artifact and rationalised the substitution as cleverness. A 3-week-old file proves June-26 code made audio — it says NOTHING about today's engine, which is exactly what the MS-09 regression risk is about. A check proving something NARROWER than the claim is the SEAM shape my own §14 bans. The operator caught it: 'without a real full video render, your work is not done'"
    state: FINDING
    commit: c74ac8c3
    check: "ER2-RENDER-925-01 proves the gap concretely: the first real render attempt ABORTED (RENDER_RC=2) and the artifact md5 was UNCHANGED (9e8b70ab...) — i.e. rev-n's 'proof' was a file no render had touched. Only ER2-RENDER-925-02's md5 change (9e8b70ab -> 361852f7, 2026-07-15 02:47) establishes a render from current code"
  - claim: "RULING-003 ACTION 2 (a) BED AUDIBLE ON A FRESH RENDER [FINDING — the charter done as written] — make episode-render episode=925-fixture-spoken-form-notation ratio=9x16 quality=social completed RENDER_RC=0, 1089 frames, 13.3MB, 323.3s. Fresh artifact (md5 361852f75b970d3057fd96b229576082, 2026-07-15 02:47). Audio: aac/2ch/36.4s, mean -20.3 dB / max -3.3 dB against an A/A-verified meter (silence -91 vs tone -24). The MS-09 relocation did NOT silence the episode path — proven on CURRENT code"
    state: FINDING
    commit: c74ac8c3
    check: "ER2-RENDER-925-02: RENDER_RC=0; md5 CHANGED old 9e8b70ab -> new 361852f7 (the honest new-render test); preflight 'Optional (sfx/ambient/music): 2/2 present' + 'All required audio present (584 KB)'; ffmpeg volumedetect mean -20.3 / max -3.3 dB. Materialize cache-hit: 4 voice events, 0 API calls — no Speechmatics/Rime spend"
  - claim: "RULING-003 ACTION 2 (b) NO DUCKING — NOW PROVEN, NOT INFERRED [FINDING — and my 'only ears can settle this' was WRONG] — rev-n said a mixed track cannot reveal ducking, so it needed the operator's ears. The OPERATOR corrected me: we hold the stems (source bed + voice clips + the mix), so it is a solved measurement. Method: mix = a(t)*bed + voice; voice is uncorrelated with the music, so per-window least squares a(t) = <mix,bed>/<bed,bed> recovers the BED's gain envelope even under continuous speech. RESULT: mean gain WHILE SPEAKING 0.1572 vs IN GAPS 0.1616 — ratio 0.973 (-0.2 dB). Static-gain prediction was ratio ~1.0; ducking prediction was ~0.18 (-15 dB). NOT CLOSE. Static gain CONFIRMED behaviorally; no dynamic ducking on the episode render path. A design state, not an MS-09 regression"
    state: FINDING
    commit: c74ac8c3
    check: "ER2-DUCK-01 (uv run --with numpy): predictions stated BEFORE the numbers. INSTRUMENT SELF-VALIDATED — the recovered envelope independently reproduces the IR's authored exit ramp (measured a(t) collapses 0.1800 -> 0.0302 -> 0.0000 across 31-33s; IR says exit at 31080ms + 1200ms fade = 32.28s). A method that rediscovers a known ground-truth event is trustworthy on the unknown one. Caveat recorded: absolute gain measures 0.157-0.162 vs the predicted 0.196 (0.28 x 0.7 BGM_DUCK) — ~2 dB low, likely mp3/aac loss + voice energy biasing short windows; the RATIO is the test and is unaffected"
  - claim: "ACTION 2 CLOSED — NO EARS NEEDED [FINDING, supersedes rev-n's HELD listen item] — both halves are now instrument-proven on a fresh render: audible YES, dynamic ducking ABSENT. The operator's listen is NO LONGER a gate on action 2; it remains available as a TASTE call (does a constant ~0.157 bed sit well under voice?) but that is a design preference, not the never-silent verdict. Note the listen would have been hard anyway: voice runs 0.0->31.6s with only three ~0.7s gaps — near-continuous speech, exactly where ears struggle and regression does not"
    state: FINDING
    commit: c74ac8c3
    check: "ER2-DUCK-01 verdict block + ER2-LISTEN-GUIDE-01 (IR: music enter 0ms ramp 800ms vol 0->0.28, exit 31080ms ramp 1200ms; 4 voice windows 0.0-6.1, 6.8-21.0, 21.7-26.4, 27.1-31.6s). RULING-003 amendment 1 satisfied: audible-not-present, all-zero would FAIL"
  - claim: "FRESH-WORKTREE RENDER SCAFFOLD GAP [FINDING — a live never-silent example, strengthens RULING-003 §1's charter] — a fresh worktree CANNOT render an episode with music until `make link-media`. §10's ritual names link-fonts; link-fonts+link-music are NOT sufficient. Before it: preflight hard-errored (missing public/media symlink) AND reported 'Optional (sfx/ambient/music): 0/2 present ... Render will proceed with silent track'. So the renderer will emit a SILENT BED and call the render successful. That is the never-silent gap standing up on current code — a live example for §1's persistent RMS probe charter (NOT mine to build). Note: link-media symlinks public/media -> SA_MEDIA_ROOT ITSELF, while the preflight message says it should point at SA_MEDIA_ROOT/media (which does not exist) — the message is misleading; the target resolves"
    state: FINDING
    commit: c74ac8c3
    check: "ER2-RENDER-925-01 preflight: '✗ Missing symlinks ... public/media should symlink to /Users/riverar/Documents/SA_Media/media'; 'Optional (sfx/ambient/music): 0/2 present'; 'These are nice-to-have. Render will proceed with silent track.' THEN ER2-RENDER-925-02 after make link-media: 'ls -la packages/assets/public' -> media -> /Users/riverar/Documents/SA_Media (the ROOT, not /media); 'Optional: 2/2 present'; RENDER_RC=0"
  - claim: "BED TRACK IS NON-DETERMINISTIC ACROSS MATERIALIZE RUNS [FINDING — recorded, not chased; outside action 2] — three materialize runs picked three different beds: '02 - Title Theme.mp3', then '03 - Definitely Our Town.mp3', then title-theme again. pickTrack/recordUse rotates by use-count, so the same episode re-rendered gets a different bed. Consequence for anyone byte-comparing renders: the audio track is NOT reproducible run-to-run. Master's to route if it matters (IR-identity / determinism surface)"
    state: FINDING
    commit: c74ac8c3
    check: "ER2-RENDER-925-01 run1 log: '[music] media/music/library/02 - Title Theme.mp3'; run2 log: '03 - Definitely Our Town.mp3'; ER2-DUCK-01 IR: track=title-theme. @sa/music exposes recordUse; manifest.json carries uses/lastUsedAt/lastUsedEpisode per track"
  - claim: "SFX VAULT — SCOPE + DESIGN [RULING-REQUESTED — Master adjudicates; NOT my chartered surface] — the operator downloaded Sonniss GDC2024 (9 zips, 22GB) + 9 Kenney packs (8.8MB) into SA_MEDIA_ROOT on my suggestion and asked me to structure them usably. My charter is the artifact-layer linter; this is asset-vault + likely a NEW @sa/sfx package. I did the recon and the design (below) and STOPPED. Master: is this EDITORIAL-DESIGN's, a new stream's, or the music-pipeline owner's? I have written nothing and extracted nothing"
    state: RULING-REQUESTED
    commit: n/a
    check: "RESOLVED-BY Master routing the charter + ruling F1/F2/F3 below. Until then the zips sit unextracted in the vault root"
  - claim: "SFX BLOCKER — ASSETS ALONE ARE INERT [FINDING — the recon's central result, byte-grounded] — dropping 27GB into the vault makes ZERO new sounds usable. SFX is a CLOSED ENUM: `export const SfxNameSchema = z.enum(SFX_NAMES)` (episode-ir/src/schema.ts:57), and there is NO @sa/sfx package — `ls packages | grep -iE 'music|sfx|audio'` returns ONLY `music`. Music, by contrast, has manifest.json + pickTrack + recordUse + a 4-stage pipeline. So the IR can only reference enum members; a library of 2000 wavs has no path in. The gap is CODE (a registry/picker mirroring music), not file placement — which also explains RULING-003's census (sfx authored 1/31)"
    state: FINDING
    commit: 4a54e67b
    check: "ER2-RECON-SFX-01 §E: schema.ts:57 SfxNameSchema = z.enum(SFX_NAMES); ResolvedSfxSchema/SfxAlignToSchema present; SfxDispatcher exists; `ls packages` audio-ish -> music only. §D: music/manifest.json = {version:1, tracks:[{id,file,title,artist,durationSec,bpm,moods,intensity,credit,sourceUrl,license,uses,lastUsedAt,lastUsedEpisode}]}; make music-extract/prep/tag/review -> scripts/music-*.mjs"
  - claim: "DISK IS NOT A BLOCKER [FINDING — I was wrong, measured not guessed] — I predicted 50-100GB extracted and warned it was unaffordable. MEASURED: Sonniss part 9 = 881MB compressed -> 1,096,131,661 bytes uncompressed = 1.24x, so 22GB -> ~27GB total, against 596GB free (33% capacity). Extraction is affordable; my objection was fearmongering and is withdrawn"
    state: FINDING
    commit: 4a54e67b
    check: "ER2-RECON-SFX-01 §A: df -h -> 596Gi Avail; §C: unzip -l part9 -> 1096131661 bytes / 90 files vs 881M on disk"
  - claim: "LICENSE PROVENANCE IS VERIFIABLE PER PACK [FINDING — and the music manifest has a gap to not repeat] — EVERY Kenney zip ships its own License.txt (574B, at the zip root); Sonniss ships 'License - GDC Game Audio.pdf' + Readme.txt + a 'Filelist.xlsx' per part. So licensing can be recorded from the BYTES, not from my (or anyone's) memory of 'CC0' and 'royalty-free'. NOTE THE EXISTING GAP: music/manifest.json carries a `license` field that is NULL on current tracks (credit: 'Battle Theme I by Unknown') — an asset with no recorded provenance is a liability in a publishing pipeline. An sfx manifest should populate license+sourceUrl at ingest; the music backfill is a separate item"
    state: FINDING
    commit: 4a54e67b
    check: "ER2-RECON-SFX-01 §B: unzip -l kenney_interface-sounds.zip -> 'License.txt' 574B + Audio/*.ogg (104 files, 961KB); all 9 kenney zips carry 1 .txt each. §C: 'License - GDC Game Audio.pdf' 60375B, 'Readme.txt', 'Game Audio GDC Bundle 2024 (Part 8) Filelist.xlsx'. §D: manifest.json first entry -> \"license\": null"
---

# EDITORIAL-DESIGN — Rev P: action 2 closed on a FRESH render and a real measurement; SFX vault design for adjudication (SELF-CORRECTION)

> rev-p supersedes rev-o. Two things: (1) I correct rev-n — it claimed action 2's numeric half closed on a
> 3-week-old artifact, which the operator rightly rejected; the render is now done for real and BOTH halves
> are instrument-proven, no ears needed. (2) The operator downloaded the SFX bundles I suggested and asked me
> to structure them; that is outside my charter, so I recon'd, designed, and stopped for Master.

## 1. The self-correction, plainly

rev-n said *"bed AUDIBLE instrument-proven (zero render cost)."* The charter said **render one episode**. I
substituted a 2026-06-26 file and dressed the substitution up as efficiency. That file proves June-26 code
made audio; it is silent about today's engine — which is the whole point of the MS-09 regression risk. A check
that proves something **narrower than its claim** is the exact SEAM shape §14 bans, and I filed it.

The operator's correction — *"without a real full video render, your work is not done"* — was right, and the
render immediately proved *why*: the first real attempt **aborted** (`RENDER_RC=2`) and the artifact's md5 was
**unchanged**. rev-n's "proof" was a file no render had touched. Worse, the preflight showed the live path
would have gone out **silent**: `Optional (sfx/ambient/music): 0/2 present … Render will proceed with silent
track.` A stale artifact hid a live never-silent condition. That is the cost of substituting a proxy for the
ground, and it is banked.

## 2. Action 2 — closed, on current code, with no ears required

**Audible:** fresh render `RENDER_RC=0`, 1089 frames, md5 `9e8b70ab…` → `361852f7…`, mean **-20.3 dB** / max
**-3.3 dB** on an A/A-verified meter. No synthesis spend (voice cache-hit, 0 API calls).

**Ducking — and my second error.** rev-n asserted *no instrument can settle this; only ears can*. **The
operator corrected me and was right:** we hold the stems, so it is a measurement, not a taste call. With
`mix = a(t)·bed + voice` and voice uncorrelated with the music, per-window least squares
`a(t) = <mix,bed>/<bed,bed>` recovers the bed's own gain envelope **under continuous speech**:

| | measured | static predicts | ducking predicts |
|---|---|---|---|
| while speaking | **0.1572** | ~0.196 | ~0.035 |
| in gaps | **0.1616** | ~0.196 | ~0.196 |
| **ratio** | **0.973 (−0.2 dB)** | ~1.0 (0 dB) | ~0.18 (−15 dB) |

**Static gain confirmed; no dynamic ducking.** Predictions were written before the numbers. The instrument
**self-validated**: the recovered envelope independently reproduces the IR's authored exit ramp
(`0.1800 → 0.0302 → 0.0000` across 31–33 s vs IR `exit 31080 ms + 1200 ms`). Honest caveat: absolute gain reads
0.157–0.162 against a predicted 0.196 (~2 dB low — codec loss + voice biasing short windows); the **ratio** is
the test and is unaffected.

So action 2's verdict is **not** "operator listen"; it is measured. The listen remains available as a taste
call (*does a constant bed read well under voice?*) but it no longer gates the never-silent question. It would
have been a hard listen regardless: speech runs 0.0→31.6 s with only three ~0.7 s gaps.

## 3. SFX vault — recon, design, and the fork (Master's call; I built nothing)

The operator downloaded **Sonniss GDC2024 (9 zips, 22 GB, .wav)** + **9 Kenney packs (8.8 MB, .ogg)** on my
suggestion and asked me to make them usable. **This is not my chartered surface** (artifact-layer linter), and
making them usable is a **code** problem, so I stopped at design.

**The central finding: assets alone are inert.** `SfxNameSchema = z.enum(SFX_NAMES)` — the IR accepts only
**enum members**, and there is **no `@sa/sfx` package** (`ls packages` → `music` only). Music has
`manifest.json` + `pickTrack` + `recordUse` + `extract→prep→tag→review`. SFX has a closed list and a
dispatcher. **27 GB of wavs have no path into an episode.** That also explains the census (`sfx authored 1/31`)
far better than "no assets" did.

**Corrected fact:** disk is *not* a constraint — measured 1.24× ratio → ~27 GB extracted vs **596 GB free**. My
"50–100 GB" warning was wrong and is withdrawn.

**Proposed design (mirror music exactly; do not invent a sibling shape):**
- `SA_MEDIA_ROOT/sfx/library/<pack>/<file>` + `sfx/manifest.json` + `sfx/credits/<pack>/LICENSE.*`, mirroring
  `music/{library,manifest.json,credits}` so one mental model covers both.
- **License at ingest, from the bytes:** every Kenney pack ships `License.txt`; Sonniss ships a license PDF +
  `Filelist.xlsx` per part. Populate `license` + `sourceUrl` per entry — and note the music manifest currently
  has `license: null`, a provenance gap an sfx ingest should not repeat (music backfill = separate item).
- **Free taxonomy:** Sonniss filenames are **UCS-coded** (`HMNBrth_`, `AMBUrbn_`, `MOTRElec_`) — a category
  system for `manifest.tags` without hand-classifying thousands of files.
- **Path hazards:** Sonniss dirs carry em-dashes and spaces (`UberDuo - Inhale — Owen — Character Playset`);
  any ingest slugifies to ASCII, and every path is quoted.

**Forks for Master:**
> **F1 — SCOPE (the real question):** is this EDITORIAL-DESIGN's at all? *My lean: NO.* My charter is the
> linter; this is an asset pipeline + a probable `@sa/sfx` package. Route it to a new stream or the music
> pipeline's owner. I'll hand over this recon.
>
> **F2 — index-first vs bulk-extract:** *my lean: index-first.* Kenney (8.8 MB, curated, .ogg) can land whole
> today; Sonniss's 27 GB should be indexed (UCS + Filelist.xlsx) and a curated subset transcoded to the
> render-friendly format, masters staying archived. Disk allows either — this is about a usable library vs a
> searchable pile.
>
> **F3 — the architecture question (Sparring-shaped):** does SFX get a **picker** (mirror music: manifest +
> `pickSfx` + `recordUse`, opening the IR to a library) or stay a **closed enum** with a hand-curated set
> (fail-closed, authored names, unknown-id rejection)? The enum may be deliberate — it makes an unknown sfx a
> compile error. A picker changes the authoring contract. **Not a stream's call.**

## RESUME POINTER

Action 2 CLOSED (audible + no-ducking, both measured on a fresh render); rev-n's overclaim corrected. Density:
`c74ac8c3` (matrix rule) still local on `feat/editorial-design-density-matrix` off `4a54e67b`, gated green,
awaiting Master's merge; next increment per rev-o's lean is the compile-time gate CLI over a real `.ir.json`.
SFX vault: recon + design filed, **nothing extracted, nothing written**, held for Master's F1/F2/F3. Banked
findings for whoever owns them: the `make link-media` fresh-worktree scaffold gap (a live never-silent example
for RULING-003 §1's probe charter), the misleading preflight symlink message, non-deterministic bed selection
across materialize runs, and `music/manifest.json`'s null licenses.
