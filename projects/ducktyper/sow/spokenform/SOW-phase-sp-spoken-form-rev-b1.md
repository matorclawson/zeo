# SOW -- Phase SP - Spoken-Form Notation Narration (`phase-sp-*`) -- Rev B-1 (amendment to Rev B; ratified)

**Status:** AMENDMENT to Rev B (`5cbe569`). Ratified by Master. Corrects one seam premise Rev B got wrong, records the build-start recon that falsified it, and pins the stage-1 shape that ships. **No code has moved.** Build of stage 1 begins now, in a `feat/sp-spoken-form` worktree forked from the integration tip, against the corrected seam below.
**Why an amendment and not a Rev C:** Rev B's design (seam = translate-seam, no IR field, no bump; engine = hybrid; two stages; the gate; Thing-3 by display == ASR-anchor) all stands. Exactly one premise -- *where* the verbalizer attaches -- was falsified by the build-start recon. Amending keeps Rev B's ratified body intact and records the single correction with its byte evidence, rather than rewriting a ratified doc.
**Recon worktree:** `sovereignagents-platform` @ `feat/54-arxiv` (read-only; HEAD `1c4c37fc`, identical to the tip stage 1 forks from).

---

## 0. The premise Rev B got wrong (the build-start recon falsified it before code moved)

Rev B section 2.1 / 2.3 placed the verbalizer as "a pre-pass that verbalizes inline `$...$` **before the dialect translator** (one stage ahead of `05.5-translate`)." The build-start recon falsified that as too narrow: **`event.debug.rimeDialect` has TWO producers, not one.**

- **`05.5-translate`** (`translate/process-event.ts`) produces `rimeDialect`/`cleanDialect` from `sourceText` for ordinary speech.
- **`05.4-narrate-code`** (`narrate-code/process-event.ts:101,106`) runs *earlier* and writes `event.text` (= clean) and stamps `event.debug.rimeDialect` **directly** -- plus a `FALLBACK_NARRATION` path (`:118,123`). A code-narrated event therefore arrives at translate already-dialected, and translate's `isAlreadyTranslated` guard skips it.

Consequence: **a pre-translate-only verbalizer is a leak by construction for the code-narrated path.** Code narration that describes a formula would emit math straight to `rimeDialect` at 05.4, and a stage inserted only ahead of 05.5 would never see it. "One stage before translate" is insufficient because two producers converge at one consumer.

**This is exactly why the Rev B leakage check was specified denominator-independent** (no `$` reaches `rimeDialect` at the synth boundary, not "the spans I extracted are balanced"). That check is now **load-bearing, not belt-and-suspenders:** the span-extractor sits at one producer, but the guarantee must hold across both, so the only trustworthy enforcement is at the single chokepoint both producers pass through -- synth (`synth/process-event.ts:85`, `const rimeDialect = event.debug?.rimeDialect`).

---

## 1. The corrected seam (ruled: A1)

Stage 1 is **two mechanisms**, distinguished along two different axes:

- **The guarantee (COMPLETE across both producers): a fail-closed guard at the synth chokepoint.** Any `$` surviving into `rimeDialect` (or `cleanDialect`) at synth **fails the build** -- regardless of which producer (05.4 or 05.5) emitted it. This is denominator-independent: it does not depend on the verbalizer having enumerated every field/producer; it checks the one place all spoken bytes converge before TTS. So "math never reaches the voice as characters" holds across both producers in stage 1.
- **The verbalization (PARTIAL in stage 1): the speech producer first.** The pure verbalizer (deterministic LA lookup core + LLM fallback, seedable/cached) is applied at the **plain-speech producer** -- pre-translate, where `m.audio.text` for `kind: speech` / `kind: voiceOnly` is the source. This ships the proven `924` today-bug fix (`924`'s inline `$Q$` / `$\text{MAS}=\text{MAS-GPT}(Q)$` are plain speech beats, not code-narrated). The **code-narrated producer is NOT yet verbalized** -- it hard-fails the guard until stage-1.5.

**The framing that makes A1 a complete cut, not a leaky partial (the load-bearing distinction):** the *guarantee* and the *verbalization coverage* are different axes. Stage 1's deliverable is **"all math is structurally barred from the voice -- verbalized on the speech path, build-failed on the code path -- nothing silently reaches TTS as characters."** That is a complete, fail-closed guarantee even though verbalization coverage is partial. The defect being closed ("math silently reaches the voice") is closed completely (no silent path remains). The feature being added (verbalization) lands on the demonstrated-bug path first; the rarer code-narrated path follows in stage-1.5. The code-narrated path is **not unhandled -- it is handled by hard-fail.**

**A1 over A2 (verbalize both producers in stage 1):** the code-narrated producer is generation-adjacent -- `narrate-code` is already an LLM stage describing code; verbalizing math *within generated narration* is closer to stage 2's generation problem than stage 1's transform. Bundling it into stage 1 mixes the transform cut with the generation cut, which is the exact thing the stage split exists to prevent. A1 keeps stage 1 a pure transform + a complete fail-closed guard.

---

## 2. The hard-fail (ruled: fail-closed, with a legible message)

When code-narrated math (or any unhandled producer) hits the synth-boundary guard in the A1 world, **the build fails loud.** Not warn-and-pass-through. Rationale: warn-and-pass-through is how the `924` bug shipped -- nothing failed, so `$Q$` -> "dollar sign Q" rendered. Fail-closed-vs-silent-default is the program's most-repeated lesson; a warn is the silent-default that ships a broken line. The guard fails the build so the broken line is impossible to ship.

**Corollary -- the message must be a worklist, not just a wall.** The hard-fail names the producer and the moment id, e.g.:
`moment <id>: code-narrated line contains $...$ not yet verbalized -- this is the stage-1.5 path`.
A guard that says only "math reached rimeDialect" is correct but frustrating; one that names what tripped it and where the fix lives turns the hard-fail into a worklist for the follow-on.

---

## 3. O1 / O2 -- resolved by the recon (read, not asserted)

- **O1 (attachment shape) -- resolved.** `MaterializeStage` is `{ name, run(episode, ctx): Promise<TStats> }`, mutate in place (`substrate/stage.ts:38-44`); `runStages` is a plain sequential loop over the stage array (`materialize.ts` stage list). Inserting a stage is trivial. The *correction* (section 0) is that one insertion point ahead of translate is insufficient -- hence the guard at the synth chokepoint as the cross-producer guarantee, with verbalization at the speech producer for stage 1.
- **O2 (translator prompt / sentinel) -- resolved, and it rules out a shortcut.** The translator prompt past R3 (R4-R9, C1-C9, 14 worked examples) plus the validators settle it: (a) **plain English in needs zero prompt change** -- verbalize before translate and the translator sees ordinary words its 1:1 rules handle; (b) **routing raw math THROUGH the translator is structurally blocked** -- the word-count expansion validator (`translator.ts:402,407`, "expanded from ~N to M words... likely hallucinated content") fires on verbalization's *intentional* expansion (`$Q$` = 1 token -> "the value Q" = 3 words), and C1/C2 strip wrappers. So the sentinel-through-Nebius path (Rev B O2's conditional) is barred by an existing validator. **Banked rule: verbalize before/at the producer, never through the translator** -- proven by reading the validator, which found the structural reason rather than an empirical one-off.

