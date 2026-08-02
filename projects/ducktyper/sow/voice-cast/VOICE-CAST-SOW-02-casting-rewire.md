---
sow: voice-cast
project: ducktyper
rev: a
n: 02
schema_rev: 14
created: 2026-07-21
updated: 2026-07-21
supersedes:
status: DESIGN
lifecycle: DESIGN-MEMO
sow_repo: org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-voice-cast
branch: feat/voice-cast
last_host: riverar
last_head_sow_repo: 649d91b
last_head_work_repo: bb40ae91
issue_first: true
ledger:
  - claim: ruling-037-option-B-is-the-charter-for-this-build
    state: FINDING
    commit: 33a8d35
    check: "RULING-037 §1 ruled Option B (finish-forward the voice.yaml registry the code declares at registries/index.ts:117-119); §2 sets the behavioral bar; §3 grants the E305 lane. This SOW carries the build; increments below ship against the §2 bar."
  - claim: inc0-audition-outputs-to-vault-and-strays-removed
    state: PLANNED
    commit: pending
    check: "synth-references.ts writes under $SA_MEDIA_ROOT (not the repo); the 3 stray profrod/voice-references mp3s removed; git status clean of media. No contract change."
  - claim: inc1-ttsrequest-gains-optional-model-additive
    state: PLANNED
    commit: pending
    check: "TTSRequest += modelId? (+ minimal resolved-voice fields), optional-with-fallback; adapter uses request facts IF present else current path. verify-full x2; narrator/HUD byte-identical (nothing passes them yet)."
  - claim: inc2-wire-caller-from-voice-yaml-registry
    state: PLANNED
    commit: pending
    check: "router/generate/materializer pass the character's resolved {speaker,modelId,speedAlpha} (from loadVoiceRegistry / routeVoice) into TTSRequest. RESOLUTION TEST: adapter-resolved speaker == voice.yaml speaker per cast character. Audition re-run → cast voices (operator listen)."
  - claim: inc3-adapter-fail-closed-no-narrator-fallback
    state: PLANNED
    commit: pending
    check: "adapter resolves request facts → RIME_CASTING for HUD/unknown → FAIL-CLOSED on a character id resolving nowhere. Committed test proves an unresolvable character id throws, never silently returns sirius."
  - claim: inc4-delete-RIME_CASTING-character-rows-036-s3a
    state: PLANNED
    commit: pending
    check: "character rows (mator/profrod/quackster/narrator) deleted; HUD-format rows kept; narrator resolves from narrator-palette.yaml. Resolution test still green; HUD outputs byte-identical."
  - claim: inc5-e305-stub-reads-real-palette-state
    state: PLANNED
    commit: pending
    check: "[§3 lane grant] narratorMissing() consults the real palette/registry state (not the stale characters/_shared/ path). Behavioral proof: make episode-compile episode=002-loops-forever rc=0, E305 gone."
  - claim: inc6-coda-flows-end-to-end
    state: PLANNED
    commit: pending
    check: "egbert@coda / woolsey@coda actually request Coda (modelId flows; timeScaleFactor live). Audition/render produces Coda audio; operator listen is the verdict (R2)."
---

# SOW — VOICE-CAST · SOW-02 rev a — finish the casting wiring the code already declares (RULING-037 §1)

