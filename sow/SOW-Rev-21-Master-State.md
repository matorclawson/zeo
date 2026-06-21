# SOW Revision 21 — Master State & Implementation Guide

**Status:** 🟢 ACTIVE & AUTHORITATIVE
**Supersedes:** Revisions 1 through 20, all intermediate briefs, and all historical context documents.
**Repo:** Sovereign Agents monorepo (`packages/comic-episodes`, `packages/comic-slides`, `packages/render-remotion`, `@sa/episode-visuals`)
**Goal:** Convert dense technical source material (arXiv, docs, code) into Kurzgesagt-tier episodes at daily cadence.

---

## I. Operating Doctrine (How to act in this repo)

The following rules were paid for with weeks of regression cleanup. They are binding on every Claude session.

1. **Grep First, Code Second.** Before authoring a tarball that renames a symbol, extends a dispatcher, or touches a cross-file convention, run exhaustive root-level greps. Inventory every hit. If you assume a schema shape without grepping for it, you will break the build.
2. **File Set First, Tarball Last.** Do not generate `install.sh` scripts or tarball payloads on your first prompt. Draft the raw files, ask the operator to test them locally (`tsc -b`, `lint:ci`, studio render), and iterate. **Only package the tarball when the file set is proven green on the live machine.**
3. **The Sandbox Proves Mechanics; The Live Repo Proves Reality.** The AI environment cannot run Remotion studio, cannot evaluate `exports` map resolution in Webpack, and cannot parse real MP4s. Never assume a rendering feature works until the operator visually confirms it.
4. **When in doubt, ASK.** The cost of asking the operator a clarifying question is one round-trip. The cost of guessing wrong is a 5-tarball regression tail.

---

## II. Current Monorepo State

We are roughly 35% through the execution roadmap. The foundation is rock solid.

### ✅ What is SHIPPED & WORKING

* **Foundation:** `@sa/motion` (easings), `@sa/render-cli` (orchestration), `@sa/render-remotion/tokens` (single source of truth for `NOTATION_COLORS`, timings, etc.).
* **T1 (Chassis):** The `@sa/episode-visuals` package exists and hosts our new primitives. `viz-discovery --audit` enforces documentation and harness coverage.
* **T2 (Text Overlays):** 10 core animated-text primitives live in `@sa/render-remotion/viz`.
* **T3 (Furniture):** Ambient props (whiteboards, terminals) live in `@sa/episode-visuals/furniture`.
* **T4 (Notation & Term Binding 1+3):** `KaTeX` renders math. **Thing 1** (shared colors for `\term{}`) and **Thing 3** (ASR-aligned caption highlighting) are fully operational.
* **T7 (Diagram Framework):** The base interface and `staticHold` harness conventions for typed diagrams.
* **T8 (Matrix Diagram):** The first typed diagram primitive (`attention-pattern`) built on the T7 framework.
* **T5 (Video Overlay):** Full support for video-human characters. Rod's real camera footage composites into the comic, ASR extracts/aligns his speech, and the authored `videoShape` (e.g., `rounded-rect`) correctly clips the video.

### 🛑 Locked Terminology & Architectural Facts

* **Character IDs:** `profrod` = the drawn cartoon teacher. `rod` = the real video-human host. `CHARACTER_IDS` in `@sa/episode-ir/constants.ts` is the source of truth.
* **Video Overlays are Characters:** They route through `VideoOverlayDispatcher` via `species === "video-human"`. A specific video clip is authored as the character's `variant`.
* **Registries:** Image registries (`ProfRodRegistry`) import SVGs. Video registries (`RodRegistry`) map to publicDir-relative path strings (e.g., `media/recordings/rod/intro.mp4`).
* **IR Schemas are Strict:** Every schema in `@sa/episode-ir/schema.ts` is `.strict()`. Writing an undeclared key into the IR causes a hard crash at load time.
* **`staticHold` Convention:** Diagram/overlay harness cases use a `<Primitive staticHold />` prop to render a non-animating, deterministic first frame for regression diffing. *Never* use negative `startFrame` math.

---

