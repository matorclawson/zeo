---
created: "2026-09-23"
done_when: census.json and recon.json filed with the §3 site questions answered by file:line evidence and the §4 allocation totals
genre: sow
lifecycle: RECON
"n": 1
project: profrod-site
requested_by: org#730 operator directive 2026-09-23
restaufwand: Phase 1 build list (PRC) and site integration PRs (PRS)
schema_rev: 17
sow: profrod-comic-prs
sow_repo: rodriveracom/org-zeroemployeeorg
status: FINDING
updated: "2026-09-23"
work_repo: rodriveracom/profrod-site
---

# SOW-01: profrod.ai comic layer Phase 0 recon: site census and integration findings

**Created:** 2026-09-23 · **Last-updated:** 2026-09-23 · **Status:** `FINDING` · **Lifecycle:** RECON

## Scope and evidence boundary

This is Phase 0 of org#730, the site half (PRS chain, work_repo profrod-site). It is **read-only**: the site
checkout at `/Volumes/AIPEMedia1/code/profrodai/profrod-site`, `main` at
`be69f046a510dcd886dd8c9176b610490420c329`, is unchanged (the only untracked files are two that
predate this recon). One batched, numbered-section script produced the evidence. It is filed beside
this SOW in [`../../recon/profrod-comic-phase0-20260923/`](../../recon/profrod-comic-phase0-20260923/):

| Artifact | sha256 |
|---|---|
| `site-census.mjs` | `0fb65f71138bad8fb094b22c49f43e8959a1382b9915b26b40ca4b70dc4a8467` |
| `census.json` (`profrod-site-census/0`, one row per page) | `4560ca64836fd57bfbce9b90887339574d6637b5f4978977d2d6af63a9419b34` |
| `recon.json` (§3 answers) | `01813cc02ac8928f3fb68d2115074cff51fd6c07ef45ba24e0933f91798bbda0` |

Rerun: `node site-census.mjs <profrod-site> <ducktyper worktree>` (the ducktyper worktree supplies Playwright).

## §3 site questions

1. **Collections.** `src/content.config.ts`: articles `:25` (`content/articles/**/*.md`), notes `:51`,
   courses `:126` (`**/_course.md`, `!_staging/**`), courseLessons `:216` (`**/lessons/*.md`),
   bookChapters `:281`, bookMatter `:303`, plus videos, stackTools, workflows and studyPaths.
   Thoughts = `notes`; articles/tutorials = `articles`; courses = `courses` plus `courseLessons`.
2. **Course model.** `_course.md` frontmatter holds `modules[].lessonOrder[]` (`content.config.ts:184-193`).
   Each lesson carries `id` / `moduleId` / `courseSlug` / `type` (`:227-249`). All 13 courses resolve
   with no missing or unordered lessons. `prerequisites[]` is declared per course.
3. **Markdown.** There is no MDX (0 files). `remarkPlugins: ["remark-gfm", "remark-directive"]` (`astro.config.mjs:73`).
   Article and lesson bodies render through the React `MarkdownRenderer`
   (`src/components/content/MarkdownRenderer.tsx`), not Astro's `<Content/>`. Directive containers are
   pervasive: 377 `:::callout`, 231 `:::diagram`, 230 `:::checkpoint`, 203 `:::cta`, 189 `:::steps`,
   161 `:::solution`, plus files, run and tabs. Insertion must be AST-based between top-level blocks.
4. **Images.** All 62 content images are article figures,
   `![alt](/article-media/<slug>--figure-N.webp)` (0 empty alt). They are served by
   `src/pages/article-media/[slug].webp.ts` only if the published article references the URL
   (`src/lib/articleMedia.mjs:5`); the bytes live in `content/article-media/`. Notes and lessons have
   **zero** images and no media route. Markdown images render as a bare `<img>`: there is no width,
   height or lazy mapping in `src/components/content/markdown/markdownComponents.tsx`.
