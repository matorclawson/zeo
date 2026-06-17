# SOW Revision 22 — Master State & Implementation Guide

**Status:** 🟢 ACTIVE & AUTHORITATIVE
**Supersedes:** Revisions 1–21, **all** intermediate T6 and T10 SOWs, every STATUS/HANDOFF brief, and all historical context documents. Where this doc disagrees with any prior doc, **this wins.** Where this doc disagrees with the live repo, **the live repo wins** (see §I).
**Repo:** `sovereignagents-platform`, branch `feat/54-arxiv`. npm workspaces (`apps/*`, `packages/*`), zod 4.x (`4.3.6`), Node ≥22, macOS. Operator = riverar.
**Goal:** Convert dense technical source material (arXiv, docs, code) into ~70%-of-Kurzgesagt-quality explainer episodes, **generatable daily.** "Daily and watchable" beats "occasionally perfect."

> **Read this before touching the repo.** It tells you (1) how we work now, (2) the installer contract, (3) what is built and the binding as-built facts, (4) what's left and where to pick up. The two live workstreams are **T6 source-card** (SC-1…SC-5) and **T10 presentation** (Wave 1 + the new Phase E7). Everything else (T9/T11/T12/T13 diagram primitives, T14 compile-integration, T15 Phase-F agent, T16 lint hygiene) is queued behind them.

---

## I. Operating Doctrine (how to act in this repo)

These rules were paid for with weeks of regression cleanup. They are binding on every session.

1. **Grep first; live bytes win over docs.** Before authoring an edit that renames a symbol, extends a dispatcher, or touches a cross-file convention, request the *real current bytes* of every file you will edit and pin your anchors against them. This doc names files, not their exact present contents — files move, identifiers drift. When a doc and the repo disagree, the repo is right; correct the doc afterward. **Never guess an unknowable anchor — ask the operator for the source file.**

