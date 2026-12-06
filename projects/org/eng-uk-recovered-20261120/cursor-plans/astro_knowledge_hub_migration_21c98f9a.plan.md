---
name: Astro knowledge hub migration
overview: Replace the Vite SPA + dual prerender pipeline with Astro (content-first SSG) and React islands for interactive rooms, preserving brand/Kit/analytics while eliminating crawler-vs-human HTML drift—so the site can scale to hundreds of articles and daily notes, ship premium SEO/GEO/speed, and add a backend later without another rewrite.
todos:
  - id: phase0-scaffold
    content: "Phase 0: Astro scaffold, brand aliases, content schemas, island map, update GO-LIVE.md architecture assumption"
    status: completed
  - id: phase1-knowledge
    content: "Phase 1: SSG article/note/lesson templates, MDX pipeline, GEO/sitemap/RSS, discovery CI, new-note CLI, topic hubs"
    status: completed
  - id: phase2-islands
    content: "Phase 2: Port quiz/stack-builder/courses/Kit/consent/analytics/home motion as React islands; CourseProgressStore interface"
    status: completed
  - id: phase3-cutover
    content: "Phase 3: Placeholder purge, perf/a11y budgets, GitHub Actions, Vercel Astro cutover, retire Vite SPA prerender"
    status: completed
  - id: phase4-backend-ready
    content: "Phase 4 (later): Server adapter + swap store adapters; optional CMS source behind same schemas"
    status: completed
isProject: false
---

# Best-in-class knowledge hub architecture

## Decision (locked)

