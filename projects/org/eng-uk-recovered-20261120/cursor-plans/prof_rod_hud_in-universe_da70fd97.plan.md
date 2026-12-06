---
name: Prof Rod HUD in-universe
overview: "Make Prof Rod HUD shorts read as classroom-native: route Fraunces/Routed Gothic into the HUD through new typography roles (with actual font loading), and give the brand an animated chrome layer of its own — drawn chalk, graph paper, filmstrip, projector sweep — replacing the four invisible static SVGs, without shifting a single zero-employee pixel."
todos:
  - id: hud-fonts-roles
    content: Add packages/hud-sm-shorts/src/brand/hudFonts.ts exposing headline/chrome/body/shell roles as fonts.teaching/annotation/serif/display with fallback to display
    status: completed
  - id: retarget-font-sites
    content: Retarget the 45 fonts.* call sites in hud-sm-shorts to hudFonts roles by hudType scale role; leave TweetSpotlight's Inter and productUi's IBM Plex alone
    status: completed
  - id: brand-font-registry
    content: Add FACE_CATALOG + BrandFontRegistry to render-remotion/src/FontRegistry.tsx that mounts loaders for families named in the active descriptor's fonts.*; swap TemplateRouter to use it
    status: completed
  - id: profrod-display-font
    content: Set profrod.brand.yaml display to Fraunces so no zero-employee face leaks via hudFonts.shell
    status: completed
  - id: chrome-schema
    content: Extend ChromeElementSchema component arm with optional color (palette ref) + drawSeconds, and add a chrome[].color ref-into-palette check in superRefine
    status: completed
  - id: chrome-registry
    content: Add packages/hud-sm-shorts/src/brand/chromeRegistry.tsx mapping component refs to franchise components; render the component arm in BrandChrome with frame-derived progress; add left-gutter and bottom-rail slots
    status: completed
  - id: port-motion
    content: Port GraphPaper, Halftone, and MarginRule from profrod-site/src/brand-local/motion into brands/profrod/src/motion and export them
    status: completed
  - id: profrod-chrome-yaml
    content: Rewrite profrod.brand.yaml chrome slice to use graph-paper, chalk-atom-draw (spinning), margin-rule, filmstrip-rail components plus the restroked boomerang SVG
    status: completed
  - id: restroke-svgs
    content: Restroke surviving profrod chrome SVGs from chalk white to chalkboard green in both brands/profrod/public and packages/assets/public
    status: completed
  - id: projector-sweep
    content: Make ScanningLight a declared chrome component (add scanning-light ref to zero-employee YAML) and add a projector-sweep component for Prof Rod
    status: completed
  - id: hud-cover
    content: Gate HudCover's hardcoded RemotionGrid and StaticStarburst behind declaresChrome() and render a settled frame of the brand's own backdrop chrome
    status: completed
  - id: verify
    content: Run dt agent-smoke, then render concept-of-the-day 9x16 for profrod (new look) and zero-employee (regression check)
    status: completed
isProject: false
---

## Diagnosis

Prof Rod's HUD is a zero-employee shell with its decor switched off and its own faces never read.

**Fonts.** [brands/profrod/profrod.brand.yaml](brands/profrod/profrod.brand.yaml) lines 42-47 declare `display: "Space Grotesk"` and `serif: "Source Serif 4"` — byte-identical to zero-employee. Fraunces and Routed Gothic sit in `teaching`/`annotation`/`mono`, which the HUD never reads: all 45 `fonts.*` call sites in `packages/hud-sm-shorts/src` use `display`/`serif`/`mono`. `buildRenderRemotionFonts` already passes `teaching`/`annotation` through ([packages/render-remotion/src/brand/descriptor.ts](packages/render-remotion/src/brand/descriptor.ts) lines 248-259) — nothing consumes them. And `FontRegistry`, mounted in [TemplateRouter.tsx](packages/hud-sm-shorts/src/templates/TemplateRouter.tsx) line 62, deliberately excludes both faces (its own comment at lines 291-297 calls the brand-conditional mount "still owed").

