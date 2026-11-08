**Created:** 2026-11-04 · **Last-updated:** 2026-11-04 · **Status:** ACTIVE

# Prof Rod visual system: study looseleaf, make our own chalk version, one system for site and studio

Operator, in the Architect's chat at about 02:14Z on 4 Nov 2026, verbatim:

> operator here, for profrod-site, we want to have our components for our distill.pub style content, i want that we study this library /Volumes/A/code/rodriveracom/looseleaf ... it has components in a drawn by hand style, our style is drawn with chalk on a chalkboard, but also we have components like notes, etc, perhaps one idea is that we make our own version where we keep the components, we improve them, we skin them more to our style and color palette, we replace for example the stickers and doodles with those in the style and universe and brand of profrod, 2d carboard cutout paper mario-like style, and with profrod, mator and quackster, and then we use it? I wonder if this can be consumer by dt-animationstudio too for charts and visual data, diagrams, etc. The goal would be also that we move from having hand-crafted components constantly reinventing the wheel towards having an actual visual system

## What the Architect found (read at 2026-11-04T02:23:21Z)
- looseleaf (rodriveracom/looseleaf, public, a copy of kevintngo/looseleaf, MIT for code, art and the Kevin Sans font):
  - React 19, Tailwind v4 and Radix, shipped as a shadcn registry;
  - 123 components, 61 blocks, 160 icons, 48 doodles, 88 stickers, and the Stubby mascot in 15 poses.
  - Its drawing engine, src/lib/ink with 107 recipes, consists of pure seeded TypeScript functions that write SVG colored by CSS tokens. It has no Math.random, Date or requestAnimationFrame. It keeps its own charts folder.
- The visual-system home already exists: rodriveracom/dt-animationstudio-visuals (@ducktyper/visuals).
  - Shared explainer visuals for Remotion, comic slides, profrod-site and the studio, in distill.pub style.
  - One component, many clocks: pure (visual, step, progress, theme), with no clock reads and no colors named in components.
  - Themes: profrod, profrod-board, rasa and zero-employee.
  - Consumers vendor it with make materialize.
  - Per the 1 Nov direction it is the shared-visuals home. The ducktyper seat absorbed it on 3 Nov.
- profrod-site is Astro 5, React 19 islands and Tailwind 3, with many Radix parts. dt-animationstudio keeps its own packages/episode-visuals, which is drift already recorded on 1 Nov.
- Brand rules that apply: profrod figures use the chalkboard (green with soft centre blur, chalk strokes, the two brand fonts, warm-yellow accent, the profrod.ai watermark); the cast and brand facts come from the engine (brands/profrod); no hand-invented brand facts or cast drawings.

## Architect's recommendation
Yes. One visual system in dt-animationstudio-visuals: port looseleaf's ink engine and its editorial components (notes, callouts, marks, paper objects, stickers) into it, under the existing purity and theme rules. The Prof Rod chalk skin is a theme. The stickers and doodles become Prof Rod, Mator and Quackster cut-outs. profrod-site, dt-animationstudio and the studio consume it the same way. looseleaf stays a reference and is not maintained as a second system.

## Order
To the ducktyper seat: msg-architect-arch-ducktyper-looseleaf-visual-system-study-20261104. A study memo with a decision list and the first vertical slice, due 07:00Z on 4 Nov.
