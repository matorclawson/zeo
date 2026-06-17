# SOW — T10 · §14 — `CodeNarrator` (didactic code-narration addendum)

**Status:** Draft for implementation. Extends `SOW-T10-phase-e6-code-block` (Rev 2). Rev 2 assumed code is *spoken verbatim* and lines reveal on the spoken code word; that model is **wrong for the product** and §14 supersedes it (§14.0).
**Supersedes within T10:** the `anchor`-as-spoken-code-word semantics in Rev 2 §5.1/§5.2/§5.6 and acceptance #2. The *structures* shipped in E6-1…E6-6 stay intact; what changes is the **meaning** of the narration field and where the spoken text comes from (§14.7).
**Governing doctrine:** Grep First / Sandbox proves mechanics / live bytes win over docs / When in doubt, ASK. Cardinality and two-phase facts are grounded in the compiled `001-memory-architecture` fixture, not inference.
**Recon basis:** the compiled `CompiledEpisode` fixture for episode 001 and its `.md`; the `@sa/voice` dump (`DialectTranslator`, `RimeTTS`, `SpeechmaticsASR`, `WordTiming`); the stage list (`05.5-translate`, `05.6-synth`, `05.7-align`, `05.8-retime`, `05.65-extract-video-audio`, `05-materialize`, `cli/materialize`); `content-collections.ts` audio union; the shipped E6-1…E6-6 surface.
**Rev A — review hardening:** (1) beat→ms is **subsequence-matching, not a stored word index** — ASR re-tokenizes independently, so an index drifts and one miscount shifts every later beat (§14.5/§14.7); (2) the `text: ""` + `audioSource:"code-narrator"` handoff at `04-resolve` so `05-emit`'s `text: z.string()` doesn't throw (§14.3/§14.7); (3) `code-narrated` is **authoring-only**, collapsed to `speech`/`voiceOnly` at `04-resolve` so synth/align need no new branch (§14.6/§14.7); (4) a concrete optional `narrate` debug block (§14.7).
**Rev B — two-pass narration (this revision).** `CodeNarrator` is a **two-pass** service, one cohesive unit: **pass 1 EXPLAIN** (code → accurate beats — the caption + alignment text) and **pass 2 DELIVER** (beats → voice-optimized rime text — what the TTS speaks). Pass 2 exists because the explain pass yields *correct* prose, not *engaging spoken* prose, and `DialectTranslator` cannot supply engagement (it is a fidelity transform with `assertNoWordCountExplosion` and a "NO DECORATION" rule — a near-no-op for generated text with no authored cues). This mirrors the `cleanDialect`/`rimeDialect` split, but `CodeNarrator` now **produces both dialects itself**, and `05.4-narrate-code` writes them into the voice event's `debug` so **`05.5-translate` skips code-narrator events entirely** (its `isAlreadyTranslated` guard is already satisfied) — no edit to translate, and Rev A's empty-text crash is gone (§14.3). **The IR is unchanged by Rev B** — `narrations[]` stays `{text, lines}` carrying the pass-1 (clean) beats; two-pass is a service/stage concern only.

---

## 14.0 Why this section exists

Code read aloud verbatim — "var a equals a plus b" — is content slop. Humans **explain what code does**, top-down: broad goal first, then specifics. A premium, didactic, mobile-first explainer narrates *intent*, not syntax, and shows a few lines at a time as the explanation reaches them.

Rev 2 wired reveal timing to the **code's own words** spoken aloud — presuming the code is the script. The product needs the opposite: the **script is generated from the code**, the code is shown (not spoken), and reveal timing comes from the **narration's** words.

`DialectTranslator` already splits one authored line into `cleanDialect` (caption + forced-alignment target) and `rimeDialect` (what the TTS speaks), because the spoken script is optimized for delivery, not reading. §14 sits one layer upstream and **generalizes the same split**: `CodeNarrator` *generates* the explanation from code (pass 1, clean) and then *optimizes it for voice* (pass 2, rime), producing both dialects directly. The code panel is a **third track** mapping to the spoken words — the caption-vs-voice divergence the stack already tolerates, generalized by one.

