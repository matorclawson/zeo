---
name: SEO Discovery Deepening
overview: Deepen the existing Vite prerender/discovery pipeline so crawlers and LLMs get readable body HTML, JSON-LD, and full inventory—without leaving Vite. Ship as phased PRs starting with P0.
todos:
  - id: p0-body-html
    content: "PR1: md-to-html helper + inject #prerendered-content for articles/notes; client cleanup on mount; CI asserts body"
    status: completed
  - id: p0-jsonld
    content: "PR1: JSON-LD Organization/WebSite/Person/BlogPosting/BreadcrumbList in prerender; CI parse checks"
    status: completed
  - id: p0-llms
    content: "PR1: Expand llms.txt for notes/courses/videos/stack/workflows; extend check-discovery slug coverage"
    status: completed
  - id: p1-rss-meta
    content: "PR2: feed.xml + PageMeta completeness on missing pages + NotFound noindex"
    status: completed
  - id: p1-og-copy-robots
    content: "PR2: article:* OG tags; unify homepage/static copy + Terms branding; lastmod gaps; AI bot Allow in robots.txt; og-image WebP/type fix"
    status: completed
  - id: p2-citation-cwv
    content: "PR3: llms-full.txt, keyTakeaways UI+schema, fonts/CWV, orphan handouts/workshops, optional ai.txt"
    status: completed
isProject: false
---

# SEO / GAO discovery deepening

## Decisions locked

- **Canonical policy:** `https://profrod.ai/...` is always `rel=canonical` / `og:url`. Note `canonicalUrl` (LinkedIn/X) remains an “Originally posted” UI link only—never SEO canonical, never `noindex` for syndication.
- **Brand:** Prof Rod / `profrod.ai` / `profrodai` handles. Fix stale “Sovereign Agents” and align homepage/static copy to one pitch.
- **Stay on Vite:** Extend [`scripts/prerender.mjs`](scripts/prerender.mjs) + [`scripts/check-discovery.mjs`](scripts/check-discovery.mjs); no Next/Astro rewrite.
- **PR phasing:** **PR1 = P0 only**; P1 and P2 as follow-up PRs.

## Architecture (unchanged spine)

```mermaid
flowchart LR
  md[content markdown] --> cc[".content-collections/generated"]
  cc --> vite[vite build]
  vite --> dist[dist/index.html shell]
  dist --> prerender[scripts/prerender.mjs]
  prerender --> heads[per-route heads]
  prerender --> body[SSR-lite body HTML]
  prerender --> jsonld[JSON-LD]
  prerender --> llms[llms.txt]
  prerender --> sitemap[sitemap.xml]
  prerender --> check[check-discovery.mjs]
```

Today: heads + sitemap + article-only `llms.txt`; body is empty `#root`. Markdown bodies already exist on generated collections (`content` / `body`) but are unused by prerender.

---

## PR1 — P0 (highest leverage)

### 1. Prerender body HTML for articles + notes

**Where:** [`scripts/prerender.mjs`](scripts/prerender.mjs) `main()` write loop (after `buildHead`).

**Approach (hydration-safe):** Inject a sibling block *outside* `#root`, not into it:

```html
<article id="prerendered-content" data-prerender>...markdown HTML...</article>
<div id="root"></div>
```

Client removes `#prerendered-content` on mount (small hook in article/note entry or root layout) so React never hydrates mismatched markup. Crawlers/LLMs that skip JS still see the essay.

**Markdown → HTML:** Reuse the existing unified stack already in deps (`remark-parse`, `remark-gfm`, `remark-rehype`, `rehype-stringify`, `remark-directive`). Add a small Node helper (e.g. `scripts/md-to-html.mjs`) that:

- Converts GFM + basic directives to HTML
- Slugifies `h2`/`h3` IDs (mirror [`markdownUtils.ts`](src/components/content/markdownUtils.ts) / [`markdownComponents.tsx`](src/components/content/markdown/markdownComponents.tsx))
- Escapes and wraps with `<h1>`, excerpt/lede, and for articles optional **Key takeaways** `<ul>` from `keyTakeaways` when present
- Skips Mermaid/Shiki fidelity (plain code blocks are enough for crawl/citation)

**Priority routes in PR1:** `/articles/:slug`, `/notes/:slug`. Lessons/workflows can follow in P1 if cheap once the helper exists; otherwise defer.

**CI:** `check-discovery.mjs` asserts sample article/note HTML contains `#prerendered-content` and a known title/heading substring from the collection.

### 2. JSON-LD in prerender

Inject `<script type="application/ld+json">` in `buildHead` (or immediately before `</head>`), same path crawlers already see.

