# SOW — T10 · CodeBlock + CodeNarrator + Anchored-Element Presentation — **FINAL (as-built + forward plan)**

**Status:** Shipped. The CodeBlock pedagogical primitive, the two-pass CodeNarrator, the
presentation/pacing layer, and the supporting compiler refactor are all built and
`make verify-full`-green on the real repo. This document is the **single source of
truth** for what T10 actually is as built; the forward plan (§9) lists what remains.

**Supersedes:** every prior T10 draft and handoff — the two Rev 2 `phase-e6-code-block`
spine SOWs, all four §14 `CodeNarrator` revisions (first draft → Rev A → Rev B
two-pass), the §15 presentation handoff, and the post-E6-9 STATUS doc. Where any of
those disagree with this document, **this wins** (it reflects committed, verify-full-green
bytes, not intent).

**Governing doctrine (unchanged, binding):** Grep First · File Set First · Sandbox proves
mechanics · **live bytes win over docs** · recon-gate before cutting · When in doubt, ASK ·
never make the operator hunt for files. Every change shipped as an idempotent installer
`.tar.gz`, never loose edits (§8).

**Repo facts:** `sovereignagents-platform` monorepo, branch `feat/54-arxiv`, npm workspaces
(`apps/*`, `packages/*`), zod 4.3.6, TS 5.8.x, Node ≥22 (v24.14.1 in use), macOS,
operator = rodrivera. Two working checkouts —
`/Users/rodrivera/repos/profrodai/sovereignagents/sovereignagents-platform` and
`/Volumes/RodStorage/01_active_repos/profrodai/sovereignagents/sovereignagents-platform`;
both carry the shipped chain (`find_root` handles either). Media vault `$SA_MEDIA_ROOT` =
`/Users/rodrivera/Documents/SA_Media`. Repo-root sentinel = `content-collections.ts`.
Breadcrumb = `.sa-applied-tarballs.log` (TSV `<ISO8601-UTC>\t<name>\t<short-sha|nogit>`,
dedup by `\t<name>\t`). On-screen character = `profrod` ("Rod").

---

## 0. Executive summary

T10 set out to ship **`CodeBlock`** — the premium, didactic code-explanation primitive:
multiline source, syntax-highlighted (Shiki, in the compiler), revealed in sync with a
**generated** narration track, on a vertical mobile canvas. It grew, by operator direction,
into three layered deliverables, all now built:

1. **The CodeBlock spine (E6).** Authoring schema → validate → Shiki tokenize-only stage →
   emit a generic `codeBlockVisual` IR event → a pure renderer-agnostic layout core →
   a thin Remotion shell → a render-time dispatcher. The renderer ships **zero Shiki and
   zero grammar bundles**; the IR carries pre-tokenized colored spans.
2. **The CodeNarrator (§14, two-pass).** The author writes *code, not dialogue*. A new
   `@sa/voice` service generates the spoken script from the code in two passes —
   **EXPLAIN** (accurate didactic beats = caption + alignment text) then **DELIVER**
   (voice-optimized rewrite = what the TTS speaks) — and hands it to the existing
   translate→synth→align tail. The code panel reveals each beat's lines when that beat's
   words are spoken.
3. **The Anchored-Element Presentation layer (Wave 1 + E7).** The first real render proved
   "it technically renders" is not "watchable." The fix was a whole missing layer: a
   dynamic code-panel **grid**, **paged captions**, an **all-present reveal**, a compiler
   **pacing lint**, seeded **auto-variety**, and the **anchored-element group** — one
   element held continuously across an act while scene dressing and narration change.

Two architectural principles, established here as reference implementations, outlive T10:
**(a)** episode-grade pedagogical assets live in `@sa/episode-visuals`, built as a **pure
renderer-agnostic core + thin Remotion shell** (the seam `phase-r*` needs); **(b)** heavy
deps (Shiki, the LLM) are **compile/materialize-time only** and never reach the renderer.
The IR is kept **render-target-agnostic** so the same `moments` can later drive a
social-media carousel (images, no audio) from a separate SOW.

**North star:** ~70% of Kurzgesagt quality, generatable daily.

---

## 1. Status ledger — everything that shipped (grounded in the breadcrumb + journal)

