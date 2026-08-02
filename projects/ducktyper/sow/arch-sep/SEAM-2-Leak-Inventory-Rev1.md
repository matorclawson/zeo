> **Created:** 2026-07-09 · **Last-updated:** 2026-07-09 · **Status:** `ACTIVE`
> _(§13 dated status header — backfilled 2026-07-09 per CLAUDE.md Rev 6; source of Created: (mtime). Header-only: content below is unchanged from the original.)_

# SEAM-2 — Leak Inventory, Rev1  (the countable worklist: N → 0)
**Stream:** SEAM-2 (verdict-repair, execution). **Base:** `origin/main` @ `86ceb474`.
**Source:** `arch-sep-recon-v3.sh` source-scoped audit (986 files, `packages/*/src`
+ `apps/*/src`), cross-verified identical on `main` and `feat/d2-watcher-voice`.
**Purpose:** make the DoD countable. Every `@sa/brand` import in the engine layer,
per package, per token, with `file:line`. This is the worklist SEAM-2 drives to zero.

---

## 0. FIRST: the acceptance grep is corrected (the DoD instrument was broken)

The chartered acceptance test — `grep -rn "@sa/brand\b" …` — **false-positives on
the allowed data path**: `@sa/brand\b` matches `@sa/brand-descriptor` (the `\b`
sits at the `d|-` boundary). It can therefore never return zero, even after a
perfect conversion, because the HUD's (and SEAM-2's) legitimate
`@sa/brand-descriptor` imports keep tripping it. `\b` is also not guaranteed on
macOS BSD grep. **Corrected, portable acceptance grep (this is the verdict):**

```bash
grep -rnE "@sa/brand[\"'/]" \
  packages/render-remotion/src packages/image/src packages/office-hours-scenes/src \
  packages/comic-slides/src packages/comic-episodes/src packages/comic-primitives/src \
  --include=*.ts --include=*.tsx \
  | grep -v "@sa/brand-descriptor"
```

`@sa/brand["'/]` catches `@sa/brand"`, `@sa/brand'`, `@sa/brand/…` and **excludes**
`@sa/brand-descriptor` (next char is `-`, not in the class). Scoped to exactly the
six engine packages (apps are out of scope — see §4). **DoD met when this returns
empty** (modulo the comment-only lines in §3, which are cleaned too). Flagged for
Master's acknowledgement; I proceed against the corrected grep unless overruled.

---

## 1. The count: 65 engine import lines, 6 packages, 5 undeclared

| Package | Import lines | `@sa/brand` declared? | Tokens pulled |
|---|---|---|---|
| `office-hours-scenes` | 23 | **YES** (`package.json:25`) | colors, typography |
| `comic-primitives` | 13 | NO (declares `@sa/dynamics` only) | colors, fonts |
| `image` | 11 | NO (no `@sa/*` deps) | colors, typography, **pillarMaps** |
| `comic-slides` | 8 | NO | colors, fonts |
| `render-remotion` | 7 (2 in `tokens.dead/`) | NO (declares `@sa/atmospherics` only) | colors, fonts, +adapters(?) |
| `comic-episodes` | 3 | NO | colors |
| **TOTAL** | **65** | — | — |

**Step-2 (declare-first) targets:** the 5 packages that import `@sa/brand`
undeclared — `render-remotion`, `image`, `comic-slides`, `comic-episodes`,
`comic-primitives`. `office-hours-scenes` already declares it honestly.

---

## 2. Per-package worklist (file:line → token)

### render-remotion (7; declares `@sa/atmospherics` only)
- `src/tokens.ts:16` {colors}; `:19` re-export {colors, fonts}
- `src/worldProps.tsx:16` `@sa/brand/colors` {colors}
- `src/adapters.tsx:28`, `:33` {?} — **multi-line import; token set unread, resolve at conversion**
- `src/tokens.dead/colors.ts:17` {colors}; `tokens.dead/index.ts:40` re-export {colors, fonts} — **see §3 dead-code flag**

### image (11; no `@sa/*` deps)
- `src/covers/comicCover/designs/TypographicDrama.tsx:9` {colors, typography}; `EnsembleStage.tsx:10` {colors, typography}; `HeroSpotlight.tsx:28` {colors, typography}
- `src/covers/videoCover/designs/PullQuote.tsx:8` {colors, typography}; `DataCallout.tsx:7` {colors, typography}; `HUDHeadline.tsx:29` {typography}
- `src/covers/schemas.ts:8` `@sa/brand/pillarMaps` {PILLARS}
- `TypographicDrama.tsx:8`, `EnsembleStage.tsx:9`, `HeroSpotlight.tsx:27` `@sa/brand/pillarMaps` {resolvePillarVisuals}; `designs/types.ts:12` `@sa/brand/pillarMaps` — **see §5 pillarMaps design question**
- `src/ssr/renderBrandPrimitive.ts:41` — **JSDoc comment, not a real import (§3)**

