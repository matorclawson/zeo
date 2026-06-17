# SOW — Phase HUD · hud-sm-shorts Consolidation — Rev B

**Status:** 🟢 ACTIVE — recon returned (§II.b). HUD-1 cuts once the supplemental cut-1 byte capture (§II.c) returns. Remaining operator sign-offs: §VII.3/4/5/6 (defaults stand unless overridden).
**Scope:** `@sa/hud-sm-shorts`, `@sa/render-remotion`, `@sa/episode-visuals` (read-only consumer), Makefile/verify glue. **Out of scope:** `comic-episodes`, `comic-slides`/`animated-comic`, the episode IR / compiler / materializer (Phase MS is untouched — HUD shares no files with MS-09/OV beyond `make verify-full`).
**Repo:** `sovereignagents-platform`, branch `feat/54-arxiv`. zod 4.x, Node ≥22, npm workspaces. Operator = riverar.
**Doctrine:** Rev 22 §I and §II apply verbatim — grep first, live bytes win, everything ships as one idempotent `.tar.gz` at a time with root-level `install.sh`/`verify.sh` + `payload/lib/apply_*.py` stdlib edit scripts, sandbox-proven before packaging, operator applies + runs gates before the next cut. Where this doc disagrees with the live repo, **the live repo wins.**

---

## 0. Problem statement (what is actually wrong, pinned from live bytes)

The original extraction (the historical "shared-package extraction" Phases 1–4, plus `phase-arch-infographics-primitives` / `phase-arch-notation-sibling`) already moved the shared vocabulary out of hud: motion hooks live in `@sa/episode-visuals/kinetics`, the ten format-neutral primitives in `@sa/episode-visuals/infographics`, notation in `@sa/episode-visuals/notation`, and hud's `sceneHooks.ts` / `utils.ts` / the primitive block of `scenes.tsx` are **re-export shims**. What remains is the *inverse* coupling plus unfinished adoption:

