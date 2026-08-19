---
ruling: "306"
title: "HUD social shorts v2 (Sparring's design): a beat-grid-driven timeline replacing
  wall-clock reveal placement, GP-residual motion on an existing constant frame, Prof
  Rod voice + word captions as the sound-on default, a real loudness fix (measured
  ~12dB too quiet against a real reference render), and a per-platform 9:16/4:5 dual
  cut from one IR -- ADOPTED IN FULL as the design and chartered as a new stream,
  hud-shorts-v2, but HELD, not dispatched: the operator's explicit instruction this
  round is document and track, not execute"
authority: sparring
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: "operator, live in-session 2026-08-19, relaying Sparring's own filed
  HUD-shorts-v2 design, with the explicit instruction: document and charter only, do
  not dispatch execution this round"
created: 2026-08-19
updated: 2026-08-19
landing_commit: self
binds: [hud-shorts-v2]
binds-class: stream
conformance: "hud-shorts-v2's first SOW exists, status HELD, cites this ruling, and
  states the real resume condition (operator direction to begin execution) --
  acknowledged otherwise, no work is authorized yet to produce a behavioral predicate
  against"
genre: ruling
---

# RULING-306 — HUD social shorts v2: designed, chartered, held

## 0 — provenance and disposition

Sparring reviewed a real rendered reference short (`2026-08-19_9x16_social.mp4`, 32s,
1080×1920, 30fps, stereo 48k) — contact sheet, `volumedetect`, frame-by-frame — and filed a
v2 design against it. **Same operator instruction as `RULING-305`: document and charter,
do not execute this round.** This ruling adopts the design in full, charters the stream
that will eventually build it, and holds that stream at zero work performed.

## 1 — the design, adopted (Sparring's own structure, preserved in full)

**Keep the identity, change the mechanics.** Sparring's own framing, load-bearing: "The
identity is strong and distinctive; it does not look like anyone else's short... Everything
below changes *how it moves, when things happen, and how it sounds* — not what it looks
like." This is not a redesign; it is a fix to defects in an already-good visual identity.

**Seven real defects, in severity order (§1), measured against the real reference
render**: audio ~12dB too quiet (`mean_volume −27.2dB` measured, platforms normalize to
≈−14 LUFS integrated — "a bug, not a taste call"); the hook is late (~4s of title card
before the first bullet, against retention dropping hardest in the first 2s); it reads as
a slide deck for half its runtime (seconds 8-24 near-static, contradicting "fast-paced
30s"); a 5-second dead-static end card, loop-unfriendly; the character at ~4% of frame for
~90% of runtime — "the highest-engagement element you own, unused"; no progress device; no
voice and no word captions on a sound-on-favoring platform class.

**The fix is structural, not cosmetic.** A beat-structured timeline (hook at frame 0, three
body beats landing on musical downbeats, a short payoff, a sting-and-loop close) replaces
wall-clock placement entirely — Sparring's own binding rule: "every reveal snaps to a
beat... No reveal is placed by wall-clock time; it is placed by beat index," enforced at
render-gate time (§8: "every `reveal.t` in the composition equals some `beats[i]` ± 1
frame"). The beat grid itself is either an INPUT (if the chiptune bed from `RULING-305`
lands and is in use) or detected-once-and-cached from a library track — the design is
explicitly buildable against the library-track path today and upgrades automatically once
chiptune exists, named directly as this spec's own relationship to that one (§9 step 8:
"Swap the bed source to the chiptune generator when it lands; the grid becomes an input").

**Motion reuses existing `@sa/motion` machinery entirely — "Nothing new is invented here;
it is wired"** (§3): the Matérn residual (already confirmed real and exported, per
`RULING-305`'s own independent check, reconfirmed here) drives character
position/rotation/scale and a GP camera on the paper layer; text motion is anticipate-
overshoot kinetic type, not fades; character scales from ~4% to 15-20% of frame height
with expression driven by the SAME relevance-tag mechanism already wired for cover
character selection (`RULING-304`) and screenwriter beat framing (`RULING-301`) — a third
module this session's own work threads through the same tagging system, not a coincidence.

**Voice and captions**: Prof Rod's own existing voice (confirmed real, see §3 below), a
conversational spoken script distinct from the on-screen bullet text (~60-75 words for
30s, authored via a `spoken:` brief field feeding the existing spoken-form normalizer),
word-level captions from ASR alignment (`wordTimings`, confirmed real and already present
in the episode IR schema, see §3), music ducking 7dB under speech, and voice-activity-
driven two-state mouth animation. An explicit A/B protocol: ship both voice-on and
voice-off cuts of the first ten episodes, decide on 3s/15s retention data, "not on
intuition."

**One IR, two platform-native renders** — 9:16 (Reels/Shorts/TikTok, voice-on default) and
4:5 (LinkedIn feed, caption-first default) with distinct safe zones, character scale, and
title sizing per platform. Binding instruction: "Render 4:5 natively from the same IR; do
not crop the 9:16" — LinkedIn's own feed crops 9:16 to 4:5 destructively, so a native
render is a real, measurable quality difference, not a nicety.

**A concrete, checkable render-gate assertion list (§8)**, all binding once built:
integrated loudness in [-15,-13] LUFS, true peak ≤-1dBTP, title-legible-at-frame-0, a
change-density assertion (explicitly named as the one the CURRENT video fails on seconds
8-24), every reveal on the beat grid ±1 frame, zero elements in platform-reserved zones,
character height floors per platform, a loop-seam delta threshold, byte-identical
determinism across two renders.