**One-line model:** author writes code → pass 1 generates ordered didactic *beats* (a sentence bound to a line range) → pass 2 rewrites each beat's text for engaging delivery (same beats, same lines) → clean beats become the caption + alignment text, rime beats become the spoken mp3 → the existing synth/align tail word-times it → the dispatcher reveals each beat's lines when its words are spoken. Timing comes from narration words, never code.

---

## 14.1 The narration model

```
Beat = {
  text:  string,            // one didactic sentence ("First we pull in the helper.")
  lines: [number, number],  // inclusive 1-based source-line range this beat explains/reveals
}
```

Beats are **ordered** and **top-down**: beat 0 is the broad goal (often `lines:[1,N]`), later beats narrow. `text` is the explanation; `lines` is what the panel reveals when that beat is spoken — a *consequence* of the narration, not an authored track.

The beat in the IR (`narrations[]`, §14.7) is the **pass-1 (clean) beat** — both the caption and the alignment target the dispatcher matches against `wordTimings` (§14.5). Pass 2's voice-optimized text is a parallel rewrite of the same beats (same count, same `lines`), joined into the spoken track only and never stored per-beat.

Maps onto the shipped E6-5 core: it takes a `RevealSpec` of `{ lines, revealAtMs }` steps; each beat is one step; the dispatcher supplies `revealAtMs` (§14.5). Core, goldens, `CodeBlock.tsx` need **zero change**.

---

## 14.2 `CodeNarrator` — the two-pass service (peer of `DialectTranslator`)

A new `@sa/voice` service, sibling to `services/translator.ts`, **not** a modification of it — and **one cohesive service owning both passes** (decided).

| | `DialectTranslator` | `CodeNarrator` (two-pass) |
|---|---|---|
| Input | one authored line | code block (`source`, `lang`, `mode`) + optional `focus` |
| Output | `{cleanDialect, rimeDialect}` 1:1 | pass 1 `{beats[]}` (explain) → pass 2 `{beats[]}` (deliver) |
| Cardinality | strict 1:1 | 1 block → N beats |
| Provider | Nebius `json_schema` | Nebius `json_schema` ×2 (one call per pass; models independently swappable) |
| Role | optimizes authored text for TTS | *authors* the explanation, then *optimizes it for voice* |

A code moment's text is produced by `CodeNarrator`, which produces both dialects, so the moment **bypasses `DialectTranslator`** (§14.3).

### Pass 1 — `narrate(req) → { beats }` (EXPLAIN) — SHIPPED (E6-3.5a)

Accurate explanation; `text` is plain didactic prose; the line mapping is committed here. This is the **`cleanDialect`** (caption + alignment target). Strict `json_schema`:
```
{ beats: [ { text: string (1..240 chars, one sentence, explains intent — no code verbatim),
             lines: [int>=1, int>=1] } ] }   // within 1..lineCount; ordered by start; first beat broad
```
Nonced anti-injection fence (code is data); didactic, top-down, mobile-pace. Cache: temp 0.1 + `sha256(source | lang | mode | focus | promptVersion1)`.

### Pass 2 — `optimizeForVoice(beats) → { beats }` (DELIVER) — E6-3.5b

Reshapes each beat's `text` for engaging spoken delivery (rhythm, pauses, emphasis, Rime-ready prosody) → the **`rimeDialect`**. **Structure-locked:** same beat count, same order, **identical `lines`** — only `text` changes. Throwing validator (count + `lines` must match the pass-1 input), because the line mapping is load-bearing and an engagement rewrite must never perturb it. Pass 2 cannot merge, split, drop, or reorder.

