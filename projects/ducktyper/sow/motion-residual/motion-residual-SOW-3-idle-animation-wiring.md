---
sow: motion-residual
project: ducktyper
rev: a
n: 3
schema_rev: 17
seat:
incarnation: idle-animation-wiring-2026-08-17
created: 2026-08-17
updated: 2026-08-17
supersedes:
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-motion-residual-idle-wiring
branch: motion-residual/idle-animation-wiring
last_host: rodbot
last_head_sow_repo: self
last_head_work_repo: e8090007
issue_first: true
requested_by: "RULING-287-motion-residual-idle-animation-wiring-is-in-bounds.md (option A);
  motion-residual-SOW-2-matern-baked-channels.md §F names the concrete gap"
landing_commit: PLACEHOLDER_COMMIT / not-yet-merged (ducktyper@e8090007 on branch
  motion-residual/idle-animation-wiring, a fresh worktree off origin/main@20a31f37 — a Master
  merges this via the standard ritual, this stream does not merge to ducktyper main itself)
done_when: "the 4 standard gates are green (make hygiene-check, npm run typecheck, make
  lint-ci, make test — all confirmed exit 0 in the worktree, see ledger) AND the fixture render
  visibly differs from an unmodified-main render of the same episode at the same timestamps,
  confirmed by direct pixel comparison (ffmpeg PSNR + amplified diff), not merely asserted —
  DONE, see §D/§E below."
restaufwand: 3
ledger:
  - claim: "applyIdleAnimation (packages/comic-primitives/src/characterKinematics.ts) composes
      @sa/motion's baked Matern residual ADDITIVELY on top of the pre-existing sine-wave sway,
      via a new optional trailing `residual?: ChannelOffsets` parameter — omitting it (or
      passing an all-zero ChannelOffsets) is byte-identical to calling the function before this
      change"
    state: SHIPPED
    commit: ducktyper@e8090007
    check: "npm run test -w @sa/comic-primitives -> src/characterKinematics.test.ts 6/6 green,
      including an exact assertion that (withResidual.offsetX - baseline.offsetX) ===
      residual.x to 10 decimal places (the additive contract, not just 'it changed')"
    gate: "make test"
  - claim: "new packages/comic-primitives/src/idleResidual.ts bakes one episode's on-stage
      characters' four-channel residual deterministically from (episodeId, elementId, channel),
      using @sa/motion's ElementResidual/bakeElement/sampleBakedElement directly (the same
      pattern packages/motion/tests/bake.test.ts already exercises) — zero I/O, so it runs
      inside calculateEpisodeMetadata with no node:fs dependency, unlike the .actions.json
      sidecar stage 7 needs for exactly that reason"
    state: SHIPPED
    commit: ducktyper@e8090007
    check: "npm run test -w @sa/comic-primitives -> src/idleResidual.test.ts 11/11 green,
      including a same-seed-byte-identical determinism assertion, a different-elementId/
      different-episodeId divergence assertion, and a frame-to-frame variation assertion
      (distinct x-values across >45 of 90 sampled frames — not periodic/degenerate)"
    gate: "make test"
  - claim: "plumbing threaded end-to-end: loader.ts's calculateEpisodeMetadata bakes
      EpisodeProps.motion once per render (episode.meta.id as the seed, characterIds
      discovered from stageTimeline's characterEntrance events) -> EpisodeComposition.tsx
      forwards it -> CharacterDispatcher.tsx and VideoOverlayDispatcher.tsx each accept an
      optional `motion` prop, sample it per character per frame via sampleIdleResidual, and
      pass the result into applyIdleAnimation's new residual argument; CharacterAdapter.tsx
      (comic-slides pipeline) gets the same optional prop/call-site wiring for parity, though
      no caller threads it that far up yet (named restaufwand below)"
    state: SHIPPED
    commit: ducktyper@e8090007
    check: "npm run typecheck (repo-wide, all workspaces) -> exit 0; grep -n 'motion' packages/
      comic-episodes/src/EpisodeComposition.tsx packages/comic-episodes/src/dispatchers/
      CharacterDispatcher.tsx packages/comic-episodes/src/dispatchers/
      VideoOverlayDispatcher.tsx -> the prop appears at every declared interface AND every
      call site, not just the type"
    gate: "npm run typecheck"
  - claim: "the wiring visibly changes rendered pixels on a real fixture render, additively and
      only on the character sprite, confirmed by direct before/after frame comparison — not
      self-asserted"
    state: SHIPPED
    commit: ducktyper@e8090007
    check: "none — see §D/§E prose below for the full evidence chain (ffmpeg PSNR values,
      amplified diff images actually looked at, and baked residual values sampled at the exact
      extracted frames to tie the numeric and pixel evidence together); this is the DoD's
      genuinely-perceptual clause, not a runnable gate, per the sow-authoring skill's own
      guidance that a taste/visual claim gets an honest 'none — reason', not a fabricated
      command"
  - claim: "all 4 standard gates green in a fresh worktree (make hygiene-check, npm run
      typecheck, make lint-ci, make test)"
    state: SHIPPED
    commit: ducktyper@e8090007
    check: "make hygiene-check -> exit 0; npm run typecheck (repo-wide) -> exit 0 (after
      building the two pre-existing missing generated artifacts a fresh npm-ci worktree needs —
      npm run content:gen and npm run build -w @sa/brand — neither caused by this stream's
      changes, confirmed by diffing clean against the untouched primary worktree); make
      lint-ci -> exit 0 across every workspace including the three touched packages,
      zero errors zero warnings; make test -> exit 0, all suites including 81/81 in
      @sa/comic-primitives (up from 64/64 pre-stream)"
    gate: "make hygiene-check && npm run typecheck && make lint-ci && make test"
