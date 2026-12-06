---
name: Three Surface Parity
overview: Bring HUDs and comic slides to operator-ready lead-magnet quality beside episodes—shared franchise layer, specialized production units. Comic slides leave Remotion entirely for a Playwright/@sa/image carousel pipeline. HUDs become VO+music product-demo shorts.
todos:
  - id: ops-cli-map
    content: CLI rename/aliases, IN/OUT path hygiene, dt ship wrapper, AGENTS/CLI docs
    status: completed
  - id: slides-image-pipeline
    content: "Playwright carousel: @sa/covers protocolCarousel + @sa/image kind comic-slide; demote Remotion still/MP4; CTA last slide; manifest"
    status: completed
  - id: brief-multi-target
    content: Brief targets + briefToHud/briefToComicSlides + dt brief-derive
    status: completed
  - id: hud-audio
    content: Wire HUD BGM + VO/ASR; duration from measured audio
    status: completed
  - id: hud-product-demo
    content: "Remotion-video craft: layout modes, motion primitives, product UI patterns, 45-60s mold"
    status: completed
  - id: shared-qa-docs
    content: OPERATOR-SHIP checklist, fixtures, frame/midpoint gates for HUD + slides
    status: completed
isProject: false
---

# Three-surface studio parity

## Studio architecture (the Pixar / Marvel answer)

Studios with one IP across many surfaces do **not** force one authoring format. They share a **franchise layer** and run **specialized production units**.

| Layer | Shared across all three | Specialized per surface |
|-------|-------------------------|-------------------------|
| Story | Briefs, cast, pillars, CTA | Beat grammar, length, silence vs VO |
| Brand / assets | Descriptor YAML, characters, fonts, vault | Outro treatment, chrome density |
| Craft libs | `@sa/comic-primitives`, atmospherics, dynamics, brand-descriptor, lint | Remotion (episodes + HUDs) **or** Playwright image stack (comic slides) |
| Ops | `dt` catalog, `$SA_MEDIA_ROOT`, content-lint, verify | Ship command, preview, midpoints |

**Recommendation (locks Case D):** keep comic slides on an **image-native** schema (today’s slide-YAML, frozen-to-bugfix until a later schema cut). Do **not** converge onto the moments DSL. Moments encode *time*; carousels encode *space*. Multi-output LLMaLS shares the **brief**, then **lowers** into three specialized artifacts via explicit `targets`.

```mermaid
flowchart TB
  brief["content/briefs/*.md\ntargets: episode | hud | comic-slides"]
  llmals["@sa/narrative-author\nmulti-target lower"]
  ep["content/episodes → Remotion MP4"]
  hud["content/daily-posts → Remotion MP4 + thumbs"]
  slides["content/protocols → Playwright PNG carousel"]

  brief --> llmals
  llmals --> ep
  llmals --> hud
  llmals --> slides
```

## Decision: comic slides leave Remotion

RULING-015 already made stills the canonical medium. Using Remotion only to screenshot frame N is the wrong tool now that the product is **pure image**.

**New ship path (not Remotion stills):**

```
content/protocols/*.md
  → content-collections
  → @sa/covers protocolCarousel (orchestrator)
  → @sa/image Playwright renderer (kind: "comic-slide")
  → $SA_MEDIA_ROOT/renders/comic-slides/<slug>/{slug}_S{n}_{format}.png
     + carousel.manifest.json
```

| Piece | Owner |
|-------|-------|
| Playwright driver, formats, remotion-stub, bundle | [`@sa/image`](packages/image/) (extend) |
| Carousel orchestration API | [`@sa/covers`](packages/covers/) — new `protocolCarousel/` beside `comicCover/` |
| Slide visual composition (`ComicSlideCore`, panels, bubbles) | Reuse from [`@sa/comic-slides`](packages/comic-slides/) / [`@sa/comic-primitives`](packages/comic-primitives/) with `staticMode=true` |
| Remotion `still.mjs` / `render.mjs` / `animated-comic-*` | Demote to held/legacy; remove from default operator help |

Why this works quickly: `@sa/image` already stubs Remotion for covers; `ComicSlideCore` is mostly plain React DOM; `staticMode` settles all dialogue. V1 is orchestration + bundle wiring, not redrawing the comic page grammar. Later cuts can deepen image-specific craft (print layout, bleed, type kerning) without a video timeline.

Poster covers (`generate-animated-comic-cover` / `@sa/covers` comicCover designs) stay a **separate** product from the multi-slide carousel.

## Operator contract (dumb-happy path)

Every surface gets the same mental model: **IN → derive (optional) → lint → ship → OUT**.

| Surface | Content IN | Ship command | Media OUT |
|---------|------------|--------------|-----------|
| Episode | `content/briefs/` or `content/episodes/` | `dt episode-render --episode=<slug>` | `$SA_MEDIA_ROOT/renders/episodes/<slug>/` |
| HUD | `content/briefs/` (`targets: [hud]`) or `content/daily-posts/` | `dt hud-render --post=<date>` | `$SA_MEDIA_ROOT/renders/hud/<date>/` |
| Comic slides | `content/briefs/` (`targets: [comic-slides]`) or `content/protocols/` | `dt comic-slides-render --protocol=<slug>` | `$SA_MEDIA_ROOT/renders/comic-slides/<slug>/` |