## III. The Tarball Roadmap

The remaining work is tracked in discrete, idempotent tarballs (T-numbers).

| # | Sub-Phase | Name / Topic | Prereqs | Status |
| --- | --- | --- | --- | --- |
| **T6** | **Phase E.2** | `phase-e2-paper-anchor` | T1 | 🟡 **NEXT** |
| **T9** | Phase E.5 | `phase-e5-point-cloud-diagram` | T7 | Pending |
| **T10** | Phase E.6 | `phase-e6-code-block` (premium) | T7 | Pending |
| **T11** | Phase E.7 | `phase-e6-sequence-diagram` | T7 | Pending |
| **T12** | Phase E.8 | `phase-e7-graph-diagram` | T7 | Pending |
| **T13** | Phase E.9 | `probability-distribution` | T7 | Pending |
| **T14** | E-Compile | `phase-e-compile-integration` | T6, T9-T13 | Pending |
| **T15** | Phase F | `Phase F TermBindingLimb` (Agent) | T14 | Pending |
| **T16** | Hygiene | `phase-z-lint-modernize` | — | Pending |

### Scheduled Maintenance (Do these soon)

* `convention-scaffolding-generator`: A `make` command to auto-scaffold new video variants (unblocks manual registry edits).
* `convention-variant-coverage-invariant`: A `make` command to assert all authored variants have real files on disk.

---

## IV. Detailed Specs for the Immediate Next Steps

### 🎯 T6: `phase-e2-paper-anchor` (The Immediate Next Task)

**Goal:** A primitive that wraps `@sa/image`'s existing `branded-screenshot` capability for arXiv URLs. Used *only* as a recognition anchor (e.g., the title block of a paper), never for pedagogical diagrams.

* **Home:** `packages/episode-visuals/src/anchors/PaperAnchor.tsx`.
* **Behavior:** Compiler resolves `paper-anchor: { source: "arxiv-url-or-pdf" }` at content-gen time, caches the PNG under `$SA_MEDIA_ROOT/anchors/`, and drops it into a `StickerWrapper` at the requested grid position during render.
* **Acceptance:** `PaperAnchor.discovery.md` explicitly bans pedagogical use (enforcing the Sticker Policy). One harness case + one fixture episode that renders byte-deterministically via cached PNG.

### 🎯 T10: `code-block` (Pre-Approved Design)

*Note: You can execute this after T6.*

* **Modes:** `annotated` (default) and `diff` (+/- gutter).
* **Engine:** `Shiki` tokenization happens *in the compiler* (new stage `05.8-shiki-tokenize`), so Remotion only renders pre-tokenized styled spans.
* **Reveal:** Audio-bound by default. `narrations` array maps source line ranges to spoken anchor words.
* **Grid:** Triggers a new `3x2` grid mode (3 rows × 2 cols) to give code vertical breathing room.
* **Theme:** `vitesse-dark` (default) / `vitesse-light`. Font: JetBrains Mono (no ligatures).

---

## V. Installer Tarball Convention (The Contract)

When the operator approves your file set, you will wrap it in a tarball that adheres strictly to this contract:

1. **Structure:** Everything lives in a `payload/` directory (`install.sh`, `verify.sh`, `README.md`, `lib/apply.py`).
2. **Idempotency & Anchors:** Your Python edit scripts must use **unique regex anchors**, employ negative lookbehinds for repetitive prefixes, and feature two-strategy idempotency:
* *If POST sentinel exists* $\rightarrow$ `SKIP`.
* *If PRE marker exists* $\rightarrow$ `APPLY` + create `.bak` (on first touch only).
* *If neither* $\rightarrow$ `FAIL LOUD`.


3. **Bash 3.2 Safe:** No heredocs inside command substitutions. No `${arr[@]+...}` arrays.
4. **Tracking:** `install.sh` must append `<tarball-name>\t<timestamp>\t<git-sha>` to `.sa-applied-tarballs.log`.
5. **Self-Cleanup:** The script must delete the `.tar.gz` file upon a `verify.sh` success.

---

## VI. Open Product Decisions (For the Operator)

