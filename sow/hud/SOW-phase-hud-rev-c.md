# SOW — Phase HUD · hud-sm-shorts: Consolidate, Finish, Elevate — Rev C

**Status:** 🟢 ACTIVE. All recon returned (five HUD-0 blocks + the §II.c cut-1 byte capture). HUD-1 is fully pinned and cuttable. The elevation arc (HUD-6+) carries one further recon block (§II.d) that can run any time before HUD-6.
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
| HUD-9 | `phase-hud-voiceover` | Connect @sa/voice VO output to compositions via SafeAudio; optional `audio?` schema field | the planned voice pipeline (recon-gated) |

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

```sh
{
echo "=== registry + router + root + schemas: full bytes (HUD-8 anchors) ==="
for f in packages/hud-sm-shorts/src/registry.ts packages/hud-sm-shorts/src/templates/TemplateRouter.tsx packages/hud-sm-shorts/src/root.tsx packages/hud-sm-shorts/src/schemas/index.ts packages/hud-sm-shorts/src/templates/shared/scenes.tsx; do echo "----- $f -----"; cat "$f"; done
echo "=== jobs collection schema (HUD-8b content source) ==="
sed -n '/const jobs = defineCollection/,/^});/p' content-collections.ts
echo "=== DailyVideoSchema + dailyPosts schema region (HUD-5/8/9 cc anchors) ==="
sed -n '300,400p' content-collections.ts
echo "=== thumbnail design registry (new formats need a design mapping) ==="
cat packages/image/src/covers/videoCover/pickDesign.ts packages/image/src/covers/videoCover/designs/metadata.ts
echo "=== voice pipeline surface (HUD-9) ==="
cat packages/voice/src/registries/rime-voices.ts
sed -n '1,120p' packages/voice/src/scripts/generate.mjs
echo "=== where does voice output land + does anything mount audio today ==="
grep -rn "SafeAudio\|staticFile\|\.mp3\|\.wav\|audioUrl" packages/hud-sm-shorts/src packages/voice/src/scripts --include='*.ts' --include='*.tsx' --include='*.mjs' | head -40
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

As specified in Rev B, now fully unblocked: `VideoShell` gains `background?: { variant: LivingBackgroundVariant; seed: number; opacity?: number }`, mounting `LivingBackgroundRemotion` (import from `@sa/render-remotion` — barrel line :71 confirmed) **below** the grid/radar stack; absent → byte-identical. `BaseVideoSchema` + the `content-collections.ts` `DailyVideoSchema` (:385 region) gain the same optional in the same cut. Per-format presets land in `formatTokens.ts` (e.g. concept-of-the-day → `GradientAtmosphere`, community-digest → `DriftField`); authoring shape per §VII.4 (default: explicit `{variant, seed}` *and* `preset: true` shorthand). Opacity ceiling ≤0.15; deterministic by seed.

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
- **8b `job-spotlight`** — the bar-setter. Beats: role-title hero (`Tagline`, impact), company + location (`LocationCard` — its natural home at last), comp/seniority/remote (`KeyValueGrid`), stack (`BadgeRow`), three "why it's cool" bullets (`BulletList` blur-stagger), CTA with link callout. Content source decision §VII.7: authored daily-post frontmatter (default — keeps the one pipeline) vs. pulling from the live `jobs` collection (richer, but couples hud to a second collection; §II.d returns its schema either way).
- **8c `shoutout`** — community spotlight: handle/name hero, contribution (`PullQuote`), stats (`AnimatedCounter`), `MatorHero` `celebrating` close. The warmest format; lean into the character.

Each ships with one authored sample post under `content/daily-posts/` so the operator's acceptance render is a real artifact they could post.

### HUD-9 — `phase-hud-voiceover` (recon-gated)

§II.d determines how much already exists: `generate.mjs` reads `allDailyPosts` and `rime-voices.ts` maps hud formats to voices — if voice already emits per-post audio files, this cut is *only* the missing mount: `BaseVideoSchema` + cc gain `audio?: { voiceover?: boolean }`; `TemplateRouter` (or the shell) mounts `SafeAudio` with the resolved file when present and the file exists (graceful absent-file behaviour — social autoplay is muted, kinetic text stays the primary channel; VO is the share-with-sound upgrade). If voice does not yet emit per-post audio, the generation half is scoped *into* `@sa/voice` (where it belongs) as its own slice, and hud only ever mounts. Determinism: audio file content-addressed or date-keyed per the live voice conventions.

---

## VII. Decisions

1. ~~Option A vs B~~ **RESOLVED: A** (recon 1).
2. ~~DailyPost delete vs keep~~ **RESOLVED (Rev C): retire-on-replace in HUD-8a** — the announcement format supersedes it; extract-post inherits posts.ts's validation idea.
3. HUD-7 ambition: minimal 1:1 (default) vs full redesign (separate SOW).
4. HUD-5 authoring shape: explicit `{variant, seed}` + `preset: true` shorthand (default both).
5. Shell naming: keep `VideoShell` (default).
6. HUD-10 boundary spec sign-off (§IX below).
7. **HUD-8b content source:** daily-post frontmatter (default) vs the `jobs` collection.
8. **HUD-4 watermark default:** on for all formats with per-post opt-out (default) vs opt-in.
9. **ConceptOfTheDay motion:** honor the FORMAT_MOTION spec (`blur`, default — it was the design intent) vs keep the hand-picked `impact` and amend the table.
10. **HUD-9 scope:** mount-only if voice already generates (default) vs include generation work in @sa/voice.
11. **apps/preview** `@sa/hud-sm-shorts/schemas` mapping: confirm dead before HUD-3 removes it (zero `src/` consumers found; may be consumed elsewhere).
12. **Repo-wide `.bak` chore:** operator to schedule `make clean-baks` outside Phase HUD (67 files across 14 packages).

---

## VIII. Risks & gotchas (binding)

- **Substring traps, updated:** `VideoFormat` twin dies in HUD-3 (registry unification) — until then, full-line anchors only. `VideoShell` appears in a **tokens.ts comment** (gradients section) — HUD-1 rewords it or the global grep can never reach 0. The seven `.bak` files contain the entire old vocabulary — every grep `--include`-filters until they're swept.
- **Per-file anchors:** the six templates' import lines are pinned (recon 2) but the *multi-line* `./shared/scenes` blocks must be captured live in the HUD-2 sandbox before anchoring.
- **Rules of hooks (HUD-6):** `useMotionSignature` must call hooks unconditionally; design the dispatcher against the live hook signatures, not from memory.
- **Schema growth (HUD-8):** the discriminated union, registry `FORMATS`, `FORMAT_MOTION/STATUS/accents/labels` records are all `Record<VideoFormat, …>` — adding a format that misses one record is a **compile error by construction** after HUD-3's unification; the apply scripts still verify each table gained exactly one row.
- **Webpack/tsconfig duality**, lint biters on relocated files (cognitive-complexity 15, no-duplicate-string 3), `fonts` provenance (no direct `@sa/brand` edge in hud; verify grep == 0), deterministic tar flags, `.bak`-once, `--check` dry-runs, indentation-robust JSON edits — all per Rev 22 §II, unchanged from Rev B.
- **Byte-identity is the net for Arc 1 only.** Arc 2 deltas are intentional and individually eyeball-gated against the §0 bar; any *unintended* delta (e.g. HUD-5 with `background` absent) is a defect.
- **Thumbnail/voice coupling (HUD-8/9):** `@sa/image` and `@sa/voice` key off format IDs — new formats must not crash either pipeline on unknown IDs; fallback paths verified in each format cut.

---

## IX. HUD-10 — boundary guards (frozen last)

ESLint `no-restricted-imports`: (a) `render-remotion/src/**` may not import `@sa/hud-sm-shorts/**` or `@sa/episode-visuals/**`; (b) `hud-sm-shorts/src/**` may not import `@sa/brand` directly and may not define motion hooks or format-neutral primitives outside `src/brand/` (negative grep on `export function use[A-Z]`, exact form at cut — `useMotionSignature` lives in kinetics, not hud, by then). Permanent verify negatives: `formatAccents|FORMAT_STATUS|VideoShell` count in `render-remotion/src` == 0; `hud-sm-shorts` reference count in render-remotion == 0; `.bak` count in both packages == 0. `BrandWatermark` is explicitly legal in render-remotion (generic brand chrome, no format knowledge) — the guard's README says so to pre-empt future "cleanup."

---

## X. Global acceptance (Phase HUD done means)

1. render-remotion is format-agnostic: the §IX negatives all read 0; one `VideoShell` definition repo-wide, in hud.
2. hud's `templates/shared/` holds only hud-specific scene components; all motion + primitives come from `@sa/episode-visuals/*`, substrate from `@sa/render-remotion`, nothing else cross-package beyond `@sa/assets` types and `remotion`.
3. The unfinished intentions are finished: watermark mounted and honoring its props; `FORMAT_MOTION` drives template motion through `useMotionSignature`; living backgrounds opt-in per post; extract-post validates.
4. **Nine** formats render (six legacy byte-faithful through Arc 1 + announcement, job-spotlight, shoutout), each passing the operator's share-with-a-friend eyeball, each with a working thumbnail and (post-HUD-9) optional voiceover.
5. `make verify-full` green throughout; HUD-10 guards wired so neither the coupling nor the half-finished state can silently return.

*End — Phase HUD Rev C. Consolidate, finish, elevate; live bytes win.*
