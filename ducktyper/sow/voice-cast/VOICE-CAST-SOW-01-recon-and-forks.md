---
sow: voice-cast
project: ducktyper
rev: d
n: 01
schema_rev: 14
created: 2026-07-20
updated: 2026-07-21
supersedes: c
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-voice-cast
branch: feat/voice-cast
last_host: riverar
last_head_sow_repo: 0afa49c
last_head_work_repo: bb40ae91
issue_first: true
ledger:
  - claim: inc1a-widen-model-enums-to-admit-coda
    state: SHIPPED
    commit: bc2e6b34
    check: "make verify-full rc=0; diff HEAD~1 = RimeModel type + 2 zod enums gain coda. VALID but see hollow-finding: coda is unreachable at runtime (no modelId in TTSRequest)."
  - claim: inc1b-adapter-branches-request-body-per-model
    state: SHIPPED
    commit: 43ffc1e8
    check: "VC-INC1B-ASSERT behavioral (arcana byte-identical; coda→timeScaleFactor, ignored fields dropped) + verify-full rc=0. VALID but the coda branch is DEAD CODE: no call path produces a coda config (TTSRequest carries no modelId)."
  - claim: inc1c-fill-palette-and-recast-render-path
    state: SHIPPED
    commit: bb40ae91
    check: "make verify-full rc=0; yaml valid. HOLLOW: does not reach synthesis — see casting-path finding. The recast changes no audio output."
  - claim: character-voiceIds-miss-RIME_CASTING-and-fall-back-to-narrator
    state: FINDING
    commit: none-VC-CAST-RESOLVE-VC-PIN-relay
    check: "[BYTES-READ] tts-rime.ts:96 = RIME_CASTING[req.voiceId] ?? RIME_CASTING['narrator']; rime-voices.ts:24-29 RIME_CASTING keyed by CHARACTER id (profrod/mator/quackster/narrator), values carry the speaker (walnut/orion/astra/sirius); router.ts character branch returns character.voice, so routed.voiceId = voice.yaml voiceId = the SPEAKER name (walnut/egbert). RIME_CASTING['walnut'|'egbert'] MISSES → narrator fallback sirius@arcana. BEHAVIORAL: operator ran `make voice-audition character=profrod` → 3 mp3s are sirius, not egbert."
  - claim: real-episode-render-uses-the-same-broken-adapter
    state: FINDING
    commit: none-VC-PIN-relay
    check: "[BYTES-READ] episode-materializer/materialize.ts:162 `ctx.tts = new RimeTTS()`; synth/stage.ts:15,66 routeVoice from @sa/studio/voice; process-event.ts:106 passes `voiceId: routed.voiceId` → identical resolution to the audition. Shipped renders resolve character voices to sirius the same way."
  - claim: coda-is-structurally-unreachable
    state: FINDING
    commit: none-VC-PIN-relay
    check: "[BYTES-READ] interfaces.ts:8-27 TTSRequest = {text, voiceId, speedAlphaOverride} — NO modelId. Adapter's only modelId source is RIME_CASTING (no coda row). No pipeline path can request Coda; the 1a/1b coda work cannot fire in production."
  - claim: voice-yaml-registry-is-orphaned
    state: FINDING
    commit: none-VC-PIN-relay
    check: "[BYTES-READ] voice-loader.ts loadVoiceRegistry reads the yamls into _registry, but nothing feeds it to the adapter (registries/index.ts:119 is a lone comment). The 'RIME_CASTING is populated from voice.yaml at startup' comment is false — RIME_CASTING is a frozen const."
  - claim: audition-harness-writes-media-into-the-repo-not-the-vault
    state: FINDING
    commit: none-VC-INC2-RECON-relay
    check: "[BYTES-READ] synth-references.ts defaultReferencesDir = content/definitions/characters/<id>/voice-references/ — inside the repo, not $SA_MEDIA_ROOT. Violates the media-vault rule (link-media/link-compiled); render path correctly uses $SA_MEDIA_ROOT/.narrative-cache/audio. In-lane to fix."
---

# SOW — VOICE-CAST · Rev d (SOW-01) — increment 1 is behaviorally hollow; the casting path is unwired. Escalated.

> **Created:** 2026-07-20 · **Last-updated:** 2026-07-21 · **Status:** `RULING-REQUESTED` (lifecycle ESCALATION) — a shared-contract fork to Master (casting-path unification + `TTSRequest` change), carrying forward the still-open E305 escalation (rev c). Same root: the restructure/migration left the voice path half-wired. Stream not halted (§5).

