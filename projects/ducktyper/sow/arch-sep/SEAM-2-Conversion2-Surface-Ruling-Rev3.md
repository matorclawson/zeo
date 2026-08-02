---
sow: arch-sep
project: ducktyper
rev: c
created: 2026-07-12
updated: 2026-07-12
supersedes: b                    # SEAM-2-Conversion2-Surface-Ruling-Rev2.md (Master ruled E.1-E.7 there; the operator then raised a descriptor-architecture direction that revises the KEY SHAPE, routed here to Master + Sparring)
schema_rev: 11
status: RULING-REQUESTED
lifecycle: ESCALATION
addressed_to: master + sparring   # operator routed this architecture call to BOTH (Master's CTO view + Sparring's strategy view)
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-seam-2
branch: feat/seam-2-brand-token-data
last_host: riverar
last_head_sow_repo: 38e2626                                   # sows local HEAD (rev-b; unpushed, rides next batch)
last_head_work_repo: sovereignagents-platform@9d94078c
issue_first: true
# No code ledger: a DECISION-REQUEST on architecture. Nothing claimed SHIPPED. Authoring HELD.
---

# SEAM-2 — Conversion #2 surface, rev c · descriptor color-MODEL decision (→ Master + Sparring)

> Master ruled E.1-E.7 (rev-b): a `roles` slice, role→per-brand palette ref, scoped to the 6
> consumed general roles. Before authoring, the **operator raised an architecture direction** — and
> flagged it explicitly as an *opinion to adjudicate, not a directive*: model the descriptor by
> WHERE a color is used (usage sites the product prescribes), not by abstract color role, and let
> each brand fill each site. He routed it to **Master + Sparring** and asked for an industry-practice
> brief ("how do top animation pipelines like Pixar do it"). This rev files that decision-request.
> **Authoring stays HELD** until the color-model is adjudicated — it changes the descriptor's public
> shape, which is a shared contract across all six packages, so it is not a stream-local call.

## A. The operator's proposal (lead option, verbatim intent)
Do not enumerate every abstract color in the descriptor. Instead:
- **The product prescribes the USAGE SITES** it requires — "speechbubble bg", "speechbubble text",
  "margin/panel border", "caption text", etc. Each is a slot the render needs filled.
- **Each brand FILLS each site** with a value (or a reference to its own declared palette). "The
  product prescribes what's required; the brand provides what they want to see in each key."
- Optionally, **one section declares the brand's named colors** (a palette), and the site-sections
  reference it. But the descriptor must NOT be forced to specify every color available.
- **This enables experimentation:** switch `speechbubbleBg` blue→red, switch the bubble text
  black→white, re-render — because each is a named, brand-fillable site.

## B. Byte-ground (what the recon proves — AS4-USAGE-SITE-RECON-13)
- **The `comic` slice ALREADY IS this model.** Its keys are usage sites (`bubbleBg, thoughtBg,
  shoutBg, panelBorder, captionBg, captionText, narratorBg, narratorText`), each a per-brand palette
  ref. So the operator's model is not new architecture — it is the comic-slice pattern extended to
  the general surface. And it exposes a concrete gap: there is a `bubbleBg` key but **no
  `bubbleText`** — bubble text is `colors.foreground` hardcoded (`SpeechBubble.tsx:203/222/318/531`).
  The operator's own experiment names the missing site.
- **The 110 general `colors.*` usages in comic-primitives split THREE ways** (this is the crux):
  1. **True semantic sites** (stable, few): SpeechBubble text→`foreground`; panel/frame bg→
     `background`; footer/label text→`foregroundMid`; panel border→`panelBorder`. Map cleanly to
     usage-site keys.
  2. **Semantic MAPS** (content-category→color): `PILLAR_ACCENTS` (`ComicCover.tsx:52`:
     `architecture→primary, business-case→terracotta, metrics→navy, community→primaryLight`) and
     `SLIDE_TYPE_ACCENTS` (`ComicFrame.tsx:22`: `hook→primary, cta→accent`). **This resolves Master's
     E.6:** `navy`/`terracotta` are NOT decorative one-offs — they are values in a content→color map,
     which is itself a candidate for per-brand configuration (a brand mapping its pillars to its own
     register). A map is neither a flat "site" nor a raw palette entry.
  3. **Derived/compositional**: `OutroSlide` gradient bars, `NarrativeStage` radial washes with alpha
     suffixes (`${colors.primary}1A`), `SfxNode`. The §3.1 "adapter derives" class — these do not want
     to be flat descriptor keys at all.

