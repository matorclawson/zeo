---
name: Restore pre-migration parity
overview: Fix the two runtime bugs that break 14 pages and block clicks site-wide, then re-mount the four orphaned React views (`Articles`, `article`, `Notes`, `Note`) as Astro islands so the site looks and behaves as it did before the Astro migration.
todos:
  - id: fix-buffer
    content: Replace gray-matter with js-yaml v4 + a frontmatter splitter in src/lib/loadMarkdownCollection.ts so Buffer stops leaking into the browser bundle
    status: completed
  - id: fix-hidden
    content: Add [hidden]{display:none!important} to the base layer in src/index.css so the consent and newsletter panels stop swallowing clicks
    status: completed
  - id: gates-new
    content: Add scripts/check-client-deps.mjs (fail if an island chunk reaches gray-matter) and a unit test that no panel root combines the hidden attribute with a display utility
    status: completed
  - id: verify-phase1
    content: Rebuild and confirm in headless Chrome that /courses, /videos and /stack hydrate with no console errors and no leftover astro-island ssr attributes
    status: completed
  - id: island-articles
    content: Mount views/Articles.tsx as ArticlesPageIsland on /articles, keeping head tags and JSON-LD in Astro frontmatter
    status: completed
  - id: island-article
    content: Mount views/article/index.tsx as ArticleIsland (RoutedIsland /articles/:slug), restoring MarkdownRenderer, TableOfContents, ArticleActions, ArticleCta and ArticleRelated; preserve data-kind
    status: completed
  - id: island-notes
    content: Mount views/Notes.tsx as NotesPageIsland on /notes, restoring ShortsRail, tag filters, corkboard masonry and ShortLightbox
    status: completed
  - id: island-note
    content: Mount views/Note.tsx as NoteIsland (RoutedIsland /notes/:slug), restoring the short embed, copy actions and related notes
    status: completed
  - id: island-topics
    content: Rebuild /topics/[topic] with the same ArticleIssueCard treatment as /articles
    status: completed
  - id: fix-router
    content: Replace MemoryRouter navigate() calls in views/course/index.tsx and hooks/useLessonNavigation.ts with real document navigation
    status: completed
  - id: fix-lesson-header
    content: Add a siteNav prop to BaseLayout and disable the site nav on lesson pages so the progress bar is the only fixed top header
    status: completed
  - id: check-course-filter
    content: Confirm whether the Placeholder-duration filter hiding agentic-workflows-with-claude is intended
    status: completed
  - id: update-gates
    content: Move /articles, /notes and the topic/note knowledge pages into APP_PAGES in check-js-budget.mjs and update ISLAND_MAP.md to match the new architecture
    status: completed
  - id: verify-all
    content: Run make verify plus a headless pass over every major route asserting no console errors, no invisible above-the-fold content, and a clickable dock and footer
    status: completed
isProject: false
---

# Restore pre-migration look and behaviour on Astro

The React implementations survived the migration almost intact under `src/views/` and `src/components/`. Very little needs rewriting. Two runtime bugs account for most of what you're seeing, and four routes were replaced with plain markup while their styled views were left unimported.

## What is actually wrong

```mermaid
flowchart TD
  A["src/data/*.ts"] --> B["src/lib/loadMarkdownCollection.ts"]
  B --> C["gray-matter (bundles js-yaml v3)"]
  C --> D["Node Buffer in the browser bundle"]
  D --> E["astro-island hydration throws"]
  E --> F["React never mounts"]
  F --> G["Framer Motion opacity:0 never animates away"]
  G --> H["14 pages look blank and dead"]
```

Reproduced in headless Chrome against a production build:

```
[astro-island] Error hydrating /_astro/CoursesPageIsland.C0Nnegha.js
ReferenceError: Buffer is not defined
```

Pages affected: `/courses`, `/courses/[slug]`, all 7 lesson pages, `/videos`, `/stack`, `/stack-builder`, `/lab`, `/sitemap`. Home, about, quiz, school, welcome and contact hydrate cleanly.

Separately, the consent and newsletter panels combine the `hidden` attribute with Tailwind's `flex` class. Preflight's `[hidden]{display:none}` (index 10438 in the built CSS) and `.flex{display:flex}` (index 52175) have identical specificity, so `.flex` wins and both panels are permanently laid out — invisible, `position:fixed`, `z-50`, with `pointer-events-auto` inner cards. The consent card sits bottom-right over the dock and footer; the newsletter card sits dead-centre.

## Phase 1 — Unbreak the runtime

**1a. Remove `gray-matter` from the browser bundle.** In [src/lib/loadMarkdownCollection.ts](src/lib/loadMarkdownCollection.ts), replace `import matter from "gray-matter"` with a small frontmatter splitter over the already-installed, browser-safe `js-yaml` v4 (verified: no `Buffer`, no `process` in its chunk):

```ts
import { load } from "js-yaml";

const FRONTMATTER = /^---\r?\n([\s\S]*?)\r?\n---\r?\n?/;

function parseFrontmatter(raw: string) {
  const m = raw.match(FRONTMATTER);
  if (!m) return { data: {}, content: raw };
  return {
    data: (load(m[1]) ?? {}) as Record<string, unknown>,
    content: raw.slice(m[0].length),
  };
}
```

This single change fixes all 8 broken island chunks at once. `scripts/content-presence.mjs` runs in Node and keeps using `gray-matter`.

