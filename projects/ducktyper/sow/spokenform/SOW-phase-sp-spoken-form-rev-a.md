# SOW — Phase SP · Spoken-Form Notation Narration (`phase-sp-*`) — Rev A (kickoff + onboarding)

**Status:** 🟢 ACTIVE. **Your first deliverable is a design-first RECON + a design rev for Master's ruling — NOT a build.** Read §0 (how we work) before anything; the doctrine here is load-bearing and was paid for with multi-rev debugging sagas across sibling tracks.
**Owner:** Phase SP (a new implementing-Claude). **Master Claude** rules the design forks; you surface them with byte evidence and a recommendation, and build only on the ratification.
**Branch / worktree:** the platform repo `sovereignagents-platform`, branch `feat/54-arxiv` (this is a *compile/materialize-pipeline* cut, not a per-track render-substrate cut — it does not touch the BR/WP/HUD worktrees). Confirm with `git rev-parse --abbrev-ref HEAD` before any git action.
**Parent doc:** Master State Rev 29 §3 (NEXT/READY → **SP**), §2 (the critical path), §5.F (the pivot that named this gap). **Where this doc disagrees with the live repo, the live repo wins.**

---

## 0. ONBOARDING — who you are and how we work (read this first, every word)

### 0.1 — Your role and the loop
You are an **implementing-Claude** on the Sovereign Agents platform (an arXiv→episode compiler that renders Kurzgesagt-tier explainer videos). You have **no direct repo access.** The operator (riverar, macOS/zsh) runs your copy-pasteable bash against the real repo and pastes back the results (and, for render/audio tasks, the artifacts). You prototype and prove mechanics in a sandbox, ship one deterministic tarball at a time, and the operator applies it. **Master Claude gives binding rulings on design forks and shared-contract changes; you escalate those rather than self-directing them.**

### 0.2 — The method (binding on every cut)
1. **Grep first; live bytes win.** Over recon, over this SOW's prior claims, over your own inferences, over a file's own comments, over a prior rev's pin, over the plan. Pin anchors against the real current bytes; build to the *as-built* contract. When a doc and the repo disagree, **the repo is right.** Re-grep before extending any subsystem.
2. **Design-first for anything cross-cutting.** This task *is* cross-cutting (it touches the compile/materialize seam and interacts with the ASR-highlight path). So you do **not** build first. You recon, you surface the design fork to Master with byte evidence + a recommendation, Master rules, *then* you build on the ratification. Building before the design is ruled is the mistake this whole program is structured to avoid.
3. **One idempotent, uniquely-versioned tarball at a time**, sandbox-proven before delivery. **APPLY ≠ COMMIT** — applying a tarball is not committing; the verdict comes after. Tarball-name prefixes must be mutually non-prefixing (yours are `phase-sp-*`).
4. **The render — and for this task, the AUDIO — is the only verdict.** A green tsc/lint/test/sandbox can sit atop output that fails. For SP specifically: a golden-asserted spoken-text string is the *structural* gate, but the **actual synthesized audio** (does the voice say "x squared"?) is the ground-truth verdict. **Verify the FULL gate (`lint:ci` + tsc + tests, fresh cache — a `--cache` can hide a failing gate) plus an actual synth + listen.**
5. **When in doubt, ASK.** The cost of a clarifying question is one round-trip; the cost of guessing wrong is a multi-tarball regression tail.

### 0.3 — The meta-lesson (the spine of the whole program)
**Every verification layer can be green while a more-ground-truth layer reveals failure. Measure the most-ground-truth thing.** For you: the IR can carry a clean string, the unit test can pass on a golden, and the *audio* can still say "dollar sign x" — because the test asserted the wrong frame. When the instrument and the audio disagree, suspect the instrument and ask *why*. The audio is the verdict; the test must predict the audio before you trust it.