5. **webp.** `scripts/svg_to_webp.py` via `make images` (`Makefile:440`); quality 82 (composite) and
   88 (raster), alpha lossless; `make check-webp` gates staleness (`Makefile:460`). It sweeps
   `public/` and the asset dirs, so a PNG dropped there is converted or fails the check.
6. **Build and validation.** `prebuild` = `content:market` + the factory package check + article-covers
   check + course catalog; `build` = astro build (4 GB heap); `typecheck` = `astro check` + tsc;
   `lint:ci`; `test` = vitest. The full build duration is not yet timed.
7. **Deploy.** `vercel.json` has `git.deploymentEnabled.main: false`, so a merge to `main` does not
   deploy. Publication is gated per piece (`notePublication.mjs`, `publication-window` script).
8. **Content column width,** measured on the built `dist/client` (build of 2026-09-22):

   | Viewport | Articles (paragraph and figure) | Notes |
   |---|---|---|
   | 360 | 285 | 312 |
   | 390 | **315** | 342 |
   | 1280 | 672 | 672 |

   A 1080 slide displays at **0.29×** on a 390 phone. Lesson pages are gated and server-rendered
   (there is no static page in `dist`), so their width is **not yet measured**; this needs a
   dev-server pass.
9. **Analytics.** GA4 `G-MJW2DZM071`, consent-gated (`ANALYTICS.md:3`). It is not readable by the
   seat, so queue priority uses the §12 default: courses first.
10. **Brand.** The DuckTyper `brands/profrod/` pack exists (see PRC SOW-01). The site uses Space
    Grotesk and Source Serif 4 (`package.json`) and profrod character art under `public/` and
    `src/assets-local/assets/{profrod,mator,quackster}`.

## Census and §4 allocation (v0 defaults)

| Type | Pages | Eligible | Projected slides |
|---|---|---|---|
| Thought (notes; median ~130 words, p90 141) | 92 | 92 | 92 |
| Article (none < 800 words; median 8 H2s) | 71 | 71 | 558 |
| Course landing | 13 | 13 | 65 |
| Course unit (text lessons) | 157 | 157 | 779 |
| Excluded: book 179 (source-pinned derivation), book-legacy 21, quiz lessons 10, listings/cards 25 | 235 | 0 | 0 |
| **Total** | **568** | **333** | **~1,494** |

Persona signal: 163 pages have tags, 13 have course `icp`, and **157 are `inferred`**.

## Findings (each needs a decision before Phase 2 insertion)

- **F1: H3 display scale.** The measured scale is 0.29×. A ~8 CSS px x-height on a phone needs
  ~27 px x-height at 1080, which is display-sized type and very few words per slide. Options:
  - (a) Reuse the existing zoom dialog pattern (`src/components/content/blocks/Diagram.tsx:132-158`,
    "explore the figure at its original size") for a comic figure.
  - (b) A 4:5 site cut (1080×1350, `instagram-post`). This adds height, not width, so it does not
    fix scale.
  - (c) Fewer panels at larger type.

  Recommended default: **(a) + (c)**. Budgets are derived from the measured 315 px, with the lightbox
  as an enhancement; type is never shrunk.
- **F2: No insertion surface for three of four page types.** Only article figures have a served route,
  and it accepts `--figure-N` names only. Notes and lessons have no media route (lessons are gated), and
  course landings have no markdown body (they render from catalog frontmatter), so a trailer has no
  anchor. This needs a reviewed PRS component PR: a comic figure directive or component with
  width/height, alt, lazy loading and zoom, and a media route covering notes and lessons under the same
  publication gate.
- **F3: Markdown images have no width or height,** so §10's layout-shift rule cannot be met with plain
  `![]()`. Covered by the F2 component.
- **F4: Lesson column width is unmeasured.** A dev-server measurement comes before any lesson slide budget.

## Next (PRS)

Once F1 and F2 are decided, the first PRS work item is the comic figure component and media route
PR, with no content changes. Content insertion starts only with the Phase 2 pilot.