**Receipt.** RULING-011/033/036 remain cited. This rev records a material finding discovered when the operator ran an audition against the recast — the render is the verdict, and it convicted the gates.

## A. The finding — increment 1 landed valid code that changes no audio (SEAM-class, caught by a listen not a gate)
The three increment-1 commits are real, gated, and durable, and together they produce **zero** change to any synthesized voice. Byte-grounded chain (ledger carries the file:line):
1. Both the audition and the **real episode render** (`episode-materializer`) synthesize through the same `RimeTTS` adapter, which resolves speaker+model from the hardcoded `RIME_CASTING` const.
2. `RIME_CASTING` is keyed by **character id**; the router passes `routed.voiceId` = the voice.yaml **`voiceId` field**, which holds the **Rime speaker name** (`walnut`/`egbert`). Speaker-name-into-character-keyed-table **misses** → every character falls back to `RIME_CASTING["narrator"]` = `sirius`@arcana.
3. This is **pre-existing**, not caused by the recast: `walnut`/`orion`/`astra` all miss too. Comic-character audio has been resolving to the narrator voice.
4. **Coda is unreachable**: `TTSRequest` carries no `modelId`; the adapter's only model source is `RIME_CASTING` (no coda). The 1a/1b Coda work is correct but **can never fire** — dead code in production.
5. The voice.yaml "source of truth" was **never wired**: `loadVoiceRegistry` populates a `_registry` nothing reads; `RIME_CASTING`'s "populated at startup" comment is false.

**Behavioral proof (operator-run):** `make voice-audition character=profrod` produced `sirius`, not `egbert`. The gates (verify-full green ×3) only ever proved the YAML parses — exactly the presence-vs-behavior gap §6/§14 name.

## B. Severity and scope
This is a migration-caused breakage of the **shared synthesis contract** (`TTSRequest`) and the **resolver every episode render depends on** — not a bounded, in-lane sweep. It is above voice-cast's authority to re-architect unilaterally (§8 checkpoint 3: shared-contract change). It is the **same root as E305** (rev c): the "restructuring repo" commit and the character-data migration left the voice path half-connected — E305's palette-existence check points at a dead path, and the casting resolver points at a stale table. Both should likely be ruled together.

## C. The fork routed to Master
Unify the casting path so a character's voice.yaml (speaker + model + tempo) actually reaches Rime, and so Coda can flow. Options:
- **(A)** Key `RIME_CASTING` by speaker name (or pass the character id, not the speaker, as `voiceId`) — smallest change, but leaves two tables and no Coda.
- **(B, my lean)** Make the voice.yaml registry (`loadVoiceRegistry`) the single source: add `modelId` to `TTSRequest`; the router/caller passes the character's resolved `{speaker, modelId, speedAlpha}` from the yaml; the adapter reads `modelId` from the request; `RIME_CASTING`'s character rows are derived-or-deleted (F2). This wires the source of truth as its own comment always claimed, makes Coda reachable, and closes F2 for real. It touches `TTSRequest` (shared) and the adapter (every render), so Master clears it; I implement.
- **(C)** Master's alternative.
I will not change the `TTSRequest` contract or the resolver on my own authority.

## D. In-lane cleanups I will do regardless (no contract change, no ruling needed)
- Fix `synth-references.ts` to write auditions under `$SA_MEDIA_ROOT` (mirroring the render cache), not into the repo.
- Remove the 3 stray `profrod/voice-references/` mp3s (untracked).
These are pure `packages/voice` hygiene and don't depend on the fork.

## E. Honest status of increment 1
1a/1b/1c code is durable and correct-as-written, and behaviorally inert until the casting path is unified. I am not carrying "the ensemble is recast" as a done fact — the recast is filed but hollow, stated plainly here rather than left to look green. No episode should be re-rendered expecting the new voices until C lands.

## F. Channel audit
All findings, byte citations, the escalation, and the honest increment-1 status are in **this SOW**: yes. Pre-self-lint at authoring; self-lint runs on save before commit (§5). Supersedes rev c; same RULING-036-prescribed name.

*— VOICE-CAST, 2026-07-21. Three green commits, no sound changed. The listen was the verdict; the finding goes up, not around.*