## C. Industry-practice brief (researched, 2026-07-12; sources in §G)
**Design tokens (UI / multi-brand theming) — a three-tier model.** The established practice layers
tokens as *primitive* (raw palette values, no intent — the brand's colors), *semantic/alias*
(intent/role — "text-default", "surface-card", "action-primary", referencing primitives), and
*component* (per-component slots referencing semantic tokens). The reference chain always points
component → semantic → primitive; components should not read primitives directly. Multi-brand /
theming works by **remapping the semantic layer onto different primitives** — the semantic token
keeps its name and points somewhere new, so nothing downstream changes (this is precisely the
operator's "prescribe the slot, brand fills the value"). Two caveats matter for us: (i) practitioners
warn against jumping straight to component-level naming before the primitive palette is stable; and
(ii) an explicit exception — data-visualization and illustration sometimes need *direct palette
access* where a semantic mapping doesn't fit. Our byte-split maps onto this exactly: class-1 sites =
semantic/component tokens; class-2 pillar-maps + class-3 gradients = the data-viz/illustration
"raw-palette-access" exception.

**Film pipelines (Pixar / USD) — a base-default + non-destructive override model.** USD assets carry
a *default* variant, with all other variants as *modified versions of the default* — a variant can
tweak or override any value without starting from scratch, and an art director can swap a color for
one shot non-destructively without touching the rest of the sequence (layered "opinions", strongest
wins). The lesson for us: keep **SA as the canonical default descriptor**, and treat **AIPE (and
future brands) as overrides** that fill the same named sites with their own values — and the
operator's "swap a site's value and re-render" experiment is exactly USD's per-shot variant swap.

**Convergence:** both traditions say the same thing the operator said — *name the slots the product
requires; let each brand/shot fill them; don't enumerate every color centrally* — and both warn that
a minority of usages (data-viz maps, compositional/derived colors) don't belong as flat semantic
slots and need a palette-direct or adapter-derived escape hatch.

## D. How this revises Master's rev-b ruling (E.4/E.5)
Master's E.5 ratified a `roles` slice, role→per-brand ref (SA `roles.primary→primary`, AIPE
`roles.primary→arcaneViolet`) — which IS the *semantic tier* of the three-tier model. The operator's
refinement is about the KEY VOCABULARY of that tier: name keys by **usage-site/component intent**
(`speechbubbleText`, `panelBg`) rather than **abstract color role** (`primary`, `secondary`). The
mechanism Master ruled (per-brand palette ref, never-fabricate, §3.1 derivations in-adapter) is
unchanged and correct; the open question is the naming/granularity of the semantic keys, plus where
the class-2 maps and class-3 derived colors land. E.6 is resolved by the recon (B.2). E.7
(comic-episodes `primary`→retrofit as a separate gating unit) stands regardless of the model chosen.

## E. The decision for Master + Sparring
1. **Key vocabulary:** usage-site/component keys (`speechbubbleBg`, `speechbubbleText`, `panelBg`,
   `captionText`…) — the operator's model, matching the shipped comic slice — OR abstract semantic
   roles (`primary`, `foreground`…) per Master's E.5 — OR both tiers (semantic roles that sites
   reference)? Design-token practice would say: primitives (brand palette) + semantic roles +
   component/site tokens, but scoped to what's consumed.
2. **The class-2 pillar/slide accent MAPS:** a distinct per-brand slice (content-category→palette
   ref, brand-configurable), or resolved through the semantic roles they currently point at
   (`architecture→primary`)? (Strategy question: is "which color is my architecture pillar" a brand
   fact worth exposing, or an engine default?)
3. **The class-3 derived/compositional colors:** confirmed adapter-derived (§3.1), not descriptor
   keys — gradients/alpha are computed from the resolved sites/palette. (Believe so; confirming.)