## 2 — chartering, and the explicit hold

This ruling charters a new stream, `hud-shorts-v2`, scoped to Sparring's own full
eight-item build (§9's sequencing: loudness fix first because "it's a bug" → new timeline
→ beat grid + snapped reveals → character scale-up + residual + expression → kinetic type
+ GP camera + grain → voice + captions + ducking + mouth-on-VAD → the 4:5 LinkedIn cut →
the chiptune bed-source swap once available). **No work is authorized by this ruling.**
The stream's first SOW is filed `status: HELD`, same doctrinal shape `RULING-305` already
established this session for exactly this situation — a chosen wait on sequencing, visible
on the board, not silently forgotten.

## 3 — real infrastructure findings, checked before adopting (not assumed)

**`packages/hud-sm-shorts` is real and structured** (`src/{audio,brand,craft,render,
schemas,templates}/`, confirmed by direct directory read) — this is where the current
short (the one Sparring's review is against) actually lives; the v2 work extends it, does
not replace the package.

**`wordTimings` genuinely exists in the episode IR schema**, confirmed by direct grep of
`packages/episode-ir/src/schema.ts` (three real occurrences, `WordTimingSchema`-typed,
ASR-sourced per the schema's own surrounding context) — Sparring's own citation
("`wordTimings` already in IR′") checks out exactly; the word-caption mechanism this spec
proposes can genuinely consume real, already-materialized data, not something that needs
to be built from scratch.

**Prof Rod's `voice.yaml` canon is real**, confirmed by direct read: `content/definitions/
characters/profrod/voice.yaml` (and a `humanrod` sibling, and `mator`/`quackster`/
`hudclip`), `vendor: rime` — matches Sparring's own citation exactly. The voice work this
spec proposes is genuinely "use what exists," not a new integration.

**No existing beat-grid or loudness-normalization mechanism found in `hud-sm-shorts`**,
confirmed by a repo-wide grep for `beatGrid`/`BeatGrid`/`LUFS`/`loudnorm` scoped to that
package returning zero hits — this is genuinely new work, not a duplicate of something
already built.

**Not independently verified by this ruling, named honestly rather than silently
assumed correct**: the specific measured numbers from the reference render (`mean_volume
−27.2 dB`, `max_volume −14.1 dB`, the exact seconds-8-to-24 near-static claim, the
frame-by-frame defect timestamps). Master does not have the referenced
`2026-08-19_9x16_social.mp4` file or its own `ffmpeg volumedetect`/contact-sheet output to
re-run independently — these are Sparring's own direct-measurement claims against a real
artifact Master was not handed. Named as unverified-by-Master rather than claimed-checked;
the implementing stream's own first act, once resumed, should be re-running the same
`volumedetect` pass against the current real render before trusting these exact numbers
un-re-confirmed, in case the reference render itself has since changed.

## 4 — placement, once work begins (Sparring's own structure, no explicit table this
time — inferred and stated plainly for this ruling's own record)

Timeline/beat-grid logic, motion wiring, and voice/caption integration live inside
`packages/hud-sm-shorts` (extending the real, confirmed-existing package from §3), reusing
`@sa/motion`'s `MaternResidual`/camera-residual machinery unchanged, `@sa/voice`'s real
Rime/`voice.yaml` path for narration, and the episode IR's real `wordTimings` for
captions. The beat-grid detection-and-cache path (for a library-sourced bed) writes to
`content/music/<track>.grid.json` — the SAME `content/music/` directory `RULING-305`
charters chiptune's own descriptor data into, a real, deliberate shared home between the
two designs, not a coincidence to be reconciled awkwardly later.

## 5 — what this ruling does NOT do

Does not authorize any code to be written. Does not consume any implementer's time beyond
this filing and its own charter. Does not block or interact with the three other
currently-live-or-held streams this session (`covers` defect-pass and `covers-palette`,
both live; `chiptune`, held per `RULING-305`) — zero file-path overlap by design; the one
real dependency (this spec consuming the chiptune bed once it exists) is named explicitly
as an upgrade path, not a blocking prerequisite — the spec is stated as "buildable without
it... better with it." Does not set a resume date.

## CHANNEL AUDIT

Read Sparring's design in full before ruling. Independently verified before adopting:
`packages/hud-sm-shorts`'s real directory structure (direct read). `wordTimings`'s real
presence in `packages/episode-ir/src/schema.ts` (direct grep, three occurrences,
line-numbered). `profrod/voice.yaml`'s real existence and `vendor: rime` setting (direct
read). The absence of any existing beat-grid/loudness mechanism in `hud-sm-shorts` (direct
grep, scoped, zero hits — a genuine green-field confirmation, not an assumption). NOT
independently re-verified, named honestly rather than silently trusted: the specific
measured audio/timing numbers from the reference render Sparring itself analyzed directly
— Master does not have that file. This is the same discipline `RULING-303`'s own CHANNEL
AUDIT modeled (naming what was NOT re-checked, not just what was) applied here to a
different unverifiable class of claim (measured-artifact numbers vs. code-presence facts).

— DUCKTYPER Master, 2026-08-19, ratifying Sparring's design, holding execution per
operator instruction
