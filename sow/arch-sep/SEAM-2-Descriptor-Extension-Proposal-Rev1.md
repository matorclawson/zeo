> **Created:** 2026-07-09 · **Last-updated:** 2026-07-09 · **Status:** `ACTIVE`
> _(§13 dated status header — backfilled 2026-07-09 per CLAUDE.md Rev 6; source of Created: (mtime). Header-only: content below is unchanged from the original.)_

# SEAM-2 — Descriptor Extension Proposal, Rev1  (design-first; needs Master's ruling)
**Stream:** SEAM-2 (verdict-repair). **Base:** `origin/main` @ `86ceb474`, seam-2 worktree, green baseline.
**Gate:** this is the design-first artifact. **No consumer converts until Master rules on §4.**

---

## 1. The reframe (verified — this is smaller and safer than "extend the schema")

Recon of the live bytes changed the shape of the job:

- **The descriptor is already multi-brand-native.** `@sa/brand-descriptor` v2
  (`schema.ts`) carries `meta`, `palette` (open record of named brand colors),
  `fonts` (display/serif/mono), a discriminated-union `watermark`
  (character|logo|text|**none**), `ground` (role→paletteRef + gradient), `chrome`
  (component arm = engine primitives claimed as brand; **svg arm = "new brand's
  chrome = svg drop + YAML, zero engine code"**), `links`, and an optional-whole/
  strict-within `formats` slice. Its philosophy is exactly SEAM-2's need: *the
  descriptor holds brand VALUES; each consumer colocates a contract validating
  engine vocabulary at load.*
- **A second brand already exists and is the render-verify target.**
  `content/definitions/brand/aipe-quackster.brand.yaml` is a complete, valid
  descriptor (JRPG-alchemy palette, own ground, own svg chrome, own formats).
  SEAM-2's DoD-mandated "second brand on screen" is already authored.
- **HUD's `buildHudBrand` (`hud-sm-shorts/src/brand/descriptor.ts`, 180 lines) is
  the proven consumption model** — descriptor in, HUD-shaped values out, fail-
  closed at load. SEAM-2 widens THIS pattern; it does not invent one.
- **The leak's single source is `designTokens.ts`** (not `colors.ts`, which is
  shadowed and dead — its own header says so). `designTokens` wraps `tokens.ts`
  HSL-triples into ready `hsl()` strings and is the sole `colors`/`typography`
  every engine consumer imports.

**Therefore SEAM-2 = (a) widen the colocated-adapter pattern to render/comic/
image/scenes, (b) wire descriptor injection into those render paths, (c) minimal
schema delta.** Not schema authoring.

---

## 2. The proposed conversion pattern (low-risk, byte-identity-provable)

Because ONE shadowed source (`designTokens`) feeds all engine consumers, the
conversion has a clean leverage point:

> **Per consumer group, a colocated brand adapter emits a `designTokens`-shaped
> object (`colors`, `typography`) FROM the active `BrandDescriptor`.** Consumers
> swap their *import source* (`import { colors } from "@sa/brand"` →
> `import { colors } from "./brand"`), and **keep every call site unchanged.**