These do not block T6 or T10, but remain on our radar:

1. **Video Bubble Text Source:** Currently, bubbles for video characters show the *authored* placeholder text. Should `05.7-align` strictly overwrite this with the *spoken* ASR transcript?
2. **Parallel Streams:** How do we author moments with multiple video characters where one is the audio bed and the other is muted B-roll? (Deferred to Phase F / Rev 19 design conversation).
---

## VII. Detailed Specifications for Remaining Tarballs (T6 – T16 & Maintenance)

This section contains the authoritative design and acceptance criteria for all unimplemented work.

### 🏗️ Maintenance: The Convention Enforcers

These two tarballs should ship soon to automate the manual discipline established in T5.

* **`convention-scaffolding-generator` (Within 3 tarballs of T5):**
* **Scope:** Adds a `make new-video-variant CHARACTER=<id> VARIANT=<id>` target.
* **Behavior:** Auto-adds the variant string to the appropriate `*Types.ts` union, adds the registry entry to `*Registry.ts`, scaffolds the directory under `$SA_MEDIA_ROOT/recordings/<character-id>/`, writes a `.placeholder` marker, and prints the exact `ffmpeg` command the author needs to run.


* **`convention-variant-coverage-invariant` (Within 5 tarballs of T5):**
* **Scope:** Adds a `make verify-variant-coverage` check (wired into `make verify`).
* **Behavior:** Walks every episode's YAML, collects every `(characterId, variant)` tuple, asserts each has a registry entry, and asserts each registry entry's path resolves to a real file on disk.



---

### 🎯 T6: `phase-e2-paper-anchor`

**Goal:** A primitive to drop recognizable paper screenshots into the frame.

