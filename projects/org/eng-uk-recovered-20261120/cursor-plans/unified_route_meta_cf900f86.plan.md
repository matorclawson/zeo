---
name: Unified route meta
overview: Unify static SEO meta into one shared module consumed by pages and prerender, enforce App↔meta parity in CI, document content/prerender conventions, soft-skip redundant client PageMeta writes, add notes OG images, and ship the ergonomics upgrades (content make target + lazy heavy routes).
todos:
  - id: shared-meta
    content: Add src/data/staticRouteMeta.ts with SEO/GEO-favored copy; wire prerender + static pages
    status: completed
  - id: route-lint
    content: Add check-route-meta.mjs; hook into gates + check-discovery
    status: completed
  - id: notes-og-docs
    content: "Optional notes image frontmatter; authoring checklist in Makefile/README; document #prerendered-content"
    status: completed
  - id: pagemeta-skip
    content: Skip PageMeta DOM writes when head already matches
    status: completed
  - id: ergonomics
    content: make new-content target; lazy-load Quiz + StackBuilder
    status: completed
isProject: false
---

# Unified route meta + discovery gates

## Decisions locked

- **Canonical copy:** SEO/GEO wins. Prefer today’s richer PageMeta descriptions; enrich `/articles` with the missing ZEO/harness keywords from prerender. Short vague prerender pitches (`"Where to run it."`, `"Get in touch."`) are discarded.
- **Scope:** full proposal (shared meta, drift lint, docs, PageMeta soft-skip, notes OG, content make target, lazy Quiz/StackBuilder).
- **Non-goals unchanged:** no Astro/Next, no SSR hydration, no pixel-matching React markdown in crawler HTML.

## Architecture

```mermaid
flowchart LR
  meta["src/data/staticRouteMeta.ts"] --> pages["Static pages via PageMeta"]
  meta --> prerender["scripts/prerender.mjs"]
  app["src/App.tsx routes"] --> lint["scripts/check-route-meta.mjs"]
  meta --> lint
  lint --> discovery["make check-discovery / verify"]
  content["content/*.md frontmatter"] --> prerender
  content --> spa["React pages"]
```

Prerender remains the **writer** of crawler HTML. The shared table is the **only** place static title/description/type/image strings live. Content routes stay frontmatter-driven (already correct).

## 1. Shared static route-meta module

Add [`src/data/staticRouteMeta.ts`](src/data/staticRouteMeta.ts):

```ts
export type StaticRouteMeta = {
  path: string;
  title: string;
  description: string;
  type?: "website" | "article" | "video.other";
  image?: string;
};

export const staticRouteMeta: Record<string, StaticRouteMeta>;
export function getStaticRouteMeta(path: string): StaticRouteMeta;
```

**SEO/GEO copy choices for drifted routes** (write these into the table):

| Path | Title | Description |
|------|-------|-------------|
| `/articles` | Articles | Practitioner guides, case studies, and essays on Zero-Employee Organizations (ZEO), harness engineering, and putting AI agents to work. |
| `/hosting` | Hosting | Compare OpenClaw hosting providers side-by-side. Pricing, security, integrations. |
| `/community` | Community | Prof Rod teaches how this works. Zero Employee Organizations is the free community where the people running it show each other what they built. |
| `/contact` | Contact | Write to Rod about guest lectures, workshops, speaking, partnerships, or a question about putting agents to work. |
| `/courses` | Courses | Structured courses for practitioners — the same material taught at ITAM, CDTM/TUM, and in workshops at LBS and LSE. Free to start. |
| `/videos` | Videos | Watch tutorials, deep dives, and practitioner interviews on zero employee organizations and always-on AI infrastructure. |
| `/welcome` | Welcome | You've joined Prof Rod. Here's what happens next. |
| `/stack-builder` | Stack Builder | Answer 4 questions and get a personalized sovereign agent stack for your infrastructure. |
| `/sitemap` | Sitemap | Every surface on this property, grouped — Learn, Explore, and The Property. |

Matched routes keep their shared strings as-is (`/`, `/notes`, `/about`, `/lab`, `/stack`, `/quiz`, `/workshops`, `/school`, `/privacy`, `/terms`).

**Node import:** plain ESM-friendly `.ts` loaded by prerender via Node 22 type stripping (`node --experimental-strip-types`), matching `engines.node >= 22`. Update [`Makefile`](Makefile) `prerender` / discovery helpers accordingly. Exclude `/motion-preview` (dev-only) and `*` / NotFound from the table.

