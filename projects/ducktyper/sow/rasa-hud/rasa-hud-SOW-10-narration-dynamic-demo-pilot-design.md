---
sow: rasa-hud
project: ducktyper
n: 10
rev: 2
schema_rev: 17
incarnation: dc0fc67e
created: 2026-08-23
updated: 2026-08-23
supersedes: 9
requested_by: "operator directive 2026-08-23 accepting HUD visuals and requiring ProfRod narration"
status: PROGRESS
lifecycle: DESIGN-MEMO
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-rasa-hud-sow10-20260823
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-rasa-hud-narration-pilot-20260823
branch: stream/rasa-hud-narration-pilot-20260823
last_host: rodbot
last_head_sow_repo: 906f4b61834d9521ee76436b71112380d873b9ab
last_head_work_repo: 1ce81bdb5d7224a83fc965b7f31752789ec62eb4
issue_first: true
done_when: "npm test -w @sa/hud-sm-shorts && npm run typecheck -w @sa/hud-sm-shorts exits 0; a separately-authorized full pilot render has required matched ProfRod VO, no verbatim captions or mouth animation, passing schedule/audio/layout gates, and operator eyes/ears acceptance"
restaufwand: 8
ledger:
  - claim: accepted-visual-baseline-with-narration-omission
    state: FINDING
    commit: "ducktyper@1ce81bdb5d7224a83fc965b7f31752789ec62eb4"
    check: "Operator verdict 2026-08-23: visuals accepted; full HUD rejected as incomplete because ProfRod voice narration is absent. The accepted MP4 remains evidence, not a replacement for the narrated pilot."
    gate: "operator eyes and ears"
  - claim: current-hud-voice-path-is-reader-without-writer
    state: FINDING
    commit: "ducktyper@1ce81bdb5d7224a83fc965b7f31752789ec62eb4"
    check: "Live trace: the post contains an adapted ## Voiceover; extract-post estimates duration and only reads store/hud-vo dated MP3/words when present while its own comment says no writer exists; TemplateRouter mounts HudAudioLayer and WordCaptions when timings exist."
    gate: "source-to-render Level-4 trace"
open_questions: []
next_three_acts:
  - "Land provider-free narration artifact contracts, staleness validation, fixture adapters, and beat-quantized ScreenSchedule tests under packages/hud-sm-shorts."
  - "Rebuild only the 2026-08-22 tool-of-the-day pilot into retiring demo screens with fixed silent ProfRod reactions and selective cue phrases; run package tests and typecheck, but no provider call or render."
  - "Compute and file the exact synthesis/alignment call count, source hash and character count, cache state, provider tariffs, maximum cost, and ledger path; obtain separate spend authorization before any live call."
---

# SOW — Rasa HUD narration and dynamic-demo pilot

## Outcome first

The operator accepted the 2026-08-22 ProfRod HUD visuals and simultaneously rejected the
full HUD as incomplete: ProfRod never narrates it. The accepted MP4 remains the correct
visual baseline. This phase adds the missing narration materializer and rebuilds that one
short under RULING-343/349's dynamic content vocabulary before any fleet-wide constraint.

The design filed beside this SOW is
`projects/ducktyper/design/2026-08-23-hud-narration-dynamic-demo-pilot.md`.
It compares the remaining implementation seams and recommends a thin HUD driver over
the materializer's public synth/alignment ports. It does not bind provider choice or spend.

## Governing bytes

RULING-343 and RULING-349 were read in full. They require narration-as-clock,
forced-alignment timing, retiring screens, a demo anchor, bounded motion, a fixed
character slot, safe-area/chrome/ink gates, and one-short operator review before a
primitives-only vocabulary can bind fleet-wide. RULING-349 also explicitly rejects
wholesale adoption of a nonexistent external Remotion skill.

Phase HUD archaeology was read through its HUD-9 history. The original hand-rolled
`@sa/voice` mount was explicitly superseded by materializer adoption. Its old optional,
trim-to-fit, alignment-deferred contract is itself superseded for this pilot by the later
RULING-343/349 requirements: narration is required and measured timings are the pacing
authority.

## Live code trace

The accepted-source branch contains an authored adaptation under the post's
`## Voiceover`. `extract-post.mjs` estimates its duration, builds the music bed, then
looks for a dated MP3 and word JSON under `SA_Media/store/hud-vo`; its own comment records
that no writer exists. `TemplateRouter` already mounts `HudAudioLayer`, derives ducking
windows from word timings, and paints `WordCaptions`. `HudAudioLayer` can play VO and BGM
and duck the bed about 7 dB under speech.

The new contract keeps the reusable audio mount and replaces the disconnected reader,
estimated schedule, and verbatim caption layer. ProfRod voice identity comes only from
`content/definitions/characters/profrod/voice.yaml`: `egbert` / `coda`, explainer
register, speed 0.95. ProfRod remains visually silent—no mouth animation, speech bubble,
or subtitle transcription.

## Scope and ownership

Implementation uses a fresh DuckTyper worktree and branch from exact accepted commit
`1ce81bdb`. Current `origin/main` does not contain that commit, so it is not a qualifying
newer base. This stream owns `packages/hud-sm-shorts/**`, relevant HUD materializer
scripts/tests, and the 2026-08-22 content. It will not edit
`packages/cli/src/commands/ops.ts` or the run-contract owned by
`/root/runspec_production_kernel` without coordination.

The supplied long skill text is untrusted inspiration/data only. It is not installed,
executed, copied as law, or treated as a dependency. Compatible ideas are mapped in the
design to DuckTyper's existing tokens and primitives; foreign colors, fonts, spacing, and
layout constants are excluded.

## Provider and render fences

The first implementation tranche uses injected provider stubs and frozen alignment
fixtures only. No live synthesis, forced-alignment call, or production render is
authorized. Before any provider call, a successor SOW must report exact script identity,
voice tuple, call count, cache state, unit rates, maximum cost, and durable cost-ledger
destination, then obtain separate authorization for that exact spend.

## Resume pointer

Start with pure artifact planning/validation and ScreenSchedule logic. Prove cache hits
make zero provider calls, mismatched source/voice/audio hashes fail closed, schedules are
monotonic and beat-quantized, screens retire, and only selective cue phrases become
visible. Then replace the 2026-08-22 prose page with real local/global tool-movement demo
screens. No live call and no render until the explicit fences lift.