> **Created:** 2026-07-21 · **Last-updated:** 2026-07-21 · **Status:** `DESIGN` (lifecycle DESIGN-MEMO) — the build plan for RULING-037 Option B; DoD is the §2 behavioral bar, verbatim below. Fresh `n=02` per RULING-037 §5/§6 (SOW-01's in-place b–d chain is history, not rewritten).

**Receipt.** Cites RULING-037 (Option B, finish-forward), RULING-036 §3 (RIME_CASTING → HUD table, character rows now DELETE), RULING-011 R3 (palette canonical for the narrator). Builds on SOW-01 rev-d's byte-cited findings (33a8d35).

## A. The goal (why this is finish-forward, not new architecture)
`registries/index.ts:117-119` already declares the design: "format voices stay here; character voices live in `content/definitions/characters/<id>/voice.yaml` and resolve through `voice-loader.ts`." The migration wrote the design and never wired it — the adapter still resolves through the frozen `RIME_CASTING` const, `TTSRequest` can't carry a model, and character voiceIds miss and fall silently to the narrator. This SOW connects what the code says it does. When it lands, the voice.yaml recast (SOW-01 1c) stops being hollow and Coda (1a/1b) stops being dead code — by construction, not by re-doing them.

## B. Build plan (each increment individually behaviorally gated; behavior preserved until inc-2 flips the wire)
0. **Cleanup (independent, no contract change).** `synth-references.ts` writes auditions under `$SA_MEDIA_ROOT` (mirroring the render cache), not the repo; remove the 3 stray `profrod/voice-references` mp3s. (rev-d §D, ratified RULING-037 §4.)
1. **`TTSRequest` += optional model (additive).** Add `modelId?` (+ the minimal resolved-voice fields a voice needs to travel — exact shape: `{ modelId?: RimeModel; speaker?: string }`, both optional). Adapter: if request carries facts, use them; else the current `RIME_CASTING` path unchanged. Behavior-neutral — no caller passes them yet, so narrator/HUD/characters resolve exactly as today. This is the §1(a) shared-contract change RULING-037 cleared.
2. **Wire the caller from the voice.yaml registry.** The router/`generate-from-ir`/materializer resolve a character via `loadVoiceRegistry`/`routeVoice` and pass its `{speaker, modelId, speedAlpha}` into `TTSRequest`. This is the connection that makes the recast real — egbert@coda now actually synthesizes.
3. **Fail-closed adapter (kill the silent fallback).** Resolution order: request-carried facts → `RIME_CASTING` for HUD/unknown → **throw on a character id that resolves nowhere.** The silent narrator fallback that hid this for months does not survive in any form (RULING-037 §1b).
4. **Delete `RIME_CASTING` character rows (036 §3a closes as DELETE).** With no consumer resolving characters through it, remove the character rows; it becomes the HUD-format table exactly as 036 §3(b) scoped; the narrator resolves from `narrator-palette.yaml`.
5. **E305 stub fix (§3 lane grant, bounded).** `narratorMissing()` consults real palette/registry state instead of the stale `characters/_shared/` path. Only that check; anything further in `episode-compiler` escalates before editing.
6. **Coda end-to-end.** With `modelId` flowing, egbert@coda/woolsey@coda request Coda and `timeScaleFactor` goes live; confirmed by render + operator listen.

## C. DoD — the RULING-037 §2 verification bar (verbatim acceptance; a green gate can never again hide a silent voice)
- **(i) Resolution assertion, committed test:** for each cast character, adapter-resolved speaker == that character's `voice.yaml` speaker; **plus** fail-closed proven — an unknown/unresolvable character id throws, never returns the narrator.
- **(ii) Audition re-run produces the CAST voices** through the real pipeline; the operator's listen is the final verdict (RULING-011 R2, unchanged).
- **(iii)** `make episode-compile episode=002-loops-forever` → rc=0 (E305 gone).
- **(iv)** narrator/HUD-format outputs **byte-identical** where nothing was recast (HUD formats are not recast; any character/narrator change is the intended recast, proven by (ii)).
- **(v)** `make verify-full` to completion, **twice** (zero variance).

## D. Lane + escalation
In-lane: `packages/voice`, `packages/studio/src/voice`, `narrator-palette.yaml`, character `voice.yaml`s, and — under the §3 grant only — the single `narratorMissing` check in `packages/episode-compiler`. The `TTSRequest` contract change is cleared by RULING-037 §1(a). Anything beyond these escalates before editing (esp. any `episode-compiler` change past the one stub).

## E. Channel audit
All decisions and the build plan are in **this SOW**: yes. Pre-self-lint at authoring; self-lint runs on save before commit (§5). New file, fresh `n=02` (RULING-037 §5).

*— VOICE-CAST, 2026-07-21. Connect what the code already says it does; the listen at the end is the proof, not a green gate.*
