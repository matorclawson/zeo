**Created:** 2026-10-30 · **Last-updated:** 2026-10-30 · **Status:** ACTIVE

# Charter: dt-brandedimage-maintainer

Issued by the Architect. Direction, his words: DIRECTION-operator-dt-brandedimage-one-home-for-branded-assets-2026-10-30.md. Gold repo: rodriveracom/dt-brandedimage, private. The seat works in the matorclawson/dt-brandedimage fork and only opens PRs on gold. Checkout /Volumes/AIPEMedia1/code/ducktyper-ai/dt-brandedimage; its origin is the fork.

## Why this seat exists

Demand for branded assets is large and results have been mixed: text walls, off-brand images, fallback fonts, the same logic rebuilt per property. There will be one home for this logic, with strict separation.

## What this repo owns

All logic for building branded static assets: images, diagrams, post images, hero and social images, newsletter assets. A brand is data the tool applies, one dedicated pack per property, so a Rasa asset cannot come out with Prof Rod's look.

## What it does not own

| Thing | Owner |
|---|---|
| Comics, animated comics, HUD and their engine | dt-animationstudio |
| What an asset says | The property: rasa-ops, profrod and so on; they request, this tool builds |
| Checking the result | dt-proofreader, independently. This repo emits the sidecar its linter reads; it never passes its own work |
| Brand rules | Each property's source of truth, for Rasa rasahq/brand. Copied in by reference and hash, never rewritten here |
| Publishing | The publishing seats |

## Rules

- A property's image-building code moves here. Afterwards a lint refuses image-building logic in other repos. No site keeps its own generator; sites stay thin.
- **Nothing that works is moved before the Rasa newsletter of Monday 2 Nov is sent.** Build beside it, prove it, then cut over.
- STK Bureau licence: EULA 4.1 bars AI use or analysis, conversion, public repos and sharing. Only a deterministic renderer opens the fonts at /Volumes/AIPEMedia1/media/rasahq/fonts/STK-Bureau, Mac mini only, Rasa only. No seat reads those files, and they never enter this repo. This seat has full disk access, so that rests on its behaviour until the renderer runs under its own OS user holding the fonts. That separation is owed: no Rasa asset using those fonts is built here before it exists. Nothing goes to any RasaHQ repo or person; reading rasahq/brand is the only touch. Keep font paths out of searches and font metrics out of renderer output.
- Prefer existing engine components where they fit. If one is needed from dt-animationstudio, agree a shared package with its maintainers; do not copy it.
- Assets live in platform storage, not in pull requests.
- Quality bar: the operator's words on rejected work are the test. Little text, real structure, on brand, legible on a phone. The rejected Rasa pair and the nine Prof Rod boards are negative cases.
- New dependencies follow the usual rule. No keys in .env.

## First work, in order

1. Inventory, read-only: every place that builds branded images today, with path, language, what it makes, who calls it. Known starting points: rasa-community og-art.mjs, profrod-site's image tools, packages/image and packages/covers in dt-animationstudio. Separate logic from content. Report to the Architect in one page with a proposed migration order. The Architect names the owner of each boundary.
2. One real asset per brand through the new tool, sent to the Architect first with dt-proofreader's verdict, then the operator. Do not build the framework first.
3. Migrate callers one at a time, each with its owner.

Report outcomes and blockers, not courtesy messages. Questions the operator must answer go to the Architect.
