# SOW -- Phase SP - Spoken-Form Notation Narration (`phase-sp-*`) -- Rev E (STAGE-2 BUILD PLAN)

**Status:** BUILD PLAN, ratified by Master (Rev D ruled). The written spec the stage-2 build is cut against. **No code has moved.** Build begins after this rev is filed, in `feat/sp-spoken-form`.
**Parent:** Rev D (`8c4359e`, stage-2 design + the four-question fork). Stage 1 closed at Rev C.

---

## 1. Master's four rulings (banked)

- **Q1 fork -> Option 2.** A materialize stage AFTER verbalize synthesizes a `MomentNotation.equation` per verbalized span and emits the `notationVisual` onto `stageTimeline`, lit by the shipped 905 render path. The only correct-by-construction choice: the anchor is derived where the verbalized text exists (materialize), not guessed at compile. The `stageTimeline` mutation is precedented by retime (`retime/stage.ts:257-261`: mutate in place + re-sort). Zero new render code.
- **Q2 carrier -> `ctx`, NOT an IR field (Master overruled SP's lean).** Producer (verbalize) and consumer (emit) are both materialize stages in the same run, so the span record is intra-materialize plumbing -- `ctx` is its home. An IR field would persist a transient hand-off into the durable schema (schema surface for plumbing). The auditability SP wanted is on the OUTPUTS that already persist (the emitted `notationVisual` + the materialized voice `verify.sh` greps), not the intermediate span record. "May add a field" != "should".
- **Q3 fold stage-1.5 -> CONFIRMED, separately TESTED.** The same post-verbalize stage verbalizes the code-narrated producer too. But the code-narrated path currently HARD-FAILS at the stage-1 guard; folding it FLIPS that to handled -- a behavior change tested with its own before/after (was: guard throws; now: verbalizes + renders), distinct from the speech-path case, because the two producers reach the stage differently.
- **Q4 anchor -> REFRAMED: the anchor is a property of the verbalization, carried in the LA table.** Not a downstream positional parse. The table entry grows an `anchor` field: `{ latex: "Q", spoken: "the query matrix Q", anchor: "query" }`. The LLM fallback picks the anchor for novel spans (cached). SP's "last content word at/before the symbol" is a FALLBACK DEFAULT / sanity check, not primary. **Companion invariant (hard, golden-assertable, fail-closed like stage-1's no-`$`): the chosen anchor MUST appear verbatim in the verbalized spoken form**, else `resolveTermBindings` matches nothing -- a silently-dead highlight, the visual equivalent of a stage-1 leak.

---

## 2. The four code seams (pinned to bytes)

- **`ctx` carrier (Q2):** `MaterializeCtx` (`substrate/stage.ts:21`) is a flat optional-field interface; stage 1 already extended it (`verbalizeFallback?`) via `declare module`. Stage 2 adds `notationSpans?` the same way -- verbalize writes it, the emit stage reads it.
- **`stageTimeline` mutation (Q1):** mirror retime -- push `notationVisual` events onto `episode.stageTimeline`, then `episode.stageTimeline.sort(stableTimeSort)`.
- **Synthesized event (Q1/Q4):** `MomentNotation.equation` = `{ kind:"equation", latex, displayMode?, fontSize?, termBindings? }` `.strict()`; `termBindings = [{ anchor, termId, state }]`. Wrap in `notationVisual = { kind, notation, speakerId?, speakerPosition?, durationMs, startMs, momentId, sourceLine }`. Build-to-schema (the debug-stamp lesson: pass `.strict()`, do not get rejected by it).
- **Binding contract (Q4):** `resolveTermBindings` needs `{ termBindings:[{anchor,termId,state}], wordTimings, voiceStartMs }`. The emit stage's job is purely to produce `termBindings` with table-driven anchors; `wordTimings`/`voiceStartMs` come from the voice event at render.

---

## 3. Build components

