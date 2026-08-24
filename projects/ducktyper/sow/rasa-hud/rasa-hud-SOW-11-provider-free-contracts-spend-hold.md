---
sow: rasa-hud
project: ducktyper
n: 11
rev: 2
schema_rev: 17
incarnation: dc0fc67e
created: 2026-08-23
updated: 2026-08-23
supersedes: 10
requested_by: "operator directive 2026-08-23 requiring a narrated dynamic 2026-08-22 ProfRod HUD pilot"
status: HELD
lifecycle: ESCALATION
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-rasa-hud-sow10-20260823
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-rasa-hud-narration-pilot-20260823
branch: stream/rasa-hud-narration-pilot-20260823
last_host: rodbot
last_head_sow_repo: 98048165f77d4d12101a49ee5799bea93c20af18
last_head_work_repo: e4262d2f70535abbdf097075f895dfa2ff6de23c
issue_first: true
done_when: "A separately-authorized full 2026-08-22 ProfRod pilot has matched narration and forced alignment, dynamic retiring demo screens, no verbatim captions/mouth animation/speech bubbles, passing code/audio/layout gates, and operator eyes and ears acceptance."
restaufwand: 6
ledger:
  - claim: provider-free-narration-contracts-and-schedule-gates
    state: DONE
    commit: "ducktyper@e4262d2f70535abbdf097075f895dfa2ff6de23c"
    check: "npm test -w @sa/hud-sm-shorts: 14 files and 135 tests passed; npm run typecheck -w @sa/hud-sm-shorts exited 0; npm run lint:ci -w @sa/hud-sm-shorts exited 0. Remote branch resolves to the same commit and worktree is clean."
    gate: "package behavior, types, strict lint, and remote durability"
  - claim: exact-provider-spend-plan
    state: HELD
    commit: "ducktyper@e4262d2f70535abbdf097075f895dfa2ff6de23c"
    check: "The compiled authored adaptation is 920 characters and 154 words; its spoken SHA-256 is 6ff60c7758c063fe1bc401efbdd8c64894aaf2599093c50019d1bf00200bc162. Materialization f7c116436b23680c6e4f3098ea91239eefc57f3228713628d1f8a3b90c8c3571 has no target directory, so maximum plan is one Rime Coda call and one Speechmatics enhanced batch alignment call. Separate operator authorization is absent."
    gate: "operator spend authorization"
open_questions:
  - id: q1-provider-spend
    question: "Authorize at most one Rime Coda synthesis call and one Speechmatics enhanced batch alignment call for materialization f7c116436b23680c6e4f3098ea91239eefc57f3228713628d1f8a3b90c8c3571, with a hard combined ceiling of USD 0.06 and no render?"
    status: OPEN
next_three_acts:
  - "Continue provider-free wiring of the public materializer ports and current-pointer fail-closed reader; keep the spend fence closed."
  - "Rebuild only the 2026-08-22 pilot into the ruled retiring local-tree, movement, explicit-import, memory, and CTA screens with fixed visually silent ProfRod reactions."
  - "If and only if the exact spend is authorized and all dry gates are green, make the bounded calls, force-align, write the durable manifest/cost ledger, and stop before render for its separate gate."
---

# SOW — Provider-free narration contracts and exact spend hold

## Outcome first

The first code tranche is committed and pushed without a provider call or render. It
turns the narration and dynamic-screen requirements into testable DuckTyper-native
contracts: content-addressed artifact planning, authored-pause compilation that cannot
send stage directions to Rime, bundle hash/timing validation, a cache-aware provider-call
fence, and alignment-driven beat-quantized retiring screens capped at two annotations.

The operator's verdict remains exact: the existing 2026-08-22 visual render is accepted
as correct evidence, but the full HUD is incomplete because ProfRod narration is absent.
Nothing in this tranche changes or re-grades that perceptual verdict.

## Implemented bytes

Commit `e4262d2f` adds:

- `packages/hud-sm-shorts/src/narration/contracts.ts`
- `packages/hud-sm-shorts/src/narration/providerPlan.ts`
- `packages/hud-sm-shorts/src/narration/screenSchedule.ts`
- three corresponding behavior-test files
- corrected commentary in `craft/motionPrimitives.ts` identifying the vocabulary as
  DuckTyper-native rather than attributing it to the supplied inspiration text.

The artifact validator rejects absent bundles, stale materialization hashes, corrupt
audio/alignment bytes, overlapping or invalid word timings, and alignment beyond measured
duration. The schedule rejects missing cues, non-monotonic cues, and more than two
annotation blocks per screen. Complete cache hits plan zero calls. Any cache miss plans at
most one call per provider and throws unless a caller supplies explicit authorization.

## Exact pilot identity and cache state

The authored `## Voiceover` is an adaptation, not automatic body reading. Supported
`(pause)`, `(short pause)`, and `(long pause)` cues are removed before synthesis; any other
parenthetical or bracketed direction fails closed so it cannot become audible prose.

The compiled pilot is 920 characters / 154 words with spoken SHA-256
`6ff60c7758c063fe1bc401efbdd8c64894aaf2599093c50019d1bf00200bc162`.
Canonical voice is `rime / egbert / coda / explainer / 0.95`. Together these produce
materialization SHA-256
`f7c116436b23680c6e4f3098ea91239eefc57f3228713628d1f8a3b90c8c3571`.
The exact target directory under
`SA_Media/store/hud-vo/2026-08-22/<materialization-sha>/` is absent, so this is a two-call
cache miss: one Rime synthesis, then one Speechmatics forced alignment.

## Price instrument and authorization request

Rime's live pricing page is internally inconsistent: its plan card says USD 0.03 per
1,000 characters while its FAQ says Starter begins at USD 0.05 per 1,000 characters.
This plan uses the higher live figure as a conservative ceiling: 920 characters cost at
most USD 0.046. Source: `https://www.rime.ai/pricing`, read 2026-08-23.

The current Speechmatics pricing page, last updated 2026-07-31, lists Enhanced Batch at
USD 0.40/hour. The existing HUD estimator predicts about 58.55 seconds for 154 words, but
actual audio duration is unknown until synthesis. Authorization therefore allows no more
than 120 seconds of alignment: USD 0.01334. Source:
`https://www.speechmatics.com/pricing`, read 2026-08-23.

Requested hard ceiling is USD 0.06 total, calculated as USD 0.046 Rime plus at most
USD 0.01334 Speechmatics, rounded upward. Maximum calls are exactly one synthesis and one
alignment; cache hits reduce them, never increase them. If the synthesized clip exceeds
120 seconds, the alignment call must not occur and a successor reports the changed fact.

On authorization, the durable ledger belongs in
`SA_Media/store/hud-vo/2026-08-22/f7c116.../manifest.json` beside the paid MP3 and words
JSON. It records source/voice/materialization/audio/alignment hashes, provider call counts,
rates and source URLs, priced-at date, actual duration, per-provider cost, and total cost.
Intermediates remain under `SA_Media/tmp`. No provider call has occurred.

## Remaining provider-free work

The code tranche is a contract, not yet the full Level-4 path. The next implementation
must wire the public episode-materializer synth/alignment ports behind these gates, make
the current pointer and extract reader enforce the exact hash contract, remove verbatim
`WordCaptions` from the pilot, and build the six ruled demo screens. That work can continue
without spending. A live call remains held for the explicit answer above; a render remains
separately unauthorized even if spend is approved.