---

# SOW — motion-residual, Rev a: wiring the Matern residual into what a viewer actually sees

## A. Inbox check (mandatory first act)

`sow-lint --inbox motion-residual-idle-wiring` (run from inside `org/`, from a fresh
`sow-lint --locate` confirming there is no existing chain dir for this stream id — this is
the first SOW that creates one): 0 open, 0 answered-by-ruling, 0 resolved. No prior inbox
item to close. This SOW's own authorization comes from the spawn brief's named rulings, both
re-read in full before touching code:

- `RULING-287-motion-residual-idle-animation-wiring-is-in-bounds.md` — settles the SCOPE
  question SOW-2 §F escalated: wiring the new `@sa/motion` residual into
  `characterKinematics.ts`'s `applyIdleAnimation`, additively, is IN BOUNDS for the
  `motion-residual` charter. Option (A). Hard requirement carried forward verbatim: "the
  existing idle sway keeps working with the residual absent/disabled, not a hard replacement."
  Fence: no `@sa/episode-ir` schema edits, no calendar/temporal-ir-experiment code.
- `motion-residual-SOW-2-matern-baked-channels.md §F` — names the concrete gap precisely:
  `CharacterDispatcherProps` has no `actions` field today (so `EpisodeProps.actions` itself
  isn't threaded that far), meaning new plumbing is required, not reuse of dead plumbing; and
  names the two live mechanism options (bake-once-per-render via
  `calculateEpisodeMetadata`'s existing hook, vs. a new sidecar file parallel to
  `.actions.json`).

## B. What was read before touching code

Read fresh in this worktree (not assumed from the spawn brief, per its own explicit
instruction to re-verify since a sibling stream — `speechbubble-wobble-fix` — is
concurrently active in a different file of the same `comic-primitives` package):

- `packages/comic-primitives/src/characterKinematics.ts` in full — confirmed
  `applyIdleAnimation`'s exact signature, the sine-wave sway/breathe/coiling logic, and that
  it already imports `easeOutElastic`/`easeOutSpringAnticipate`/`lerp`/`remap` from
  `@sa/motion`, exactly as SOW-2 §F described.
- `packages/motion/src/{index,bake,channels,rng,cache,presets,anticipation}.ts` — the full
  public surface this stream consumes. `bakeElement`/`ElementResidual`/`createRng`/
  `NEUTRAL_PRESET` used directly; `presets.ts`'s own header already anticipates this exact
  caller shape ("a render composition root... passes the resulting MotionStylePreset into
  ElementResidual/bake").
- `packages/motion/tests/bake.test.ts` — the reference pattern this stream's
  `bakeIdleResidualForElement` mirrors almost exactly (precompute a full per-frame trace by
  stepping `ElementResidual` once per frame with per-channel seeded `Rng`, then decimate via
  `bakeElement`).
- The three real dispatcher call sites in full: `CharacterDispatcher.tsx`,
  `VideoOverlayDispatcher.tsx` (both `packages/comic-episodes/src/dispatchers/`), and
  `CharacterAdapter.tsx` (`packages/comic-slides/src/compositions/`) — confirmed each one's
  exact `applyIdleAnimation` call site and prop-threading shape before editing any of them.
- `packages/comic-episodes/src/loader.ts` (`calculateEpisodeMetadata`) and
  `EpisodeComposition.tsx` in full — confirmed `actions` is fetched but never forwarded past
  `EpisodeComposition` (SOW-2 §F's claim, re-verified directly, not assumed), and that
  `calculateEpisodeMetadata` is Remotion's `calculateMetadata` hook, called exactly once per
  render before the frozen render begins.
- `packages/episode-compiler/src/stages/07-emit-actions-json.ts` — read to understand exactly
  *why* `.actions.json` needs a real compiler stage (it loads YAML via `node:fs`, unavailable
  in the Remotion renderer's chromium context) — this is the fact that decided the mechanism
  choice below.
- `packages/episode-ir/src/schema.ts`'s `StageEventSchema` — confirmed `characterEntrance`
  events are the reliable, complete source of on-stage `characterId`s (every character fires
  exactly one before ever being positioned/exited).
- Dispatched a research-only subagent (Explore) to trace the exact composition-root call
  sites, prop shapes, and available seed values in both the comic-episodes and comic-slides
  pipelines before writing any plumbing — its findings (file:line citations for every claim
  above about `EpisodeComposition.tsx`, `PanelCore.tsx`, `ComicSlideCore.tsx`) matched what I
  independently re-read afterward; no code was written from the subagent's word alone.

## C. Mechanism choice: bake inside `calculateEpisodeMetadata`, not a new sidecar file

SOW-2 §F named two live options. This stream picked **bake-once-per-render via
`calculateEpisodeMetadata`'s existing hook**, in-memory, with no new file written to disk.
Reasoning:

`.actions.json` needs a real episode-compiler stage (`07-emit-actions-json.ts`) specifically
because it loads action-definition YAML via `node:fs` — and the Remotion renderer runs inside
headless Chromium, which cannot do that (documented in that file's own header, and again in
`characterKinematics.ts`'s RULING-115 s4(b) note on the identical constraint). Baking a
Matern residual has **zero I/O** — it is pure arithmetic over a seeded PRNG
(`@sa/motion/rng`'s vendored `SplitMix64`) — so it has no `node:fs` dependency and runs
directly inside `calculateEpisodeMetadata`, which Remotion already calls exactly once per
render, before the frozen render begins. That is the same "sample once, above the freeze
line" contract `bake.ts`'s own header requires, achieved with strictly less new surface than
option (b): no new sidecar file, no new compiler stage, no new file format to version, no new
place a `.motion.json` could drift from the IR it describes.

Concretely: `packages/comic-primitives/src/idleResidual.ts` (new) exports
`bakeIdleResidualForElement`/`bakeIdleResidualsForElements`/`sampleIdleResidual`.
`loader.ts`'s `calculateEpisodeMetadata` calls `bakeIdleResidualsForElements(episode.meta.id,
collectCharacterIds(episode), fps, durationInFrames)` and adds the result as a new optional
`EpisodeProps.motion: IdleResidualMap` field. `EpisodeComposition.tsx` forwards it to
`CharacterDispatcher`/`VideoOverlayDispatcher`, each of which samples per character per frame
via `sampleIdleResidual` and passes the four-channel offset into `applyIdleAnimation`'s new
trailing `residual?: ChannelOffsets` parameter. `CharacterAdapter.tsx` (the separate
comic-slides/per-slide-static pipeline) gets the identical optional prop and call-site wiring
for parity, but no caller threads a real baked map into it yet in this landing — see
restaufwand §G.

**Additive/absent-is-safe held everywhere, not just at the one function that matters most**:
`sampleIdleResidual(undefined, ...)` returns the zero `ChannelOffsets`;
`applyResidualOffset` (the new helper inside `characterKinematics.ts`) is a no-op when its
argument is `undefined`; every dispatcher's `motion` prop is optional; `EpisodeComposition`'s
existing `!episode || !actions` render-guard deliberately does NOT include `motion` in its
condition, so a render never blocks on the new field. Verified by test, not just by
inspection — see `characterKinematics.test.ts`'s "omitting residual entirely matches the
pre-existing sine-wave-only behavior" and "an all-zero residual produces the same result as
no residual" cases, both asserting exact equality, not approximate.

## D. Preset choice (RULING-285 §2's open descriptor-wiring question)

This landing hardcodes `@sa/motion`'s `NEUTRAL_PRESET` as the only preset in use — no new
descriptor-wiring built here. `presets.ts`'s own header (written by SOW-2, unmodified by this
stream) already states the intended caller shape precisely: "a render composition root...
passes the resulting MotionStylePreset into ElementResidual/bake in place of a
DEFAULT_*_PRESET." This stream *is* that render composition root, and it currently passes
`NEUTRAL_PRESET` unconditionally. Wiring a real universe-descriptor token through here is
named as follow-up restaufwand (§G below) — RULING-289 (filed concurrently with this stream's
own work, see §F) has independently already asked the *next* motion-residual stream to answer
this question explicitly rather than leave it implicit; this SOW states the current state
plainly rather than pretending it is decided.

## E. Fixture render and visual verification — the DoD's genuinely-perceptual clause

Reused the existing `981-fixture-matern-residual-channels` fixture (already compiled,
materialized, and rendered on `ducktyper` main by SOW-2 — real Rime TTS, real Speechmatics
ASR, one real character `profrod`, 30fps, 123.12s content). Confirmed via
`.episode-cache/981-fixture-matern-residual-channels.ir.json` that it has exactly one
`characterEntrance` event (`profrod`, `startMs: 0`) — a real, simple, character-bearing
episode, not a narration-only fixture.

**Before capture (critical: done BEFORE re-rendering, to avoid destroying the evidence)**:
the pre-existing render at
`/Users/rodbot/Documents/SA_Media/renders/episodes/981-fixture-matern-residual-channels/981-fixture-matern-residual-channels_9x16_social.mp4`
was SOW-2's own sine-wave-only render (42,769,848 bytes, md5 `ccb2036ac4...`, matching SOW-2's
own reported size exactly). Copied it to a safe scratchpad location, verified the md5 matched
post-copy, before ever writing to that path again.

**After render**: `make episode-render episode=981-fixture-matern-residual-channels
ratio=9x16` in this worktree (with this stream's wiring live). 3814/3814 frames rendered and
encoded, 907.5s wall time (slower than SOW-2's 605.2s — confirmed to be render contention from
3-4 concurrent sibling-stream renders active on the same machine during this session, not a
regression; same frame count, same episode). Output: 43,009,831 bytes, md5
`d60d7f2516ebc21...`, ffprobe-confirmed valid h264 1080x1920 30fps + aac, 127.189333s duration
— matching SOW-2's own reported 127.19s exactly, confirming identical content/timing, only the
per-frame character kinematics differ.

**Evidence chain, all genuinely executed, not asserted**:

1. `ffmpeg -ss 20 -frames:v 1` (and again at t=45) pulled matching frames from both the BEFORE
   and AFTER renders.
2. `ffmpeg ... -lavfi psnr` between BEFORE/AFTER at t=20 (cropped to the character region):
   PSNR ≈ 33.4dB average — real, measurable, non-infinite difference (infinite PSNR would mean
   byte-identical, i.e. no wiring effect).
3. An amplified difference image (`blend=all_mode=difference` + contrast boost) at t=20 shows
   a **clean edge-outline silhouette of ProfRod's entire body** (head, hair, glasses, shirt,
   the "Rod" text, arms) against a flat, zero-diff background and speech bubble — the
   diff is spatially localized exactly to the character sprite's transform, nothing else in
   the scene changed. Actually looked at (Read tool on the PNG), not just measured.
4. The same at t=45 (PSNR ≈ 29.7dB, a different, smaller-but-still-visible diff silhouette) —
   confirms the offset genuinely varies over time rather than being a fixed constant shift
   (a constant shift would give identical PSNR at every timestamp; it does not).
5. Directly sampled `sampleIdleResidual` at the exact frames extracted (600, 603, 606, 1350,
   1353, 1356 — matching t=20/20.1/20.2/45/45.1/45.2 at 30fps) using the same
   `bakeIdleResidualsForElements('981', ['profrod'], 30, 3814)` call the render itself makes.
   Values: t=20s → x≈-0.50px, y≈1.21px, rot≈-0.28°; t=45s → x≈-0.18px, y≈1.00px, rot≈0.29°,
   scale≈+0.44%. These are SMALL (by design — the charter's own "amplitude is much smaller
   than intuition suggests, always tune down" caveat, and `NEUTRAL_PRESET`'s deliberately tiny
   sigma values), continuous across adjacent frames (not jumping discontinuously — the
   Catmull-Rom reconstruction promise held), and DIFFERENT between the two timestamps — tying
   the numeric bake output directly to the two different-magnitude visual diffs observed.

**Honest characterization**: the difference is real, measurable, correctly localized, and
time-varying — proven, not asserted. It is also SMALL — sub-pixel-to-low-single-digit-pixel
offsets and sub-degree rotations at `NEUTRAL_PRESET`'s amplitude, which is why a single static
frame comparison at full-screen resolution reads as "looks the same" on casual inspection (the
PSNR/diff-image evidence above is what actually surfaces it, not the naked eye at a glance —
see §F below for why this matters to the concurrently-filed RULING-289). This SOW does NOT
claim an operator's-eye verdict on whether the amplitude is well-chosen — that is explicitly
RULING-289's protocol's job (halve-then-halve-again, judged at delivery resolution, watched
against an OFF version), not self-certifiable here, and not this stream's charter (RULING-287
authorized WIRING, not TUNING).

## F. A scope-boundary fact discovered mid-stream — named, not resolved unilaterally

While filing this SOW, `org/` was re-pulled and two new documents appeared, filed by Master
at 2026-08-17 20:03:14 (before this stream's own commit at 20:08:03):

- `RULING-289-motion-residual-operators-eye-verdict-protocol-and-remaining-gaps.md` — the
  operator's own delivered review of the `981-fixture-matern-residual-channels` render,
  including a real amplitude-judgment protocol and five concrete named gaps (symmetry
  decorrelation, legibility-surface exclusion, clamp bind-rate instrumentation, the
  preset-location answer, and the tuning pass itself).
- `Charter-motion-residual-tuning-symmetry-legibility-clamp-instrumentation.md` (n:5) —
  authorizes the follow-up work RULING-289 names. Filed on `main` directly, status ACTIVE, no
  stream has claimed it yet as of this filing.

**The fact worth naming precisely**: RULING-289's eye-verdict was necessarily delivered
against SOW-2's OWN render — the sine-wave-only one, the exact render this SOW's own §E
captured a byte-for-byte copy of BEFORE overwriting it. Timestamp-confirmed: RULING-289
landed at 20:03:14; this stream's wiring did not exist on any branch, committed or not, until
20:08:03, and was never on `main` at any point RULING-289 could have reviewed it. SOW-2 §H
said this explicitly at the time: "ProfRod's on-screen idle sway in this render is the
PRE-EXISTING characterKinematics.applyIdleAnimation sine-wave sway... not the new residual."
RULING-289's own protocol (on/off comparison, amplitude halving, delivery-resolution viewing)
is written to be run against a render where the residual actually drives visible motion — which
did not exist until this stream landed it.

**This is not a blocker and not something this stream decided unilaterally.** This SOW does
not claim RULING-289 is satisfied by this landing (it plainly is not — none of its five named
gaps are addressed here; that is charter n:5's job, not this SOW's). It also does not claim
this landing needs a NEW ruling to proceed (RULING-287 already authorized exactly this
wiring, independent of RULING-289's separate, later-filed, larger-scoped tuning charter). What
it does state, for whichever stream picks up charter n:5's tuning work: **the fixture that
tuning pass's on/off comparison should render is the one THIS stream produced** (or a fresh
render off this stream's merged wiring), not a re-run of the pre-wiring 981 render RULING-289
already reviewed — otherwise the "on" render and the "off" render would be identical, since
the residual was never actually driving anything in the "on" case reviewed so far. Naming this
precisely here so the next stream doesn't have to re-derive it from timestamps.

## G. `restaufwand:` — what is genuinely left (3, and why each item is real, not padding)

1. **`CharacterAdapter.tsx` (comic-slides pipeline) has the optional `motion` prop and correct
   `sampleIdleResidual` call site, but no caller threads a real baked map into it yet** —
   `PanelCore.tsx` → `ComicSlideCore.tsx` don't pass `motion` down, so every comic-slides
   render today gets the safe zero-offset default. This pipeline is not the one RULING-287's
   DoD's fixture-render clause targets (that is the IR/moments episode pipeline,
   comic-episodes), so it was deliberately not the priority this landing, but it is real,
   named, uncompleted work — the natural seed values (`protocol.slug` + `slide.id`) are
   already identified in this SOW's §B research and in `PanelCore.tsx`'s own scope.
2. **RULING-289's charter n:5 (tuning, symmetry decorrelation, legibility-surface exclusion,
   clamp bind-rate instrumentation, the preset-location answer) is genuinely unclaimed and
   unbuilt** — not this stream's charter (RULING-287 authorized wiring, not tuning), but named
   here per §F so the next stream inherits the exact scope-boundary fact rather than
   rediscovering it.
3. **The universe-descriptor wiring for `MotionStylePreset`** (§D) — `NEUTRAL_PRESET` is
   hardcoded at the one call site (`loader.ts`'s `calculateEpisodeMetadata`) that would need
   to change to thread a real descriptor token through; the shape is ready (per `presets.ts`'s
   own header), the wiring itself is not built.

## H. Gates run (this worktree, fresh `git worktree add` off `origin/main@20a31f37`)

Never the shared primary checkout (`/Users/rodbot/code/zeroemployeeorg/ducktyper`), per this
project's standing worktree discipline. `.env` symlinked (never copied) to the primary
worktree's `.env`, matching every sibling worktree's existing symlink target — confirmed via
`readlink`, never read the file's contents directly (that action is denied by this session's
own permission mechanism, correctly, per RULING-261).

- `npm ci` + `make link-fonts link-media link-compiled link-music link-sfx` — clean.
- `npm run content:gen` + `npm run build -w @sa/brand` — two generated-artifact build steps a
  fresh `npm ci` worktree needs that the primary worktree already had cached (`dist/` for
  `@sa/brand`, `.content-collections/` for the content-collections codegen); confirmed via a
  clean `git status --short` on both directories that these are pre-existing environment
  provisioning gaps, not anything this stream's code changes caused — the primary worktree's
  `npm run typecheck -w @sa/episode-visuals -w @sa/image` passes without needing either step,
  because it already has both artifacts on disk from a prior session.
- `make hygiene-check` → exit 0.
- `npm run typecheck` (repo-wide, every workspace) → exit 0, including the three touched
  packages (`@sa/comic-primitives`, `@sa/comic-episodes`, `@sa/comic-slides`) and every
  downstream consumer.
- `ESLINT_STRICT=1 npx eslint <touched files> --max-warnings=0 --no-cache` → one real finding
  caught and fixed by hand, not blindly autofixed: `sonarjs/no-duplicate-string` on
  `idleResidual.test.ts`'s twelve-times-repeated `"981-fixture"` literal, fixed by hoisting a
  named `EPISODE_ID` constant.
- `make lint-ci` (repo-wide) → exit 0, zero errors, zero warnings, every workspace including
  the three touched packages.
- `make test` (repo-wide) → exit 0. `@sa/comic-primitives` grew from 64/64 to 81/81 tests (17
  new: 11 in `idleResidual.test.ts`, 6 in `characterKinematics.test.ts`), both new files
  colocated per this package's own house pattern (`flinch.test.ts`'s precedent). Confirmed by
  reading the actual test-runner output, not a summary line.
- Re-ran all four gates a second time AFTER the commit (pre-commit hook ran `eslint --fix` +
  `prettier --write` on staged files) to confirm the auto-formatting didn't silently break
  anything — all four still exit 0.

## I. Scope discipline held

Did not touch `packages/episode-ir` in any way (schema, types, or otherwise) — grep-confirmed
against `git status --short` and the final commit's diff stat. Did not touch any
calendar/corridor/reservation/temporal-ir-experiment code — that lane is untouched, confirmed
by diff stat (only `comic-episodes`, `comic-primitives`, `comic-slides` files changed). Did
not touch `packages/comic-primitives/src/{organicBubbleGeometry.ts,organicBubbleBody.tsx,
SpeechBubble.tsx,organicBubbleBody.test.tsx}` — the concurrent `speechbubble-wobble-fix`
stream's exclusive files within the same package — confirmed by `git diff --stat` naming
exactly `characterKinematics.ts`, `characterKinematics.test.ts`, `idleResidual.ts`,
`idleResidual.test.ts`, `index.ts`, and `package.json` as this stream's only
`comic-primitives` edits; `organicBubbleBody.test.tsx`'s 46 tests were observed passing
unmodified in this stream's own test runs (confirms no bleed-over, in either direction). Did
not touch `packages/image/` — the concurrent `image-bundle-cdp-fix` stream's exclusive scope.
No credentials committed; `.env` symlinked, never copied, never read. One work repo only
(`ducktyper`).

Did not commit the regenerated `.episode-cache/*.ir.json` /
`packages/assets/public/episodes/*.{ir,actions}.json` artifacts from re-running
`episode-materialize`/`episode-render` — diffed them and confirmed the only changes are
non-semantic re-compile noise (a worktree-local `sourcePath`, a fresh `generatedAt`
timestamp, and a randomized music-track pick unrelated to this stream's code) — committing
them would be confusing unrelated churn on top of the real change. Left them as local,
uncommitted state in this worktree; a Master doing the merge can regenerate them fresh against
whatever `main` looks like at merge time if a real render is needed there.

## J. Channel audit (mandatory)

All decisions/ruling-requests this session are filed in the SOW chain: yes. This stream had no
open ruling-request of its own — both `RULING-287` and `SOW-2 §F` were already-answered
authorization this stream cited and worked from. The one genuinely new fact discovered
mid-stream (§F above — RULING-289's eye-verdict necessarily reviewed the pre-wiring render) is
recorded here, in this SOW, plainly, rather than resolved silently or left for a future stream
to rediscover from timestamps.

## K. Resume pointer

Branch `motion-residual/idle-animation-wiring`, worktree
`/Users/rodbot/code/zeroemployeeorg/ducktyper-motion-residual-idle-wiring`, HEAD
`e8090007` (not yet merged to `ducktyper` main — a Master merges via the standard ritual).
Next work, in priority order: (1) whichever stream claims charter n:5
(`Charter-motion-residual-tuning-symmetry-legibility-clamp-instrumentation.md`) should render
its on/off comparison against THIS stream's wiring, not a re-run of the pre-wiring fixture —
see §F; (2) thread `motion` through the comic-slides pipeline's `PanelCore.tsx`/
`ComicSlideCore.tsx` if that pipeline ever needs the residual too (§G item 1); (3) the
universe-descriptor preset wiring (§G item 3, §D) — likely folds naturally into charter n:5's
own item (e), which asks the same question.