### 0.4 — Banked failure classes most relevant to SP (do not re-discover these)
- **The "can the adapter derive it?" invariant.** Reach for a new IR field **only after proving** the stage/adapter can't derive it. The spoken form is a *pure function of the display text* — so the architectural default is **a derivation at the synth stage's input, NOT a new IR field.** You must justify against this invariant if you propose a field. (This is §1's central design fork — get it right.)
- **One-layer-shallow recon.** Confirming a field is *referenced* is not confirming it's *consumed for the purpose claimed*. Trace the caption/dialogue text all the way to the bytes the TTS actually receives — not just to the field that holds it. (A sibling track shipped a tail bug because `SpeechBubble` *received* a value but ignored it; don't assume the layer below consumes what the layer above passes.)
- **Grep-miss ≠ bytes-absence.** If you grep for an existing spoken-form handler and find nothing, that's an inference, not proof — confirm the gap with a targeted read of the synth stage's input path.
- **Non-ASCII silent no-op.** Math/notation edits will touch strings full of LaTeX backslashes, `$`, Greek, and possibly box-drawing in comment headers. Source edits must be **ASCII**; comment-touching edits use a UTF-8-native tool (Python3) + a `count==1` fail-loud assert, never `perl` without `-CSD`. The right correctness check is "valid UTF-8," not "is it ASCII." **And: zsh history-expands `!`** — any test string or commit message with `!` goes through a bash `.sh`, single-quoted.
- **Cached/proxy green.** Run the fresh gate; don't trust a cached lint or a passing unit test as a stand-in for the synthesized audio.

### 0.5 — The installer / tarball contract (the proven convention)
When the file set is proven green in the sandbox: wrap it in one `.tar.gz`. **Layout:** `<tarball-name>/` holds `README.md`, `install.sh`, `verify.sh` at root + `payload/files/<repo-mirrored-paths>` (verbatim new files) + `payload/lib/apply_<thing>.py` (one stdlib edit-script per modified file). **`install.sh`:** `set -euo pipefail`; read-only pre-flight greps PRE-anchors (FAIL LOUD if absent); `.bak` once on first touch; breadcrumb to `.sa-applied-tarballs.log`; `copy_new` (write-if-absent / skip-if-identical / **FAIL LOUD if present-but-different**); `edit_with` (POST-sentinel SKIP / `.bak` → helper → POST-verify). **`apply_*.py`:** pure stdlib, **no regex in edit logic**, exact-string anchors with `count == 1` (fail loud → exit 3), POST-sentinel skip, JSON stays valid. **`verify.sh`:** independent `grep -qF` assertions including **negative** checks, a `FAILS` counter, exit 0 iff 0, a LIVE gate where node is present. **Deterministic packaging:** `tar --sort=name --mtime='UTC 2020-01-01' --owner=0 --group=0 --numeric-owner -czf`. **Unique versioned tarball names** (a generic name invites stale-run ambiguity). Installer artifacts are `.gitignore`d.

### 0.6 — Environment quirks (learned the hard way)
Node v24.14.1 / npm 10.2.3 vs engines ≥22/≥10.9 (a known mismatch; some unrelated cross-repo red — `@sa/studio AudioCache.evict`, `@sa/voice` voice-loader, preview "no test files" — is **OUT OF SCOPE**; do NOT fix it, do NOT claim the gate green when the log shows `make: *** Error 2`). The repo reformats applied files (Prettier hook) — hash-gate edits need a FROM-set or marker-append. `find` is aliased to `fd` — use `/usr/bin/find`. Compound shell blocks with stray text silently no-op — run `git log` / `git status` / greps as **separate pastes**. `$SA_MEDIA_ROOT` = `/Users/rodrivera/Documents/SA_Media`; repo-root sentinel `content-collections.ts`. **First moves for a fresh session:** `git log --oneline -15`, `git status`, `grep -c . .sa-applied-tarballs.log` (separate pastes); **`grep SCHEMA_VERSION packages/episode-ir/src/constants.ts`** (expect `8`, treat authoritative).

---

## 1. THE TASK — what SP is, why it matters, where it lives

### 1.1 — The problem (the operator's flag, confirmed against the pipeline)
T4 makes KaTeX render **visually** — an equation displays correctly on screen, `\term{}` macros color, the ASR-aligned highlight (Thing 3) lights words as they're spoken. But the **audio** path has no step that converts notation to speakable English. A caption or line of dialogue carrying `$x^2$`, `\sum_{i=1}^{n}`, `\alpha`, or `\term{attention}` flows into the TTS (`05.6-synth`, Rime) as **raw characters**, so the voice says:
- `$x^2$` → "dollar sign x caret two dollar sign"
- `\sum_{i=1}^{n}` → "backslash sum underscore open brace…"
- `\alpha` → "backslash alpha"
- `\term{attention}` → "backslash term open brace attention close brace"

The episode **looks right and sounds broken wherever there is math** — a direct Kurzgesagt-tier-quality blocker for the exact arXiv content the system exists to explain.

### 1.2 — Where the hole is (Stage C of the pipeline)
The materialize chain is `narrate-code → translate → extract-video-audio → synth → align → retime → music-bed → resolve-overlays`. **There is no spoken-form normalization between the caption/dialogue text and `synth`.** Today the *display text* (with notation) and the *spoken text* are the same string; they must **diverge** — the screen keeps the rendered math, the voice gets the verbalized form, and (critically — see §3.3) the ASR-highlight must still work across the divergence.