Wire static pages to look up meta by path (e.g. `<PageMeta {...getStaticRouteMeta("/articles")} />`) so they stop owning parallel strings. Dynamic content pages (article/note/video/course/lesson/workflow/stack tool) keep frontmatter-derived props.

Replace the `staticRoutes` tuple array in [`scripts/prerender.mjs`](scripts/prerender.mjs) with an import from the shared module.

## 2. Real drift checks

Add [`scripts/check-route-meta.mjs`](scripts/check-route-meta.mjs) (RULING-033 s3):

1. Parse non-param `<Route path="...">` entries from [`src/App.tsx`](src/App.tsx).
2. Exclude `*`, `/motion-preview`, and param routes (`:`).
3. Assert every remaining path exists in `staticRouteMeta`.
4. Assert every `staticRouteMeta` path appears as a route in `App.tsx`.
5. Fail with a clear missing/extra list.

Hook it into:

- [`scripts/check-discovery.mjs`](scripts/check-discovery.mjs) (replace the `/sitemap` spot-check), and/or
- `make gates` so it runs without needing `dist/`.

Prefer also running it from `gates` so route drift fails before a full build.

## 3. Content authoring checklist + notes OG

**Docs** (Makefile help + short README section — README is currently a stub):

- Required article frontmatter from [`content-collections.ts`](content-collections.ts): `slug`, `category`, `title`, `excerpt`, `readTime`, `views`, `image`, `author`, `publishedAt`; optional `tags`, `keyTakeaways`.
- Notes: `slug`, `title`, `publishedAt`; optional `image` (new), `tags`, `media`, social fields.
- OG images: root-absolute `.webp`, 16:9, card budget (`make check-cards`).
- Publish loop: `make new-content` (below).

**Notes OG:** add optional `image: NonEmptyString.optional()` to `socialNotes` schema; pass `image: n.image` in prerender note routes and `PageMeta` in [`src/pages/Note.tsx`](src/pages/Note.tsx). Existing notes keep default `/og-image.webp` until an author adds a card.

## 4. Document `#prerendered-content` intent

In [`scripts/md-to-html.mjs`](scripts/md-to-html.mjs) header + Makefile/README:

- Bodies are crawler/LLM plain HTML; discarded in [`src/main.tsx`](src/main.tsx) before `createRoot`.
- Do not chase React parity (directives, mermaid, shiki).
- Keep discovery asserts at “presence + key structure” (existing `#prerendered-content` / `data-kind` checks). Optionally tighten to assert the `<h1>` matches the route title — not full HTML equality.

## 5. Soften client `PageMeta`

In [`src/components/PageMeta.tsx`](src/components/PageMeta.tsx): before rewriting, if `document.title`, `meta[name=description]`, and `link[rel=canonical]` already match the computed values, skip the upserts (still fine to no-op). On client navigations props change → mismatch → update as today. Small clarity win after shared meta lands.

## 6. Build ergonomics

**Makefile:**

- `make new-content`: `content-check` → `check-cards` (or `images-check` if that’s the existing umbrella) → `build` → `check-discovery`. Operator one-shot for publishing.
- Document fast markdown iteration when `dist/` exists: `make content-gen && make prerender` (crawler head/body only; full Vite rebuild still required for SPA JS to pick up body changes).

**Code-splitting** in [`src/App.tsx`](src/App.tsx):

- `React.lazy` + `Suspense` for `Quiz` and `StackBuilder` (heaviest interactive routes).
- Leave mermaid/shiki as-is (already dynamic `import()` inside content components).

## Files touched (expected)

- New: `src/data/staticRouteMeta.ts`, `scripts/check-route-meta.mjs`
- Edit: `scripts/prerender.mjs`, `scripts/check-discovery.mjs`, `scripts/md-to-html.mjs`, `src/components/PageMeta.tsx`, `src/App.tsx`, `content-collections.ts`, `src/pages/Note.tsx`, ~15 static page files, `Makefile`, `README.md`
- Runtime note types in `src/data/notes.ts` if schema mirror needs `image`

## Verification

- `make gates` fails if App route and meta table disagree.
- `make build && make check-discovery` passes with shared titles in prerendered HTML.
- Spot-check one drifted route (e.g. `dist/articles/index.html`) shows the SEO-favored description.
- Lazy routes: Quiz/StackBuilder appear as separate chunks in the Vite build output.