* **Design:** Wraps `@sa/image`'s existing `branded-screenshot` capability specifically for arXiv URLs or PDFs.
* **Pipeline:** The compiler resolves `paper-anchor: { source: "arxiv-url-or-pdf" }` at content-gen time, caches the resulting PNG under `$SA_MEDIA_ROOT/anchors/`, and renders it inside a `StickerWrapper` at the requested grid position (`top-right size sm`, etc.).
* **Sticker Policy Enforcement:** The `PaperAnchor.discovery.md` explicitly dictates that this is for **recognition anchors only** (e.g., introducing a paper's title block). Pedagogical explanations (explaining attention, loss, etc.) *must* use native primitives.
* **Acceptance:** Fixture episode renders the "Attention is All You Need" title block byte-deterministically from the cached PNG.

---

### 🎯 Diagram Primitives (T9, T11, T12, T13)

*Note: All diagrams follow the `primitive + helper` pattern established by T8. The primitive is generic (e.g., `MatrixDiagram`); the helper (e.g., `attention()`) maps domain vocabulary to the primitive's props. All diagrams live in `@sa/episode-visuals/src/diagrams/`.*

* **T9: `phase-e5-point-cloud-diagram**`
* **Scope:** 2D/3D dots, colored clusters, optional cosine-similarity overlay between two named points.
* **Use Case:** RAG, embeddings, semantic-search foundation.


* **T11: `phase-e6-sequence-diagram**`
* **Scope:** Step-through with state highlighting.
* **Use Case:** LLM inference walkthroughs, agent decision loops, beam search, tool-calling traces.


* **T12: `phase-e7-graph-diagram**` (Concept Map)
* **Scope:** Boxes-and-arrows for architecture diagrams.
* **Use Case:** Memory layers, RAG pipelines, agent topology, function-calling chains.


* **T13: `probability-distribution**`
* **Scope:** Animated bar chart.
* **Use Case:** Next-token logits, sampling, temperature, top-k visualization. Companion to T11.



---

### 🎯 T10: `phase-e6-code-block` (Premium Primitive)

**Goal:** The ultimate code-explanation primitive.

* **Design/Modes:** One primitive (`CodeBlock.tsx`), two modes: `annotated` (default) and `diff` (+/- gutter).
* **Tokenization:** Handled by `Shiki` *in the compiler* (new stage `05.8-shiki-tokenize`), so Remotion only renders pre-tokenized styled spans. Zero grammar bundles ship to the browser.
* **Theme/Font:** `vitesse-dark` (default) / `vitesse-light`. Font is JetBrains Mono (non-ligature variant).
* **Reveal Model:** Audio-bound by default. An authored `narrations` array binds line ranges to spoken anchor words. When the word is spoken, lines highlight, earlier lines dim (via `dimPrevious`), and an annotation arrow + side-card sticker point to the active lines.
* **Grid Constraint:** Triggers a new `3x2` grid mode (3 rows × 2 cols = 6 slots) on the moment. Code occupies one full-height column (`panel: "right"`), characters auto-flow to the opposite column.
* **Acceptance:** Four harness cases (annotated typescript, annotated python with skipped lines, diff mode, all-at-once fallback) pass `viz-discovery --audit`. A fixture episode renders audio-bound reveals within ±1 frame of the ASR word-start.

---

### 🎯 T14: `phase-e-compile-integration`

**Goal:** Consolidate all the IR schema additions that were stubbed or isolated during the T5-T13 builds.

* **Scope:** * Consolidate IR schema additions in `@sa/episode-ir`: `videoOverlays`, `paperAnchor`, all six diagram primitive types with their typed props, `gridMode`, and term-binding event types.
* Formalize the `furniture` track dispatcher schema (from Phase C).
* Expand the fixture corpus: one fixture episode per major primitive added in T5–T13.
* Establish `@sa/render-diagnostics` capture/diff baselines for each new fixture.


* **Acceptance:** `make verify` passes across all workspaces with the new consolidated schema. Every fixture episode from T5–T13 renders byte-deterministically against the updated strict schema.

---

### 🎯 T15: `phase-f-paper-to-episode` (The Agent)

**Goal:** The Sovereign Agent that actually authors these episodes.

* **Architecture:** A manager agent with CLI-driven limbs (built on `@sa/render-cli`).
* **Limbs:** `QuackPaperFetch`, `LatexParser`, `PaperStructurizer`, `NarrativeMapper` (Hook → Pivot → Build → Edge → Payoff → Resolution), `DialogueGenerator`, `EquationExtractor` (inserts `\term{}` macros), `FigureTranslator`, `MomentComposer`, `EpisodeValidator`.
* **Term-Binding Limb (Thing 2):** Implements synchronous diagram-element animation. The limb identifies which `\term{...}` macros in captions correspond to which named elements in the diagrams, emitting the synchronous animation timeline that the T7 diagram framework subscribes to.
* **Acceptance:** Rod can feed an arXiv ID and a Commander's Intent prompt to the agent, make ~30 minutes of dialogue edits, and ship a 5-minute episode of Kurzgesagt-tier quality.

---

### 🎯 T16: `phase-z-lint-modernize` (Hygiene / Tech Debt)

**Goal:** Permanently fix the TypeScript-ESLint OOM issue in `@sa/render-diagnostics`.

* **Context:** Currently, `lint:ci` uses `NODE_OPTIONS='--max-old-space-size=6144'` to survive an eager-Program-loading memory leak caused by `parserOptions.project: [array]`.
* **Scope:** 1. Migrate `eslint.config.mjs` STRICT block to `projectService: true` with `tsconfigRootDir: import.meta.dirname`.
2. Audit and populate `allowDefaultProject` for files outside any workspace tsconfig.
3. Revert the 6GB heap bump in `package.json`.
4. Add a CI guard preventing `NODE_OPTIONS=--max-old-space-size` from being reintroduced.

---

### 🧊 Carved-Out Future Primitives (Post-SOW / Rev 13+)

*These are noted so you understand they are intentionally excluded from the current SOW timeline.*

* **`terminal`:** Shell simulation with cursor blink, typing effect, streaming stdout. Different framing than `codeBlock`.
* **`chatTurn`:** Two-panel prompt + response display for Anthropic-API showcases (streaming response text).
* **Multiple video characters per moment:** Parallel video streams (e.g., Rod speaking + silent B-roll motion graphics). Deferred to a future design conversation.