All rows below are **shipped and `make verify-full`-green on the real repo** unless noted.

### 1.1 E6 — CodeBlock + CodeNarrator spine

| Tarball | What it shipped |
|---|---|
| `phase-e6-codeblock-ir-schema` → `…-ir-beats` (E6-1 / E6-1′) | `CodeBlockVisualEvent`, `TokenLine`, `GridMode` on `CompiledMoment`; then reframed `CodeNarrationSchema → CodeBeatSchema` (`anchor`→`text`, no stored word index), widened `AudioSource` with `code-narrator`, bumped `SCHEMA_VERSION` to **7**, resynced fixtures/goldens. |
| `phase-e6-codeblock-authoring-schema` → `…-authoring-code-narrated` (E6-2 / E6-2′, +lintfixes) | `MomentSchema.codeBlock` authoring; the `code-narrated` audio kind (authoring-only) + `focus`; `02-validate` cross-checks; `04-resolve` collapses `code-narrated` → standard `speech`/`voiceOnly` + `text:""` + `audioSource:"code-narrator"`; error codes **E260–E264**. |
| `phase-e6-codeblock-shiki-stage` (E6-3) | `resolve-code-blocks` orchestrator stage — tokenize-only (injected Shiki highlighter, no ms, no audio). |
| `phase-e6-code-narrator-service` (E6-3.5a) | `CodeNarrator` in `@sa/voice`, **pass 1 (`narrate`/EXPLAIN)** + `validateBeats`. |
| `phase-e6-code-narrator-stage` + `…-narrate-provenance` (E6-3.5b) | **pass 2 (`optimizeForVoice`/DELIVER)** + the `05.4-narrate-code` materialization stage (reconstruct source from tokens, both passes, dual-dialect writeback) + `05-materialize`/`cli/materialize` wiring + `debug.narrate` provenance. `05.5-translate` skips code-narrator events automatically (`isAlreadyTranslated`). |
| `phase-e6-codeblock-emit` (E6-4) | `buildCodeBlockVisualEvents` + per-moment `gridMode` stamp in `05-emit`. |
| `phase-e6-codeblock-core` (E6-5) | pure `codeBlockLayout` fold + `codeBlockTypes` (renderer-agnostic, zero Remotion). |
| `phase-e6-codeblock-primitive` (E6-6) | `CodeBlock.tsx` Remotion shell + harness cases + discovery + manifest registration. |
| `phase-e6-codeblock-reveal-resolver` + `…-dispatcher` (E6-7a / E6-7) | pure beats→ms `resolveCodeBlockReveal`; `CodeBlockDispatcher` resolving each beat's reveal by **subsequence-matching its leading words** against the active voice event's `wordTimings` at render time. |
| `phase-e6-codeblock-tests-relocate` | test-location hygiene. |
| `phase-e6-jetbrains-mono-font` (E6-8) | JetBrains Mono NL woff2 + `MonoFont` delay-render gate; ligatures off. |
| `phase-e6-fixture-code-narrated` (E6-9) | first authored `kind: code-narrated` showcase fixture (episode **904**); **renders end-to-end** (compile → materialize via real Nebius/Rime/Speechmatics, cached → 9×16 MP4). |

### 1.2 Render-debug fixes (latent bugs the first real render surfaced)

| Tarball | What |
|---|---|
| `phase-e6-emit-audiosource` | `05-emit` was dropping `audioSource` for non-`video` audio → code-narrator voice events emitted `audioSource:null` → `05.4` saw 0 code events → crash. Now copies any `audioSource`. |
| `phase-e6-render-bridge-assets` | `render.mjs` auto-ensures the `packages/assets/public/{compiled,music,fonts}` → `$SA_MEDIA_ROOT/*` symlink bridges before audio steps (convention over `make link-*`). |
| `phase-e6-music-loop` | `MusicDispatcher` now passes `loop` to the BGM `SafeAudio` (the bed cut to silence ~90s into a 137s episode). |

### 1.3 Wave 1 — render-completion / presentation polish