Concrete operator UX work:

- Rename/alias CLI: `animated-comic-*` → **`comic-slides-*`** (old names deprecated). `hud-sm-shorts-*` → shorter **`hud-*`** aliases.
- Fix HUD output path wart ([`packages/hud-sm-shorts/src/render/paths.mjs`](packages/hud-sm-shorts/src/render/paths.mjs) still writes `renders/comics/`).
- **`dt comic-slides-render`** = Playwright carousel ship (ordered PNGs + manifest). Hide Remotion MP4/still from primary help.
- **`dt ship --surface=episode|hud|comic-slides --id=...`** thin wrapper that prints IN/OUT, runs lint, ships.
- Update [`docs/CLI.md`](docs/CLI.md) + [`AGENTS.md`](AGENTS.md) (pipeline row must say image carousel, not “Legacy slide comic MP4”).

## Phase A — Brief → multi-output LLMaLS

Today briefs only declare `targets: [episode]`; HUD has `dt hud-suggest`; slides have no brief lowerer.

1. Extend brief schema: `targets: [episode | hud | comic-slides]` (multi allowed).
2. Add `briefToHud` + `briefToComicSlides` beside [`briefToEpisode`](packages/narrative-author/src/brief-to-episode.ts).
3. Add `dt brief-derive --brief=<slug> [--target=...]` that writes the right content file(s) and prints next ship command.
4. Operator rule: LLMaLS never guesses the medium — **`targets` is required** when deriving.

## Phase B — Comic slides image pipeline (no Remotion)

Goal: swipeable high-value image decks via libraries built for images.

### B1 — First ship (reuse visual stack in Playwright)

1. Extend [`packages/image/src/renderer/entry.tsx`](packages/image/src/renderer/entry.tsx): kind `"comic-slide"` → mount `ComicSlideCore` with `staticMode={true}`.
2. Add [`packages/covers/src/protocolCarousel/render.ts`](packages/covers/src/protocolCarousel/render.ts): `renderProtocolCarousel()` loops `slides[]` via `renderComponent` / `renderMany`.
3. CLI: `sa-image generate-comic-carousel` + **`dt comic-slides-render`** (primary operator name).
4. Output: `$SA_MEDIA_ROOT/renders/comic-slides/<slug>/` with ordered PNGs + `carousel.manifest.json` (order, CTA, LinkedIn caption).
5. Formats: start with `linkedin-carousel` (1080×1080); add `instagram-post` / `4x5` via existing format registry.
6. Last-slide CTA / brand lockup in the static composition (not Remotion `BrandOutro` on `ComicFull`).
7. Demote Remotion `animated-comic-still` / `animated-comic-render` in help + AGENTS; keep code until A/B parity verified, then delete or archive.

### B2 — Image-native craft (after B1 ships)

- Prefer static living backgrounds (`LivingBackgroundStatic`) over stubbed Remotion BG motion.
- Typography / panel density rules tuned for print-like swipe reading (not animation holds).
- Optional later: promote `ComicSlideCore` + adapters into a Remotion-free package so `@sa/comic-slides` can shrink to schema + fixtures only.

## Phase C — HUDs as product-demo shorts (craft + audio)

Parity means **engagement and product-demo feel**, not episode IR. Bake the remotion-video skill into `@sa/hud-sm-shorts`.

### C1 — Audio (required)

- Wire `video.bgm` + music bed mux (`@sa/music`).
- Consume `## Voiceover` via `@sa/voice` + ASR word timings.
- Duration from **measured VO**, not word-count heuristics in [`registry.ts`](packages/hud-sm-shorts/src/registry.ts).

### C2 — Product-demo visual grammar

- Layout modes: Side/Top TH, PiP, Full-screen demo, Text-centered punchline, Two-column/Stacked.
- Motion primitives table in one HUD constants module — no one-off durations.
- Product UI patterns: conversation stream, phone screen, code cross-fade, toasts (real UI, not metric cards).
- Vertical safe area `y=300–1580`; type as % of frame height; density caps.
- Narrative mold: Hook → problem → demo hero → punchline → CTA (45–60s). **No brand lockup in first 60 frames.**
- Micro-moments catalog (2–4 per video, ≤1 wink).

### C3 — Operator / QA

- HUD preview/still extraction for frame review; midpoint gate; schema dedupe.

## Phase D — Shared polish bar

- Brand treatments for HUD CTA and comic-slides last-slide CTA.
- `docs/OPERATOR-SHIP.md` with three IN→OUT tables and “publish now” recipes.
- One golden ship fixture per surface.

## Sequencing

1. **Operator map + CLI aliases + path hygiene**
2. **Playwright comic-slides carousel (B1)** — closes the neglected slides gap with the correct medium/tool
3. **Brief multi-target derive**
4. **HUD music + VO**, then **product-demo template rewrite**
5. **B2 image-native craft** + Remotion comic-slides retirement once parity verified

## Explicit non-goals

- Unifying all three into moments DSL / one Remotion root.
- Keeping Remotion as the comic-slides ship path (stills-from-video is legacy).
- Reviving comic-slides MP4 as the primary product.
- Writers’ room inside HUD/slide packages.
- Marketing SPA / school app work.
