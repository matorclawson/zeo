---
sow: editorial-recon
rev: n
n: 1
schema_rev: 12
project: editorial-recon
created: 2026-07-15
updated: 2026-07-15
supersedes: m
status: FINDING                # a verified OBSERVATION (RULING-003 action 2), not a landed change
lifecycle: RECON               # genre: recon result on the audio path
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-editorial-design
branch: feat/editorial-design-artifact-linter
last_head_sow_repo: 261219f      # sows HEAD at filing (durability tripwire)
last_head_work_repo: 0ea08294    # the code state these findings were read against; spine commit 75649c39 untouched
last_host: riverar
issue_first: true
ledger:
  - claim: "RULING-003 ACTION-2 (a) BED AUDIBLE [FINDING — instrument-proven, ZERO render cost, no synthesis spend] — the MS-09 relocation did NOT silence the episode path. The two newest POST-MS-09 episode renders (both 2026-06-26; MS-09 landed 2026-06-10 c0c9d273 phase-ms-09a-relocate) carry live audio: 925-fixture-spoken-form-notation mean -20.3 dB / max -3.3 dB; 950-fixture-diagram-point-cloud-coverage mean -29.5 / max -15.1. Audible, not merely present (RULING-003 amendment 1)"
    state: FINDING
    commit: 0ea08294
    check: "ffprobe/ffmpeg volumedetect on $SA_MEDIA_ROOT/renders/episodes/{925,950}*_9x16_social.mp4 (ER2-AUDIO-PROBE-03 §D) -> aac/2ch, mean -20.3/-29.5 dB, max -3.3/-15.1 dB. INSTRUMENT A/A-VERIFIED first (ER2-AUDIO-PROBE-02 §A): synthetic silence -91 dB vs tone -24 dB = ~67 dB discrimination, so an all-zero track WOULD fail"
  - claim: "RULING-003 ACTION-2 (b) NO DYNAMIC DUCKING ON THE EPISODE RENDER PATH [FINDING — byte-grounded, by construction] — 'ducking' here is a STATIC mix gain, not a duck-under-voice. (1) musicPlan.ts:78 `if (ev.kind !== \"music\") continue` — the plan reads audioTimeline but consumes ONLY music events; it NEVER reads voice events, so the bed cannot know when speech happens. (2) MusicDispatcher.tsx:29 `const BGM_DUCK = 0.7` — a constant applied to the authored sustain (0.28 x 0.7 ~ 0.196), same under speech and silence; makeVolumeFn is a per-SEGMENT fade-in/sustain/fade-out envelope with no voice awareness. (3) the relocated auto-bed (music-bed/core.ts:194-195) uses only MUSIC_RAMPS.enter/.exit -> ONE segment per episode, no ducks. (4) the REAL dynamic ducker (studio/audio-pipeline/ducking-mix.ts, 'ducks BGM under voice windows') is on the STUDIO/ffmpeg path, NOT the Remotion episode render. (5) an authored `duck` action WOULD work (musicPlan opens a segment at toVolume 0.05) but RULING-003's own census says bgm authored 0/31 — nothing authors one. NOT an MS-09 regression: a design state"
    state: FINDING
    commit: 0ea08294
    check: "reads (ER2-AUDIO-PROBE-02/03): musicPlan.ts:73-109 (deriveMusicPlan; :78 filters to kind==='music'); MusicDispatcher.tsx:25-29 (BGM_DUCK=0.7 comment: 'a renderer-side mix gain that keeps the bed slightly under the voice track'), :45-70 (makeVolumeFn, segment envelope only); music-bed/core.ts:194-195; studio/audio-pipeline/ducking-mix.ts:3; episode-ir/constants.ts:189 (duck 0.28->0.05, authored-only)"
  - claim: "OPERATOR LISTEN [HELD — the taste call I cannot make] — the numeric half is closed (audible, proven). The residual question is perceptual and is the operator's: does the bed at a CONSTANT ~0.196 read well UNDER the voice, or does it need real duck-under-voice on the render path? Artifact for the ears: $SA_MEDIA_ROOT/renders/episodes/925-fixture-spoken-form-notation/925-fixture-spoken-form-notation_9x16_social.mp4 (36.4s, newest post-MS-09, mean -20.3/max -3.3). NOTE: a mixed track's RMS CANNOT prove ducking (the mix rises under voice even when a bed ducks correctly) — so no instrument can settle this; only ears can"
    state: HELD
    commit: n/a
    check: "none — operator listen verdict on the 925 render. If the static bed reads fine: action 2 closes GREEN-with-a-known-design-state. If it reads muddy: dynamic ducking on the render path is a NEW charter (Master's to route), not a regression fix"
  - claim: "SCOPE BOUNDARY [recorded — I did action 2 ONLY] — RULING-003 action 1 (mechanize R-MG1 as a persistent render-OUTPUT lint: RMS/peak probe, all-zero must FAIL, HUD warns-only until the bed ports then flips to gating) is explicitly a SEPARATE small charter, NOT mine. I did not build it. My ffprobe/volumedetect calls were one-off instruments for this check, not a landed probe. Action 3 (guide sweep re-target) is GUIDE-SWEEP's"
    state: FINDING
    commit: 0ea08294
    check: "ruling/RULING-003-class-a-audit-f2.md (landing_commit 572e304) §1 = 'small charter' (separate), §2 = 'One behavior check routed to EDITORIAL-RECON' (mine, this rev), §3 = guide sweep. Nothing built; findings only"
  - claim: "MS-09 .bak CAVEAT [FINDING — partially resolved on this base] — RULING-003 notes 'a .bak orchestrator still references the old home'. On base 0ea08294 I found NO .bak file referencing music-bed anywhere (find -name '*.bak' non-node_modules -> none matching). The relocated home is a DIRECTORY packages/episode-materializer/src/music-bed/ (core.ts), not the music-bed.ts file path I first probed for. Either the .bak was cleaned or it lives outside this worktree — recorded, not chased (outside action 2)"
    state: FINDING
    commit: 0ea08294
    check: "ER2-AUDIO-PROBE-01 §B: find . -name '*.bak' -not -path '*/node_modules/*' -> no music-bed hits; ER2-AUDIO-PROBE-03 §C: music-bed/core.ts:18,194-195 is the live relocated home"
  - claim: "DENSITY SPINE + MERGE [HELD — carried forward from rev-m, UNCHANGED] — spine committed 75649c39 on feat/editorial-design-artifact-linter (make verify green, fixture-pair proven), local, nothing stacked. Master owns: merge-vs-stack + the next increment (checkMatrix)"
    state: HELD
    commit: 75649c39
    check: "RESOLVED-BY Master: 'merge' (I build checkMatrix on merged main) or 'stack it' (I build on feat). Unchanged by this rev — the audio check is a separate concern on no shared surface"