---

## 4. The complete denominator (Master's Rev-B tightening, answered)

Voice-reaching text is exactly **`m.audio.text` for `kind: speech` and `kind: voiceOnly`**, gated at `05-emit.ts:364` (the voice event is emitted only for those two kinds; `:370`/`:842` set `text: m.audio.text`). Confirmed closed by the emit gate, not the extractor's self-report:
- Captions are display-only -- the recon grep for `frameCaption`/`locationCaption`/`overlayText` in synth/translate came back **empty**.
- `hold` carries no text; video-source events bypass synth (`audioSource: "video"`).

So the field set is **two beat kinds, one field** -- a small closed keyset. The stage-1 verbalizer covers it at the speech producer; the synth-boundary guard backstops the whole keyset *and* the second producer it does not enumerate.

---

## 5. Stage-1.5 -- named, scoped, with a known destination
**Stage-1.5 = verbalize the code-narrated producer** (apply the shared pure verbalizer at `05.4-narrate-code` too, so code narration describing a formula speaks it rather than tripping the guard). Because `narrate-code` is already an LLM-generation stage, verbalizing math within generated narration is generation-adjacent -- so **stage-1.5 most likely folds into stage 2's generation work** rather than being its own cut. This keeps the stage map honest: the stage-1 hard-fail has a named destination its deferred work goes to, not a vague "later."

---

## 6. Stage map (amended)
- **Stage 1 (first `phase-sp-*` tarball):** pure verbalizer (deterministic LA lookup + LLM fallback, seedable/cached) at the speech producer (pre-translate) + the fail-closed synth-boundary guard (no `$` in `rimeDialect`/`cleanDialect`, hard-fail, legible message) across BOTH producers + the spans-balanced extractor check + golden spoken-string assertions + the 905 stage-1 inline-math beat. **Guarantee complete; verbalization partial (speech path).** No IR field, no `SCHEMA_VERSION` bump, display byte-unchanged, Thing-3 by display == ASR-anchor.
- **Stage-1.5 (likely folded into stage 2):** verbalize the code-narrated producer.
- **Stage 2 (gated follow-on):** auto-emitted `Equation` overlay + anchor-bearing speech + reuse of `resolveTermBindings` (generation) + the 905 live-highlight beat.

Everything else in Rev B (`5cbe569`) stands unchanged.

---

*End -- Rev B-1. The build-start recon falsified Rev B's "one stage before translate" premise: `rimeDialect` has two producers (05.4 narrate-code writes it directly and is skipped by translate's idempotency guard; 05.5 translate). Ruled A1: stage 1 makes the guarantee complete across both producers (fail-closed synth-boundary guard, hard-fail with a legible producer+moment message) and the verbalization partial (speech producer first, shipping the proven 924 fix; code-narrated producer hard-fails until stage-1.5, which likely folds into stage 2 since narrate-code is already LLM-generation). O2 resolved by reading -- the through-translator path is barred by the word-count expansion validator, so verbalize before/at the producer, never through the translator. The corrected seam is both shippable and complete-as-a-guarantee. Build stage 1; the verdict is the synth-and-listen on the 924 beat: "the value Q," not "dollar sign Q."*