### office-hours-scenes (23; declares `@sa/brand`)
- scenes: `scene-01-pre-show.tsx:10`, `scene-02-rod-full.tsx:12`, `scene-03-rod-question.tsx:12`, `scene-04-rod-slide.tsx:8`, `scene-05-rod-guest.tsx:9`, `scene-06-closing.tsx:8`, `scene-07-end-card.tsx:9` {colors}
- overlays: `lower-third.tsx:14`, `pattern-tag.tsx:8`, `logo-bar.tsx:12`, `live-indicator.tsx:9` {colors}
- slide-templates: `list.tsx:7`, `quote.tsx:7`, `key-point.tsx:7`, `code-snippet.tsx:13`, `diagram.tsx:10` {colors}
- shared: `webcam-region.tsx:11`, `atomic-orbital-pattern.tsx:23` {colors}
- animations: `show-open-sting.tsx:21`, `closing-sting.tsx:14`, `pre-show-countdown.tsx:25`, `live-indicator-pulse.tsx:15` {colors}
- `src/show-tokens.ts:11` {colors as brandColors, typography}

### comic-slides (8; no brand dep)
- `src/web/WebComicCarousel.tsx:15` `@sa/brand/fonts` {fonts}; `:16` `@sa/brand/colors` {colors}
- `src/compositions/ComicFull.tsx:16`, `CharacterAdapter.tsx:31`, `ComicSlide.tsx:11` {colors}; `PanelCore.tsx:35` {fonts}, `:36` {colors}
- `src/root.tsx:13` {colors}

### comic-episodes (3; no brand dep)
- `src/EpisodeComposition.tsx:64`, `src/dispatchers/CharacterDispatcher.tsx:36`, `src/episodeRoot.tsx:11` {colors}

### comic-primitives (13; declares `@sa/dynamics` only)
- `src/SpeechBubble.tsx:25` {fonts}, `:26` {colors}; `SfxNode.tsx:9` {fonts}, `:10` {colors}; `OutroSlide.tsx:23` {fonts}, `:24` {colors}
- `src/ComicCover.tsx:17` {fonts}, `:18` {colors}; `ComicFrame.tsx:11` {fonts}, `:12` {colors}
- `src/PanelLayout.tsx:10` {colors}; `NarrativeStage.tsx:24` {colors}
- `src/tokens.ts:1` re-export {colors, fonts}

---

## 3. Flags (do NOT silently decide — Chesterton's fence)

- **`render-remotion/src/tokens.dead/`** — the dirname says dead. `git log`/blame it
  before touching: if truly dead, it is DELETED (not converted); if live-behind-a-
  name, it converts. Not my call to assume — reported for a ruling at conversion.
- **Comment-only references** — `image/src/ssr/renderBrandPrimitive.ts:41` (JSDoc
  `*  import { Starburst } from "@sa/brand"`), and self-referential comments inside
  `@sa/brand`'s own files (`tailwind-preset.ts:6`, `primitives/world/index.ts:24-27`,
  `characters/ProfRod.tsx:10`, `css-variables.ts:7`). These are NOT functional
  imports but WILL trip a naive grep. Cleaned for a truly-empty verdict; listed so
  the count is honest (real imports: 65; comment refs: separate).

---

## 4. Out of scope — the ALLOWED consumer edge (do NOT remove)

`apps/web` imports `@sa/brand/characters/Mator`, `@sa/brand/primitives/RetroShapes`
(`Starburst`/`AtomicOrbital`/`Boomerang`) across `components/*`. Apps are consumers;
the law permits this; the DoD explicitly exempts `@sa/brand/characters` etc. The
acceptance grep (§0) is scoped to the six engine packages precisely to keep this
edge out of the count.

---

## 5. Open design questions for Master's ruling (design-first gate, step 3)

Before I widen `@sa/brand-descriptor` or convert a consumer:

1. **The token surface is mostly pure data** — `colors`, `fonts`, `typography` are
   values; they map cleanly onto the descriptor-as-data model the HUD already uses.
   Proposed for the schema extension.
2. **`pillarMaps` is the exception, and it is the one real design fork.** `PILLARS`
   is data (fits), but `resolvePillarVisuals` is a **function** (logic), imported by
   `image` only. Does it (a) become a pure resolver shipped in `@sa/brand-descriptor`,
   (b) stay as logic in `image` operating on descriptor data, or (c) move to a small
   pure helper package? This is an architecture decision, not glue — **your ruling.**
3. **`render-remotion/src/adapters.tsx`** imports an unread token set (multi-line).
   I resolve its exact tokens at conversion and fold into the schema if novel.

I will bring the **descriptor schema extension proposal** as its own artifact for
your ruling before any consumer is converted (your step 3). This inventory is the
worklist; the schema proposal is the next design deliverable.

---

*End Rev1. Countable DoD: 65 engine import lines → 0 under the §0 grep, each of the
6 packages converted + render-verified + second-brand-proven, one commit per
package. Next SEAM-2 artifacts, in order: (a) provision the SEAM-2 worktree; (b)
declare-first hygiene on the 5 undeclared packages (one commit); (c) descriptor
schema extension proposal → your ruling; (d) per-package conversion, render-gated.*