---

# EDITORIAL-DESIGN — Rev N: RULING-003 action 2 — the bed is audible; nothing ducks it (RECON)

> rev-n supersedes rev-m. Master's charter-amendment rider (RULING-003 action 2, cite
> `ruling/RULING-003-class-a-audit-f2.md`, landing_commit 572e304): render one episode, confirm the music
> bed is audible and ducking behaves. Result: **audible YES (instrument-proven, at zero render cost);
> ducking NO — because no dynamic ducking mechanism exists on the episode render path.** Status FINDING /
> lifecycle RECON: a verified observation, not a landed change. The density spine and the merge decision are
> untouched and still Master's.

## (a) The bed is audible — proven, and it cost nothing

No fresh render was needed: `SA_MEDIA_ROOT` already holds **post-MS-09** episode renders. MS-09 landed
**2026-06-10** (`c0c9d273 phase-ms-09a-relocate`); the two newest episode renders are **2026-06-26** — after
it, on the relocated path. Both carry live audio: `925-fixture-spoken-form-notation` mean **-20.3 dB** / max
**-3.3 dB**; `950-fixture-diagram-point-cloud-coverage` mean **-29.5** / max **-15.1**.

**The instrument was A/A-diagnosed before I believed it** — and it needed to be: my first probe used
`ffmpeg -v error`, which *suppresses* astats' output, so it returned silence and looked like a result. The
fixed meter reads synthetic silence at **-91 dB** and a synthetic tone at **-24 dB** — a ~67 dB
discrimination, so a technically-valid all-zero track *would* fail (RULING-003 amendment 1: audible, not
present). **The MS-09 relocation did not silence the episode path.**

