# SOW -- Phase SP - Spoken-Form Notation Narration (`phase-sp-*`) -- Rev C (STAGE-1 CLOSE)

**Status:** STAGE-1 CLOSE. The first rev filed AFTER the verdict, not before it (the Rev Q discipline, held the whole build: a progress rev when the verdict is owed; a close rev only once it is in hand). The verdict -- the live `make episode-materialize` listen on beat `inline-query-01` -- is in hand: the voice says **"the query matrix Q,"** not "dollar sign Q." Stage 1 is closed.
**Parents:** Rev B (`5cbe569`), Rev B-1 (`8adc270`), Rev B-2 (build-start chapter).
**Worktree:** `feat/sp-spoken-form` @ forked from `1c4c37fc`. Applied, not yet committed at filing time (APPLY != COMMIT; the diff is the operator's to commit).

---

## 1. The verdict (in hand)

`make episode-materialize episode=925-fixture-spoken-form-notation` ran the full pipeline end to end -- translate (4 voice events), Rime synth (4), Speechmatics align (4), retime -- and the operator confirmed the listen: the narration "felt so natural," and beat `inline-query-01` speaks **"the query matrix Q."** The `924` today-bug (`$Q$` -> "dollar sign Q") is dead on the voice path. This is the single line phase-sp existed to fix, on a real Rime pass.

**The persisted-IR proof (the durable backstop, on the live artifact):** every voice field of the materialized IR is fully verbalized, zero `$`:
- `inline-query-01`: text / rimeDialect / cleanDialect all = "...the query matrix Q...".
- `inline-sum-02`: all = "...the summation from n equals two to five equals two plus three plus four plus five equals fourteen...".
- `inline-power-03`: all = "...x squared, and attention is a dot product away.".
- `plain-closer-04`: unchanged (no math).
A scan of the persisted IR for `$` across `text`/`rimeDialect`/`cleanDialect` returns EMPTY. The guard's denominator-independent guarantee HELD on the live artifact, not just in the unit test.

---

## 2. What stage 1 delivered (the guarantee, complete)

- **Verbalization at the speech producer (pre-translate).** A pure deterministic linear-algebra verbalizer (`verbalize/to-spoken-form.ts`) turns inline `$...$`/`$$...$$` into spoken English before the dialect translator. `$Q$` -> "the query matrix Q", `$\sum_{n=2}^{5}=2+3+4+5=14$` -> "the summation from n equals two to five equals two plus three plus four plus five equals fourteen", `$x^2$` -> "x squared", `$\cdot$` -> "dot product". Zero-API and deterministic; the LLM fallback port ships as a THROWING default (an uncovered span hard-fails with a table-pointing message -- the third legible hard-fail path).
- **The fail-closed guard (G-stage), denominator-independent.** A named pre-synth stage (`05.55-no-raw-notation-in-rime`) scans every voice event's `rimeDialect` AND `cleanDialect` for `$` and bare `\command` (the intact-span leak AND the partially-mangled 924:112 shape), after BOTH producers (05.4 narrate-code, 05.5 translate) and before synth consumes. Throws on the first leak with a producer+moment+remediation message. It held on the live pass.
- **No IR change.** The stage's only IR mutation is `event.text`. Per Rev B-1, no IR field and no SCHEMA_VERSION bump: an early attempt to stamp `event.debug.verbalize` was rejected by the `.strict()` `VoiceEventDebugSchema` (a back-door IR field the fail-closed IR discipline correctly caught), and removed -- the verbalize stat rides the sanctioned path instead (the stage's returned `VerbalizeStats` -> the runStages report -> `statFor` -> `MaterializeResult.verbalize`). Stage order after install: narrateCode -> VERBALIZE -> translate -> extractVideo -> GUARD -> synth -> align -> retime.

---

## 3. The caption is correct by ruling (not a defect)

The stale screenshots from the PRE-FIX run (where the IR failed to persist and the bubble fell back to compiler-frozen authored text) showed raw `$Q$` in the speech bubble. The persisted IR (post-fix) has none: `BubbleDispatcher` renders `event.text`, which is now the verbalized spoken form. Per the operator's ruling, **the caption MATCHES the voice** -- the bubble shows "the query matrix Q", the same words spoken -- and the rendered FORMULA is a separate component (stage 2), not raw LaTeX in a bubble. So the caption surface is correct as of the persisted IR; the screenshots predate the debug-stamp fix.

---

## 4. The build, honestly (apply-side rounds the sandbox could not see)

The pure core was proven once in-sandbox (20/20 goldens + 7/7 splice; the run caught a real top-level-`=` split bug in the verbalizer) and never regressed. The integration skin took three apply-side rounds, each surfacing only mechanical defects a sandbox without the real toolchain could not show, the logic green throughout:
- 1b: guard stage async-throw shape; `awk -v` newline warning on BSD/macOS awk (-> awk getline-from-file); verify.sh deps precondition.
- 1c: `tsc` TS2739 (MaterializeResult gained fields the construction site did not populate -> statFor calls + empty helpers + return fields); two eslint rules; the Makefile slug mapping (no NNN- prefix strip -> SLUG is the full stem).
- 1d: the materialized IR failed `.strict()` validation on `event.debug.verbalize` -> removed the stamp (section 2).
Each round: fix against the real toolchain, re-prove, re-cut. The gate (`tsc` + 25/25 unit tests + lint:ci + zero-API compile) is green; the live listen is the verdict.

---

## 5. Stage 1 close checklist
- [x] Verbalizer at the speech producer; deterministic LA table; throwing fallback port (zero-API).
- [x] Fail-closed G-stage guard scanning both fields + both leak shapes; held on the live pass.
- [x] 925 positive fixture compiles clean (no diagnostics); guard-fires negative case in the unit test (a throw is the pass condition).
- [x] No IR field, no SCHEMA_VERSION bump; only `event.text` mutated; IR byte-compatible.
- [x] Gate green: tsc + 25/25 + lint:ci + zero-API compile.
- [x] **The live listen: "the query matrix Q," not "dollar sign Q."** Verdict in hand.

---

## 6. Deferred (named, scoped, with proven substrate)
- **Stage-1.5:** verbalize the code-narrated producer (05.4). Hard-fails the guard until then. Likely folds into stage 2 (narrate-code is already LLM-generation).
- **Stage 2 (the formula component):** auto-emit a `notationVisual` overlay from the inline `$...$` the verbalizer already detects, render the KaTeX in the dedicated `NotationDispatcher` (already shipped), and drive per-term highlight from voice word-timings by reusing `resolveTermBindings` (the explicit sibling of `resolveCodeBlockReveal`; the 905 live-binding mechanism, already built). 905 hand-authors that beat; stage 2 emits it automatically. This is wiring on a proven substrate, not new render code. The operator's direction -- caption matches voice, formula in its own component, highlight synced to what the character is saying, copying the code-highlight logic -- is exactly this.

---

*End -- Rev C, stage-1 CLOSE. The verdict is in hand: the voice says "the query matrix Q," not "dollar sign Q," and the persisted IR carries zero `$` in any voice field (the guard's guarantee held on the live artifact). Stage 1 -- verbalization at the speech producer + the fail-closed denominator-independent guard -- is closed. The caption matches the voice by ruling; the rendered formula is stage 2, whose substrate (resolveTermBindings, NotationVisualEvent, NotationDispatcher) is already shipped and proven in 905. Filed after the verdict, not before it.*
