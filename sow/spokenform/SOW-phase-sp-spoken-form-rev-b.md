# SOW -- Phase SP - Spoken-Form Notation Narration (`phase-sp-*`) -- Rev B (design rev; holds for Master's ratification)

**Status:** DESIGN REV. Recon complete, design ruled by Master across this conversation. **No code has moved.** This doc records the recon (byte-cited), the ratified design, the two-stage build plan, the automated gate, and the named open build questions. Build begins only on ratification of this doc, in a SP worktree, one tarball at a time. This filing is a document commit in the SOWs repo, not a platform code change.
**Owner:** Phase SP (implementing-Claude). **Master Claude** ruled the forks; SP surfaced them with byte evidence and recommendations.
**Recon worktree:** `sovereignagents-platform` @ `feat/54-arxiv` (read-only; HEAD `1c4c37fc`). **Build worktree (post-ratification):** a new `feat/sp-spoken-form` forked from the integration tip -- the per-track-PR model (Rev 29 section 8.2); the Rev A "on feat/54-arxiv" phrasing was the same loose wording DG corrected, and SP makes the same correction at build time.
**Parent:** Rev A (kickoff) + Master State Rev 29 section 3 (NEXT/READY -> SP), section 2 (critical path), section 5.F (the pivot that named this gap).
**Rule that governed this rev:** grep first, live bytes win -- over Rev A's own claims and the board. Two such corrections are recorded below.

---

## 0. The two corrections the recon forced (live bytes beat the doc)

1. **905 exists.** The board (Rev 29 section 3) lists `905 fixture-notation-text-coverage` as NEXT/READY, unstarted. The disk says otherwise: `content/episodes/905-fixture-notation-text-coverage.md` is present, with a full moment body (equation/glossary/citation/algorithm beats), and is the acceptance fixture for `phase-fx-notation-mount`. So SP does **not** author 905; SP **appends** a spoken-form beat to the existing fixture, reusing its already-authored tokens.
2. **The spoken-vs-display divergence already exists.** Rev A section 1.2 states "the display text and the spoken text are the same string; they must diverge." That premise is false as-built. The `05.5-translate` stage already splits every voice line into two dialects and carries both. The SP design therefore is not "create a divergence" but "feed math verbalization into the divergence that already exists."

---

## 1. Recon findings (byte-cited; the answers to Rev A section 3)

### 1.1 Where text becomes audio, and who consumes it (Rev A 3.1 + 3.2)
The materialize chain (as-built, from `packages/episode-materializer/src/materialize.ts`) is:
`05.4 narrate-code -> 05.5 translate -> 05.65 extract-video-audio -> 05.6 synth -> 05.7 align -> 05.8 retime` (then music-bed, resolve-overlays).

- **translate** (`translate/process-event.ts`): calls the Nebius dialect translator on `sourceText`, then mutates the event in place -- `event.text := translation.cleanDialect` and `event.debug.{sourceText, rimeDialect, cleanDialect}` are stamped. Keyed by `sha256(sourceText)`, cached.
- **synth** (`synth/process-event.ts`): reads `const rimeDialect = event.debug?.rimeDialect;` and FAILS the event if absent ("no rimeDialect in debug -- was 05.5 skipped?"). It hands exactly that to `synthOrCache({ text: rimeDialect, ... })`, which calls `tts.generate({ text: req.text, ... })` (`synth/synth-or-cache.ts`). **So the literal bytes Rime speaks are `event.debug.rimeDialect`.**
- **align** (`align/process-event.ts`): `const expectedText = event.debug?.cleanDialect ?? event.text;` -- the ASR anchors to the clean dialect (`align/align-or-cache.ts:29`: "The clean spoken script the aligner anchors to").
- **display** (`comic-episodes/.../CaptionsDispatcher.tsx`): renders `event.text` (== `cleanDialect`) as a plain string. There is **no inline-KaTeX parsing of caption/bubble text anywhere** in the render path -- `episodeRoot.tsx` imports `katex/dist/katex.min.css`, but only the structured `Equation`/notation primitives call `katex.renderToString`; caption text is printed verbatim.