Pass 2 **inherits `DialectTranslator`'s Rime discipline** (decided): `spell()` for digit runs, the RED-FLAG performance-adjective ban, no stage directions. On its output it re-runs the Rime-safety validators **and** `assertNoVerbatimCode` (a rephrase must not sneak code-reading back in) **and** a per-beat word-count check. Cache: temp 0.1 (own model constant) + `sha256(pass1-beats-joined | rimePromptVersion)`, so tuning pass 2 re-runs **only** pass 2. Two `PROMPT_VERSION` constants.

**Whole-sequence vs per-beat — PROVISIONAL tuning lever.** Pass 2 receives **all beats at once** (whole-sequence) so it can vary rhythm and avoid "This…, Then…, Then…" monotony — the reason pass 2 exists. The structure-lock validator is guardrail **and instrument**: frequent fires on real episodes = "switch to per-beat"; rare fires = whole-sequence works, tune for rhythm. The choice is a **single mode flag** + prompt text; flipping needs no stage/schema/cache-shape change. **Assumed whole-sequence; revisit against the E6-9 fixture.** Failures fail loud (no silent retry) — that is the feedback loop.

---

## 14.3 Placement — a stage *before* translate that *replaces* translate for code moments

`CodeNarrator` runs as **`05.4-narrate-code`**, inserted **before `05.5-translate`** in `runMaterializationStages`, as an **injected port** (unit-testable without the LLM, heavy client out of the import graph). `cli/materialize.ts` threads `--skip-narrate-code` → `skipNarrateCode` through `MaterializeOptions`, mirroring `--skip-translate`.

