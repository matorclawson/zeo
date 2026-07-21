---
sow: voice-cast
project: ducktyper
rev: c
n: 01
schema_rev: 14
created: 2026-07-20
updated: 2026-07-21
supersedes: b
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
    check: "make verify-full rc=0 (no-unsafe:0 error TS:0, 'System is healthy'); git diff HEAD~1 = exactly RimeModel type + 2 zod enums gaining coda, 3 files 3+/3-"
  - claim: inc1b-adapter-branches-request-body-per-model
    state: SHIPPED
    commit: 43ffc1e8
    check: "VC-INC1B-ASSERT (tsx, behavioral): arcana body JSON-identical to legacy; coda body carries timeScaleFactor=1/speedAlpha and DROPS speedAlpha/pauseBetweenBrackets/phonemizeBetweenBrackets; mapping strictly monotonic inverting. + make verify-full rc=0"
  - claim: inc1c-fill-palette-woolsey-coda-and-recast-render-path
    state: SHIPPED
    commit: bb40ae91
    check: "make verify-full rc=0. Palette: 6x woolsey/coda, 0 TODO-fill in data. profrod egbert/coda; mator pilaster/arcana; quackster astra UNTOUCHED. NOTE: this is the RENDER-path fill; 002 does NOT compile — E305 is unaffected (see finding below). No false 'done' claimed."
  - claim: e305-is-a-wrong-path-existsSync-stub-not-audition-debt
    state: FINDING
    commit: none-VC-E305-DIAG-relay
    check: "[BYTES-READ] 03-cross-validate.ts:257 calls narratorMissing(charactersDir); :891-897 = existsSync(`${charactersDir}/_shared/narrator-palette.yaml`), returns missing if absent — never parses registers/voiceIds. ls: characters/_shared/ exists (ensemble-rules.md, relationships.md) but has NO narrator-palette.yaml; real palette only ever at voices/ (git log e3fbd063). Filling TODOs cannot clear E305."
---

# SOW — VOICE-CAST · Rev c (SOW-01) — increment 1 shipped on the render path; E305 falsified and escalated

> **Created:** 2026-07-20 · **Last-updated:** 2026-07-21 · **Status:** `RULING-REQUESTED` (lifecycle ESCALATION) — one fork to Master (E305 fix ownership); the stream is NOT halted (§5) and continues in-lane on the audition kit + dead-config sweep.

**Receipt.** RULING-011/033/036 remain the cited ground (rev b). This rev records increment 1 as-built and escalates a charter-cause falsification found while gating it.

## A. What shipped (increment 1, render path) — three durable commits on feat/voice-cast
- **1a `bc2e6b34`** — `RimeModel` type + the `character-definition.ts` and `palette.ts` zod enums admit `coda`. verify-full green.
- **1b `43ffc1e8`** — `tts-rime.ts` branches the request body per model: coda sends `timeScaleFactor` (= 1/speedAlpha, direction inverted per Rime docs) and drops the fields Coda ignores; arcana/mist byte-identical. Proven behaviorally (VC-INC1B-ASSERT), not just compiled.
- **1c `bb40ae91`** — narrator palette filled to `woolsey`@coda (six registers, speedAlpha kept as tempo-intent); profrod→`egbert`@coda, mator→`pilaster` (arcana), quackster `astra` untouched. verify-full green.

**Honesty note:** 1c is the RENDER-path fill (the studio loader reads `voices/narrator-palette.yaml`). It does **not** make `002` compile, and I do not claim it does — see B. The "smallest cut that makes 002 compile" (charter increment 1) is blocked by a compiler stub outside this stream's lane, not by anything 1a–1c did or could do.

## B. The finding — E305 is a wrong-path presence stub, not audition debt (charter-cause-is-an-instrument, §3)
The charter and RULING-011/033 diagnosed E305 as "unfilled TODO voiceIds — complete the audition." The bytes falsify that cause:
- `packages/episode-compiler/src/stages/03-cross-validate.ts:257` emits E305 iff `speaker === "narrator" && narratorMissing(charactersDir)`.
- `narratorMissing` (`:891-897`) is a pure `existsSync` check on `${charactersDir}/_shared/narrator-palette.yaml`. It **never parses the palette** — not registers, not voiceIds, not TODO sentinels.
- `charactersDir` resolves to `content/definitions/characters` (orchestrator `defaultCharactersDir()`), so the compiler looks for `content/definitions/characters/_shared/narrator-palette.yaml`.
- That file **does not exist** (`_shared/` holds only `ensemble-rules.md`, `relationships.md`). The real palette has only ever lived at `content/definitions/voices/narrator-palette.yaml` (git history: added at `voices/` in `e3fbd063`; no `_shared/` copy ever existed).
- Therefore E305 fires for **every** narrator moment regardless of palette content, and no edit in this stream's lane (`packages/voice`, `studio/src/voice`, the yamls) can clear it. The render-side loader (`studio/cli/generate-from-ir.ts:274`) reads the correct `voices/` path — so render and compile disagree on where the palette lives, a `restructuring repo` (`5cfe8ea4`) consequence.

## C. The fork routed to Master (this is the RULING-REQUESTED payload)
The fix is outside my charter lane (it is in `packages/episode-compiler`) or is a structural decision on the palette's canonical home — both Master's, not mine. I will not edit the compiler nor create a second palette home (a `_shared/` copy/symlink) on my own authority; a second home is the exact "one fact, one home" anti-pattern R3 fights.

**My lean:** authorize a fix to `narratorMissing` that (1) reads the real path `content/definitions/voices/narrator-palette.yaml`, and (2) actually parses it — E305 fires only when the moment's `register` resolves to a missing register **or** a TODO/empty `voiceId`. That turns a wrong-path presence stub into the behavioral check the spec intended ("refs narrator-palette.yaml"), and makes `002` compile *because the narrator genuinely resolves*, not because a file happens to exist. Whether voice-cast is cleared to make that `episode-compiler` edit, or it routes to the compiler package's owner, is Master's call.

**Alternatives considered, not taken:** (a) drop a `_shared/narrator-palette.yaml` copy — clears E305 but forks the source of truth; rejected on R3 grounds unless Master rules the copy is canonical. (b) route 002's narrator lines to a character speaker — changes the episode's content to work around a compiler bug; out of lane and wrong.

## D. Not halted (§5)
E305 fences the "002 compiles" direction only. In-lane work continuing while it is ruled: recon `make voice-audition` (Makefile:1498) toward the R2 audition kit (increment 2), and the dead-config `promptMood` sweep + `RIME_CASTING` character-row disposition + rod inert stub (F4/F5, RULING-036 §3/§5). The palette-header hygiene (the stale TODO/audition-protocol comment, now that the data is filled) folds into that sweep.

## E. Channel audit
All decisions, the as-built ledger, the E305 finding, and the escalation are in **this SOW**: yes. Pre-self-lint at authoring; self-lint runs on save before commit (§5). Supersedes rev b; filed under the same RULING-036-prescribed name.

*— VOICE-CAST, 2026-07-21. Increment 1 shipped where my lane reaches; the compiler's stale-path stub named and handed up, not patched around.*
