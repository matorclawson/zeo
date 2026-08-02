# SOW -- Phase SP - Spoken-Form Notation Narration (`phase-sp-*`) -- HANDOVER (session-boundary)

**Status:** HANDOVER to a fresh session. Stage 1 is CLOSED and shipped (the voice says "the query matrix Q"). Stage 2 is DESIGNED and the build plan is RATIFIED by Master (Rev E). **No stage-2 code has moved.** The next session's first action is a small recon, then it cuts stage 2's pure core. This doc transfers the complete state so nothing is re-derived.

**Read this whole doc before doing anything.** Then read the filed revs in `sow/spokenform/` (B, B-1, B-2, C-close, D-design, E-buildplan) for full detail. This is the index + the live state; the revs are the record.

---

## 0. Who you are and how this works

You are "SP," an implementing-Claude on the **Sovereign Agents** monorepo (TypeScript/React/Remotion; compiles `content/episodes/*.md` moment-format episodes into explainer videos via Rime TTS + Speechmatics ASR). You do NOT have direct repo access. The **operator** (riverar; macOS/zsh; home `/Users/riverar`) runs all bash and pastes output back. **Master Claude** rules design forks. You deliver artifacts as idempotent `.sh`/tarballs with sha256 verify gates; the operator downloads to `~/Downloads` and runs them.

**Hard-won workflow rules (do not relearn these the hard way):**
- **Every request to the operator is a single heredoc-style block** that opens with `cd` into the worktree, asks itself labeled questions, and answers each via `grep`/`sed`/`cat`. The operator asked for this format explicitly; they will not paste output otherwise. Example shape:
  ```
  cd /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sp
  B=$(git rev-parse --abbrev-ref HEAD); [ "$B" = "feat/sp-spoken-form" ] || { echo "WRONG BRANCH: $B - stop."; exit 1; }
  echo "=== Q1: <question> ==="
  grep -n '<pattern>' <path>
  ```
- **Never assume which worktree the shell is in.** There are 7+ sibling worktrees; a paste in the wrong one is dangerous. Every block opens with `cd` + the branch guard above. (A paste once ran in the SOWs worktree by accident -- that is why SP has its own worktree and every block self-guards.)
- **APPLY != COMMIT.** Tarball `apply.sh` stages the working tree only; the operator reviews `git diff` and commits themselves. Never auto-commit.
- **Recon before design, design before code.** Read the real bytes before authoring; most failures here come from assuming a shape instead of reading it. Read WHOLE files (the moment-markdown is a YAML-inside-markdown combination; partial reads mislead).
- **Sandbox-prove the pure pieces by RUNNING them, not asserting.** In stage 1, running the goldens caught a real bug (an equation splitter that split on every `=`, including inside `_{n=2}`). The run earns its keep.
- **Build to `.strict()`.** The IR schemas are strict; an undeclared field is REJECTED at the final `CompiledEpisodeSchema.parse`. Stage 1 lost a round to stamping `event.debug.verbalize` (not a schema key). Build to the schema, do not get rejected by it.
- **The repo is ASCII-strict** (the "0x97 lesson"). Scrub em-dashes / box-drawing / curly-quotes from comments before shipping. Filing scripts ASCII-guard the written file and fail loud on any non-ASCII byte.
- **Filing scripts use a QUOTED heredoc** (`<<'EOF'` so LaTeX/`$`/backticks stay literal), explicit-path `git add` (never `-A`), commit, and a CONFIRM-THEN-PUSH gate (the script never auto-pushes; it prints the push line for the operator to run deliberately -- push is the one irreversible step).
- **Rev Q discipline:** file a CLOSE rev only AFTER the verdict is in hand, never before. Progress revs are fine when the verdict is owed. Stage 1's close was filed only after the live listen; stage 2's close waits for the visual re-render.

---

## 1. Repos / worktrees (exact paths)

