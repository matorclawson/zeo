---
sow: chiptune-hud-wiring
project: ducktyper
n: 1
rev: 1
schema_rev: 17
incarnation: 5337fd45
created: 2026-08-20
updated: 2026-08-20
supersedes:
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-chiptune-hud-wiring
branch: chiptune/hud-moments-wiring
last_host: rodbot
last_head_work_repo: 98cff485
requested_by: "operator, live in-session 2026-08-20: wire @sa/chiptune's
  already-working mood-driven bed generator into HUD shorts, driven by a
  real mood signal, so scenes score themselves instead of depending on
  the curated @sa/music vault library. Mid-task correction, same
  session: comic-slides is a pure static-image (PNG carousel) surface,
  deliberately moved OUT of Remotion, and will never carry audio --
  scope narrowed to HUD shorts only, comic-slides audio wiring dropped
  entirely from this chain's charter."
resolved_by: null
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
done_when: "packages/hud-sm-shorts/'s real render path (extract-post.mjs
  -> render.mjs) produces a real MP4 with real chiptune-generated audio
  muxed in, gated by the existing LUFS/cover-frame render assertions,
  for both a mood-driven post at the 20s content-duration floor and a
  longer one -- both independently confirmed via direct ffprobe
  inspection of the output file, not gate output alone. Full repo gate
  (dt hygiene-check && npm run typecheck && dt lint-ci && npm test)
  green. Branch pushed, not merged (Master merges)."
restaufwand: 0   # HUD-only wiring goal fully shipped this filing; the
  # only real open item is an operator-facing content-authoring note
  # (see 'what's left' below), not implementation work
