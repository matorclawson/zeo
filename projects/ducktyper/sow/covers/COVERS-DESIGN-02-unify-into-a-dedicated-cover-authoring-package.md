---
design: covers
project: ducktyper
genre: design
created: 2026-08-17
status: DECIDED
decided_into: "projects/ducktyper/sow/covers/Charter-covers-package-unification-and-episode-design-registry.md
  -- approach C (native Remotion design registry for episodes + package-level unification)
  chosen"
---

QUESTION: how should the three separately-built cover-rendering systems (episode-cover, the
comicCover 3-design registry, the videoCover 3-design registry) be unified into one dedicated,
durably-owned cover-authoring package — usable regardless of which surface (numbered episode,
comic-slide, HUD daily post, and any future surface) requires a cover — so this becomes a real
system future streams build on rather than scattered, easily-lost machinery?

## Why this is a real fork, not an obvious call

RULING-290 already found three genuinely different systems (`packages/comic-primitives`'s
`ComicCover.tsx`/`packages/comic-episodes`'s `EpisodeCover.tsx` for numbered episodes;
`packages/image/src/covers/comicCover/` for comic-slides; `packages/image/src/covers/
videoCover/` for HUD posts) with real, confirmed-at-bytes incompatibilities: different rendering
roots (Remotion `AbsoluteFill`+cross-fade vs. Playwright-still `<div>` trees), different
character-count layout models, different prop shapes. There is no single obviously-correct
unification shape — at least three real approaches exist with real, different tradeoffs, which
is exactly the fork this genre exists to compare before a charter commits to one.

## Real evidence gathered

- `packages/image/src/covers/comicCover/pickDesign.ts` and `packages/image/src/covers/
  videoCover/pickVideoDesign.ts` are near-identical siblings (a real, working "select a design
  by aspect+override" pattern, proven in two live pipelines) — this pattern is real, reusable
  infrastructure, not a one-off.
- `packages/image/src/covers/comicCover/designs/{EnsembleStage,HeroSpotlight,
  TypographicDrama}.tsx` are Playwright-still components (plain `<div>` trees, screenshot-
  captured, no Remotion primitives except reused character components from
  `@sa/render-remotion`).
- `packages/comic-primitives/src/ComicCover.tsx` is a Remotion component (`AbsoluteFill`,
  consumed inside a `Sequence`/cross-fade by `packages/comic-episodes/src/components/
  EpisodeCover.tsx`), with real multi-character layout logic (1/2/3+-character branches,
  `Layout916`/`Layout4x5`/`Layout1x1`) that the comicCover designs do not currently have an
  equivalent for (checked: `HeroSpotlight` is single-character-only).
- The companion-PNG feature (this session) added a FOURTH real rendering path:
  `packages/comic-episodes/src/render/still-cover.mjs`, a Remotion STILL render (not
  Playwright) of the same `ComicCover` composition used for the baked-in video frame — so the
  numbered-episode cover already has two consumption modes (baked video frame, standalone PNG)
  from one shared Remotion component, while comicCover/videoCover each have one consumption mode
  (Playwright-still PNG only) from Playwright-only components.
- `@sa/render-remotion`'s character components (`RemotionMator`, `RemotionProfRod`,
  `RemotionQuackster`, `toMatorVariant` etc.) are the one genuinely shared substrate ALL FOUR
  paths already depend on today — confirmed via direct import-chain reads in the earlier
  research pass.

