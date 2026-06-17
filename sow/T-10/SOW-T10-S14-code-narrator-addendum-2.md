# SOW — T10 · §14 — `CodeNarrator` (didactic code-narration addendum)

**Status:** Draft for implementation. Extends `SOW-T10-phase-e6-code-block` (Rev 2). This section is **written fresh** — Rev 2 assumed code is *spoken verbatim* and lines reveal on the spoken code word (its `NarrationSchema.anchor` = "the spoken word that triggers this range's reveal"; acceptance #2 = "within ±1 frame of the resolved ASR word-start"). That model is **wrong for the product** and §14 supersedes it (§14.0).
**Supersedes within T10:** the `anchor`-as-spoken-code-word semantics in Rev 2 §5.1/§5.2/§5.6 and the corresponding acceptance #2 wording. The *structures* shipped in E6-1…E6-6 stay intact; what changes is the **meaning** of the narration field and where the spoken text comes from (§14.7).
**Governing doctrine:** SOW Rev 21 §I (Grep First / File Set First / Sandbox proves mechanics / When in doubt, ASK). The cardinality and two-phase facts below are grounded in a real compiled fixture (`001-memory-architecture`), not inference.
**Recon basis (grounded, not inferred):** the compiled `CompiledEpisode` fixture for episode 001 and its source `.md`; the `@sa/voice` source dump (`DialectTranslator`, `RimeTTS`, `SpeechmaticsASR`, `WordTiming`/`AudioManifest`); the compiler stage list (`05.5-translate`, `05.6-synth`, `05.7-align`, `05.8-retime`, `05.65-extract-video-audio`); `content-collections.ts` `MomentSchema` audio union; the shipped E6-1…E6-6 code-block surface.
**Rev A — review hardening:** folds in a compiler/voice architectural review. Four changes from the first draft: (1) **beat→ms resolution is subsequence-matching, not a generation-time word index** — ASR re-tokenizes independently of the LLM's word count, so a stored index drifts and a single miscount shifts every later beat (§14.5, §14.7); (2) the `text: ""` placeholder + `audioSource: "code-narrator"` handoff at `04-resolve` is made explicit so `05-emit`'s `text: z.string()` doesn't throw before materialization runs (§14.3, §14.7); (3) `code-narrated` is an **authoring-only** kind that `04-resolve` collapses to a standard `speech`/`voiceOnly` IR block (so `synth`/`align` need no new branches), with `audioSource` carrying the routing signal (§14.6, §14.7); (4) `VoiceEventDebugSchema` gains a concrete optional `narrate` block (§14.7).

---

## 14.0 Why this section exists

Code read aloud verbatim — "var a equals a plus b" — is content slop. Humans don't narrate code token-by-token; they **explain what it does**, top-down: the broad goal first ("this function sums two values"), then the specifics ("we add `a` and `b` and store the result back in `a`"). A premium, didactic, mobile-first explainer narrates the *intent*, not the syntax, and shows only a few lines at a time as the explanation reaches them.

Rev 2 missed this. It wired reveal timing to the **code's own words** spoken aloud — which presumes the code is the script. The product needs the opposite: the **script is generated from the code**, the code is shown (not spoken), and reveal timing comes from the **narration's** words.

There is a direct, load-bearing precedent in the stack. `DialectTranslator` already splits one authored line into two surfaces — `cleanDialect` (what the caption shows) and `rimeDialect` (what the TTS speaks) — because the spoken script is optimized for delivery, not for reading. §14 sits one layer **upstream** of that split: a new `CodeNarrator` *generates* the didactic script from code, then hands it to the same translate→synth→align tail every other utterance already uses. The code panel becomes a **third track** that maps to the spoken words — exactly the caption-vs-voice divergence the system already tolerates, generalized by one.

**The one-line model:** author writes code → `CodeNarrator` generates an ordered set of didactic *beats* (each = a sentence of explanation bound to a source-line range) → the beats become the moment's spoken text → the existing pipeline word-times it → the dispatcher reveals each beat's lines when that beat's words are spoken. Timing comes from narration words, never code.

---

## 14.1 The narration model

A **beat** is the atomic unit §14 introduces:

```
Beat = {
  text:  string,            // one didactic sentence ("First we pull in the helper.")
  lines: [number, number],  // inclusive 1-based source-line range this beat explains/reveals
}
```

Beats are **ordered** and **top-down**: beat 0 states the broad goal (often `lines: [1, N]` — the whole block, "here's a function that sums two numbers"), and later beats narrow to specific ranges. A beat's `text` is what gets spoken; its `lines` is what the code panel reveals when that beat is spoken. The reveal is therefore a *consequence* of the narration, not a parallel authored track.

This maps cleanly onto the E6-5 core already shipped: the core takes a `RevealSpec` of resolved `{ lines, revealAtMs }` steps. Each beat becomes one reveal step; the dispatcher supplies `revealAtMs` from the beat's spoken position (§14.5). The core, the goldens, and `CodeBlock.tsx` need **zero change** — they already consume resolved steps and are deliberately blind to where the ms came from.

---

## 14.2 `CodeNarrator` — the service (peer of `DialectTranslator`)

A new `@sa/voice` service, sibling to `services/translator.ts`, **not** a modification of it. The distinction is sharp and must be preserved:

| | `DialectTranslator` (exists) | `CodeNarrator` (§14, new) |
|---|---|---|
| Input | one authored dialogue line | a code block (`source`, `lang`, `mode`) + optional author hint |
| Output | `{ cleanDialect, rimeDialect }` — 1:1 transform | `{ beats: Beat[] }` — **generative** |
| Cardinality | strict 1:1 (enforced by `assertNoWordCountExplosion`) | 1 code block → N beats (generative is the whole point) |
| Provider | Nebius `json_schema` | Nebius `json_schema` (same client, new prompt + schema) |
| Role | optimizes already-authored text for TTS | *authors* the text, from code |

**Critical:** `CodeNarrator` does **not** relax or reuse `DialectTranslator`'s anti-generation guard. They are alternative **front-ends** to the same synth→align tail. A normal moment's text comes from the author and passes through `DialectTranslator`; a code moment's text is *produced by* `CodeNarrator`. After that, both feed `05.6-synth` → `05.7-align` identically.

**Output schema (Nebius `json_schema`, mirrors the translator's structured-output discipline):**
```
{
  beats: [
    { text: string (1..240 chars, one sentence, TTS-ready prose — no code tokens read verbatim),
      lines: [int >= 1, int >= 1] }   // within 1..lineCount(source); ordered; first beat is the broad goal
  ]
}
```
The prompt is a nonced, anti-injection system prompt (mirroring `translator.ts`'s RED-FLAG vocabulary discipline) instructing didactic, top-down, mobile-pace explanation: broad intent first, then specifics; never spell out syntax; one idea per beat; keep each beat speakable in a breath. The **line mapping is the model's structured output** — we do not post-hoc match explanation to code; the generator commits to it.

**Determinism & cache (premium quality, reproducible builds):** temperature 0.1 + `sha256(source | lang | mode | diffBase | focusHint | promptVersion)` cache, written to the narrative cache exactly like `05.5-translate` caches by `sha256(sourceText)`. A given code block always yields the same beats; the generation is frozen into the authored layer, so re-compiles are deterministic and don't re-hit the LLM. `promptVersion` in the key lets a prompt improvement invalidate cleanly.

---

## 14.3 Placement in the pipeline — a new stage *before* translate

`CodeNarrator` runs as a new stage **`05.4-narrate-code`**, inserted **before `05.5-translate`** in the materialization phase (`runMaterializationStages`), as an **injected port** (`narrate: CodeNarrateFn`) exactly as the Shiki highlighter is injected into `resolve-code-blocks.ts` — so the stage is unit-testable without the LLM and the heavy client stays out of its import graph.

Why materialization and not the orchestrator: it produces the moment's **spoken text**, which `05.5-translate`/`05.6-synth` consume. It is generative-but-timing-independent (like tokenization) — it needs the code, never the audio — so it sits at the front of materialization, ahead of translate.

**The lifecycle handoff (the `text: ""` trap).** The orchestrator (`04-resolve` → `05-emit`) runs and writes the IR to disk *before* materialization runs as a separate pass. `VoiceEventSchema` requires `text: z.string()`, so `05-emit` would **throw** on a code-narrated moment that has no text yet. The fix mirrors the T5 video-audio precedent exactly (`05.65-extract-video-audio` consumes audio that `04-resolve` stubbed): **`04-resolve` emits the resolved audio block with `text: ""` and `audioSource: "code-narrator"`.** The empty string satisfies `z.string()` at emit; the `audioSource` discriminator is both the "text deferred" signal and stage `05.4`'s worklist selector. Then materialization runs:

1. **`05.4-narrate-code`** selects every voice event with `audioSource: "code-narrator"`, generates (or cache-hits) the beats from the moment's resolved `codeBlock`, and **populates `text`** = the beats' `text` joined in order (sentence-joined) — exactly as `05.7-align` populates transcribed text for video-overlay events today.
2. The **beat list** (text + lines, no index — §14.5) is carried onto the `codeBlockVisual` event (§14.7) so the dispatcher resolves reveals at render time.

From `05.5-translate` onward the event is an ordinary voice event whose `text` happens to have been filled by `05.4` rather than by the author — so `05.5`→`05.8` are **completely unchanged**: translate (TTS-optimized), synth to one mp3, align to one `wordTimings` array, preserving the 1:1 moment→voice cardinality the fixture proves (§14.4). No stage downstream of `05.4` branches on code-narration; `audioSource` is presentation-neutral metadata they already ignore.

**Open impl-gate (§14.12-a), narrowed by Rev A:** whether the joined beat text passes through `05.5-translate`'s *rewording*. This **no longer affects reveal timing** — resolution is subsequence-matching (§14.5), robust to both reword and ASR re-tokenization — so it reduces to a caption-form preference (clean vs rime) only. Non-blocking either way.

---

## 14.4 Cardinality — DECIDED from live bytes: one code moment = one utterance

The compiled fixture settles what Rev 2 left implicit. Each moment carries a **single** `audio` discriminated-union block (`speech | voiceOnly | hold`); each speech moment yields **exactly one** `kind:"voice"` event in `audioTimeline` (8 moments → 8 voice events; `counts.voiceEvents: 8`). The model is strictly **1 moment → 1 utterance → 1 voice event**.

**Therefore §14 keeps a code moment as one utterance.** The beats are joined into that single utterance's text; one mp3, one `wordTimings` array. This requires **no change to the moment→voice cardinality**, no new emit/timing surface, and reuses synth/align verbatim — the minimal, precedent-faithful path.

**Alternative documented, not chosen — "one beat = one utterance" (Option A).** A code moment could instead expand into N voice events (one per beat), making each beat's reveal trivially its own utterance's `startMs` with no word-offset mapping. It is cleaner *for timing* but changes the moment→voice model to 1:N — new emit/timing/duration-chaining surface — which the live 1:1 model does not support today. **Recommend the single-utterance model; flag Option A as the escape hatch** if discrete per-beat audio pacing is later judged worth the cardinality change. (If product feedback wants hard pauses between beats, revisit.)

---

## 14.5 Beat → ms resolution (at the dispatcher, render time)

Timing is resolved where Rev 2 §3.1 put it — the **`CodeBlockDispatcher` (E6-7)**, at render time, against the materialized `audioTimeline`. §14 only changes *what* it resolves: a **beat index**, not a fuzzy code word.

Facts the resolution rests on (grounded in the fixture):
- `audioTimeline[].wordTimings` is populated post-align; `moments[].audio.wordTimings` is `[]`. The dispatcher reads the **timeline**, never the moment block.
- `wordTimings` ms are **utterance-local** (`intro-01`'s event `startMs:3060`, first word `startMs:120`). So **absolute reveal = `voiceEvent.startMs + wordTimings[i].startMs`**.

Resolution algorithm, per active `codeBlockVisual`:
1. Select the moment's voice event from `audioTimeline` (deterministic: the `kind:"voice"` event whose `momentId` matches; if several, the one whose window contains the block's `startMs` — same selection rule E6-7 pins).
2. For each beat `k`, find its start in the spoken utterance by **subsequence-matching the beat's first few normalized words** against the event's `wordTimings` sequence (lowercase, punctuation-stripped; match the leading 3–4 content words as an ordered run, searching forward from the previous beat's match position so beats stay monotonic). `revealAtMs(k) = voiceEvent.startMs + wordTimings[firstMatchedIndex_k].startMs`.
3. Build the `RevealSpec` `{ kind: "audio-bound", steps: [{ lines, revealAtMs }] }` and feed the (already-shipped) `codeBlockLayout` core.

**Why matching, not a stored index (Rev A — the critical fix).** A generation-time word index (`wordStart`) is brittle exactly where it matters: ASR tokenizes **independently** of how the LLM counted words. `sovereignagents.co` (LLM: 1 word) aligns as "sovereign agents dot co" (4); `10,000` (1) aligns as "ten thousand" (2). A single miscount doesn't mis-time one beat — it **permanently shifts every later beat's index**, desyncing the whole reveal. And this drift happens *regardless of reword*, because Speechmatics segments on its own terms. So there is **no stored index** in the IR; the dispatcher matches the beat's leading words against the aligned timings at render time. This is resilient to both ASR re-tokenization and any translate-stage rewording, and it's why open-gate (a) no longer touches timing. Matching the *leading run* (not a single word, not the whole beat) is the sweet spot — robust to a missed word mid-beat, cheap, and monotonic-searchable.

**Fallbacks (preserved, never throws).** If a beat's leading run finds no match (heavy reword, a dropped word), that beat folds into the final reveal; matched beats reveal on time (§14.10). The forward-only search guarantees monotonic reveal order even if two beats share leading words.

**Acceptance #2, restated.** Rev 2's "within ±1 frame of the resolved ASR word-start" becomes: *each beat reveals within ±1 frame of its beat's first spoken word* — verified at the dispatcher against synthetic + real `wordTimings`, the E6-7 dispatcher harness case.

---

## 14.6 Authoring surface

The author writes the code and *optionally* steers the narration; they never write the beats or any timing:

```yaml
- id: explain-pool
  audio:
    kind: code-narrated          # NEW audio kind (§14.7): "this moment is narrated from code"
    speaker: profrod
    register: explainer
  codeBlock:
    source: |
      async def get_user(id):
          row = await db.fetch_one(q, id)
          return User(**row)
    lang: python
    mode: annotated
    focus: |                     # OPTIONAL author hint, free text → into the CodeNarrator prompt
      Emphasize that the await is what makes this non-blocking.
  characters: [ ... ]
```

- `audio.kind: "code-narrated"` is a new member of the moment audio union **at authoring time only**. It carries `speaker`/`register` (who narrates, in what voice) but **no `text`** — the text is generated. It is the authoring signal that routes the moment through `05.4-narrate-code`. In the IR it does **not** survive as a distinct kind: `04-resolve` collapses it to a standard `speech`/`voiceOnly` voice block with `text: ""` + `audioSource: "code-narrator"` (§14.7), so the compiled timeline and every stage after `05.4` see an ordinary voice event.
- `focus` is an optional free-text hint folded into the generation prompt (and into the cache key). Absent ⇒ pure code-only generation.
- `mode`/`theme`/`panel`/`dimPrevious`/`skipLines`/`diffBase` stay as Rev 2 §5.1 — they're presentation, owned by the existing `CodeBlockAuthoring`.

**What the author does NOT write:** beat text, line ranges, anchors, or ms. The generator owns the explanation and the mapping.

---

## 14.7 IR & schema impact (and the relationship to shipped E6-1…E6-6)

The shipped structures stay; the `narrations` field's **meaning** changes, and a few fields are added. Concretely:

- **`narrations[]` reframed.** E6-1 shipped `CodeNarrationSchema = { anchor: string, lines: [int,int] }` where `anchor` was "the spoken code word." §14 reframes it to a **generated beat**:
  ```
  CodeBeatSchema = z.object({
    text:  z.string().min(1),                          // the generated didactic sentence (dispatcher matches its
                                                        //   leading words against wordTimings — §14.5)
    lines: z.tuple([z.number().int(), z.number().int()]),
  }).strict()
  ```
  **No `wordStart` / word-index field** (Rev A): the dispatcher resolves timing by subsequence-matching `text`'s leading words at render time, so a stored index would only be a drift liability (§14.5). This is a **field-shape change** (rename `anchor`→`text`), delivered as an **E6-1 amendment tarball** (`phase-e6-codeblock-ir-beats`, §14.11) with a `SCHEMA_VERSION` bump (current+1; grep governs, as Rev 2 §5.5 insists). E6-2…E6-6 are structurally compatible (the renderer core already takes resolved steps; only the dispatcher and the authoring/validate layers read the new shape).
- **Authoring kind is authoring-only; IR collapses it.** `content-collections.ts` moment audio union gains `code-narrated` (§14.6), but it is **not** an IR kind. `02-validate`/`04-resolve` map it to a standard `speech` block (or `voiceOnly` if `speaker === "narrator"`) carrying `text: ""` and **`audioSource: "code-narrator"`** (a new optional discriminator on the resolved/IR voice block, peer of T5's `audioSource: "video"`). Result: no new `kind` ripples into `ResolvedAudioSchema`/`AudioEventSchema`, and `05.6-synth`/`05.7-align` need **no** `if (kind === "code-narrated")` branch — they process a normal voice event. `audioSource` does double duty: the deferred-text signal for `05-emit` (empty string is valid) and `05.4-narrate-code`'s worklist selector.
- **No resolved ms in the IR.** Unchanged from Rev 2 §3.1: the event carries beats (text + lines), never `revealAtMs`. Each renderer resolves against its own `audioTimeline`.
- **`debug` provenance — concrete schema addition.** `VoiceEventDebugSchema` in `@sa/episode-ir/src/schema.ts` gains an optional `narrate` block alongside `translate`/`synth`/`align`:
  ```
  narrate: z.object({
    provider:      z.string(),
    ms:            z.number().int().nonnegative(),
    cacheHit:      z.boolean(),
    promptVersion: z.string(),
    beatCount:     z.number().int().nonnegative(),
  }).strict().optional()
  ```
  so a code-narrated episode is auditable the way `debug.translate`/`debug.align` already are.

---

## 14.8 The three tracks (spoken / caption / code panel)

§14 generalizes the existing two-track (caption vs voice) split to three, all derived from the beats:

- **Spoken track** — the joined, TTS-optimized beat text (→ `rimeDialect` → mp3). What the viewer hears.
- **Caption track** — what the subtitle shows during a code moment. Default: the current beat's `text` (the `cleanDialect` of that beat), so captions stay in lock-step with the spoken explanation. (The caption renderer already consumes per-word timing; the dispatcher can drive per-beat caption swaps off the same matched beat-start timings (§14.5) — confirm against the captions dispatcher in E6-7.)
- **Code-panel track** — the reveal: beat `k` reveals `lines_k` at `revealAtMs(k)`. The pedagogical surface.

All three are functions of one generated structure. The character's speech bubble carries the spoken beat; the code panel reveals the lines; nothing is duplicated illegibly on mobile.

---

## 14.9 Premium-quality guardrails

The generator is the quality bottleneck, so the guardrails are first-class, not afterthoughts:

- **Validators (mirror `translator.ts`'s 7 throwing validators):** every `beat.lines` within `1..lineCount(source)`; beats ordered and covering (no gap that leaves code never explained — warn); first beat is broad (`lines` spans ≥ half the block — heuristic, warn); no beat `text` contains a verbatim code token run over K chars (the anti-"var a equals a plus b" guard — the core didactic requirement, **throwing**); each `text` is one sentence under the char cap; beats strictly ordered by their `lines` start (so the dispatcher's forward-only match stays monotonic).
- **Determinism:** temp 0.1 + sha cache (§14.2); frozen into the authored layer.
- **Anti-injection:** nonced system prompt; the code `source` is data, never instructions (a code comment must not be able to steer the narrator).
- **Mobile pacing:** the prompt targets short beats; long blocks get more beats, not longer ones — "few lines at a time" is enforced by beat granularity, not by shrinking the panel.

---

## 14.10 Fallbacks (deterministic, never throws at render)

- **No `codeBlock` narration** (author used plain `kind: speech` with a code panel, or generation disabled): the block is `all-at-once` — the dispatcher's existing fallback. The code shows complete, no reveal.
- **Generation failure / empty beats:** the narrate stage warns, the moment degrades to `all-at-once`, and (placeholder discipline, mirroring T6) the build stays unblocked. A code moment never hard-fails for want of narration.
- **Beat unmatched at render** (reword path, no subsequence hit): that beat folds into the final reveal; matched beats reveal on time. The dispatcher degrades, never throws (Rev 2 §5.6 discipline, preserved).

---

## 14.11 Sequencing impact on the `phase-e6-*` chain

§14 inserts work and reframes the dispatcher. Proposed deltas to Rev 2 §9:

| # | Tarball | §14 change |
|---|---|---|
| **E6-1′** | `phase-e6-codeblock-ir-beats` *(new amendment)* | Reframe `CodeNarrationSchema` → `CodeBeatSchema` (`anchor`→`text`, no word index); `SCHEMA_VERSION` current+1. Small, surgical, supersedes the E6-1 `anchor` semantics. |
| E6-2 | authoring/validate | Add the `code-narrated` audio kind + `focus`; the §14.9 validators (the anti-verbatim guard is the new throwing one). |
| E6-3 | shiki-stage | Unchanged (tokenize-only, orchestrator). |
| **E6-3.5** | `phase-e6-code-narrator` *(new)* | The `CodeNarrator` service in `@sa/voice` + the `05.4-narrate-code` materialization stage (injected `narrate` port) + cache. The generative core of §14. |
| E6-4 | emit | Emit beats (text+lines) onto the event; unchanged otherwise. |
| E6-5, E6-6 | core, primitive | **Unchanged** — already shipped; they consume resolved reveal steps and are blind to beats. |
| E6-7 | dispatcher | **Now resolves beat→ms** (§14.5) — subsequence-match each beat's leading words against `wordTimings` → `voiceEvent.startMs + wordTimings[matchIndex].startMs`; the dispatcher harness case feeds synthetic beats + `wordTimings` (including ASR-retokenized and reworded inputs) and asserts reveal ms + all fallbacks. Plus grid/panel/mount (still recon-gated on the unbuilt layout resolver — §14 does not touch it). |
| E6-8, E6-9 | font, fixture | Fixture episode now authored with `kind: code-narrated`; the ±1-frame check is the §14.5 restatement. |

E6-5 and E6-6 staying untouched is the payoff of the pure-core/shell split: the narration model changed twice and the renderer never had to.

---

## 14.12 Open sub-decisions / impl-gates

- **(a) Translate reword vs bypass for beat text.** Rev A demotes this from a timing gate to a **caption-form preference only**. Reveal timing is subsequence-matched at render (§14.5), robust to reword and ASR re-tokenization alike, so it does not depend on whether translate rewords. What remains: whether the caption shows the clean or rime form of each beat (§14.8). Non-blocking; pick in implementation.
- **(b) Single-utterance vs per-beat-utterance (§14.4).** Decided: single utterance. Re-open only if discrete per-beat audio pacing is wanted (would change cardinality to 1:N).
- **(c) Caption track during code moments (§14.8).** Default to per-beat caption; confirm the captions dispatcher can swap on the matched beat-start timings (§14.5) when E6-7 lands.
- **(d) Generation provider/prompt ownership.** `CodeNarrator` reuses the Nebius client `DialectTranslator` uses; the prompt + `promptVersion` live with the service. Pin the exact client surface in the E6-3.5 recon.

---

## 14.13 Risks

- **★ Generation quality is the product.** A weak beat set reads as slop regardless of the rendering. Mitigation: the anti-verbatim throwing validator, the broad-first/specific-later prompt structure, temp 0.1 + frozen cache for consistency, and the `focus` hint for author steering. The fixture baseline (E6-9) must be eyeballed for didactic quality, not just timing.
- **Word-offset drift (gate a).** Reword between generation and align breaks a naive index. Mitigation: bypass reword (recommended) or subsequence-match; never single-word fuzzy.
- **Caption/spoken/panel desync.** Three tracks from one source reduces this, but a beat whose lines reveal before its words are spoken reads wrong. The dispatcher binds reveal to the beat's *first word* (not its midpoint), so reveal leads the explanation slightly — correct for "show, then explain."
- **Schema churn (E6-1′).** Reframing a shipped field + a `SCHEMA_VERSION` bump invalidates cached IR (intended; coordinate with in-flight IR work, as every prior bump did).
- **Determinism leak.** A non-cached or temperature-drifting generation would break reproducible builds. Mitigation: the sha cache is mandatory and `promptVersion`-keyed; CI builds must be cache-hits.

---

## 14.14 Acceptance (§14-specific, additive to Rev 2 §2)

1. A `code-narrated` moment compiles to a single voice event whose spoken text is the joined beats; `moments[].audio.wordTimings` empty at emit, `audioTimeline[].wordTimings` populated post-align (the 1:1 model holds).
2. The dispatcher resolves each beat's reveal within **±1 frame** of the beat's first spoken word (synthetic-`wordTimings` dispatcher harness case + the real fixture).
3. No beat narrates code verbatim (the throwing validator); generation is deterministic across re-compiles (cache-hit, identical beats).
4. Generation failure / no narration degrades to `all-at-once`; the build never hard-fails for narration.
5. `tsc -b`, `lint:ci`, `make verify`, `make viz-discovery-audit` green; E6-5/E6-6 unchanged and still green.