| Tarball | What |
|---|---|
| `phase-e6-codeblock-reveal-allpresent` | whole code block present from frame 1; narration drives active/dim only (not reveal-from-hidden). Sidesteps the unreliable generated beat→line numbers (§9). |
| `phase-e6-paged-caption` | windowed/paged speech bubble — one page (~N lines/~M words) on screen at a time, advancing with word-timing; pages replace, never accumulate. Killed the wall of text. |
| `phase-e6-anchor-layout` | bounded, auto-fit, vertical code-panel sizing + a deterministic panel rect fed into `placeBubble`'s obstacle list so captions dodge the code. |
| `phase-e6-grid` | the dynamic **tall 3×2 ↔ wide 2×3** code-panel grid + bubble-cell placement (convention over configuration). Iterated through 5 render eyeballs + 3 live-gate rounds to green on both checkouts. |

### 1.4 Wave 2 — **E7: Anchored-Element Pacing & Presentation**

| Tarball | What |
|---|---|
| `phase-e7-pacing-lint` | compiler `pacingReport` + `make episode-lint` (per-moment/per-act duration, word count, caption-page count). **Warn-only**, hard-fail only on extreme monologues. The authoring feedback loop. |
| `phase-e7-auto-variety` | compile-time-into-IR per-moment living-background **seed** (subtle seeded/bounded visual variety on long moments — diverse-but-consistent, never random; zero authoring). **Bumped `SCHEMA_VERSION` 7→8** (added `ResolvedBackground.seed`); regenerated `minimal-ir.json` + goldens to v8. |
| `phase-e7-bg-expression` | background expression wiring (zero IR footprint). |
| `phase-e7-bg-showcase` | showcase fixture for the variety/expression work. |
| `phase-e7-anchored-group` (→ **r3**) | the continuity primitive: **`codeBlock.span:"act"`** declares an anchored element once on an act's first moment and carries it (anchored, fully-revealed/held) across the rest of the act, while scene dressing + narration change per-moment. 8 pure-insertion edits across 4 files; no schema bump, no renderer edit (carried events omit narrations → `resolveCodeBlockReveal` returns all-at-once = held). Final artifact `phase-e7-anchored-group-r3.tar.gz`. |

### 1.5 Supporting refactor

| Tarball | What |
|---|---|
| `phase-e7-validate-split` (→ **r1**) | decomposed the 2495-line monolith `packages/episode-compiler/src/stages/02-validate.ts` into a 106-line orchestrator + **18 section modules** under `stages/validate/` (and `validate/fx/` for the retired generated-track blocks). Behavior-preserving pure code movement; public surface unchanged. Operator gate green: **typecheck + lint:ci + 92/92 tests + fixture compile + `make verify-full`**. |

---

## 2. As-built architecture — binding contracts (reuse, do not re-derive)

These are grounded in live bytes and proven by the shipped gates. Treat as authoritative.

