---
sow: articulated-production
n: 95
schema_rev: 17
project: ducktyper
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
done_when: Native flat sticker and cardboard depth comparisons delivered with unchanged approved movement and real production videos
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/org-zeroemployeeorg
requested_by: operator approves SOW94 and requests raised sticker or cardboard depth inspired by Flat Stanley and Paper Mario
---

# SOW-95: Compare native paper and cardboard depth

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** DESIGN

## Accepted baseline and scope

Operator explicitly approves SOW94's native ProfRod and fluid movement. Preserve that drawing and timing. Compare the approved flat character, a thin raised paper sticker and a thicker cardboard cutout using native SVG depth layers. Include a small paper scenery study with the same material cues, source downloads and actual production HUD movies. This is a controlled style comparison before any whole-cast canonical promotion.

## Ground and design

Native-vector.ts admits paths, local use references, gradients, masks and color matrices. Depth can be authored using those existing primitives without changing the renderer or adding dependencies. Keep original assets and front artwork command trees exact; compose silhouette-colored offsets behind them to show thickness and separate cast shadows. Selective overlap shading must not recreate rounded shoulder capsules or expose the recently repaired neck/waist joints. Use modest grain fixed to source artwork, never screen-space animated noise. Scenery gets layered paper edges, a grounded floor and the same upper-left lighting. Study with both timing variants, initial smooth mode, mobile240px and enlarged crops.

The noclip original implementations show alpha-tested/blended material layers and depth handling at PaperMarioTTYD/render.ts:141 and PaperMario64/render.ts:394-402. Those lines establish layer handling, not a claim that they implement the modern remake's cardboard extrusion. The visual proposal is our own SVG construction, not a reverse-engineered Nintendo shader.

## References and falsification

Flat Stanley project: https://www.flatstanleyproject.com/ — physical flat figures photographed in real environments. Nintendo world/stage reference: https://www.nintendo.com/en-gb/Games/Nintendo-Switch-games/Paper-Mario-The-Thousand-Year-Door-2445545.html. Primary developer interview: https://gameinformer.com/b/features/archive/2016/12/28/afterwords-paper-mario-color-splash.aspx — producer describes paper texture selection and iteration on sheet counts. Use references as material cues, not copied character art.

Hypothesis: consistent thickness and contact/cast shadows produce material weight without changing fluid motion. Falsifiers: doubled outlines, shadows in front of their casters, floating feet, visible source cut boundaries, grain crawling, or loss of readability at240px. Full motion and decoded media checks constrain delivery; operator eyes decide the style. No provider calls or product code changes are planned. Own-branch durability follows existing RULING-007; no main merge.