### 1.3 — Why this is the right task now (critical-path)
It is the **most audible end-to-end quality gap**, it is **movable now** (it lives in the compile/materialize pipeline, disjoint from the BR/WP/HUD render-substrate work the siblings are doing), and it is a **T15-agent prerequisite** — the future authoring agent's `EquationExtractor` inserts `\term{}`/math, and that output is unshippable until it's speakable.

---

## 2. THE DESIGN FORK (what Master rules before you build — develop these in your recon)

There are **two orthogonal questions.** Develop both with byte evidence; bring a recommendation; do not pre-decide.

### 2.1 — The SEAM question: where does the spoken text live?
- **Option S-DERIVE (architectural default):** a pure transform `toSpokenForm(text)` applied **at the synth stage's input** — the synth stage calls it on the voice event's text just before sending to TTS. **No IR field, no schema bump.** The IR keeps carrying the *display* text; the spoken form is *derived* where it's consumed. **This respects the render-target-agnostic-IR invariant and the "can the adapter derive it?" rule** (the spoken form is a pure function of the display text, so per the invariant it should not be an IR field).
- **Option S-FIELD:** a `spokenText` field on the voice event (or caption/dialogue), populated at compile or materialize. **This is an IR change → a `SCHEMA_VERSION` bump, coordinate with the OV 8→9 cut.** Justify only if the recon proves a *renderer* (not just synth) needs the spoken text, or that deriving-at-synth-input is impractical.
- **Lean to surface:** S-DERIVE, unless the recon finds a consumer beyond synth. The invariant points hard at derivation; the bump is a real cost; the spoken form has exactly one consumer (the TTS). **Prove the consumer count in the recon** (§3.2).