2. **Everything ships as a `.tar.gz` patch tarball — never loose edits.** *(This replaces Rev 21's "File Set First, Tarball Last." We no longer hand the operator raw files to test.)* The flow is: build the file set + edit scripts → **prove mechanics in the sandbox against faithful fixtures built from real bytes** → package one idempotent tarball → `present_files` → the operator applies it on the live machine and runs the gates. The proof-in-sandbox is what replaces the old "operator tests the raw files" step.

3. **The sandbox proves mechanics; the live repo proves reality.** The AI environment cannot run Remotion studio, cannot evaluate `exports`-map resolution under a real `tsx` runtime, cannot parse MP4s, and cannot hit Nebius/Rime/Speechmatics. Never assume a render/resolve/audio feature works until the operator visually confirms it. **Per-package green hides cross-package breakage** — the bar is the workspace gate `make verify-full` *plus an actual render*, not per-package tsc.

4. **One tarball at a time.** Each tarball is independently green (typecheck + typed-lint + test + the relevant `make` gate) before the next is cut. Ship `.tar.gz` → await the operator's `verify-full` confirmation → proceed.

5. **When in doubt, ASK.** The cost of a clarifying question or a recon request is one round-trip. The cost of guessing wrong is a multi-tarball regression tail. Carry open decisions (§VII) to the operator *before* you build the thing they gate.

---

## II. Installer / Tarball Contract (the proven convention)

This contract is verified against real reference tarballs (`phase-e1-*`, `phase-e2-*`, `phase-e6-*`). Mirror it byte-for-byte. **Two corrections vs the old Rev 21 §V text:** the scripts live at the tarball **root** (not inside `payload/`), and **there is no `.tar.gz` self-delete** — the breadcrumb log is the idempotency record.

**Layout** (`.tar.gz` expands to one top dir named after the tarball):
```
<tarball-name>/
  README.md  install.sh  verify.sh          # at ROOT
  payload/
    files/<repo-mirrored-paths>             # verbatim NEW files (mirror the repo tree)
    lib/apply_<thing>.py                     # one stdlib edit-script per MODIFIED file
```

**`install.sh`** — `set -euo pipefail`; TTY colours; printers `ok/info/phase_skip/phase_pre/phase_apply/fail` (`fail` → exit 3); flags `--check` (dry run) / `--repo DIR` / `--help`. **Repo-root detection walks up for `content-collections.ts`** (the canonical sentinel). `preflight()` asserts payload presence, `python3` on PATH, and that every target file is present and *in expected shape* via `grep -qF` PRE-anchors (else FAIL LOUD). Two operations: `copy_new <rel>` (identical→SKIP; differs→`.bak` once + `cp`; absent→`mkdir -p` + `cp`) and `edit_with <helper> <sub> <rel> <sentinel>` (two-strategy idempotency: POST-`<sentinel>` present→SKIP; else `--check`→"would edit"; else `.bak` once → run the Python helper → POST-verify the sentinel present, else FAIL and preserve `.bak`). `write_breadcrumb()` appends one tab-separated line to `.sa-applied-tarballs.log` (`<ISO8601-UTC>\t<name>\t<git-short-sha|nogit>`), deduped by `\t<name>\t`.

**`apply_*.py`** — pure stdlib, **NO regex in edit logic**. Exact-string or exact-line anchors, each matched with **`count == 1`** (fail loud otherwise — this caught the `audio-generate-step` double-match this session). POST-sentinel skip (idempotent); `fail()` → exit 3; POST-verify the change took. JSON edits stay valid JSON; for JSON / whitespace-fragile targets (`discovery.manifest.json`, `package.json` `exports`, `HARNESS_CASES`) use an **indentation-robust insert** (read the anchor line's leading whitespace and replicate it — JSON arrives mangled in chat). **Anchor only on provably-unique full lines.**

**`verify.sh`** — `set -uo pipefail`; `--repo` flag; independent `grep -qF` assertions on applied sentinels **including negative checks** (e.g. `grep -c shiki <render-src>` must be **0**); `FAILS` counter; exit 0 iff 0. Where node is present, a LIVE GATE (typecheck / lint:ci / test per touched workspace, guarded by `command -v npm && [ -d node_modules ]`).

**`README.md`** — canonical Apply block (`tar xzf … && cd … && ./install.sh --check && ./install.sh && ./verify.sh` then `npm run typecheck` / `make <target>`) + a one-line idempotency note ("Idempotent, `.bak` on first touch").

**Hard-won gotchas (all have bitten us):**
- **Substring trap.** `OverlayDispatcher` ⊂ `VideoOverlayDispatcher`; `CodeBlockDispatcher` must not be a substring of a future `VideoCodeBlockDispatcher`. Never anchor on a bare component name — full unique line/block only.
- **Deterministic packaging:** `tar --sort=name --mtime='UTC 2020-01-01' --owner=0 --group=0 --numeric-owner -czf`.
- **Lint biters** (`lint:ci = ESLINT_STRICT=1 eslint . --max-warnings=0`, type-aware): `sonarjs/cognitive-complexity` budget **15** (split per-mode / per-state helpers), `sonarjs/no-duplicate-string` threshold **3** (hoist any literal appearing ≥3×), `@typescript-eslint/no-unnecessary-type-assertion` (needs a typed eslint project; lint the pristine file too to separate real findings from stub artifacts). Never use `git stash` to swap pristine/edited — use `git show HEAD:path > tmp` + `cp`.
- **Sandbox proof obligation, per tarball:** faithful fixtures from real bytes → `tsc --noEmit --strict` → typed eslint (the 3 biters) → runtime proof (`react-dom/server` for dispatchers/primitives; a node test for pure cores; **render the card/panel to PNG and eyeball it** for visual primitives) → clean-room `install --check`/`install`/`verify`/idempotent re-run/`.bak == pristine` → `present_files`.

---

## III. Current Monorepo State

The foundation is rock-solid and **two major spines are now shipped end-to-end** — the overlay/anchor spine (T6) and the code-block + code-narration spine (T10/E6). Both *render*. What remains across these two is **presentation polish and a content-authenticity pivot**, plus the still-untouched diagram primitives, the compile-integration, the agent, and lint hygiene.

### ✅ Shipped & working

* **Foundation:** `@sa/motion`, `@sa/render-cli`, `@sa/render-remotion/tokens`.
* **T1–T5, T7, T8** as in Rev 21: chassis + `viz-discovery --audit`, 10 text-overlay primitives, furniture, KaTeX notation + term-binding (Things 1 & 3), the typed-diagram framework, and the first matrix diagram (`attention-pattern`). **T5 video-human overlays** ship (Rod's footage composites, ASR-aligned, `videoShape` clip).
* **T6 / Phase E.2 — overlay/anchor spine (phase-e2-*, T6-1…T6-9 + harness + image-pkg-exports):** SHIPPED, committed, `verify-full`-green. An episode declares `moment.overlays[]`; `02-validate` enforces policy; `04-resolve` computes `cacheKey`+`resolvedPath` (pure); `runResolveOverlaysStage` (orchestrator, between stage 4 and 5) materializes the PNG with a dependency-injected capturer; `05-emit` pushes a generic `overlayVisual` StageEvent; `OverlayDispatcher` (stable layer) routes by `overlayKind` to `PaperAnchor` / `StickerImage`, each sticker-wrapped. **`make link-media` symlinks `public/anchors → $SA_MEDIA_ROOT/anchors`.** Episode 903 renders ProfRod + an arXiv sticker correctly.
* **T10 / Phase E.6 — code-block + CodeNarrator spine (phase-e6-*, E6-1…E6-9 + CodeNarrator service/stage + this-session fixes):** SHIPPED, `verify-full`-green, **renders end-to-end** (`fixture-code-narrated`, id 904 — a 137s 9×16 MP4). The pipeline tokenizes code with Shiki **in the compiler** (renderer paints pre-tokenized spans only), generates a didactic narration *from the code* via the two-pass `CodeNarrator` (`05.4-narrate-code`), word-times it through the existing Rime→Speechmatics tail, and reveals lines at the dispatcher against render-time word timings. JetBrains Mono NL font shipped (E6-8). Latent-bug fixes shipped this session: `phase-e6-emit-audiosource`, `phase-e6-render-bridge-assets` (auto-symlinks the public asset bridges), `phase-e6-music-loop`.
* **Maintenance:** `convention-variant-coverage-invariant` is shipped — `make verify-variant-coverage` is wired into `make verify-full`.

### 🟡 In flight (the two live workstreams)

* **T6 → Source-Card Pivot.** The screenshot mechanism renders a *dud*: a shrunk arXiv abstract page is an unreadable prop. **Decision (operator):** stop screenshotting; **render our own legible source cards from authored YAML.** A new general `source-card` primitive draws an authentic recreation of a medium (arXiv looks like arXiv, X looks like a tweet) to a deterministic PNG via the `@sa/image` SSR→PNG path, no network/keys. `paper-anchor` becomes a thin `arxiv` preset; `sticker-image` stays for real images. **The spine (IR event, dispatcher, sticker treatment, symlink) is unchanged — only the PNG's *content* changes (capture → render), plus an authoring surface.** Remaining: **SC-1…SC-5** (recon-gated, §V.1). **PDF-raster / Decision A / E251 / T6-10 are CANCELLED.**
* **T10 → Presentation.** The first real render exposed four issues that are really *one missing layer* — the pipeline can place and narrate an anchored visual but has no **presentation discipline** (pacing budget, caption windowing, cross-scene continuity). Remaining: **Wave 1** (closes the E6-9 acceptance: all-present reveal, paged captions, vertical anchor layout) and **Wave 2 = the new Phase E7** (Anchored-Element Pacing & Presentation), which generalizes the "code group" to an **anchored-element group** spanning code / source-card / equation / text-box. See §V.2–§V.3.

### 🛑 Locked terminology & binding as-built facts (do not re-derive)

* **`SCHEMA_VERSION = 7`** (`packages/episode-ir/src/constants.ts`). It moved 5→6 (E6-1 codeblock schema) →7 (`audioSource` incl. `"code-narrator"`). Any bump invalidates cached/serialized IR by design (strict schemas → hard load crash); coordinate with in-flight IR work.
* **`StageEventSchema`** is a flat `z.discriminatedUnion("kind", […])`. Adding a member is a one-line array insert. Members now include `overlayVisual` and `codeBlockVisual` alongside the original set (`environment, camera, state, characterEntrance/Exit/Variant/Action/Position, frameCaption, locationCaption, overlayText, sfxTextVisual, splitScreen, bubble`).
* **`CodeBlockVisualEventSchema`** carries `lines: TokenLine[]`, `mode` (`annotated|diff`), `theme` (`vitesse-dark|vitesse-light`), `panel` (`left|right`), `dimPrevious`, `skipLines?`, `narrations?` (`{text|anchor, lines:[from,to]}` — RAW, no ms), `durationMs`, + base (`startMs, momentId, sourceLine?`). **No resolved ms in the IR** — timing is a render-time concern.
* **`OverlayVisualEventSchema`** carries `overlayKind` (enum) + `resolvedPath` + `position` (14-value POSITIONS) + `size` (`sm|md|lg`) + `durationMs` + base. **No `source`/`mode`/content on the IR** — the event points at a finished PNG.
* **`overlayCacheKey(kind, source, mode) = sha256("${kind}|${source}|${mode ?? ""}")`**; placement (`position`/`size`) deliberately excluded so one PNG is shared across placements. `resolvedPath = "anchors/<cacheKey>.png"`, **`$SA_MEDIA_ROOT`-relative**, computed pure/sync in `04-resolve.ts`. **Any tool that needs this key must import and call the real `overlayCacheKey` — never reimplement it** (a drifted key = silent cache miss on every overlay). Source-cards extend it to hash *authored content* + a `CARD_STYLE_VERSION` constant (§V.1).
* **`CompiledMoment`** carries `gridMode` (`default|3x2`). Moments carry **`act`**, derived by stripping the `-NN` suffix from the moment id (`MOMENT_ID_PATTERN = /^[a-z]+(-[a-z]+)*-\d{2}$/`); `bigfn-01/-02/-03` share act `bigfn`. The `act` grouping is the seam Phase E7's anchored-groups ride (§V.3).
* **Two-phase compile (load-bearing).** `compile()` (orchestrator, stages 01–05) emits the `CompiledEpisode` with **empty** `wordTimings`. `runMaterializationStages` (`05.4-narrate-code → 05.5-translate → 05.6-synth → 05.65-extract-video-audio → 05.7-align → 05.8-retime`) runs *afterward* and **mutates** the emitted IR (`05.7-align` writes `wordTimings`). **The compiler cannot resolve anchors→ms; dispatchers do it at render time** against the now-populated `audioTimeline[].wordTimings`. `wordTimings` ms are **utterance-local** → absolute reveal = `voiceEvent.startMs + wordTimings[i].startMs`.
* **CodeNarrator is two-pass** (one cohesive `@sa/voice` service): **pass 1 EXPLAIN** (code → accurate clean beats = caption + alignment target) and **pass 2 DELIVER** (beats → voice-optimized rime text, structure-locked: same count/order/`lines`). `05.4-narrate-code` writes `debug.cleanDialect`/`debug.rimeDialect` so `05.5-translate` **skips** code-narrator events (`isAlreadyTranslated` already satisfied — no edit to translate). Reveal timing is **subsequence-matching of each beat's leading words** at the dispatcher (NOT a stored word index — ASR re-tokenizes independently of the LLM). Fallbacks degrade to `all-at-once`; never throws.
* **Render-time facts.** Dispatchers live in `packages/comic-episodes/src/dispatchers/`. `OverlayDispatcher` and `CodeBlockDispatcher` mount in the **stable overlay layer** (NOT camera-transformed) inside `SplitScreenDispatcher`, peers of `CaptionsDispatcher` (overlay `zIndex 70`, code `zIndex 72`, captions `80`). `BubbleDispatcher.bubbleDisplayText` falls back to the voice event's transcript when bubble text is empty (the wall-of-text cause Wave 1.ii fixes). `placeBubble` (`packages/core/src/bubblePlacementUtils.ts`) scores candidate (fontSize, maxW) against speaker/char/other-bubble overlap; its `otherBubbleRects` obstacle list is where the anchor-panel rect feeds in (Wave 1.iii). `MusicDispatcher` now loops the BGM.
* **`SplitScreenDispatcher` is a week-3 STUB** — `panelSlot` is folded into `ResolvedCharacterState` but nothing consumes it for layout. So a real grid/auto-flow substrate **does not exist yet**; the code panel is currently fixed-placed. Do not gate presentation work on finishing the stubbed layout engine.
* **Voice/registers.** `profrod` registers (`content/definitions/characters/profrod/voice.yaml`): `default, explainer, reveal, warm-cta, challenge` — `register` is a *declared key*, not free text (E209/E305 enforce it). `voiceId` `walnut` (Rime). `narrator-palette.yaml` registers are all `TODO-fill-after-audition` → the `narrator` path (E305) is **unusable** until a human records an audition; the "6 unfilled voiceIds" render warning is harmless noise.
* **Episode-visuals isolation guard.** `packages/episode-visuals/src/index.ts` is `export {};` — heavy-dep categories (`diagrams/`, `code/`/`codeblocks/`) stay behind their own import subpaths and are NOT re-exported from the root barrel. `code/`-style categories get their **own** `discovery.manifest.json` (the `diagrams/` precedent), not a root-manifest edit.
* **Error codes are numeric.** E250–E254 used (overlay + source-card), E255–E259 reserved, E260–E263 = code-block validations, E3xx begins at E301. New source-card codes: **E253** missing-field, **E254** unknown-outlet. E250 (paper-not-arxiv) / E251 (first-page gate) lose meaning under the source-card pivot; **E251 is removed**, E252 (sticker-image-is-arxiv) stays.

---

## IV. The Tarball Roadmap

Two T-numbers (T6, T10) are mid-flight; the rest are queued. Note the **tarball-prefix overlap**: the new presentation phase uses `phase-e7-*` and so do the old diagram primitives (T12 was "Phase E.7 graph-diagram"). Breadcrumbs disambiguate by full name; keep names distinct.

| # | Phase / topic | Tarball prefix | Prereqs | Status |
|---|---|---|---|---|
| **T6** | Paper-anchor → **Source-Card** | `phase-e2-*` (SC-1…SC-5) | T1 | 🟡 **LIVE** — spine shipped; SC chain remaining (recon-gated) |
| **T10** | Code-block + CodeNarrator | `phase-e6-*` | T1 | ✅ spine shipped & renders |
| **T10·W1** | Render completion (closes E6-9) | `phase-e6-*` (i–iii) | T10 spine | 🟡 **LIVE / NEXT** |
| **E7** | **Anchored-Element Pacing & Presentation** | `phase-e7-*` (iv–vi) | T10·W1 | 🟡 **LIVE** (after W1) |
| **T9** | `point-cloud-diagram` | `phase-e5-*` | T7 | ⬜ Pending |
| **T11** | `sequence-diagram` | `phase-e6/7-*` | T7 | ⬜ Pending |
| **T12** | `graph-diagram` (concept map) | `phase-e7-*` | T7 | ⬜ Pending |
| **T13** | `probability-distribution` | `phase-e*` | T7 | ⬜ Pending |
| **T14** | `compile-integration` | — | T6, T9–T13, E7 | ⬜ Pending |
| **T15** | Phase F — `paper-to-episode` agent | — | T14 | ⬜ Pending |
| **T16** | `lint-modernize` (projectService) | — | — | ⬜ Pending (own branch) |

**Scheduled maintenance:** `convention-variant-coverage-invariant` ✅ done. `convention-scaffolding-generator` (`make new-video-variant`) — status unconfirmed; verify against the live Makefile before assuming it exists. `normalize-stickers` — **deferred, needs a decision not a build** (no sticker-source convention exists; must import the real `overlayCacheKey`).

---

## V. Detailed specs for the live workstreams

### V.1 — T6 Source-Card (SC-1 … SC-5)

**Recon gate (run before cutting SC-1):** two unknowns must be pinned against current bytes — **(a)** the `@sa/image` SSR→PNG contract (how a React component becomes a PNG buffer: `ssr/renderBrandPrimitive` signature, the `playwrightRenderer`/resvg path, whether covers render through Playwright or resvg) and **(b)** the exact present-day `overlayCacheKey(...)` signature + where `resolvedPath` is computed in `04-resolve.ts`. Build nothing before these return.

**Locked design decisions:** content fully authored in YAML (no fetch/keys, deterministic); **authenticity over branding** — `@sa/brand` contributes only the outer sticker treatment, never the card interior (arXiv's serif+red, X's light sans are foreign-brand literals); first presets `arxiv` + `x`; X is light-mode, no avatars; arXiv is a stylized PDF title block (centered serif title, black rules, author grid, `#b31b1b` id badge). **Critical:** SSR cards must use **literal colour strings** (hex/`hsl()`/named), never `var(--x)` — CSS vars don't resolve in the Playwright cover path.

| # | Tarball | Contents |
|---|---|---|
| SC-1 | `phase-e2-source-card-schema` | `source-card` authoring member (sub-shaped by `outlet`) + `paper-anchor`→`arxiv` normalization; IR `overlayKind += "source-card"` + `SCHEMA_VERSION` bump; `02-validate` per-outlet checks (`E253`/`E254`); retire the `E251` gate. |
| SC-2 | `phase-e2-source-card-arxiv` | `SourceCard` SSR component + **arxiv** sub-renderer in `@sa/image`; the SSR→PNG render helper resolve will call; harness case. Sandbox proof MUST render the card to PNG and eyeball it. |
| SC-3 | `phase-e2-source-card-x` | **x** (tweet) sub-renderer + harness case. |
| SC-4 | `phase-e2-source-card-resolve` | Rewire `resolve-overlays` to render-from-authored (cacheKey hashes content + `CARD_STYLE_VERSION`) instead of capture; drop the capture dep from the card path; dispatcher-leaf decision (reuse `PaperAnchor` leaf vs a `SourceCardSticker`). |
| SC-5 | `phase-e2-source-card-fixture` | Migrate Episode 903 to `source-card / arxiv`; add an `x` beat; operator re-captures the baseline. |

The **card design is NOT a Remotion primitive** — it's a React component rendered to PNG at compile time in `@sa/image`; the Remotion side only ever paints the finished PNG. Standing risk noted (operator-accepted): authored cards in a real outlet's format are by construction a convincing-fake-quote generator — fine for first-party episodes; revisit if cards ever leave them.

### V.2 — T10 Wave 1 (closes the E6-9 acceptance)

The first render was a dud in four ways; one is already fixed (music loop). The other three:

| # | Tarball | Contents |
|---|---|---|
| i | `phase-e6-codeblock-reveal-allpresent` | **DECIDED.** Change the pure core `codeBlockLayout.ts` `buildLineReveals` so every line is present from `tMs ≥ 0`; narration cues drive `active`/`dimmed` only (not reveal-from-hidden). Sidesteps the unreliable generated beat→line numbers (§VII). Pure, golden-testable, no IR change. Ready now. |
| ii | `phase-e6-paged-caption` | Windowed/paged speech bubble — one page (~2 lines / ~12 words, configurable) on screen at a time, advancing with word-timing, pages **replace** not accumulate. Kills the wall-of-text. Recon `BubbleRenderer` first (does it accept maxWidth/page?). |
| iii | `phase-e6-anchor-layout` | Bound the `CodeBlock` panel to a frame fraction (narrow + tall, auto-fit font, ≈58% width / 80% height to start); a single `anchorPanelRect(panel, canvasW, canvasH, fractions)` helper used by **both** `CodeBlockDispatcher` (size/place) and `BubbleDispatcher` (push the rect into `placeBubble`'s `otherBubbleRects` so captions dodge the code). |

Ship i → ii → iii; ii and iii are coupled (caption must know the panel rect). Operator renders `fixture-code-narrated` once after iii and eyeballs: complete code, vertical panel, paged caption clear of the code, unbroken music.

### V.3 — Phase E7: Anchored-Element Pacing & Presentation (Wave 2)

The load-bearing generalization. An **anchored element** is a visual the viewer studies while characters talk about it — a code block, an image/source-card (T6), an equation (KaTeX notation), or a text box. Real explanations keep one element on screen across several scenes while the background, pose, and narration change — *but the element itself is one continuous thing and must never be visually torn.*

**The model (one way):** ride the existing `act` grouping. An **anchored group** = the moments of one act that share one anchored element. The element is declared once (on the first member or promoted to an act-level field — decide in recon); each member carries only its own scene dressing + narration slice; the renderer keeps **one persistent element instance** across the whole act. **Invariant:** the anchored element is never re-mounted, re-popped, or torn within a group — the only sanctioned way to split a long anchored concept across scenes. Author's rule: write the moment; if pacing lint says it's too long, tighten the script or promote it to an anchored group (consecutive moments, same act prefix, shared element). Never hand-juggle scenes for pacing. This is also the seam the future carousel SOW reuses (one element across N slides).

| # | Tarball | Contents |
|---|---|---|
| iv | `phase-e7-pacing-lint` | Compiler `pacingReport` (per-moment/per-act: duration, word count, caption-page count, anchored-element line/step count) + `make episode-lint`. **Warn-only** past a comfort budget (~10–12s/dressing); **hard-fail only on extreme monologues** (~45s). Coarse at compile, precise post-materialize. Lets an authoring Claude iterate a `.md` before spending ~9.5 min on a render. |
| v | `phase-e7-auto-variety` | A deterministic compiler stage adds subtle, **seeded + bounded** visual variety to long moments (slow camera drift, bg palette breathing, occasional pose shift) — diverse-but-consistent, never random, never touching the anchored element or caption. Zero authoring. |
| vi | `phase-e7-anchored-group` | The continuity primitive above — shared element across an act, persistent instance, continuity invariant, generalized across element types. Biggest unit; last; recon-gated on `act` derivation + whether `CodeBlockDispatcher`'s per-event `<Sequence>` can span an act without re-mounting. |

**Decision 3 is binding on every E7 (and W1) design:** presentation parameters (page size, line count, panel fractions, font targets) stay **render-config, never in the IR**. A future, separate SOW will render the *same `moments` structure* as social-media **carousels** (image-only, no audio), so the IR must stay render-target-agnostic — one episode source → video *or* carousel.

### V.4 — Diagram primitives T9 / T11 / T12 / T13 (untouched)

All follow the T8 `primitive + helper` pattern: a generic primitive (`MatrixDiagram`) + a helper (`attention()`) mapping domain vocab to props, living in `@sa/episode-visuals/src/diagrams/`. Build the **pure-core / Remotion-shell split** (see §VI). Scopes unchanged from Rev 21: **T9** point-cloud (2D/3D dots, clusters, cosine overlay — RAG/embeddings), **T11** sequence (step-through with state highlighting — inference walkthroughs, agent loops), **T12** graph/concept-map (boxes-and-arrows — architectures, RAG pipelines), **T13** probability-distribution (animated bar chart — logits/sampling/temperature, companion to T11).

### V.5 — T14 / T15 / T16

* **T14 `compile-integration`:** consolidate the IR schema additions stubbed across T5–T13 *and now T6 source-card + T10 codeBlock/gridMode/narrate-debug + E7 surfaces* into the unified strict schema; formalize the furniture dispatcher schema; expand the fixture corpus (one per major primitive); establish `@sa/render-diagnostics` capture/diff baselines. Acceptance: `make verify` green across all workspaces; every fixture renders byte-deterministically.
* **T15 Phase F `paper-to-episode` agent:** the manager agent with CLI-driven limbs (`QuackPaperFetch`, `LatexParser`, `PaperStructurizer`, `NarrativeMapper`, `DialogueGenerator`, `EquationExtractor`, `FigureTranslator`, `MomentComposer`, `EpisodeValidator`) + the Term-Binding limb (Thing 2). It must now also author `code-narrated` moments, `source-card`s, and anchored groups. Acceptance: Rod feeds an arXiv ID + Commander's Intent, makes ~30 min of dialogue edits, ships a 5-minute episode.
* **T16 `lint-modernize`:** migrate `eslint.config` from the hand-maintained `parserOptions.project: [array]` to `projectService: true` + `tsconfigRootDir: import.meta.dirname`, revert the 6 GB heap bump, add a CI guard against reintroducing `--max-old-space-size`. typescript-eslint is now **8.59.3** (supports `projectService`) — this also kills the cross-package `no-unsafe-assignment` false-positive class repo-wide. **Its own branch + verify-full; explicitly NOT bundled into feature work.**

---

## VI. Cross-cutting architecture principles (binding on all new work)

1. **`@sa/render-remotion` is the rendering substrate; `@sa/episode-visuals` is where our unique pedagogical assets live.** New episode-grade primitives go in `@sa/episode-visuals` (peer to `diagrams/`, `anchors/`, `codeblocks/`, `furniture/`), never in `render-remotion/viz`. We do not migrate existing primitives (it churns `hud-sm-shorts`'s byte-identical re-exports — out of scope).
2. **Pure-core / Remotion-shell split.** Every new primitive splits into a **pure core** (`<name>Layout.ts` / `<name>Types.ts` — zero `remotion` imports, takes `(content, tMs, fps)` and returns a plain description of what's on screen now; golden-testable; the surface a future Pixi/export renderer reuses) and a **thin Remotion shell** (`<Name>.tsx` — reads `useCurrentFrame`/`useVideoConfig`, calls the core, maps to JSX). `staticHold` is an explicit prop branch, never negative-`startFrame` math.
3. **Heavy deps stay out of the renderer.** Shiki (tokenize), Playwright/`@sa/image` (capture/SSR), Nebius/Rime/Speechmatics (audio) are **compile-time only**, reached via **dependency-injected ports** in orchestrator/materialize stages — never imported into a Remotion composition or a stage's import graph. `verify.sh` carries the negative grep (`grep -c shiki <render-src>` must be 0).
4. **The IR is render-target-agnostic.** No resolved ms, no video-specific presentation, no panel fractions in the IR (§V.3 / Decision 3). Each renderer resolves timing and presentation against its own context. This is what keeps the video and the future carousel renderer reading one `moments` source.
5. **IR↔primitive type drift is accepted and conventional** — the dispatcher is the single bridge; unification is a T14 concern.

---

## VII. Open decisions & future initiatives (carry to the operator before building the gated item)

* **T6 source-card recon** (§V.1) — SSR→PNG contract + `overlayCacheKey` signature. Gates SC-1.
* **E7 anchored-group authoring shape** (gates `phase-e7-anchored-group`) — element declared on the first moment of the act or promoted to an act-level field? Can `CodeBlockDispatcher`'s per-event `<Sequence>` span an act without re-mounting? Recon `act` derivation + dispatcher windowing first.
* **Equation / text-box as anchored elements** — confirm the KaTeX notation render path before generalizing; source-card (T6) is already an anchored visual, fold it in.
* **Pacing thresholds** (gates `phase-e7-pacing-lint` tuning) — confirm the comfort budget (~10–12s) and hard-fail cap (~45s) once the operator sees real numbers. **Caption page size** default ~2 lines / ~12 words, kept configurable.
* **Pass-2 narration: whole-sequence vs per-beat** — assumed whole-sequence; the structure-lock validator's fire-rate on the E6-9 fixture is the signal; one mode flag flips it.
* **`normalize-stickers`** — needs a decision (where author sticker sources live, how `source`→file maps, the transform to `anchors/<cacheKey>.png`), not a build. The normalizer must import the real `overlayCacheKey`.
* **Beat→line accuracy in `05.4-narrate-code`** — generated beat line-ranges are sequential-by-index, not semantic; with all-present reveal (W1.i) the *highlight* can land on the wrong line. Highest-value correctness follow-up; its own piece.
* **Narrator audition** — fill real Rime voiceIds in `narrator-palette.yaml` (human task; do NOT fabricate). Until then the `narrator` path (E305) is unusable.
* **`phase-r*` (dual renderer)** — Pixi/WebGL real-time + export, gated on its own R0 recon. T10's pure-core/shell pattern and compile-time-only heavy-dep discipline are its enablers; T10 does NOT build any non-Remotion renderer.
* **Social-media carousel renderer** — a *separate* SOW; same `moments`, image-only output. The render-target-agnostic IR (§VI.4) is what lets it drop in later.

---

## VIII. Operator environment quirks (learned the hard way)

* **Repo & vault.** Two working checkouts (`/Users/rodrivera/repos/…` and `/Volumes/RodStorage/…`) — both carry the latest fixes; don't assume which is "the" repo (the installer's `find_root` handles either). `$SA_MEDIA_ROOT` = `/Users/rodrivera/Documents/SA_Media`; only SVGs land in the monorepo, everything else in the vault.
* **`find` is aliased to `fd`** — use `/usr/bin/find` by absolute path in diagnostic blocks.
* **Compound shell blocks** with stray leaked text → zsh `parse error near '\n'` and the WHOLE block silently no-ops. Run `git log` / `git status` / `grep -c . .sa-applied-tarballs.log` as **separate** pastes (a blank result usually means the block didn't run, not an empty repo).
* **`set -u` + one-line `local a="$1" b="$DIR/$a"`** trips "unbound variable" — split `local` onto separate lines.
* **`make … | grep` under `pipefail`** when make exits non-zero masks a passing grep — capture to a var first, then grep.
* **Recon hygiene** — operator likes recon-to-`/tmp` (grep/sed → `/tmp/*.txt`, pasted back). Have them paste inline sections **and** upload the file; sanity-check freshness (stale all-`NOT FOUND` captures have been uploaded before).
* **Setup steps that aren't bugs:** `npx playwright install chromium` (`make image-playwright-install`) for the SSR/capture path; `@sa/image` must keep its `package.json` `main`+`exports` (the compile recipe runs under `tsx`, not tsconfig `paths` — a missing `exports` map 404s at runtime while `verify-full` stays green). Sweep stray `.bak` (`/usr/bin/find packages content -name '*.bak' -delete`) — never commit them.
* **First moves for a fresh session:** (1) read this doc, treat live bytes as binding; (2) confirm git + breadcrumb state (`git log --oneline -15`, `git status`, `grep -c . .sa-applied-tarballs.log`); (3) pick up the live workstream — **T6 SC chain** (run recon §V.1, then SC-1) or **T10 Wave 1** (ship i → ii → iii, then Phase E7), one tarball at a time, sandbox-proven, operator-applied + `verify-full` before the next; (4) carry the §VII decisions to the operator before building the item each gates.

*End — Rev 22. Single source of truth. Supersedes all prior master, T6, and T10 documents.*