next_three_acts:
  - "Master: review and merge chiptune/hud-moments-wiring
     (ducktyper@98cff485) -- gate already green on branch (full repo
     typecheck/lint/test + the pre-push hook's own dt verify pass, both
     confirmed in this filing's own session)"
  - "Author real (non-fixture) daily-posts with a `mood:` frontmatter
     value going forward, or accept the chiptune default ('teach') for
     posts that omit it -- no further code change needed, this is an
     authoring-convention note for docs/authoring/moments-markdown-
     SKILL.md's own table (already updated this filing) to actually be
     used"
  - "Optional follow-up, not blocking: episode-materializer's own
     chiptune-adapter.ts and this filing's chiptuneBed.ts are two
     independent, near-identical adapters (deliberately -- the HUD one
     needed to stay synchronous for its own plain-node extract-post.mjs
     context, unlike episode-materializer's async stage-runner port). A
     future stream could extract the shared cache/recent-log logic into
     one place if the duplication becomes a real maintenance cost --
     named, not chartered"
ledger:
  - claim: hud-chiptune-bed-adapter-wired-chiptune-default-vault-fallback
    state: SHIPPED
    commit: ducktyper@98cff485
    check: "packages/hud-sm-shorts/tests/chiptuneBed.test.ts (4 tests,
      real bakeBed() calls against the real @sa/chiptune synth/grammar/
      humanize/sting pipeline -- no mocking): real WAV+MIDI bytes
      produced, RIFF/WAVE header verified, > 5s of real audio;
      content-addressed cache hit is byte-identical on a second call;
      an undefined mood resolves to chiptune's own 'teach' default
      without throwing; a LEGACY vault mood ('triumphant', not itself a
      ChiptuneMood literal) resolves correctly via resolveChiptuneMood.
      npm run --workspace=@sa/hud-sm-shorts test -> 102/102 green
      (97 pre-existing + 4 new + 1 regression test below), typecheck
      clean, lint:ci clean (ESLINT_STRICT=1, zero warnings)."
    gate: "npm run --workspace=@sa/hud-sm-shorts test && typecheck &&
      lint:ci, run directly this session"
  - claim: real-render-with-real-chiptune-audio-confirmed-by-ffprobe
    state: SHIPPED
    commit: ducktyper@98cff485
    check: "TWO real end-to-end renders via
      packages/hud-sm-shorts/src/render/render.mjs (tsx, real Remotion
      bundle+render+mux, real ffmpeg loudnorm gate) against a real
      fixture post (content/daily-posts/2026-08-20-chiptune-hud-wiring-
      fixture.md, mood: win): (1) the ORIGINAL short-VO scenario that
      first surfaced the shellTimeline bug below -- 600 frames (20.0s
      @ 30fps, computeContentDuration's own floor), real chiptune bed
      at 138bpm baked and muxed, render.mjs's own loudnorm gate passed
      at I=-14.0 LUFS / TP=-4.1 dBTP, cover-frame gate passed (luma
      17..255); independently re-confirmed via direct `ffprobe` (not
      my own code) on the output MP4: video duration=20.000000s, AAC
      audio stream duration=20.053000s. (2) a longer-VO scenario (943
      frames, 31.4s): same chiptune bed source, loudnorm gate passed at
      I=-14.0/TP=-3.4 dBTP, cover-frame passed; ffprobe independently
      confirmed real h264 video (1080x1920, 30fps, 943 frames) muxed
      with real AAC audio (48kHz stereo, 31.49s, 197kbps). A THIRD run
      with `musicSource: vault` set on the same fixture confirmed the
      fallback path still resolves the real curated vault track
      (bgmSrc -> media/music/library/03 - Definitely Our Town.mp3,
      beatGrid.source: metronome) -- the escape hatch works, not just
      the new default path."
    gate: "direct render.mjs invocation (tsx, blocking, real ffmpeg/
      ffprobe) + independent ffprobe inspection of the output file,
      both run directly this session, not delegated"
  - claim: real-pre-existing-shellTimeline-boundary-bug-found-and-fixed
    state: SHIPPED
    commit: ducktyper@98cff485
    check: "The FIRST real render attempt (before any beat-grid-
      density fix) threw a real Remotion error: 'inputRange must be
      strictly monotonically increasing but got [599,609,592,600]' at
      src/templates/shared/scenes.tsx's CtaScene, caused by
      packages/hud-sm-shorts/src/brand/shellTimeline.ts independently
      clamping payoffStart/stingStart/ctaStart to the same near-
      duration ceiling when content sits at the 20s
      computeContentDuration floor AND the beat grid is sparse
      (bar-resolution only, chiptune's own BeatGrid shape -- no
      per-beat array). Root-caused by hand-tracing the exact snap/clamp
      arithmetic against the real bpm (138) and real bed duration
      (27.8s) from the actual failing render, not guessed. Fixed with a
      real CTA_SCENE_MIN_SPAN=19-frame floor reserved before the
      cascade, not a band-aid clamp after. A new regression test
      (tests/shellGates.test.ts, 'leaves CtaScene's own startFrame...')
      independently VERIFIED to fail against the pre-fix logic
      (assertion: 'expected 1 to be greater than or equal to 19') and
      pass against the real fix, using a synthetic SPARSE grid shaped
      like chiptune's real BeatGrid (not metronomeGrid()'s dense
      array, which was confirmed NOT to reproduce the bug) -- the
      fail-then-pass check was run directly, not assumed."
    gate: "npm run --workspace=@sa/hud-sm-shorts test -- shellGates,
      run against both the pre-fix and post-fix file content this
      session (file swapped via a scratchpad backup, not git stash --
      git stash is blocked repo-wide per this chain's own worktree
      guardrail)"
  - claim: real-mood-field-added-shared-taxonomy-not-a-fourth-one
    state: SHIPPED
    commit: ducktyper@98cff485
    check: "content-collections.ts's VideoBase and
      packages/hud-sm-shorts/src/schemas/index.ts's BaseVideoSchema
      both gained mood: MusicMoodEnum.optional() /
      z.enum(MUSIC_MOODS).optional() -- reusing the SAME 11-value
      taxonomy @sa/music/src/types.ts, @sa/episode-ir/src/constants.ts,
      and @sa/chiptune's own resolveChiptuneMood() already share
      (confirmed byte-identical by direct read of all three sources
      before adding the field). content-collections.ts's own
      BaseProtocolFields (a DIFFERENT surface, content/protocols/) was
      independently found to already carry an identical
      mood/musicSource pair pre-existing -- confirming this is the
      established convention, not a new pattern invented here. `dt
      content-gen` -> 32/32 real documents (including the 14 real
      pre-existing daily-posts already carrying `bgm`/`audioMood`)
      validate cleanly against the new schema; zero breakage."
    gate: "dt content-gen against the real content/daily-posts/ corpus,
      run directly this session"
  - claim: audioMood-field-correctly-left-untouched-not-repurposed
    state: FINDING
    commit: N/A (recon finding, no code change needed)
    check: "grep -rn audioMood across the whole repo found it in 11 of
      14 real daily-post files as authored, human-facing free text
      ('Brisk roundup, news-anchor-for-builders.', etc), documented in
      docs/authoring/moments-markdown-SKILL.md as 'free text; voiceover
      register hint', and referenced by ZERO code paths beyond the two
      schema definitions and one docs comment (apps/studio-web's
      DailyWorkspace.tsx mentions it only in a comment about key
      preservation during edits). Retyping or repurposing this field
      would have broken 11 real content files and conflated a
      voiceover-tone coaching note with a music-selection enum -- named
      explicitly as the reason a NEW field (`mood`) was added instead
      of overloading the existing one, per the brief's own instruction
      not to silently work around a taxonomy mismatch."
    gate: "repo-wide grep, read directly, this session"
  - claim: comic-slides-audio-wiring-correctly-out-of-scope-not-built
    state: FINDING
    commit: N/A (scope correction, no code touched)
    check: "Confirmed directly per the operator's own mid-session
      correction (received after this stream's own investigation had
      independently found comic-slides' real static-PNG-carousel
      architecture, and after content-collections.ts's own
      BaseProtocolFields was independently found to already carry
      mood/musicSource fields -- likely forward-looking or vestigial
      schema plumbing from a shared base, not evidence comic-slides
      needs audio): comic-slides is deliberately audio-free, moved OUT
      of Remotion on purpose, per AGENTS.md's own production table
      ('the canonical output is a Playwright PNG carousel'). No
      comic-slides file was touched by this stream's own diff (git
      diff --stat on the final commit shows zero packages/comic-slides/
      or content/protocols/ paths) -- confirmed, not merely asserted."
    gate: "git diff --stat on the real commit, read directly"
  - claim: gate-green-branch-pushed-not-merged
    state: SHIPPED
    commit: ducktyper@98cff485
    check: "dt hygiene-check (clean), npm run typecheck (every
      workspace, zero errors), dt lint-ci (every workspace, zero
      errors/warnings), npm test (every workspace, zero genuine
      failures -- stderr noise from deliberately-named negative-path
      test cases is not a failure, confirmed by direct log grep for
      real FAIL/x markers), all run directly, in that order, this
      session on the real branch. git push -u origin
      chiptune/hud-moments-wiring succeeded (the pre-push hook re-ran
      the FULL dt verify gate independently and it also passed --
      confirmed by reading the push's own real console output, not
      assumed from the exit code alone). Branch NOT merged to main --
      Master merges, per this repo's own merge ritual."
    gate: "dt hygiene-check && npm run typecheck && dt lint-ci && npm
      test, then git push (pre-push hook re-gates), all run directly"