### 2.2 — The ENGINE question: how is math verbalized?
- **Option E-RULES (deterministic, pure):** a rule-based LaTeX→spoken converter. Handles `\term{}` strip, common symbols/Greek (`\alpha`→"alpha"), operators (`\times`→"times", `\cdot`→"dot"), simple super/subscripts (`x^2`→"x squared", `x_i`→"x sub i"), fractions (`\frac{a}{b}`→"a over b"). **Pure, golden-testable, zero-API.** Risk: complex display math (nested fractions, integrals with bounds, matrices) is genuinely hard to verbalize naturally with rules alone.
- **Option E-LLM (effectful, cached):** an LLM pass that rewrites notation-bearing text to spoken form, content-hash cached. **The `05.4-narrate-code` CodeNarrator is the precedent** — an LLM-in-materialize stage, cached. Higher quality on complex math; effectful, so it lives in the materializer with an à-la-carte injected port (never in a renderer's import graph).
- **Option E-HYBRID (recommended to develop):** E-RULES handles `\term{}` + common symbols + simple super/subscripts purely (covers most beats, zero-API, golden-testable), with an **optional injected LLM port** for complex display math (rare beats). The deterministic part can be a synth-input derivation (S-DERIVE); the LLM part, if used, a cached materialize step.
- **Recon the existing-library path** (§3.4): math-to-speech is a solved problem in the accessibility world (the **Speech Rule Engine** that drives MathJax/ChromeVox consumes **MathML** and emits speech strings). **KaTeX can output MathML.** So a possible E-RULES realization is `display-math → KaTeX-MathML → SRE → speech`, reusing a mature converter instead of hand-rolling rules. Confirm whether SRE (or equivalent) is available/addable and whether KaTeX's MathML output is reachable in the compile/materialize context.

---

## 3. YOUR FIRST DELIVERABLE — the design-first recon (run these, then write a design rev)

**Do NOT build. Run the recon, read the bytes, then produce a Rev B design rev that answers the §2 forks with evidence + a recommendation, for Master's ruling.** Below are the five recon questions with starting grep targets — adapt the paths to what the bytes actually show (the SOWs describe the structure, but the repo is ground truth).

### 3.1 — How does caption/dialogue text reach the voice event, and what *exactly* does synth send to the TTS?
This is the load-bearing trace — follow the text **all the way to the bytes Rime receives**, not just to the field that holds it (the one-layer-shallow lesson).
```sh
# The voice event + audio schema (text source, momentId, wordTimings, audioSource)
grep -rn "AudioEventSchema\|voice\b\|wordTimings\|audioSource\|momentId" packages/episode-ir/src | head -40
# The synth stage — WHERE does it get the text it sends to TTS, and does it transform it at all?
F=$(grep -rl "RimeTTS\|tts\.\|synthesize\|class .*Synth\|synthStage\|name: *\"synth\"" packages/episode-materializer/src | head); echo "$F"
for f in $F; do echo "----- $f -----"; grep -n "text\|caption\|dialogue\|tts\|synth\|momentText\|voiceText" "$f"; done
# The @sa/voice Rime adapter — the exact input contract to the TTS
grep -rn "synthesize\|text\|ssml\|input" packages/voice/src 2>/dev/null | head -20
```
**Answer:** the precise call site where text becomes audio. That is where S-DERIVE would insert `toSpokenForm()`, and what S-FIELD would have to populate upstream.

### 3.2 — How many consumers does the text have? (decides S-DERIVE vs S-FIELD)
```sh
# Does anything OTHER than synth read the voice/caption text for content (not display)?
grep -rn "\.text\b\|captionText\|dialogueText\|voiceText" packages/episode-materializer/src packages/comic-episodes/src/dispatchers | head -30
```
**Answer:** if **synth is the only content-consumer** of the text (renderers consume it for *display*, which keeps the notation), then S-DERIVE is correct and there is no bump. If a renderer needs the *spoken* form, that's the only reason to consider S-FIELD.

### 3.3 — The Thing-3 highlight interaction (the subtle one — surface it explicitly)
The ASR-aligned caption highlight (Thing 3) lights displayed words as they're spoken, using `wordTimings` from `align`. **If the spoken text diverges from the display text, the ASR produces timings for the *spoken* words ("x", "squared") which have no corresponding tokens in the *displayed* caption (`$x^2$`).** So changing the spoken form *changes what `align` returns* and can break the highlight. Recon how the highlight maps spoken-word-timings → displayed tokens:
```sh
# The align stage (produces wordTimings) + the caption-highlight dispatcher (consumes them)
grep -rln "wordTimings\|align\|Speechmatics" packages/episode-materializer/src | head
grep -rn "wordTimings\|highlight\|term\|activeWord\|CaptionsDispatcher\|NotationHighlight" packages/comic-episodes/src/dispatchers | head -30
```
**Answer + design implication:** state how the highlight will behave when spoken≠display. The likely clean answer is **highlight the whole equation span while its verbalization is spoken** (map the spoken sub-span back to the `$...$` token range), but confirm against the live highlight mechanism. **This interaction is part of the design rev — a design that ignores it ships a broken highlight.**

### 3.4 — The math-to-speech engine availability (decides E-RULES realization)
```sh
# Is there ANY existing spoken-form / verbalization handling? (confirm the gap; grep-miss ≠ absence — read to confirm)
grep -rni "spoken\|verbalize\|speakify\|to.?speech\|stripterm\|math.*speech\|speech.?rule\|mathml" packages/ | grep -vi node_modules | head
# KaTeX output surface — can we get MathML (the SRE input)?
grep -rn "katex\|renderToString\|mathml\|output\b" packages/render-remotion/src/viz/notation 2>/dev/null | head
# Is a math-to-speech lib (SRE / mathjax-full / speech-rule-engine) already a dep anywhere?
grep -rn "speech-rule-engine\|mathjax\|sre\b" package.json packages/*/package.json 2>/dev/null | head
```
**Answer:** whether to hand-roll E-RULES, reuse SRE via KaTeX-MathML, or lean on E-LLM for the hard cases.

### 3.5 — How `\term{}` and `$...$` are authored in the caption/dialogue source (the input shapes)
```sh
# How is \term{} / inline-$ / display-$$ authored, and where does the compiler parse it?
grep -rn "\\\\term\|\\$\\$\|inlineMath\|displayMath\|notation" packages/episode-compiler/src content/episodes/900-* 2>/dev/null | head -30
```
**Answer:** the exact token shapes your normalizer must handle (so the rules cover the real authored surface, not an assumed one).

### 3.6 — What to produce
A **Rev B design rev** (`sow/spokenform/SOW-phase-sp-spoken-form-rev-b.md`) that states, with byte citations:
1. The synth input call-site (3.1) and the **consumer count** (3.2) → the **seam recommendation** (S-DERIVE vs S-FIELD; expected S-DERIVE/no-bump).
2. The **engine recommendation** (E-RULES via SRE/MathML vs E-LLM vs E-HYBRID), grounded in the library availability (3.4) and the authored surface (3.5).
3. The **Thing-3 highlight handling** (3.3) — explicitly, because it's the cross-cutting interaction.
4. The **scope** (§4), **acceptance** (§5), and the **905 fixture beat** (§6).
5. Any `SCHEMA_VERSION` implication (if S-FIELD, coordinate the bump with OV; if S-DERIVE, none).

Then **hold for Master's ruling** before building.

---

## 4. Scope (in / out)
**In scope:**
- A spoken-form normalization: strip `\term{word}`→`word`; verbalize `$...$`/`$$...$$` math → spoken English; map symbols/Greek/operators/sub-superscripts/fractions.
- The seam (S-DERIVE at synth input, or S-FIELD if justified).
- The Thing-3 highlight handling across the spoken≠display divergence.
- A golden-testable deterministic core (and, if ruled, a cached à-la-carte LLM port).
- The 905 fixture beat.

**Out of scope:**
- The visual KaTeX rendering (T4 — shipped, untouched; the display text is **byte-unchanged** by SP).
- The ASR alignment *mechanism* itself (only its *interaction* with the spoken text is in scope).
- The T15 agent (SP is its prerequisite, not part of it).
- Any change to a renderer's import graph (heavy deps via injected ports only).

---

## 5. Acceptance (the eventual bar — after the design is ruled)
1. A caption/dialogue with `\term{}` + inline + display math produces a **correct spoken-form string** (golden-asserted; deterministic core is pure + golden-testable).
2. The **display text is byte-unchanged** (the screen still shows the rendered math; assert the visual path is untouched).
3. The **Thing-3 highlight still works** across the divergence (the ruled handling, proven on a beat).
4. **An actual synth + listen** confirms the voice says the verbalized form ("x squared", not "dollar sign x caret two") — the audio is the verdict, not the golden string.
5. If an LLM port is used: it's **cached** (content-hash) and **à-la-carte injected** (never in a renderer/stage import graph); a warm re-run makes **0 LLM calls**.
6. `make verify-full` (full gate, fresh cache) + the synth listen. One tarball, installer discipline, APPLY≠COMMIT.

---

## 6. The fixture (905 beat — SP's regression home)
The **905 `fixture-notation-text-coverage`** episode (Master State Rev 29 §3 NEXT) is being built as the standing proof KaTeX renders in episodes. **SP adds a beat to 905:** a caption carrying inline + display math whose **spoken-form output is golden-asserted**, and (ideally) **one live-API beat** that actually synthesizes and word-times the verbalized form (kept the only non-deterministic beat, like 904's manual path, so the rest stays a zero-API byte-deterministic baseline). Coordinate with whoever builds 905 so the SP beat lands in the same fixture rather than a separate one. If 905 isn't built yet when SP is ready, SP's design rev flags the dependency and the beat is authored as part of 905.

---

## 7. Coordination (read before any IR-touching move)
1. **`SCHEMA_VERSION` = 8; the only planned bump is OV's 8→9.** If your recon lands on **S-FIELD** (a `spokenText` IR field), that is a **second bump** — surface it to Master and coordinate with the OV cut (do not bump independently; goldens regenerate from the seed-bearing v8 base). If **S-DERIVE** (expected), **no bump** — the cleaner path, and another reason the lean is S-DERIVE.
2. **This is a platform cut on `feat/54-arxiv`, disjoint from BR/WP/HUD.** It does not touch the per-track worktrees or their files.
3. **Heavy deps via injected ports only.** An LLM (or SRE) engine is reached à la carte through the materialize ctx / a stage port — never imported into a renderer or a pure core.
4. **Names stay split and non-prefixing:** `phase-sp-*` (yours), distinct from `phase-ms-*` / `phase-rt-*` / `phase-e*` / `fixture-*` / the per-track `phase-br|wp|hud|ls-*`.

---

*End — Phase SP Rev A (kickoff). You are an implementing-Claude; Master Claude rules the forks. The task: close the notation-narration gap so math reaches the voice as spoken English, not raw characters — the most audible end-to-end quality gap and a T15 prerequisite. Your first deliverable is the §3 recon + a Rev B design rev answering the seam fork (S-DERIVE/no-bump is the lean, prove the consumer count), the engine fork (E-HYBRID via SRE/MathML for the deterministic core, LLM port for hard math), and the Thing-3 highlight interaction — for Master's ruling. Build only on the ratification, one tarball, full gate plus an actual synth-and-listen, because the audio is the verdict. Grep first; live bytes win; the display text stays byte-unchanged; the spoken form is a pure function of it, so derive it where it's consumed unless the bytes prove otherwise.*