**Target:** [Astro](https://astro.build) (current major) + **React islands** for interactive surfaces, still on **Vercel**, content as **git Markdown/MDX** via Astro Content Collections.

**Why not stay on Vite SPA:** At hundreds of articles and 4–6 daily notes, the dual pipeline (SPA React body vs throwaway `#prerendered-content`) becomes a permanent SEO/GEO and performance tax. Humans still wait on JS for the real page ([`src/main.tsx`](src/main.tsx) strips prerender before mount). That is incompatible with “worth upper four figures” and top SEO/GEO.

**Why Astro over Next.js for this product:** The site is primarily a **document knowledge hub** with a few **app rooms** (quiz, stack builder, courses, school). Astro ships zero/minimal JS by default on article/note pages, uses partial hydration for islands, and still allows a Vercel server adapter later for APIs/auth without rewriting content routes. Next is the stronger pick only if most pages must be React Server Components day one—which they should not for a reference library.

**Authoring default:** Technical/git publish (MDX + CLI). Schemas stay CMS-shaped so Sanity/Payload (or similar) can become the source later **without rewriting page templates**. If non-dev daily publishing is required immediately, say so before Phase 1 coding—we would insert a headless CMS as the collection source instead of files.

**Go-live:** Do **not** launch the current SPA hybrid as the long-term public brand. Either soft-launch behind staging until Astro parity, or cut over when migration acceptance gates pass. Update [GO-LIVE.md](GO-LIVE.md) assumption: architecture migration is a **launch blocker**, not P2.

---

## Target architecture

```mermaid
flowchart TB
  subgraph content [Content layer]
    MD[Git MDX or CMS adapter]
    AC[Astro Content Collections]
    MD --> AC
  end
  subgraph pages [Astro pages SSG]
    Art[articles notes lessons]
    Lists[indexes hubs]
    Static[about school legal]
  end
  subgraph islands [React islands]
    Quiz[Quiz StackBuilder]
    Course[Course progress AuthModal]
    Lead[Kit forms Consent Analytics]
    Motion[Chalk motion where needed]
  end
  subgraph later [Later without rewrite]
    API[Astro server endpoints or BFF]
    Auth[Real auth entitlements]
    DB[(Postgres)]
  end
  AC --> pages
  pages --> islands
  islands -.Kit POST.-> Kit[Kit.com]
  islands -.consent GA4.-> GA[GA4]
  API --> Auth
  API --> DB
  Course -.->|swap localStorage for API| API
```

**Page classes:**

| Class | Delivery | JS |
| --- | --- | --- |
| Knowledge (article, note, lesson body, stack, workflow) | Astro SSG HTML = what humans and crawlers see | Near-zero; hydrate only subscribe/share/feedback islands |
| App rooms (quiz, stack-builder, heavy course chrome) | Astro route + client React island(s) | Full React as today |
| Global chrome | Astro layout; nav/dock/consent as small islands | Minimal |

**Backend-ready rule (non-negotiable):** All durable product state behind interfaces (`CourseProgressStore`, `Entitlements`, `LeadCapture`). Ship file/localStorage/Kit adapters first; swap to HTTP/DB later without touching page markup.

---

## What we keep vs replace

| Keep (port) | Replace |
| --- | --- |
| Content dirs + frontmatter schemas ([`content/`](content/), [`content-collections.ts`](content-collections.ts) → Astro collections) | Vite SPA router ([`src/App.tsx`](src/App.tsx)), [`main.tsx`](src/main.tsx) strip-prerender model |
| Brand carve [`src/brand-local`](src/brand-local), [`src/assets-local`](src/assets-local), Tailwind preset, characters | [`scripts/prerender.mjs`](scripts/prerender.mjs), [`scripts/md-to-html.mjs`](scripts/md-to-html.mjs), dual markdown path |
| Kit catalog + subscribe hook, consent GA4 ([`kitCatalog.ts`](src/lib/kitCatalog.ts), [`analytics.ts`](src/lib/analytics.ts)) | React Router; client-only [`PageMeta.tsx`](src/components/PageMeta.tsx) as primary SEO |
| Rich directive blocks (port to MDX components / Astro + island hybrids) | SPA-only discovery of meta via `useEffect` |
| Image/WebP Makefile gates, `check-boundary` spirit | Ad-hoc ~70-route HTML writer |
| GEO artifacts: `llms.txt`, `llms-full.txt`, `ai.txt`, `feed.xml`, sitemap, JSON-LD | Reimplement as Astro integrations / `src/pages/*.xml.ts` / build hooks—**same contracts**, one pipeline |
| [ANALYTICS.md](ANALYTICS.md) privacy contract | Event wiring only (SPA `page_view` → Astro view transitions / island page views where needed) |

---

## Migration phases

### Phase 0 — Spec and scaffolding (short)

1. New Astro app in-repo (or `apps/web` if you prefer; **default: replace root package** so `profrod.ai` stays one deployable).
2. Port Tailwind + `@sa/brand` / `@sa/assets` aliases; preserve `check-boundary` (no engine imports).
3. Define Astro content collection schemas mirroring current collections (articles, socialNotes, videos, courses, lessons, stack, workflows, YAML configs).
4. Document island map: which components get `client:load` / `client:visible` / `client:idle`.
5. Rewrite [GO-LIVE.md](GO-LIVE.md) §1–2: Astro cutover is P0; SPA hybrid is not shippable end-state.

### Phase 1 — Knowledge pages (SEO/GEO/speed win)

1. Astro layouts + article/note/lesson templates: **one HTML** for user and crawler.
2. Port markdown pipeline to MDX (or Astro + remark) with directive components; Mermaid/code as islands or build-time where possible.
3. Native `<head>`, Open Graph, canonical, JSON-LD in page frontmatter/layout (retire `staticRouteMeta` dual source—single module consumed by Astro).
4. Generate `sitemap.xml`, `feed.xml`, `llms.txt`, `llms-full.txt`, `ai.txt` from collections (parity with today’s prerender contracts; keep [`scripts/check-discovery.mjs`](scripts/check-discovery.mjs) adapted to Astro `dist/`).
5. Listing pages + topic hubs stubs (required for hundreds of articles: tag/topic indexes).
6. Daily-notes CLI: `make new-note` (slug, date, tags, optional `linkedinVersion` / `xVersion`) so 4–6/day is mechanical.

**Acceptance:** Lighthouse/CWV on article template clearly better than SPA; view-source shows full article body; discovery checks green; no `#prerendered-content` dual body.

### Phase 2 — Interactive islands + conversion

1. Port as React islands: Quiz, StackBuilder, AuthModal, Enrollment, SchoolReadiness, CookieConsent, Analytics, Kit forms, FloatingDock (as needed).
2. Course player: Astro shell + React island for progress/quiz; `CourseProgressStore` interface with localStorage adapter.
3. Preserve consent-gated GA4 and Kit tag map; update ANALYTICS for Astro routing (full page loads vs client nav—prefer multi-page for knowledge URLs for GEO/speed; client nav only inside app rooms if desired).
4. Homepage classroom experience: Astro structure + motion islands (`client:visible`) so first paint is HTML/CSS, not waiting on the whole app bundle.

**Acceptance:** All current conversion funnels work; ANALYTICS release validation passes; course unlock path unchanged for users.

### Phase 3 — Quality bar for paid cohort brand

1. Kill/hide placeholders per current GO-LIVE P0 content rules before public cutover.
2. Performance budget: article LCP p75 target (e.g. &lt; 2.5s cable); JS weight budget on knowledge pages.
3. a11y: skip links, axe on templates; keyboard consent/auth.
4. Internal linking / related content from collections (tag + explicit `related` frontmatter).
5. CI: GitHub Action `astro check` + build + adapted discovery + lint/test for island unit tests.
6. Cut over Vercel project to Astro build (`astro build`); retire Vite SPA entry.

### Phase 4 — Backend without rewrite (later)

1. Add Astro server adapter (or separate `api.` BFF) only when needed.
2. Swap `CourseProgressStore` / entitlements to authenticated API + DB.
3. Optional: CMS adapter implementing the same collection types for non-dev publishing.
4. Payments stay off-site until commercial bar changes; when added, server-side checkout + GA4 purchase funnel—pages stay Astro.

---

## Scaling model (hundreds of articles + daily notes)

- **SSG + incremental builds** on Vercel; collection-driven routes (`getStaticPaths`).
- **Notes** remain first-class short URLs (`/notes/:slug`) with social variant fields already in schema—optimized for 4–6/day reference from social.
- **Hubs:** `/topics/[topic]`, cornerstone articles, automated “updated” dates—reference IA, not a flat infinite list.
- **Build time:** monitor; if builds hurt, enable Astro incremental / split content packages—do not reintroduce client-fetched article HTML.

---

## Risk controls

| Risk | Mitigation |
| --- | --- |
| Motion/brand regressions | Port chalk primitives as islands; visual QA checklist on home + quiz |
| Markdown directive parity | Inventory [`src/components/content/blocks/*`](src/components/content/blocks); port or simplify before cutover |
| SEO regression during cutover | Keep discovery contract tests; compare Search Console after launch |
| Scope blow-up | Phase 1 knowledge HTML first; do not rewrite Kit/GA semantics |
| Boundary violations | Keep Makefile `check-boundary` |

---

## Explicit non-goals for the migration itself

- On-site Stripe, real auth DB, i18n
- Rewriting brand visual system
- CMS day one (unless you override the authoring default)
- Keeping the dual prerender SPA as production

---

## Success criteria (cutover)

- Single HTML pipeline: user-visible article body === crawler-visible body
- Knowledge pages ship minimal JS; app rooms remain rich
- GEO files + sitemap + RSS + JSON-LD pass CI
- Kit + GA4 privacy contract intact
- Publish path supports daily notes without opening the React app mentally as “the CMS”
- Clear `*Store` / lead interfaces ready for a future backend
- Public UX feels like a premium reference institution, not a marketing SPA with a content afterthought
