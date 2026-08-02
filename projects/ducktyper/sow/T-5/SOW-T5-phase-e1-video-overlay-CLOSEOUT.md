---
sow: T-5
n: unknown - pre-schema prose
schema_rev: 16
project: ducktyper
status: CLOSEOUT
lifecycle: DESIGN-MEMO
created: 2026-06-16
updated: 2026-06-16
sow_repo: sovereignagents/org
work_repo: unknown - pre-schema prose
requested_by: unknown - pre-schema prose
migrated_by: gemma4:latest · 2026-08-02 · sow-lint 0.26.0
---
# SOW — T5 `phase-e1-video-overlay` — **CLOSEOUT / Current-State Brief**

**Status date:** 2026-06-01
**Status:** ✅ **DONE.** Renders end-to-end on real footage, with authored cutout shapes.
**Supersedes for ongoing work:** SOW Rev 20 (the plan), the 2026-06-01 Current-State brief
(pre-videoShape), and `SOW-videoshape-thread.md` (the final cut — now shipped). Revs 18/19 are
archived history. Where any of those conflict with this document, **this is authoritative for
as-built behavior.**
**Audience:** a fresh Claude session. You do **not** need to build anything in T5. Read this to
know what shipped, why it diverged from the plan, what's deliberately deferred, and where to go
next (T6+). Read the older docs only for archaeology.

> One-line orientation: T5 added *video-character* support — Rod, a recorded human host, composited
> as a sticker-cutout MP4 into the illustrated comic scene, with his audio extracted from the clip,
> transcribed, and synced to bubbles/captions like any other speaker. It is complete and green.

---

## §0 Headline status

**T5 is functionally and cosmetically complete.** The reference episode
`fixture-attention-video-overlay` renders end-to-end on **real operator footage** (two clips shot
on a DJI camera): Rod's video overlay composited into the scene, audio extracted + transcribed,
captions/bubbles synced, music, drawn characters, outro — all landing. As of the final cut, the
authored per-moment **`videoShape`** now drives the cutout: **Rod's intro renders as a
`rounded-rect`, his closing as a `sticker-card-tilted`**, drawn characters unaffected.

The tree is **green**: `make verify-full` / `tsc -b` and `make lint:ci` (`--max-warnings=0`) pass
as of the last applied cut (`phase-e1-video-overlay-videoshape-thread`, 2026-06-01T16:47Z).

**Nothing in T5 is outstanding.** What remains are (a) deferred *product decisions* for the
operator to rule on (§6), and (b) scheduled *follow-up tarballs* that are separate deliverables, not
T5 work (§7). The next build tarball is **T6 `phase-e2-paper-anchor`** (independent of T5).

---

## §1 What shipped, in order (the full tarball trail)

T5 did **not** ship as the single file-set the plan (Rev 20 §8) imagined. It shipped as **~30 small
cuts** across several sessions, because real footage surfaced failure modes no pre-render plan could
predict. This is the actual `.sa-applied-tarballs.log` order, grouped:

**Prerequisite (cleared the `rod` id collision before T5):**
```
fix-comic-slides-rod-variant-guard        2026-05-31T02:38Z
```
(plus the nine earlier `rename-rod-to-profrod*` + `episode-ir-*` + `profrod-*` cuts, 2026-05-29/30,
that renamed the cartoon `rod → profrod` and freed `rod` for the video character.)