1. **render-remotion carries hud-format vocabulary.** `packages/render-remotion/src/tokens.ts` defines `formatAccents`, `formatLabels`, and the `VideoFormat` union keyed to hud's six formats (`tool-of-the-day` … `concept-of-the-day`). `motionSignatures.ts` defines `FORMAT_MOTION` + `FORMAT_STATUS` over the same union. `VideoShell.tsx` is hud's per-format chrome (format-keyed radar speeds, grid opacities, status ticker). All three files still carry stale `// path: packages/hud-sm-shorts/...` headers — they were physically moved into the substrate package without being *generalized*. The substrate is not format-agnostic; it is hud-shaped.
2. **A reverse dependency exists.** `packages/render-remotion/tsconfig.json` declares a `"@sa/hud-sm-shorts/schemas"` path mapping. The generic substrate should never know hud exists.
3. **Shim files linger in hud.** `templates/shared/sceneHooks.ts` and `templates/shared/utils.ts` are pure forwarders; the primitive re-exports at the top of `scenes.tsx` are forwarders. The original extraction SOW explicitly flagged "a follow-up may update the eight import sites … and delete this shim." That follow-up never shipped.
4. **Dead code.** `templates/DailyPost.tsx` + `schemas/DailyPost.schema.ts` are not in `TemplateRouter` and not in the registry `FORMATS`; `data/posts.ts` appears orphaned (recon-gated). `VideoShell`'s `matorVariant`/`hideWatermark` props are declared in the props type but never read by the component body (ToolOfTheDay passes them into the void). `ConceptOfTheDay.tsx` hardcodes `ACCENT = "#1E5A6F"` locally *and* the same literal exists in `formatAccents["concept-of-the-day"]` — two sources of truth. render-remotion still ships `tokens.dead/` (self-described as safe to delete) and a `katex` dependency whose consumers (the notation primitives) moved to episode-visuals.
5. **Under-adoption of the shared vocabulary.** Hud templates use BulletList/PullQuote/CategoryLabel/SectionHeading/AnimatedCounter/TerminalCard/Hairline/AccentBar and the notation set — but none of the T2 primitives (`Tagline`, `KeyValueGrid`, `BadgeRow`, `NumberedList`, `LocationCard`, `Sidebar`), no furniture, and no living backgrounds, despite hand-rolling visually equivalent blocks (e.g. ToolOfTheDay's gradient hero h1 ≈ `Tagline`; CommunityDigest stat rows ≈ `KeyValueGrid`; FeatureUpdate version chip ≈ `BadgeRow` single badge).

**Target end-state (the dependency picture this SOW ships):**

```
@sa/hud-sm-shorts          DIRECTOR — exclusive owner of the hud format concept:
  src/brand/                 format tokens (VideoFormat, accents, labels, motion, status),
                             VideoShell (the hud chrome), background presets
  src/schemas/               the six format schemas (unchanged contract)
  src/templates/             six templates composing episode-visuals primitives
  src/registry + root        Remotion Composition registration + duration model
  src/render/                CLI orchestration (thin over @sa/render-cli)
        │
        ├── @sa/episode-visuals   /infographics /kinetics /notation (/furniture opt-in)
        ├── @sa/render-remotion   FORMAT-AGNOSTIC substrate: colors/fonts/gradients/shadows,
        │                         RemotionGrid/Radar, Static* adapters, RemotionMator/Rod/Quackster,
        │                         SafeAudio, living-background shim, variant guards
        └── remotion              composition registration only
```

`remotion` stays a direct dep of hud — a director package must register `<Composition>`s and drive `<Sequence>`s; the duplication being eliminated is *vocabulary and chrome*, not the renderer runtime. (The "only package that imports Remotion" comment in render-remotion's index header is stale and gets corrected in HUD-3.)

**Byte-identity contract:** HUD-1 … HUD-3 are pure relocations/deletions and MUST render byte-identically (operator re-renders one post per format and eyeballs / pixel-diffs against a pre-cut baseline). HUD-4 and HUD-5 intentionally change pixels and carry their own eyeball gates.

---

## I. Tarball ledger

| # | Tarball | Theme | Render delta | Gate |
|---|---|---|---|---|
| HUD-0 | — (no tarball) | Recon (§II) + baseline capture | — | recon files returned |
| HUD-1 | `phase-hud-format-repatriation` | Move VideoShell + format tokens + motionSignatures into hud; sever the reverse dep | **byte-identical** | verify-full + per-format render diff |
| HUD-2 | `phase-hud-shim-retire` | Direct episode-visuals imports; delete shims; slim `scenes.tsx` to hud-only | **byte-identical** | verify-full + render diff |
| HUD-3 | `phase-hud-dead-code` | DailyPost chain, dead shell props, `tokens.dead/`, stale katex dep, stale header comments | **byte-identical** | verify-full + negative greps |
| HUD-4 | `phase-hud-living-backgrounds` | Opt-in living-background layer in the (now hud-local) shell, seeded + bounded | visual (opt-in only) | verify-full + operator eyeball |
| HUD-5 | `phase-hud-template-primitives` (split 5a/5b if large) | Replace hand-rolled template blocks with T2 primitives where 1:1 | visual | verify-full + operator eyeball per format |
| HUD-6 | `phase-hud-boundary-guards` | ESLint `no-restricted-imports` boundary + permanent negative greps in `verify.sh`/Makefile | none | verify-full |

One tarball at a time; each independently green before the next. HUD-1→2→3 are strictly ordered. HUD-4 and HUD-5 are independent of each other but both depend on HUD-1 (they edit the relocated shell/templates). HUD-6 last, freezing the boundary.

**Coordination with Phase MS:** zero shared source files. The only shared artifact is the `make verify-full` gate and the one-live-tarball-at-a-time rule — interleave cuts with operator approval; do not run a HUD cut while an MS tarball is applied-but-unverified.

---

## II. HUD-0 — Recon (run before cutting anything)

Five blocks, each a **separate paste** (compound-block quirk), each piping to its own `/tmp/*.txt`. These were issued alongside this SOW; restated here for the record:

1. `/tmp/hud_recon_vocab.txt` — every consumer of `formatAccents|formatLabels|FORMAT_STATUS|FORMAT_MOTION|VideoShell|VideoFormat|AspectRatio` outside hud, plus render-remotion's internal usage map, plus any reverse reference to `hud-sm-shorts`. **Gates the HUD-1 Option A/B decision (§VII.1).**
2. `/tmp/hud_recon_imports.txt` — hud's full cross-package import surface (`from "@sa/…"`), direct `remotion` imports, and the full `src` file tree. **Pins every anchor for HUD-1/HUD-2 edit scripts.**
3. `/tmp/hud_recon_dead.txt` — DailyPost/`data/posts.ts` consumers, `MatorWatermark`/`hideWatermark`/`matorVariant` usage, katex references in render-remotion, `tokens.dead` references. **Gates HUD-3 scope.**
4. `/tmp/hud_recon_content.txt` — the `daily-posts` collection definition in `content-collections.ts`, Makefile hud targets, `@sa/hud-sm-shorts/schemas` consumers. **Gates the HUD-4 schema surface and HUD-3's posts.ts call.**
5. `/tmp/hud_recon_visuals.txt` — current infographics/kinetics barrels and the atmospherics Remotion-adapter surface. **Pins HUD-4/5 import paths.**

**Baseline capture (operator, before HUD-1):** render one post per format at 9×16 plus a still per format (`make hud-sm-shorts-render post=… format=all` / `make hud-sm-shorts-still post=…` — targets confirmed live in recon 4) into a `baseline/` dir under `$SA_MEDIA_ROOT/renders/hud-baseline/`. These are the diff targets for the byte-identical cuts.

---

## II.b Recon results (Rev B — these pin the gates)

| Gate | Result |
|---|---|
| §VII.1 Option A vs B | **Option A.** Zero consumers of `VideoShell`/`formatAccents`/`FORMAT_*` outside hud + render-remotion (recon 1, empty section). The move proceeds. |
| §VII.2 DailyPost chain | **Delete all three.** `DailyPost.tsx` ↔ `DailyPost.schema.ts` consume only each other; `data/posts.ts` has zero importers. (`allDailyPosts` consumers in `@sa/image`, `@sa/voice`, and hud's `extract-post.mjs` import `content-collections` directly — unaffected.) |
| HUD-3 katex | **Drop the dep.** Sole reference is `packages/render-remotion/package.json:35`. |
| HUD-3 tokens.dead | **Delete.** Zero inbound references. |
| HUD-3 dead shell props | **Confirmed.** `matorVariant`/`hideWatermark` declared at `VideoShell.tsx:34–35`, unread by the body; dead passes at `ToolOfTheDay.tsx:46–47`. The `MatorHero` path (`scenes.tsx:143–193`, `ToolOfTheDay.tsx:75`) is live and stays. `schemas/index.ts:21` `matorVariant` stays (authoring surface; `ToolOfTheDay.tsx:38` reads it — whether line 38 survives depends on whether `matorPose` has a remaining use after the dead passes go; settled at cut). |
| HUD-3 MatorWatermark | **Delete.** Defined `scenes.tsx:45`, zero mounts repo-wide. |
| HUD-4 cc mirror | **Confirmed required.** `content-collections.ts:385` embeds `video: DailyVideoSchema` — the `background?` optional lands in both schemas in the HUD-4 cut. |
| HUD-1 anchors | Template import lines captured verbatim in recon 2 (`VideoShell` on its own import line in all six templates; `formatAccents` rides the `colors, fonts` line in five; **ConceptOfTheDay imports no `formatAccents`** — HUD-1 adds it for the ACCENT rewire). `registry.ts` imports nothing from render-remotion (its `VideoFormat` is local, confirming the §VIII substring trap). |

**New scope items the recon surfaced:**

1. **`FORMAT_MOTION` is a dead-code candidate.** No template imports it; `VideoShell` uses only `FORMAT_STATUS`. Moves verbatim in HUD-1 (byte-identity discipline), deletion lands in HUD-3 iff §II.c grep returns zero consumers.
2. **Committed `.bak` files (5):** hud `registry.ts.bak`, `schemas/index.ts.bak`, `templates/ConceptOfTheDay.tsx.bak`, `templates/TemplateRouter.tsx.bak`; render-remotion `VideoShell.tsx.bak`. Doctrine violation + substring-trap hazard for negative greps (`index.ts.bak` contains `matorVariant`; `VideoShell.tsx.bak` contains the whole vocab). HUD-1 removes `VideoShell.tsx.bak` alongside `VideoShell.tsx`; HUD-3 sweeps the rest. **All verify greps in every cut exclude `*.bak`.**
3. **Stale `@sa/hud-sm-shorts/schemas` tsconfig mappings in `comic-slides` and `comic-episodes`** (recon 4). §II.c greps their `src` for actual imports; if zero, the mappings die in HUD-3. (`apps/preview`'s mapping is presumed live — confirm same way.)
4. **HUD-4 import path unconfirmed:** `LivingBackgroundRemotion` is pinned at `@sa/atmospherics/adapters/remotion` (signature `renderLivingBackground(variant, seed, palette, speedSeed)`), but render-remotion's assumed re-export shim was not verified. §II.c settles shim vs direct-alias.

## II.c Supplemental capture (gates the HUD-1 cut — one paste)

Full bytes of every file HUD-1 rewrites, plus the four open greps above and the HUD-2 shim-site enumeration recon 2 missed:

```sh
{
echo "=== full bytes: files HUD-1 moves/edits ==="
for f in packages/render-remotion/src/VideoShell.tsx packages/render-remotion/src/motionSignatures.ts packages/render-remotion/src/tokens.ts packages/render-remotion/src/index.ts packages/render-remotion/tsconfig.json; do echo "----- $f -----"; cat "$f"; done
echo "=== ConceptOfTheDay ACCENT lines ==="
grep -n "ACCENT" packages/hud-sm-shorts/src/templates/ConceptOfTheDay.tsx
echo "=== hud assets/atmospherics resolution ==="
grep -n "@sa/assets\|atmospherics" packages/hud-sm-shorts/tsconfig.json packages/hud-sm-shorts/remotion.config.ts
echo "=== render-remotion living-background shim? ==="
grep -n "ivingBackground\|atmospherics" packages/render-remotion/src/index.ts packages/render-remotion/package.json
echo "=== FORMAT_MOTION consumers (HUD-3 delete gate) ==="
grep -rn "FORMAT_MOTION" packages apps --include='*.ts' --include='*.tsx' | grep -v "motionSignatures.ts"
echo "=== shim import sites (HUD-2 anchors) ==="
grep -rn "shared/sceneHooks\|shared/utils\|shared/scenes" packages/hud-sm-shorts/src --include='*.ts' --include='*.tsx'
echo "=== comic/preview hud-schemas mappings actually used? ==="
grep -rn "hud-sm-shorts/schemas" packages/comic-slides/src packages/comic-episodes/src apps/preview/src 2>/dev/null
echo "=== all committed .bak ==="
/usr/bin/find packages -name "*.bak" -not -path "*/node_modules/*"
} > /tmp/hud_recon_cut1.txt 2>&1
```

---

## III. HUD-1 — `phase-hud-format-repatriation`

The load-bearing cut. Everything hud-format-specific leaves render-remotion and lands in `packages/hud-sm-shorts/src/brand/`.

**New files (`payload/files/`):**
- `packages/hud-sm-shorts/src/brand/formatTokens.ts` — `VideoFormat`, `formatAccents`, `formatLabels` lifted verbatim from render-remotion's `tokens.ts` (importing `colors` from `@sa/render-remotion`). The `concept-of-the-day` literal stays the single source; HUD-1 also rewires `ConceptOfTheDay.tsx`'s local `ACCENT` to read `formatAccents["concept-of-the-day"]` (kills the duplicate literal).
- `packages/hud-sm-shorts/src/brand/motionSignatures.ts` — `FORMAT_MOTION` + `FORMAT_STATUS` lifted verbatim, `VideoFormat` import re-pointed to `./formatTokens`.
- `packages/hud-sm-shorts/src/brand/VideoShell.tsx` — lifted verbatim with import surgery only: `RemotionGrid`, `RemotionRadar`, `StaticNoiseOverlay`/`StaticClawChevron`/`StaticStarburst`, `colors`, `gradients` from `@sa/render-remotion` (all confirmed on its barrel); `fonts` re-pointed from `@sa/brand/fonts` → `@sa/render-remotion` (which re-exports it) so hud gains **no new `@sa/brand` edge**; `formatAccents`/`formatLabels` from `./formatTokens`; `FORMAT_STATUS` from `./motionSignatures`; `MatorVariant` type import unchanged (`@sa/assets` is already on hud's tsconfig paths + webpack aliases — confirm in recon 2, else route the type through render-remotion's existing surface).
- Keep the component name `VideoShell` and the `AspectRatio` export (decision §VII.5 default) so template edits are import-line-only.

**Modified files (`payload/lib/apply_*.py`, one per file):**
- `packages/render-remotion/src/tokens.ts` — delete the `formatAccents`/`VideoFormat`/`formatLabels` block (full-block anchors on the section comments, `count==1`). `gradients`, `shadows`, `NOTATION_COLORS`, `TIMINGS_MS`, `LAYER_OPACITY`, `BOX_STYLE`, `DIAGRAM_TIMINGS`, `diagramPhaseFromFrame` all stay.
- `packages/render-remotion/src/index.ts` — remove `export { VideoShell } …`, `export type { AspectRatio } …`, `export * from "./motionSignatures"`; correct the stale "only package that imports Remotion" header note.
- Delete `packages/render-remotion/src/VideoShell.tsx` + `src/motionSignatures.ts` (install.sh `rm` with PRE-anchor grep proving they are the expected files; `.bak` first).
- `packages/render-remotion/tsconfig.json` — remove the `"@sa/hud-sm-shorts/schemas"` path mapping (the reverse dep dies here).
- Each hud template (`ToolOfTheDay`, `FeatureUpdate`, `CommunityDigest`, `ArticleSpotlight`, `QuickTip`, `ConceptOfTheDay`) + `scenes.tsx` — import-line surgery: `VideoShell` and `formatAccents` now from `../brand/...` / `../../brand/...`; `colors, fonts` keep coming from `@sa/render-remotion`. **Every anchor is the full existing import line per file** (recon 2 supplies exact bytes — the lines differ per template; never anchor on the bare token `VideoShell`, which is a substring risk against the new local file's own contents).
- `packages/hud-sm-shorts/src/registry.ts` — no functional change; if recon shows it imports `AspectRatio` from render-remotion, re-point to the local brand module (registry currently defines its own — confirm).

**Conditional scope (recon-gated):** if recon 1 finds any consumer of `VideoShell`/`formatAccents` outside hud (e.g. an app or comic package), HUD-1 flips to **Option B** (§VII.1): generalize in place instead of moving — `VideoShell` becomes prop-driven (`accentColor`, `formatLabel`, `statusLine`, `gridOpacity`, `radarRps`) in render-remotion, and hud supplies a thin `HudShell` mapping format→props from its local tokens. The ledger and later tarballs are unchanged either way.

**Sentinels:** `HUD_FORMAT_TOKENS_v1` in the new `formatTokens.ts`; POST-verify = sentinel present + `grep -c "formatAccents" packages/render-remotion/src/*.ts` **== 0**.

**Acceptance:** workspace `typecheck` + `lint:ci` + `make verify-full`; operator renders the six-format baseline set again and confirms byte-/pixel-identity; `remotion compositions` lists the same 18 video comps.

---

## IV. HUD-2 — `phase-hud-shim-retire`

Finishes the deferred follow-up from the original extraction.

- Update every import site that reads `./shared/sceneHooks` → `@sa/episode-visuals/kinetics`, and `./shared/utils` → `@sa/episode-visuals/kinetics` (`buildTypeTimings`). Recon 2 enumerates the exact sites (historically eight; verify against live bytes).
- Templates that import primitives via `./shared/scenes` re-exports (`BulletList`, `PullQuote`, `CategoryLabel`, `SectionHeading`, `AnimatedCounter`, `TerminalCard`, `Hairline`, `AccentBar`) switch to `@sa/episode-visuals/infographics` directly. `CtaScene`, `MatorHero`, `MatorWatermark` keep importing from `./shared/scenes`.
- `scenes.tsx` drops its two re-export blocks and shrinks to the three hud-specific components; `sceneHooks.ts` and `utils.ts` are deleted.
- **Naming note:** templates currently use the original PascalCase names (`BulletList`, `PullQuote`, `AnimatedCounter`, `TerminalCard`). Keep importing those exact names (the infographics barrel exports both the originals and the generalized aliases) — zero call-site churn, byte-identical guarantee preserved. Migrating to the alias names is cosmetic and **not** part of this cut.

**Sentinel:** absence-based — `verify.sh` asserts `/usr/bin/find packages/hud-sm-shorts/src/templates/shared -name 'sceneHooks.ts' | wc -l` == 0 and `grep -rc "from \"./shared/sceneHooks\"" packages/hud-sm-shorts/src` == 0.

**Acceptance:** gates + render diff, identical to HUD-1.

---

## V. HUD-3 — `phase-hud-dead-code`

All items individually recon-gated by `/tmp/hud_recon_dead.txt`; anything with a live consumer drops out of scope and is logged in the cut README.

1. Delete `templates/DailyPost.tsx`, `schemas/DailyPost.schema.ts`, and — if recon 3/4 confirm zero consumers — `data/posts.ts` (it imports `content-collections` and duplicates schema validation the registry path never uses).
2. Strip dead `VideoShell` props: `matorVariant` and `hideWatermark` are in the props type but unread by the body (lifted verbatim in HUD-1, so this edit lands on the hud-local copy). Also remove the dead prop *passes* in `ToolOfTheDay.tsx`. If `MatorWatermark` is confirmed unmounted anywhere, delete it from `scenes.tsx` too; otherwise keep.
3. render-remotion hygiene: delete `src/tokens.dead/` (self-described breadcrumb, already shadowed); drop the `katex` dependency from `packages/render-remotion/package.json` **iff** `grep -rc katex packages/render-remotion/src` == 0 post-`tokens.dead` removal; fix the three stale `// path: packages/hud-sm-shorts/...` header comments on `RemotionGrid.tsx`/`RemotionRadar.tsx`/`adapterHooks.ts`/`adapters.tsx` that survive in render-remotion.
4. Sweep: delete the four remaining committed `.bak` files in hud (`registry.ts.bak`, `schemas/index.ts.bak`, `templates/ConceptOfTheDay.tsx.bak`, `templates/TemplateRouter.tsx.bak`); delete `FORMAT_MOTION` from the (now hud-local) `motionSignatures.ts` **iff** the §II.c grep returned zero consumers; remove the stale `@sa/hud-sm-shorts/schemas` tsconfig mappings from `comic-slides`/`comic-episodes` **iff** §II.c shows their src never imports it; no new `.bak` committed; `npm install` is required after the package.json edit — README calls it out.

**Acceptance:** gates + render diff (still byte-identical — nothing deleted is on a live render path) + negative greps (`DailyPost` count across `packages apps` == 0, katex count in render-remotion src == 0).

---

## VI. HUD-4 / HUD-5 — leveraging the shared vocabulary (the payoff)

### HUD-4 — `phase-hud-living-backgrounds`

Add an **opt-in** living-background layer to the hud shell, reusing the exact seeded/bounded discipline T10's auto-variety established. Mechanics:

- `VideoShell` gains `background?: { variant: LivingBackgroundVariant; seed: number; opacity?: number }`. When present, mount `LivingBackgroundRemotion` (via `@sa/render-remotion`'s `livingBackgrounds` shim — already on its barrel, no new dep) as a layer **below** the grid/radar stack at low opacity; when absent, pixels are byte-identical to today. Deterministic: same seed → same render.
- Authoring surface: a `background?` optional on `BaseVideoSchema` (`variant` enum + `seed` int). This is a **hud-local zod schema**, not the episode IR — no `SCHEMA_VERSION` coordination, but recon 4 must confirm whether `content-collections.ts` mirrors the video schema (if so, the same optional field lands there in the same cut, with its own apply script + PRE-anchor).
- Per-format default presets in `formatTokens.ts` (e.g. `concept-of-the-day` → `GradientAtmosphere`, `community-digest` → `DriftField`) applied only when the post opts in with `background: { preset: true }`-style shorthand — exact shape settled at cut time with the operator (§VII.4).

**Acceptance:** gates; render two posts per format — one without `background` (pixel-identical to HUD-3 baseline) and one with (operator eyeball: legibility of foreground text over the living layer at the chosen opacity ceiling, suggested ≤0.15).

### HUD-5 — `phase-hud-template-primitives`

Replace hand-rolled template blocks with episode-visuals primitives **only where the mapping is 1:1 in role** (minimal-restyle scope per §VII.3 default; a fuller redesign is a separate future SOW):

| Template | Hand-rolled block today | Primitive |
|---|---|---|
| ToolOfTheDay | gradient hero `<h1>` + tagline `<p>` | `Tagline` (hero keeps gradient via `textColor` passthrough — verify prop fit at cut time; if gradient text needs `background-clip`, keep the h1 and adopt `Tagline` for the tagline line only) |
| FeatureUpdate | version chip `<span>` | `BadgeRow` (single badge, `filled`) |
| CommunityDigest | per-card metric stack | already `AnimatedCounter`; add `KeyValueGrid` for the digest summary if a summary beat is added — else no change |
| ArticleSpotlight | byline row | `LocationCard` `minimal` style is the closest register — adopt only if the eyeball test beats the current byline; otherwise skip |
| QuickTip | explanation header stack | unchanged (already primitives) |
| ConceptOfTheDay | unchanged | already the showcase |

Each adoption is one apply script per template; the cut may split into `5a` (ToolOfTheDay + FeatureUpdate) and `5b` (the rest) if the sandbox proof grows past comfortable review size. Every adoption renders before/after stills in the sandbox proof (`react-dom/server` + PNG eyeball, per the §II contract in Rev 22).

**Acceptance:** gates + per-format operator eyeball; this cut is *expected* to change pixels — the README documents exactly which blocks changed.

---

## VII. Open decisions (carry to the operator before the gated cut)

1. ~~**HUD-1 Option A vs B.**~~ **RESOLVED (Rev B): Option A** — recon 1 found zero non-hud consumers.
2. ~~**HUD-3 DailyPost chain.**~~ **RESOLVED (Rev B): delete** `DailyPost.tsx` + `DailyPost.schema.ts` + `data/posts.ts` — zero live consumers (recon 3).
3. **HUD-5 ambition:** minimal 1:1 replacement (this SOW's scope) vs a full per-format redesign pass (separate future SOW). Default: minimal.
4. **HUD-4 authoring shape:** explicit `{variant, seed}` per post vs per-format presets with a boolean opt-in. Default: support both, presets in `formatTokens.ts`.
5. **Shell naming:** keep `VideoShell` (default, zero churn) vs rename `HudShell` for clarity. If renamed, do it inside HUD-1 (it owns every import line anyway).
6. **HUD-6 boundary spec sign-off:** the proposed ESLint `no-restricted-imports` rules — (a) `packages/render-remotion/src/**` may not import from `@sa/hud-sm-shorts/**` or `@sa/episode-visuals/**`; (b) `packages/hud-sm-shorts/src/**` may not import `@sa/brand` directly (route through render-remotion's re-export) and may not *define* motion hooks or format-neutral primitives (enforced by negative grep on `export function use[A-Z]` outside the brand dir, exact form settled at cut). Plus permanent `verify.sh` negatives: `formatAccents` count in render-remotion == 0; `hud-sm-shorts` reference count in render-remotion == 0.

---

## VIII. Risks & gotchas (binding on the implementer)

- **Substring traps:** `VideoFormat` exists *twice* (render-remotion tokens AND a structurally-identical local type in hud `registry.ts`) — anchors must be full unique lines, never the bare token. `VideoShell` will exist transiently in two trees during HUD-1's apply — the install script deletes the render-remotion copy in the same run, and `verify.sh` asserts exactly one definition repo-wide.
- **Import-line anchors differ per template** — six templates import overlapping-but-different sets from `@sa/render-remotion`. One apply script per file, each anchored on that file's exact import line(s) with `count==1`.
- **Webpack vs tsconfig duality:** hud's `remotion.config.ts` aliases and `tsconfig.json` paths must both keep resolving after the move; the new `src/brand/` dir is package-local (no alias/path needed), but the *removal* of the render-remotion exports must be checked against the webpack graph too (the studio bundler resolves through the alias, not the exports map).
- **Lint biters on relocated files:** `VideoShell.tsx` lands in hud's typed-eslint project — re-lint it there (cognitive-complexity 15, no-duplicate-string 3 may fire differently under hud's config than render-remotion's). Hoist any literal that newly crosses the ≥3 threshold during import surgery.
- **`fonts` provenance:** the moved shell must not import `@sa/brand/fonts` directly (new edge); use the render-remotion re-export. `verify.sh` negative-greps `@sa/brand` in `packages/hud-sm-shorts/src` == 0.
- **Byte-identity is the regression net for HUD-1–3.** Capture the baseline renders *before* HUD-1; diff after every cut. Any pixel delta in those three cuts is a defect, full stop.
- **Deterministic tar**, breadcrumb log dedupe, `.bak`-once, `--check` dry-run, indentation-robust JSON edits (the `package.json` and tsconfig edits) — all per the Rev 22 §II contract.

---

## IX. Global acceptance (Phase HUD done means)

1. `grep -rc "formatAccents\|FORMAT_STATUS\|VideoShell" packages/render-remotion/src` == 0; `grep -rc "hud-sm-shorts" packages/render-remotion` == 0.
2. hud `src/templates/shared/` contains only the hud-specific trio (or duo, post-HUD-3) — no shims, no re-exports of shared primitives.
3. Every hud template imports motion + primitives from `@sa/episode-visuals/*` and substrate from `@sa/render-remotion`, and nothing else cross-package (besides `@sa/assets` types and `remotion`).
4. `make verify-full` green; all six formats render; baseline diff clean for HUD-1–3; operator-approved eyeballs for HUD-4/5.
5. HUD-6 boundary lint + negative greps are wired so the coupling cannot silently return.

*End — Phase HUD Rev A. Recon-gated draft; live bytes win.*
