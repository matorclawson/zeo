---
sow: hud
project: ducktyper
rev: d
n: 4
schema_rev: 17
genre: sow
created: 2026-08-17
updated: 2026-08-17
supersedes: hud-SOW-3-status-verification.md
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-hud-format-cut
branch: feat/hud-8b-job-spotlight
last_host: matormini-01.local
last_head_sow_repo: self
last_head_work_repo: adfd2760d6980f6dd3d2435891e701e2fa68fdd1
ledger:
  - claim: hud-8b-job-spotlight-format-shipped
    state: SHIPPED
    commit: adfd2760d6980f6dd3d2435891e701e2fa68fdd1
    check: "cd /Users/rodbot/code/zeroemployeeorg/ducktyper-hud-format-cut && export SA_MEDIA_ROOT=/Users/rodbot/Documents/SA_Media && make hud-sm-shorts-still post=2026-08-17 format=9x16 frame=60 → real PNG at $SA_MEDIA_ROOT/renders/comics/2026-08-17/2026-08-17_9x16_poster.png, JobSpotlight-916 composition, visually verified (headline/company/location/kicker render correctly per the new schema fields)"
    gate: "real render (RULING-205 A2 experiment), not a diff"
  - claim: hud-8b-full-mp4-rendered
    state: SHIPPED
    commit: adfd2760d6980f6dd3d2435891e701e2fa68fdd1
    check: "make hud-sm-shorts-render post=2026-08-17 format=9x16 quality=social → $SA_MEDIA_ROOT/renders/comics/2026-08-17/2026-08-17_9x16_social.mp4, 1749 frames, 8.3MB, real ffmpeg encode"
    gate: "real render"
  - claim: fixture-episode-953-renders-through-real-episode-pipeline-with-hud-embed-visible
    state: SHIPPED
    commit: adfd2760d6980f6dd3d2435891e701e2fa68fdd1
    check: "make episode-compile episode=953-fixture-hud-job-spotlight-embed && npx tsx packages/comic-episodes/src/render/render.mjs --episode=953-fixture-hud-job-spotlight-embed --ratio=9x16 --quality=social --skip-compile → real mp4 at $SA_MEDIA_ROOT/renders/episodes/953-fixture-hud-job-spotlight-embed/953-fixture-hud-job-spotlight-embed_9x16_social.mp4 (2.5MB, 210 frames); ffmpeg-extracted frame at t=1.6s VISUALLY shows the hudclip video overlay painting the actual JobSpotlight-916 render (headline 'Founding Agent Engineer', 'We're Hiring' kicker, company/location line) inside the episode, composited with a drawn character's speech bubble and captions"
    gate: "real render, visually inspected — not asserted from IR alone"
  - claim: brand-descriptor-format-count-tests-fixed
    state: SHIPPED
    commit: adfd2760d6980f6dd3d2435891e701e2fa68fdd1
    check: "npm run test -w @sa/brand-descriptor → 23/23 passed (was 21/23; the 2 failures were the pre-existing hardcoded toHaveLength(8) assertions, legitimately broken by the 9th format)"
    gate: "vitest"
  - claim: all-four-gates-green
    state: SHIPPED
    commit: adfd2760d6980f6dd3d2435891e701e2fa68fdd1
    check: "make hygiene-check → clean; make lint-ci → 0 errors (one transient failure under concurrent system load, reproduced clean on retry with --no-cache); npm run typecheck (full workspace) → 0 errors; make test (full workspace) → 0 errors after the brand-descriptor test fix"
    gate: "make hygiene-check && make lint-ci && npm run typecheck && make test"
---

# SOW — `hud` — Rev D: HUD-8b (job-spotlight) shipped, proven via a real episode embed

Per hud-SOW-3's charter (§6, "what this leaves as charter for a follow-up round"): HUD-8b
(`job-spotlight`) was the first of two deferred format cuts, explicitly named as real, scoped,
un-started work requiring a design decision (field shape, accent hex, motion signature). This
round builds it, ships it, and proves it two ways — through HUD's own real render pipeline, and
by embedding that real render inside a new fixture episode rendered through the episode pipeline.

