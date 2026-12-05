---
name: Multi-brand studio separation
overview: "Treat ducktyper as a Pixar-style shared studio engine and each brand as an extractable franchise package. Deliver full end-state dual production: Zero Employee Organizations and Prof Rod can each go brief → IR → chalk/workshop-distinct Remotion episode, including brand-owned outros."
todos:
  - id: brand-package-contract
    content: Define Brand Package Contract under brands/<id>/; extend select.ts registry + schema outro/links; document BRAND-PACKAGE.md
    status: completed
  - id: seam2-outro-descriptordrive
    content: Descriptordrive OutroSlide/outroConfig + finish SEAM-2 leaks (covers/preview hardcoded SA strings)
    status: completed
  - id: content-ir-brandId
    content: Show-scoped content trees; brandId on brief/episode; IR meta.brandId; narrative-author brand-aware series/CTA; dt --brand passthrough
    status: completed
  - id: franchise-zero-employee
    content: Move ZEO into brands/zero-employee with zeo-plaque outro treatment and correct socials
    status: completed
  - id: franchise-profrod
    content: "Create brands/profrod: port descriptor, chalk shapes/motion, fonts; chalk-classroom full outro treatment"
    status: completed
  - id: gate2-dual-render
    content: Dual-brand Gate 2 render proof + capability report + docs/CLI/AGENTS updates + verify gates
    status: completed
isProject: false
---

# Multi-brand studio separation (full end state)

## Studio model (answer to “what would Pixar do?”)

Pixar separates **studio technology** from **franchise look**:

| Studio layer | Franchise layer |
|--------------|-----------------|
| Cameras, lighting tools, editorial pipeline | Art bible, color script, end titles, props |
| Shared performance systems (rigs, lip sync) | Wardrobe / set dressing / world for *this* show |
| One shot pipeline | Show selected at slate time |

**Binding rule (RULING-062 + SEAM):** ducktyper owns *mechanism*; brands own *facts and treatments*. The engine never hardcodes “Zero Employee Organizations,” social URLs, or a single outro layout. A second brand on screen is the proof (already stated in [docs/BRAND-SEAM.md](docs/BRAND-SEAM.md)).

