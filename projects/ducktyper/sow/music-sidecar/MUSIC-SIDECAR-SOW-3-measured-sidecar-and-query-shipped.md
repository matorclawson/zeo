---
sow: music-sidecar
project: ducktyper
rev: c
n: 3
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: MUSIC-SIDECAR-SOW-2-archaeology-recon.md
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-music-sidecar
branch: feat/music-sidecar-107
last_host: matormini-01.local
last_head_sow_repo: fe39e26
last_head_work_repo: 0c0a7094
issue_first: true
cites: [RULING-082, RULING-096, RULING-105, RULING-107, RULING-116, RULING-261]
ledger:
  - claim: measured-sidecar-covers-all-95-vault-tracks-not-just-the-6-promoted
    state: SHIPPED
    commit: 0c0a7094
    check: "python3 -c \"import json; d=json.load(open('packages/music/src/music-sidecar.generated.json')); print(d['count'], d['promotedCount'], d['withMoodCount'])\"
      (from /Users/rodbot/code/zeroemployeeorg/ducktyper-music-sidecar) -> 95 6 77 — 95 entries
      (89 raw/ + 6 library/, matching RULING-107 SS1's own count), 6 promoted (the old reachable
      set), 18 with no mood at all yet still present in the sidecar."
    gate: "make music-sidecar-check (from the worktree) -> 'music-sidecar-check OK — 95 entries,
      committed == generated'"
  - claim: measured-fields-verified-byte-identical-across-two-full-regenerations-before-commit
    state: SHIPPED
    commit: 0c0a7094
    check: "cp packages/music/src/music-sidecar.generated.json /tmp/run1.json && node
      --env-file=.env packages/cli/src/ops/music/generate-music-sidecar.mjs && diff
      /tmp/run1.json packages/music/src/music-sidecar.generated.json -> 'IDENTICAL' (this
      session, before the file was committed). Per-filter determinism also checked directly:
      ffmpeg volumedetect run twice on the same file (mean -19.2dB, peak -3.2dB both runs);
      aspectralstats frame-averaged centroid run twice (1334.481 both runs, 3dp match)."
    gate: "make music-sidecar-check"
  - claim: loopCandidate-flag-tried-measured-at-92-of-95-false-positive-and-dropped
    state: SHIPPED
    commit: 0c0a7094
    check: "grep -n 'loopCandidate WAS going to be a single boolean' packages/cli/src/ops/music/
      generate-music-sidecar.mjs -> hit, header explains the 92/95 spill measurement and the
      RULING-096 SS3b precedent (sfx-sidecar's single_shot_needs_sequence, 88% spill) that decided
      dropping it rather than tuning it. tailSilenceMs/headSilenceMs remain as the honest numbers."
    gate: "none — recorded finding, not a runnable gate"
  - claim: query-by-measured-facts-reaches-a-no-mood-track-with-zero-mood-touches
    state: SHIPPED
    commit: 0c0a7094
    check: "npx vitest run packages/music/src/sidecar.test.ts (from the worktree) -> 11 tests
      passing, incl. 'selects a track by duration + spectral-centroid range alone, no mood field
      required' (RULING-107's DoD item 4 in miniature) and 'mood filter is a courtesy narrowing,
      not a gate'. Real-vault proof (not just the unit fixture): a
      queryTracks(sidecar, {minDurationSec:60, minPeakDb:-3}) call against the actual generated
      95-track sidecar returns exactly 5 candidates, all moods:null — reproduced live this
      session via python3 filtering the committed JSON."
    gate: "npx vitest run packages/music/src/sidecar.test.ts (from packages/music, or npm run
      test -w @sa/music)"
  - claim: fixture-episode-built-and-rendered-through-the-real-pipeline
    state: SHIPPED
    commit: 0c0a7094
    check: "ffprobe -v error -show_entries format=duration,size -show_entries
      stream=codec_type,codec_name,width,height /Users/rodbot/Documents/SA_Media/renders/episodes/
      954-fixture-music-sidecar-query/954-fixture-music-sidecar-query_9x16_social.mp4 -> h264
      1080x1920, aac audio, duration 43.456s, size 14536865 bytes. Real Rime TTS + Speechmatics
      ASR paid calls at materialize (4 speech beats, register explainer, speaker profrod) — not a
      zero-API/mock fixture."
    gate: "make episode-compile episode=954-fixture-music-sidecar-query (structural, zero-API) or
      make episode-render episode=954-fixture-music-sidecar-query ratio=9x16 (full render, paid)"
  - claim: full-gate-green-in-the-isolated-worktree
    state: SHIPPED
    commit: 0c0a7094
    check: "make hygiene-check -> 'hygiene OK'. make lint-ci -> exit 0 (297 pre-existing
      episode-visuals errors were a worktree-provisioning gap — @sa/brand had never been built in
      this fresh worktree, so @sa/render-remotion/tokens' re-export of @sa/brand types resolved to
      any; npm run build --workspace=@sa/brand fixed it, confirmed against a clean --no-cache
      relint of packages/episode-visuals with zero findings, and confirmed absent on the primary
      trunk checkout too). npm run typecheck -> exit 0. make test -> exit 0, 207+84+100+29 (and
      more) tests passing across every workspace including the new sidecar.test.ts."
    gate: "make hygiene-check && make lint-ci && npm run typecheck && make test (from the
      worktree, after npm run content:gen)"
