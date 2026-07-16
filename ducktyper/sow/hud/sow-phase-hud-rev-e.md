# SOW — Phase HUD · hud-sm-shorts: Consolidate, Finish, Elevate — Rev E

**Status:** 🟢 ACTIVE. All recon returned (five HUD-0 blocks + §II.c cut-1 bytes + `content-collections.ts` v3.2 full bytes). HUD-1 is fully pinned and cuttable. The elevation arc carries one trimmed recon block (§II.d) that can run any time before HUD-6.
**Rev D delta:** pipeline-convergence analysis (§0.b); HUD-9 redefined to **materializer adoption**; HUD-5 reuses the cc `LivingBackgroundVariantEnum`; HUD-8b re-anchored on the live `jobs` collection; future **Phase HUD-M** (templates compile to moments) sketched and deferred.
**Rev E delta:** adds §0.c — how hud relates to the in-planning **Phase LS** (LLM-as-Language-Server / intent authoring): hud is mapped onto LS's own vocabulary (the format schemas *are* a frozen Tier-1/2 vocabulary; the templates *are* the cinematographer), the correct future plug-in seam is pinned (**LLM → frozen frontmatter, never LLM → IR**), a **Phase HUD-LS** sketch joins HUD-M in the deferred-futures section, and one new live coordination point (`content-collections.ts` shared with LS Decision B) is logged. Nothing in the ledger changes; LS does not exist yet and this SOW builds none of it.
**Scope:** `@sa/hud-sm-shorts`, `@sa/render-remotion`, `@sa/episode-visuals` (consumer + one small kinetics addition), `@sa/atmospherics` (read-only), `@sa/voice` + `@sa/image` (read-mostly, recon-gated touchpoints), `content-collections.ts`, Makefile/verify glue. **Out of scope:** comic-episodes/comic-slides/animated-comic source, the episode IR/compiler/materializer (Phase MS untouched; only shared artifact is `make verify-full` + the one-live-tarball rule).
**Repo:** `sovereignagents-platform`, branch `feat/54-arxiv`. zod 4.x, Node ≥22, npm workspaces. Operator = riverar.
**Doctrine:** Rev 22 §I–II verbatim — grep first, live bytes win, one idempotent `.tar.gz` at a time (`install.sh`/`verify.sh` + `payload/lib/apply_*.py` stdlib scripts, count==1 anchors, POST-sentinel idempotency, sandbox-proven before packaging). Where this doc disagrees with the live repo, **the live repo wins.**

---

## 0. Spirit and problem statement

**What hud-sm-shorts is for:** generating, *fast*, little branded animations that enrich a social post — a news announcement, a JD, a tip of the day, a shoutout — from a markdown file and a `make` command. Templates exist so every post shares one brand and style; the shell exists so every format reads as "Sovereign Agents command center" at a glance.

**The bar this SOW sets:** *"Is this a video you would share with a friend about a JD that might be relevant for them?"* Every elevation cut is judged against that, per format.

**Doctrine for existing code (Rev C reframe):** apparent dead code is read first as an *unfinished intention*, and the recon proves this reading right —

| "Dead" artifact | What it actually is | Disposition |
|---|---|---|
| `FORMAT_MOTION` (zero consumers) | An **unimplemented design spec**: its own header assigns each format a kinetic signature (impact/wipe/drift/rise/blur) and decrees "all bullet lists platform-wide upgrade to blur-stagger." Templates honor it *manually* today (ToolOfTheDay hand-picks `useImpact`, CommunityDigest `useDrift`, …) but nothing reads the table. | **Finish it** (HUD-6): a dispatching hook so the table drives the templates — and any *future* template gets its signature for free. |
| `matorVariant`/`hideWatermark` props + `MatorWatermark` (declared, passed, never mounted) | A **half-built watermark system**: ToolOfTheDay already passes `hideWatermark={isHeroScene}` and a pose into `VideoShell`; the component, the props, the schema field (`schemas/index.ts:21`) all exist — only the mounting was never written. Watermarks are a general brand concern (animated-comic, office-hours-scenes will want one too). | **Finish it** (HUD-4): generic `BrandWatermark` in render-remotion; hud's shell mounts it honoring the already-wired props. |
| `DailyPost.tsx` + `DailyPost.schema.ts` | The **v0 generic template** the format-specific ones superseded — but "generic announcement" is a use case the product explicitly wants. | **Retire-on-replace** (HUD-8a): an `announcement` format ships, *then* the v0 chain is deleted in the same cut. |
| `data/posts.ts` (zero importers) | A **typed, zod-validated content accessor** — a good idea duplicating what `render/extract-post.mjs` does untyped. | **Fold the idea in** (HUD-8a): `extract-post.mjs` gains schema validation (fail loud before render); `posts.ts` then retires. |
| `rime-voices.ts` "maps hud-sm-shorts-format IDs to Rime voices"; `voice/scripts/generate.mjs` already reads `allDailyPosts`; `SafeAudio` on render-remotion's barrel | A **planned voiceover pipeline**, plumbing built on three sides, never connected to the compositions. | **Connect it** (HUD-9, recon-gated). |
| Living backgrounds, T2 primitives, furniture, codeblocks (built for comics, unused by hud) | The shared vocabulary the elevation arc adopts. | HUD-5/HUD-7. |

What *is* genuinely inert gets removed (tokens.dead/, the orphan katex dep, committed `.bak` files, stale tsconfig mappings) — hygiene, not amputation.

## 0.b Pipeline convergence — does hud join the episode-compiler?

The operator's framing: *"if this is a comic story or just a job announcement, it shouldn't make much difference."* Against the live `content-collections.ts` v3.2, the convergence is further along than either product admits:

- `VideoBase.bgm` uses the **same `BgmTrackEnum`** the moment pipeline's music system consumes (`ambient_data`/`retro_curious`/`tense_investigation`); `audioMood` shadows `MusicMoodEnum`'s role; every post carries a `## Voiceover` section the dailyPosts transform surfaces — **and the hud renderer consumes none of the three.** The audio convergence has been authored into every daily post since the schema was written.
- The moment `textLayout` union's nine kinds (`tagline`, `badge-row`, `key-value-grid`, `bullet-reveal`, `value-counter`, `quote-pull`, `code-snippet`, `location-card`, `numbered-list`) **are** the T2 primitives the elevation arc composes — same components, reached through `@sa/episode-visuals` from both sides.
- The cc notation comment explicitly tracks "the daily-post NotationBlockSchemaCC (hud concept videos)" as the moment-side schema's sibling.