**Background.** Prof Rod declares only the `svg` chrome arm, so `declaresChrome()` gates off every animated engine layer — grid, both radars, spinning starburst, noise, chevron ([VideoShell.tsx](packages/hud-sm-shorts/src/brand/VideoShell.tsx) lines 322-430). What's left is four static corner SVGs with no `spinRps`, stroked `#FFFDF7` chalk white on a warm cream ground at 0.12-0.18 opacity — invisible. The one ungated layer, `ScanningLight` (L7), is a radar sweep: zero-employee vocabulary signing every Prof Rod short.

```mermaid
flowchart LR
  yaml["profrod.brand.yaml<br/>chrome: 4 static svg"] --> gate["declaresChrome()"]
  gate -->|"no component refs"| off["grid, radars, starburst,<br/>noise, chevron: OFF"]
  yaml --> bc["BrandChrome"]
  bc -->|"chalk white on cream"| invisible["4 marks, invisible"]
  shell["VideoShell L7"] -->|"ungated"| radar["ScanningLight<br/>(ZEO radar sweep)"]
```

## Phase 1 — Typography roles

New `packages/hud-sm-shorts/src/brand/hudFonts.ts`, reading `fonts` from `@sa/render-remotion`:

```ts
export const hudFonts = {
  /** The line that matters: hook titles, CTA, section headings. */
  headline: fonts.teaching ?? fonts.display,
  /** Drawn annotation: wordmark, format badge, ticker, kickers, labels. */
  chrome: fonts.annotation ?? fonts.display,
  /** Body copy, pull quotes, bylines. */
  body: fonts.serif,
  /** Shell default — unchanged for every brand. */
  shell: fonts.display,
} as const;
```

Fallback to `display` means zero-employee (which declares no `teaching`/`annotation`) resolves every role to exactly what it renders today.

Then retarget the 45 call sites by role, heaviest first: [ToolOfTheDay.tsx](packages/hud-sm-shorts/src/templates/ToolOfTheDay.tsx) (7), [HudCover.tsx](packages/hud-sm-shorts/src/brand/HudCover.tsx) (6), [FeatureUpdate.tsx](packages/hud-sm-shorts/src/templates/FeatureUpdate.tsx) and [CommunityDigest.tsx](packages/hud-sm-shorts/src/templates/CommunityDigest.tsx) (5 each), [VideoShell.tsx](packages/hud-sm-shorts/src/brand/VideoShell.tsx) (4), then the rest. Mapping follows the `hudType` scale roles: `display`/`headline` → `hudFonts.headline`; `chrome`/`badge`/`micro`/`label` → `hudFonts.chrome`; `body`/`callout` → `hudFonts.body`. Leave `TweetSpotlight`'s Inter (tweet-card fidelity) and `craft/productUi.tsx`'s IBM Plex (in-fiction product UI) alone.

Set Prof Rod's `display` to Fraunces in the YAML as well, so no zero-employee face can leak through `hudFonts.shell` or any site the retarget misses.

**Loading.** In [FontRegistry.tsx](packages/render-remotion/src/FontRegistry.tsx), add a `FACE_CATALOG: Record<string, readonly FaceSpec[]>` over the five existing `*_FACES` consts and a `BrandFontRegistry` that reads the active descriptor's `fonts.*` stacks, extracts the leading quoted family from each, and mounts the matching loaders. Swap `TemplateRouter`'s `<FontRegistry />` for it. Zero-employee names the same three families, so its mount set is unchanged; Prof Rod picks up Fraunces + Routed Gothic automatically. All four files are already in the vault at `$SA_MEDIA_ROOT/fonts` and pinned in `fonts.manifest` (lines 76-79).

## Phase 2 — Brand-owned animated chrome

`BrandChrome` currently drops the `component` arm on the floor (`if (el.kind !== "svg") return null;` — [BrandChrome.tsx](packages/hud-sm-shorts/src/brand/BrandChrome.tsx) line 40). Give it a registry:

- New `packages/hud-sm-shorts/src/brand/chromeRegistry.tsx` — `ref -> React.FC<{ progress; size; color; aspect }>`, resolving franchise components. Importing `@brands/profrod/motion/*` here follows the precedent already set in [scenes.tsx](packages/hud-sm-shorts/src/templates/shared/scenes.tsx) line 25, and centralizes those imports in one file instead of scattering them.
- `BrandChrome` renders the `component` arm through the registry, deriving `progress` from `frame/fps` so the chalk draws on. Leave zero-employee's six `declaresChrome()` layers in `VideoShell` exactly as they are.
- Extend `ChromeElementSchema` ([schema.ts](packages/brand-descriptor/src/schema.ts) lines 78-94): add optional `color` (palette ref) and `drawSeconds` to the component arm, plus a `chrome[].color` ref-into-palette check in `superRefine` alongside `checkGroundRefs`.
- Add `left-gutter` and `bottom-rail` to `slotStyle`.

Port three components from `/Users/riverar/repos/rodriveracom/profrodai/profrod-site/src/brand-local/motion/` into `brands/profrod/src/motion/` (they're already pure, progress-driven SVG — designed for this):

- `GraphPaper.tsx` — engineering-paper backdrop, rules in from top-left. Prof Rod's answer to `RemotionGrid`.
- `Halftone.tsx` — 45° print screen. Prof Rod's answer to `noise`.
- `MarginRule.tsx` — sweater-red gutter rule (a `ChalkLine` preset: `wobble=0, roughness=0, texture=0.2`).

The spinning element you're missing is already in the package and unused: `ChalkAtomDraw` takes `spinTurns` ([brands/profrod/src/motion/ChalkAtomDraw.tsx](brands/profrod/src/motion/ChalkAtomDraw.tsx) line 47). `Filmstrip` and `ChalkLine` are there too.

Prof Rod's chrome slice becomes components over statics:

```yaml
chrome:
  elements:
    - { kind: component, ref: graph-paper,     slot: backdrop,     color: chalkboardGreen, opacity: 0.10 }
    - { kind: component, ref: chalk-atom-draw, slot: top-right,    color: chalkboardGreen, opacity: 0.16, spinRps: 0.03 }
    - { kind: component, ref: margin-rule,     slot: left-gutter,  color: sweaterRed,      opacity: 0.5 }
    - { kind: component, ref: filmstrip-rail,  slot: bottom-rail,  color: softCharcoal,    opacity: 0.14 }
    - { kind: svg, asset: "brand-chrome/profrod/chalk-boomerang.svg", slot: bottom-left, width: 160, opacity: 0.14, spinRps: 0.02 }
```

Restroke the surviving SVGs from `#FFFDF7` to `hsl(164 22% 24%)` so they read on cream. Both copies must change: the franchise source at `brands/profrod/public/brand-chrome/profrod/` and the served copy at `packages/assets/public/brand-chrome/profrod/` (the latter is what `staticFile` resolves, given `Config.setPublicDir(../assets/public)` in [remotion.config.ts](packages/hud-sm-shorts/remotion.config.ts) line 118).

## Phase 3 — The sweep and the cover

- Make `ScanningLight` a declared component rather than an unconditional layer. Add `{ kind: component, ref: scanning-light, slot: backdrop }` to zero-employee's YAML to hold its render; give Prof Rod a new `projector-sweep` — a warm gate beam in `projectorBlue`/`goldenBrass` with a slight flicker, standing in for the radar band. This keeps the fast pulse a HUD needs while changing what the pulse *is*.
- [HudCover.tsx](packages/hud-sm-shorts/src/brand/HudCover.tsx) hardcodes `RemotionGrid` + `StaticStarburst` in `colors.primary` (lines 117-143), so Prof Rod's poster frame is a zero-employee starburst in sweater red. Gate both behind `declaresChrome()` and render a settled (`progress=1`) frame of the brand's own backdrop chrome, keeping the frame-0-is-not-blank guarantee the file's header describes.

## Phase 4 — Verify

`dt agent-smoke`, then render `concept-of-the-day` at 9x16 for both brands: `SA_ACTIVE_BRAND=profrod dt hud-render --post=<date>` for the new look, and the same for `zero-employee` as a regression check that nothing drifted.

## Explicitly out of scope

Living backgrounds stay `null` for Prof Rod. The nine `@sa/atmospherics` variants are zero-employee's atmospheric vocabulary; reaching for them here would undo the distinctness this work is buying. Brand-owned backdrop chrome is the right layer.