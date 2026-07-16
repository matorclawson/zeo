# SOW Revision 23 — Master State & Implementation Guide

**Status:** 🟢 ACTIVE & AUTHORITATIVE
**Supersedes:** Revisions 1–22, **all** T6 / T10 SOWs, every Phase-R draft (the "pipeline-split" Rev 1/2/3, the "dual-renderer" SOW, and the reconciliation note), and every STATUS/HANDOFF brief. Where this doc disagrees with any prior doc, **this wins.** Where this doc disagrees with the live repo, **the live repo wins** (see §I).
**Repo:** `sovereignagents-platform`, branch `feat/54-arxiv` (the materializer-split work may sit on a sibling branch — confirm by `git`). npm workspaces (`apps/*`, `packages/*`), zod 4.x (`4.3.6`), Node engines want ≥22 / npm ≥10.9 (the operator's box is running Node **v24.14.1 / npm 10.2.3** — a known mismatch, §VIII). macOS. Operator = riverar.
**Goal:** Convert dense technical source material (arXiv, docs, code) into ~70%-of-Kurzgesagt-quality explainer episodes, **generatable daily.** "Daily and watchable" beats "occasionally perfect."

> **What changed since Rev 22:** **T6 is fully shipped** — the source-card pivot landed; `paper-anchor` is now a thin `arxiv` preset of a YAML-authored `source-card` primitive, and the SC-1…SC-5 chain is done (§III). The active fronts are now **(1) T10 presentation** (code-block Wave 1 + the new Phase E7) and **(2) Phase R**, which has split into two parallel architecture programs: **MS** (`phase-ms-*`, materializer split — *mostly built, the whole audio-timing chain is live-green*) and **RT** (`phase-rt-*`, real-time + export dual-renderer — *planning/recon*). §V covers all live fronts; §IX is new and covers MS↔RT↔E6 cross-program coordination.

---

## I. Operating Doctrine (how to act in this repo)

Binding on every session. Several rules below were sharpened by the Phase-R work.

1. **Grep first; live bytes win over docs — and over the *plan*.** Request the real current bytes of every file you will edit and pin anchors against them. When a doc and the repo disagree, the repo is right. **This now extends to architecture:** the materializer was deliberately built to mirror the *real* `05-materialize.ts` (sequential, in-place mutation, stats-return) rather than the Rev 2/3 "data-driven registry + topo-sort" plan — because mirroring reality makes the eventual flip a behaviour-preserving swap, not a re-architecture (§V.4). A resumer builds to the **as-built** contract, never the aspirational one. Re-grep the live shape before extending any subsystem.

2. **Everything ships as a `.tar.gz` patch tarball — never loose edits.** *(Replaces Rev 21's "File Set First, Tarball Last"; the operator no longer tests loose files.)* Build the file set + edit scripts → **prove mechanics in the sandbox against faithful fixtures built from real bytes** → package one idempotent tarball → `present_files` → operator applies + runs `verify.sh` then `make verify-full`. **Tarball-name prefixes must be mutually non-prefixing** — the substring trap applies to filenames too: `phase-r-` ⊂ `phase-r1-` interleaved two programs in the breadcrumb log and broke POST-sentinel greps, which is why the programs were renamed to `phase-ms-*` / `phase-rt-*` (mutually non-prefixing with each other and with `phase-e2-`/`phase-e6-`/`phase-e7-`).

3. **The sandbox proves mechanics; the live repo proves reality — and the sandbox fake must be *faithfully strict*.** The #1 failure mode this quarter: a test fixture that satisfies the loose sandbox fake IR but is rejected by the real `.strict()` schema (green in sandbox, red on the operator's machine — it bit MS three times). The fake `@sa/episode-ir` must mirror the real **required** fields for any member a fixture constructs. Mitigations, in order: (a) narrow the function's input to a structural slice carrying only the fields it reads (a real `CompiledEpisode` is structurally assignable, so the public contract is unchanged); (b) where the contract type can't be narrowed, use a **minimal structural-cast fixture** (`{…read surface…} as unknown as CompiledEpisode`); (c) tighten the fake to the real strict shape (needs the heavy nested schemas dumped). Over-strict sandbox config flatters (false reds the operator never sees); under-strict lets bugs through. **Per-package green hides cross-package breakage** — the bar is `make verify-full` *plus an actual render*.

4. **One tarball at a time, each independently green** (typecheck + typed-lint + test + the relevant `make` gate) before the next. Ship → await the operator's `verify-full` confirmation → proceed. **Never claim the cross-repo gate is green when the log shows `make: *** Error 2`** — correct the operator honestly and proceed (some failures are out of scope, §VIII).

5. **When in doubt, ASK; resolve gated decisions before building the gated thing.** A clarifying question or recon request is one round-trip; a wrong guess is a multi-tarball regression tail. Carry the open decisions (§VII) to the operator before you build what they gate.

---

## II. Installer / Tarball Contract (the proven convention)

Verified against the live `phase-e1/e2/e6/ms` tarballs. Mirror it. **Corrections vs Rev 21 §V:** scripts at the tarball **root** (not inside `payload/`); **no `.tar.gz` self-delete** (the breadcrumb log is the idempotency record).

**Layout:**
```
<tarball-name>/
  README.md  install.sh  verify.sh          # at ROOT
  payload/
    files/<repo-mirrored-paths>             # verbatim NEW files
    lib/apply_<thing>.py                     # one stdlib edit-script per MODIFIED file
```

**`install.sh`** — `set -euo pipefail`; TTY colours; `--check` / `--repo DIR` / `--help`; repo-root detection walks up for `content-collections.ts`; `preflight()` greps PRE-anchors (FAIL LOUD); `.bak` once on first touch (removed on no-op, kept on real edit, restored on failure); breadcrumb `<ISO8601-UTC>\t<name>\t<git-short-sha|nogit>` appended to `.sa-applied-tarballs.log` deduped by `\t<name>\t`. Two file ops: `copy_new` (write-if-absent / skip-if-byte-identical / **FAIL LOUD if present-but-different** — never clobber) and `edit_with` (two-strategy idempotency: POST-sentinel present → SKIP; else `.bak` → run helper → POST-verify).

**`apply_*.py`** — pure stdlib, **NO regex in edit logic**; exact-string anchors with **`count == 1`** (fail loud otherwise); POST-sentinel skip; `fail()` → exit 3; POST-verify; JSON stays valid JSON; indentation-robust inserts for whitespace-fragile targets. Two safe edit strategies, choose by file kind:
- **Hash gate** (byte-exact): replace only when the on-disk sha is a known FROM sha; skip if already TO; else FAIL LOUD. **The repo reformats applied files (a Prettier commit/save hook), so a byte-exact gate can FAIL LOUD on a file that was applied then reformatted** — give the gate a **FROM *set*** (shipped sha + the on-disk reformatted sha; ask the operator for `sha256sum <file>` if unsure). A *failing* verify means the file can't have been committed/reformatted yet, so a fresh fix may key to the shipped sha alone.
- **Marker append** (formatter-tolerant): append an export/line only if a marker symbol is absent — never a byte gate. Preferred for barrels and any file that may have been reformatted.

**`verify.sh`** — `set -uo pipefail`; `--repo`; independent `grep -qF` assertions **including negative checks**; `FAILS` counter; exit 0 iff 0; a LIVE GATE where node is present (typecheck / lint:ci / test per touched workspace). **`/bin/sh`-safe:** bash-isms (`${PIPESTATUS[0]}`, `${VAR:0:12}`) break under `/bin/sh` ("Bad substitution") and can abort a heredoc mid-script — capture exit codes on separate lines, use `cut -c1-12`.

**README.md** — canonical Apply block + one-line idempotency note. **Deterministic packaging:** `tar --sort=name --mtime='UTC 2020-01-01' --owner=0 --group=0 --numeric-owner -czf`.

**Lint biters** (`lint:ci = ESLINT_STRICT=1 eslint . --max-warnings=0`, type-aware): exactly three sonarjs rules fire — `cognitive-complexity ["warn",15]`, `no-duplicate-string` (threshold 3), `no-identical-functions`; **`slow-regex` is NOT enabled** (an over-strict sandbox config once produced a false positive — do not reintroduce it). STRICT adds `no-floating-promises`/`no-misused-promises`, `consistent-type-imports`, `no-unsafe-*`, `no-explicit-any`, `ban-ts-comment`, `no-unnecessary-type-assertion` (this is why `as unknown as X` casts must be genuinely *necessary*). `no-unused-vars` is off; `unused-imports/no-unused-vars` (warn, `^_` ignore) replaces it. **Substring trap:** never anchor on a bare component name (`OverlayDispatcher` ⊂ `VideoOverlayDispatcher`); full unique line/block only. Sandbox proof obligation per tarball: faithful fixtures → `tsc --strict` → typed eslint → runtime proof (`react-dom/server` / node) → clean-room install/verify/idempotent/`.bak`==pristine → `present_files`.

---

## III. Current Monorepo State

Foundation solid. **Two content spines fully shipped** (T6 overlays/source-cards, T10/E6 code-block + CodeNarrator). One content workstream live (**T10 presentation**), one architecture program mostly built (**MS materializer split**), one architecture program in planning (**RT dual-renderer**).

### ✅ Shipped & working

* **Foundation + T1–T5, T7, T8** as in prior revs (motion/CLI/tokens; chassis + `viz-discovery --audit`; text overlays; furniture; KaTeX notation + term-binding; typed-diagram framework; matrix diagram; T5 video-human overlays).
* **T6 / Phase E.2 — overlays → source-cards: FULLY SHIPPED.** The overlay spine (T6-1…T6-9) plus the **source-card pivot (SC-1…SC-5)** are committed and `verify-full`-green. The screenshot mechanism rendered a dud (a shrunk arXiv abstract page), so it was replaced: a general **`source-card`** primitive renders an *authentic recreation* of a medium (arXiv looks like arXiv, X looks like a tweet) from **hand-authored YAML** to a deterministic PNG via the `@sa/image` SSR→PNG path — no network, no keys. `paper-anchor` is now a thin `arxiv` preset; `sticker-image` stays for real images. The screenshot capture path, the arXiv DOM-selector fragility, and the entire PDF-raster decision (Decision A / E251 / T6-10) are **retired**. The IR event, `OverlayDispatcher` (stable layer), sticker treatment, and the `public/anchors → $SA_MEDIA_ROOT/anchors` symlink were preserved — only the PNG's *content* changed (capture → render) plus the authoring surface.
* **T10 / Phase E.6 — code-block + CodeNarrator spine: SHIPPED & renders end-to-end** (`fixture-code-narrated`, id 904, a 137s 9×16 MP4). Shiki tokenizes code **in the compiler**; the two-pass `CodeNarrator` (`05.4-narrate-code`) generates a didactic narration *from the code*; the existing Rime→Speechmatics tail word-times it; the dispatcher reveals lines at render time. JetBrains Mono NL shipped. Plus this-quarter fixes: `phase-e6-emit-audiosource`, `phase-e6-render-bridge-assets`, `phase-e6-music-loop`.
* **MS / materializer split — the entire audio-timing chain is ported and live-green** (synth, align, extract-video-audio, retime, music-bed). See §V.4 for what's built, what's left, and the as-built architecture.
* **Maintenance:** `convention-variant-coverage-invariant` shipped (`make verify-variant-coverage` wired into `verify-full`). `convention-scaffolding-generator` — status unconfirmed; grep the live Makefile.

### 🟡 In flight

* **T10 presentation (Wave 1 + Phase E7).** The first real render is a dud in four ways that are really one missing **presentation layer** (pacing budget, caption windowing, cross-scene continuity). Wave 1 closes the E6-9 acceptance (all-present reveal, paged captions, vertical anchor layout); Phase E7 generalizes the "code group" to an **anchored-element group** spanning code / source-card / equation / text-box. §V.2–§V.3.
* **MS (materializer split, `phase-ms-*`).** Splitting `@sa/episode-compiler` into a pure compiler + an effectful `@sa/episode-materializer`. Audio-timing chain done; remaining: `translate`, `resolve-overlays` (now unblocked — T6 shipped), the **MS-08 flip**, MS-09 (move + migrate `apps/preview` + enforce boundary), optional MS-10 (immutable hand-off). §V.4.
* **RT (dual-renderer, `phase-rt-*`).** `@sa/scene` pure fold `sceneAt(IR,t)→SceneGraph` + a Pixi real-time renderer + a headless export sink, eventually retiring Remotion. Recon (RT-00) not closed; all decisions open; one keystone sketch (`scene-at.ts`) exists. §V.5.

### 🛑 Locked terminology & binding as-built facts (do not re-derive)

* **`SCHEMA_VERSION` is contested across the in-flight programs — GREP GOVERNS.** The code-block thread reports **7** (5→6 for the code-block schema, 6→7 for `audioSource`/`code-narrator`); the materializer-split recon reads **5** and calls an earlier "7" claim unfounded; the prior planning drafts variously said 2 and 4. These almost certainly reflect different working trees/branches captured at different times. **First action in any IR-touching cut: `grep SCHEMA_VERSION packages/episode-ir/src/constants.ts` on your actual branch; that value is authoritative.** Then **freeze it across MS / RT / E6 for the duration** — a bump invalidates the materializer's entire warm cache *and* every `@sa/scene` golden at once (§IX). A strict schema means stale cached IR is a hard load crash (intended). (Historical land-mine: a committed `episode-ir/tests/fixtures/minimal-ir.json` lagged at `schemaVersion: 3` and red-lit the whole episode-ir suite; the green-making fix was the one-line bump to match the constant. If the suite is red for a trivial literal-mismatch reason, suspect a stale fixture before anything else.)
* **`StageEventSchema`** is a flat `z.discriminatedUnion("kind", …)` of **16 members**: `codeBlockVisual, overlayVisual, environment, camera, state, characterEntrance, characterExit, characterVariant, characterAction, characterPosition, frameCaption, locationCaption, overlayText, sfxTextVisual, splitScreen, bubble`. **`AudioEventSchema`** is a flat union of 6: `voice, music, sfx, ambient, sfxTextAudio, hold`. `voice` carries `wordTimings: {word,startMs,endMs}[]` + `momentId` + `audioSource` (incl. `"code-narrator"`, `"video"`). **These are flat arrays keyed by `kind`, not objects with sub-arrays** — folds/filters select by `kind` (this is the error the RT keystone made, §V.5).
* **`CompiledMoment`** carries `gridMode` (`default|3x2`) and `act` (id minus `-NN`; `MOMENT_ID_PATTERN = /^[a-z]+(-[a-z]+)*-\d{2}$/`). The heavy nested schemas that bite fixtures (`ResolvedVisual`, `ResolvedCharacter`, `CoverConfig`, `CtaConfig`, `DebugSummary`, plus `meta.pillar`/`meta.cover`/`meta.cta`) must be dumped before any work that builds a full strict episode (§I.3).
* **`overlayCacheKey(kind, source, mode) = sha256("${kind}|${source}|${mode ?? ""}")`**; placement excluded; `resolvedPath = "anchors/<cacheKey>.png"`, `$SA_MEDIA_ROOT`-relative; pure/sync in `04-resolve.ts`. Source-cards extend it to hash *authored content* + a `CARD_STYLE_VERSION`. **Any tool that needs a cache key must import the real key fn, never reimplement it** (a drifted key = silent cache miss = burned API quota).
* **CHARACTER_IDS** = `mator, profrod, quackster, rod`. **CODE_BLOCK_LANGS** = typescript, tsx, javascript, jsx, python, rust, go, bash, json, yaml, sql, diff. profrod registers: `default, explainer, reveal, warm-cta, challenge` (declared keys, not free text); voiceId `walnut`. narrator-palette registers are all `TODO-fill-after-audition` → the narrator path (E305) is unusable until a human records it.
* **The two-phase pipeline (load-bearing, the spine both architecture programs operate on):**
  ```
  source.md ──compile()──► IR ──materialize()──► IR′ ──► renderers (Remotion today)
             (pure)            (effectful)
  ```
  `compile()` (orchestrator, stages 01–05) emits the `CompiledEpisode` with **empty** `wordTimings`. `runMaterializationStages` (`05.4-narrate-code → 05.5-translate → 05.65-extract-video-audio → 05.6-synth → 05.7-align → 05.8-retime → 05.9-music-bed`) runs afterward and **mutates** the IR in place. **The compiler cannot resolve anchors→ms; dispatchers do it at render time** against `audioTimeline[].wordTimings` (`wordTimings` ms are utterance-local → absolute = `voiceEvent.startMs + wordTimings[i].startMs`). MS refactors the `materialize()` arrow; RT adds a render fan-out off `IR′`. *(Caveat: `compile()` is not actually pure today — it does `loadAllCharacters` (character-bible reads) and a music-bed manifest read/write, and source-card/overlay resolution; MS addresses this.)*
* **Render-time facts.** Dispatchers in `packages/comic-episodes/src/dispatchers/`. `OverlayDispatcher` (stable layer, `zIndex 70`) and `CodeBlockDispatcher` (stable layer, `zIndex 72`) mount inside `SplitScreenDispatcher`, peers of `CaptionsDispatcher` (`80`). `SplitScreenDispatcher` is a **week-3 STUB** (panel/grid layout unconsumed) — presentation work cannot depend on a real grid substrate yet. `MusicDispatcher` loops the BGM. `placeBubble` (`packages/core/src/bubblePlacementUtils.ts`) takes an `otherBubbleRects` obstacle list (where the anchor-panel rect feeds in, Wave 1.iii).
* **Cross-repo gate has persistent, unrelated red** (out of scope — do NOT fix, §VIII): `@sa/studio` `AudioCache.evict` timing tests (Node-v24 atime/mtime), `@sa/voice` `voice-loader` can't resolve `@sa/studio/character` (a phase-e6 hot-zone artifact), `@sa/preview`/`@sa/sa-agents` "no test files."

---

## IV. The Tarball Roadmap

The T-roadmap (content/primitive features) and the two architecture programs (MS, RT) run in parallel. MS/RT carry no T-number (the planning docs left it unassigned); MS slots after T6 (now satisfied) and before T9, RT runs alongside.

| # | Phase / topic | Tarball prefix | Status |
|---|---|---|---|
| T6 | Overlays → **Source-Card** | `phase-e2-*` (T6-1…9, SC-1…5) | ✅ **DONE** — committed, verify-full green |
| T10 | Code-block + CodeNarrator spine | `phase-e6-*` | ✅ spine shipped & renders |
| T10·W1 | Presentation: render completion | `phase-e6-*` (i–iii) | 🟡 **LIVE / NEXT** |
| E7 | **Anchored-Element Pacing & Presentation** | `phase-e7-*` (iv–vi) | 🟡 LIVE (after W1) |
| **MS** | **Materializer split** | `phase-ms-*` | 🟡 **LIVE** — audio chain done; translate + resolve-overlays + flip remain |
| **RT** | **Real-time + export dual-renderer** | `phase-rt-*` | 🟡 planning (RT-00 recon open; all decisions open) |
| T9 | `point-cloud-diagram` | `phase-e5-*` | ⬜ Pending |
| T11 | `sequence-diagram` | `phase-e6/7-*` | ⬜ Pending |
| T12 | `graph-diagram` | `phase-e7-*` | ⬜ Pending |
| T13 | `probability-distribution` | `phase-e*` | ⬜ Pending |
| T14 | `compile-integration` | — | ⬜ Pending |
| T15 | Phase F — `paper-to-episode` agent | — | ⬜ Pending |
| T16 | `lint-modernize` (projectService) | — | ⬜ Pending (own branch; ts-eslint now 8.59.3) |

**Naming note:** the new presentation phase shares the `phase-e7-*` prefix with the old T12 "Phase E.7" graph-diagram — disambiguated by full name. The architecture programs were renamed off `phase-r*` to the mutually-non-prefixing `phase-ms-*` / `phase-rt-*` (§I.2).

---

## V. Detailed specs for the live workstreams

### V.1 — T6 Source-Card (DONE — recorded for reference)

Shipped as SC-1 (`source-card` authoring member sub-shaped by `outlet`; `paper-anchor`→`arxiv` normalization; IR `overlayKind += "source-card"` + a `SCHEMA_VERSION` bump; `02-validate` E253/E254; retired the E251 gate), SC-2/SC-3 (`SourceCard` SSR component + `arxiv` and `x` sub-renderers in `@sa/image`, rendered to PNG via the SSR→PNG path), SC-4 (rewired `resolve-overlays` to render-from-authored, cacheKey hashing content + `CARD_STYLE_VERSION`, dropping the capture dep from the card path), SC-5 (migrated Episode 903, added an `x` beat). Binding outcomes for downstream work: **card interiors use foreign-brand literal colours, never `var(--x)`** (CSS vars don't resolve in the SSR/Playwright path); the card design is a compile-time React component in `@sa/image`, not a Remotion primitive (the renderer only paints the finished PNG); the screenshot/`captureScreenshot` path is vestigial on the card route (relevant to MS's `resolve-overlays` port — §V.4). Standing risk (operator-accepted): authored cards in a real outlet's format are a convincing-fake-quote generator — fine for first-party episodes.

### V.2 — T10 Wave 1 (closes the E6-9 acceptance)

| # | Tarball | Contents |
|---|---|---|
| i | `phase-e6-codeblock-reveal-allpresent` | **DECIDED, ready now.** Pure-core `codeBlockLayout.ts` `buildLineReveals` → every line present from `tMs ≥ 0`; narration drives `active`/`dimmed` only. Sidesteps the unreliable generated beat→line numbers. No IR change. |
| ii | `phase-e6-paged-caption` | Paged speech bubble (one page ~2 lines / ~12 words, configurable; pages **replace**). Recon `BubbleRenderer` first. |
| iii | `phase-e6-anchor-layout` | Bound the panel to a frame fraction (narrow + tall, auto-fit, ~58%w/80%h); one `anchorPanelRect(...)` helper used by **both** `CodeBlockDispatcher` (place) and `BubbleDispatcher` (feed `placeBubble`'s obstacle list so captions dodge the code). |

Ship i → ii → iii (ii/iii coupled). Operator renders once after iii and eyeballs.

### V.3 — Phase E7: Anchored-Element Pacing & Presentation (Wave 2)

An **anchored element** (code block / source-card / equation / text box) is a visual the viewer studies while characters talk about it. The model: ride the existing `act` grouping — an **anchored group** = the moments of one act sharing one anchored element, declared once, with each member carrying its own scene dressing + narration slice. The renderer keeps **one persistent element instance** across the act. **Invariant: the element is never re-mounted, re-popped, or torn within a group** — the only sanctioned way to split a long anchored concept across scenes; everything shorter gets auto-variety instead.

| # | Tarball | Contents |
|---|---|---|
| iv | `phase-e7-pacing-lint` | Compiler `pacingReport` + `make episode-lint`; **warn-only** past ~10–12s/dressing, hard-fail only on ~45s monologues. Lets an authoring Claude iterate before a ~9.5 min render. |
| v | `phase-e7-auto-variety` | Deterministic, **seeded + bounded** visual variety on long moments (camera drift, palette breathing, occasional pose shift); never touches the anchored element or caption; zero authoring. |
| vi | `phase-e7-anchored-group` | The continuity primitive; recon-gated on `act` derivation + whether `CodeBlockDispatcher`'s per-event `<Sequence>` can span an act without re-mounting. |

**Decision binding on every E7 (and W1) design:** presentation parameters (page size, line count, panel fractions, font targets) stay **render-config, never in the IR** — a future, separate SOW renders the *same `moments`* as social-media **carousels** (image-only, no audio), so the IR must stay render-target-agnostic.

### V.4 — MS · Materializer Split (`phase-ms-*`) — IN FLIGHT

**Goal.** `@sa/episode-compiler` is two programs in one package — a pure compiler and an effectful materializer. MS extracts the second into `@sa/episode-materializer`. **The IR does not change** (no `SCHEMA_VERSION` bump); that immutability is the safety case (byte-identical compiler fixture + preserved cache keys). Dependency direction: **materializer → compiler/episode-ir, never the reverse.**

**★ Build to the AS-BUILT contract, not the Rev 2/3 plan.** The implementation deliberately mirrors the real `05-materialize.ts` (sequential, in-place mutate, stats-return), so the eventual flip is a behaviour-preserving swap. Concretely (these *override* every Rev 1/2/3 draft):
* `MaterializeStage<TStats> { readonly name; run(ep: CompiledEpisode, ctx: MaterializeCtx): Promise<TStats> }` — **mutates the IR in place, returns stats directly.** No `dependsOn`, no `{episode, report}` wrapper, **no topo-sort.**
* `runStages(stages, …)` — **fixed array order**, sequential `await`; ordering is the composer's job; `skip` = compose a shorter list / no-op internally.
* `MaterializeCtx { now?, allowPlaceholders?, cache?, charactersDir?, mediaRoot?, tts?, asr? }` — flat optional fields. **No `ports` bundle, no `log`.** Ports injected **à la carte**: synth/align read `ctx.tts`/`ctx.asr`; extract ships `createFfmpegExtractor()`; music-bed takes a `MusicLibrary` via a `createMusicBedStage(library)` **factory** (not a ctx field).
* `CacheStore<V = Buffer> { has; get→V|null; set }` — the get/set/has triple generalized from `@sa/studio`'s `AudioCache`. Per-stage JSON file caches are built in each stage's `loadDeps` (e.g. `createAlignmentFileCache`).
* Module layout: `src/substrate/` (`stage`, `cache-store`, `ports` re-exporting `@sa/voice/core` TTS/ASR, `index`) + **per-stage module dirs** `src/{synth,align,extract,retime,music-bed}/` each with `{cache-key|ports, process-event|core, stage, index}`. **No `src/runtime/`, no `src/adapters/`, no `src/registry.ts`.** Package deps: `@sa/episode-ir`, `@sa/voice`, `@sa/studio` — **NOT `@sa/music`** (injected via the factory).

**Per-stage rhythm:** a **port** (interface) + a **process-event core** (takes injected deps, pure-ish) + a **stage wrapper** whose `loadDeps(ctx)` builds real deps. Tests exercise the core with a **fake port**; the stage test asserts `.name` + light wiring.

**Cache namespaces** under `$SA_MEDIA_ROOT/.narrative-cache/` — preserve byte-for-byte: `translate` (`sha256(sourceText)`), `audio` (`computeAudioCacheKey` — **must keep sharing the `@sa/studio` `AudioCache` dir/key so studio iteration and batch materialize stay one warm cache**), `align` (`sha256(audioBytes)`), `video-audio` (`sha256(mp4Bytes)`), `anchors` (`overlayCacheKey`).

**Done & live-green:** the entire audio-timing chain — synth (`05.6`), align (`05.7`), extract-video-audio (`05.65`), retime (`05.8`, pure), music-bed (`05.9`) — shipped as `phase-ms-05/06/07a…07k` (+ fixes). Sandbox at 83/83.

**Remaining:**
* **`translate` (05.5)** — VERIFY it isn't already done (grep the live `src/`). Port = `TranslatorPort { translate(text): {rimeDialect, cleanDialect} }` wrapping `@sa/voice/services/translator`.
* **`resolve-overlays`** — **now unblocked (T6 shipped).** Port the *current* source-card resolve (renders cards via the `@sa/image` SSR→PNG path), not the retired screenshot one; the `ScreenshotPort`/`captureScreenshot` route is largely vestigial post-pivot — confirm against live bytes (`@sa/image`'s exact export is unverified).
* **MS-08 — the flip.** Point `runMaterializationStages` at `runStages(REGISTRY, ctx)`; build `ctx` from real adapters; retire the inline `05.x` stages. **This is the collision point with the E6 code-block thread — defer until E6 settles + a fresh `git` check + a fresh full IR re-dump.** Cache-key preservation becomes a HARD gate: the operator runs a **warm-cache re-materialize = 0 API calls / 0 ffmpeg** on the reference episode(s). `002-loops-forever` is cartoon-only and **does not exercise the `video-audio` path** — a `video-human` fixture (one speaker resolving to `species: video-human` with a `recordings/<id>.mp4`) is required to prove extract/align's video branch.
* **MS-09 — move + migrate + enforce.** Physically relocate stages (mostly already there); **migrate `apps/preview`** (it imports `runMaterializationStages` from the compiler — grep `apps/preview/src` for call sites; **no re-export shim**, it would violate the boundary); add the `packages/episode-compiler/src/**` `no-restricted-imports` block to the **root** `eslint.config.mjs`; **register the materializer's tsconfig in the root STRICT `parserOptions.project` array** (or its `lint:ci` fails before any rule runs).
* **MS-10 — immutable hand-off** (optional, gated on Decision B): tighten stages from in-place mutation to returning new IR / typed patches.

**Disputed scope — `07-emit-actions-json`:** an effectful CLI sidecar (disk I/O + a dynamic `@sa/studio/actions/loader` import), reached from `cli.ts`, never from `compile()`. The Rev 2 plan rings it off (leave in the compiler, scope the boundary lint to grandfather it); the as-built barrel comment lists it as a move. **Unresolved — ask the operator** (recommendation: leave it in the compiler).

**Critical path:** finish `translate` → `resolve-overlays` → (E6 settles) → **MS-08 flip** → MS-09 → MS-10.

### V.5 — RT · Real-Time + Export Dual-Renderer (`phase-rt-*`) — PLANNING

**Goal.** Drive the same characters/worlds in real time in the browser (the "teaching tamagotchi" learning platform) *and* to mp4, from one IR — and unlock GPU-native backgrounds beyond the SVG/DOM ceiling. The keystone is a **pure fold `sceneAt(IR, t) → SceneGraph`** ("what is on screen right now"), consumed identically by a real-time Pixi renderer and a headless export sink; the only difference between them is the driver loop (rAF wall-clock vs frame-stepped). New packages: **`@sa/scene`** (the fold + an `IRAdapter` seam that is the only IR importer), **`@sa/render-pixi`**, **`@sa/render-export`**. The fold is pure (no `Date.now`, no unseeded random; time is the only dynamic input), which is what makes it golden-testable and deterministic export *possible*.

**This is the macro version of T10's pure-core/Remotion-shell pattern** — `sceneAt(IR,t)→SceneGraph` is to the episode what `codeBlockLayout(content, tMs)→rows` is to the primitive. Build RT to that same seam.

**Plan:** RT-00 recon (close the package-name/IR/`SCHEMA_VERSION` unknowns) → RT-01/02 `@sa/scene` + adapter against the real IR → RT-03 **renderer-vocabulary module** (`Position+Size→Transform`, `CameraMove→{from,to}`, `Palette→params`) → RT-04/05 Pixi skeleton + background shaders → RT-06 lipsync + real-time loop → RT-07 export sink → RT-08 parity harness → RT-09 retire Remotion. **Real-time first, export later, retire last** — the new path earns its place on the capability Remotion can't provide before it touches the working mp4 pipeline.

**Keystone corrections already pinned (reconciled against the real IR — bake these into RT-02):**
* `stageTimeline`/`audioTimeline` are **flat discriminated-union arrays keyed by `kind`**, not objects with sub-arrays — the adapter filters by kind (`stage.filter(e => e.kind === "camera")`, etc.).
* **Lipsync source is `wordTimings`** (populated by `05.7-align`), **not visemes or amplitude** (neither exists in the IR). Mouth open inside a word, closed in gaps; periodic-flap fallback when `wordTimings` is empty.
* Paths: `ep.meta.totalDurationMs` (not `ep.durationMs`); seed = `hash(ep.meta.sourceHash)` (no `ep.seed`); reuse `ep.debug.characterLifelines` / `ep.debug.captionPlan` rather than re-folding events.
* **Episodes carry no notation** — KaTeX/`notation` lives in the *shorts* pipeline (`@sa/hud-sm-shorts`), so **drop `NotationNode` from the episode SceneGraph**; the KaTeX-port decision is a shorts concern, not an episode one.
* The render layer is **two real packages** — `render-remotion` (shared primitives/viz/notation) + `comic-episodes` (composition) — name the right one per asset.

**All decisions open** (parity model, Pixi vs raw WebGL, WebGPU-via-Pixi, fold location, sequencing, KaTeX/text port). RT-00 recon must close the live `CameraDispatcher` magnitudes, the Position→pixel map, background source internals, and confirm `SCHEMA_VERSION` by grep before any IR-touching cut.

### V.6 — T9 / T11 / T12 / T13 (diagram primitives, untouched) and T14 / T15 / T16

Unchanged from Rev 22. Diagram primitives follow the T8 `primitive + helper` pattern in `@sa/episode-visuals/src/diagrams/`, built as **pure-core / Remotion-shell** (§VI). **T14 compile-integration** now also consolidates the source-card, code-block/gridMode/narrate-debug surfaces (and must coordinate with whatever MS leaves). **T15 Phase-F agent** must additionally author `code-narrated` moments, `source-card`s, and anchored groups. **T16 lint-modernize** migrates to `projectService` (ts-eslint is now 8.59.3, which also kills the cross-package `no-unsafe-assignment` false-positive class) — its own branch, never bundled into feature work.

---

## VI. Cross-cutting architecture principles (binding on all new work)

1. **`@sa/render-remotion` is the rendering substrate; `@sa/episode-visuals` holds unique pedagogical assets.** New episode-grade primitives go in `episode-visuals`, never `render-remotion/viz`. No broad migration of existing primitives (churns `hud-sm-shorts` re-exports).
2. **Pure-core / shell split, at every scale.** A primitive = pure `<name>Layout.ts` core (zero `remotion` imports; `(content, tMs, fps) → description`) + thin Remotion shell. The whole *episode* gets the same seam in RT: `sceneAt(IR, t) → SceneGraph` (pure) + per-renderer driver. The pure core is the golden-test surface and the future Pixi/export reuse surface.
3. **Heavy deps are compile-time only, reached via injected ports.** Shiki (tokenize), Playwright/`@sa/image` (SSR/capture), Nebius/Rime/Speechmatics (audio) never enter a renderer or a stage's import graph — stages take ports, adapters bridge to the real packages, and the only IR importer in RT is `@sa/scene/adapt`. MS's per-stage à-la-carte ports + `CacheStore` and RT's `IRAdapter` seam are two instances of one instinct: *when `SCHEMA_VERSION` moves, you edit one small adapter, not the fold.*
4. **The IR is render-target-agnostic.** No resolved ms, no video-specific presentation, no panel fractions in the IR (carousel-future + dual-renderer both depend on this). Reach for an IR field only after proving the adapter/dispatcher *can't* derive it — seed = `hash(sourceHash)`, mouth = `wordTimings`, notation = not an episode concern.
5. **One pipeline, two operations.** `compile()` (pure) → IR → `materialize()` (effectful) → IR′ → renderers. MS refactors the `materialize` arrow; RT adds renderers off `IR′` (it reads materialized IR′, **never runs the materializer**). They touch no common file and can be built in parallel — *if* the schema is frozen (§IX).

---

## VII. Open decisions & future initiatives

**T10 / E7:** anchored-group authoring shape (declared on first moment vs act-level field; can a per-event `<Sequence>` span an act?); equation/text-box as anchored elements (confirm the KaTeX render path); pacing thresholds; caption page-size default; pass-2 narration whole-sequence vs per-beat; `normalize-stickers` (needs a decision, not a build); beat→line accuracy in `05.4-narrate-code`; narrator audition (human task — do NOT fabricate voiceIds).

**MS:** Decision A (where `05.9-music-bed` runs — recommended: a materializer stage so `compile()` becomes pure); Decision B (in-place vs immutable/patch hand-off — gates MS-10); Decision C (boundary enforcement — recommended: root-config `no-restricted-imports` + verify grep); Decision F (compiler-half proof artifact — recommended: regenerate the `002` golden and deep-equality-assert it, since the committed `expected-ir/002-loops-forever.json` is a stale orphan predating the `rod`→`profrod` rename and T5); the `07-emit-actions-json` scope dispute; `@sa/image captureScreenshot` export (unverified — grep before `resolve-overlays`); the heavy nested schemas dump (before MS-08).

**RT:** parity model (frame-identical vs perceptual — recommended perceptual; bit-parity across GPUs needs a pinned software rasterizer); Pixi v8 vs raw WebGL (recommended Pixi for sprites/UI, raw shaders for backgrounds only); WebGPU via Pixi's backend; real-time-first sequencing; the KaTeX/`viz` text port (heaviest unknown — but now scoped to shorts, §V.5); background statefulness (closed-form/seedable vs driver-side sim).

---

## VIII. Operator environment quirks (learned the hard way)

* **Node v24.14.1 / npm 10.2.3** vs `engines` ≥22 / ≥10.9 — the likely cause of the `@sa/studio` `AudioCache.evict` test flakiness. **Persistent, unrelated cross-repo red is out of scope** (studio evict timing; `@sa/voice` voice-loader resolution; preview/sa-agents "no test files"). Do NOT fix them; do NOT claim the gate is green when the log shows `make: *** Error 2` — the materializer's own `verify.sh` being green is not the cross-repo gate being green.
* **The repo reformats applied files** (Prettier commit/save hook) — byte-exact replace gates need a FROM-set or marker-append (§II).
* **`find` is aliased to `fd`** — use `/usr/bin/find`. **Compound shell blocks** with stray text → zsh `parse error` and silent no-op; run `git log`/`git status`/`grep -c . .sa-applied-tarballs.log` as separate pastes. **`set -u` + one-line `local a="$1" b="$DIR/$a"`** trips "unbound variable" — split onto separate lines. **`make … | grep` under `pipefail`** masks a passing grep when make exits non-zero — capture to a var first. **`/bin/sh`** chokes on bash-isms (`${PIPESTATUS[0]}`, `${VAR:0:12}`).
* **Two checkouts** (`/Users/rodrivera/repos/…` and `/Volumes/RodStorage/…`); `$SA_MEDIA_ROOT` = `/Users/rodrivera/Documents/SA_Media`; repo-root sentinel `content-collections.ts`; only SVGs land in the monorepo. Setup steps that aren't bugs: `make image-playwright-install` (SSR/capture), `@sa/image` keeping its `package.json` `main`+`exports`. Sweep stray `.bak` (never commit). Recon-to-`/tmp` then paste inline **and** upload; sanity-check freshness.
* **First moves for a fresh session:** read §I + the relevant §V; `git log --oneline -15`, `git status`, `grep -c . .sa-applied-tarballs.log` (separate pastes); **`grep SCHEMA_VERSION packages/episode-ir/src/constants.ts`** and treat it as authoritative; pick up the live front (T10 Wave 1, or the next MS stage — `translate` then `resolve-overlays`, after confirming they're pending and re-dumping the source); for any cut near the phase-e6 hot zone (`05.4-narrate`, `05.6`, `05.7`, voice-loader, `resolve-code-blocks`) re-`git`-check first; build to the as-built MS contract, prove red→green in the sandbox, ship one tarball, await `verify-full`.

---

## IX. Cross-program coordination (MS × RT × E6 — read before any IR-touching cut)

The three in-flight programs share exactly one resource — the IR schema + its version — and that is the only place they can hurt each other. The rules:

1. **Single schema owner; schema frozen for the duration.** No `SCHEMA_VERSION` bump by any program without the others' sign-off: a bump invalidates the materializer's entire warm cache (MS's HARD invariant) *and* every `@sa/scene` golden (RT) at once. **The current value is contested in the docs (5 vs 7) — grep `constants.ts` on the live branch and freeze that number.** If MS and E6 are on different branches with different schema versions, that reconciliation is itself a coordination task — surface it to the operator before either flips.
2. **"Can the adapter/dispatcher compute it?" before "add an IR field."** RT will be tempted to add `seed`/visemes/notation; all three are derivable or out of scope. E6 already proved this with render-time anchor→ms resolution.
3. **`@sa/scene` reads materialized `IR′`, never runs the materializer.** RT consumes audio files + `wordTimings` that only exist post-materialize.
4. **MS-08 (flip) is the collision point with E6.** `05.4-narrate-code` and `resolve-code-blocks` are E6's hot edit zone and are *not* in MS's original stage list — treat them as MS scope only if the operator confirms, and defer the flip until E6 settles + a fresh git check + a fresh full IR re-dump.
5. **The `002` reference fixture/golden is MS's.** RT must not edit it; if RT needs a fold fixture it commits its own materialized `IR′` JSON. And `002` is cartoon-only — the `video-human` fixture is required to prove the `video-audio` path for both MS-08 and RT lipsync.
6. **Names are already split** (`phase-ms-*` / `phase-rt-*` / `phase-e*`, mutually non-prefixing) — keep them that way.

*End — Rev 23. Single source of truth. Supersedes Rev 22 and all T6/T10/Phase-R documents. The one line to internalize before touching the IR: grep `SCHEMA_VERSION` on your branch and freeze it across MS/RT/E6.*
