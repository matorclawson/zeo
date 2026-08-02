# SOW -- Phase SP - Spoken-Form Notation Narration (`phase-sp-*`) -- Rev D (STAGE-2 DESIGN)

**Status:** DESIGN rev for Master to rule. **No code has moved.** Stage 1 is closed (Rev C; the voice says "the query matrix Q"). Stage 2 = the rendered FORMULA in its own component, highlight synced to what the character is saying. This rev records the stage-2 recon and lays out one load-bearing architecture fork with a recommendation. Recon is read-only in `feat/sp-spoken-form` @ `1c4c37fc`.
**Operator direction (the target):** the caption MATCHES the voice (done in stage 1 -- the bubble shows "the query matrix Q"); the FORMULA renders in a dedicated component; the highlight tracks the term the character is currently speaking; copy the code-highlight logic for the notation highlight. 905 is the reference fixture.

---

## 1. The substrate is already shipped (stage 2 is wiring, not building)

The close-out recon proved every render-side piece exists and is proven in 905:
- **`resolveTermBindings`** (`episode-visuals/src/notation/resolveNotationBindings.ts:119`) -- the voice-word-timing matcher, an EXPLICIT sibling of `resolveCodeBlockReveal` (the code-highlight logic the operator named). Forward-cursor leading-word subsequence match of each binding's anchor against the voice event's `wordTimings`; emits a per-term `termTimeline` (`{ termId, state, atMs }`).
- **`NotationVisualEvent`** -- already in the IR schema (`{ kind:"notationVisual", notation: MomentNotation, speakerId?, speakerPosition?, durationMs }`). `NotationDispatcher` renders it; it is the SAME event `BubbleDispatcher` reads (the bubble treats the wide equation as an obstacle and reflows beside it).
- **`buildNotationVisualEvents`** (`05-emit.ts:184`) -- emits ONE `notationVisual` per moment that has an authored `m.notation` field, time-windowed, with the speaker's grid position.

So 905 hand-authors a `notation: { kind: equation, latex, termBindings }` beat and the pipeline renders it with live highlight. **Stage 2 = produce that same `notationVisual` AUTOMATICALLY from the inline `$...$` the verbalizer already detects**, instead of hand-authoring it.

---

## 2. The crux the recon exposed (why this is a real design question, not a copy-paste)

Stage 1 verbalizes `$Q$` -> "the query matrix Q" and CONSUMES the `$...$` (it is gone from the voice text). Stage 2 needs TWO things that now live in different places:
- **the original LaTeX** (`Q`) -- to render the formula;
- **the verbalized anchor word** (`query` or `matrix`) -- to bind the highlight, because `resolveTermBindings` subsequence-matches the anchor against the voice `wordTimings`, and those come from ASR of the VERBALIZED audio. The anchor MUST be a word that appears in the spoken (verbalized) form. 905 proves the property: its anchor "query" appears verbatim in its speech text "The query attends to every key."

**The stage-ordering constraint (load-bearing):**
- COMPILE (pre-materialize): `05-emit` -> `buildNotationVisualEvents` reads `m.notation`.
- MATERIALIZE (post-compile): `05.45-verbalize` mutates `event.text` (stage 1).
Emit runs BEFORE verbalize. A `notationVisual` auto-emitted at compile time CANNOT see the verbalized anchor. And the authored `$...$` is NOT recoverable from the materialized voice event: `debug.sourceText` holds the text translate received, which (since verbalize runs before translate) is already the VERBALIZED text -- the authored LaTeX survives only on the authored moment (`m.audio.text` at compile, or a carrier the verbalizer writes).

The CODE path (the obvious precedent) emits its overlay AND anchors at COMPILE time -- but only because the author HAND-WROTE the narration anchors. Stage 2 has no authored anchor; the anchor depends on what the verbalizer SAYS, known only at materialize. So the code-path compile-emit precedent does NOT transfer directly.

---

## 3. The architecture fork (Master to rule)

**Option 1 -- compile-time emit, heuristic anchor.** `buildNotationVisualEvents` (or a sibling) detects inline `$...$` in `m.audio.text` at compile and emits the `notationVisual` with a heuristic anchor (e.g. the LaTeX identifier). Simple, no new stage. BUT the anchor is a GUESS at the verbalizer's word choice; when the heuristic and the verbalizer disagree, the highlight fires on the wrong word or not at all. Fragile on exactly the sync the feature exists to provide.

**Option 2 -- materialize-side emit after verbalize (RECOMMENDED).** A new materialize stage (e.g. `05.47-emit-notation`), running AFTER verbalize, synthesizes a `MomentNotation.equation` per verbalized span (latex + termBindings whose anchor is drawn from the verbalized spoken words) and emits the `notationVisual` onto `stageTimeline`, time-windowed to the moment. The existing 905 render path lights it. **Precedent: a materialize stage already mutates `stageTimeline` today** -- `retime/stage.ts:257-261` patches the caption streams in place and re-sorts `episode.stageTimeline`. So this is the SAME shape of mutation retime performs, not a new architectural category. This is the only option where the anchor is derived where the verbalized text actually exists, so the highlight sync is correct by construction, not by heuristic.

