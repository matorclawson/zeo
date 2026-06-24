# SOW -- Phase SP - Spoken-Form Notation Narration (`phase-sp-*`) -- Rev F (STAGE-2 PURE CORE; progress)

**Status:** PROGRESS REV (not a close; the Rev Q discipline -- the stage-2 verdict is the 925 visual re-render, owed, not yet in hand). Records the stage-2 pure-core cut and its sandbox proof, and surfaces ONE fork Rev E's table-centric framing left open: the anchor-selection policy for the verbalizer's STRUCTURAL paths (which are not table lookups). Filed so the research is durable and greppable; Master to rule the fork in section 4 before the expensive live re-render is spent.
**Parent:** Rev E (`stage-2 build plan`, ratified). Stage 1 closed at Rev C; stage-1 code is COMMITTED in `feat/sp-spoken-form` (HEAD on top of integration tip `1c4c37fc`; working tree clean for the materializer + 925).
**Worktree:** `feat/sp-spoken-form` @ `../sovereignagents-sp`. **No code applied to the worktree yet** -- the pure core was authored and PROVEN in a sandbox (the stage-1 discipline: run the goldens before any tarball); the real `.ts` edit ships in the stage-2 tarball after the emit stage is built.

---

## 1. What the pure-core cut delivered (proven by RUNNING, 61/61)

The stage-1 verbalizer (`verbalize/to-spoken-form.ts`) is grown so **every** resolution path returns an anchor alongside the spoken form: `verbalizeLatex(latex) -> { ok:true, spoken, anchor } | { ok:false, latex }`. The spoken STRINGS are byte-identical to stage 1 (Rev E section 6: only the RETURN grows an anchor; the voice transform is untouched and closed). The anchor is, by construction, a whitespace-token of its own spoken form, enforced fail-closed at every `ok`-return by `assertAnchorInSpoken(anchor, spoken)` -- the stage-2 sibling of stage-1's no-`$` guard (a dead highlight is the visual leak: `resolveTermBindings` subsequence-matches the anchor against the voice `wordTimings`, so an anchor absent from the spoken form matches nothing).

