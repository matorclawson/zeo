---
name: Implement go-live eng
overview: "Implement the eng-owned GO-LIVE briefs (§4.1, §4.2, §4.4, §4.6–§4.8, §4.13) in three PR-sized batches: surface/content hygiene, reader-intent + SEO + CI, then smoke/conversion documentation. Ops-console work (GA4 property, Kit UI, Search Console, deploy-prod) stays out of scope."
todos:
  - id: batch1-surfaces-gate
    content: "Batch 1: SITE_SECTIONS stack/hosting + footer/sitemap gate; remove the-content-kit embed; check-content-ready in make verify"
    status: completed
  - id: batch2-feedback-seo-ci
    content: "Batch 2: fold content_feedback into ArticleActions; 404 noindex + homepage JSON-LD; CI js-budget + content-ready; ANALYTICS weekly template"
    status: completed
  - id: batch3-smoke-conversion
    content: "Batch 3: LAUNCH-SMOKE.md + run make verify; CONVERSION-LOG.md + first CTA experiment entry; update GO-LIVE §8"
    status: completed
isProject: false
---

# Implement eng-owned go-live briefs

Source of truth: [GO-LIVE.md](GO-LIVE.md) §4.1, §4.2, §4.4, §4.6, §4.7, §4.8, §4.13.

**Out of remit (do not implement here):** GA4 Admin key events/explorations (§4.3), Kit dashboard tag verification, Search Console submit, `make deploy-prod`, Web Vitals/Sentry/uptime (§4.5), heatmaps, branch-protection if `gh` lacks admin rights (document the exact `gh` commands instead).

**Chosen defaults:**
- Gate Stack/Hosting via extended `SITE_SECTIONS` (same pattern as Videos/Lab); keep Coming Soon routes reachable by URL.
- Fix `the-content-kit` by **removing** the Embeds placeholder section (no invented episode).
- Reader feedback: **fold** Yes/No into [`ArticleActions.tsx`](src/views/article/ArticleActions.tsx) (reuse existing article island); remove unused [`ArticleEngagement.tsx`](src/components/astro/ArticleEngagement.tsx).
- Skip `BreadcrumbList` JSON-LD this round; ship 404 `noindex` + homepage `WebSite`/`Organization` only.

```mermaid
flowchart LR
  batch1[Batch1 hygiene gate]
  batch2[Batch2 feedback SEO CI]
  batch3[Batch3 smoke conversion docs]
  batch1 --> batch2 --> batch3
```

---

## Batch 1 — Unfinished surfaces + content quality gate (§4.1, §4.2)

### 1a. Extend section presence

Update [`scripts/content-presence.mjs`](scripts/content-presence.mjs) and [`src/lib/siteSections.ts`](src/lib/siteSections.ts):

```ts
{ videos: boolean; lab: boolean; stack: boolean; hosting: boolean }
```

- `stack`: true when any `content/stack/*.md` body is **not** a placeholder (`*Placeholder` prefix — same rule as [`src/data/stack.ts`](src/data/stack.ts)).
- `hosting`: true when [`src/data/hosting.ts`](src/data/hosting.ts) has providers. Read presence without dragging the full module into chrome: either parse `hostingProviders` length via a tiny fs check of a dedicated `content/hosting/.gitkeep` / JSON, **or** add `isHostingReady()` next to placeholders that content-presence implements by reading whether `hostingProviders: []` is still empty (simplest: hardcode `hosting: false` until providers exist, and flip when data is added — better: export count from a `scripts/hosting-presence` that greps `hostingProviders` or reads a one-line `content/config/hosting-ready.json`). **Concrete choice:** add `isPlaceholderStackBody(body)` to [`contentPlaceholders.mjs`](src/lib/contentPlaceholders.mjs); for hosting, set `hosting: hostingProviders.length > 0` by reading `src/data/hosting.ts` with a regex/`export const hostingProviders` empty-array check in content-presence (no Astro import).

Gate in:
- [`Footer.astro`](src/components/chrome/Footer.astro) Explore links for Stack and Hosting
- [`Sitemap.tsx`](src/views/Sitemap.tsx) explore list (already uses `SITE_SECTIONS` for Lab/Videos)

Update any tests that snapshot `SITE_SECTIONS` shape.

### 1b. Fix live placeholder article

In [`content/articles/the-content-kit.md`](content/articles/the-content-kit.md): delete the `## Embeds` section (placeholder prose + `:::embed` block). Keep Files / Scrollycoding examples.

### 1c. `make check-content-ready`

Add [`scripts/check-content-ready.mjs`](scripts/check-content-ready.mjs):

- Scan `content/articles/**/*.md`, `content/notes/**/*.md`, and published course trees.
- Fail on `\bPlaceholder\b` or `placeholder.svg` outside an explicit allowlist of known stub paths that remain filtered from catalogs:
  - `content/videos/**`
  - `content/workflows/**`
  - `content/stack/**`
  - `content/courses/agentic-workflows-with-claude/**`