**1b. Make the `hidden` attribute win.** Add to the base layer of [src/index.css](src/index.css):

```css
@layer base {
  [hidden] { display: none !important; }
}
```

The panels toggle `root.hidden` on a 320 ms timer so the fade can finish, so keeping the attribute (rather than swapping to a `hidden` utility class) preserves the existing transition behaviour in [consentPanel.ts](src/lib/chrome/consentPanel.ts) and [newsletterPanel.ts](src/lib/chrome/newsletterPanel.ts).

**1c. Two regression gates.**
- New `scripts/check-client-deps.mjs`: walk the `dist/_astro` import graph from every `component-url` in the built HTML and fail if it reaches `gray-matter`. Wire into `make gates`.
- A unit test asserting neither panel's root element combines the `hidden` attribute with a display utility.

Verify by re-running the headless check: no `astro-island` errors, and no `astro-island ssr` attributes left on `/courses`, `/videos` and `/stack`.

## Phase 2 — Re-mount the four orphaned views

Follow the pattern already used by `/videos`: a thin island module per route, `client:load`, wrapped in `IslandProviders`. Astro still server-renders the HTML, so crawlers and the `check-discovery` gate are unaffected.

- `ArticlesPageIsland` → [src/views/Articles.tsx](src/views/Articles.tsx), mounted from [src/pages/articles/index.astro](src/pages/articles/index.astro). Restores the "Lab **Journal**" `ListingPageHero`, `corkboard-field` + `ChalkBoomerang`, the search input, `CatalogFilterChip` row and the `ArticleIssueCard` lead/TOC grid.
- `ArticleIsland` → `RoutedIsland` on `/articles/:slug` → [src/views/article/index.tsx](src/views/article/index.tsx), from [src/pages/articles/[slug].astro](src/pages/articles/[slug].astro). Restores `ArticleHero`, the `journal-plate` featured image, the sticky `TableOfContents`, `ArticleActions` (X, LinkedIn, copy, bookmark), `ArticleCta`, `ArticleRelated`, and the `MarkdownRenderer` with all 12 directive blocks plus Shiki `CodeBlock`.
- `NotesPageIsland` → [src/views/Notes.tsx](src/views/Notes.tsx), from [src/pages/notes/index.astro](src/pages/notes/index.astro). Restores `ShortsRail`, the tag filter chips, the corkboard index-card masonry and `ShortLightbox`.
- `NoteIsland` → `RoutedIsland` on `/notes/:slug` → [src/views/Note.tsx](src/views/Note.tsx). Restores the back link, the 9:16 short embed, copy-for-LinkedIn/X and related notes.
- `/topics/[topic]` gets the same `ArticleIssueCard` treatment as `/articles`, filtered by topic.

Keep in the Astro frontmatter, not the island: `<title>`, description, canonical, OG tags, JSON-LD, and the `data-kind` attribute that `assertKnowledgeBody` in `scripts/check-discovery.mjs` requires. `PageMeta` inside the views is already a no-op when the head matches, so it can stay.

Delete the plain-markup bodies these islands replace.

## Phase 3 — Behavioural parity fixes

- **Course to lesson navigation is a dead end.** [src/views/course/index.tsx](src/views/course/index.tsx) line 58 calls `navigate('/courses/:slug/lesson/:id')`, but `CourseIsland` registers only `/courses/:slug` in its `MemoryRouter`, so the island renders nothing. Same in [src/hooks/useLessonNavigation.ts](src/hooks/useLessonNavigation.ts) line 49. These are cross-document navigations in an MPA — switch them to `AppLink` / `window.location.assign`.
- **Two stacked headers on lesson pages.** [src/views/Lesson.tsx](src/views/Lesson.tsx) line 110 renders a `fixed top-0 z-50` progress bar under `Navigation.astro`, which is also `fixed top-0 z-50`. Pre-migration the lesson happy path had no site nav (it appeared only in the not-found branch). Add a `siteNav` prop to [BaseLayout.astro](src/layouts/BaseLayout.astro) — separate from the existing chrome flag so the footer, dock and consent panel still render — and set it false on the lesson route.
- **Second course is hidden.** `content/courses/agentic-workflows-with-claude/_course.md` has `duration: "Placeholder"`, which the filter at [src/data/courses.ts](src/data/courses.ts) line 261 strips. Confirm whether that is intended.

## Phase 4 — Update the gates the new architecture invalidates

`scripts/check-js-budget.mjs` caps `/articles`, `/notes`, `/topics/agents` and `/notes/hooks-beat-instructions` at 40 KB of JS. Those are React rooms now, so move them from `KNOWLEDGE_PAGES` to `APP_PAGES` (measured, not capped) and update the rationale comment. Revise [ISLAND_MAP.md](ISLAND_MAP.md) so the documented rules match reality — in particular the "a client component must not import `@/data/*`" rule, which was never enforced and is what let the `Buffer` crash ship.

## Verification

`make verify` for the gates, plus a headless pass over `/`, `/articles`, `/articles/[slug]`, `/notes`, `/notes/[slug]`, `/courses`, `/courses/[slug]`, a lesson, `/videos`, `/stack` and `/lab` asserting: no console errors, no leftover `astro-island ssr` attributes, no above-the-fold `opacity:0`, and that the dock toggle and footer links respond to a synthetic click.