1. **LA table grows an `anchor` field (stage-1 table, stage-2 owns the extension).** Each entry: `{ latex, spoken, anchor }`. The pure verbalizer returns the anchor alongside the spoken form. The throwing fallback port's contract grows the anchor too (an LLM fallback picks it; the stage-1 throwing default still hard-fails an uncovered span).
2. **The appears-in-spoken-form invariant (hard, golden-assertable).** For every table entry: `anchor` is a whitespace-token of `spoken` (verbatim). A unit golden asserts it per entry; a runtime check fails closed if a span's chosen anchor is not in its verbalized text. This is the stage-2 sibling of stage-1's "no `$`/`\command` in the output" -- a dead-highlight is the visual leak.
3. **verbalize stage records spans to `ctx.notationSpans`.** Per verbalized span: `{ momentId, latex, anchor, termId }` (termId synthesized deterministically, e.g. `t0`,`t1` per moment). No IR write.
4. **The new `05.47-emit-notation` materialize stage (after verbalize, before guard).** Reads `ctx.notationSpans`, synthesizes one `MomentNotation.equation` per moment-with-spans (latex from the span; `termBindings` with the table anchor), wraps it in a `notationVisual` time-windowed to the moment + the speaker grid position (mirroring `buildNotationVisualEvents`), pushes onto `stageTimeline`, re-sorts. Skips moments that already authored a `notation:` field (no clobber -- 905 still hand-authors).
5. **Stage-1.5 fold (separately tested):** the same stage handles the code-narrated producer's math. The stage-1 guard's hard-fail for code-narrated math flips to handled. Tested as its own before/after case.

---

## 4. Stage order after stage 2
narrateCode -> VERBALIZE (records ctx.notationSpans) -> translate -> extractVideo -> EMIT-NOTATION (reads ctx.notationSpans -> stageTimeline) -> GUARD -> synth -> align -> retime.
(emit-notation sits after verbalize so the anchor exists, before guard so the guard still backstops the voice text, before synth/align so wordTimings resolve at render against the emitted bindings.)

---

## 5. Test matrix (the sync is the feature, so the sync is the verdict)
- **Pure (zero-API, golden):** the anchor-in-spoken-form invariant per LA table entry; equation synthesis from a span produces a `.strict()`-valid `MomentNotation.equation`; the emit stage produces one `notationVisual` per moment-with-spans with the right `termBindings`.
- **Stage (unit):** emit-notation pushes onto `stageTimeline` + re-sorts (mirrors retime tests); skips already-authored notation; the code-narrated case (was guard-throw, now verbalizes + emits) as its OWN before/after.
- **Apply-side (the real toolchain):** tsc + lint:ci + the materialized-IR validates (the emitted notationVisual passes `.strict()`); the durable backstop grows a check: every emitted `notationVisual`'s `termBindings.anchor` appears in the matching voice event's materialized text (the dead-highlight backstop, on persisted outputs per Q2).
- **The visual verdict (re-render):** re-render 925 -- the formula renders in the notation component AND the highlight tracks the spoken term ("Q" lights as the voice says "query"/"the query matrix Q"). 905 (hand-authored) re-renders unchanged (no clobber). The sync is the feature; a re-render that shows the highlight firing on the spoken word is the close gate -- filed only after the visual is in hand (the Rev Q discipline, as stage 1's listen was).

---

## 6. What stage 2 does NOT touch
- The verbalizer's voice transform (stage 1, closed) -- only its RETURN grows an anchor; the spoken string is byte-unchanged.
- The guard (stage 1) -- still asserts no `$` reaches the voice. Stage 2 adds the visual; it does not relax the voice guarantee. (The code-narrated guard hard-fail flips to handled, tested explicitly.)
- The render path -- `NotationDispatcher` + `resolveTermBindings` are shipped and proven in 905. Zero new render code.

---

*End -- Rev E, stage-2 BUILD PLAN (ratified). Option 2 (materialize emit after verbalize); span record via `ctx.notationSpans` not an IR field (Master overruled); anchor carried in the LA table with the hard appears-in-spoken-form invariant (the dead-highlight is the visual leak); stage-1.5 folded in as a separately-tested sub-step. Four seams pinned to bytes (ctx interface, retime mutation, MomentNotation.equation `.strict()` shape, resolveTermBindings contract). Build-to-schema (the debug-stamp lesson). The verdict is visual: re-render 925, the highlight tracks the spoken term -- filed only after the visual is in hand. Build begins now against this spec.*