**Four-layer decomposition** (the layers do not unify equally):

| Layer | Episodes | Hud | Verdict |
|---|---|---|---|
| Authoring | choreographed moments — per-beat positions, cameras, backgrounds, IDs | data-only frontmatter; **the template owns the choreography once** | This difference *is* hud's value. The "very fast" bar is met because authoring is data-entry; a JD as hand-choreographed moments is ~10× the authoring cost. Do not unify. |
| Validation | cc build-time zod | cc build-time zod | Already unified. |
| Materialization (TTS, ASR align, music bed, retime) | `@sa/episode-materializer` — MS-08, shipped, cached, tested | nothing, despite authored `bgm`/`audioMood`/Voiceover | **Unify now** — this is HUD-9 (redefined below). The materializer stages are format-agnostic by design; hud's inputs already exist in every post. |
| Composition/render | dispatcher stack, scene/character world, single ratio, **audio-driven durations** | templates + VideoShell chrome, **three ratios**, content-computed durations (deterministic, zero-API) | Unifiable later with real open problems — Phase HUD-M, prototyped, not assumed. |

**The three options:**

- **C1 — materializer adoption (chosen, = HUD-9).** Hud gains audio by consuming the materializer's synth-or-cache / align / music-bed stages, fed by the post's existing Voiceover section + `bgm`. No compiler, no IR, no authoring change; durations stay content-computed (VO is mixed to fit, not the other way round — a social short must not balloon because the TTS spoke slowly; truncation/fit policy is a cut-time decision with the operator).
- **C2 — templates compile to moments (future Phase HUD-M).** Each hud format becomes a pure function `props → Moment[]` — the same pattern as the `attention()` helper ("the build-time tool that PRODUCES these props"). Data-only authoring preserved; rendering converges on the dispatcher stack. **Open problems logged for the prototype, not hand-waved:** (a) the IR must stay free of hud-format vocabulary — the clean shape is hud's *composition* consuming IR while mounting its own shell chrome, not a `chrome` concept inside the IR; (b) a moment hosts **one** `textLayout` (Sidebar excepted), while a hud scene stacks label + heading + bullets + counter — needs an array seam or sidebar-style grouping; (c) three aspect ratios vs single-ratio 3×3 choreography; (d) audio-driven vs content-computed durations. Prototype with `announcement` (simplest format) after this SOW closes; promote only if the prototype's render quality and authoring speed both hold.
- **C3 — author daily posts as raw moments. Rejected:** kills the daily-cadence economics that justify hud's existence.

**Why Arc 1 is invariant:** every option — including full unification — requires the format vocabulary out of render-remotion and a single `VideoFormat` union first. Nothing in this SOW is wasted under any C-path.

## 0.c Phase LS on the radar — hud in the intent-authoring picture

Phase LS (LLM-as-Language-Server, separate track, **planned, not yet built**) moves episode authoring from hand-choreographed moments toward raw markdown narration: an LLM suggests intent tags at authoring time, a human Tab-accepts, the accepted tags freeze as source, and a deterministic compiler lowers frozen intent to staging. Its hard invariant (LS §7): *the LLM is never in `compile()`; the frozen `.md` is the only input; same frozen source → byte-identical output.*

**Hud, translated into LS's own vocabulary, turns out to be LS-shaped already:**

| LS concept | Hud's existing equivalent |
|---|---|
| Frozen, closed Tier-1/2 intent vocabulary (`@sa/intent` registry, single-owner, sign-off to extend) | The `DailyVideoSchema` discriminated union: `format` is a piece-level Tier-1 label; `tagline`/`bullets`/`whyItMatters`/`items` are labeled beats; `background`/`matorVariant`/`bgm` are Tier-2 presentation intent. Typed, zod-frozen, cc-validated, extended only by a deliberate cut (HUD-8). |
| The deterministic cinematographer (label → idiom lowering; deferred downstream by LS) | The format templates. A template is a pure function from labeled intent to staging — and hud already obeys Tier-3 discipline: authors never write sizes/positions/durations; the template + registry compute them. |
| The labeling burden that historically killed rule-based staging | Never existed for hud: the format schema *is* the labels, supplied as data. |
| The gold set LS-00 must hand-construct | **Already exists and grows daily:** every shipped post is a (body narration → frozen frontmatter) pair. Hud ships with labeled eval data for free. |
| What's missing | Only the **suggestion shell**: today the author hand-writes the structured frontmatter. |

**The plug-in seam, pinned now (the one place a future implementer could go wrong):** when LS lands, hud plugs in at the *authoring* seam — the LLMaLS proposes the `video:` frontmatter block (or, post-HUD-M, the moment-macro props) from a plain-prose draft, Tab-accept freezes it, and everything downstream (cc validation → template or macro → materializer → render) stays byte-deterministic. **The LLM must not emit IR directly for hud**, even though "feed the materializer" sounds like a shortcut — that skips the frozen-source seam, makes the video depend on a model run, kills the auditable diff and the byte-identical re-render, and violates LS's own D-2/D-7. LLM → frozen frontmatter is the move; it is the exact analog of LS's tags-frozen-into-`.md`, at a coarser grain.

**Consequences for this SOW (all cost-free, no LS machinery built here):**

1. **HUD-8's design is already LS-ready.** "A new format = one schema + one template + table rows" means each format ships as a self-describing (vocabulary entry, lowering) pair — precisely the constrained classification target a `SuggestionProvider` needs. Discipline to hold: schema fields keep crisp, documented semantics and bounded shapes (the `.max()` constraints even bound the LLM's extraction), and templates remain pure functions of validated props — never interpreting free text at render time.
2. **Hud is the cheapest first customer for the LS engine** (classify 1-of-9 + extract bounded fields, pre-existing gold set, no per-beat tagging) — a fact for the LS track's sequencing, recorded here so neither SOW duplicates the insight.
3. **One new live coordination point:** LS Decision B may add frontmatter syntax handling around `content-collections.ts`; HUD-5/8/9 edit the `dailyPosts`/`VideoBase` region of the same file. Different regions, same file — the one-live-tarball rule and full-line anchors cover it, but both phases' cut READMEs must name the other (added to §VIII). LS otherwise touches `episode-compiler` stages hud never touches; zero other overlap.
4. **Phase HUD-LS** joins HUD-M in the deferred-futures section below — sketched so the radar entry has a shape, gated on LS-07 (the engine) existing.