| Route | Schema |
|-------|--------|
| All / sitewide graph | `Organization` + `WebSite` (name Prof Rod, url `https://profrod.ai`) |
| `/about` | `Person` (Rod Rivera) `worksFor` → Organization |
| Articles | `BlogPosting` / `Article`: headline, datePublished, author, image, description, mainEntityOfPage |
| Notes | `BlogPosting` (same fields; description from body lede) |
| Content pages | `BreadcrumbList` |

Wire fields from collections only (`publishedAt`, `author`, `image`, `excerpt`/`body`, `tags`)—no parallel SEO frontmatter.

**CI:** Assert `application/ld+json` present on about + one article; parse JSON and check `@type`.

### 3. Expand `llms.txt` + discovery checks

Extend `buildLlmsTxt()` beyond articles:

- Every note: title + one-line summary + `/notes/:slug`
- Courses (and key lessons if listed), videos, stack tools, workflows as enumerated entries (not hub-only links)
- Keep citation policy + canonical ZEO article section
- Mention brand consistency: cite `profrod.ai`; social `@profrodai` is syndication, not source of truth

Extend [`check-discovery.mjs`](scripts/check-discovery.mjs): every note/course/video slug from generated collections must appear in `llms.txt` (same pattern as articles today).

Defer `llms-full.txt` to P2.

---

## PR2 — P1 (polish + syndication)

### 4. RSS feed

Generate `dist/feed.xml` from articles + notes sorted by `publishedAt`. Link via `<link rel="alternate" type="application/rss+xml">` in prerendered heads (and optionally `index.html` shell). Reference from `llms.txt`. Assert file + at least one article GUID in CI.

### 5. Complete runtime `PageMeta`

Extend [`PageMeta.tsx`](src/components/PageMeta.tsx): `image`, `type`, full OG image set, Twitter tags, `og:type`. Wire on missing pages: [`Note.tsx`](src/pages/Note.tsx), [`Notes.tsx`](src/pages/Notes.tsx), [`Lesson.tsx`](src/pages/Lesson.tsx), course detail, [`StackTool.tsx`](src/pages/StackTool.tsx), workflow, [`NotFound.tsx`](src/pages/NotFound.tsx) (`noindex`).

### 6. Article OG fields + static copy consistency

In prerender `buildHead` when `type === "article"`: `article:published_time`, `article:author`, `article:tag`, optional `article:section` from category.

**Single homepage pitch:** Keep shell/prerender copy (“School for Zero-Employee Organizations” / 2,400+ practitioners from [`index.html`](index.html) + `staticRoutes`) and align [`Index.tsx`](src/pages/Index.tsx) `PageMeta` to the same title/description. Audit other static route title drift (`/quiz`, `/lab`, `/stack`, `/workshops`, `/privacy`, `/terms`) so prerender `staticRoutes` and client `PageMeta` match.

Fix [`Terms.tsx`](src/pages/Terms.tsx) “Sovereign Agents” → Prof Rod (legal party name).

Default OG: convert/`og-image.webp` (or keep PNG but fix `og:image:type` in shell); prefer WebP for raster defaults to match content cards. SVG only where geometry requires it.

### 7. Sitemap `lastmod` + AI crawler `robots.txt`

- Add `lastmod` for courses, lessons, stack, workflows, static pages (content date or build date ISO).
- Expand [`public/robots.txt`](public/robots.txt): explicit `Allow: /` for GPTBot, ClaudeBot, Google-Extended, Applebot-Extended, PerplexityBot; keep Sitemap; comment pointer to `llms.txt`.

Document notes canonical rule in a one-line comment in prerender next to note route building.

---

## PR3 — P2 (citation HTML + CWV + orphans)

- `llms-full.txt`: longer plain-text / stripped markdown per article (and notes) for RAG ingestion; CI presence check.
- Surface `keyTakeaways` in live article UI + optional FAQ/`ItemList` JSON-LD (schema field already exists; currently stripped in [`src/data/articles.ts`](src/data/articles.ts)).
- Self-host Space Grotesk + Source Serif 4 (drop Google `@import` in [`src/index.css`](src/index.css)); `fetchpriority="high"` on LCP heroes; title-based `alt` on listing cards; responsive WebP `srcset` where heroes/cards are large.
- Orphans: either add handouts collection + route for [`content/handouts/customer-list-cleaning-kit.md`](content/handouts/customer-list-cleaning-kit.md), or remove/archive it; workshops markdown under `content/workshops/` vs [`src/data/workshops.ts`](src/data/workshops.ts)—wire or delete so inventory isn’t ghost content.
- Optional `/ai.txt` pointing at `llms.txt`, sitemap, feed, citation policy.

---

## Out of scope

- Migrating to Astro/Next
- `priority` / `changefreq` in sitemap
- Blocking AI training bots
- Using external social URLs as SEO canonical
