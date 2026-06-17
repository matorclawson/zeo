# SOW Revision 24 — Master State & Implementation Guide

**Status:** 🟢 ACTIVE & AUTHORITATIVE
**Supersedes:** Revisions 1–23, **all** T6 / T10 / Phase-R drafts, and every STATUS/HANDOFF brief. Where this doc disagrees with any prior doc, **this wins.** Where it disagrees with the live repo, **the live repo wins** (§I).
**Repo:** `sovereignagents-platform`, branch `feat/54-arxiv` (the materializer-split work may sit on a sibling branch — confirm by `git`). npm workspaces (`apps/*`, `packages/*`), zod 4.x (`4.3.6`), Node engines want ≥22 / npm ≥10.9 (the operator's box runs Node **v24.14.1 / npm 10.2.3** — a known mismatch, §VIII). macOS. Operator = riverar.
**Goal:** Convert dense technical source material (arXiv, docs, code) into ~70%-of-Kurzgesagt-quality explainer episodes, **generatable daily.**

> **What changed since Rev 23 (read this):**
> 1. **CORRECTION — KaTeX/notation is a first-class, shared episode primitive, NOT shorts-only.** The Rev 3 reconciliation note told a future Claude to "drop `NotationNode` from the episode SceneGraph — KaTeX lives in the shorts pipeline." **That is wrong and is reversed throughout.** Comic-episodes is the *flagship* format; the `viz`/`viz/notation` primitives are shared across **all** formats (comic-episodes AND HUD shorts). Many tarballs went into making KaTeX render in episodes. RT must carry notation for episodes (§V.5); the master principle is fixed (§VI.4).
> 2. **NEW workstream — Fixture Coverage (§V.7).** We ship a `fixture-*` coverage episode for every feature; that is now an explicit discipline (§I.6) with a gap matrix. The current holes: **KaTeX/notation (T4) and the animated-text effects (T2) have no fixture.** Building **905 `fixture-notation-text-coverage`** is a near-term task and doubles as the standing regression proof that KaTeX renders in comic-episodes.
> 3. **Fleshed out for zero-context Claudes:** the RT dual-renderer track (§V.5) and the diagram-primitive + T14/T15/T16 roadmap (§V.6).

---

## I. Operating Doctrine (how to act in this repo)

Binding on every session.

1. **Grep first; live bytes win over docs — and over the *plan*.** Pin anchors against the real current bytes. When a doc and the repo disagree, the repo is right; this extends to architecture — the materializer was built to mirror the *real* `05-materialize.ts`, not the Rev 2/3 "registry + topo-sort" plan, so the flip is a behaviour-preserving swap (§V.4). Build to the **as-built** contract; re-grep before extending any subsystem.
2. **Everything ships as a `.tar.gz` patch tarball — never loose edits.** Build file set + edit scripts → **prove mechanics in the sandbox against faithful fixtures from real bytes** → package one idempotent tarball → `present_files` → operator applies + runs `verify.sh` then `make verify-full`. **Tarball-name prefixes must be mutually non-prefixing** (`phase-r-` ⊂ `phase-r1-` broke this; the programs are now `phase-ms-*` / `phase-rt-*`, non-prefixing with each other and with `phase-e2-`/`phase-e6-`/`phase-e7-`).
3. **The sandbox proves mechanics; the live repo proves reality — and the sandbox fake must be faithfully strict.** The #1 failure mode: a fixture that satisfies the loose sandbox fake IR but is rejected by the real `.strict()` schema (green in sandbox, red on the machine). Mitigations in order: (a) narrow the function input to a structural slice; (b) minimal structural-cast fixture (`{…read surface…} as unknown as CompiledEpisode`); (c) tighten the fake to the real strict shape. Per-package green hides cross-package breakage — the bar is `make verify-full` *plus an actual render*.
4. **One tarball at a time, each independently green** before the next. **Never claim the cross-repo gate is green when the log shows `make: *** Error 2`** (§VIII).
5. **When in doubt, ASK; resolve gated decisions before building the gated thing** (§VII).
6. **Every feature ships a `fixture-*` coverage episode.** A feature isn't done until a `fixture-<name>-coverage` episode exercises its whole surface + the empty/negative closer, renders, and has a `make fixture-capture` baseline. Fixtures are simultaneously the regression net, the living documentation, and (for RT) the fold inputs. The current gap matrix and the build queue are §V.7. This is a *standing* discipline, not deferred to T14.

---

## II. Installer / Tarball Contract (the proven convention)

Verified against the live `phase-e1/e2/e6/ms` tarballs. **Corrections vs Rev 21 §V:** scripts at the tarball **root** (not inside `payload/`); **no `.tar.gz` self-delete** (the breadcrumb log is the idempotency record).

**Layout:** `<tarball-name>/` holds `README.md`, `install.sh`, `verify.sh` at root + `payload/files/<repo-mirrored-paths>` (verbatim new files) + `payload/lib/apply_<thing>.py` (one stdlib edit-script per modified file).

**`install.sh`** — `set -euo pipefail`; `--check`/`--repo DIR`/`--help`; repo-root walks up for `content-collections.ts`; `preflight()` greps PRE-anchors (FAIL LOUD); `.bak` once on first touch; breadcrumb `<ISO8601-UTC>\t<name>\t<git-short-sha|nogit>` deduped by `\t<name>\t`. `copy_new` (write-if-absent / skip-if-identical / **FAIL LOUD if present-but-different**) and `edit_with` (POST-sentinel SKIP / `.bak` → helper → POST-verify).

**`apply_*.py`** — pure stdlib, **NO regex in edit logic**; exact-string anchors with **`count == 1`** (fail loud); POST-sentinel skip; `fail()` → exit 3; POST-verify; JSON stays valid; indentation-robust inserts. Two safe edit strategies: **hash gate** (byte-exact; **needs a FROM *set*** because the repo's Prettier commit/save hook reformats applied files, so a once-applied file has a different sha — ask for `sha256sum <file>` if unsure), or **marker append** (formatter-tolerant; preferred for barrels).

**`verify.sh`** — `set -uo pipefail`; `--repo`; independent `grep -qF` assertions **including negative checks**; `FAILS` counter; exit 0 iff 0; LIVE GATE where node is present. **`/bin/sh`-safe:** no `${PIPESTATUS[0]}` / `${VAR:0:12}` bash-isms (use `cut -c1-12`, capture exit codes on separate lines).

**Deterministic packaging:** `tar --sort=name --mtime='UTC 2020-01-01' --owner=0 --group=0 --numeric-owner -czf`. **Lint biters** (`ESLINT_STRICT=1 … --max-warnings=0`): three sonarjs rules (`cognitive-complexity ["warn",15]`, `no-duplicate-string` thr 3, `no-identical-functions`); **`slow-regex` is NOT enabled** (false-positive trap); STRICT adds `no-floating-promises`/`no-misused-promises`, `consistent-type-imports`, `no-unsafe-*`, `no-explicit-any`, `no-unnecessary-type-assertion`. **Substring trap:** never anchor a bare component name (`OverlayDispatcher` ⊂ `VideoOverlayDispatcher`).

---

## III. Current Monorepo State

Foundation solid. **Two content spines fully shipped** (T6 source-cards, T10/E6 code-block + CodeNarrator). One content workstream live (**T10 presentation**), one architecture program mostly built (**MS materializer split**), one in planning (**RT dual-renderer**).

### ✅ Shipped & working

* **Foundation + T1–T3, T5, T7, T8** as in prior revs (motion/CLI/tokens; chassis + `viz-discovery --audit`; **T2** 10 animated-text primitives in `@sa/render-remotion/viz`; furniture; T5 video-human overlays; **T7** typed-diagram framework + `staticHold` harness convention; **T8** matrix diagram `attention-pattern`).
* **T4 — KaTeX notation + term-binding (Things 1 & 3): SHIPPED and episode-native.** KaTeX renders math; **Thing 1** (shared `\term{}` colours) and **Thing 3** (ASR-aligned caption highlighting) are operational. **The `viz`/`viz/notation` primitives are shared across all formats — comic-episodes (flagship) AND HUD shorts.** KaTeX-in-comic-episodes cost many tarballs and is live; its one weakness is that **it has no fixture guarding it** (§V.7). *(Thing 2 — the Term-Binding limb that animates named diagram elements in sync with `\term{}` — is part of the T15 agent, not yet built.)*
* **T6 / Phase E.2 — overlays → Source-Card: FULLY SHIPPED & verify-full green.** `source-card` renders an authentic recreation of a medium (arXiv / X) from hand-authored YAML to a deterministic PNG via the `@sa/image` SSR→PNG path — no network, no keys. `paper-anchor` is now a thin `arxiv` preset; `sticker-image` stays for real images. Screenshot capture, arXiv DOM fragility, PDF-raster (Decision A / E251 / T6-10) all **retired**. Spine (IR event, `OverlayDispatcher` stable layer, sticker treatment, `public/anchors` symlink) preserved — only the PNG's content changed. Fixture: **903** `fixture-e2-paper-anchor` (now a source-card fixture; arxiv + x outlets + avatar).
* **T10 / Phase E.6 — code-block + CodeNarrator spine: SHIPPED & renders end-to-end** (fixture **904** `fixture-code-narrated`, a 137s 9×16 MP4). Shiki tokenizes in the compiler; two-pass `CodeNarrator` (`05.4-narrate-code`) generates didactic narration from the code; the Rime→Speechmatics tail word-times it; the dispatcher reveals at render time. JetBrains Mono NL shipped. Plus fixes: `phase-e6-emit-audiosource`, `phase-e6-render-bridge-assets`, `phase-e6-music-loop`.
* **MS / materializer split — the entire audio-timing chain is ported and live-green** (synth, align, extract-video-audio, retime, music-bed). §V.4.
* **Maintenance:** `convention-variant-coverage-invariant` shipped (`make verify-variant-coverage` in `verify-full`). `convention-scaffolding-generator` — grep the live Makefile to confirm.
* **Fixture corpus:** 900 captions, 901 furniture, 902 video-overlay, 903 source-card, 904 code-narrated. **Gaps: KaTeX/notation (T4), animated-text effects (T2), matrix diagram (T8) have no fixture** (§V.7).

### 🟡 In flight

* **T10 presentation (Wave 1 + Phase E7)** — the missing presentation layer (pacing, caption windowing, cross-scene continuity). §V.2–§V.3.
* **MS (`phase-ms-*`)** — splitting `@sa/episode-compiler` into pure compiler + `@sa/episode-materializer`. Audio chain done; `translate`, `resolve-overlays` (now unblocked, T6 shipped), the **MS-08 flip**, MS-09, optional MS-10 remain. §V.4.
* **RT (`phase-rt-*`)** — `@sa/scene` pure fold + Pixi real-time + headless export sink, eventually retire Remotion. Recon (RT-00) open. §V.5.

### 🛑 Locked terminology & binding as-built facts (do not re-derive)

* **`SCHEMA_VERSION` is contested across the in-flight programs — GREP GOVERNS.** Code-block thread reports **7** (5→6 code-block, 6→7 audioSource/code-narrator); materializer-split recon reads **5**; planning drafts said 2 and 4. **First action in any IR-touching cut: `grep SCHEMA_VERSION packages/episode-ir/src/constants.ts` on your branch; freeze that number across MS / RT / E6** (a bump invalidates the materializer's warm cache *and* every `@sa/scene` golden at once — §IX). Land-mine: a stale `minimal-ir.json` lagging the constant red-lit the episode-ir suite — suspect a stale fixture first on a literal-mismatch failure.
* **`StageEventSchema`** — flat `z.discriminatedUnion("kind", …)`, 16 members: `codeBlockVisual, overlayVisual, environment, camera, state, characterEntrance, characterExit, characterVariant, characterAction, characterPosition, frameCaption, locationCaption, overlayText, sfxTextVisual, splitScreen, bubble`. **`AudioEventSchema`** — 6 members: `voice, music, sfx, ambient, sfxTextAudio, hold`. `voice` carries `wordTimings: {word,startMs,endMs}[]` + `momentId` + `audioSource` (incl. `code-narrator`, `video`). **Flat arrays keyed by `kind`, not objects with sub-arrays** (the error the RT keystone made, §V.5).
* **`CompiledMoment`** carries `gridMode` (`default|3x2`), `act` (id minus `-NN`; `MOMENT_ID_PATTERN = /^[a-z]+(-[a-z]+)*-\d{2}$/`), `furniture[]`, `characters[]`, plus heavy nested schemas (`ResolvedVisual`, `ResolvedCharacter`, `CoverConfig`, `CtaConfig`, `DebugSummary`, `meta.pillar/cover/cta`) — dump these before building any full strict episode.
* **`overlayCacheKey(kind, source, mode) = sha256("${kind}|${source}|${mode ?? ""}")`**; placement excluded; `resolvedPath = "anchors/<cacheKey>.png"` (`$SA_MEDIA_ROOT`-relative). Source-cards hash *authored content* + a `CARD_STYLE_VERSION`. **Import the real key fn — never reimplement** (a drifted key burns API quota).
* **CHARACTER_IDS** = `mator, profrod, quackster, rod`. **CODE_BLOCK_LANGS** = ts, tsx, js, jsx, python, rust, go, bash, json, yaml, sql, diff. **FURNITURE_KINDS (6)** = whiteboard, terminal, dashboard, sticky-notes, framed-posters, plant; **FURNITURE_POSITIONS (9, 3×3)** = top-left/top/top-right/left/center/right/bottom-left/bottom/bottom-right (note: differs from character `POSITIONS`, which uses `-center` suffix variants); **SIZES** = sm/md/lg. profrod registers: `default, explainer, reveal, warm-cta, challenge` (declared keys); voiceId `walnut`. narrator-palette registers are `TODO-fill-after-audition` (narrator path E305 unusable until a human records it — never fabricate voiceIds).
* **Two-phase pipeline:** `source.md ──compile()(pure)──► IR ──materialize()(effectful)──► IR′ ──► renderers`. `compile()` (stages 01–05) emits IR with **empty** `wordTimings`; `runMaterializationStages` (`05.4-narrate-code → 05.5-translate → 05.65-extract-video-audio → 05.6-synth → 05.7-align → 05.8-retime → 05.9-music-bed`) runs after and **mutates** the IR in place. **The compiler cannot resolve anchors→ms; dispatchers do it at render time** (`wordTimings` ms are utterance-local → absolute = `voiceEvent.startMs + wordTimings[i].startMs`). *(`compile()` is not pure today — `loadAllCharacters`, music-bed I/O, source-card resolution; MS addresses this.)*
* **Render-time:** dispatchers in `packages/comic-episodes/src/dispatchers/`; `OverlayDispatcher` (stable layer `zIndex 70`) and `CodeBlockDispatcher` (`zIndex 72`) mount inside `SplitScreenDispatcher`, peers of `CaptionsDispatcher` (`80`). **`SplitScreenDispatcher` is a week-3 STUB** (panel/grid layout unconsumed). `MusicDispatcher` loops BGM. `placeBubble` (`packages/core/src/bubblePlacementUtils.ts`) takes an `otherBubbleRects` obstacle list.
* **Persistent, unrelated cross-repo red (OUT OF SCOPE — §VIII):** `@sa/studio` `AudioCache.evict` (Node-v24 timing), `@sa/voice` `voice-loader` resolution, preview/sa-agents "no test files."

---

## IV. The Tarball Roadmap

The T-roadmap (content/primitive features) and the two architecture programs (MS, RT) run in parallel.

| # | Phase / topic | Tarball prefix | Status |
|---|---|---|---|
| T4 | KaTeX notation + term-binding (Things 1 & 3) | `phase-*` | ✅ shipped (episode-native) — **needs a fixture** |
| T6 | Overlays → Source-Card | `phase-e2-*` | ✅ DONE — verify-full green |
| T10 | Code-block + CodeNarrator spine | `phase-e6-*` | ✅ spine shipped & renders |
| T10·W1 | Presentation: render completion | `phase-e6-*` (i–iii) | 🟡 LIVE / NEXT |
| E7 | Anchored-Element Pacing & Presentation | `phase-e7-*` (iv–vi) | 🟡 LIVE (after W1) |
| **MS** | Materializer split | `phase-ms-*` | 🟡 LIVE — audio chain done; translate + resolve-overlays + flip remain |
| **RT** | Real-time + export dual-renderer | `phase-rt-*` | 🟡 planning (RT-00 open) |
| **FX** | **Fixture coverage** (cross-cutting) | `fixture-*.md` + `phase-fx-*` | 🟡 **905/906 next** (§V.7) |
| T9 | `point-cloud-diagram` | `phase-e5-*` | ⬜ Pending |
| T11 | `sequence-diagram` | `phase-e6/7-*` | ⬜ Pending |
| T12 | `graph-diagram` (concept map) | `phase-e7-*` | ⬜ Pending |
| T13 | `probability-distribution` | `phase-e*` | ⬜ Pending |
| T14 | `compile-integration` | — | ⬜ Pending |
| T15 | Phase F — `paper-to-episode` agent | — | ⬜ Pending |
| T16 | `lint-modernize` (projectService) | — | ⬜ Pending (own branch; ts-eslint now 8.59.3) |

---

## V. Detailed specs for every workstream

### V.1 — T6 Source-Card (DONE)

Shipped SC-1…SC-5: `source-card` authoring member sub-shaped by `outlet`; `paper-anchor`→`arxiv` normalization; `arxiv` + `x` SSR sub-renderers in `@sa/image`; content-hash cacheKey + `CARD_STYLE_VERSION`; `02-validate` E253/E254; retired E251. Binding outcomes for downstream work: **card interiors use foreign-brand literal colours, never `var(--x)`** (CSS vars don't resolve in the SSR/Playwright path); the card is a compile-time React component in `@sa/image`, not a Remotion primitive (the renderer paints the finished PNG); `captureScreenshot`/`ScreenshotPort` is vestigial on the card route (matters to MS's `resolve-overlays` port, §V.4). Fixture **903** is the standing proof. Standing risk (operator-accepted): authored cards in a real outlet's format are a convincing-fake-quote generator — fine for first-party episodes.

### V.2 — T10 Wave 1 (closes the E6-9 acceptance)

| # | Tarball | Contents |
|---|---|---|
| i | `phase-e6-codeblock-reveal-allpresent` | **DECIDED, ready now.** Pure-core `codeBlockLayout.ts` `buildLineReveals` → every line present from `tMs ≥ 0`; narration drives `active`/`dimmed` only. No IR change. |
| ii | `phase-e6-paged-caption` | Paged speech bubble (one page ~2 lines / ~12 words, configurable; pages **replace**). Recon `BubbleRenderer` first. |
| iii | `phase-e6-anchor-layout` | Bound the panel to a frame fraction (narrow + tall, auto-fit, ~58%w/80%h); one `anchorPanelRect(...)` helper used by both `CodeBlockDispatcher` (place) and `BubbleDispatcher` (feed `placeBubble`'s obstacle list). |

Ship i → ii → iii (ii/iii coupled). Operator renders once after iii.

### V.3 — Phase E7: Anchored-Element Pacing & Presentation (Wave 2)

An **anchored element** (code block / source-card / equation / text box) is a visual the viewer studies while characters talk about it. Model: ride the `act` grouping — an **anchored group** = the moments of one act sharing one anchored element, declared once, with each member carrying its own scene dressing + narration slice; the renderer keeps **one persistent element instance** across the act. **Invariant: never re-mounted/re-popped/torn within a group.**

| # | Tarball | Contents |
|---|---|---|
| iv | `phase-e7-pacing-lint` | Compiler `pacingReport` + `make episode-lint`; warn-only past ~10–12s/dressing, hard-fail on ~45s monologues. |
| v | `phase-e7-auto-variety` | Deterministic, seeded + bounded visual variety on long moments; never touches the anchored element or caption; zero authoring. |
| vi | `phase-e7-anchored-group` | The continuity primitive; recon-gated on `act` derivation + whether `CodeBlockDispatcher`'s per-event `<Sequence>` can span an act without re-mounting. |

**Binding on every E7/W1 design:** presentation params (page size, line count, panel fractions, font targets) stay **render-config, never in the IR** — a future carousel renderer renders the same `moments` image-only, so the IR stays render-target-agnostic.

### V.4 — MS · Materializer Split (`phase-ms-*`) — IN FLIGHT

Split `@sa/episode-compiler` into a pure compiler + effectful `@sa/episode-materializer`. **The IR does not change** (no `SCHEMA_VERSION` bump — the safety case). Dependency direction: **materializer → compiler/episode-ir, never the reverse.**

**★ Build to the AS-BUILT contract, not the Rev 2/3 plan** (these override every Rev 1/2/3 draft): `MaterializeStage<TStats> { name; run(ep, ctx): Promise<TStats> }` — **mutates IR in place, returns stats; no `dependsOn`, no topo-sort, no `{episode,report}` wrapper.** `runStages(stages, …)` — fixed array order, sequential; `skip` = compose a shorter list. `MaterializeCtx { now?, allowPlaceholders?, cache?, charactersDir?, mediaRoot?, tts?, asr? }` — flat optional fields, no ports bundle/log; ports injected à la carte (synth/align read `ctx.tts`/`ctx.asr`; extract ships `createFfmpegExtractor()`; music-bed takes a `MusicLibrary` via a `createMusicBedStage(library)` factory). `CacheStore<V=Buffer> { has; get; set }`. Layout: `src/substrate/` + per-stage module dirs `src/{synth,align,extract,retime,music-bed}/`; **no `src/runtime/`, no `src/adapters/`, no `src/registry.ts`.** Deps `@sa/episode-ir`, `@sa/voice`, `@sa/studio` — **NOT `@sa/music`** (injected). Cache namespaces under `$SA_MEDIA_ROOT/.narrative-cache/` (preserve byte-for-byte): `translate` (`sha256(sourceText)`), `audio` (`computeAudioCacheKey`, **must keep sharing the `@sa/studio` `AudioCache`** so studio + batch stay one warm cache), `align` (`sha256(audioBytes)`), `video-audio` (`sha256(mp4Bytes)`), `anchors`.

**Done & live-green:** synth, align, extract-video-audio, retime (pure), music-bed (`phase-ms-05/06/07a…07k` + fixes; sandbox 83/83). **Remaining:** `translate` (VERIFY it isn't done — grep `src/`); `resolve-overlays` (unblocked by T6 — port the *current* source-card resolve, the screenshot/`ScreenshotPort` route is vestigial post-pivot; `@sa/image` export unverified); **MS-08 flip** (point `runMaterializationStages` at `runStages(ctx)`, retire inline `05.x`; **collision point with E6 — defer until E6 settles + fresh git + fresh IR dump**; cache-key preservation becomes a HARD gate proven by a warm-cache 0-API/0-ffmpeg re-materialize; `002` is cartoon-only so a **`video-human` fixture** is needed for the video-audio branch); MS-09 (move + migrate `apps/preview` — no re-export shim — + root-config `no-restricted-imports` boundary + register the materializer tsconfig in the root STRICT project array); optional MS-10 (immutable hand-off). **Disputed: `07-emit-actions-json`** (effectful CLI sidecar; Rev 2 rings it off, the barrel comment lists it as a move — ask the operator; recommend leave in compiler).

### V.5 — RT · Real-Time + Export Dual-Renderer (`phase-rt-*`) — PLANNING

**Goal.** Drive the same characters/worlds **in real time in the browser** (the "teaching tamagotchi" learning platform — the tamagotchis *are* our characters) *and* to mp4, from one IR, and unlock **GPU-native backgrounds** beyond the SVG/DOM ceiling. The IR is already renderer-agnostic (Remotion appears only in the render layer), so the question was never "Remotion vs WebGL" but "how many renderers do we drive from the IR, and what's the shared contract."

**The keystone is a pure fold `sceneAt(IR, t) → SceneGraph`** ("what is on screen right now") consumed identically by a real-time Pixi renderer and a headless export sink — the only difference is the driver loop (rAF wall-clock vs frame-stepped). The fold is pure (no `Date.now`, no unseeded random; time is the only dynamic input), which is what makes it golden-testable and deterministic export *possible*. **This is the macro version of T10's pure-core/Remotion-shell pattern** — `sceneAt(IR,t)→SceneGraph` is to the episode what `codeBlockLayout(content, tMs)→rows` is to the primitive; build RT to that seam.

**New packages:**
* **`@sa/scene`** — `sceneAt` + the `SceneGraph` vocabulary (camera, backgrounds, character nodes, caption nodes, **notation nodes**) + an **`IRAdapter` seam** (the ONLY file in the package that imports `@sa/episode-ir`; ~8 selectors so a `SCHEMA_VERSION` bump edits one small adapter, not the fold). Pure, no renderer.
* **`@sa/render-pixi`** — real-time PixiJS v8 (WebGL; WebGPU backend with WebGL fallback) walking a `SceneGraph` via rAF. Characters/bubbles/captions/UI are sprite-based (Pixi's wheelhouse); raw fragment shaders are reserved for **backgrounds only**.
* **`@sa/render-export`** — headless: same `SceneGraph` → frame grab → ffmpeg, in a stepped-deterministic mode (fixed `dt`, seeded PRNG).

**Sequence (real-time first, export later, retire last — so the new path earns its place on the capability Remotion can't provide before touching the working mp4 pipeline):** RT-00 recon → RT-01/02 `@sa/scene` + adapter against the real IR + golden fold tests → RT-03 **renderer-vocabulary module** (`Position+Size→Transform2D`, `CameraMove→{from,to}`, `Palette→params` — the maps that today live implicitly inside the Remotion components; extract them so all three renderers consume one source, the RT analog of MS's ports) → RT-04/05 Pixi skeleton + seedable background shaders → RT-06 lipsync + notation + the real-time loop (the tamagotchi experience) → RT-07 export sink (stepped-deterministic, multi-track audio mux) → RT-08 parity harness → RT-09 retire Remotion (last, gated on RT-08).

**★ KaTeX / notation is a first-class EPISODE concern (correcting the Rev 3 reconciliation).** The reconciliation note said "episodes carry no notation → drop `NotationNode`." **That is wrong.** `viz`/`viz/notation` (KaTeX) primitives are shared across **all** formats; comic-episodes is the flagship and renders KaTeX (it took many tarballs). So:
* **`@sa/scene`'s `SceneGraph` keeps `NotationNode`** and RT must fold notation for episodes.
* **RT-00 must pin how notation reaches the episode IR** — the reconciliation never found it because it looked only at the shorts pipeline. Grep `viz/notation`, the episode composition's notation/term mount, and how `\term{}`/math reaches `frameCaption`/`bubble`/`overlayText` vs a dedicated notation StageEvent or per-moment primitive. Notation likely arrives both inline (math/`\term{}` in caption/dialogue text) and via the `viz/notation` primitive; confirm the exact seam against live bytes before RT-02.
* **The export sink (RT-07) must rasterize KaTeX/`viz` to texture** (it's DOM today, screenshotted by Remotion); the real-time path may use an HTML overlay layer above the Pixi canvas for text/notation and only rasterize-to-texture for export (Decision F — but the question is now "how to render episode notation in Pixi," not "is notation a shorts thing").
* **The new 905 `fixture-notation-text-coverage` (§V.7) is RT's canonical notation fold fixture** as well as the regression proof for KaTeX-in-comic-episodes.

**Keystone corrections already pinned (reconciled against the real IR — bake into RT-02):**
* `stageTimeline`/`audioTimeline` are **flat discriminated-union arrays keyed by `kind`**, not objects with sub-arrays — the adapter filters by kind (`stage.filter(e => e.kind === "camera")`).
* **Lipsync source is `wordTimings`** (populated by `05.7-align`), **not visemes or amplitude** (neither exists). Mouth open inside a word, closed in gaps; periodic-flap fallback when `wordTimings` is empty.
* Paths: `ep.meta.totalDurationMs` (not `ep.durationMs`); seed = `hash(ep.meta.sourceHash)` (no `ep.seed`); reuse `ep.debug.characterLifelines` / `ep.debug.captionPlan` rather than re-folding events.
* The render layer is **two real packages** — `render-remotion` (shared primitives/viz/notation) + `comic-episodes` (composition) — name the right one per asset.

**All renderer decisions remain OPEN** (parity model: perceptual recommended, bit-parity across GPUs needs a pinned software rasterizer; Pixi v8 vs raw WebGL; WebGPU-via-Pixi backend; fold location; background statefulness: closed-form/seedable recommended so seek is stable). RT-00 must also pin the live `CameraDispatcher` magnitudes, the Position→pixel map, the background source internals, and confirm `SCHEMA_VERSION` by grep. **Costs to name up front:** rebuilding export orchestration that Remotion gives for free (ffmpeg mux, parallel frame render, **frame-exact multi-track audio sync** — audio drift is the classic failure), the notation/`viz` texture port, and the loss of the `__harness__` regression net (RT-08 must restore equivalent coverage before RT-09 deletes anything).

### V.6 — Diagram primitives (T9 / T11 / T12 / T13) and T14 / T15 / T16

**The diagram framework is DONE (T7) and has one worked primitive (T8).** T9/T11/T12/T13 are *"add a primitive to the existing framework,"* not *"build the framework."* **Grep T8's `attention-pattern` (matrix) as the canonical template before starting any new diagram.**

**The shared pattern every diagram primitive follows:**
* **`primitive + helper`** (the T8 convention). A *generic* primitive (`MatrixDiagram`, `PointCloudDiagram`, …) lives in `@sa/episode-visuals/src/diagrams/`; a *domain helper* (`attention()`, `embeddings()`, …) maps domain vocabulary onto the primitive's props. Authors call the helper, not the raw primitive.
* **Pure-core / Remotion-shell split** (§VI.2): a `<name>DiagramLayout.ts` core (zero `remotion`; `(props, tMs) → row/node states`) + a thin `<Name>Diagram.tsx` shell. The core is the golden-test surface and the RT reuse surface.
* **★ Named, addressable elements for term-binding (the reason diagrams must be native, not screenshots).** Every diagram element a caption might reference (a matrix cell, a point, a graph node, a sequence step, a distribution bar) must be **named and addressable** so the Term-Binding limb (Thing 2, T15) can emit a synchronous animation timeline that the T7 framework subscribes to — when a `\term{}` macro is spoken, its bound diagram element highlights. This is exactly why the T6 source-card policy bans screenshots for pedagogy: a screenshot can't participate in term-binding.
* **`staticHold` harness convention** (T7): a prop that renders a deterministic, non-animating first frame for `@sa/render-diagnostics` pixel-diffing. Never use negative-`startFrame` math.
* **Per-primitive deliverables (mirror the T8 / e6 incremental chain):** the generic primitive + the domain helper(s); `<name>.discovery.md` (4 H2s: *What it is / When to use / When not to use / Params + Composes with*); harness cases (incl. a `staticHold` neutral-hold case) registered in `__harness__/index.ts`; a `discovery.manifest.json` entry (the `diagrams/` subdir already carries its own manifest — add there, not the root); the IR/authoring seam (confirm against T7/T8 whether a diagram is authored as a per-moment field like `furniture:` with a `DiagramDispatcher`, or a `StageEvent` — **grep the live T8 wiring; do not assume**); and **a `fixture-diagram-<name>-coverage` episode** (§V.7 / §I.6).

**The four remaining diagram primitives (scopes unchanged):**
* **T9 `point-cloud-diagram`** (`phase-e5-*`) — 2D/3D dots, coloured clusters, optional cosine-similarity overlay between two **named** points. Use: RAG, embeddings, semantic-search foundation. Named elements: each point + each cluster.
* **T11 `sequence-diagram`** (`phase-e6/7-*`) — step-through with state highlighting. Use: LLM inference walkthroughs, agent decision loops, beam search, tool-calling traces. Named elements: each step. (Companion to T13.)
* **T12 `graph-diagram`** (concept map, `phase-e7-*`) — boxes-and-arrows for architecture. Use: memory layers, RAG pipelines, agent topology, function-calling chains. Named elements: each node + each edge.
* **T13 `probability-distribution`** (`phase-e*`) — animated bar chart. Use: next-token logits, sampling, temperature, top-k. Named elements: each bar. Companion to T11 (inference walkthrough + its output distribution).

**T14 `compile-integration`** — the consolidation phase, run after the primitives land. Scope: **consolidate the IR schema additions** that were stubbed/added incrementally across T5–T13 *plus the new surfaces* — `overlayVisual`/source-card, `codeBlockVisual`, `gridMode`, the `narrate` debug block, **all four+ diagram primitive types with their typed props**, and **term-binding event types** — into the unified strict `@sa/episode-ir` schema; **formalize the furniture-track dispatcher schema**; **expand the fixture corpus to one per major primitive** (this *formalizes* the §V.7 discipline's baselines — it does not replace the standing requirement to fixture as you go); **establish `@sa/render-diagnostics` capture/diff baselines** for each fixture. **Must coordinate with MS** — MS freezes/relocates the materialize stages; T14 consolidates the IR MS depends on, so sequence T14 after the MS-08 flip settles, and re-confirm the live schema (§IX). Acceptance: `make verify` green across all workspaces; every fixture renders byte-deterministically against the consolidated strict schema.

**T15 Phase F — `paper-to-episode` agent** (the Sovereign Agent that authors episodes). A manager agent with CLI-driven limbs built on `@sa/render-cli`: `QuackPaperFetch`, `LatexParser`, `PaperStructurizer`, `NarrativeMapper` (Hook → Pivot → Build → Edge → Payoff → Resolution), `DialogueGenerator`, `EquationExtractor` (inserts `\term{}` macros), `FigureTranslator`, `MomentComposer`, `EpisodeValidator`. The **Term-Binding limb (Thing 2)** implements synchronous diagram-element animation — it identifies which `\term{...}` macros in captions correspond to which **named elements** in the diagrams (§V.6 above) and emits the synchronous animation timeline the T7 framework subscribes to. The agent must additionally author the surfaces shipped since the original spec: **`code-narrated` moments, `source-card`s, and anchored groups** (§V.3). Acceptance: Rod feeds an arXiv ID + a Commander's Intent prompt, makes ~30 minutes of dialogue edits, and ships a 5-minute episode of Kurzgesagt-tier quality.

**T16 `lint-modernize`** (own branch; never bundled into feature work). Permanently fixes the TypeScript-ESLint OOM in `@sa/render-diagnostics`: `lint:ci` currently survives an eager-Program memory leak via `NODE_OPTIONS='--max-old-space-size=6144'` caused by `parserOptions.project: [array]`. Scope: (1) migrate the `eslint.config.mjs` STRICT block to `projectService: true` + `tsconfigRootDir: import.meta.dirname`; (2) audit/populate `allowDefaultProject` for files outside any workspace tsconfig; (3) revert the 6 GB heap bump; (4) add a CI guard preventing `NODE_OPTIONS=--max-old-space-size` from being reintroduced. **Bonus:** ts-eslint is now **8.59.3** (supports `projectService`), which also kills the cross-package `no-unsafe-assignment` false-positive class repo-wide (the `@sa/image` `.js`-barrel symptom).

### V.7 — Fixture Coverage (standing discipline + the current gap)

We ship a `fixture-*` coverage episode for every feature — it is the regression net, the living documentation, and (for RT) the fold input. **Convention** (read the five existing fixtures as the templates): `fixture-` slug prefix (filtered out of the marketing site); id in the **900 range**; comprehensive coverage of one feature surface **plus an empty/negative closer** (proves the dispatcher renders nothing when no event is active); prefer **`audio.kind: hold`** for zero-API byte-determinism, going live-API only when the feature *is* the audio path (902 video-overlay, 904 code-narrated do; 900/901/903 don't); a self-documenting prose header that becomes the canonical reference; baseline via `make fixture-capture episode=<slug>` and regression via `make fixture-diff`.

**Coverage matrix (current):**

| Feature | Fixture | id | Status |
|---|---|---|---|
| Captions (frame / location / overlay) | `fixture-captions-coverage` | 900 | ✅ |
| Furniture (6 kinds, 3×3 grid, seeds) | `fixture-furniture-coverage` | 901 | ✅ |
| Video-human overlay (T5) | `fixture-attention-video-overlay` | 902 | ✅ (live-API) |
| Source cards (T6: arxiv + x + avatar) | `fixture-e2-paper-anchor` | 903 | ✅ |
| CodeBlock + CodeNarrator (T10, every field) | `fixture-code-narrated` | 904 | ✅ (live-API) |
| **KaTeX notation + `\term{}` + term-binding (T4)** | **`fixture-notation-text-coverage`** | **905** | ⬜ **MISSING — build next** |
| **Animated-text effects (T2, 10 primitives)** | (folded into 905, or split → 906) | 905/906 | ⬜ **MISSING — build next** |
| Matrix diagram (T8) | `fixture-diagram-matrix-coverage` | 907 | ⬜ missing |
| Bubbles / camera moves / character variants / backgrounds | — (covered incidentally across 900–904) | — | ⚠️ partial — add coverage fixtures opportunistically |
| `video-human` materialize path (MS-08 gate) | small `video-human` fixture | — | ⬜ needed for MS-08 + RT lipsync (§V.4/§V.5) |
| T9/T11/T12/T13 diagrams | one `fixture-diagram-<name>-coverage` each | 908+ | ⬜ as each primitive lands |
| T10 presentation (Wave 1 / E7 anchored groups) | extend 904 / an anchored-group fixture | — | ⬜ as Wave 1/E7 land |

**★ Next fixture — 905 `fixture-notation-text-coverage` (priority; also the standing proof that KaTeX renders in comic-episodes).** It must exercise, each in its own beat, with an empty closer:
* **KaTeX math rendering in a comic-episode** — inline and display math (the surface that cost many tarballs and currently has *no* guard). Multiple equations across the beats.
* **`\term{}` shared colours (Thing 1)** — a caption/equation with `\term{}` macros, proving the shared `NOTATION_COLORS` binding.
* **ASR-aligned caption highlighting (Thing 3)** — **one `speech` beat** (live-API, like 904's manual path) where a spoken caption highlights word-by-word against Speechmatics timings. Keep this the *only* non-deterministic beat so the rest stays a zero-API byte-deterministic baseline.
* **The T2 animated-text primitives** — at least one beat per primitive (all 10 in `@sa/render-remotion/viz`), driven hold-audio for determinism. *If this makes the fixture unwieldy, split the animated-text beats into a separate **906 `fixture-text-effects-coverage`** — but KaTeX/notation/term-binding is the must-build-now half.*
* **Empty closer** — `audio.kind: hold`, no notation/text, dispatcher renders nothing.

Author it against the live `viz`/`viz/notation` authoring surface (grep how 900's captions and any existing `\term{}` usage are authored — do not assume the field shape; the compiler emits a clear diagnostic on a mismatch). The deliverable is the `.md` fixture under `content/episodes/`, run via `make fixture-capture episode=fixture-notation-text-coverage`, with the baseline committed. It hands RT (§V.5) a concrete notation fixture to fold and gives T4 the regression net it never had.

---

## VI. Cross-cutting architecture principles (binding on all new work)

1. **`@sa/render-remotion` is the rendering substrate; `@sa/episode-visuals` holds unique pedagogical assets.** New episode-grade primitives go in `episode-visuals`, never `render-remotion/viz`. No broad migration of existing primitives. **`viz`/`viz/notation` primitives are shared across all formats** (comic-episodes flagship + HUD shorts) — a primitive built once is available everywhere.
2. **Pure-core / shell split at every scale.** A primitive = pure `<name>Layout.ts` core (zero `remotion`; `(content, tMs, fps) → description`) + thin Remotion shell. The whole *episode* gets the same seam in RT: `sceneAt(IR, t) → SceneGraph` (pure) + per-renderer driver. The pure core is the golden-test surface and the Pixi/export reuse surface.
3. **Heavy deps are compile-time only, reached via injected ports.** Shiki, Playwright/`@sa/image`, Nebius/Rime/Speechmatics never enter a renderer or a stage's import graph; the only IR importer in RT is `@sa/scene/adapt`. MS's à-la-carte ports + `CacheStore` and RT's `IRAdapter` seam are one instinct: when `SCHEMA_VERSION` moves, edit one small adapter, not the fold.
4. **The IR is render-target-agnostic — but notation IS in it.** No resolved ms, no video-specific presentation, no panel fractions in the IR (carousel + dual-renderer depend on this). Reach for a *new* IR field only after proving the adapter/dispatcher can't derive it: seed = `hash(sourceHash)`, mouth = `wordTimings`. **Notation/KaTeX, by contrast, is already an episode concern present in the IR/render path** — RT folds it from wherever it lives (RT-00 pins where), it is not droppable.
5. **One pipeline, two operations.** `compile()` (pure) → IR → `materialize()` (effectful) → IR′ → renderers. MS refactors the `materialize` arrow; RT adds renderers off `IR′` (reads materialized IR′, never runs the materializer). They touch no common file and parallelize — *if* the schema is frozen (§IX).
6. **Native primitives so pedagogy can participate in term-binding.** Anything explaining a concept (equations, diagrams, code) must be a native primitive with **named addressable elements**, never a screenshot — that's what lets `\term{}` macros bind to and animate the right element (Thing 2). This is the load-bearing reason behind the source-card policy and the diagram-element naming requirement (§V.6).
7. **Every feature ships a fixture** (§I.6 / §V.7).

---

## VII. Open decisions & future initiatives

**T10 / E7:** anchored-group authoring shape; equation/text-box as anchored elements; pacing thresholds; caption page-size default; pass-2 narration whole-sequence vs per-beat; `normalize-stickers` (decision, not a build); beat→line accuracy in `05.4-narrate-code`; narrator audition (human task — never fabricate voiceIds).

**MS:** Decision A (music-bed location — recommend a materializer stage so `compile()` becomes pure); Decision B (in-place vs immutable hand-off — gates MS-10); Decision C (boundary enforcement — recommend root-config `no-restricted-imports` + verify grep); Decision F (compiler-half proof artifact — recommend regenerate the `002` golden and deep-equality-assert, since the committed `expected-ir/002-loops-forever.json` is a stale orphan predating `rod`→`profrod` and T5); the `07-emit-actions-json` scope dispute; `@sa/image captureScreenshot` export (grep before `resolve-overlays`); dump the heavy nested schemas before MS-08.

**RT:** parity model (recommend perceptual; bit-parity needs a pinned software rasterizer); Pixi v8 vs raw WebGL (recommend Pixi for sprites/UI, raw shaders for backgrounds only); WebGPU-via-Pixi backend; real-time-first sequencing; **how to render episode KaTeX/notation in Pixi** (HTML overlay in real-time vs rasterize-to-texture for export — this is the live form of the corrected notation question, §V.5); background statefulness (recommend closed-form/seedable). **RT-00 must pin: the notation→episode-IR seam, the live `CameraDispatcher` magnitudes, the Position→pixel map, background internals, and `SCHEMA_VERSION` by grep.**

**Fixtures:** build **905** next (KaTeX/notation/term-binding + text effects); decide whether to split the T2 text effects into **906**; the `video-human` materialize fixture is needed for both MS-08 and RT lipsync — author it once and share.

---

## VIII. Operator environment quirks (learned the hard way)

* **Node v24.14.1 / npm 10.2.3** vs `engines` ≥22 / ≥10.9 — likely cause of the `@sa/studio` `AudioCache.evict` flakiness. **Persistent unrelated cross-repo red is OUT OF SCOPE** (studio evict; `@sa/voice` voice-loader resolution; preview/sa-agents "no test files"). Do NOT fix; do NOT claim the gate is green when the log shows `make: *** Error 2`.
* **The repo reformats applied files** (Prettier hook) — replace gates need a FROM-set or marker-append (§II).
* **`find` is aliased to `fd`** — use `/usr/bin/find`. **Compound shell blocks** with stray text silently no-op (run `git log`/`git status`/`grep -c . .sa-applied-tarballs.log` as separate pastes). **`set -u` + one-line `local a=… b=…`** trips "unbound variable" (split lines). **`make … | grep` under `pipefail`** masks a passing grep when make exits non-zero (capture to a var first). **`/bin/sh`** chokes on bash-isms.
* **Two checkouts** (`/Users/rodrivera/repos/…`, `/Volumes/RodStorage/…`); `$SA_MEDIA_ROOT` = `/Users/rodrivera/Documents/SA_Media`; repo-root sentinel `content-collections.ts`; only SVGs in the monorepo. Setup steps that aren't bugs: `make image-playwright-install` (SSR/capture); `@sa/image` keeping its `package.json` `main`+`exports`; `make link-media` (bridges `public/anchors`); `make normalize-avatars` (X source-card avatars under `$SA_MEDIA_ROOT/avatars/`). Sweep stray `.bak`, never commit. Recon-to-`/tmp`, paste inline **and** upload, sanity-check freshness.
* **First moves for a fresh session:** read §I + the relevant §V; `git log --oneline -15`, `git status`, `grep -c . .sa-applied-tarballs.log` (separate pastes); **`grep SCHEMA_VERSION packages/episode-ir/src/constants.ts`** and treat it authoritative; pick up the live front (T10 Wave 1; the next MS stage — `translate` then `resolve-overlays`; or fixture **905**); for any cut near the phase-e6 hot zone re-`git`-check first; build to the as-built MS contract; prove red→green in the sandbox; ship one tarball; await `verify-full`.

---

## IX. Cross-program coordination (MS × RT × E6 × T14 — read before any IR-touching cut)

The in-flight programs share exactly one resource — the IR schema + its version — and that is the only place they can hurt each other.

1. **Single schema owner; schema frozen for the duration.** No `SCHEMA_VERSION` bump without sign-off: a bump invalidates the materializer's warm cache *and* every `@sa/scene` golden at once. **Grep `constants.ts` on the live branch and freeze that number** (docs disagree 5 vs 7). If MS and E6 sit on different branches with different schema versions, that reconciliation is a coordination task — surface it before either flips. T14 is the eventual *consolidator* of all IR additions, so it inherits this freeze and runs after MS-08 settles.
2. **"Can the adapter/dispatcher compute it?" before "add an IR field"** (seed, mouth derivable; notation already present — fold it, don't re-add it).
3. **`@sa/scene` reads materialized `IR′`, never runs the materializer.**
4. **MS-08 (flip) is the collision point with E6.** `05.4-narrate-code` and `resolve-code-blocks` are E6's hot edit zone and not in MS's original stage list — defer the flip until E6 settles + a fresh git check + a fresh full IR re-dump.
5. **The `002` reference fixture/golden is MS's;** RT commits its own materialized `IR′` fixture if it needs one. `002` is cartoon-only — the shared `video-human` fixture proves the `video-audio` path for both MS-08 and RT lipsync.
6. **Names stay split** (`phase-ms-*` / `phase-rt-*` / `phase-e*` / `fixture-*`, mutually non-prefixing).

*End — Rev 24. Single source of truth; supersedes all prior master, T6, T10, and Phase-R documents. Two lines to internalize: grep `SCHEMA_VERSION` and freeze it across MS/RT/E6/T14; and KaTeX/notation is a first-class episode primitive — RT folds it, and 905 is the fixture that finally guards it.*