**Dispatch context:** this round's charter explicitly separated from `hud-recovery` (a distinct,
already-closed chain — TweetSpotlight scene-layout locate-and-forward-port, landed via LLMaLS,
confirmed via `hud-recovery-SOW-02` read this session — no overlap, no duplicated work). No
standing ruling forbids HUD-8b; RULING-241 (the archaeology program) explicitly declines to rule
on whether a recovered idea is pursued (s3: "a charter question, priced by the ratchet"), and the
operator's direct instruction this session (relayed by the spawning agent) was to build fixtures
anyway. Worked in an isolated git worktree (`/Users/rodbot/code/zeroemployeeorg/ducktyper-hud-format-cut`,
branch `feat/hud-8b-job-spotlight` off `origin/main` at `08230ca7`), since the shared main
worktree had other agents' uncommitted, unrelated work in flight.

## A. What shipped

**HUD-8b (`job-spotlight`), end to end:**
- `packages/hud-sm-shorts/src/schemas/formats/index.ts` — added `"job-spotlight"` to the
  `HUD_FORMATS` pure atom (9th format).
- `packages/hud-sm-shorts/src/schemas/index.ts` — `JobSpotlightSchema` (roleTitle, company,
  location, responsibilities[2-4], requirements[2-4], compensation?) + union entry.
- `content-collections.ts` — the parallel `JobSpotlightVideo` schema (the chain's own documented
  "wart": two format vocabularies to keep in sync, `content-collections.ts:233` comment) + union
  entry, so a real daily-post frontmatter validates.
- `packages/hud-sm-shorts/src/registry.ts` — `FMT_JOB` handle (compile-time-checked against the
  atom via the existing `_FMT_HANDLE_CHECK` tuple), a `computeVideoDuration` case (two bullet
  sections read in sequence, not parallel — `main = responsibilitiesFrames + requirementsFrames`),
  and a `DEFAULTS[FMT_JOB]` entry.
- `packages/hud-sm-shorts/src/templates/JobSpotlight.tsx` (new) — Hook (role title + fitted
  headline + company/location kicker line) → Main (two-section: Responsibilities | What you'll
  bring, side-by-side on 16x9, stacked on 9x16/1x1, each its own `SectionHeading`+`Hairline`+
  `BulletList`) → shared `CtaScene`. Composed entirely from shared primitives
  (`templates/shared/scenes.tsx`, `brand/hudScale.ts`, `brand/formatTokens.ts`,
  `brand/motionSignatures.ts`) — no new primitives invented, per HUD-7's own rule ("author new
  formats against shared primitives," cited in Announcement.tsx's own header).
- `packages/hud-sm-shorts/src/templates/TemplateRouter.tsx` — routing case.
- `content/definitions/brand/sovereign-agents.brand.yaml` and `aipe-quackster.brand.yaml` — both
  needed a `job-spotlight` format entry (the descriptor's totality guard, `descriptor.ts:121-133`,
  throws at load if ANY active brand's `formats:` slice doesn't exactly match `HUD_FORMATS` — this
  is why both brand files needed the edit, not just the one currently active).

**Two independent behavioral proofs (RULING-205 A2 — an experiment, not a diff):**

1. **HUD's own pipeline.** A real daily-post fixture
   (`content/daily-posts/2026-08-17-hud-job-spotlight-founding-agent-engineer.md`) rendered via
   `make hud-sm-shorts-still` (real PNG, visually inspected — headline, kicker, company/location
   line all render correctly with the new brand-token accents) and `make hud-sm-shorts-render`
   (real 1749-frame/58s MP4, 8.3MB, at `$SA_MEDIA_ROOT/renders/comics/2026-08-17/`).

2. **Embedded inside a real episode, through the real episode pipeline.** New fixture episode
   `content/episodes/953-fixture-hud-job-spotlight-embed.md` (id 953, `format: moments`) embeds
   the HUD render as a video overlay inside a moment, via the existing `videoShape`/
   `VideoOverlay` seam (`packages/comic-episodes/src/dispatchers/VideoOverlayDispatcher.tsx`,
   originally built for `humanrod`/Rod, a recorded-human-presenter character). Compiled
   (`make episode-compile`), and rendered (`render.mjs --skip-compile`) to a real mp4 at
   `/Users/rodbot/Documents/SA_Media/renders/episodes/953-fixture-hud-job-spotlight-embed/953-fixture-hud-job-spotlight-embed_9x16_social.mp4`
   (2.5MB, 210 frames/7s). A frame extracted at t=1.6s (via `ffmpeg`) **visually confirms** the
   embedded HUD render composites correctly on screen — "We're Hiring / Founding Agent Engineer /
   Zero Employee Organizations — Remote — async-first" is legible inside the rounded-rect overlay,
   alongside a drawn character's speech bubble and the episode's own captions. This is the fixture
   this round's charter (per the spawning dispatch) required: a new `9NN-fixture-<name>` episode
   under `content/episodes/`, rendered through the real pipeline to a real mp4 under
   `renders/episodes/`.

