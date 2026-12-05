---
name: In-Universe About Page
overview: Rebuild `/about` as a Rod-led, in-universe introduction that establishes his credibility, connects his work to one coherent research program, introduces Prof Rod, Mator, and Quackster as teaching tamagotchis, and sends visitors into the site’s lessons and content.
todos:
  - id: rebuild-about
    content: Rewrite the About page narrative and section architecture around Rod, receipts, and the ZEO thesis
    status: completed
  - id: apply-universe
    content: Implement the classroom visual system and character introduction with responsive, accessible motion
    status: completed
  - id: sync-seo
    content: Synchronize client and prerendered About metadata
    status: completed
  - id: verify-page
    content: Run repository checks and visually validate desktop/mobile About layouts
    status: completed
isProject: false
---

# In-Universe About Page

## Narrative and conversion
- Recompose [`src/pages/About.tsx`](src/pages/About.tsx) as a paced classroom story: human Rod first, his research question and operating evidence second, then the teaching tamagotchis and their roles, ending with a clear invitation to explore the curriculum/content.
- Keep claims inside the supplied receipts: 15+ years in production ML, ITAM/Rasa/Nebius, enterprise and founder experience, publications, five languages, and the agent organization he operates. Present Zero-Employee Organizations as the umbrella thesis, define the zero as an asymptote, and frame it as leverage for the small.
- Replace the generic credential list with a compact “field notes / evidence” treatment and connect the portfolio as one universe rather than a CV dump.

## In-universe visual system
- Build the page from the established classroom vocabulary: chalkboard thesis panels, paper-grain sections, index-card evidence, halftone human portrait, chalk marks, routed annotations, and restrained scroll reveals.
- Reuse the character/lore conventions from [`src/components/home/TheClassSection.tsx`](src/components/home/TheClassSection.tsx) and the human-photo treatment from [`src/components/home/RodStrip.tsx`](src/components/home/RodStrip.tsx).
- Introduce Prof Rod as the teaching avatar, Mator as the visiting builder, and Quackster as the visiting alchemist; keep human Rod visually and narratively primary. Use existing character assets/components, static completed states for reduced motion, semantic headings, useful image alt text, and responsive layouts that retain the story on mobile.
- Add only small page-local subcomponents/data structures where they make [`src/pages/About.tsx`](src/pages/About.tsx) easier to scan; avoid a new content system or brand surface.

## Discovery and verification
- Align the `/about` client metadata with the crawler-facing entry in [`scripts/prerender.mjs`](scripts/prerender.mjs), emphasizing Rod Rivera, Zero-Employee Organizations, and the teaching universe without unsupported claims.
- Verify the redesign with lint, typecheck, tests, production build/prerender, and discovery checks via `make verify`.
- Run the site locally and inspect `/about` at desktop and mobile widths, including reduced-motion behavior, visual hierarchy, clipping, character balance, and the final explore-content links.