- After §1b, articles/notes must be clean (zero allowlist needed there).

Wire:
- `Makefile`: `check-content-ready` target; add to `new-content` and `verify`
- One-line mention in [README.md](README.md) authoring checklist

Acceptance: `make check-content-ready` green; footer/sitemap omit Stack/Hosting while empty; `/stack` and `/hosting` still Coming Soon if hit directly.

---

## Batch 2 — Reader-intent + SEO polish + CI (§4.6, §4.13, §4.8)

### 2a. Article usefulness feedback

In [`ArticleActions.tsx`](src/views/article/ArticleActions.tsx) + [`ArticleBody.tsx`](src/views/article/ArticleBody.tsx) / article hooks:

- Add “This was useful” / “Needs work” buttons.
- On click: `trackEvent("content_feedback", { content_id, content_type: "article", milestone: "useful" | "not_useful" })` (already allowlisted in [`analytics.ts`](src/lib/analytics.ts)).
- Pass `slug` into actions from the article view.
- No free text in GA.
- Delete unused [`ArticleEngagement.tsx`](src/components/astro/ArticleEngagement.tsx) (Subscribe already available via markdown `Subscribe` blocks / other surfaces).

Add a short **Weekly reader review** template to [ANALYTICS.md](ANALYTICS.md): GSC queries, top landings, `filter_empty`, Kit `place_*` volumes, `content_feedback` useful %.

### 2b. SEO polish

1. Add optional `robots?: string` prop to [`BaseLayout.astro`](src/layouts/BaseLayout.astro); when set, emit `<meta name="robots" content={robots} />`.
2. [`404.astro`](src/pages/404.astro): `robots="noindex, nofollow"`; drop misleading content canonical or keep path but noindex wins.
3. [`index.astro`](src/pages/index.astro): pass JSON-LD array with `WebSite` (`name`, `url`, `publisher`) and `Organization` (Prof Rod / Rod Rivera as appropriate, `url: SITE_ORIGIN`). No `SearchAction` (no site search).
4. Confirm `make check-discovery` still passes; extend discovery checks only if they already assert robots/JSON-LD patterns.

### 2c. CI harden

Update [`.github/workflows/verify.yml`](.github/workflows/verify.yml) after build:

```yaml
- run: make check-discovery
- run: make check-js-budget
- run: make check-content-ready   # once Batch 1 lands
```

Note: today `npm run build` then discovery; `check-js-budget` needs `dist/` — keep order. Document in README: CI verifies; deploy remains `make deploy-prod`.

Branch protection: attempt `gh api` to require the `verify` check on `main`; if forbidden, leave exact commands in GO-LIVE §4.8 / README for the human admin.

---

## Batch 3 — Launch smoke + conversion ops artifacts (§4.4, §4.7)

### 3a. Launch smoke checklist artifact

Add [`LAUNCH-SMOKE.md`](LAUNCH-SMOKE.md) (or expand GO-LIVE §4.4 into a copy-paste checklist) with checkboxes mirroring GO-LIVE §4.4:

1. `make verify` green  
2. Consent accept/decline/revoke  
3. Homepage newsletter → Kit  
4. Course unlock path  
5. School application  
6. Contact  
7. Quiz capture  
8. 404 / `not_found`  
9. Record date in GO-LIVE §8  

**In-session eng execution:** run `make verify` locally and note result in §8. Full browser Kit/GA smoke stays human/ops unless a headed browser session is requested later — do not block Batch 3 on production deploy.

### 3b. Conversion ops templates

Add [`CONVERSION-LOG.md`](CONVERSION-LOG.md):

- How to read GA dispatch vs Kit confirmed gap (`no-cors`)
- Table for weekly baselines by `sa_placement` / `place_*`
- First experiment stub: hypothesis, change (homepage CTA copy or order), metric (`newsletter_signup` by `sa_placement`), start/end dates, result

Cross-link from GO-LIVE §4.7 and ANALYTICS weekly template. No Optimizely; no live copy change unless product asks in the implementing session (default: **ship the log + document experiment #1 as planned**, apply a single homepage CTA wording change only if trivial and measurable).

**Concrete for implementing session:** ship docs + one deliberate homepage CTA microcopy tweak on a single placement (e.g. dismissal board button label) with entry in CONVERSION-LOG as Experiment 1 “in flight”.

---

## Verification (each batch)

- `make verify` (includes new content gate after Batch 1)
- Spot-check footer/sitemap without Stack/Hosting
- Article page: feedback events in DebugView path (unit test for handler if easy)
- 404 HTML contains `noindex`
- Homepage HTML contains `WebSite` JSON-LD
- CI workflow YAML valid

## Update GO-LIVE.md after batches

Tick acceptance criteria / add §8 log rows as each batch merges. Do not rewrite the whole audit again.
