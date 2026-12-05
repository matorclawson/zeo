---
name: SOW-28 shareability
overview: "Complete RULING-033 A1(a) queue items 1–4: fix and wire per-route prerender (including OG image siblings), ship the social-tag set, rebuild navigation as one pass (nav/footer/dock/`/sitemap`), and generate sitemap.xml + llms.txt from content with behavioral checks in `make verify`."
todos:
  - id: fix-og-siblings
    content: Fix buildHead OG/Twitter image siblings from real asset type/dims/alt; prove dist bytes on static + article routes
    status: completed
  - id: wire-prerender
    content: Wire prerender into make build; expand routes (sitemap, lessons, workflows)
    status: completed
  - id: nav-pass
    content: Rebuild Navigation + Footer per RULING-032; add floating dock + /sitemap page; mount in App
    status: completed
  - id: gen-sitemap-llms
    content: Generate dist/sitemap.xml and dist/llms.txt from collections; remove public fossils
    status: completed
  - id: verify-checks
    content: Add scripts/check-discovery.mjs and hook into make verify; run make verify to green
    status: completed
isProject: false
---

# BUILD SOW-28 — queue items 1–4

Authority: [RULING-033 A1(a)](file:///Users/riverar/repos/rodriveracom/profrodai/org/projects/profrod-site/ruling/RULING-033-the-link-that-never-previewed.md) items 1–4, [RULING-032](file:///Users/riverar/repos/rodriveracom/profrodai/org/projects/profrod-site/ruling/RULING-032-the-information-architecture.md) §1/§2 + A1(c)/A2, [RULING-034](file:///Users/riverar/repos/rodriveracom/profrodai/org/projects/profrod-site/ruling/RULING-034-the-discovery-layer.md) §1–§4. Work in [profrod-site](file:///Users/riverar/repos/rodriveracom/profrodai/profrod-site).

**Out of this SOW:** content linter (queue 5), Routed Gothic, Thoughts carousel, media conversion, `/school` CTA structure (already shipped).

```mermaid
flowchart LR
  content[content collections] --> gen[prerender.mjs]
  vite[vite build] --> distHtml[dist/index.html]
  distHtml --> gen
  gen --> heads[per-route index.html]
  gen --> sitemap[dist/sitemap.xml]
  gen --> llms[dist/llms.txt]
  heads --> verify[make verify checks]
  sitemap --> verify
  llms --> verify
```

---

## 1. Pre-render + social tag set (queue 1–2)

**Defect:** [`scripts/prerender.mjs`](scripts/prerender.mjs) `buildHead` updates `og:image` / `twitter:image` but leaves template siblings from [`index.html`](index.html) (`og:image:type|width|height|alt`, `twitter:image:alt`) describing the default 1200×630 PNG.

**Fix in `buildHead`:**
- For each route image, set the coherent tuple: `og:image`, `og:image:secure_url`, `og:image:type`, `og:image:width`, `og:image:height`, `og:image:alt`, `twitter:image`, `twitter:image:alt`.
- Derive **type** from extension (`image/webp`, `image/jpeg`, `image/png`).
- Derive **width/height** by reading the local file under `public/` (or `dist/`) — do not hardcode 1200×630. Article webps are currently **2048×2048**; default `og-image.png` is actually **1200×640 JPEG bytes** (also fix the root template’s stale `630` / `image/png` to match the real default asset).
- **Alt** = route title (or site default for the fallback image).
- Keep RULING-033 §1 core tags already present: title, description, canonical, og:title/description/url/type/site_name, twitter:card/title/description/image.

**Prove before wiring:** run `make build && node scripts/prerender.mjs`, then inspect **emitted dist bytes** (not a live proxy) for:
- one static route (e.g. `dist/about/index.html`)
- one article (e.g. `dist/articles/what-is-a-zero-employee-organization/index.html`)

Assert the full metadata tuple matches that route’s asset. (Paid failure: BUILD-PRERENDER-RECHECK — never treat a 307/proxy body as proof.)

**Wire into build only after that proof:**
- [`Makefile`](Makefile) `build`: after `npm run build`, run `$(NODE) scripts/prerender.mjs`.
- Extend `staticRoutes` with `/sitemap` once the page exists.
- Add lessons + workflows to the route list for prerender/sitemap coverage (RULING-034 §1: every course and lesson; workflows are live `/lab/:slug`).

`PageMeta` stays browser-tab chrome only; crawlers get prerendered heads (RULING-033 §0).

---

## 2. Navigation as one pass (queue 3)

One change set across chrome surfaces — cheaper than four passes.

### Top nav — [`Navigation.tsx`](src/components/Navigation.tsx)

Per RULING-032 §1 + A2:

`Articles · Thoughts · Videos · Courses · [ The ZEO Charter → ]`

- Label **Thoughts** (route stays `/notes`).
- CTA → `/school`, label **The ZEO Charter** (school structure already shipped; this is label/placement only).
- Remove Community, Workshops, Lab from top nav.
- **No emoji** in nav.

### Footer — [`Footer.tsx`](src/components/Footer.tsx)

Three columns (RULING-032 §2 + A1(c)):

| Learn | Explore | The Property |
|---|---|---|
| Articles · Thoughts · Videos · Courses | Lab · Workshops · Stack · Hosting · Quiz | About · Contact · Privacy · Terms · Sitemap |

Plus cohort link (`/school`) and existing social links. Drop emoji from footer link labels. Keep `/community` reachable via the human sitemap (and optionally a single Property/Join link) so live routes are not orphaned.

### Floating dock — new component

Per RULING-034 §4:
- Persistent lower-right control; closed = small; open = ways in.
- Groups: **Read** (Articles · Thoughts · Videos) · **Learn** (Courses · Lab · Workshops) · **Join** (The ZEO Charter · newsletter).
- Only surfaces that exist.
- Mobile: circular Prof Rod / favicon mark.
- Collapse on scroll-down, return on scroll-up; must not obscure content.
- Mount once in [`App.tsx`](src/App.tsx) beside routes (same place as `CookieConsent`).

### Human `/sitemap` page — new page + route

Per RULING-034 §3: plain grouped HTML with counts (same Learn / Explore / The Property grouping, plus content lists for articles/thoughts/courses/etc.). Add route in `App.tsx` and prerender static entry.

---

## 3. Generated sitemap + `llms.txt` (queue 4)

**One generator, two outputs** — extend [`scripts/prerender.mjs`](scripts/prerender.mjs) (or a sibling imported by it) after the route list is built:

1. Write `dist/sitemap.xml` — every prerendered/live discovery URL; `lastmod` from content `publishedAt` where present; **no `/jobs`**; absolute `https://profrod.ai/...` locs.
2. Write `dist/llms.txt` — **reproduce** the existing citation-guardrail shape in [`public/llms.txt`](public/llms.txt) (RULING-033 A1(a) item 4 / RULING-034 §2): property blurb, canonical definition named as canonical, articles grouped with one-liners, guardrails, dated “Last generated” line. Sync all articles (today missing `why-ai-agents-dont-dissolve-the-firm`).

**Stale hand files:** stop shipping fossils from `public/`. Remove or replace [`public/sitemap.xml`](public/sitemap.xml) and [`public/llms.txt`](public/llms.txt) so Vite does not copy stale copies over generated `dist/` outputs (generator runs after `vite build` and owns those two files in `dist/`).

---

## 4. Behavioral checks in `make verify`

Add a script (e.g. `scripts/check-discovery.mjs`) invoked from [`Makefile`](Makefile) `verify` after `build` (which now includes prerender):

- Representative static + article HTML in `dist/` contain the coherent meta tuple (title, description, canonical, og:url, og:image + siblings, twitter:image).
- Article route’s `og:image:type` / width / height match the route asset (not the PNG default).
- `dist/sitemap.xml` lists at least one `/articles/...` URL and does **not** list `/jobs`.
- `dist/llms.txt` contains every article slug and the “produced from … at build time” claim is true by construction.
- Nav drift smoke: prerender `staticRoutes` includes `/sitemap`; optional light check that `App.tsx` declares routes the generator emits for static paths.

Local verify inspects **dist artifacts**. Any live URL probe must assert HTTP status before treating the body as evidence.

**Done when:** `node scripts/prerender.mjs && make verify` → exit 0; generated route heads, sitemap, and `llms.txt` are per-route/current.

---

## Key files

| Area | Files |
|---|---|
| Prerender / discovery gen | [`scripts/prerender.mjs`](scripts/prerender.mjs), new `scripts/check-discovery.mjs` |
| Build / verify | [`Makefile`](Makefile), [`package.json`](package.json) if needed |
| Template defaults | [`index.html`](index.html) |
| Nav pass | [`Navigation.tsx`](src/components/Navigation.tsx), [`Footer.tsx`](src/components/Footer.tsx), new dock + Sitemap page, [`App.tsx`](src/App.tsx) |
| Remove fossils | [`public/sitemap.xml`](public/sitemap.xml), [`public/llms.txt`](public/llms.txt) |