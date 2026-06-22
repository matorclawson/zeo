# SOW -- Phase SP - Spoken-Form Notation Narration (`phase-sp-*`) -- Rev B-2 (build-start recon + sandbox-proof chapter)

**Status:** PROGRESS REV (not a close). Records the build-start chapter between Rev B-1's ratification and the stage-1 tarball: SP's worktree creation, the complete moment-markdown read, the delimiter-completeness proof, the G-stage placement ruling, and the sandbox red->green of the pure core. Filed so the research is durable and greppable; the stage-1 tarball follows. **The all-up `make episode-materialize` listen is OWED before stage-1 close** (the Rev Q discipline: a progress rev when the verdict is not yet in hand, not a close).
**Owner:** Phase SP. **Master Claude** ruled G-stage and the two scan-completeness sharpenings recorded below.
**Worktree:** `sovereignagents-platform` -> SP forked `feat/sp-spoken-form` at `../sovereignagents-sp` from the integration tip `1c4c37fc` (`git worktree add -b feat/sp-spoken-form ../sovereignagents-sp feat/54-arxiv`). All recon + build below is in SP's worktree, branch-guarded per paste.
**Parent:** Rev B (`5cbe569`) + Rev B-1 (`8adc270`).

---

## 0. The safety stop that created the worktree (recorded because it nearly bit)

A recon paste ran while the shell was in the **SOWs** worktree, not the platform repo (`cat content/episodes/924-...md` -> "No such file or directory"). The SOWs repo is a docs repo; 924 does not exist there. The lesson, banked: with seven sibling worktrees (`platform`, `br`, `dg`, `hud`, `ls`, `wp`, and now `sp`), the ambient shell directory is never assumable -- a paste can read or, worse, write in the wrong tree. **Structural fix, not vigilance:** SP took its own worktree so wrong-place is unconstructable, and every SP paste now opens with `cd ~/repos/.../sovereignagents-sp` + a branch guard (`[ "$B" = "feat/sp-spoken-form" ] || stop`). `git worktree list` confirmed no SP existed before (no double-create); the seven-worktree layout is recorded in section 6.

---

## 1. The complete moment-markdown shape (read whole, not assumed)

Most failures here come from reading the moment format partially. The whole shape, from 905 + 002 + the validators, read end to end:

- A fixture file is **frontmatter (`---`...`---`) + a markdown body + a fenced ` ```yaml moments ` block.** The moments block is a **top-level YAML sequence** -- each beat is a `- id:` list item at column 0, fields at 2 spaces, nested at 4/6. (`extractMomentsBlock` also accepts a `moments:` mapping, but the authored convention is the bare sequence.)
- **Speech beat:** `audio: { kind: speech, speaker, register, text }`. The validator (`validateSpeechOrVoiceAudio`) makes **all three of speaker/register/text mandatory non-empty** (E206); `register` is checked against `@sa/intent` `validateRegister` (E209) -- cannot be invented; `explainer` is valid (905 uses it). `speech` + `speaker: narrator` is forbidden (E210 -> must be `voiceOnly`). `text:` is a normal double-quoted scalar; 924 proves inline `$...$` lives directly inside it.
- **Hold beat:** `audio: { kind: hold, duration: "N.Ns" }` (regex `^\d+(\.\d+)?s$`, E211); no speaker/text. 905's notation-showcase beats are holds.
- **code-narrated beat:** `validateCodeNarratedAudio` requires speaker+register but **no text**; `validateCodeNarratedHasCode` makes a `codeBlock:` mandatory (E264). It collapses to a speech/voiceOnly event with `text: ""` + `audioSource: "code-narrator"` -- i.e. the **second `rimeDialect` producer (05.4)** Rev B-1 corrected for. A code-narrated beat whose codeBlock carries math is the authored shape that must trip the guard.
- **moment id** must match `^[a-z]+(-[a-z]+)*-\d{2}$` (E202): kebab words ending `-NN` (e.g. `inline-math-01`), NOT the episode id.
- **First moment must specify `visual.scene`** (E212).
- **Frontmatter:** `id`/`slug`/`format: moments`/`series`/`pillar` (closed set; `architecture` valid)/`characters` (referenced speakers must be declared, E304 family)/`cta.text` required.

**Episode-id collision check (from the bytes):** the dir holds `924`, `930`, `931`, and a **pre-existing duplicate `916`** (`916-fixture-directional-facing` AND `916-fixture-furniture-depth` -- noted, not SP's to fix). `925`-`929` free. SP's fixture takes **`925`**, slug `fixture-spoken-form-notation`, following the `fixture-` + 900-range convention.

---

## 2. The delimiter-completeness proof (the scan's denominator, proven not observed)

Master's Rev-B-tightening required the guard scan its *complete* leak surface, not its observed one (the "6 want 6" trap: a backstop scanning an incomplete set is fail-open). Proven repo-wide across all voice-reaching `text:`:

- **`$` / `$$` only.** The sole math in any voice `text:` line is `$...$` (924:94/112). No `\(`/`\[` anywhere (empty). The "bare command" grep's apparent hit was `$\text{MAS}...$` -- the `\text` is INSIDE `$...$`, not bare (the terminal also showed zsh mangling SP's own echo, a separate artifact).
- **No renderer parses an alternative delimiter.** A grep for `remark-math`/`rehype-katex`/`\(`/`\[`/`inlineMath` across compiler + episode-visuals + comic-episodes came back **empty**. So a voice line cannot meaningfully carry `\(...\)` -- `$` is closed **by construction**, not merely unobserved.
- **The caption path is pure passthrough** -- `BubbleDispatcher` returns `event.text` verbatim (`:254-255`), no KaTeX. A raw `$` in a voice line is spoken as "dollar sign" AND shown literally -- both bad, both the bug.

**Consequence for the guard regex (wider than `$`, on purpose):** two leak shapes reach the voice -- (a) an intact `$...$` the verbalizer never touched, and (b) a **partially-mangled span** where a delimiter was dropped leaving bare `\text`/`\sum` (the shape ALREADY on disk at 924:112). A `$`-only scan is fail-open for (b). So the guard scans BOTH: any `$` AND any bare LaTeX command (`\` + letter). The closed-delimiter-set assumption is named in a code comment so a future author adding `\(...\)` knows to widen the scan and the extractor together (they are a pair).

---

## 3. The G-stage ruling (structural-over-behavioral)

The fail-closed guard's placement: G-inline (edit the shipped MS-08 `synth/process-event.ts` at the chokepoint) vs **G-stage** (a separate pre-synth guard stage scanning every voice event before synth consumes it). **Ruled G-stage.** Reasons, all real: keeps the shipped synth file byte-unchanged (no churn on MS-08's characterization tests; no coupling a math-guard to synth); surfaces the hard-fail as its OWN named stage failure ("no-raw-notation-in-rime threw", not a synth exception that looks like a synth bug); matches the distinct-injected-stage pattern blessed for the verbalizer (O1). G-inline's "closer to the chokepoint" buys nothing -- both sit after both producers (05.4, 05.5) and before synth, so the guarantee is denominator-independent either way. **The deeper principle:** "no `$` reaches the voice" is a pipeline-wide invariant, not a synth concern; making it a named standalone stage makes the guarantee first-class, addressable, and independently testable rather than a side-effect buried in a consumer.

**Two scan-completeness sharpenings (Master), banked:** (1) scan BOTH `rimeDialect` (the voice -- load-bearing) and `cleanDialect` (display/ASR), and make the message distinguish which leaked, since remediation differs (rime leak -> verbalization missing; clean leak -> display/anchor problem). (2) the delimiter set must be complete (section 2), not observed.

**Fixture-home correction (Master):** the guard's *negative* case (a beat that must hard-fail) cannot live in 925 -- a fixture that must compile clean can't also contain a build-breaking beat, or "guard fired" is indistinguishable from "fixture broken". So **925 is the positive fixture** (inline `$Q$` + the sum: verbalizes, compiles clean, carries the live listen); the **guard-fires negative case lives in the stage unit test**, where a *throw* is the pass condition.

---

## 4. The sandbox red->green (the pure core, proven by RUNNING -- and the run earned its keep)

The two pure pieces were authored AND executed in a sandbox before any tarball -- the discipline that catches bugs assertion hides:

- **`verbalize/to-spoken-form.ts`** -- `extractInlineMath` (the closed `$`/`$$` extractor, byte-identical `raw` for reinsert) + `verbalizeLatex` (the append-only LA lookup: phrase table, structural patterns for powers/sums/equation-chains, token table) returning `{ ok:true, spoken }` or `{ ok:false, latex }` for the LLM fallback.
- **`guard/scan.ts`** -- `scanField` (intact-`$` AND bare-`\command`, field-distinguished) + `assertNoNotationLeak` (throws fail-closed on the first leak with the legible producer+moment+stage-1.5 message).

**The run caught a real bug in SP's own code (recorded because it is the point of running):** the first pass returned `ok:false` for `\sum_{n=2}^{5}=2+3+4+5=14`. Cause: the equation-chain splitter split on EVERY `=`, but `\sum_{n=2}` contains an `=` inside its `_{...}`, shredding the sum form. Fix: split on TOP-LEVEL `=` only (depth-0, ignoring `=` inside braces). After the fix: **20/20 green.** Proven goldens: `$Q$`->"the query matrix Q", `$x^2$`->"x squared", `$\cdot$`->"dot product", the sum chain->"the summation from n equals two to five equals two plus three plus four plus five equals fourteen", a miss->`ok:false`, and the invariant that a verbalized string NEVER itself contains `$` or a `\command` (so it cannot defeat its own guard). Guard goldens: clean->no throw; intact `$Q$`->throw "reaches the VOICE"; bare `\text` (the 924:112 shape)->throw; code-narrated leak->throw naming the stage-1.5 path.

---

## 5. What remains for the stage-1 tarball (the integration-bound pieces)
The pure core is proven in-sandbox. The remaining pieces are platform-integrated and prove red->green only in SP's worktree (tsc/vitest/lint:ci), so they ship in the tarball for apply-side verification:
- the **verbalize MaterializeStage** (translate's process-event shape; injected LLM-fallback PORT + cache; applied at the speech producer pre-translate). Stage-1 default fallback is a **throwing/null port** (an uncovered span hard-fails loud) so stage 1 stays zero-API and fully deterministic; the live Nebius wiring lands when a real miss needs it. (Open confirm with Master.)
- the **G-stage** `no-raw-notation-in-rime` registered in `materialize.ts`'s `runStages` array, before synth.
- **`925-fixture-spoken-form-notation.md`** (positive fixture: inline `$Q$` + the sum; the live-listen beat).
- **four unit tests** mirroring the sibling `deps()`/`FakeTTS`/`makeVoiceEvent` pattern (`tests/support/strict-episode.ts`), including the **guard-throws negative case** (code-narrated math).
- **`apply.sh`** (pre-flight greps + `.bak`-once + fail-loud copy/edit) and **`verify.sh`** (negative grep: no `$`/bare-`\command` in any materialized `rimeDialect`; plus tsc/vitest/lint:ci).
**OWED before stage-1 close:** `make episode-compile` (zero-API structural gate) + full fresh-cache gate + one live `make episode-materialize` listen on the 924-shaped beat -- verdict "the value Q," not "dollar sign Q." This rev is filed BEFORE that verdict (progress, not close).

---

## 6. The worktree layout (recorded; the cross-worktree hazard this chapter opened with)
`git worktree list` at this chapter:
- `sovereignagents-platform`  `feat/54-arxiv`  (integration tip `1c4c37fc`)
- `sovereignagents-br`  `feat/br-bubble-redesign`
- `sovereignagents-dg`  `feat/dg-diagrams`  (at `1c4c37fc`)
- `sovereignagents-hud`  `feat/hud-format-repatriation`
- `sovereignagents-ls`  `feat/ls-notation`
- `sovereignagents-wp`  `feat/wp-world-props`
- `sovereignagents-sp`  `feat/sp-spoken-form`  (NEW; forked from `1c4c37fc`)

---

*End -- Rev B-2 (progress, not close). Build-start chapter: SP took its own worktree (the cross-worktree safety stop), read the moment-markdown whole (frontmatter + yaml-moments sequence + the speech/hold/code-narrated validator rules), proved the delimiter set closed-by-construction (`$`/`$$` only; no renderer parses an alternative; caption path passthrough), ruled G-stage (a named pipeline-wide guard, structural-over-behavioral) scanning both fields and both leak shapes (intact `$` + the 924:112 bare-`\command` mangle), and proved the pure core 20/20 green in-sandbox -- the run catching a real top-level-`=` split bug in SP's own verbalizer. The integration-bound pieces (verbalize stage, G-stage registration, 925 positive fixture, the sibling-pattern unit tests, apply/verify) ship in the stage-1 tarball; the `make episode-materialize` listen is OWED before stage-1 close.*