**Two-phase compile.** `compile()` (orchestrator stages 01–05) emits the `CompiledEpisode`
IR with voice events carrying **empty `wordTimings`**. `runMaterializationStages`
(`05.4-narrate-code` → `05.5-translate` → `05.6-synth` → `05.65-extract-video-audio` →
`05.7-align` → `05.8-retime`) runs **afterward** and mutates the IR. **The compiler cannot
resolve anchors/beats → ms** (word timings don't exist yet); the dispatcher does it at
render time. This is the load-bearing reason reveal timing lives in the renderer.

**IR (`packages/episode-ir/src`).**
- `SCHEMA_VERSION = 8` (`constants.ts`). *(Was 7 through E6; auto-variety bumped 7→8 for
  `ResolvedBackground.seed`. Goldens + `minimal-ir.json` are at v8.)*
- `StageEventSchema` is a flat `z.discriminatedUnion("kind", […])`.
  `CodeBlockVisualEventSchema` (`kind:"codeBlockVisual"`) carries `lines: TokenLine[]`,
  `mode` (`annotated|diff`), `theme` (`vitesse-dark|vitesse-light`), `panel` (`left|right`),
  `dimPrevious`, `skipLines?`, `narrations?` (`{text, lines:[from,to]}` — the **clean
  pass-1 beats**, the alignment-match target), `span?` (`"act"` — anchored-group), `durationMs`,
  + base (`startMs`, `momentId`, `sourceLine?`). **No resolved `revealAtMs` in the IR** —
  each renderer resolves against its own `audioTimeline`.
- `VoiceEventSchema` carries `wordTimings: {word,startMs,endMs}[]` + `momentId` +
  `audioSource` (incl. `"code-narrator"`); `VoiceEventDebugSchema` has the optional
  `narrate` block (`provider, ms, cacheHit, explainVersion, voiceVersion, beatCount`).
- `CompiledMoment` carries `gridMode` (`default|3x2`) and the per-moment variety `seed`.
  Moments carry `act` (derived by stripping `-NN`; `MOMENT_ID_PATTERN = /^[a-z]+(-[a-z]+)*-\d{2}$/`).
- `CODE_BLOCK_LANGS`: typescript, tsx, javascript, jsx, python, rust, go, bash, json, yaml,
  sql, diff (else `E263`). `CHARACTER_IDS`: mator, profrod, quackster, rod.

**Pure layout core (`packages/episode-visuals/src/codeblocks/`).** `codeBlockLayout.ts`
(per-line reveal fold — all-present after the Wave-1 change), `codeBlockTypes.ts`,
`codeBlockReveal.ts` (`resolveCodeBlockReveal`, beats→ms). Renderer-agnostic, zero
remotion/react. `CodeBlock.tsx` is the thin Remotion shell. `index.ts` is `export {}` —
code stays behind its own import path; **not** re-exported from the package barrel
(bundle-isolation guard keeps Shiki/grammars out of the renderer).

**Dispatchers (`packages/comic-episodes/src/dispatchers/`).** `CodeBlockDispatcher.tsx`
(resolves beat→ms by forward-only subsequence match of each beat's leading 3–4 normalized
words against the moment's voice-event `wordTimings`; absolute reveal =
`voiceEvent.startMs + wordTimings[match].startMs`; degrades to all-at-once, never throws).
`BubbleDispatcher.tsx` (paged caption; feeds the code-panel rect into `placeBubble`'s
obstacle list). `MusicDispatcher.tsx` (loops the BGM). Grid placement via the dynamic
tall/wide `codePanelLayout`.

**CodeNarrator (`@sa/voice`, two-pass, one cohesive service).** Pass 1 EXPLAIN →
accurate beats (clean dialect = caption + alignment target). Pass 2 DELIVER →
voice-optimized rewrite (rime dialect = spoken), **structure-locked** (same beat count,
order, and `lines`; only `text` changes). `05.4-narrate-code` writes `text =
debug.cleanDialect`, `debug.rimeDialect`, and the clean beats onto the `codeBlockVisual`
`narrations` — so `05.5-translate` skips the event (no API call), `05.6-synth` speaks rime,
`05.7-align` aligns clean → `wordTimings` keyed to the exact text the dispatcher matches.
Determinism: temp 0.1 + two sha caches + two `promptVersion`s; CI = cache-hits.

**Render entry (`packages/comic-episodes/src/render/render.mjs`).** Auto-bridges the public
asset dirs to `$SA_MEDIA_ROOT/*` (`ensureAssetBridge`, idempotent) before audio steps.

---

## 3. Locked design decisions (do not relitigate)

1. **Reveal timing resolves in the dispatcher, at render time** — never the compiler
   (two-phase compile; the compiler can't see word timings).
2. **Beat→ms is subsequence-matching, not a stored word index** — ASR re-tokenizes
   independently of the LLM, so an index drifts and one miscount shifts every later beat.
3. **CodeNarrator is two-pass** (EXPLAIN then DELIVER) — `DialectTranslator` is a fidelity
   transform and cannot supply engagement; the two passes produce clean + rime directly,
   so translate is bypassed for code moments.
4. **One code moment = one utterance** (1 moment → 1 voice event); beats joined into it.
   The 1:N "one beat = one utterance" model is the documented escape hatch only.
5. **Code reveal = all-present + highlight/dim** (whole block on screen from frame 1;
   narration drives active vs dimmed). Sidesteps unreliable generated beat→line numbers.
6. **Captions are paged** (movie-subtitle / SNES-textbox), pages replace, consistent size.
7. **Presentation params (page size, grid fractions, font targets) are render config,
   never in the IR** — a future carousel SOW renders the *same `moments`* as images.
8. **Pacing lint is warn-only** (hard-fail reserved for extreme monologues); auto-variety
   covers the comfortable-but-longish middle.
9. **Auto-variety is seeded + bounded** — diverse-but-consistent, never random; never
   touches the anchored element or caption.
10. **The "code group" generalizes to an anchored-element group** — code, image/source-card,
    equation, text box are all anchored elements that can persist across an act. One mechanism.
11. **The anchored element is never re-mounted/re-popped/torn within a group** — the only
    sanctioned way to split a long anchored concept across scenes; everything shorter gets
    auto-variety instead.

---

## 4. The Anchored-Element model (as built, and the generalization)

An **anchored element** is a visual the viewer studies while characters talk *about* it:
a code block (built), an image/source-card (T6, built), an equation (notation/KaTeX,
exists), or a text box. Real explanations keep one element on screen across several
scenes — background changes, profrod moves/poses, narration advances — *but the element is
one continuous thing and must never be visually torn.*

**The convention (shipped for code):** ride the existing **`act`** grouping. Moments derive
an `act` by stripping the `-NN` suffix (`bigfn-01/-02/-03` → act `bigfn`). An **anchored
group** = the moments of one act sharing one anchored element. The element is declared once
(`codeBlock.span:"act"` on the act's first moment); each member carries only its own scene
dressing + narration slice; the renderer keeps **one persistent instance** across the act
(for code: the all-present panel stays mounted and the highlight continues across scene
changes). The author's rule stays dead simple: *write the moment; if the pacing lint says
it is too long, either tighten the script or promote it to an anchored group* (consecutive
moments, same act prefix, shared element). This is also the seam the future carousel SOW
reuses (one anchored element across N slides).

**Built today:** code blocks via `span:"act"`. **Forward (§9):** generalize the same
mechanism to source-card (already an anchored visual), equation, and text-box elements.

---

## 5. The CodeNarrator two-pass model (as built)

```
Beat = { text: string (one didactic sentence), lines: [from, to] (1-based, inclusive) }
```

Author writes code → **pass 1 EXPLAIN** generates ordered top-down beats (broad goal first,
then specifics; line mapping committed by the model) → **pass 2 DELIVER** rewrites each
beat's text for engaging spoken delivery (same count/order/`lines`, only `text` changes) →
clean beats = caption + alignment text, rime beats = spoken mp3 → existing synth/align
word-times it → dispatcher reveals each beat's lines when its words are spoken.

**Three tracks, one source:** spoken (rime), caption (clean), code-panel (reveal). The
clean/rime divergence is the stack's existing caption-vs-voice split, produced here by
`CodeNarrator` rather than `DialectTranslator`.

**Guardrails (first-class — generation quality *is* the product):** pass-1 `validateBeats`
(lines in range, ordered, one sentence under cap, **anti-verbatim throwing guard** —
no code read aloud); pass-2 **structure-lock** (count/order/lines match — throwing) +
inherited Rime-safety + anti-verbatim re-run + per-beat word count. Pass-2 whole-sequence
vs per-beat is a single mode flag (assumed whole-sequence; the structure-lock fire-rate is
the signal to flip).

**Fallbacks (never hard-fail):** no narration → all-at-once; pass-1 failure → all-at-once;
pass-2 failure → use clean text as rime (accurate, just less lively); unmatched beat at
render → folds into the final reveal.

---

## 6. Acceptance — met

1. Harness cases pass `make viz-discovery-audit` (annotated TS, annotated Python w/ skipped
   lines, diff, all-at-once) and the dispatcher resolution case (synthetic + ASR-retokenized
   `wordTimings`).
2. `fixture-code-narrated` (904) compiles, materializes (real providers, cached), and
   renders a 9×16 social MP4 end-to-end; reveals resolve at the dispatcher within ±1 frame
   of each beat's first spoken word.
3. `tsc -b` / per-package typecheck, `lint:ci` (`ESLINT_STRICT=1 … --max-warnings=0`),
   `make verify`, and **`make verify-full`** green across affected workspaces.
4. No Shiki / grammar bundle reaches the render bundle (negative `verify.sh` check + the
   `episode-visuals` bundle-isolation guard).
5. The validate-split refactor preserves behavior: 92/92 compiler tests, fixture compiles
   with no diagnostics, verify-full green.

---

## 7. File surface (as built — where things live)

- **IR:** `packages/episode-ir/src/{schema.ts, constants.ts}` (`CodeBlockVisualEvent`,
  `CodeBeatSchema`, `GridMode`, `seed`, `audioSource:"code-narrator"`, `SCHEMA_VERSION=8`).
- **Authoring/validate/resolve/emit:** `content-collections.ts`;
  `packages/episode-compiler/src/stages/{02-validate.ts (now orchestrator + validate/**),
  04-resolve.ts, 05-emit.ts, resolve-code-blocks.ts, 05.4-narrate-code.ts}`;
  `orchestrator.ts`; `errors.ts` (E260–E264); `05-materialize.ts`; `cli/materialize.ts`.
- **CodeNarrator:** `packages/voice/src/services/codeNarrator.ts` (two passes) + cache.
- **Primitive (pure core + shell):** `packages/episode-visuals/src/codeblocks/`.
- **Dispatchers:** `packages/comic-episodes/src/dispatchers/{CodeBlockDispatcher,
  BubbleDispatcher, MusicDispatcher}.tsx`; `EpisodeComposition.tsx`; `codePanelLayout`.
- **Placement:** `packages/core/src/bubblePlacementUtils.ts` (`placeBubble`,
  `findBestDimensions`).
- **Font/render:** JetBrains Mono NL assets + `MonoFont`; `render.mjs` (`ensureAssetBridge`).
- **Fixtures:** `content/episodes/fixture-code-narrated.md` (904),
  `content/episodes/fixture-anchor-group.md` (906), bg-showcase fixture.

---

## 8. Doctrine & installer contract (binding — reuse exactly)

Each change ships as a `.tar.gz` expanding to one top dir; `README.md` / `install.sh` /
`verify.sh` (and `revert.sh` where used) at the root; `payload/files/<repo-mirrored>` for
verbatim new/replacement files; `payload/lib/apply_*.py` for surgical edits.

- **install.sh:** `set -euo pipefail`; TTY colors; `--check` / `--repo DIR` / `--help`;
  `find_root` walks up for `content-collections.ts`; preflight `grep -qF` fail-loud;
  `.bak` on first touch (kept on real edit, restored on failure); breadcrumb appended once.
  File-swap installers (validate-split) **sha-pin** the exact source they were generated
  from and refuse on drift.
- **apply_*.py:** pure stdlib, **no regex in edit logic** — exact-string anchors,
  **`count == 1`** (fail loud otherwise — caught the `audio-generate-step` ambiguity),
  POST-sentinel idempotency, `fail()`→exit 3, POST-verify, JSON stays valid, indent-robust
  inserts. **Anchor only on provably-unique lines.**
- **verify.sh:** independent `grep -qF` assertions incl. **negative checks** (no Shiki in
  the renderer); `FAILS` counter; exit 0 iff 0; **LIVE GATE** (typecheck / lint:ci / test
  per touched workspace, guarded by `command -v npm && [ -d node_modules ]`).
- **revert.sh:** **abort-first** — never delete anything unless the backup is present and
  restoring it reproduces the pinned bytes (the r3 lesson; a drifted revert once stripped
  the safety net).
- **Unique artifact names:** every re-cut gets a `-rN` suffix **and** a unique top-level
  dir — reusing a name is how a stale artifact got served. State sha + a changelog line per cut.
- **Deterministic pack:** `tar --sort=name --mtime='UTC 2020-01-01' --owner=0 --group=0
  --numeric-owner -cf - DIR | gzip -n` (gzip `-n` is essential for a reproducible sha).
- **Substring trap:** never anchor on a bare component name (`OverlayDispatcher` ⊂
  `VideoOverlayDispatcher`); full unique line/block only.
- **Lint biters (real repo):** `sonarjs/cognitive-complexity ≤ 15`;
  `sonarjs/no-duplicate-string` fires at 3+ repeats (hoist literals);
  `unused-imports/no-unused-imports`, `@typescript-eslint/no-explicit-any`,
  `consistent-type-imports` (pure-type → `import type {}`; mixed → inline `type`),
  `eslint-comments/require-description` — all errors under `--max-warnings=0`.
- **Parallel track:** `phase-ms-*` (episode-materializer align/extract/retime) edits some
  of the same files; preflights must fail loud on drift.

---

## 9. Forward plan — what remains

### 9.1 Cross-track relay (open, action needed) — `SCHEMA_VERSION`
Live IR is at **8** (`phase-e7-auto-variety` bumped 7→8 for `ResolvedBackground.seed`;
goldens/`minimal-ir.json` regenerated to v8). The parallel **Phase-MS SOW Rev B is stale** —
it declares `SCHEMA_VERSION=7` frozen and claims MS owns the 7→8 bump. **Relay to the MS
track:** their "OV-1 bump 7→8" must instead layer `sourceCard` onto **live v8** (or go 8→9),
and any MS golden regeneration **must start from live v8** or it clobbers `seed`. The
anchored-group and bg work have zero IR footprint. *This is the one item requiring
cross-team comms before MS touches the schema or goldens.*

### 9.2 Correctness follow-ups
- **★ Beat→line accuracy in `05.4-narrate-code`** (highest value). Generated beat line
  ranges are sequential-by-index, not semantic, so with all-present reveal the *highlight*
  can land on the wrong line. Its own piece of work in the narrate stage.
- **Narrator audition** — fill real Rime voiceIds in `narrator-palette.yaml` (human task;
  do not fabricate voiceIds). Until then the narrator path (E305) is unusable and the
  "6 unfilled voiceIds" render warning is harmless. Once done, a fixture beat can flip
  `speaker: profrod → narrator` (one line).
- **Right-panel character mirror** — on `position:right` beats profrod's sprite + "Rod"
  label render mirrored even with `flip:false`. Pre-existing; fix when next touching layout.
- **`focus` / `lang` enrichment** — authored `focus` flows through authoring→validate→resolve
  but isn't carried onto `codeBlockVisual`; `05.4` passes neutral lang. Inert until wired.

### 9.3 Anchored-element generalization (next real feature wave)
- Generalize `span:"act"` beyond code: **source-card** (already an anchored visual — fold
  in first), **equation** (confirm the notation/KaTeX render path), **text-box**.
- Confirm `CodeBlockDispatcher` can span an act with a single `<Sequence>` for each new
  element type without re-mounting (the key dispatcher-windowing question).
- Camera-aware grid placement beyond fixed-fraction.

### 9.4 Separate SOWs (kept unblocked by IR-agnostic design)
- **Social-media carousel renderer** — same `moments`, image-only output. Decision 7 keeps
  the IR render-target-agnostic so this drops in.
- **`phase-r*` dual-renderer extraction** — reuses the pure `codeBlockLayout` core and the
  compile-time-only heavy-dep discipline T10 established; gated on its own R0 recon.
- **IR consolidation (T14)** — fold `codeBlockVisual` / `gridMode` / token types and the
  IR-vs-`codeBlockTypes` duplication into the unified schema (the dispatcher is the single
  bridge today).

---

## 10. Gates & risks (carry forward)

**The real bar is the workspace gate, not per-package green:** `make verify-full`
(clean + install + brand + tokens + content-gen + prisma-generate + verify[hygiene + lint:ci
+ typecheck + test + viz-discovery-audit + verify-variant-coverage] + build) **plus** an
actual `make episode-render episode=fixture-code-narrated`. Per-package green hides
cross-package breakage (the `@sa/image` exports bug in T6 is the cautionary tale).

**Standing risks:** generation quality is the product (both narrator passes — eyeball E6-9
for didactic quality *and* delivery, not just timing); a `SCHEMA_VERSION` bump invalidates
cached IR by design (coordinate with in-flight IR work — see §9.1); determinism leaks from
late-loading fonts or non-cached generation (mono font gated; narration sha+promptVersion
cached); type drift between the IR event schema and `codeBlockTypes.ts` (accepted; dispatcher
is the bridge; unify in T14).

---

*End — T10 FINAL as-built. Single source of truth; supersedes all prior T10 drafts and
handoffs. The CodeBlock spine, the two-pass CodeNarrator, the presentation/pacing layer,
and the validate-split refactor are shipped and verify-full-green. The one cross-team action
outstanding is the SCHEMA_VERSION=8 relay to the Phase-MS track (§9.1).*