- **Platform (code):** `~/repos/profrodai/sovereignagents/sovereignagents-platform`, integration branch `feat/54-arxiv` @ tip `1c4c37fc`.
- **SP's worktree (all SP build/recon happens here):** `~/repos/profrodai/sovereignagents/sovereignagents-sp` on branch `feat/sp-spoken-form`, forked from `1c4c37fc`. Stage-1 code is APPLIED here (working tree), not yet committed by the operator. Deps ARE installed (npm install was run).
- **SOWs (docs):** `~/repos/profrodai/sovereignagents/sovereignagents-sows`, branch `main`. All revs filed to `sow/spokenform/`. Pushed through Rev C; Rev D + Rev E committed locally, may be unpushed -- check `git log origin/main..main`.

---

## 2. The problem phase-sp solves (one paragraph)

Episodes author inline math in speech lines, e.g. `text: "You hand it a question $Q$..."`. Before phase-sp, that `$Q$` reached Rime TTS as characters and the voice said "dollar sign Q." Phase-sp **stage 1** verbalizes inline `$...$` to spoken English ("the query matrix Q") before TTS, with a fail-closed guard that no `$` reaches the voice. **Stage 2** renders the actual FORMULA in a dedicated component with the highlight synced to the spoken term (the 905 pattern), auto-emitted from the same inline `$...$`.

---

## 3. STAGE 1 -- CLOSED and shipped (do not redo)

Stage 1 is done. The live `make episode-materialize episode=925-fixture-spoken-form-notation` listen passed: the voice says "the query matrix Q," not "dollar sign Q." The persisted IR has zero `$` in any voice field. Close rev filed (Rev C, sows `9b9e286`, pushed).

**What stage 1 shipped (applied in the SP worktree):**
- `packages/episode-materializer/src/verbalize/{to-spoken-form,process-event,stage,index}.ts` -- the pure deterministic LA verbalizer (inline `$...$` -> spoken English) + the verbalize MaterializeStage (`05.45-verbalize`, runs pre-translate at the speech producer) + a THROWING fallback port (uncovered span hard-fails with a table-pointing message; keeps stage 1 zero-API).
- `packages/episode-materializer/src/guard/{scan,stage,index}.ts` -- the fail-closed `05.55-no-raw-notation-in-rime` G-stage. Scans every voice event's `rimeDialect` AND `cleanDialect` for `$` and bare `\command` (intact-span leak AND the partially-mangled shape), after both producers, before synth. Throws with a producer+moment+remediation message.
- `content/episodes/925-fixture-spoken-form-notation.md` -- the positive fixture (4 speech beats with inline math the LA table covers; beat `inline-query-01` carries the live listen). The guard-fires NEGATIVE case lives in the unit test (a throw is the pass condition), NOT in 925 (which must compile clean).
- `packages/episode-materializer/tests/{verbalize-process-event,guard-no-raw-notation}.test.ts`.
- Anchored edits to `materialize.ts` (imports, `MaterializeResult` stats fields `verbalize`/`guardNotation`, skip options, the two stage rows, and the construction-site `statFor` calls + `empty*` helpers + return fields) and `index.ts` (two barrel exports).

**Stage order after stage 1:** narrateCode -> VERBALIZE -> translate -> extractVideo -> GUARD -> synth -> align -> retime.

**Key stage-1 facts the next session needs:**
- The verbalizer's only IR mutation is `event.text`. No IR field, no SCHEMA_VERSION bump (stays 8).
- The LA table (`verbalize/to-spoken-form.ts`) maps `latex -> spoken`. STAGE 2 GROWS THIS into `{ latex, spoken, anchor }` (see section 5).
- The equation splitter splits on TOP-LEVEL `=` only (depth-0; an `=` inside `_{n=2}` is not a separator). This was a bug the sandbox run caught; do not regress it.

---

## 4. STAGE 2 -- the ratified build plan (this is what you build)