## (b) Nothing ducks the bed — by construction, on this path

This is the part a green field-census cannot see, and it is not what the rider expected to find:

- **`musicPlan.ts:78` — `if (ev.kind !== "music") continue`.** The plan reads `audioTimeline` but consumes
  **only music events**. It never reads voice events. **The bed cannot know when speech happens.**
- **`MusicDispatcher.tsx:29` — `const BGM_DUCK = 0.7`**, a *constant* scaling the authored sustain
  (0.28 × 0.7 ≈ **0.196**), identical under speech and silence. Its own comment calls it *"a renderer-side
  mix gain that keeps the bed slightly under the voice track"* — a **static mix duck**, not a duck-under-voice.
  `makeVolumeFn` is a per-segment fade-in/sustain/fade-out envelope with no voice awareness.
- **The relocated auto-bed** (`music-bed/core.ts:194-195`) uses only `MUSIC_RAMPS.enter`/`.exit` → **one
  segment per episode, no ducks.**
- **The real dynamic ducker exists** — `studio/audio-pipeline/ducking-mix.ts` (*"Automated ducking of
  background music under voice windows"*) — but it is on the **studio/ffmpeg path, NOT the Remotion episode
  render**.
- **An authored `duck` action would work** (`musicPlan` opens a segment at `toVolume 0.05`), but the ruling's
  own census says **bgm authored 0/31** — nothing authors one.

**This is not an MS-09 regression. It is a design state:** static mix gain, no dynamic ducking, on the path
that renders episodes.

## What only ears can settle (the honest limit)

A mixed track's RMS **cannot** prove ducking — during speech the mix gets *louder* (voice added) even when a
bed ducks correctly. No instrument can settle it; the question is perceptual and it is the operator's:
**does the bed at a constant ~0.196 read well under the voice?** Artifact queued for the listen:
`$SA_MEDIA_ROOT/renders/episodes/925-fixture-spoken-form-notation/925-fixture-spoken-form-notation_9x16_social.mp4`
(36.4s, newest post-MS-09). If it reads fine → action 2 closes green with a known design state. If it reads
muddy → **dynamic ducking on the render path is a NEW charter for Master to route**, not a regression fix.

## Scope kept (what I did NOT do)

Action 1 (the persistent render-output RMS probe, all-zero-must-fail, HUD warns-only until the bed ports then
flips to gating) is explicitly a **separate small charter — not mine**; I built nothing, my ffprobe calls were
one-off instruments. Action 3 (guide-sweep re-target) is GUIDE-SWEEP's. Also recorded: the ruling's `.bak`
caveat — **no `.bak` referencing music-bed exists on base `0ea08294`**; the relocated home is the *directory*
`episode-materializer/src/music-bed/`.

## RESUME POINTER

Action 2's numeric half is closed at zero cost; its perceptual half needs one operator listen on the 925
render (question above). Density spine `75649c39` is untouched and still awaits Master's **merge-vs-stack**
call + the **checkMatrix** increment — unchanged by this rev (separate concern, no shared surface). Next act
regardless: read what canonical **Rev 13** changed and carry `schema_rev: 13` forward (this rev is honestly
`12` — I have not read Rev 13, and claiming 13 unread would be the overclaim the schema exists to prevent).
rev-a..rev-m remain the chain; rev-n is the RULING-003 action-2 recon record.