Sandbox proof (zero-dep node, the same red->green discipline that caught stage 1's depth-0 `=` splitter bug), 61/61 green:
- **A. spoken regression** -- byte-identical to stage 1 across Q/K/V/d_k, `x^2`/`x^3`/`x^{n}`, `\cdot`, `\top`, and the full sum-chain. The voice does not change.
- **B. miss path** -- an unseen span still returns `{ ok:false }` (routed to the throwing fallback port; stage 1 stays zero-API).
- **C. anchor goldens (the 925 visual-verdict spans)** -- `Q`->`query`, `x^2`->`x`, `\cdot`->`dot`, the sum-chain->`summation`.
- **D. the invariant over EVERY table entry** -- anchor is a whitespace-token of spoken, per entry (the unit-golden form).
- **E. no self-leak** -- neither spoken nor anchor ever carries `$` or a backslash command.
- **F. fail-closed** -- a bad anchor AND a simulated mis-authored table entry both THROW.

The fallback port's contract grows the anchor too (an LLM fallback picks the anchor for a novel span; the stage-1 throwing default still hard-fails an uncovered span) -- shape only; no live LLM in stage 1 or this cut.

---

## 2. The gap Rev E's "carried in the LA table" framing left (read, not assumed)

Rev E Q4 ruled the anchor "a property of the verbalization, carried in the LA table," with the example `{ latex:"Q", spoken:"the query matrix Q", anchor:"query" }` (a PHRASE_TABLE entry) and "the positional rule is only a FALLBACK DEFAULT." But the recon of the shipped verbalizer shows it has **five** resolution paths, only **two** of which are table lookups:
1. `PHRASE_TABLE` (exact whole-span) -- a lookup; an authored anchor fits cleanly.
2. `verbalizeSumBounds` (`\sum_{a}^{b}` -> "the summation from a to b") -- STRUCTURAL (computed).
3. `verbalizePower` (`x^2` -> "x squared") -- STRUCTURAL (computed).
4. `verbalizeEquationChain` (depth-0 `=` split, recursive) -- STRUCTURAL (computed).
5. `TOKEN_TABLE` (single bare token, e.g. `\cdot` -> "dot product") -- a lookup; an authored anchor fits.

For the three STRUCTURAL paths there is no table row to carry an authored anchor; the anchor must be computed at the moment the verbalizer constructs the spoken form. That is still "a property of the verbalization" (the verbalizer chooses its own anchor at construction, NOT a downstream positional parse of the finished string -- the thing Q4 rejected), but it is a mechanism Rev E's table-centric wording did not enumerate. The 925 close-gate exercises ALL of these (`Q` phrase, the sum-chain, `x^2` power, `\cdot` token), so the structural-path policy is load-bearing, not academic.

---

## 3. The concrete anchor policy (per path) + the table (what the proof ran)

- **PHRASE_TABLE (authored): the content noun.** `Q`->`query`, `K`->`key`, `V`->`value`, `d_k`->`d`. `query` is 905-proven (905 hand-authors its binding anchor as "query", which appears verbatim in its speech text).
- **TOKEN_TABLE (authored): the content word.** `\sum`->`summation`, `\prod`->`product`, `\int`->`integral`, `\cdot`->`dot`, `\times`->`times`, `\sqrt`->`root`, `\top`->`transpose`, greek letters -> themselves, operators (`=`/`+`/`-`) -> themselves. Wrappers (`\mathrm`/`\text`) keep spoken "" and have no anchor (never a standalone result; guarded by the existing length check).
- **POWER (computed): the base symbol.** `x^2`/`x^3`/`x^{n}` -> anchor `x`. Rationale: the base is the ONLY token present across all three power spoken forms ("x squared" / "x cubed" / "x to the power of n"), so it is the only choice the invariant can guarantee uniformly.
- **SUM-BOUNDS / CHAIN (computed): the operator word / the first side's anchor.** A bare `\sum_{a}^{b}` -> `summation`. An equation chain -> the FIRST side's anchor (the thing named first; for the 925 sum-chain that is `summation`).

The invariant holds for every entry above (proof D), so any of these is correct-by-construction; the open question is purely WHICH valid token best serves the highlight (section 4).

---

## 4. THE FORK for Master (recommendation included)

The structural-path anchors are correct-by-construction (invariant green) but two choices are a real judgment call, and one is in the 925 visual verdict:

- **(a) The power / single-letter anchor.** `x^2` -> `x` (the base symbol) vs `squared` (the operation).
  - `x` is the ONLY uniform choice (present across squared/cubed/power-of); `squared` is absent from the other power forms so it cannot be a uniform rule, only a special-case for exponent 2.
  - BUT `x` is a single letter, and 905 deliberately chose `query` over `Q` for ASR robustness (a single trailing letter can be mis-transcribed). For `x^2` the base sits mid-phrase ("x squared"), where ASR of "x" is more reliable than an isolated trailing letter, but the single-letter concern is real.
  - **Recommendation:** `x` (the base symbol), uniform and invariant-guaranteed. If Master prefers ASR-robustness over uniformity, the rule becomes "the operation word when present (squared/cubed), else the base symbol" -- a two-case rule I can implement and prove just as cleanly. Either is a one-line policy change isolated to the pure core.

- **(b) Single-token anchors sufficient, or noun-phrase?** Rev D Q4 listed "the content noun / the symbol name / the full noun phrase." Rev E build-component 2 says "anchor is a whitespace-token of spoken" (singular). The proof enforces single-token. **Recommendation:** keep single-token (matches Rev E's wording and `resolveTermBindings`' leading-word match); revisit only if a multi-word anchor is ever needed.

- **(c) Ratify the structural-path policy generally** (section 3), since Rev E's table-centric wording did not enumerate it.

**Why surface this now, not at the close:** the emit stage is ANCHOR-AGNOSTIC (it passes `anchor -> termBinding` opaquely), so this fork is isolated to the pure core's table -- it will NOT churn the consumer. But the stage-2 verdict is a LIVE re-render of 925 (the highlight tracking the spoken word); a wrong anchor costs a re-render redo. Ratifying the anchor on this proven, concrete table before the verdict is spent is the cheap order. This is a progress rev precisely because that verdict is still owed.

---

## 5. What is next (the build, after the fork is ruled)

The pure core is proven; the consumer is not yet built. Next:
- **Emit recon (read-only, composed):** `stableTimeSort` body (it is NOT exported at `retime/stage.ts:232` -- export it, or replicate the comparator, so the emit stage's re-sort is byte-identical to the pipeline's); the materialize-side speaker-position source (`speakerPositionForMoment` is compiler-only at `05-emit.ts:170`, so the emit stage must copy the grid position from an existing per-moment event in `stageTimeline` -- the bubble -- not re-derive it); the `MomentNotation.equation` + `NotationEvent` `.strict()` shapes (build-to-schema, the debug-stamp lesson); `resolveTermBindings`' exact `termBindings` field names; and 925's exact spans (to confirm which anchors the verdict exercises).
- **Build:** the `ctx.notationSpans?` carrier (the same `declare module "../substrate"` idiom stage 1 used for `verbalizeFallback?`); the `05.47-emit-notation` stage (after verbalize, before guard) reading `ctx.notationSpans`, synthesizing one `MomentNotation.equation` per moment-with-spans, wrapping a `notationVisual` time-windowed to the moment + speaker grid position, pushing onto `stageTimeline`, re-sorting; the stage-1.5 fold (the code-narrated producer, separately tested -- guard hard-fail flips to handled).
- **Ship/prove:** one idempotent `phase-sp-2-*` tarball (`apply.sh`: `.sa-bak`-once, anchored uniqueness-checked edits, awk getline-from-file not `awk -v`; `verify.sh`: workspace `npm run` typecheck/lint, the dead-highlight backstop on persisted outputs). Apply -> verify -> re-render 925 for the visual verdict; 905 re-renders unchanged (no clobber). Close rev filed only after the visual is in hand.

---

*End -- Rev F (progress). Stage-2 pure core CUT and sandbox-proven 61/61: every verbalizer path returns an anchor that is a whitespace-token of its own spoken form, the spoken strings byte-identical to stage 1, the appears-in-spoken-form invariant enforced fail-closed at every ok-return (the dead-highlight is the stage-2 visual leak). The recon exposed the gap Rev E's table-centric framing left: the verbalizer has five paths, only two are table lookups, so the three structural paths (power/sum/chain) need a computed anchor policy Rev E did not enumerate. Concrete policy proposed (section 3); the one judgment fork -- the power/single-letter anchor `x` vs `squared`, in the 925 visual verdict -- surfaced for Master with a recommendation (section 4), before the expensive live re-render is spent. The emit stage is anchor-agnostic, so the fork is isolated to the pure core. Build resumes on the ruling.*