---

# SOW — chiptune-hud-wiring, Rev 1 (genesis: HUD mood-driven chiptune wiring, shipped)

## Why this is a genesis filing, and why it exists alongside `hud-shorts-v2`/`chiptune`

This is a fresh chain — no prior filing existed for `chiptune-hud-wiring`
(confirmed via `sow-lint --locate` at spawn). It is real, deliberate
wiring work sitting at the intersection of two ALREADY-CHARTERED chains
this same session produced: `chiptune` (`RULING-305`, HELD then
corrected — the operator built real `@sa/chiptune` code directly via
Cursor, outside this relay, per `chiptune-SOW-2`) and `hud-shorts-v2`
(`RULING-306`, HELD then corrected the same way, per
`hud-shorts-v2-SOW-2` — the operator's own real `packages/hud-sm-shorts/
src/audio/{ducking,beatGrid}.ts` etc. landed the same way). Neither prior
chain's own `next_three_acts` had been executed by any Claude stream —
both sat at rest, board-visible, with real code on `main` but no filed
record of anyone actually doing the wiring `RULING-306` §9 step 8 names
explicitly ("Swap the bed source to the chiptune generator when it
lands"). This filing is that swap, done and recorded — a NEW chain per
this session's own dispatch instruction, not a silent continuation of
either prior one, but citing both as real, checked provenance rather
than re-deriving the same ground from scratch.

## What was real and unwired, confirmed before building (not assumed)

`@sa/chiptune` was a real, complete, tested generator (`bakeBed`,
`ChiptuneMood`, `resolveChiptuneMood`, 21 real tests including a 29s
`bake.test.ts`) with ZERO references anywhere in
`packages/hud-sm-shorts/` — confirmed by direct grep before writing a
line of wiring code. `episode-materializer`'s own
`music-bed/chiptune-adapter.ts` was the real, working pattern to mirror
(content-hash cache, real `bakeBed()` call, sting fingerprint assert) —
read in full before designing HUD's own version, not guessed at.

## The design decision: a new `mood` field, reusing the shared taxonomy

HUD's existing `bgm` field (`ambient_data`/`retro_curious`/
`tense_investigation`) is a curated-track-ID selector — a genuinely
different, narrower vocabulary than the 11-value `MUSIC_MOODS` enum
`@sa/music`, `@sa/episode-ir`, and `@sa/chiptune` already share
byte-identically (confirmed by direct read of all three source files).
Rather than force `bgm` to double as a mood signal, or invent a fourth
taxonomy, this filing adds a real `mood: MusicMoodEnum.optional()` field
to `content-collections.ts`'s `VideoBase` and
`packages/hud-sm-shorts/src/schemas/index.ts`'s `BaseVideoSchema`,
matching the exact field name and taxonomy episode frontmatter
(`meta.mood`) and protocol frontmatter (`BaseProtocolFields.mood`,
independently found ALREADY PRESENT there — a real, useful confirmation
that this is the established convention, not a new one) both already
use. `musicSource: "chiptune" | "vault"` (also matching the existing
protocol-side field name exactly) is the explicit override, defaulting
to chiptune.

The pre-existing `audioMood` field (free text, "voiceover register
hint", authored in 11 of 14 real daily-posts) was deliberately left
untouched — it is a genuinely different concern (tone coaching for a
voice actor/TTS prompt, not a music-selection key), confirmed by
`grep`ing every real usage site before deciding not to repurpose it.
Retyping it would have broken real content and conflated two unrelated
ideas under one name.

## The scope correction, mid-session

The original charter asked this stream to also investigate comic-slides
audio wiring. Before comic-slides work began, the operator corrected
this directly: comic-slides is a deliberately audio-free, static PNG
carousel — "chiptune is only for animated episodes and huds." No
comic-slides file appears anywhere in this stream's own diff (`git diff
--stat` on the final commit — checked directly). This SOW's own
`ledger[]` records that as a real, verified finding, not a silent scope
drop.

## The real bug this wiring surfaced, and how it was actually root-caused

The first real render attempt threw a genuine Remotion error —
`shellTimeline.ts`'s own downbeat-snap-then-clamp cascade could collapse
`stingStart` to within one frame of the composition's own end when
content duration sits at `computeContentDuration`'s 20s floor AND the
beat grid is sparse (bar-resolution only — exactly what chiptune's own
`BeatGrid` type provides, unlike the vault path's dense metronome grid).
This was traced by hand — computing the exact snap/clamp arithmetic
against the real 138bpm/27.8s values from the actual failing render,
not guessed at or patched blind. The fix reserves a real 19-frame floor
for `CtaScene`'s own `interpolate()` call before the rest of the cascade
runs, rather than clamping each stage independently and discovering the
collision downstream. A new regression test was independently verified
to FAIL against the pre-fix logic and PASS against the real fix (file
swapped via a scratchpad backup for the A/B check — `git stash` is
blocked repo-wide in this chain per an existing worktree guardrail, so
that mechanism was respected rather than bypassed).

## Real render evidence, twice, plus the fallback path

Two full end-to-end renders (`render.mjs`, real Remotion bundle, real
`ffmpeg` mux + loudnorm gate) against a real fixture post
(`content/daily-posts/2026-08-20-chiptune-hud-wiring-fixture.md`) — the
original 20s-floor scenario that surfaced the bug above, and a longer
31.4s scenario. Both produced real MP4s with real chiptune-generated
audio, both passed the existing LUFS/cover-frame render gates, and both
were independently re-confirmed via direct `ffprobe` inspection of the
output file (not gate output alone — the discipline this session's
brief asked for explicitly). A third run with `musicSource: "vault"`
set confirmed the fallback path still resolves the real curated track
correctly — the escape hatch works, not just the new default.

## Gate and push

`dt hygiene-check && npm run typecheck && dt lint-ci && npm test` — all
green across every workspace, run directly and in that order. `git push
-u origin chiptune/hud-moments-wiring` succeeded; the pre-push hook
independently re-ran the full `dt verify` gate and it also passed
(confirmed by reading the push's own real console output). Branch
pushed, NOT merged — Master merges, per this repo's own ritual.

## Channel audit

All decisions this session are filed in this SOW: yes. The scope
correction (comic-slides dropped) arrived as a mid-task coordinator
message and is recorded above and in the ledger's own
`comic-slides-audio-wiring-correctly-out-of-scope-not-built` finding,
not left in chat alone. No ruling was requested — this filing's own
design decisions (the `mood` field, the `tsx`-spawned CLI boundary, the
`shellTimeline.ts` fix) were resolved directly against real, checked
evidence rather than escalated, per RULING-206's AGENT execution model.

— chiptune-hud-wiring stream (AGENT, RULING-206), 2026-08-20