**The architectural wrong stays wrong and is fixed first:** render-remotion (generic substrate) carries hud's format vocabulary (`formatAccents`/`formatLabels`/`VideoFormat` in `tokens.ts`, `FORMAT_MOTION`/`FORMAT_STATUS`, `VideoShell.tsx` — whose own stale header literally names its destination: `// path: packages/hud-sm-shorts/src/brand/VideoShell.tsx`) plus a reverse `@sa/hud-sm-shorts/schemas` tsconfig mapping. Repatriation (HUD-1) is the prerequisite for everything above: you cannot grow the format vocabulary (new formats, presets, motion table) while it lives in the substrate.

**Target end-state:**

```
@sa/hud-sm-shorts            DIRECTOR — exclusive owner of the hud format concept
  src/brand/                   formatTokens (VideoFormat, accents, labels, bg presets),
                               motionSignatures (FORMAT_MOTION/STATUS), VideoShell (chrome
                               incl. watermark + living-background layers)
  src/schemas/                 format schemas (discriminated union; + announcement,
                               job-spotlight, shoutout after HUD-8)
  src/templates/               nine templates composing episode-visuals primitives
  src/registry + root          Composition registration + duration model
  src/render/                  CLI orchestration; extract-post validates via schemas
        │
        ├── @sa/episode-visuals   /infographics /kinetics (+useMotionSignature) /notation
        │                         /codeblocks (opt-in, QuickTip)
        ├── @sa/render-remotion   FORMAT-AGNOSTIC: tokens, Grid/Radar, Static* adapters,
        │                         characters, BrandWatermark (new, generic), SafeAudio,
        │                         livingBackgrounds shim, variant guards
        └── remotion              composition registration only
```

**Render-delta contract:** HUD-1…3 byte-identical (operator pixel-diffs against the baseline). HUD-4…9 intentionally change pixels/audio, each behind its own per-format eyeball gate against the bar above.

---

## I. Tarball ledger

**Arc 1 — Consolidate** (byte-identical; strict order)

| # | Tarball | Theme | Gate |
|---|---|---|---|
| HUD-0 | — | Recon + baseline capture | ✅ returned (§II) |
| HUD-1 | `phase-hud-format-repatriation` | VideoShell + formatTokens + motionSignatures into `hud/src/brand/`; sever reverse dep; unify ConceptOfTheDay ACCENT | verify-full + per-format render diff == clean |
| HUD-2 | `phase-hud-shim-retire` | Direct kinetics/infographics imports; delete `sceneHooks.ts`/`utils.ts`; slim `scenes.tsx` to the hud trio | same |
| HUD-3 | `phase-hud-hygiene` | tokens.dead/, katex dep, stale headers + stale index dependency-table, hud+render-remotion `.bak` sweep, stale `@sa/hud-sm-shorts/schemas` tsconfig mappings (comic-slides/comic-episodes; apps/preview pending operator confirm), registry imports `VideoFormat` from brand (kills the twin union) | verify-full + negative greps + render diff |

**Arc 2 — Finish & Elevate** (visual/audio deltas; each eyeball-gated; all depend on HUD-1, otherwise independent unless noted)

| # | Tarball | Theme | Finishes |
|---|---|---|---|
| HUD-4 | `phase-hud-watermark` | Generic `BrandWatermark` in render-remotion; hud shell mounts it honoring `hideWatermark`/`matorVariant` (already passed) | the half-built watermark |
| HUD-5 | `phase-hud-living-backgrounds` | Opt-in seeded living-background layer below grid/radar; per-format presets; schema + cc mirror | unused atmospherics adoption |
| HUD-6 | `phase-hud-motion-signatures` | `useMotionSignature` in kinetics; templates read `FORMAT_MOTION` instead of hand-picking hooks; bullet blur-stagger audit | the FORMAT_MOTION spec |
| HUD-7 | `phase-hud-template-primitives` (7a/7b if large) | T2 primitive adoption where 1:1 (Tagline, BadgeRow, KeyValueGrid, LocationCard); QuickTip `CodeBlock` option | shared-vocabulary adoption |
| HUD-8a | `phase-hud-format-announcement` | New `announcement` format; extract-post gains zod validation; retires DailyPost chain + posts.ts | the v0 template + typed accessor, properly |
| HUD-8b | `phase-hud-format-job-spotlight` | New `job-spotlight` format — the bar-setter (Tagline role hero, LocationCard company/location, KeyValueGrid comp/seniority, BadgeRow stack, BulletList "why it's cool", CTA) | the stated JD use case |
| HUD-8c | `phase-hud-format-shoutout` | New `shoutout` format (handle hero, PullQuote, AnimatedCounter stats, MatorHero `celebrating`) | the stated shoutout use case |
| HUD-9 | `phase-hud-audio` | Materialize VO (Voiceover section) + bgm via `@sa/episode-materializer` stages; mount via `SafeAudio` | the authored-but-unconsumed `bgm`/`audioMood`/Voiceover trio (§0.b C1) |

**Arc 3 — Guard**

| # | Tarball | Theme |
|---|---|---|
| HUD-10 | `phase-hud-boundary-guards` | ESLint `no-restricted-imports` + permanent verify negatives, frozen *after* the format vocabulary stops moving |

One tarball at a time, each green before the next. Ordering: 1→2→3 strict; 4–7 in any order after 3 (recommended as numbered — watermark is smallest and warms up the visual-gate workflow); 8a→8b→8c after 7 (they compose the adopted primitives); 9 after 8a (shares the schema-edit pattern); 10 last. Phase-MS coordination unchanged: zero shared files; never overlap with an applied-but-unverified MS tarball.

---

## II. Recon ledger — all returned

**HUD-0 blocks 1–5** (`/tmp/hud_recon_{vocab,imports,dead,content,visuals}.txt`) and the **§II.c cut-1 byte capture** (`/tmp/hud_recon_cut1.txt`) are in hand. Standing results:

- **Option A confirmed** — zero format-vocab consumers outside hud + render-remotion.
- **Twin `VideoFormat` confirmed** — render-remotion `tokens.ts:33` *and* a structurally identical local in hud `registry.ts` (no cross-import). HUD-3 unifies.
- **`FORMAT_MOTION` consumers == 0**; manual per-template hook picks confirmed: ToolOfTheDay `useImpact`, FeatureUpdate `useImpact,useWipe`, CommunityDigest `useDrift`, ArticleSpotlight `useStagger,useRise`, QuickTip `useBlurIn`, **ConceptOfTheDay `useImpact`** (the table says `blur` — see §VII.9).
- **Watermark wiring confirmed half-built** — props declared (`VideoShell.tsx:34–35`), never destructured (`:185–192` destructures only `format, series, children, aspectRatio`); passes live at `ToolOfTheDay.tsx:46–47`; `MatorWatermark` defined `scenes.tsx:45`, zero mounts; schema field live at `schemas/index.ts:21`.
- **Living-background path pinned** — `render-remotion/src/index.ts:71` `export * from "./livingBackgrounds"`; `@sa/atmospherics` already in render-remotion deps *and* hud's tsconfig paths (`:21–22`) + webpack aliases (`remotion.config.ts:41`). Adapter: `LivingBackgroundRemotion` / `renderLivingBackground(variant, seed, palette, speedSeed)`.
- **cc mirror confirmed** — `content-collections.ts:385` `video: DailyVideoSchema`; HUD-5/8/9 schema fields land in both places.
- **Stale schemas mappings** — comic-slides + comic-episodes + apps/preview tsconfigs map `@sa/hud-sm-shorts/schemas`; **zero** imports in any of their `src/` trees. HUD-3 removes the comic two; apps/preview held for operator confirm (its consumption may sit outside `src/`).
- **`.bak` reality** — repo-wide there are ~67 committed `.bak` files (clearly accumulated tarball residue). **HUD scope sweeps only the seven in hud + render-remotion** (`registry.ts.bak`, `schemas/index.ts.bak`, `ConceptOfTheDay.tsx.bak`, `TemplateRouter.tsx.bak`, `VideoShell.tsx.bak`, `motionSignatures.ts.bak`, `tokens.ts.bak`). A repo-wide `make clean-baks` chore is recommended to the operator as a separate, non-HUD task. Until swept, **every verify grep excludes `*.bak`** (`--include='*.ts' --include='*.tsx'` style), because the .baks contain the full old vocabulary.
- **katex** — sole reference `render-remotion/package.json:35`. **tokens.dead/** — zero inbound refs.
- Full bytes of `VideoShell.tsx`, `motionSignatures.ts`, `tokens.ts`, `index.ts`, `tsconfig.json`, the ConceptOfTheDay ACCENT lines, and every HUD-2 shim import site are captured in `/tmp/hud_recon_cut1.txt` — HUD-1 and HUD-2 anchors are pinned from these.

### §II.d — Elevation recon (one paste; gates HUD-6…9; run any time before HUD-6)

*(Trimmed in Rev D: the jobs-collection schema, `DailyVideoSchema`, and the living-background enum are now pinned from the full `content-collections.ts` v3.2 bytes.)*

```sh
{
echo "=== registry + router + root + schemas + scenes: full bytes (HUD-6/7/8 anchors) ==="
for f in packages/hud-sm-shorts/src/registry.ts packages/hud-sm-shorts/src/templates/TemplateRouter.tsx packages/hud-sm-shorts/src/root.tsx packages/hud-sm-shorts/src/schemas/index.ts packages/hud-sm-shorts/src/templates/shared/scenes.tsx; do echo "----- $f -----"; cat "$f"; done
echo "=== thumbnail design registry (new formats need a design mapping) ==="
cat packages/image/src/covers/videoCover/pickDesign.ts packages/image/src/covers/videoCover/designs/metadata.ts
echo "=== voice pipeline surface (HUD-9): rime map + generate flow ==="
cat packages/voice/src/registries/rime-voices.ts
sed -n '1,140p' packages/voice/src/scripts/generate.mjs
echo "=== materializer public surface (HUD-9 C1: which stages are importable) ==="
grep -n "export" packages/episode-materializer/src/index.ts
/usr/bin/find packages/episode-materializer/src -maxdepth 2 -name "*.ts" -not -name "*.bak"
echo "=== where does voice/materializer audio land + does anything mount audio today ==="
grep -rn "SafeAudio\|staticFile\|\.mp3\|\.wav\|audioUrl\|SA_MEDIA_ROOT" packages/hud-sm-shorts/src packages/voice/src/scripts --include='*.ts' --include='*.tsx' --include='*.mjs' | head -40
echo "=== BulletList stagger style (HUD-6 blur-stagger audit) ==="
grep -n "useStagger\|useStaggerBlur\|useBlurIn" packages/episode-visuals/src/infographics/primitives.tsx | head -20
echo "=== motion hook signatures (HUD-6 dispatcher design) ==="
sed -n '1,200p' packages/episode-visuals/src/kinetics/motionHooks.ts
echo "=== CodeBlock surface (HUD-7 QuickTip option) ==="
grep -n "export" packages/episode-visuals/src/codeblocks/index.ts
} > /tmp/hud_recon_elevate.txt 2>&1
```

---

## III. HUD-1 — `phase-hud-format-repatriation` (pinned; ready to cut)

Everything hud-format-specific leaves render-remotion and lands in `packages/hud-sm-shorts/src/brand/`.

**New files (`payload/files/`):**
- `src/brand/formatTokens.ts` — `formatAccents` + `VideoFormat` + `formatLabels` lifted verbatim from `tokens.ts:22–45` (section "Per-format accent assignments" through the `formatLabels` close), with `import { colors } from "@sa/render-remotion";`. Sentinel `HUD_FORMAT_TOKENS_v1` in the header.
- `src/brand/motionSignatures.ts` — file lifted verbatim; only the `import type { VideoFormat } from "./tokens"` line becomes `from "./formatTokens"`; the stale `// path:` header corrected to its new truth.
- `src/brand/VideoShell.tsx` — lifted verbatim with import surgery **only** (every line below is pinned from the cut-1 bytes):
  - `import { colors, gradients, formatAccents, formatLabels } from "./tokens";` → `import { colors, gradients } from "@sa/render-remotion";` + `import { formatAccents, formatLabels } from "./formatTokens";`
  - `import { fonts } from "@sa/brand/fonts";` → `import { fonts } from "@sa/render-remotion";` (tokens.ts re-exports `colors, fonts` from `@sa/brand` — no new `@sa/brand` edge for hud)
  - `import type { VideoFormat } from "./tokens";` → `from "./formatTokens"`
  - `import { RemotionGrid } from "./RemotionGrid";` / `import { RemotionRadar } from "./RemotionRadar";` / the three-name `from "./adapters"` block → all `from "@sa/render-remotion"` (all on its barrel)
  - `import { FORMAT_STATUS } from "./motionSignatures";` → unchanged (moves alongside)
  - `import type { MatorVariant } from "@sa/assets/characters/MatorTypes";` → unchanged (hud aliases `@sa/assets` in tsconfig `:17–18` + webpack `:39`)
  - Component name `VideoShell` and the `AspectRatio` export kept (§VII.5 default) — template edits stay import-line-only. The dead `matorVariant`/`hideWatermark` props move verbatim (HUD-4 brings them to life; nothing is stripped).

**Modified files (one `apply_*.py` per file, full-line count==1 anchors):**
- `render-remotion/src/tokens.ts` — delete lines from `// ── Per-format accent assignments ─` through the `formatLabels` record's closing `};` (bounded below by the `// ── Gradients ─` section comment). **Also** reword the gradients comment `// Used in VideoShell backgrounds. Light/warm, not dark.` → `// Used by director shells as the base background. Light/warm, not dark.` — otherwise the §X `VideoShell==0` grep fails on a comment.
- `render-remotion/src/index.ts` — remove the Shell section (`export { VideoShell } …` + `export type { AspectRatio } …` + its comment) and the Motion-signatures section (`export * from "./motionSignatures"` + comment); fix the stale header: line 3 claims "the only package in the monorepo that imports Remotion" and the dependency table at lines 9–10 still lists hud by its role — reword to name directors generically.
- Delete `render-remotion/src/VideoShell.tsx`, `src/motionSignatures.ts`, **and their committed `.bak` twins + `tokens.ts.bak`** (PRE-anchor grep proving identity before `rm`; the `.bak`s contain the full vocabulary and would defeat the POST greps).
- `render-remotion/tsconfig.json` — remove the `"@sa/hud-sm-shorts/schemas"` path line (the reverse dep dies).
- Template import surgery (anchors are the exact lines from recon 2):
  - 5 templates: `import { VideoShell } from "@sa/render-remotion";` → `from "../brand/VideoShell"`; and where present, the trailing `, formatAccents` leaves the `colors, fonts` line into `import { formatAccents } from "../brand/formatTokens";`
  - `ToolOfTheDay.tsx` additionally keeps `StaticBlueprintNodes` from `@sa/render-remotion` (line 11, untouched).
  - `ConceptOfTheDay.tsx`: line 57 `const ACCENT = "#1E5A6F";` → `const ACCENT = formatAccents["concept-of-the-day"];` + new `import { formatAccents } from "../brand/formatTokens";`; the now-false comment around line 26 (explaining the hardcode) is corrected. The hex literal's single source of truth is now `formatTokens.ts`.
  - `scenes.tsx`: untouched in this cut (imports `RemotionMator`, `colors, fonts` from the barrel — all still exported).

**Sentinels / POST:** `HUD_FORMAT_TOKENS_v1` present; `grep -rc "formatAccents" packages/render-remotion/src --include='*.ts' --include='*.tsx'` == 0; exactly one `export const VideoShell` repo-wide.

**Acceptance:** workspace typecheck + `lint:ci` + `make verify-full`; six-format re-render diffs clean against baseline; `remotion compositions` lists the same 18 comps.

---

## IV. HUD-2 — `phase-hud-shim-retire`

All anchors pinned from the cut-1 shim-site grep:

- `sceneHooks` re-imports → `@sa/episode-visuals/kinetics`, per file: ConceptOfTheDay `{ useSceneFrame, useImpact }` (:48), ArticleSpotlight `{ useSceneFrame, useStagger, useRise }` (:23), FeatureUpdate `{ useSceneFrame, useImpact, useWipe }` (:18), QuickTip `{ useSceneFrame, useBlurIn }` (:30), ToolOfTheDay `{ useSceneFrame, useImpact }` (:20), CommunityDigest `{ useSceneFrame, useDrift }` (:14). (No template imports `./shared/utils` directly — it forwarded `buildTypeTimings` for `scenes.tsx`-era code; confirm zero remaining importers at cut, then delete.)
- Primitive names imported via the multi-line `from "./shared/scenes"` blocks (closing lines :47/:21/:17/:28/:19 and CommunityDigest's single line :13) split: primitives → `@sa/episode-visuals/infographics` (keeping original PascalCase names — barrel exports both); `CtaScene`/`MatorHero`/`MatorWatermark` keep coming from `./shared/scenes`. The apply scripts anchor on each file's **full multi-line import block** (exact bytes captured at cut-time sandbox from the live files).
- `scenes.tsx` drops both re-export blocks → only the hud trio remains; `sceneHooks.ts` + `utils.ts` deleted.

**POST:** `find …/templates/shared -name 'sceneHooks.ts' | wc -l` == 0; `grep -rc 'from "./shared/sceneHooks"' …/src --include='*.tsx' --include='*.ts'` == 0. Byte-identical render diff.

---

## V. HUD-3 — `phase-hud-hygiene`

Pure removals of confirmed-inert matter + two unifications. **Not** in this cut (moved to Arc 2 per the Rev C doctrine): DailyPost chain, posts.ts, watermark props, FORMAT_MOTION.

1. Delete `render-remotion/src/tokens.dead/`; drop `"katex"` from `render-remotion/package.json` (sole ref; README flags the required `npm install`).
2. Fix remaining stale `// path:` headers and the index header dependency table (whatever HUD-1 didn't already own).
3. `.bak` sweep — the four hud files (`registry.ts.bak`, `schemas/index.ts.bak`, `ConceptOfTheDay.tsx.bak`, `TemplateRouter.tsx.bak`); render-remotion's were swept in HUD-1. README recommends the repo-wide `make clean-baks` chore separately.
4. Remove the dead `@sa/hud-sm-shorts/schemas` path mappings from `comic-slides/tsconfig.json:23` and `comic-episodes/tsconfig.json:23` (zero src consumers). `apps/preview` mapping: removed only if the operator confirms (§VII.11).
5. **Unify the twin union:** hud `registry.ts` drops its local `VideoFormat` and imports it from `./brand/formatTokens` — one definition repo-wide, and HUD-8's new formats then extend a single union.

**POST:** negative greps (`katex` in render-remotion == 0; `tokens.dead` find == 0; `*.bak` count in hud + render-remotion == 0). Byte-identical render diff.

---

## VI. Arc 2 — Finish & Elevate

### HUD-4 — `phase-hud-watermark` (finish the watermark)

- **New** `render-remotion/src/BrandWatermark.tsx` (+ barrel export): generic, format-agnostic — props `{ character?: "mator" | "rod" | "quackster"; variant?: string; label?: string; corner?: "br"|"bl"|"tr"|"tl"; opacity?: number; size?: number; fadeInFrames?: number }`; composes the existing `RemotionMator/Rod/Quackster` + a small wordmark in `fonts.display`. Lives in render-remotion because the characters live there and it is brand chrome any director (animated-comic, office-hours-scenes) can adopt — explicitly **not** a hud-vocabulary regression; no format knowledge inside.
- hud `VideoShell` finally destructures `matorVariant` + `hideWatermark` and mounts `BrandWatermark` as layer L12 (above content, below the status ticker), `character="mator"`, `variant={matorVariant ?? "searching"}`, hidden while `hideWatermark`. ToolOfTheDay's existing passes (`:46–47`) go live with zero call-site changes; the other five templates add the same one-line pass of `props.matorVariant` (schema field `:21` already exists).
- hud's local `MatorWatermark` in `scenes.tsx` becomes a deprecated thin wrapper for one cut, then is deleted in HUD-7's sweep (or immediately if the eyeball prefers — settled at cut).
- Default **on** for all formats (brand consistency is the point of a watermark); per-post opt-out via `hideWatermark`-style frontmatter is §VII.8.

**Acceptance:** gates; per-format eyeball — watermark legible but unobtrusive at 9×16/1×1/16×9; hero scenes of ToolOfTheDay confirm the hide behaviour.

### HUD-5 — `phase-hud-living-backgrounds`

As specified in Rev B, now fully unblocked: `VideoShell` gains `background?: { variant: LivingBackgroundVariant; seed: number; opacity?: number }`, mounting `LivingBackgroundRemotion` (import from `@sa/render-remotion` — barrel line :71 confirmed) **below** the grid/radar stack; absent → byte-identical. `BaseVideoSchema` + the cc `VideoBase` gain the same optional in the same cut. **Enum discipline (Rev D):** the variant enum is **not redefined** — hud reuses the kebab-case vocabulary already pinned in cc's `LivingBackgroundVariantEnum` (`starfield`, `orbital-cluster`, `diamond-wave-lattice`, `boomerang-field`, `gradient-atmosphere`, `orbiting-satellites`, `infinity-dance`, `drift-field`, `marble-atmosphere`); the cc-side field references that existing const, and the hud-side zod mirrors the same literals (drift between the two is a verify grep). Optional `palette?: PaletteEnum` rides along, matching the protocol `coverBackground` shape — one authoring vocabulary across products. Per-format presets in `formatTokens.ts` (e.g. concept-of-the-day → `gradient-atmosphere`, community-digest → `drift-field`); authoring shape per §VII.4. Opacity ceiling ≤0.15 for hud (text-dense frames — note protocols run 0.3–0.55 over sparse scenes; hud's ceiling is deliberately lower); deterministic by seed.

**Acceptance:** gates; per format one render without (pixel-identical) + one with (legibility eyeball).

### HUD-6 — `phase-hud-motion-signatures` (finish the spec)

- `@sa/episode-visuals/kinetics` gains `MotionSignature` (type moves there — it is format-neutral motion vocabulary) and `useMotionSignature(sig, opts)`. **Rules-of-hooks constraint pinned now:** the dispatcher must not conditionally call hooks; it calls the underlying springs unconditionally (or computes all five styles) and returns the selected style. Exact shape designed against the live `motionHooks.ts` signatures from §II.d.
- hud `brand/motionSignatures.ts` keeps `FORMAT_MOTION: Record<VideoFormat, MotionSignature>` (the *mapping* is hud vocabulary; the *signatures* are shared).
- Templates' hero elements switch from hand-picked hooks to `useMotionSignature(FORMAT_MOTION[format])`. Five formats render identically (manual picks already match the table). **ConceptOfTheDay is the exception:** the table decrees `blur`, the template hand-picked `impact` — honoring the spec changes its hero motion (§VII.9; default: honor the spec, eyeball decides).
- Audit the spec's second clause: confirm `BulletList` staggering already uses blur-stagger (`useStaggerBlur`) — §II.d grep; no-op if done, one primitive-level fix in episode-visuals if not.

**Acceptance:** gates; renders identical for five formats (diff), ConceptOfTheDay eyeballed.

### HUD-7 — `phase-hud-template-primitives` (7a/7b if the proof grows)

The Rev B 1:1 table stands: ToolOfTheDay hero/tagline → `Tagline` (gradient-clip caveat — adopt for the tagline line only if the hero's `background-clip` can't pass through), FeatureUpdate version chip → `BadgeRow` single filled badge, ArticleSpotlight byline → `LocationCard` `minimal` only if the eyeball wins, CommunityDigest/QuickTip/ConceptOfTheDay otherwise unchanged. **Addition:** QuickTip code tips may adopt `@sa/episode-visuals/codeblocks` `CodeBlock` in place of `TerminalCard` where the tip is syntax-heavy — opt-in per post, eyeball-gated (§II.d pins the surface). Before/after stills per adoption in the sandbox proof.

### HUD-8 — new formats, one tarball each (the use cases the product was built for)

Shared mechanics per format (this is why HUD-1/3 had to land first — one file each): schema in the `VideoPropsSchema` discriminated union; `TemplateRouter` arm; `registry.ts` `FORMATS` row + duration model; `formatTokens.ts` accent + label rows (each claims an unclaimed brand color); `brand/motionSignatures.ts` `FORMAT_MOTION` + `FORMAT_STATUS` rows (the HUD-6 hook then animates it for free); `content-collections.ts` mirror; thumbnail design mapping in `@sa/image` `pickVideoDesign` (§II.d pins the registry; fallback design acceptable for v1); `rime-voices.ts` row if HUD-9 has landed. The shell, watermark, backgrounds, and motion all come from the brand dir — **a new format is now ~6 small table rows + one template + one schema.** That is the consolidation paying rent.

- **8a `announcement`** — generic news/announcement (SectionHeading + Tagline + BulletList/PullQuote + CtaScene). Same cut: `extract-post.mjs` gains zod validation against the union (posts.ts's good idea, finished — fail loud before a render burns minutes); then `DailyPost.tsx` + `DailyPost.schema.ts` + `data/posts.ts` retire, replaced not amputated. POST: `DailyPost` grep across packages+apps == 0.
- **8b `job-spotlight`** — the bar-setter. Beats: role-title hero (`Tagline`, impact), company + location + type (`LocationCard` — its natural home at last), salary/seniority/remote (`KeyValueGrid`), stack (`BadgeRow`), three "why it's cool" bullets (`BulletList` blur-stagger), CTA from `applyUrl`. **Content source (Rev D, schema now in hand):** the live `jobs` collection already carries everything factual — `title`, `company`, `location`, `type: Remote|Hybrid|On-site`, `salary?`, `tags`, `applyUrl`, `companyLogo?` — so the default flips to **reference, don't duplicate**: the post authors `video: { format: job-spotlight, jobSlug, hook, whyCool: [...] }` and `extract-post.mjs` joins the job's facts (it already imports the cc bundle) with the post's editorial spin; inline-override fields allowed for one-off externals. §VII.7 records the flip; pure-inline remains the fallback if the operator prefers decoupling.
- **8c `shoutout`** — community spotlight: handle/name hero, contribution (`PullQuote`), stats (`AnimatedCounter`), `MatorHero` `celebrating` close. The warmest format; lean into the character.

Each ships with one authored sample post under `content/daily-posts/` so the operator's acceptance render is a real artifact they could post.

### HUD-9 — `phase-hud-audio` (C1: adopt the materializer)

Finishes the three-sided authored-but-unconsumed intention: every post already carries `bgm` (the materializer's own `BgmTrackEnum`), `audioMood`, and a `## Voiceover` section that cc surfaces (`voiceover` on the doc). Rev D redefines this cut from "wire @sa/voice by hand" to **consume the shipped MS-08 machinery**:

- **Materialize:** a thin hud-side driver (in `src/render/`, beside `extract-post.mjs`) feeds the post's `voiceover` text through the materializer's synth-or-cache stage (Rime voice chosen via `rime-voices.ts`'s existing hud-format mapping; `audioMood` as the register hint) and lays the `bgm` track via the music-bed stage. Output lands under `$SA_MEDIA_ROOT` per the materializer's existing cache conventions — content-addressed, paid once, cached forever, matching the episode pipeline byte-for-byte in behaviour.
- **Mount:** `TemplateRouter` (or the shell) mounts `SafeAudio` with the resolved VO + bgm when present; graceful no-op when absent. Social autoplay is muted — kinetic text stays the primary channel; audio is the share-with-sound upgrade.
- **Duration policy (pinned now):** hud durations stay content-computed (`computeVideoDuration`) — the VO is mixed *to fit* (trim/fade), never the driver of composition length; a daily short must not balloon because TTS spoke slowly. If the Voiceover script chronically overruns a format's duration, that's an authoring-guidance note in the cut README, not a timing-model change. (ASR word-alignment for caption sync is explicitly *out* of this cut — it belongs to the HUD-M prototype where audio-driven timing is on the table.)
- §II.d gates the exact import surface (what `episode-materializer/src/index.ts` exports, where audio lands, whether `voice/scripts/generate.mjs` already produces per-post files this cut merely mounts).

**Acceptance:** gates; one post rendered silent (byte-identical to HUD-8 baseline) + one with VO+bgm (operator listen: levels, no clipping, bgm ducked under VO per the music-bed stage's existing behaviour).

### Phase HUD-M (future — sketched, deferred, not in this SOW's ledger)

The C2 prototype: one format (`announcement`) implemented as a **moment macro** — a pure `props → Moment[]` function rendered through the episode dispatcher stack, judged against the same share-with-a-friend bar and against HUD-8a's template rendering of identical props. Gate questions it must answer before any further format migrates: shell chrome without polluting the IR (hud composition mounts its own shell over IR-driven content); the one-`textLayout`-per-moment stacking gap; three aspect ratios; authoring speed parity. Promotion or abandonment is a new SOW; this one's deliverables are complete without it.

### Phase HUD-LS (future — sketched, deferred; gated on Phase LS shipping its engine)

The §0.c authoring seam, made concrete: the author drops a plain-prose draft into `content/daily-posts/` ("new release!", "cool job of the day", a few bullets); a hud-side use of `@sa/narrative-author`'s `SuggestionProvider` engine (LS-07 — **not** a hud reimplementation) classifies the format and extracts the `video:` frontmatter block as a suggestion; Tab-accept freezes it; the existing deterministic pipeline takes over. The format zod schemas serve as the constrained vocabulary (their field docs as the `whenToApply` rubric); the corpus of shipped posts is the eval gold set; the eval is LS-10's harness pointed at hud's pairs. Hard rules inherited from LS doctrine: suggestion-only, never silent-write; the LLM proposes frontmatter, never IR, never rendered output. **Orthogonal to and composable with HUD-M:** prose → [LS shell] → frozen props → [template *or* moment macro] → materializer → render. Nothing in this SOW blocks or presupposes it; HUD-8's schema discipline (§0.c.1) is the only forward investment, and it costs nothing.

---

## VII. Decisions

1. ~~Option A vs B~~ **RESOLVED: A** (recon 1).
2. ~~DailyPost delete vs keep~~ **RESOLVED (Rev C): retire-on-replace in HUD-8a** — the announcement format supersedes it; extract-post inherits posts.ts's validation idea.
3. HUD-7 ambition: minimal 1:1 (default) vs full redesign (separate SOW).
4. HUD-5 authoring shape: explicit `{variant, seed}` + `preset: true` shorthand (default both).
5. Shell naming: keep `VideoShell` (default).
6. HUD-10 boundary spec sign-off (§IX below).
7. ~~**HUD-8b content source.**~~ **RESOLVED (Rev D): reference the `jobs` collection by `jobSlug`** with editorial fields + inline overrides in the post (schema in hand; extract-post already imports the cc bundle). Operator may veto back to pure-inline.
8. **HUD-4 watermark default:** on for all formats with per-post opt-out (default) vs opt-in.
9. **ConceptOfTheDay motion:** honor the FORMAT_MOTION spec (`blur`, default — it was the design intent) vs keep the hand-picked `impact` and amend the table.
10. **HUD-9 fit policy:** VO trimmed/faded to the content-computed duration (default) vs per-format max-duration stretch allowance. (The mount-vs-generate split is now recon-mechanical, not a decision — §II.d answers it.)
11. **apps/preview** `@sa/hud-sm-shorts/schemas` mapping: confirm dead before HUD-3 removes it (zero `src/` consumers found; may be consumed elsewhere).
12. **Repo-wide `.bak` chore:** operator to schedule `make clean-baks` outside Phase HUD (67 files across 14 packages).
13. **Convergence path (§0.b):** C1 now (default, = HUD-9) + HUD-M prototype afterwards vs jumping straight to C2 for the new HUD-8 formats. Recommendation: C1 + prototype — the moment macro's open problems (chrome-in-IR, textLayout stacking, ratios, duration model) are cheaper to discover on one format than three.
14. **HUD-LS seam sign-off (§0.c, no work in this SOW):** confirm the principle that hud's future LS plug-in is **LLM → frozen frontmatter** (suggestion-only, Tab-accept), never LLM → IR / LLM → render inputs — so the LS track designs its hud touchpoint against the right seam from day one. Recommendation: sign it now; it is a doctrine statement, not a build commitment.

---

## VIII. Risks & gotchas (binding)

- **Substring traps, updated:** `VideoFormat` twin dies in HUD-3 (registry unification) — until then, full-line anchors only. `VideoShell` appears in a **tokens.ts comment** (gradients section) — HUD-1 rewords it or the global grep can never reach 0. The seven `.bak` files contain the entire old vocabulary — every grep `--include`-filters until they're swept.
- **Per-file anchors:** the six templates' import lines are pinned (recon 2) but the *multi-line* `./shared/scenes` blocks must be captured live in the HUD-2 sandbox before anchoring.
- **Rules of hooks (HUD-6):** `useMotionSignature` must call hooks unconditionally; design the dispatcher against the live hook signatures, not from memory.
- **Schema growth (HUD-8):** the discriminated union, registry `FORMATS`, `FORMAT_MOTION/STATUS/accents/labels` records are all `Record<VideoFormat, …>` — adding a format that misses one record is a **compile error by construction** after HUD-3's unification; the apply scripts still verify each table gained exactly one row.
- **Webpack/tsconfig duality**, lint biters on relocated files (cognitive-complexity 15, no-duplicate-string 3), `fonts` provenance (no direct `@sa/brand` edge in hud; verify grep == 0), deterministic tar flags, `.bak`-once, `--check` dry-runs, indentation-robust JSON edits — all per Rev 22 §II, unchanged from Rev B.
- **Byte-identity is the net for Arc 1 only.** Arc 2 deltas are intentional and individually eyeball-gated against the §0 bar; any *unintended* delta (e.g. HUD-5 with `background` absent) is a defect.
- **Thumbnail/voice/materializer coupling (HUD-8/9):** `@sa/image`, `@sa/voice`, and the materializer key off format IDs and post shapes — new formats must not crash any of them on unknown IDs (fallback paths verified per cut), and HUD-9 consumes the materializer's **public** surface only (no reaching into stage internals; if the needed stage isn't exported, the export is a one-line materializer-side edit coordinated with Phase MS, not a private import).
- **Enum drift (HUD-5):** the living-background variant vocabulary now exists in three places (atmospherics source of truth, cc `LivingBackgroundVariantEnum`, hud's new mirror) — the HUD-5 verify adds a drift grep asserting the literal sets match; HUD-M would collapse this, until then the grep guards it.
- **Phase LS coordination (§0.c.3):** `content-collections.ts` is the one file both phases may edit (LS Decision B vs HUD-5/8/9's `dailyPosts`/`VideoBase` region). Different regions, but: full-line count==1 anchors as always, never run a HUD cc-touching cut while an LS tarball is applied-but-unverified (and vice versa), and each phase's cut README names the other. No other file overlaps — LS lives in `episode-compiler` stages + new `@sa/intent`/`@sa/narrative-author` packages hud never imports. Conversely, **nothing in Phase HUD may import `@sa/narrative-author` or any model SDK** — hud's render path inherits the same LLM-quarantine doctrine; the HUD-10 boundary lint adds this to hud's restricted-imports list so the guarantee is structural before HUD-LS ever lands.

---

## IX. HUD-10 — boundary guards (frozen last)

ESLint `no-restricted-imports`: (a) `render-remotion/src/**` may not import `@sa/hud-sm-shorts/**` or `@sa/episode-visuals/**`; (b) `hud-sm-shorts/src/**` may not import `@sa/brand` directly, may not define motion hooks or format-neutral primitives outside `src/brand/` (negative grep on `export function use[A-Z]`, exact form at cut — `useMotionSignature` lives in kinetics, not hud, by then), and **may not import `@sa/narrative-author` or any model SDK** (the §0.c LLM-quarantine, structural before HUD-LS exists — the render path must never depend on a model). Permanent verify negatives: `formatAccents|FORMAT_STATUS|VideoShell` count in `render-remotion/src` == 0; `hud-sm-shorts` reference count in render-remotion == 0; `.bak` count in both packages == 0. `BrandWatermark` is explicitly legal in render-remotion (generic brand chrome, no format knowledge) — the guard's README says so to pre-empt future "cleanup."

---

## X. Global acceptance (Phase HUD done means)

1. render-remotion is format-agnostic: the §IX negatives all read 0; one `VideoShell` definition repo-wide, in hud.
2. hud's `templates/shared/` holds only hud-specific scene components; all motion + primitives come from `@sa/episode-visuals/*`, substrate from `@sa/render-remotion`, nothing else cross-package beyond `@sa/assets` types and `remotion`.
3. The unfinished intentions are finished: watermark mounted and honoring its props; `FORMAT_MOTION` drives template motion through `useMotionSignature`; living backgrounds opt-in per post (one variant vocabulary, drift-guarded); `bgm`/`audioMood`/Voiceover materialized and mounted via the shared materializer; extract-post validates.
4. **Nine** formats render (six legacy byte-faithful through Arc 1 + announcement, job-spotlight, shoutout), each passing the operator's share-with-a-friend eyeball, each with a working thumbnail and optional VO+bgm; job-spotlight pulls live facts from the `jobs` collection.
5. `make verify-full` green throughout; HUD-10 guards wired so neither the coupling nor the half-finished state can silently return.

*End — Phase HUD Rev E. Consolidate, finish, elevate; converge where the economics allow, and keep every model behind the frozen-source seam; live bytes win.*