**Chosen packaging (Hybrid, extractable):** introduce a **Brand Package Contract** under [`brands/<id>/`](brands/) inside this monorepo as the day-to-day franchise home. Each package is relocatable to its own repo later by changing a registry path — not by rewriting the engine. Prof Rod values/assets are **ported from** [`profrod-site`](file:///Users/riverar/repos/rodriveracom/profrodai/profrod-site) (tokens, ChalkShapes, motion/*, `profrod.brand.yaml`, fonts), not silently merged into `content/definitions/brand/`. Legacy YAML under `content/definitions/brand/` becomes a compatibility shim that re-exports or points at `brands/`.

```mermaid
flowchart TB
  subgraph studio [Ducktyper engine]
    Brief["brief + brandId"]
    Author["narrative-author / LLM"]
    IR["episode IR + meta.brandId"]
    Compile["compiler / materializer"]
    Host["Remotion host + chrome/outro dispatcher"]
  end
  subgraph franchises [Brand packages]
    ZEO["brands/zero-employee"]
    PR["brands/profrod"]
  end
  Brief --> Author --> IR --> Compile --> Host
  ZEO -->|"descriptor + chrome + OutroZEO"| Host
  PR -->|"descriptor + chalk chrome + OutroClassroom"| Host
```

---

## Target brands

| Brand id | Name | Handle / URL | Room (from [PROFROD-VISUAL-IDENTITY-v1](file:///Users/riverar/repos/rodriveracom/profrodai/org/brand/PROFROD-VISUAL-IDENTITY-v1.md)) |
|----------|------|--------------|------|
| `zero-employee` | Zero Employee Organizations | `@zeroemployeeorg` / zeroemployee.org | Workshop — orbitals, teal, atomic orange, plaque outro |
| `profrod` | Prof Rod | `@profrodai` / profrod.ai | Classroom — chalk, filmstrip, sweater red / chalkboard green, **full chalk end treatment** |

`aipe-quackster` remains a HUD proof brand only; not a primary episode slate in this plan.

Shared characters stay in [`content/definitions/characters/`](content/definitions/characters/); brands differ by **universe dressing** (watermark, chrome, outro, palette), not by forking bibles yet (defer brand-keyed canon until a separate RULING-011 decision).

---

## Phase A — Brand Package Contract + selection

**Package shape** (`brands/<id>/`):

- `<id>.brand.yaml` — descriptor (schema from [`packages/brand-descriptor/src/schema.ts`](packages/brand-descriptor/src/schema.ts))
- `public/brand-chrome/...` — SVG/static chrome for the `svg` chrome arm
- `src/treatments/` — Remotion React: outro (+ optional chrome components claimed by YAML `component` refs)
- `package.json` name e.g. `@brands/zero-employee`, `@brands/profrod`

**Selection upgrades** in [`packages/brand-descriptor/src/select.ts`](packages/brand-descriptor/src/select.ts):

- Resolve brand id → package root via registry (default scan `brands/*/`, plus optional `SA_BRAND_PACKAGE_ROOTS` for external checkouts)
- Keep single env write/read discipline: `--brand=<id>` sets `SA_ACTIVE_BRAND`; virtual alias still injects the active YAML
- Support `SA_BRAND_PATH` for one-off absolute descriptor load (RULING-062 cross-repo validation)

**Schema additions** (optional slices, fail-closed at consumer):

- Expand/normalize `links` (already present) as the only source of handles/URLs
- New **`outro` slice**: `treatment` ref (engine/franchise registry key), copy knobs (episode label, CTA, sponsor policy), flags for plaque/sponsors vs chalk classroom
- Chrome remains optional; Prof Rod *declares* chalk SVG/component chrome rather than inheriting ZEO starburst/radar

**SEAM-2 burndown (blocking):** remove hardcoded brand strings from [`OutroSlide.tsx`](packages/comic-primitives/src/OutroSlide.tsx) / [`outroConfig.ts`](packages/comic-primitives/src/outroConfig.ts) (today mixes `@profrodai` with `zeroemployee.org`), finish covers/preview off `@sa/brand` tokens, drive defaults only from the active descriptor.

---

## Phase B — Content + IR: brand on the slate

Content is **show-scoped** so franchises can split cleanly:

```
content/shows/zero-employee/{briefs,episodes,protocols,daily-posts}/
content/shows/profrod/{briefs,episodes,protocols,daily-posts}/
```

(Existing root `content/episodes` etc. migrate or get thin redirects; fixtures updated.)

**Frontmatter:** required `brandId` on brief / episode / protocol / daily-post; validated against registered brands at content-gen / compile.

**Authoring** ([`packages/narrative-author/src/brief-to-episode.ts`](packages/narrative-author/src/brief-to-episode.ts)):

- Stop hardcoding `series: "Zero Employee Organizations"`
- Load brand `meta.name` + default CTA URL from the selected brand package
- LLM labeling stays brand-agnostic; orchestrator seed may pass brand room metaphor for voice (classroom vs workshop) without mixing IR purity

**IR** ([`docs/IR_SPEC.md`](docs/IR_SPEC.md), [`packages/episode-ir/src/schema.ts`](packages/episode-ir/src/schema.ts)):

- Add `meta.brandId` (provenance + cache key with `sourceHash`)
- Compiler remains otherwise brand-neutral; pillar/palette stay content vocabulary, with brand `pillarPrimitives` applied at **render** via descriptor (already on ZEO YAML)

**CLI:**

- `dt episode-preview|compile|materialize|render --episode=... --brand=<id>` (brand defaulted from episode frontmatter when present)
- Same for HUD / animated-comic / image-cover
- Pass-through must set `SA_ACTIVE_BRAND` before Remotion (mirror HUD [`render.mjs`](packages/hud-sm-shorts/src/render/render.mjs))

Operator ritual:

```bash
dt episode-render --episode=<slug> --brand=profrod
dt episode-render --episode=<slug> --brand=zero-employee
```

---

## Phase C — Zero Employee franchise package (extract in place)

Move current SA identity into `brands/zero-employee/`:

- Port [`content/definitions/brand/zero-employee.brand.yaml`](content/definitions/brand/zero-employee.brand.yaml)
- Claim existing chrome component refs (starburst, radar, grid, noise, claw-chevron) — components stay in engine/render-remotion as **mechanisms**; occupancy stays YAML
- **`outro.treatment: zeo-plaque`**: current plaque/sponsors/social layout, but all copy/links/gradients from descriptor `links` + `outro` (fix the mixed defaults in `outroConfig.ts`)
- Social truth: `@zeroemployeeorg`, zeroemployee.org (not profrod handles)

---

## Phase D — Prof Rod franchise package + chalk classroom world

Create `brands/profrod/` by porting from profrod-site + visual identity spec:

| Source | Destination |
|--------|-------------|
| [`content/config/profrod.brand.yaml`](file:///Users/riverar/repos/rodriveracom/profrodai/profrod-site/content/config/profrod.brand.yaml) | `brands/profrod/profrod.brand.yaml` (complete `formats` if HUD needed; full `comic`/`roles`/`outro`) |
| `src/brand-local/tokens.ts` | Already encoded as palette; keep YAML authoritative for engine |
| `primitives/ChalkShapes.tsx`, `motion/*` | Brand package Remotion-safe modules (no site-only Astro/CSS dependency) |
| Fraunces + Routed Gothic | Brand package fonts / link-fonts path |
| Character watermark `profrod` | Existing assets registries in ducktyper `@sa/assets` |

**Visual distinction checklist (viewer must tell rooms apart in ≤1s):**

- Accent: Sweater Red vs Atomic Orange; structure: Chalkboard Green vs Retro Teal
- Motifs: chalk atom/orbit/starburst, filmstrip, index card, gold star, red margin — **never** ZEO orbitals as layout chrome
- Typography: Fraunces teaching register where outro/titles call for it
- Watermark: Prof Rod character

**`outro.treatment: chalk-classroom` (full production end treatment):**

- Chalkboard Green board + wood-frame feel; chalk write-on title (`ChalkLine` / write-on)
- Filmstrip beat for “next / watch / follow”
- Gold star as earned mark (no confetti)
- Handle `@profrodai`, URL `profrod.ai`, platforms from descriptor `links`
- No ZEO premium plaque / Nebius-style default sponsors unless Prof Rod’s own `outro` sponsors are authored
- Optional chalk dust / eraser puff as sting — brand-owned, not engine-default

Engine host: single `BrandOutro` dispatcher in comic-primitives that loads the treatment registered by the active brand package (fail-closed if `outro` slice missing when composition requests an outro).

---

## Phase E — Pipeline proof + gates

1. **Capability report:** both brands pass `brand-capability-report` for comic (+ HUD if claimed)
2. **Gate 2 renders:** same fixture episode compiled once; render twice with `--brand=zero-employee` and `--brand=profrod` — frames must differ in palette, chrome, and outro
3. **Authoring proof:** brief with `brandId: profrod` → episode with correct `series`/CTA → IR `meta.brandId` → chalk outro MP4
4. **Docs:** update [BRAND-SEAM.md](docs/BRAND-SEAM.md), [BRAND-ENGINE-BOUNDARY.md](docs/BRAND-ENGINE-BOUNDARY.md), [IR_SPEC.md](docs/IR_SPEC.md), [CLI.md](docs/CLI.md), AGENTS.md brand table; add `docs/BRAND-PACKAGE.md` (contract + extract-to-repo steps)
5. **Gates:** `dt agent-smoke` / `dt verify`; acceptance grep for `@sa/brand` in engine packages continues toward zero; ban hardcoded brand URLs in engine sources

---

## Explicit non-goals (this program)

- Splitting ducktyper git remotes in this wave (packages are extract-*ready*, not extracted)
- Brand-keyed duplicate character bibles (shared canon until separately ruled)
- Porting the full Astro marketing site into Remotion (only classroom **video** DNA: chalk, filmstrip, outro, HUD/comic chrome)
- Making AIPE a comic production brand

---

## Risk notes

- Remotion bundling must resolve brand-package treatments via the same virtual-brand / alias discipline as YAML (prove on vite + remotion + webpack loaders — SEAM “three-loader lesson”)
- `OutroSlide` is large and SA-shaped; prefer **dispatcher + two treatments** over endless conditionals
- Content migration of existing episodes needs a one-time `brandId: zero-employee` backfill