NOT DECIDING HERE: the exact package name (subject to the separate, currently-blocked rename
question — Sovereign Agents → Zero Employee Organizations — real-world account facts are still
pending operator confirmation before any `@sa/` scope rename can safely proceed; this design
uses `@sa/covers` as a placeholder matching today's live convention, not a second decision).
Also not deciding: whether legibility-surface exclusion rules (from the motion-residual work)
apply to any future cover-composition motion — covers are currently static, this is out of
scope unless a future charter adds cover animation.

APPROACHES:

- name: "A — new @sa/covers package wraps the existing three systems behind one shared API,
    without rewriting their internals"
  evidence: >
    Extract the two proven, real `pickDesign`-shaped registries (comicCover, videoCover) and
    the episode-cover Remotion component into one package with a common top-level entry point
    (e.g. `renderCover(surface: "episode"|"comic-slide"|"hud-post", input) → {stillPng,
    videoFrameComponent?}`), but leave each surface's own rendering internals (Remotion vs.
    Playwright-still, their differing prop shapes) as three real, distinct implementations
    living under one roof, unified only at the package boundary and the design-registry
    pattern. The shared `@sa/render-remotion` character substrate becomes this package's own
    explicit dependency, not each surface's separate one.
  tradeoff: >
    Fast to build (mostly a real code-move + a thin common interface, not new rendering logic)
    and low regression risk (each surface's actual pixels don't change). But it does NOT solve
    the operator's core "episode covers need real design variety like comicCover's 3 layouts"
    complaint by itself — episode-cover still has one layout after this move, just relocated.
    Real design-variety work for episode covers would still be a SEPARATE follow-up charter
    under this same package, not solved by unification alone.

- name: "B — build a genuinely shared design-registry + rendering core, porting/rewriting
    episode-cover onto the same Playwright-still pattern comicCover/videoCover already use"
  evidence: >
    Since 3 of 4 current consumption modes (comicCover, videoCover, and the companion-PNG path)
    are already Playwright-still-based OR could be, and the `pickDesign` pattern is proven
    working infrastructure in two live pipelines already, converting episode-cover's baked-video-
    frame use case to ALSO be Playwright-still-rendered (dropping the Remotion `AbsoluteFill`
    cross-fade approach) would let genuinely ALL FOUR surfaces share one real design-registry,
    one real rendering core, and immediately gain episode covers real multi-layout variety by
    construction (episode covers pick from the SAME registry comicCover/videoCover already use,
    extended with episode-shaped layouts).
  tradeoff: >
    Real, substantial rewrite risk: `ComicCover.tsx`'s multi-character layout logic (1/2/3+
    branches) has no current equivalent in the Playwright-still design components (checked:
    `HeroSpotlight` is single-character-only) — building that out is real new work, not a port.
    Also risks the baked-in-video-frame cross-fade transition (`EpisodeCover.tsx`'s fade-in/out
    over the first ~30 frames) either being lost or needing a genuinely new mechanism if the
    cover stops being a live Remotion component inside the video composition — this is a real
    behavior change to something that currently works, not a pure refactor.

- name: "C — keep episode-cover's own Remotion-native approach as its own permanent shape, but
    build a NEW multi-layout design registry natively for it (following the pickDesign PATTERN,
    not porting the existing Playwright components), and unify only at the package/API level
    like approach A, plus real new episode-cover layouts"
  evidence: >
    Combines A's low-risk unification (shared package, shared character substrate, shared
    registry PATTERN) with actually solving the design-variety complaint (real new Remotion-
    native layout components built FOR episode covers' actual constraints — multi-character
    support, cross-fade compatibility — rather than adapted from Playwright-still components
    that don't have those constraints solved). The `pickDesign.ts`/`pickVideoDesign.ts` code
    itself is small and mechanical (aspect-matching + override logic) — cheap to write a third,
    Remotion-flavored sibling rather than force episode-cover onto Playwright-still's shape.
  tradeoff: >
    Three real rendering approaches under one roof forever (Remotion for episodes, Playwright-
    still for comic-slides/HUD) rather than genuinely one — some future maintenance-cost
    argument for "why isn't this actually unified" persists. Requires writing 2+ new real
    Remotion-native cover layouts (not just wrapping existing code) to deliver the actual
    variety the operator wants — more new-build work than approach A, though real design work
    was always going to be needed regardless of which unification shape wins, per the operator's
    own instruction.