Stage 2 = auto-emit the rendered formula overlay + voice-synced highlight from the inline `$...$`. **The render substrate is already shipped and proven in 905** -- `resolveTermBindings` (`episode-visuals/src/notation/resolveNotationBindings.ts:119`, the explicit sibling of `resolveCodeBlockReveal`), `NotationVisualEvent` (in the IR schema), `NotationDispatcher` (renders the same event `BubbleDispatcher` reads). **Stage 2 is wiring, not building** -- it produces automatically what 905 hand-authors.

### Master's four rulings (BANKED -- do not relitigate)

- **Q1 fork -> Option 2.** A new materialize stage AFTER verbalize synthesizes a `MomentNotation.equation` per verbalized span and emits a `notationVisual` onto `stageTimeline`, lit by the 905 render path. WHY: the highlight anchor must be a word in the VERBALIZED voice, which only exists at materialize time -- so a compile-time emit (the code-path precedent) structurally cannot work. The `stageTimeline` mutation is precedented by retime (`retime/stage.ts:257-261`: mutate in place, then `episode.stageTimeline.sort(stableTimeSort)`).
- **Q2 carrier -> `ctx`, NOT an IR field.** (Master OVERRULED SP's lean toward an IR field.) Producer (verbalize) and consumer (the new emit stage) are both materialize stages in the same run, so the span record is intra-materialize plumbing -- `ctx` is its home. An IR field would persist a transient hand-off into the durable schema. Auditability lives on the OUTPUTS that already persist (the emitted `notationVisual` + the materialized voice text `verify.sh` greps), not the intermediate span record.
- **Q3 fold stage-1.5 -> CONFIRMED, separately TESTED.** The same post-verbalize stage also verbalizes the code-narrated producer's math. But code-narrated math currently HARD-FAILS at the stage-1 guard; folding it FLIPS that to handled -- a behavior change tested with its own before/after (was: guard throws; now: verbalizes + emits), distinct from the speech-path case.
- **Q4 anchor -> the anchor is a PROPERTY OF THE VERBALIZATION, carried in the LA table.** NOT a downstream positional parse. The table entry grows an `anchor`: `{ latex: "Q", spoken: "the query matrix Q", anchor: "query" }`. The LLM fallback picks the anchor for novel spans (cached). A positional rule ("last content word at/before the symbol") is only a FALLBACK DEFAULT / sanity check. **HARD COMPANION INVARIANT (golden-assertable, fail-closed like stage-1's no-`$`): the chosen anchor MUST appear verbatim in the verbalized spoken form**, else `resolveTermBindings` matches nothing = a silently-dead highlight = the visual equivalent of a stage-1 leak.

---

## 5. The four code seams (pinned to bytes -- you read these already; here they are)

- **`ctx` carrier:** `MaterializeCtx` (`substrate/stage.ts:21`) is a flat optional-field interface. Stage 1 extended it with `verbalizeFallback?` via `declare module "../substrate"` (see `verbalize/stage.ts`). Stage 2 adds `notationSpans?` the SAME way -- verbalize writes it, the new emit stage reads it.
- **`stageTimeline` mutation:** mirror retime exactly -- push `notationVisual` events onto `episode.stageTimeline`, then `episode.stageTimeline.sort(stableTimeSort)`. (Confirm `stableTimeSort` is importable -- it was about to be checked when this session ended; see section 7.)
- **Synthesized event:** `MomentNotation.equation` = `{ kind:"equation", latex, displayMode?, fontSize?, termBindings? }` `.strict()`; `termBindings = [{ anchor, termId, state }]` (state default "highlight"). Wrap in `notationVisual = { kind:"notationVisual", notation, speakerId?, speakerPosition?, durationMs, startMs, momentId, sourceLine }`. Build to `.strict()`.
- **Binding contract:** `resolveTermBindings` consumes `{ termBindings:[{anchor,termId,state}], wordTimings, voiceStartMs }`. The emit stage's job is purely to produce `termBindings` with table-driven anchors; `wordTimings`/`voiceStartMs` come from the voice event at render.

---

## 6. Stage-2 build components + test matrix (the spec to execute)

**Build, in order:**
1. **LA table grows `{ latex, spoken, anchor }`.** The pure verbalizer returns the anchor alongside the spoken form. The fallback port contract grows the anchor too.
2. **The appears-in-spoken-form invariant (hard golden).** Every table entry: `anchor` is a whitespace-token of `spoken`, verbatim. Unit golden per entry; runtime fail-closed if a span's anchor is not in its verbalized text. This is the stage-2 sibling of stage-1's "no `$` in the output."
3. **verbalize stage records spans to `ctx.notationSpans`** -- per span `{ momentId, latex, anchor, termId }` (termId synthesized deterministically per moment, e.g. `t0`,`t1`). No IR write.
4. **The new `05.47-emit-notation` materialize stage** (after verbalize, before guard). Reads `ctx.notationSpans`, synthesizes one `MomentNotation.equation` per moment-with-spans (latex + termBindings with the table anchor), wraps in a `notationVisual` time-windowed to the moment + the speaker grid position, pushes onto `stageTimeline`, re-sorts. SKIPS moments that already authored a `notation:` field (no clobber -- 905 still hand-authors).
5. **Stage-1.5 fold (separately tested):** the same stage handles the code-narrated producer's math; the guard's hard-fail for code-narrated math flips to handled.

**Stage order after stage 2:** narrateCode -> VERBALIZE (records ctx.notationSpans) -> translate -> extractVideo -> EMIT-NOTATION (reads ctx -> stageTimeline) -> GUARD -> synth -> align -> retime.

**Test matrix:**
- Pure (zero-API golden): the anchor-in-spoken-form invariant per entry; equation synthesis produces a `.strict()`-valid `MomentNotation.equation`; emit produces one `notationVisual` per moment-with-spans with correct `termBindings`.
- Stage (unit): emit-notation pushes onto `stageTimeline` + re-sorts (mirror retime tests); skips already-authored notation; the code-narrated before/after as its own case.
- Apply-side (real toolchain): tsc + lint:ci + the materialized IR validates (`.strict()`); the durable backstop grows a check -- every emitted `notationVisual`'s `termBindings.anchor` appears in the matching voice event's materialized text (the dead-highlight backstop, on persisted outputs).
- **The visual verdict (the close gate):** re-render 925 -- the formula renders AND the highlight tracks the spoken term ("Q" lights as the voice says "query"). 905 re-renders unchanged (no clobber). The sync is the feature, so the sync is the verdict. File the stage-2 close rev ONLY after the visual is in hand (Rev Q discipline).

**What stage 2 does NOT touch:** the verbalizer's voice transform (only its RETURN grows an anchor; spoken string byte-unchanged); the guard (still asserts no `$` reaches the voice); the render path (`NotationDispatcher` + `resolveTermBindings` shipped, zero new render code).

---

## 7. EXACT NEXT ACTION (where this session ended)

The build plan is filed. The next session's immediate step is ONE recon block (it was composed but not yet run when the session ended), to pin: the `declare module` ctx-augmentation idiom stage 1 used, whether `stableTimeSort` is exported/importable, the exact `buildNotationVisualEvents` field set to replicate, and whether `speakerPositionForMoment` is reusable or must be re-derived materialize-side. Run this first (heredoc format, worktree-guarded):

```
cd /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sp
B=$(git rev-parse --abbrev-ref HEAD); [ "$B" = "feat/sp-spoken-form" ] || { echo "WRONG BRANCH: $B - stop."; exit 1; }
echo "=== Q1: the exact declare-module ctx augmentation stage 1 used (extend MaterializeCtx identically) ==="
grep -rn 'declare module\|verbalizeFallback\|MaterializeCtx' packages/episode-materializer/src/verbalize/stage.ts
echo ""
echo "=== Q2: stableTimeSort - exported/importable for the new emit stage to re-sort stageTimeline? ==="
grep -rn 'stableTimeSort\|export.*stableTimeSort\|function stableTimeSort' packages/episode-materializer/src/ | head
echo ""
echo "=== Q3: buildNotationVisualEvents - exact field set on a notationVisual (replicate it) ==="
sed -n '184,212p' packages/episode-compiler/src/stages/05-emit.ts
echo ""
echo "=== Q4: speakerPositionForMoment - reusable or compiler-only? (emit stage needs speaker position) ==="
grep -rn 'speakerPositionForMoment\|speakerPosition' packages/episode-compiler/src/stages/05-emit.ts packages/episode-materializer/src/ | head
```

After that recon: cut stage 2's PURE core first (LA table `{latex,spoken,anchor}` + the verbalizer returning the anchor + the appears-in-spoken-form invariant), SANDBOX-PROVE the invariant by running goldens (an anchor not in its spoken form must fail), then build the `ctx` carrier, the `05.47-emit-notation` stage, and the stage-1.5 fold. Deliver as one idempotent `phase-sp-2-*` tarball with `apply.sh` (`.sa-bak`-once, anchored uniqueness-checked edits, awk getline-from-file NOT `awk -v` -- BSD awk warns on newlines in `-v`) and `verify.sh` (tsc + lint:ci via workspace npm scripts + the dead-highlight backstop). Then apply -> verify -> re-render for the visual verdict.

---

## 8. Apply-side gotchas (stage 1 lost rounds to these; do not repeat)

- `apply.sh` insertion must use awk `getline`-from-file with a fixed-string `index()` anchor match, NOT `awk -v block=...` (BSD/macOS awk 20200816 warns "newline in string"; the operator is on macOS).
- `verify.sh` must invoke typecheck/lint via WORKSPACE npm scripts (`npm run -w @sa/episode-materializer typecheck` / `lint:ci`), never bare `tsc`/`npx tsc` (bare resolves a squatted `tsc@2.0.4`). It must detect un-installed deps and say "run npm install first."
- The Makefile resolves `episode=<slug>` to `content/episodes/<slug>.md` with NO prefix strip -- the slug is the FULL filename stem (`925-fixture-spoken-form-notation`, not `fixture-spoken-form-notation`).
- Every `apply.sh` anchored edit: `.sa-bak`-once, require the anchor appears EXACTLY once (fail loud otherwise), sentinel-check for idempotency (re-run skips already-applied edits), and `--uninstall` restores byte-identical pristine. Sandbox-prove pass1/pass2(idempotent)/uninstall against a mock before shipping.

---

## 9. Filed revs (the record; read for full detail)
- `sow/spokenform/SOW-phase-sp-spoken-form-rev-a.md` -- original design.
- `...-rev-b.md` (sows `5cbe569`) -- ratified design (seam, engine, two stages, gate).
- `...-rev-b1.md` (sows `8adc270`) -- the two-producer seam correction + A1 ruling.
- `...-rev-b2.md` -- build-start chapter (worktree, whole-format read, delimiter proof, G-stage, sandbox red->green).
- `...-rev-c-stage1-close.md` (sows `9b9e286`, pushed) -- STAGE-1 CLOSE; the listen verdict.
- `...-rev-d-stage2-design.md` (sows `8c4359e`) -- stage-2 design + the four-question fork.
- `...-rev-e-stage2-buildplan.md` -- the ratified stage-2 build plan (this handover's source).

---

*End -- HANDOVER. Stage 1 is closed and shipped (the voice says the words). Stage 2 is designed and the build plan is ratified: Option 2 (materialize emit after verbalize), span record via `ctx` not an IR field (Master overruled), anchor carried in the LA table with the hard appears-in-spoken-form invariant (a dead highlight is the visual leak), stage-1.5 folded in as a separately-tested sub-step. The render substrate is shipped and proven in 905; stage 2 is wiring, not building. Next action: the section-7 recon block, then cut stage 2's pure core and sandbox-prove the anchor invariant. The verdict is visual: re-render 925, the highlight tracks the spoken term -- filed only after the visual is in hand. Every operator request is a worktree-guarded heredoc block. Build to `.strict()`. Recon before code.*