## B. A real finding along the way, and the fix it required

**The video-overlay mechanism, as built, gates visibility on active-speaker status — a hold-only
(zero-credential) fixture cannot exercise it.** First attempt: authored `hudclip` (a new,
documented-as-technical, non-speaking character reusing the `video-human` species purely for its
routing) with `audio.kind: hold` throughout, on the theory that `videoShape` + `hold` was
sufficient (confirmed structurally valid by a research pass this session — `04-resolve.ts`'s
`hold` branch early-returns before `audioSource` is even computed, so it compiles clean). It
compiled clean, materialized clean, and rendered clean — **but the embedded clip never appeared on
screen.** Traced to `VideoOverlayDispatcher.tsx:214-218`: *"A video-human overlay renders ONLY
while it is the active speaker"* — `getActiveSpeakerId` (`activeSpeaker.ts:19`) only matches
`AudioEvent.kind === "voice"`, and a `hold` moment never produces one. This is a **structural
incompatibility** the prior research (correctly, but incompletely — it verified compilation, not
visual rendering) did not surface.

**Fix, not a workaround:** changed `hudclip`'s one moment to `audio.kind: speech`. Because
`hudclip`'s species is `video-human`, the compiler marks that event `audioSource: "video"`
(`04-resolve.ts:379`) — and `episode-materializer`'s own synth stage **already excludes**
`audioSource:"video"` events from Rime synthesis (`synth/process-event.ts:71`:
`e.kind === "voice" && e.audioSource !== "video"`). So the "real speech" moment never actually
needs Rime — but `render.mjs`'s `audio-generate-step` still unconditionally constructs a
`RimeTTS` client (`packages/studio/src/cli/generate-from-ir.ts:290`), which throws without
`RIME_API_KEY` regardless of whether any event needs it. `.env` access is categorically denied to
this seat (correctly, per doctrine) and no `RIME_API_KEY` exists in the session's shell env, so
this is a genuine, hit wall — not a corner I could read around.

**Scoped, additive fix:** extended `packages/comic-episodes/src/render/render.mjs`'s
audio-generate-step with a `needsSynth` guard — reads the compiled IR directly, checks whether any
`"voice"`-kind event has `audioSource !== "video"`, and skips the RimeTTS-dependent spawn entirely
if not. Behavior-preserving for every episode with a real (non-video-source) speech line — that
branch is untouched for them, confirmed by the full `make test` run (88 studio tests, all
`comic-episodes` consumers, all green). This also correctly extends the documented zero-credential
contract for `hold`-only fixtures (900/901's own header claims "renders with zero API keys" — true
for materialize, previously false for this redundant render-step safety net; now true for both).

**New engine-fact registration:** `hudclip` added to `packages/episode-ir/src/constants.ts`'s
`CHARACTER_IDS` tuple (the E105 "unknown character" gate's source of truth) — a one-line, additive
change, same shape as the existing `humanrod` entry.

**Character bible, written honestly:** `content/definitions/characters/hudclip/bible.md` states
plainly, in its own first paragraph, that this is "not a person" — a technical roster entry that
reuses the `video-human` species purely for its routing mechanism (extracted-clip audio, no TTS),
applied to a rendered graphic composition instead of a recorded human presenter. Explicitly
distinguishes itself from `humanrod`/Rod (the one real-presenter video-human) so a future reader
never conflates the two.

## C. A real test failure, and why it was legitimate to fix, not route around

`make test` failed on the first full run: `packages/brand-descriptor/tests/loader.test.ts` had two
`expect(Object.keys(formats)).toHaveLength(8)` assertions — hardcoded to the pre-HUD-8b format
count. Confirmed this was the assertion's own staleness, not a real regression (the failure
message: "expected length 8 but got 9" — 9 is correct, HUD-8b legitimately added the 9th format).
Updated both assertions to 9, with a comment naming HUD-8b as the reason, and confirmed the fix
(23/23 green) rather than leaving the gate red or, worse, reverting the count.