**Consumer count (the seam-fork decider):** the spoken (TTS) form has exactly **one** consumer -- synth, via `rimeDialect`. No renderer reads `rimeDialect`. Renderers read `event.text` (== `cleanDialect`) for **display**, and ASR anchors to `cleanDialect`. Three text reps already coexist (`sourceText` / `rimeDialect` / `cleanDialect`), all carried in `event.debug`, at `SCHEMA_VERSION = 8`.

### 1.2 The engine landscape (Rev A 3.4)
No math-to-speech library is a dependency anywhere: a search for `speech-rule-engine | mathjax | sre` across every `package.json` returns nothing. So the Rev A idea "E-RULES via KaTeX -> MathML -> SRE" would mean **adding a heavy dependency**, which fights invariant 4 (heavy deps compile-time-only, via injected ports) and the deterministic/golden-testable bar. KaTeX itself lives at `packages/episode-visuals/src/notation/` (Rev A's `render-remotion/viz/notation` path was stale -- a stale comment header still names the old path in `katexOptions.ts:1`; the file location wins). `Equation.tsx:96` renders via `katex.renderToString`.

### 1.3 The authored surface (Rev A 3.5)
- **Inline math in voice lines is real and live.** `content/episodes/924-mas-gpt-one-inference.md`, beats 03 and 04, author `$Q$`, `$\text{MAS} = \text{MAS-GPT}(Q)$`, and `$A = \text{MAS}(Q)$` directly inside the `text:` of `kind: speech` beats. That string is `sourceText` -> `cleanDialect` -> spoken by Rime as characters: "dollar sign Q". **The today-bug is concrete, not hypothetical.**
- **LaTeX in these strings is fragile.** `924` line 112 carries a corrupted `\text` -- the backslash-t collapsed into a literal TAB (`$A = <TAB>ext{MAS}(Q)$`). Whatever produced it, it is the live proof that LaTeX inside a transformed string can lose characters silently. The design must **never round-trip verbatim KaTeX through a transform that can drop a character.**
- **`\term{}` only ever sits on a `latex:` line** (every `\term{` hit across `content/episodes` is inside a structured `notation:` / `latex:` block, never in a voice `text:`), and it is **two-arg**: `\term{id}{glyphs}` (e.g. `\term{q}{Q}`), not the single-arg `\term{word}` Rev A assumed. So the verbalizer's voice-line job is `$...$` / `$$...$$`; `\term` tagging is a structured-notation concern that belongs to the on-screen overlay (stage 2), not the voice transform.

### 1.4 The Thing-3 highlight mechanism (Rev A 3.3)
Two distinct maps, both anchored to `wordTimings` (which ASR produces by aligning the synth audio against `cleanDialect`):
- **Positional caption reveal** -- `core/captionPaging.ts:93` "Map the i-th display token to the i-th spoken timing"; `BubbleDispatcher.tsx`'s `wordDrivenReveal` reveals display text by character position across the `wordTimings` count. This works **because display text == cleanDialect == what ASR heard**, so the i-th display word and the i-th spoken timing are the same word.
- **Content-addressed term highlight** -- `NotationDispatcher.tsx` calls `resolveTermBindings({ termBindings, wordTimings, voiceStartMs })`; `notation/resolveNotationBindings.ts:26`: a binding is "an anchor word (must appear in the spoken text), a term id, a target state." The `\term{id}{glyphs}` span lights when its **anchor word is spoken**. This is NOT positional -- it is content-addressed, which is the key that lets a verbalized math description light the right part of a formula overlay.

---

## 2. The ruled design

### 2.1 Seam -- ruled: at the translate seam; no IR field; no SCHEMA_VERSION bump
The verbalization is the same class of work `05.5-translate` already performs (source text -> machine-optimized spoken forms), and the TTS form has exactly one consumer (synth). So the spoken form is **derived/produced in the translate-seam pipeline** and carried in the existing `event.text` / `event.debug` reps -- no new IR field. **S-FIELD is rejected** on the consumer trace (no renderer needs a spoken form distinct from display), so there is **no second bump**. `SCHEMA_VERSION` stays `8` (`episode-ir/src/constants.ts:214`); the only planned bump remains OV's 8 -> 9, untouched by SP. This honors invariant 1 (render-target-agnostic IR; reach for a field only after proving the adapter cannot derive it) and the "can the adapter derive it?" rule.

### 2.2 Engine -- ruled: hybrid; deterministic LLM-seedable append-only lookup table + LLM fallback
A pure deterministic LaTeX -> spoken core, seeded for the linear-algebra vocabulary AI explainers start with (the teacher's blackboard register: `\cdot` -> "dot product" not "dot"; `x^2` -> "x squared"; `\sum_{n=2}^{5}` -> "the summation from n equals two to five"; `\frac{a}{b}` -> "a over b"; `\sqrt{}` -> "the square root of"; `\alpha` -> "alpha"; `=` -> "equals"). The table is **append-only and LLM-seedable**: an unseen symbol/span falls back to the LLM, whose answer can be written back as a new table entry, deterministic and cached forever after. Pure core = golden-testable and zero-API for the common case; the LLM (the `narrate-code` precedent -- an injected, cached materialize-stage LLM port) handles the hard/novel spans. This avoids adding any new dependency (section 1.2) and keeps the heavy path behind an injected port (invariant 4).

### 2.3 Two stages -- ruled (one-defect-per-cut applied to two different kinds of work)
The cut contains a **transform** and a **generation** problem. They ship as two tarballs, both `phase-sp-*`, sequenced.

**Stage 1 -- the voice transform (first tarball).** Scope is the **voice path only**. For every inline `$...$` / `$$...$$` in a voice-reaching field (`audio.text` and caption `text:`; NOT `latex:` / structured `notation:` blocks), verbalize the span via the hybrid engine and substitute the spoken English **into the line before the existing dialect translator sees it**. The now-math-free English line flows through translate -> synth -> align -> display unchanged. The voice says "the summation from two to five equals fourteen"; the caption shows that same plain English (which the caption path already renders); ASR aligns against it; **Thing-3's positional reveal keeps working because display == ASR-anchor by construction** (section 1.4). No overlay, no `\term` tagging, no generation, no render-path change, no bump. This alone ships the proven `924` today-bug fix and is fully golden-testable.

**Stage 2 -- the generation (gated follow-on tarball).** The on-screen `Equation` overlay (the structured KaTeX surface 905 already uses) plus the synced highlight, shipped **together as one generated bundle** -- a formula on screen that does not light as it is described is a half-feature. This is generation, not a transform: deciding **whether** to surface a formula, **which** one, **where**, how to tag its `\term{id}{glyphs}` spans, and **which anchor words** in the spoken description bind them is pedagogical judgment (LLM-leaning). The highlight reuses the existing `resolveTermBindings` rail (section 1.4): the verbalizer must emit **anchor-bearing speech** whose words are the anchors that bind the overlay's `\term` spans ("summation" lights the `\sum` span), and the matching `\term`-tagged KaTeX overlay. SP feeds the rail T4 already built; it does not invent a math-highlight path (invariant 5; extend-don't-invent).

**Boundary statement (the load-bearing line):** stage 1 = voice transform; stage 2 = all generation. Auto-emitting the overlay is generation, not a separable easier piece, so it is stage 2, bundled with the highlight. The full ruling (D1 voice correctness + on-screen KaTeX overlay + synced highlight) is **complete across the two stages, not reduced** -- stage 1 is the voice correctness, stage 2 is the overlay + highlight. An author can still add a `notation:` block manually in the stage-1 world (as 905 does) to show a formula; stage 1 simply does not auto-generate one.

### 2.4 The placeholder / KaTeX protection, and the sentinel honesty
The verbatim KaTeX of every extracted span is recorded in a span table at extraction and is **never round-tripped through an LLM** (section 1.3's fragility lesson). In the recommended stage-1 architecture the math span is resolved to English **before** the dialect translator runs, so neither raw KaTeX nor a sentinel needs to survive a Nebius pass for the voice path -- the 924:112 mangle class is sidestepped for stage 1. The recorded KaTeX feeds stage 2's overlay byte-identically. A placeholder sentinel is needed only if a build instead routes a token **through** the dialect translator (or if stage 2's bundling requires it). In that case the sentinel must be **ASCII** and its survival of a real Nebius pass must be **proven by experiment, not asserted** (924:112 is the live proof that "the LLM will not mangle it" can fail). See section 7, open question O2.

---

## 3. Scope (in / out)

**In (stage 1):** detect inline `$...$` / `$$...$$` in voice-reaching fields; verbalize via the hybrid engine (deterministic LA lookup + LLM fallback, seedable/cached); substitute English before translate; record the verbatim span table; the automated gate (section 5). Display path byte-unchanged. The 905 stage-1 beat.

**In (stage 2):** auto-emit the `Equation` overlay from a voice-line span; anchor-bearing verbalization; `\term{id}{glyphs}` tagging; reuse `resolveTermBindings` for the synced highlight; the 905 stage-2 live-highlight beat.

**Out:** the visual KaTeX renderer (T4 -- shipped, untouched; display text byte-unchanged by SP); the ASR alignment mechanism itself (only its interaction with the spoken text is in scope); the T15 agent (SP is its prerequisite); any change to a renderer's import graph (heavy deps via injected ports only); `latex:` / structured `notation:` blocks are NOT verbalized (they already carry separate authored spoken text -- 905); the BR/WP/HUD worktrees and files.

---

## 4. Acceptance (the bar; the audio is the verdict)

**The automated gate (hard, build-failing -- the stand-in for the absent human reviewer; nothing here is human-reviewed):**
1. **Spans balanced:** count of extracted `$...$` spans == count reinserted/accounted; **fail-loud, fails the build** on mismatch. No raw `$...$` may leak to TTS.
2. **KaTeX byte-identical:** any recorded/reinserted KaTeX is byte-identical to the source span; **fails the build** otherwise (the 924:112 guard).
3. **Golden spoken string:** the verbalized output per span is golden-asserted (deterministic core is pure + golden-testable).

**Stage 1 acceptance:** (1) a voice line with inline math produces the correct spoken English (golden); (2) display text for that line is the verbalized English, ASR aligns, Thing-3 positional reveal intact; (3) the visual path is byte-unchanged elsewhere; (4) **an actual synth + listen** confirms the voice says "x squared" / "summation from ...", not "dollar sign" -- the audio is the verdict, not the golden string; (5) `make verify-full` (full gate, fresh cache -- a `--cache` can hide a failing gate) plus the synth listen.

**Stage 2 acceptance:** the auto-emitted overlay renders the verbatim KaTeX; the anchor-bearing speech lights the correct `\term` spans via `resolveTermBindings`, proven on the 905 live beat; warm re-run makes 0 LLM calls (content-hash cached); full gate + render + listen.

---

## 5. The 905 fixture beats (SP's regression home -- the existing fixture, extended)
905 already authors the attention equation `\mathrm{Attention}(Q,K,V)=\mathrm{softmax}(\frac{\term{q}{Q}\term{k}{K}^{\top}}{\sqrt{d_k}})V` as a structured `notation: { kind: equation }` block on a live speech beat, with `\term{q}{Q}` / `\term{k}{K}` highlight bindings and hold beats that are zero-API.
- **Stage 1 beat:** a new speech beat whose `text:` carries **inline** `$...$` (reusing 905's authored tokens, e.g. an inline `$Q$` / a small sum), whose verbalized spoken-form string is **golden-asserted**, kept as the only added zero-API assertion where possible.
- **Stage 2 beat:** one live-API beat that synthesizes the verbalized form and proves the synced `resolveTermBindings` highlight fires from the spoken anchors (the existing 905 live beat is the model for keeping it the only non-deterministic beat).

---

## 6. SCHEMA_VERSION
**No bump.** `SCHEMA_VERSION = 8` is unchanged by SP. The spoken form is derived/carried in existing reps (`event.text` / `event.debug`); no new IR field (section 2.1). The only planned bump remains OV's 8 -> 9, with which SP does not interact.

---

## 7. Open build questions (named recon steps -- to resolve at build start, NOT assumed now)
- **O1 -- attachment shape.** Stage 1 attaches as a pre-pass that verbalizes before translate. Open: is it a distinct `MaterializeStage` registered in `runStages` ahead of `05.5-translate`, or a pre-step folded into the translate stage glue? Recon at build start: read `substrate/stage.ts` `runStages` + `materialize.ts` stage list, decide for the smallest correct seam. Recommendation: a distinct injected port (mirrors `narrate-code` being its own stage; keeps the dialect translator's defended prompt untouched in the deterministic case).
- **O2 -- translator prompt + sentinel.** The translator system prompt (`voice/src/services/translator.ts`) has explicit rules for pauses (R1), double-pauses (R2), spell-out (R3) and a nonced injection fence, but **no visible rule for preserving an opaque token verbatim and not speaking it.** Open: does the recommended pre-translate-verbalize architecture (which sends only plain English to the translator) avoid needing any prompt change -- and if a future path routes a sentinel through Nebius, what sentinel survives? Recon: read `buildSystemPrompt` past R3 + the 7-validator list. Experiment (not assertion): a real Nebius pass over a sentinel-bearing line, asserting the token returns intact and unspoken, before any reinsert logic is trusted. **This is the one-layer-shallow guard -- the seam location is proven; the translator carrying a sentinel is not.**
- **O3 -- overlay auto-emit policy (stage 2).** Which inline spans warrant a full `Equation` overlay vs none (a spoken "the value Q" may want no overlay; a displayed derivation does). This is the pedagogical/LLM judgment; designed in stage 2's own recon against the `notation:` authoring surface and the `NotationDispatcher` layout engine.

---

## 8. Coordination + names
1. **No IR-touching move, no bump** (section 6). If anything in the build forces S-FIELD against this recon, it is re-surfaced to Master before any schema change (coordinate with OV's 8 -> 9). The lean and the ruling are S-DERIVE-equivalent / no-bump.
2. **Platform cut on a SP worktree** (`feat/sp-spoken-form`, forked from the integration tip at build time), disjoint from BR/WP/HUD; does not touch their files.
3. **Heavy deps via injected ports only** -- the LLM math-narrator is reached a-la-carte through the materialize ctx / a stage port, never imported into a renderer or a pure core.
4. **Names stay split and non-prefixing:** `phase-sp-*` (yours), distinct from `phase-ms-*` / `phase-rt-*` / `phase-e*` / `fixture-*` / per-track `phase-br|wp|hud|ls-*`.

---

*End -- Phase SP Rev B (design rev). Recon corrected two doc claims against live bytes (905 exists; the spoken-vs-display divergence already exists at translate). Seam: translate-seam, no IR field, no SCHEMA_VERSION bump (synth is the sole TTS-form consumer). Engine: hybrid -- deterministic LLM-seedable append-only LA lookup + LLM fallback (no new dependency). Two stages: stage 1 voice transform (verbalize inline math to English before translate; ships the proven 924 today-bug; Thing-3 preserved by display == ASR-anchor), stage 2 generation (auto-emitted Equation overlay + anchor-bearing speech + reuse of resolveTermBindings). Hard build-failing gate: spans balanced, KaTeX byte-identical, spoken string golden-asserted. The sentinel and the translator-prompt integration are named open build questions to prove by experiment, not assert. Holds for Master's ratification before any build; the audio is the verdict.*