**Core T5 build (foundation → first render attempt), session 3:**
```
phase-e1-video-overlay-foundation             (types.ts, RodTypes/RodRegistry, resolveVideoAsset)
phase-e1-video-overlay-species                (species on schema/state/entrance; orchestrator thread)
phase-e1-video-overlay-primitive              (VideoOverlay.tsx + SafeVideo.tsx)
phase-e1-video-overlay-primitive-fix
phase-e1-video-overlay-stickerwrapper-export
phase-e1-video-overlay-dispatcher             (VideoOverlayDispatcher.tsx)
phase-e1-video-overlay-voice-schema           (audioSource discriminator on VoiceEvent)
phase-e1-video-overlay-extract-stage          (05.65-extract-video-audio)
phase-e1-video-overlay-synth-complexity       (05.6-synth skips audioSource=video)
phase-e1-video-overlay-sow-audio-architecture
phase-e1-video-overlay-timing-util
phase-e1-video-overlay-audiosource-thread
phase-e1-video-overlay-transcribe             (05.7-align text-join for video events)
phase-e1-video-overlay-bubble-fallback        (BubbleDispatcher displayText fallback)
phase-e1-video-overlay-rod-character          (bible.md, voice.yaml, etc.)
phase-e1-video-overlay-videoshape             (content-collections videoShape enum — AUTHORING only)
phase-e1-video-overlay-link-media
phase-e1-video-overlay-acceptance
phase-e1-video-overlay-allow-placeholders
phase-e1-video-overlay-fixture
phase-e1-video-overlay-resolve-videosource
phase-e1-video-overlay-rod-character-rev2
phase-e1-video-overlay                        (the roll-up)
phase-e1-video-overlay-fixture-v2
```

**Runtime-discovered fixes (driving real footage through the renderer), session 4 — the nine the
Current-State brief documented:**
```
phase-e1-video-overlay-recording-normalize        (scripts/normalize-recordings.mjs; any camera → canonical MP4)
phase-e1-video-overlay-resolve-clippath-fix        (TS2339: hoist m.audio.speaker const before .find() closure)
phase-e1-video-overlay-fixture-variants            (variant: intro / closing on the two Rod refs)
phase-e1-video-overlay-link-recordings             (public/recordings symlink)
phase-e1-video-overlay-resolve-video-convention    (deriveVideoPath: media/recordings/<id>/<variant>.mp4 by convention)
phase-e1-video-overlay-disable-scene-ambient       (ambientFileFor → null; killed a 404 on lab-loop.mp3)
phase-e1-video-overlay-speaker-only                (dispatcher renders Rod ONLY while he is active speaker)
phase-e1-video-overlay-clip-time                   (<Sequence from={enteredAtMs}> rebases late clips' playhead)
phase-e1-video-overlay-outro-timing                (durationInFrames = content + OUTRO_DURATION_F)
```

**The final cosmetic cut (this session) — threads authored shape to the cutout:**
```
phase-e1-video-overlay-videoshape-thread           2026-06-01T16:47Z  ← LAST, closes T5
```

> The `-videoshape` cut (session 3) added the **authoring** field to `content-collections.ts`. The
> `-videoshape-thread` cut (this session) actually **threaded it through to render**. They are two
> different cuts; both are needed and both are present.

---

## §2 The videoShape thread — what the final cut did (and the SOW's one gap)

The authored `characters[].videoShape` (enum: `rect | rounded-rect | circle | hexagon |
sticker-card-tilted`) was validated at authoring time but **silently dropped** before render — the
dispatcher fed a hardcoded `"circle"`. The final cut threaded it through. **As-built, this was a
7-edit change, not the 6 the SOW specified.** The edits:

| Hop | File | Edit |
|----|------|------|
| 3 (gate, first) | `packages/episode-ir/src/schema.ts` | `VideoShapeSchema` enum (inline, parallel to `VideoOverlay.tsx`'s union — **no cross-package import**) + optional `videoShape` on **both** `ResolvedCharacterSchema` and `CharacterEntranceEventSchema`. Both are `.strict()`. |
| **2a (NOT in SOW)** | `packages/episode-compiler/src/stages/02-validate.ts` | added `videoShape?: VideoShape` to the `CharacterRef` interface + a `readVideoShape()` narrowing helper + populated it in `validateCharacterRef`. **Required:** without it, hop 2's `c.videoShape` read is `error`-typed → `tsc` TS2339 + `@typescript-eslint/no-unsafe-assignment`. The SOW assumed the field flowed cleanly; it does not — the intermediate validate-layer `CharacterRef` had no such field. |
| 2 | `04-resolve.ts` (`getBaseCharacters`) | `videoShape: c.videoShape` on the resolved character (explicit-map path; the inherit path spreads it for free). |
| 4 | `05-emit.ts` (`emitCharacterEntrance`) | `videoShape: c.videoShape` onto the `characterEntrance` stage event. |
| 5 | `comic-episodes/src/timeline/characterStates.ts` | `VideoShape` import + `videoShape?` on `ResolvedCharacterState` + copy in `applyEntrance`. |
| 6 | `comic-episodes/src/dispatchers/VideoOverlayDispatcher.tsx` | `shape={state.videoShape ?? DEFAULT_VIDEO_SHAPE}` (kept the existing `"circle"` constant as the fallback, so unauthored video chars are unchanged). |

**Why entrance-only is correct:** `videoShape` is an entrance-time property. Rod enters twice (intro
span, exits, re-enters for closing); each `characterEntrance` carries its own shape, `applyEntrance`
sets it once, and the other mutators (`applyVariant`/`applyPosition`/`applyAction`) leave it
untouched, so it persists for that appearance. The listener moments author `videoShape: circle` but
Rod is speaker-gated (not rendered as video there), so those values are inert.

**The two failure modes the SOW warned about (both avoided):** editing resolve/emit but not the
`.strict()` schema → hard crash at IR load on the unknown key; editing the schema but not the
state-fold/dispatcher → silently stays circular. All edits shipped atomically; `verify.sh` asserts
every hop.

> **Reusable lesson (now proven twice — cf. cut 2 `resolve-clippath-fix`):** the compiler's
> *validate layer* (`02-validate.ts` `CharacterRef`) is a distinct, deliberately-loose type from the
> IR's `ResolvedCharacterSchema`. Any new per-moment character field must be added to **both**, or
> the resolve-layer read is `error`-typed. The SOW's 6-hop count missed this because it only traced
> the IR types, not the validate-layer interface the resolver actually reads from.

---

## §3 As-built architecture (divergences from Rev 20, all intentional)

The carry-forward design is intact: video overlays are characters (Rev 20 §5.1); a clip is a
`variant` (§5.2); shared contract not implementation (§5.3); the kinematics chain is reused (§5.4);
`audioSource` discriminates (§5.5); sticker policy lives in `StickerWrapper` (§5.8). **Six
divergences** from the written plan, each a deliberate as-built choice:

**DIVERGENCE 1 — video characters author normal `speech` moments, not `hold`.** Rev 20 §5.7 designed
"Case A = `audio.kind: hold` + a video character." As-built is cleaner: the author writes a **normal
`speech` moment** with the video character as `speaker`, and **04-resolve tags `audioSource:
"video"` by species** (infers `isVideoSource` from `speciesById`) and rewrites `audioFile` to the
recording. The synthetic-VoiceEvent-for-a-hold-moment machinery in Rev 20 §5.7/§6.5 was **not the
shipped path** — standard speech emission handles it, and the bubble emits via the normal
`buildBubbleEvents` speech branch. No special hold-video bubble case exists.

**DIVERGENCE 2 — non-speaking video character is hidden, not muted.** (Cut `speaker-only`.) Rev 20
§5.7 Case B said render the muted video; as-built **hides** it. The dispatcher filter is
`s.species === "video-human" && s.characterId === activeSpeaker`. (Also avoids resolving a clip the
silent listener ref doesn't have — its variant defaults to `"default"`, and there's no `default.mp4`
for Rod.)

**DIVERGENCE 3 — the bubble shows authored text, not the ASR transcript.** Rev 20 §6.6 specified the
ASR-join fills `event.text` only when empty. The fixture authors a placeholder line for Rod, so
`text` is non-empty → the join is skipped → the bubble shows the authored placeholder, while
`wordTimings` carry the actual spoken words. The operator reports the bubble as "correct," so this is
an **open product decision (§6), not a bug.**

**DIVERGENCE 4 — videoShape threading needed a 7th edit (02-validate).** See §2.

**DIVERGENCE 5 — scene auto-ambient is disabled system-wide.** (Cut `disable-scene-ambient`.)
`ambientFileFor` returns `null` for all scenes; `emitAmbientEvent` early-returns. Re-enable by
restoring the path in `ambientFileFor`. **Changes emit output → requires IR recompile.**

**DIVERGENCE 6 — unregistered variants resolve by convention at render.** (Cut
`resolve-video-convention`.) `resolveVideoAsset` derives `media/recordings/<id>/<variant>.mp4` when
`ROD_ASSETS` lacks the key; explicit registry entries still win. The seed `RodVariant` is only
`"default"`; `intro`/`closing` resolve via the convention helper, **not** the registry — so the
Seam-1 typecheck guard (Rev 20 criterion 8) does not actually constrain the real variants (§6.3).

**Path/convention reality (two roots, same file):**
- `$SA_MEDIA_ROOT = /Users/riverar/Documents/SA_Media`.
- **Extract** (`05.65`) reads `path.join(SA_MEDIA_ROOT, event.audioFile)` → `audioFile` is
  **SA_MEDIA_ROOT-relative**: `recordings/rod/<variant>.mp4`.
- **Render** (`resolveVideoAsset`) returns **publicDir-relative**:
  `media/recordings/rod/<variant>.mp4`, served via `staticFile()` through `public/media →
  $SA_MEDIA_ROOT`.
- Symlinks (Makefile): `public/media`, `public/compiled`, `public/recordings` → into `$SA_MEDIA_ROOT`.
- IR `schemaVersion: 3`. Fixture species: `video-human` (rod), `human` (profrod), `robot` (mator),
  `duck-mage` (quackster).

---

## §4 The proven end-to-end pipeline

Confirmed working on real footage, with shapes:

```
record (any device)
  → make normalize-recordings          # ffprobe-detect → canonical MP4/H264/AAC, sha-idempotent
  → author .md                          # video char = normal `speech` moment; videoShape per appearance
  → compile: 02-validate                # CharacterRef carries videoShape (readVideoShape narrow)
            04-resolve                   # audioSource=video by species; audioFile→recordings/<id>/<variant>.mp4; videoShape copied
            05-emit                      # speech VoiceEvent + bubble; characterEntrance carries species + videoShape
  → materialize: 05.5 translate
                 05.65 extract-video-audio    # ffmpeg MP4→WAV, sha-cached
                 05.6 synth               # SKIPS audioSource=video
                 05.7 align               # Speechmatics on WAV → wordTimings/durationMs (+text-join if empty)
                 05.8 retime              # rides through generically
  → link-media + link-compiled + link-recordings
  → remotion render:
       resolveVideoAsset (registry or convention) → publicDir path
       VideoOverlayDispatcher: species===video-human AND characterId===activeSpeaker (speaker-gated)
       characterStatesAt fold → state.videoShape → <VideoOverlay shape=…>   ← the cut we shipped
       each leaf wrapped in <Sequence from={enteredAtMs}>  (clip-local playback)
       EpisodeOutro as its own tail (content + OUTRO_DURATION_F)
```

**Re-run the fixture:**
```bash
# ⚠ Any compiler change (02-validate / 04-resolve / 05-emit) ⇒ the cached IR is stale.
# sourceHash keys on the .md, not on compiler logic. Delete it first:
rm -f .episode-cache/fixture-attention-video-overlay.ir.json
make episode-render episode=fixture-attention-video-overlay ratio=1x1
# Operator's clips: $SA_MEDIA_ROOT/recordings/rod/{intro,closing}.mp4
```
Render-only changes (dispatchers, leaves, loader) do **not** need a recompile. If shapes ever look
circular again, the IR was served from cache — delete it and re-render.

---

## §5 Acceptance — final reconciliation (Rev 20 §10)

| # | Criterion | Status |
|---|-----------|--------|
| 1 | `typecheck` 0 | ✅ |
| 2 | `lint:ci` 0 | ✅ |
| 3 | `viz-discovery-audit` finds `VideoOverlay` | ✅ |
| 4 | `make verify` 0 | ✅ |
| 5 | harness `video-overlay/default` renders | ✅ |
| 6 | harness `video-overlay/neutral-hold` renders | ✅ |
| 7 | **fixture renders end-to-end** | ✅ **exceeded — real footage, both clips, audio+caption+music+outro correct, + authored shapes (intro=rounded-rect, closing=sticker-card-tilted)** |
| 8 | variant w/o registry entry → typecheck error | ⚠️ type gate intact, but the convention helper resolves unregistered variants at render (§3 Div 6, §6.3) |
| 9 | non-existent variant in YAML → build error | ✅ (Seam 1) |
| 10 | missing MP4 → E default, W with `--allow-placeholders` | ✅ (Seam 2) |
| 11–13 | README sections + breadcrumb | ✅ |

Caveat on #7's "transcript bubble": it shows the **authored** line, not the ASR join, because the
author supplied placeholder text (§3 Div 3) — the open decision in §6.1.

---

## §6 Deferred product decisions (operator rules; NOT bugs, NOT T5 work)

1. **Bubble text source for video characters.** As-built, an authored non-empty line wins; the ASR
   transcript only fills an empty `text`. The fixture's own comment says the on-tape words should be
   the caption. If the operator wants *spoken* words to always drive the video bubble, change
   `05.7-align` to overwrite `text` for `audioSource === "video"` unconditionally — but **confirm
   first**, since it changes authored-caption behavior for all video moments (writers may
   intentionally clean up disfluencies).
2. **Reveal drift when authored ≠ spoken.** The bubble reveal uses `wordTimings` (actual tokens)
   against the displayed authored string; word-reveal can desync when take diverges from script. Not
   a problem at current clip lengths; watch it if a future script/take diverge a lot.
3. **`RodVariant` seed is just `"default"`.** Real variants (`intro`, `closing`) resolve via the
   convention helper, not the registry. To make the Seam-1 typecheck guard (criterion 8) actually
   constrain real variants, add `intro`/`closing` to `RodTypes.ts` + `ROD_ASSETS`. Otherwise the
   convention path silently accepts any variant name.
4. **Rod's role.** Locked cast: **rod = video-human HOST** (opens, poses the framing question,
   observes — *not* a teacher). **profrod = the drawn teacher.** Do not merge them or "fix" Rod into a
   teacher. (Rev 20 §6.1's draft bible said `role: teacher`; as-built role is host/narrator.)

---

## §7 Scheduled follow-ups & next work (all separate deliverables)

- **`convention-scaffolding-generator`** (Rev 20 §12.1, within 3 tarballs of T5): `make
  new-video-variant CHARACTER=<id> VARIANT=<id>` — adds the variant to the union + registry entry,
  scaffolds the recording dir, prints next steps. Would also subsume §6.3.
- **`convention-variant-coverage-invariant`** (within 5 of T5): `make verify-variant-coverage` walks
  every episode, asserts each `(characterId, variant)` has a registry entry / resolvable path.
- **Hygiene:** revert the `render-diagnostics` lint OOM workaround
  (`NODE_OPTIONS=--max-old-space-size=6144`) in **T16**.
- **Deferred T5 design (Rev 20 §12.2):** Case C (explicit video speaker) / Case D (multi-video
  parallel-stream); explicit `suppressBubble`/`suppressCaptions` flag; `voice.yaml` optionality for
  video species; MP4 metadata-only cache invalidation; build-time codegen for the Seam-1 refine when
  ≥3 video characters exist.

**Roster after T5 (next build tarball is T6):**
```
T5  phase-e1-video-overlay        ✅ DONE (this brief)
T6  phase-e2-paper-anchor         ← NEXT (independent of T5)
T9  phase-e5-point-cloud-diagram  pending
T10 code-block                    pending
T11 phase-e6-sequence-diagram     pending
T12 phase-e7-graph-diagram        pending
T13 probability-distribution      pending
T14 phase-e-compile-integration   pending
T15 Phase F TermBindingLimb       pending
T16 phase-z-lint-modernize        pending
```

---

## §8 Established patterns (reuse for all future cuts)

- **Validate layer ≠ IR layer.** A new per-moment character field must be added to **both**
  `02-validate.ts` `CharacterRef` *and* `episode-ir` `ResolvedCharacterSchema`, or the resolver's
  read is `error`-typed (TS2339 + no-unsafe-assignment). *This is the lesson the videoShape cut added
  — the SOW's hop count missed it.*
- **Resolve closures:** hoist `m.audio.<field>` to a `const` before using inside `.map`/`.find`/
  `.filter` — TS narrowing is lost in closures (cut `resolve-clippath-fix`).
- **Remotion clip offset:** late clips need `<Sequence from={enterFrame}>`; `OffthreadVideo`'s
  playhead is composition-frame-derived, and `trimBefore`/`trimAfter` only trim, they don't offset
  (cut `clip-time`).
- **Single source of truth for shared constants** beats duplicated literals that must silently agree
  (`outroTiming.ts`; the parallel inline `VideoShapeSchema` kept structurally identical to
  `VideoOverlay.tsx`'s union — verified member-by-member, no cross-package import to avoid coupling).
- **Compiler changes ⇒ recompile the IR** (delete the cache); render-only changes don't (§4).
- **Two roots, same file:** SA_MEDIA_ROOT-relative for extract, publicDir-relative for render,
  bridged by the `public/media` symlink.
- **Strict-schema gotcha:** every `@sa/episode-ir` schema is `.strict()`. Writing an un-declared key
  into the IR throws at `CompiledEpisodeSchema.parse()` (loader). Schema edit must precede/accompany
  any new emitted field.
- **Tarball discipline (~50 cuts have followed it):** idempotent installers gated on sentinels,
  `.bak` on first touch, `--check`/`--repo`/`--help`, `detect_repo` via `content-collections.ts`,
  breadcrumb to `.sa-applied-tarballs.log`, read-before-edit Python helpers that match a **unique
  anchor** and `fail()` loud (exit 3), and mock-test (apply + idempotent re-apply + paren/brace
  balance + verify) before shipping. For schema cuts, add a zod smoke test (valid passes, bad-enum
  fails, omitted-optional passes, unknown-key still rejected) and — for type-flow cuts — a real
  `tsc --noEmit` + `eslint --max-warnings=0` reproduction.

---

## §9 Handoff checklist for the next session

1. **T5 needs nothing.** Confirm: `cat .sa-applied-tarballs.log | tail -1` shows
   `phase-e1-video-overlay-videoshape-thread … applied`. If the operator re-rendered and shapes are
   right (intro=rounded-rect, closing=sticker-card-tilted), T5 is closed.
2. Confirm the tree is green (`make verify-full`, `make lint:ci`).
3. If the operator wants to act on §6 (bubble text source, `RodVariant` registry seeding), those are
   small, well-scoped cuts — raise them, don't guess the decision.
4. Otherwise the next **build** is **T6 `phase-e2-paper-anchor`** (independent of T5) — start a fresh
   SOW for it; do not stack onto T5.
5. Schedule the §7 follow-ups (`convention-scaffolding-generator` within 3, coverage invariant
   within 5) per Rev 20 §12.1.

When anything is ambiguous that this brief and the archived SOWs don't resolve — **ask the operator
before guessing.** That rule is why this feature shipped green across ~30 cuts.

---

*End of T5 closeout. Pairs with the archived SOW Rev 20 (original plan) and `SOW-videoshape-thread.md`
(the final cut, now shipped). Revs 18/19 are superseded history.*