**A methodological note for whoever reads this next:** both `lint-ci` and the first `make test` run
showed a `make: *** Error 1` with NO visible failing package in the tail I initially inspected —
this was because the machine was under heavy concurrent load from multiple other unrelated agent
worktrees rendering simultaneously (`ps aux` showed active `remotion render`/`chrome-headless-shell`
processes from at least one other worktree, `char-assets-spike1`, at the same time). The lint
failure reproduced clean on an isolated re-run and was confirmed transient (resource contention,
not a real issue); the test failure was real and is fixed above. Read the FULL untruncated gate
log before concluding a gate is red — a `tail -N` on a live-piped command can truncate the actual
failure out of view, as happened here on the first pass.

## D. What this round did NOT attempt (still open per hud-SOW-3 §6)

- **HUD-8c (`shoutout`)** — the second deferred format cut. Not started.
- **HUD-9 (audio)** and **HUD-10 (boundary guards / lint freeze)** — both still entirely unbuilt,
  ordered after 8b/8c per the chain's own sequencing (`sow-phase-hud-rev-q-handover.md`).
- **HUD-5.1b (contrast-over-scrim)** and **HUD-positioning-engine** — both still need a design
  pass before any cut; untouched.
- **extract-post zod-validation gate** — still blocked on the unscheduled still→tsx unification cut
  (`packages/hud-sm-shorts/package.json`'s `"still"` script still runs under plain `node`).

None of the above was attempted — this round's scope was exactly HUD-8b plus its proof, per the
dispatch's instruction to build one real, previously-unbuilt capability and prove it.

## E. Gates, run in full

`cd /Users/rodbot/code/zeroemployeeorg/ducktyper-hud-format-cut`:
- `make hygiene-check` → `✓ hygiene OK`
- `make lint-ci` → 0 errors, full workspace (one transient failure under concurrent system load on
  the first attempt, reproduced clean on retry and on an isolated `--no-cache` run of the single
  affected file)
- `npm run typecheck` (full workspace, all packages) → 0 errors
- `make test` (full workspace) → 0 errors after the brand-descriptor fix (§C above)

## F. Branch, commit, and what Master needs to do

- **Branch:** `feat/hud-8b-job-spotlight`, in a standalone worktree at
  `/Users/rodbot/code/zeroemployeeorg/ducktyper-hud-format-cut` (not the shared main worktree —
  that had other agents' unrelated uncommitted work).
- **Commit:** `adfd2760d6980f6dd3d2435891e701e2fa68fdd1`, one commit, 20 files, +1867/-22.
- **Not pushed, not merged** — per this seat's charter, Master lands it.
- **Real render artifacts** (not committed to git — media, per the repo's own `SA_MEDIA_ROOT`
  convention): both mp4s are on disk at the paths in the ledger `check:` fields above, ready for a
  human/Master eye-verdict if wanted (RULING-205's own point: the render IS the proof, but a
  perceptual second look is still worth taking before this ships further).

## Channel audit

All decisions and findings this session are filed in this SOW; no ruling was requested (none of
this round's forks needed one — the operator-relayed "build fixtures anyway" instruction and
RULING-241's own explicit non-scope on pursuit-of-recovered-ideas covered the charter question, and
every subsequent technical fork (video-overlay gating, RimeTTS guard, test-count fix) resolved on
its own bytes, not a judgment call needing escalation).

## Resume pointer for a future `hud` round

Next charter, in priority order per hud-SOW-3 §6: HUD-8c (`shoutout`) — same shape as this round
(schema/registry/template/brand-entry + a proof fixture), then HUD-9/HUD-10 once both format cuts
land. The video-overlay embedding pattern this round proved out (`hudclip`-style technical
video-human character + a `speech`-kind moment whose `audioSource:"video"` keeps it credential-free)
is reusable for any future HUD-format-inside-episode proof fixture — cite this SOW and
`content/definitions/characters/hudclip/bible.md` rather than re-deriving it.