Why this shape:
- **Call sites don't move** → per-file risk is near-zero; the diff is the import line.
- **SA byte-identity is provable** — the adapter reproduces today's `designTokens`
  values from SA's descriptor; the render of each surface must be byte-identical
  (the DoD's mechanical proof).
- **AIPE is the second-brand proof** — the same adapter, fed AIPE's descriptor,
  must render correctly-and-differently (eyes-verified), proving no SA token
  leaked, which is the exact test that would have caught this originally.
- Mirrors HUD: the adapter is `buildHudBrand` for the render/comic/image surfaces.

Adapters needed (one per consumer group; ~HUD-sized each): `render-remotion`,
`comic-*` (likely one shared `comic-primitives` adapter the others import),
`image` covers, `office-hours-scenes`. Each is its own commit, each render-verified.

---

## 3. The minimal schema delta I propose

Most of what the engine reads is already brand data in the descriptor (palette,
ground, fonts) OR *derived* (aliases + hsl-wrapping designTokens already computes:
`primaryLight`=accent, `backgroundCard`=card, `captionBg`=card, `white`, literal
`foregroundDim`). Those derivations stay in the adapter — they are not brand facts.

The genuine GAP: a few engine-consumed color roles are brand values but not yet
named in the descriptor as stable roles — chiefly `foreground` (SA near-black;
AIPE grimoire-ink), `sage`, `backgroundMid`. Relying on palette-key *names*
across brands is fragile (SA "navy" vs AIPE "arcaneViolet"), which is exactly why
`ground` already uses role→paletteRef. So:

> **Proposed delta:** add one optional `roles` slice to the schema — a role→
> paletteRef map (validated exactly like `ground`'s refs: every value must be a
> palette key) covering the render-engine semantic roles beyond `ground`
> (`foreground`, `sage`, and any surfaced during conversion). Optional-whole /
> strict-within, same pattern as `ground`/`formats`. Each brand's YAML fills it
> against its own palette; the adapter reads roles + palette and derives the rest.

This is additive, backward-compatible (SA/AIPE/HUD unaffected until they opt in),
and consistent with the two optional slices already in the schema. Exact role
list is finalized during conversion (surfaced per consumer) and reported, not
guessed up front.

---

## 4. Rulings requested (design-first gate — I stop here)

**R1 — the brand-palette vs adapter-derived boundary.** Proposed principle:
*only genuine brand colors live in the descriptor (palette + roles); aliases,
hsl-wrapping, and universal constants (`white`, `foregroundDim` literal) are
adapter-derived* (as `designTokens` derives them today). Confirm the principle,
and I apply it per role during conversion (reporting each classification).

**R2 — `pillarMaps` disposition (the one real fork).** `packages/brand/src/
pillarMaps.ts` is a *mix*: `PILLAR_ACCENTS` (brand colors) + `PILLAR_PRIMITIVE`/
`PILLAR_PALETTES` (engine atmospherics vocabulary) + `resolvePillarVisuals` (a
resolver fn), and its `Pillar` enum comes from `content-collections`. Options:
- **(a)** Add a `pillars` slice to the descriptor (brand picks an accent per
  pillar as paletteRefs); the atmospherics mapping + resolver stay colocated in
  `image` (engine facts). *Recommended* — cleanest brand/engine split, matches
  the ground/formats pattern.
- **(b)** Leave `pillarMaps` in `image` as engine logic that reads brand accents
  via the adapter (no descriptor slice). Least schema change; brand-accent-per-
  pillar stays engine-owned (weaker for multi-brand).
- **(c)** Treat pillars as `@sa/content` domain (the enum lives there). Largest
  refactor; out of SEAM-2 scope.
Your ruling.

**R3 — rename `@sa/brand-descriptor` brand-neutral?** It is the *contract*, not
SA's brand, and a second brand is now live — `@sa/brand-schema` (or similar) reads
truer. But a rename touches ~63 importers (a wide mechanical change). Options:
**(a)** defer the rename to a focused follow-up stream so SEAM-2 stays on the leak
(*recommended*); **(b)** fold it into SEAM-2. Your call on scope.

---

## 5. Open implementation question (post-ruling, not blocking the ruling)

**Descriptor injection into the render paths.** HUD receives its descriptor via a
Remotion bundler virtual module (`import raw from "virtual-active-brand.brand.yaml"`).
The comic/cover/scene render paths are invoked differently (make targets;
Playwright for covers). *How the active brand's descriptor reaches each render
path* — a per-render `brandId` param, a virtual module per path, or a resolved
descriptor passed on the render entry — is the load-bearing implementation
decision, and it likely intersects the §1b `process.cwd()`/`REPO_ROOT` render-path
work. I resolve this with a short render-invocation recon **after** the ruling,
before converting the first consumer — flagged now so it's visible, not to expand
this ruling.

---

## 6. Scope, honestly

This is per-consumer-adapter work (~HUD-sized, 4 groups) + a small schema slice +
injection wiring, each conversion render-verified against SA byte-identity AND an
AIPE second-brand render. Substantial but tractable, and exactly what SEAM was
chartered to finish engine-wide. The import-source-swap keeps per-file risk low;
the render is the verdict at each step.

**Sequence after your ruling:** declare-first hygiene on the 5 undeclared packages
(step 2 — ready now, independent of this ruling, one commit) → build adapters →
convert per package (render-verified, AIPE second brand, one commit each) →
`tokens.dead/` disposition per its `git log` (breadcrumb says "safe to delete") →
correction pointers for SEAM's chain + `BRAND-SEAM.md` + the Delta so the record
finally matches reality.

---
*End Rev1. Design-first: I hold at §4 for your ruling before any consumer converts.
The declare-first mechanical track (step 2) can run in parallel with your review —
it changes no brand logic, only makes the existing coupling honest.*