---

# MUSIC-SIDECAR SOW-3 — the measured sidecar and the query capability, shipped

## 1 — WHAT THIS REV DOES

Builds the capability `MUSIC-SIDECAR-SOW-1-charter.md` assigned and
`MUSIC-SIDECAR-SOW-2-archaeology-recon.md` (RULING-241 chain archaeology,
2026-08-16) found un-started: "the chain as it stands is an assignment, not
yet a build." This rev is the build. Per the operator's session-direct
instruction (build-fixtures-anyway, RULING-241 archaeology caution
overridden pending a formal program charter — no standing ruling forbids
this stream's specific scope), work proceeded without waiting further.

RULING-107 (`ducktyper/RULING-107-the-music-sidecar.md`) governs: 95 tracks
sat in `$SA_MEDIA_ROOT/music/` (89 `raw/` + 6 `library/`), only 6 reachable
through `packages/music/src/picker.ts`'s `pickTrack()`, which requires a
mood. `manifest.json` only carries the 6 human-promoted entries;
`manifest-pending.json` carries 71 three-month-stale model mood guesses,
never regenerated, never trusted.

## 2 — WHAT WAS BUILT

**`packages/cli/src/ops/music/generate-music-sidecar.mjs`** — walks
`raw/` + `library/` (95 files total, matching RULING-107 SS1's own count
exactly) and for every file computes, MEASURED (RULING-107 SS3, extending
RULING-096 SS3b's "a field belongs only if a script can recompute it from
the bytes" unchanged):
- `durationSec` via `ffprobe` (not ffmpeg's container-estimate `Duration:`
  line, which prints "Estimating duration from bitrate, this may be
  inaccurate" for these MP3s — ffprobe's stream-level read is the real
  measurement, verified byte-identical across two calls on the same file).
- `peakDb`/`meanDb` via `ffmpeg volumedetect` — the exact mechanism
  sfx-sidecar already proved deterministic; re-verified here on this
  vault's own files (two runs, identical -19.2dB/-3.2dB).
- `spectralCentroid` via frame-averaged `aspectralstats` — a NEW
  measurement this stream had to prove deterministic itself (RULING-107
  SS7.2's explicit ask): two runs on the same file returned 1334.481 to
  three decimal places, both times.
- `headSilenceMs`/`tailSilenceMs` via `silencedetect`.
- `sha256` of every file's bytes (RULING-107 SS7.1's byte-identity anchor;
  neither `manifest.json` nor `manifest-pending.json` carries a hash of its
  own, so this script computes one and uses filename as the join key into
  both, flagging — never hiding — any size/duration mismatch between what a
  manifest recorded and what is on disk today).
- `tempoBpm`/`key` from the file's own embedded ID3/Vorbis tag
  (`music-metadata`'s `parseFile`) — a deterministic dictionary lookup, not
  signal analysis (no acoustic tempo/key estimator was available in this
  environment: no librosa, no aubio, no suitable npm package; RULING-107
  SS8 explicitly leaves the extractor choice to this stream). Null where
  the encoder wrote none, never guessed.

MANIFEST-DERIVED fields (`artist`, `album`, `year`, `genre`, `packId`,
`credit`, `license`) are preserved from `manifest.json` (promoted) or
`manifest-pending.json` (tagged, unpromoted) — promoted wins when both
exist, since promotion is the human review gate. `moods`/`moodSource` stay
HUMAN-ONLY and OPTIONAL: `"human"` for a promoted entry, `"model-pending"`
for an unreviewed guess kept only as a hint, `null` for the 18 of 95 tracks
that carry no mood at all — and RULING-107 SS3's own point is that those 18
are still fully usable.

**A field was tried, measured, and dropped, recorded rather than silently
deleted:** `loopCandidate` (a boolean derived from `tailSilenceMs`) fired
true on 92 of 95 tracks on first measurement, because most tracks have
`tailSilenceMs: 0` (an abrupt cut — no detected silence at all) and a
threshold-on-a-small-number cannot distinguish that from a genuinely clean
fade. This is RULING-096 SS3b's exact trap restated: a field NAMING a
compositional conclusion ("this loops cleanly") the bytes only suggest.
Measured, seen to spill, dropped — the same disposition SFX-VAULT's
`single_shot_needs_sequence` got (88% spill, MUSIC-SIDECAR-SOW-1-charter.md
SS2's own cited precedent). `headSilenceMs`/`tailSilenceMs` stay as the
honest numbers; a consumer draws its own loop conclusion.

**`packages/music/src/sidecar.ts`** — `queryTracks()`, the new selection
capability RULING-107 SS5 names ("selection is a QUERY over the sidecar,
and writes nothing into the compiled record"). A pure filter over
duration/tempo/spectral-centroid/level ranges and promoted-only, with
`mood` as an optional courtesy narrowing rather than a required gate —
exactly the seam that separates it from the existing `pickTrack()`, which
this rev does NOT touch or replace (`BgmBundle` can carry rhythm/melody/
texture stems a single vault file cannot supply, so the sidecar feeds
future selection paths rather than replacing `BGM_LIBRARY` — the
FEEDS-vs-REPLACES question both the charter SS2 and RULING-107 SS7.3 left
open for this stream's recon is answered here: FEEDS, never REPLACES,
because the stem-bundle shape cannot be satisfied by a one-file vault
track). `queryTracks` writes nothing into `manifest.json` and records no
use — pair with the existing `recordUse()` if usage tracking is wanted
later.

**`make music-sidecar` / `make music-sidecar-check`**, beside the sfx
targets, deliberately NOT in `make verify` (RULING-107 SS6, RULING-096's
stated reason: a real ffmpeg+ffprobe pass, and the check would red on a
machine with no vault) — wired through `packages/cli/src/commands/
media.ts` and folded into the capability census (`make capabilities`,
RULING-116 SS4.1's inventory-serves-UI instrument now lists both
`dt:music-sidecar` and `make:music-sidecar`).

**11 new tests** (`packages/music/src/sidecar.test.ts`), including the
DoD item 4 proof in miniature: a duration+spectral-centroid query using
only measured facts reaches a track with `moods: null`.

## 3 — THE PERCEPTUAL HALF (DoD item 4)

Real query against the real 95-track generated sidecar:
`queryTracks(sidecar, { minDurationSec: 60, minPeakDb: -3 })` returns
exactly 5 candidates, every one `moods: null`:

    "01 - Falling Apart (Prologue).mp3"   157.8s  peak -0.7dB
    "09. Battle Theme II (loop).mp3"       97.3s  peak -0.6dB
    "16. Battle Theme III (loop).mp3"      83.9s  peak -2.7dB
    "24. Battle Theme IV (loop).mp3"       83.5s  peak -1.0dB
    "26. Demon King Castle (loop).mp3"     70.7s  peak -2.5dB

The longest candidate, `01 - Falling Apart (Prologue).mp3` (157.756372s,
`peakDb: -0.7`, `spectralCentroid: 2705.199`, `moods: null`,
`moodSource: null`), is the operator-ear proof track — reachable by a
duration+level query alone, never touched by a mood field at any step.
This IS the fixture episode's closing beat (`selection-closer-04`),
narrated on screen with the real numbers above.

**Not yet done: the operator has not personally listened to the track and
returned a verdict.** RULING-107 SS4 item 4's exact wording is "rendered
and judged by the operator's ear," `check: "none — operator ear verdict"`
— a check that by its own text cannot be satisfied by any command this
stream runs. The render exists
(`/Users/rodbot/Documents/SA_Media/renders/episodes/
954-fixture-music-sidecar-query/954-fixture-music-sidecar-query_9x16_
social.mp4`, real audio track, real narration naming the exact selected
file) and the selected file is directly playable at
`/Users/rodbot/Documents/SA_Media/music/raw/01 - Falling Apart
(Prologue).mp3`. The listen itself is the one piece of this DoD only the
operator can close.

## 4 — WHAT THIS REV DOES NOT DO (explicitly out of scope, per the charter)

Did not touch the licence-compliance acquisition workflow, did not retire
the 15 synthesized `audio/bgm/*` tracks, did not extend the mood vocabulary
at `packages/music/src/types.ts:5` (RULING-107 shrinks its role; Sparring's
sync cluster E). Did not wire the sidecar into today's episode-compiler
`music:` beat block or `mood`-driven `05.9-music-bed` stage — both remain
on `manifest.json`/`pickTrack()` exactly as before this rev, unchanged and
untouched; `music.track` in the moments schema stays a closed 3-value
enum, per explicit investigation this session (no `file:`/path-based
authoring field exists anywhere in the beat schema, and adding one was not
this rev's assignment). The fixture episode demonstrates the sidecar +
query capability on screen (real generator code, real query call, real
output against the real vault) rather than smuggling a vault track into
episode-level `bgm:`, which the schema does not support.

## 5 — CHANNEL AUDIT

Worked in an isolated worktree
(`/Users/rodbot/code/zeroemployeeorg/ducktyper-music-sidecar`, branch
`feat/music-sidecar-107`, cut from `main` at `a6abb306`) per the explicit
shared-worktree hazard warning — multiple concurrent agents were reported
active in the primary checkout this session. `.env` provisioned by symlink
per RULING-261 (`ln -s <main-checkout>/.env <worktree>/.env` — no secret
bytes read). All vault symlinks (`link-media`, `link-fonts`,
`link-compiled`, `link-sfx`, `link-music`) provisioned via `make`, not
`npx dt` directly (the latter bypasses the Makefile's env-loading and
silently no-ops with "SA_MEDIA_ROOT not set in .env" — recorded here as a
gotcha for the next stream provisioning a fresh worktree the same way).

One real environment gap found and fixed, not caused: a fresh `npm
install` in a new worktree does not run each package's own `build` step,
so `@sa/brand`'s `dist/` (a real tsup-compiled package, unlike the
source-first pattern most of this monorepo uses) did not exist, which
made `@sa/render-remotion/src/tokens.ts`'s re-export of `@sa/brand`
resolve to `any` and cascaded 297 `@typescript-eslint/no-unsafe-*` errors
across `packages/episode-visuals` — files this stream never touched.
Confirmed pre-existing-clean on the primary trunk checkout (same lint rule,
same files, zero findings there) before concluding it was a worktree
provisioning gap rather than a real defect; fixed with `npm run build
--workspace=@sa/brand`, then reconfirmed clean with a `--no-cache` relint.
A separate, unrelated `@sa/image` build-bundle failure (`remotion-stub.tsx`
missing `delayRender`/`continueRender` exports) was found during `npm run
build -ws --if-present` but does not block `episode-render` (which had
already succeeded before this was discovered) and was left unfixed as
out-of-scope for this stream.

## 6 — GATE STATUS

`make hygiene-check` clean. `make lint-ci` exit 0 (after the `@sa/brand`
build fix above; `@sa/music`'s own two real findings — a
`sonarjs/cognitive-complexity` warning on the first `queryTracks`
implementation and two `sonarjs/no-duplicate-string` warnings in its test
— were fixed by refactoring the filter into small named predicates and
lifting repeated literals into named constants, not suppressed). `npm run
typecheck` exit 0 across every workspace. `make test` exit 0, every
workspace's suite passing including the 11 new `sidecar.test.ts` cases.
`npm run content:gen` run explicitly before `make lint-ci`, per this
session's instruction.

## 7 — ARTIFACTS

- Branch: `feat/music-sidecar-107`, commit `0c0a7094d2e67faad2587b637ed0c2e853be8dae`.
- Generator: `packages/cli/src/ops/music/generate-music-sidecar.mjs`.
- Query capability: `packages/music/src/sidecar.ts`,
  `packages/music/src/sidecar.test.ts`.
- Generated artifact (committed):
  `packages/music/src/music-sidecar.generated.json` (95 entries).
- Make targets: `music-sidecar`, `music-sidecar-check`
  (`packages/cli/src/commands/media.ts`, `Makefile`).
- Fixture episode: `content/episodes/954-fixture-music-sidecar-query.md`,
  slug `954-fixture-music-sidecar-query`.
- Render:
  `/Users/rodbot/Documents/SA_Media/renders/episodes/
  954-fixture-music-sidecar-query/954-fixture-music-sidecar-query_9x16_
  social.mp4` (h264, 1080x1920, aac, 43.456s, 14.5MB).

## 8 — RESTAUFWAND (what is left)

1. **The operator ear verdict itself** — RULING-107 SS4 item 4's DoD
   cannot close without it; the render and the direct vault file are both
   ready to be listened to.
2. Wiring the sidecar's `queryTracks()` into an actual per-beat or
   episode-level authoring surface (a new `music.file:` field, or a new
   `audio.kind: "music"` variant) is future work — explicitly not
   attempted here, since no such authoring field exists in the current
   moments beat schema and adding one is a schema-design decision this
   charter did not assign.
3. `@sa/image`'s `build-bundle` failure (`remotion-stub.tsx` missing
   `delayRender`/`continueRender`) — found, not caused, not fixed; owed to
   whichever stream owns that package.
4. Manifest promotion of any of the 89 still-pending tracks remains a
   separate, human-gated act (`music-review.mjs`) this rev does not touch.

status: WORKING is not used here — the ledger's claims are each
independently checked and SHIPPED; the one open item (SS8.1, the ear
verdict) is recorded as `restaufwand`, not as a reason to hold the rest of
this rev's status down, since RULING-202's `done_when`/`restaufwand`
convention is for open WORKING revs and this rev's own checkable claims are
each closed.

— filed by the music-sidecar stream seat, 2026-08-17