4. **Scope of the model:** comic packages now, or is this the general descriptor color-model for all
   six packages / the whole engine (this decides whether it's a SEAM-2 slice or a broader charter)?
5. **The experimentation workflow:** is "swap a site value, re-render" a plain descriptor-edit loop
   (already possible once sites exist), or does it want tooling (a variant/override layer, USD-style)?
   Strategy call on how far to invest.

## F. My lean (a stream's recommendation; defers to Master + Sparring)
A three-tier shape, scoped to consumed surface, is the convergent answer and I lean to it:
- **palette** (primitive, per brand — already exists) — raw brand colors, register-named is FINE
  (AIPE keeps `arcaneViolet`); this is the primitive tier.
- **a site/semantic slice** (the tier Master's `roles` ratified) — keyed by the operator's usage-site
  intent where a site is real and stable (`speechbubbleText`, `panelBg`, `bodyText`…), filled per
  brand by palette ref. Add the missing `bubbleText`-class sites the recon found. This is minimal in
  the doctrine sense: only the sites actually consumed.
- **pillar/slide accent MAP** (class-2) — its own small per-brand map slice (content→ref), because
  it's a genuine brand-configurable mapping, not a flat site; this is where `navy`/`terracotta`
  home for SA and where AIPE supplies its own (the operator's brand-taste fill, never fabricated).
- **derived/compositional** (class-3) — adapter-derived (§3.1), no descriptor keys.
- **SA = canonical default; AIPE = override** (the Pixar variant lesson) — same site names, brand
  values, fail-closed if a required site is unfilled.
This keeps §3.1 (descriptor = brand facts, adapter derives), matches both the comic slice AND
industry practice, and keeps AIPE's register identity. But the site-vocabulary granularity + the
map-slice question are genuinely Master+Sparring's; I recommend, I do not decide.

## G. Sources (for Sparring to verify — 2026-07-12)
- Design-token three tiers + component→semantic→primitive chain: designsystemproblems.com token-tier
  system; contentful.com design-token system; figma.com resource-library/design-tokens; midrocket,
  uiscanner, alwaystwisted (naming). Multi-brand = remap semantic→primitive; warn against
  component-first naming; data-viz/illustration = primitive-access exception.
- Pixar/USD variant + non-destructive override + art-director per-shot color swap:
  renderman.pixar.com/stories/pixars-usd-pipeline; openusd.org intro (composition/variants);
  SIGGRAPH '21 "UsdShade in the Pixar Pipeline" (default variant + modified-variant overrides).

## H. State / carry-forward
- Adapter contract SHIPPED + pushed. Unaffected.
- Descriptors located + read in full (`content/definitions/brand/{sovereign-agents,aipe-quackster}.brand.yaml`).
- rev-a `ab54efe`, rev-b `38e2626` local (unpushed, ride next batch); this rev-c supersedes rev-b.
- **Authoring HELD** pending the color-model adjudication. On decision: author the ratified slice(s)
  schema-first (both brand fills, never-fabricate) → general adapter surface + comic swap, Parts A-C
  + bundle-completes, alias KEPT → comic-cluster pixel D-verdict (now exercising AIPE resolution).
- E.7 comic-episodes `primary`→retrofit: separate gating unit, unchanged by this decision.
- Not mine: atmospherics STOP-gate; alias-delete; the naming/§5-ledger items with Master.
- Blocks: AS4-BOOT-01 … -RULING-SOW-FILE-12, -USAGE-SITE-RECON-13.

## I. Changelog
- **rev c — 2026-07-12:** operator raised a descriptor color-MODEL direction (usage-site keyed, brand
  fills, don't enumerate every color) as an opinion for adjudication; routed to Master + Sparring with
  a researched industry brief (design-token three tiers; Pixar/USD variant-override). Recon resolved
  E.6 (navy/terracotta are pillar-accent MAP values, not decorative). Documented the three-way usage
  split (sites / maps / derived), how the model revises E.4/E.5's key vocabulary (mechanism
  unchanged), the decision points, and a lean (three-tier, scoped, SA-default/AIPE-override).
  Authoring HELD; supersedes rev-b.