**Option 3 -- verbalizer records to a sanctioned IR field, compile/other stage emits.** The verbalizer (materialize) writes its span record (latex + anchor) to a NEW sanctioned IR field, and emission reads it. Stage 1 was forbidden an IR field (Rev B-1; `.strict()` enforced it -- the rejected `event.debug.verbalize` stamp). Stage 2 is a new generation feature and MAY add an IR field, so this is now allowed. But it adds schema surface for what is essentially intra-materialize plumbing.

**Recommendation: Option 2.** It is the only option whose anchor is correct-by-construction (derived from the verbalized voice, not guessed), it reuses the entire shipped 905 render path, and its one apparent cost -- a materialize-side `stageTimeline` mutation -- is already precedented by retime. Option 1 trades the feature's core quality (sync) for simplicity; Option 3 adds schema surface for plumbing better kept in the materializer.

---

## 4. The sub-fork inside Option 2 (the carrier; Master to rule)

Option 2's new stage needs the verbalizer's span record (latex + chosen anchor per span). The verbalizer is the single place that holds span -> latex -> spoken-form -> anchor together. Two carriers:
- **(a) in-memory via `ctx`** -- the verbalize stage stashes a per-moment span record on the MaterializeCtx; the new emit stage reads it. No IR change, no persistence; the record is ephemeral (not inspectable in the IR, not in `verify.sh`'s reach).
- **(b) a sanctioned IR field** -- the verbalizer records spans on a new optional `VoiceEventDebug.verbalize` (or a moment-level field). Persisted and inspectable (a durable backstop could assert the overlay matches the spoken form), at the cost of schema surface. This is the field stage 1 could not add but stage 2 may.
**Lean: (b)** -- the persisted record makes the overlay auditable (the same durability argument that made `verify.sh` a materialized-output grep in stage 1), and stage 2 is the cut that is allowed the schema change. But (a) is defensible if Master prefers to keep the IR surface minimal and treat the span record as pure intra-materialize plumbing.

---

## 5. Stage-1.5 folds in here (as Rev B-1 predicted)

Rev B-1 named stage-1.5 (verbalize the code-narrated producer) as "likely folds into stage 2, since narrate-code is already LLM-generation." Option 2's new stage is the natural home: it already walks voice events post-verbalize; extending it to also handle the code-narrated producer's math is the same machinery. So stage 2 can close BOTH the deferred overlay generation AND the deferred code-narrated verbalization in one cut.

---

## 6. What stage 2 does NOT touch (kept honest)
- No change to the verbalizer's voice transform (stage 1, closed). The voice already says the words.
- No new render code -- `NotationDispatcher` + `resolveTermBindings` are shipped and proven in 905.
- The guard (stage 1) stays: it still asserts no `$` reaches the voice; stage 2 adds the visual, it does not relax the voice guarantee.

---

## 7. Open questions for Master
1. **The fork (section 3): Option 1 / 2 / 3?** Recommendation Option 2 (materialize-side emit after verbalize; retime-precedented `stageTimeline` mutation; anchor correct-by-construction).
2. **The carrier (section 4): ctx (a) or sanctioned IR field (b)?** Lean (b) for auditability; (a) if minimal IR surface is preferred.
3. **Fold stage-1.5 into stage 2 (section 5)?** The same post-verbalize stage can verbalize the code-narrated producer too.
4. **Anchor selection policy:** given "the query matrix Q", which word is the anchor -- the content noun ("query"), the symbol name ("Q"), or the full noun phrase? This is the one piece with no existing precedent (905 hand-picks); stage 2 needs a deterministic rule. Proposed: the LAST content word before/at the symbol (so "Q" binds on "Q" if spoken, else the nearest noun). Master to confirm or redirect.

---

*End -- Rev D, stage-2 DESIGN. The render substrate is shipped and proven in 905 (resolveTermBindings, NotationVisualEvent, NotationDispatcher). The recon exposed the crux: stage 2 needs the original LaTeX AND the verbalized anchor, which live in different places, and emit runs before verbalize -- so a compile-time auto-emit cannot see the anchor. Recommendation: Option 2, a materialize-side emit stage running after verbalize, whose `stageTimeline` mutation is already precedented by retime, with the verbalizer's span record carried (lean: a sanctioned IR field, which stage 2 is allowed and stage 1 was not). Stage-1.5 (code-narrated verbalization) folds into the same stage. No code has moved; Master rules the fork, then SP builds against the proven substrate.*