**Lifecycle handoff.** `04-resolve`→`05-emit` writes IR before materialization. `VoiceEventSchema` requires `text: z.string()`, so `04-resolve` emits the resolved block with `text:""` + `audioSource:"code-narrator"` (empty string satisfies emit; `audioSource` is both the "text deferred" signal and `05.4`'s worklist selector — mirroring T5 video). Materialization runs `05.4`, per code-narrator voice event:

1. **Reconstruct source** from the moment's `codeBlockVisual` event (matched by `momentId` in `stageTimeline`): `lines.map(l => l.tokens.map(t => t.content).join("")).join("\n")`. Shiki tokens preserve every character → exact round-trip, stage stays self-contained on the IR, no raw-source schema field. *(Provisional, §14.12-d.)*
2. **Pass 1 (or cache-hit)** → clean beats. **Pass 2 (or cache-hit)** → rime beats (same `lines`).
3. **Write the voice event** (audioTimeline): `text` = joined clean; `debug.sourceText` = same; `debug.cleanDialect` = joined clean; `debug.rimeDialect` = joined rime; `debug.narrate` provenance.
4. **Write the codeBlockVisual event** (stageTimeline): `narrations` = the **clean** beats `[{text, lines}]` — the caption + alignment-match target (§14.5).

**Payoff — `05.4` is a drop-in replacement for `DialectTranslator` on code moments.** After step 3 the voice event has `debug.rimeDialect` set, `debug.cleanDialect` set, and `text === debug.cleanDialect` — exactly `05.5-translate`'s `isAlreadyTranslated` predicate. So **`05.5` skips code-narrator events (no API call, no edit to translate)**, and Rev A's empty-text crash cannot occur (`text` is the non-empty clean dialect). `05.6-synth` reads `debug.rimeDialect`; `05.7-align` aligns `debug.cleanDialect` → `wordTimings` keyed to clean words → exactly what the dispatcher matches the clean beats against (§14.5). No stage downstream of `05.4` branches on code-narration.

---

## 14.4 Cardinality — DECIDED from live bytes: one code moment = one utterance

The fixture: each moment has a **single** `audio` block; each speech moment yields **exactly one** `kind:"voice"` event (8 moments → 8 voice events). Strictly **1 moment → 1 utterance → 1 voice event**.

So a code moment stays one utterance: beats joined into it (clean → caption/align, rime → spoken); one mp3, one `wordTimings`. No cardinality change, synth/align reused verbatim. *Alternative not chosen — "one beat = one utterance" (1:N)* — cleaner for timing but new emit/timing surface the live model doesn't support; escape hatch if discrete per-beat audio pacing is later wanted.

---

## 14.5 Beat → ms resolution (dispatcher, render time)

At the **`CodeBlockDispatcher` (E6-7)**. Facts (fixture): `audioTimeline[].wordTimings` populated post-align (`moments[].audio.wordTimings` is `[]`); `wordTimings` ms are **utterance-local** (event `startMs:3060`, first word `startMs:120`) → **absolute reveal = `voiceEvent.startMs + wordTimings[i].startMs`**; `05.7-align` aligns against `debug.cleanDialect` → `wordTimings` keyed to **clean** words, which is exactly the text stored in `narrations[]`.

Per active `codeBlockVisual`: (1) select the moment's voice event by `momentId`; (2) for each beat, **subsequence-match its first 3–4 normalized words** against `wordTimings` (forward-only from the prior match, so beats stay monotonic) → `revealAtMs = voiceEvent.startMs + wordTimings[firstMatch].startMs`; (3) build `RevealSpec { kind:"audio-bound", steps:[{lines, revealAtMs}] }` → the shipped core.

**Why matching, not a stored index (Rev A).** ASR tokenizes independently of the LLM (`sovereignagents.co` → 4 words; `10,000` → "ten thousand"); one miscount shifts every later beat permanently. So no stored index — match leading words at render. Pass 2's reword is irrelevant here: the dispatcher matches *clean* text against *clean*-keyed `wordTimings`; align measures the (rime) audio against the clean text, as it does for all dialogue today.

**Fallbacks (never throws).** No match → that beat folds into the final reveal; matched beats reveal on time. Forward-only search guarantees monotonic order.

**Acceptance #2:** each beat reveals within **±1 frame** of its first spoken word — verified at the dispatcher (synthetic + real `wordTimings`).

---

## 14.6 Authoring surface

```yaml
- id: explain-pool
  audio:
    kind: code-narrated          # authoring-only kind (§14.7)
    speaker: profrod
    register: explainer
  codeBlock:
    source: |
      async def get_user(id):
          row = await db.fetch_one(q, id)
          return User(**row)
    lang: python
    mode: annotated
    focus: |                     # OPTIONAL hint → pass-1 prompt + cache key
      Emphasize that the await is what makes this non-blocking.
  characters: [ ... ]
```

`audio.kind: "code-narrated"` is authoring-only — carries `speaker`/`register`, **no `text`** (generated). `04-resolve` collapses it to a `speech`/`voiceOnly` block with `text:""` + `audioSource:"code-narrator"`. `focus` is optional, folded into pass 1 + its cache key. `mode`/`theme`/`panel`/`dimPrevious`/`skipLines`/`diffBase` stay as Rev 2 §5.1. The author never writes beat text, line ranges, ms, or the rime delivery.

---

## 14.7 IR & schema impact (Rev B changes nothing vs Rev A here)

The two-pass split is invisible to the IR. Shipped structures stay; the `narrations` *meaning* changed (Rev A) and a `narrate` debug block is added:

- **`narrations[]` = clean (pass-1) beats.** E6-1′ shipped `CodeBeatSchema = { text: z.string().min(1), lines: z.tuple([int,int]) }.strict()` (rename of `anchor`→`text`, no word index — dispatcher matches `text`'s leading words at render, §14.5). `SCHEMA_VERSION` 6→7 (**shipped**). Carries the **clean** text; pass-2 rime text is not stored per-beat.
- **Authoring kind collapses.** `content-collections` gains `code-narrated`; `02-validate`/`04-resolve` map it to `speech`/`voiceOnly` + `text:""` + **`audioSource:"code-narrator"`** (enum widened in E6-1′, **shipped**). synth/align need no new branch.
- **No resolved ms in the IR.**
- **`debug.narrate` (additive-optional, no bump; lands with E6-3.5b):**
  ```
  narrate: z.object({
    provider:       z.string(),
    ms:             z.number().int().nonnegative(),
    cacheHit:       z.boolean(),
    explainVersion: z.string(),   // pass-1 promptVersion
    voiceVersion:   z.string(),   // pass-2 promptVersion
    beatCount:      z.number().int().nonnegative(),
  }).strict().optional()
  ```
  Two version fields — one per pass — so a compiled episode records which prompts produced explanation and delivery.

---

## 14.8 The three tracks — all from `CodeNarrator`

- **Spoken** — joined **pass-2 rime** beats (`debug.rimeDialect` → synth → mp3). Optimized for delivery.
- **Caption** — **pass-1 clean** beats (`debug.cleanDialect`; also `narrations[].text`). Lock-step with the explanation; per-beat swaps off matched beat-start timings (§14.5).
- **Code panel** — reveal: beat `k` reveals `lines_k` at `revealAtMs(k)`, matched against the clean beats.

The clean/rime divergence is the stack's existing caption-vs-voice split — produced here by `CodeNarrator`, not `DialectTranslator`.

---

## 14.9 Premium-quality guardrails

**Pass 1** (shipped, `validateBeats`): `lines` within `1..lineCount`; `from<=to`; ordered by start (forward-only, §14.5); under the char cap (one sentence); **anti-verbatim** (no verbatim source-line quote, no punctuation soup — **throwing**). **Pass 2** (E6-3.5b): **structure-lock** (count/order/`lines` match pass-1 — throwing); **inherited Rime-safety**; **anti-verbatim re-run** on rime text; per-beat word-count. Determinism: temp 0.1 + two sha caches + two `promptVersion`s. Anti-injection: nonced fence both passes. Mobile pacing: more beats, not longer ones.

---

## 14.10 Fallbacks (deterministic, never throws at render)

- **No narration** (plain `speech` + code panel, or generation off): `all-at-once`.
- **Pass-1 failure / empty:** warn, degrade to `all-at-once`, build unblocked (placeholder discipline). A code moment never hard-fails for narration.
- **Pass-2 failure** (structure-lock/Rime-safety/API): fall back to the **pass-1 clean text as the rime text** — accurate prose is still speakable, just less lively; synth + reveal still correct, only delivery polish lost. Logged loud (visible during tuning).
- **Beat unmatched at render:** folds into the final reveal; matched beats reveal on time. Dispatcher degrades, never throws.

---

## 14.11 Sequencing impact on the `phase-e6-*` chain

| # | Tarball | Status |
|---|---|---|
| **E6-1′** | `phase-e6-codeblock-ir-beats` | **SHIPPED** — `CodeNarrationSchema`→`CodeBeatSchema` (`anchor`→`text`); `audioSource` +`"code-narrator"` ×3; `SCHEMA_VERSION` 6→7; transitional emit bridge. |
| **E6-2′** | authoring amendment *(not built)* | `code-narrated` kind + `focus`; `02-validate`; `04-resolve` collapse → `speech`/`voiceOnly` + `audioSource:"code-narrator"` + `text:""`; rename validate/resolve `anchor`→`text` (removes the E6-1′ bridge). **Producer of the signal E6-3.5b consumes.** |
| E6-3 | shiki-stage | Unchanged. |
| **E6-3.5a** | `phase-e6-code-narrator-service` | **SHIPPED** — service, **pass 1 (`narrate`)** + `validateBeats`. Standalone. |
| **E6-3.5b** | `phase-e6-code-narrator-stage` *(next)* | **pass 2 (`optimizeForVoice`)** on the same service + **`05.4-narrate-code`** (reconstruct source, both passes, dual-dialect writeback, `narrate` debug) + `05-materialize` wiring (insert `[05.4]` before `[05.5]`, `skipNarrateCode`) + `cli/materialize` flag. **No edit to `05.5-translate`** — `isAlreadyTranslated` skips automatically. |
| E6-4 | emit | Emits beats; unchanged. E6-1′ bridge maps legacy `anchor`→`text` until E6-2′. |
| E6-5, E6-6 | core, primitive | **SHIPPED, unchanged.** |
| E6-7 | dispatcher *(not built)* | Resolves beat→ms (§14.5); harness feeds synthetic + ASR-retokenized `wordTimings`. Plus grid/panel/mount (recon-gated on the unbuilt layout resolver). |
| E6-8, E6-9 | font, fixture | Fixture authored `kind: code-narrated`; eyeball beats for didactic quality **and delivery**; ±1-frame check; the whole-sequence pass-2 lever (§14.2) is evaluated here. |

**Dependency note:** E6-3.5b selects `audioSource:"code-narrator"` events, which don't exist until **E6-2′**. So E6-3.5b ships **dormant** (stage no-ops, stays green; `verify-full` never runs live materialization) and is unit-tested against a synthetic code-narrator IR. Natural order **E6-2′ → E6-3.5b → E6-7 → E6-8 → E6-9**; E6-3.5b may also precede E6-2′ (locked IR shapes; no-ops until the signal exists).

---

## 14.12 Open sub-decisions / impl-gates

- **(a) Translate reword — MOOT under Rev B.** `05.4` produces both dialects; `05.5-translate` skips code-narrator events (§14.3). Closed.
- **(b) Single vs per-beat utterance (§14.4).** Decided: single. Re-open only for discrete per-beat audio pacing (1:N).
- **(c) Pass-2 whole-sequence vs per-beat (§14.2) — PROVISIONAL.** Assumed whole-sequence; structure-lock validator is guardrail+instrument; one mode flag flips it. Evaluate at E6-9.
- **(d) Source to the stage (§14.3).** Default: reconstruct from `codeBlockVisual` tokens (no schema change). Escape hatch: carry raw `source` via the authoring amendment if reconstruction proves lossy (it doesn't for Shiki).
- **(e) Caption form.** Default: pass-1 clean text (the alignment target). Confirm vs the captions dispatcher at E6-7.

---

## 14.13 Risks

- **★ Generation quality is the product (both passes).** Weak pass-1 = wrong; flat pass-2 = monotone. Mitigation: anti-verbatim + broad-first + `focus` (pass 1); engagement prompt + whole-sequence rhythm + inherited Rime rules (pass 2); temp 0.1 + frozen caches. E6-9 must be **heard and read**, not just timed.
- **Pass-2 structure drift.** A merge/reorder would desync the reveal. Mitigation: structure-lock throwing validator — its fire rate is also the whole-sequence/per-beat signal (§14.2).
- **Caption/spoken/panel desync.** Reveal binds to the beat's first *clean* word, leading the explanation slightly — correct for "show, then explain."
- **Determinism leak.** Two LLM calls per code moment, both sha+`promptVersion` keyed. CI = cache-hits. Two cold-cache calls accepted (low volume; enables per-pass model choice).
- **Schema churn (E6-1′).** `SCHEMA_VERSION` 6→7 invalidated cached IR (intended). `narrate` is additive-optional (no further bump).

---

## 14.14 Acceptance (§14-specific, additive to Rev 2 §2)

1. A `code-narrated` moment compiles to a single voice event, `text` = joined clean beats; `moments[].audio.wordTimings` empty at emit, `audioTimeline[].wordTimings` populated post-align.
2. `05.4` writes `debug.cleanDialect` (pass 1) + `debug.rimeDialect` (pass 2) with `text === cleanDialect`, so `05.5-translate` **skips** the event; `05.6-synth` speaks rime; `05.7-align` aligns clean.
3. Pass 2 preserves beat count/order/`lines` (structure-lock); no verbatim code in either pass; deterministic across re-compiles.
4. The dispatcher resolves each beat within **±1 frame** of its first spoken word (synthetic + real `wordTimings`).
5. Pass-1 failure → `all-at-once`; pass-2 failure → clean text used as rime; the build never hard-fails for narration.
6. `tsc -b`, `lint:ci`, `make verify`/`verify-full`, `make viz-discovery-audit` green; E6-1′ / E6-3.5a / E6-5 / E6-6 unchanged.
