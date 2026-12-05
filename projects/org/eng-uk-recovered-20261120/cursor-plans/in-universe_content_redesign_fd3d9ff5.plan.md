---
name: In-universe content redesign
overview: Upgrade Articles, Videos, and Courses (lists, details, and lesson player) into distinct classroom metaphors per PROFROD Visual Identity v1 — Fraunces on teaching surfaces, filmstrip/Projector Blue on video, Routed Gothic only for drawn annotations, matching the Thoughts corkboard bar.
todos:
  - id: phase-0-tokens
    content: "Token hygiene: kill retro-* / pastel levels; add Projector Blue; @font-face Fraunces + Routed Gothic from fonts/ into font-teaching / font-annotation"
    status: completed
  - id: phase-1-articles-list
    content: "Rebuild /articles as Lab Journal: Fraunces titles, issue filters, ArticleIssueCard, asymmetric editorial layout"
    status: completed
  - id: phase-1-articles-detail
    content: Article detail as teaching essay — Fraunces title, red margin rule, ruled surface, margin TOC, Rod margin presence; wire LatestArticlesSection
    status: completed
  - id: phase-2-videos-list
    content: Rebuild /videos as Educational Film with Filmstrip + Projector Blue reel cards; fix category source of truth
    status: completed
  - id: phase-2-videos-detail
    content: Video detail as projector frame + cue-card tabs + Routed Gothic chalk labels; MarkdownRenderer transcript
    status: completed
  - id: phase-3-courses-list
    content: Rebuild /courses as School Register — Fraunces, pennants, ReportCard syllabus cards
    status: completed
  - id: phase-3-course-detail
    content: Course detail — index-card modules, blotter sidebar, syllabus ledger, margin Prof Rod
    status: completed
  - id: phase-3-lesson
    content: Lesson player as workbook desk — type surfaces, report-card progress, earned gold stars on quiz
    status: completed
  - id: phase-3-home-courses
    content: Align FeaturedCoursesSection to courses.ts + new visual language
    status: completed
isProject: false
---

# In-Universe Content Sections Redesign

Authority: [PROF ROD — Visual Identity Specification v1](brand) (Classroom of the Atomic Age) + Amendment 2026-08-01 (Routed Gothic). Same building, different room — this pass makes Articles / Videos / Courses unmistakably **the classroom**, not a generic content CMS.

## Design thesis

Notes succeeded because it is **not another card grid** — it is Prof Rod’s classroom bulletin board (cork + ruled index cards + filmstrip shorts). Articles, Videos, and Courses get the same treatment: **one exclusive motif family per section**, drawn from v1 §4 and the kit in [`src/brand-local/`](src/brand-local/).

| Section | Brand register | Metaphor | Motifs (v1 §4) |
|---------|----------------|----------|----------------|
| **Thoughts** (done) | Short-form classroom scrap | Corkboard + index cards | Index cards, date stamps, filmstrip shorts |
| **Articles** | **Teaching** essay | Lab journal / science periodical | Red margin rule, ruled paper, halftone plates, Fraunces titles |
| **Videos** | Episode / film surface | Classroom educational film | Filmstrip frames, **Projector Blue**, chalk labels |
| **Courses + Lessons** | **Teaching** track / school | Report card + composition workbook | Report card, pennants, index-card modules, graph paper, earned gold stars |

### Typography register (v1 §3 + Amendment)

Fonts are already on disk — not yet wired into CSS/Tailwind:

| Face | Local source | Role |
|------|--------------|------|
| **Space Grotesk** | Google Fonts (existing) | Show / chrome / UI |
| **Fraunces** | [`fonts/fraunces/`](fonts/fraunces/) — variable TTFs + `static/` cut | Teaching display → `font-teaching` |
| **Source Serif 4** | Google Fonts (existing) | Body everywhere |
| **Routed Gothic** | [`fonts/routed-gothic/`](fonts/routed-gothic/) — upright + italic + narrow/wide | Drawn annotation only → `font-annotation` |
| **JetBrains Mono** | (mono token) | Code lessons |

**Register rule:** Fraunces headline = class in session; Space Grotesk = show. Articles + Courses = Fraunces. Video mastheads stay Space Grotesk; Routed Gothic only on chalk film labels / one Rod’s note per view.

**Concrete `@font-face` choices (Phase 0):**
- Fraunces: prefer the variable fonts (`Fraunces-VariableFont_SOFT,WONK,opsz,wght.ttf` + italic twin) for weight/opsz flexibility on teaching titles; keep `fonts/fraunces/OFL.txt` with the face
- Routed Gothic: load upright `routed-gothic.ttf` as the default annotation face; optionally `routed-gothic-italic.ttf` for emphasis — do **not** ship all nine width/posture files unless a surface earns them (narrow for tight chalk labels is the only likely add)

### Color register

- Base/structure/accent: Warm Cream / Chalkboard Green / Sweater Red / Golden Brass (ceremonial, earned)
- **Projector Blue `#8FAFC7`** — keep for this pass; reserved for video surfaces only (film housing accents, play chrome). Add as `--projector` / `projector` token
- No Atomic Orange / Retro Teal as layout accents; no emerald/amber/purple level chips
- Gold stars: Golden Brass, **earned only** (quiz pass, lesson complete) — never decorative filler

### Character presence (v1 §5)

- **Teaching pages** (articles, courses, lessons): Prof Rod is **margin presence** — seated-reading / chalk-in-hand beside headers, never the joke in the hero. Substance delivered straight.
- **Video / show surfaces**: more expressive Prof Rod permitted; Mator/Quackster only as guests
- Empty states: Mator searching for articles filter-miss; Prof Rod teaching for courses
- Quackster: only where earned delight fits (quiz wink) — alchemy glyphs never on these pages

### Surface taxonomy

Reuse [`SurfaceTexture.tsx`](src/brand-local/surfaces/SurfaceTexture.tsx): listings `graph`; reading `ruled`; chalkboard fields for dark teaching CTAs; decorations chalk at 10–20% opacity behind content.

---

## Phase 0 — Foundations (tokens + type)

1. **Kill orphan classes** — replace `bg-retro-cream`, `text-retro-brown`, `shadow-retro`, `prose-retro`, `retro-grid`, `font-body` call sites with brand utilities (`bg-background`, `text-foreground`, `shadow-card`, `font-serif`, `SurfaceTexture`). Prefer replace over inventing aliases.
2. **Add Projector Blue** to [`src/index.css`](src/index.css) + [`src/brand-local/tailwind-preset.ts`](src/brand-local/tailwind-preset.ts) (live site CSS already overrides primary to Sweater Red — don’t reintroduce Atomic Orange).
3. **Wire Fraunces from [`fonts/fraunces/`](fonts/fraunces/)** — `@font-face` the variable upright + italic TTFs; expose `--font-teaching` / Tailwind `font-teaching`; add `.heading-teaching`. Ensure Vite serves/bundles from `fonts/` (import URL or `public`/`src/assets` path — pick one and keep OFL beside the face).
4. **Wire Routed Gothic from [`fonts/routed-gothic/`](fonts/routed-gothic/)** — `@font-face` `routed-gothic.ttf` (+ italic if needed) → `--font-annotation` / `font-annotation`. Domain split: READ (web copy) vs DRAWN (chalk/annotation only). No National Park fallback unless render fails later.
5. **Level chips** on Courses: Beginner / Intermediate / Advanced → chalkboard green / golden brass / sweater red — not Tailwind pastels.
6. Extend [`ListingPageHero`](src/components/ListingPageHero.tsx) with `register: "show" | "teaching"` so teaching list heroes use Fraunces on the title/accent.

---

## Phase 1 — Articles: teaching essay / lab journal

### List ([`src/pages/Articles.tsx`](src/pages/Articles.tsx))

- Hero: `register="teaching"`, badge “Fresh from the Lab” / Field Reports; Prof Rod **margin** (`reading`), not center-stage
- Filters: Notes-style chips (not rounded-full SaaS pills); search as catalog find field
- New `ArticleIssueCard` in `src/components/articles/`:
  - Chalk-white stock + **red margin rule** (`.index-card` language)
  - **Fraunces** title; Source Serif excerpt; `.date-stamp` meta
  - Image as **halftone plate** (`Halftone`), not floating rounded media card
  - Layout: asymmetric editorial (featured lead + TOC stack), not equal 3-col grid

### Detail ([`src/pages/article/*`](src/pages/article/))

- Essay register: **Fraunces** H1, red margin rule on the reading column, `SurfaceTexture variant="ruled"`
- Drop `retro-grid`; byline as publication meta (sparing Sweater Red links)
- Featured image: journal plate with registration marks; halftone treatment if/when human photography appears
- TOC as margin index; optional **one** Routed Gothic “Rod’s note” callout max (annotation face, Sweater Red)
- Related: index-card links; CTA: chalkboard green strip + Chalk White type
- Prof Rod: margin companion on long essays, not hero takeover

**Homepage:** wire [`LatestArticlesSection.tsx`](src/components/LatestArticlesSection.tsx) to the new card language.

---

## Phase 2 — Videos: educational film (show register)

### List ([`src/pages/Videos.tsx`](src/pages/Videos.tsx))

- Space Grotesk masthead; badge “On Film” / Classroom Reels
- `VideoReelCard`: dark film housing + `Filmstrip` sprockets; **Projector Blue** frame accents / play chrome
- Duration stamp; category as **Routed Gothic chalk label** on the frame (drawn lettering)
- Hover: frame advance / lift — not generic card bounce
- Derive categories from content (fix hardcoded list vs `"Walkthroughs"` mismatch in [`src/data/videos.ts`](src/data/videos.ts))

### Detail ([`src/pages/Video.tsx`](src/pages/Video.tsx) — split as needed)

- Projector frame player: sprocket rails, title card, Projector Blue play-state chrome
- Tabs as film cue cards / chalk tabs
- Transcript via `MarkdownRenderer` + Source Serif
- Related: mini film cells
- Split monolith only as needed for the visual work

---

## Phase 3 — Courses + Lessons: school register

### List ([`src/pages/Courses.tsx`](src/pages/Courses.tsx))

- Teaching hero (Fraunces); level filters as **pennants** / grade chips in brand colors
- `CourseSyllabusCard`: **report-card / ledger** asymmetry ([`ReportCard.tsx`](src/brand-local/motion/ReportCard.tsx)); Fraunces course title; lesson/duration as grade columns
- No decorative gold stars on list cards — stars only when earned later
- Chalk watermark low opacity; CTA on chalkboard field

### Course detail ([`src/pages/course/*`](src/pages/course/))

- Fraunces masthead; Prof Rod margin (chalk-in-hand / teaching)
- Modules as **slightly rotated index cards** with red top rule (v1 §4.4)
- Sidebar → desk blotter / hall pass (cream, red margin, one Sweater Red CTA)
- Curriculum → syllabus ledger; builder sections on **graph paper**
- Fix all `retro-*` leftovers

### Lesson player ([`src/pages/Lesson.tsx`](src/pages/Lesson.tsx) + [`src/components/lesson/*`](src/components/lesson/))

Workbook desk chrome:
- Header: Fraunces lesson title + **report-card progress strip**
- Surfaces by type: video → mini film + Projector Blue; text → ruled + red margin; code → graph paper; quiz → graded sheet
- Footer: stamped “Previous / Next period”
- Locked: hall-pass + Prof Rod margin
- Quiz pass: **earned Golden Brass gold star** (and optional Quackster wink) — never pre-decorated

**Homepage:** align [`FeaturedCoursesSection.tsx`](src/components/FeaturedCoursesSection.tsx) to `courses.ts` + new cards.

---

## Shared building blocks

- `font-teaching` / `font-annotation` utilities + `.heading-teaching`
- Filter chips shared with Notes pattern if duplication is real (`CatalogFilterChip`)
- Existing: `.index-card`, `.date-stamp`, `.label-mono`, `.chalk-underline`, `.pencil-wash`, `.corkboard-field`
- New only if reused 2+: `.film-housing`, `.journal-plate`, `.syllabus-row`
- Prefer brand motion: `Filmstrip`, `Halftone`, `ReportCard`, `Pennants`, `ChalkShapes`, `SurfaceTexture`, `MarginRule`, `GoldStar` (earned)

Do **not** invent a fourth generic `ContentCard`. Section-owned: `ArticleIssueCard`, `VideoReelCard`, `CourseSyllabusCard`.

---

## Motion budget

| Surface | Motions |
|---------|---------|
| Articles | Lead plate fade-up; stamp appear; filter crossfade |
| Videos | Filmstrip hover advance; Projector Blue play chrome |
| Courses | Subtle report-card rule settle / pennant settle |
| Lesson | Progress strip fill; quiz mark + gold-star earn |

All honor `prefers-reduced-motion`.

---

## Out of scope / constraints

- No full markdown body rewrites (hero/empty-state copy only)
- No new character asset generation
- No alchemy glyphs, SA orbital badges as primary iconography, gradient meshes, cool-AI blue neutrality
- Routed Gothic never used for UI chrome, body, or headings
- Preserve auth, bookmarks, progress storage — restyle only
- Notes left as reference; share primitives only

---

## Implementation order

```mermaid
flowchart LR
  P0[Phase0 TokensAndType] --> P1[Phase1 Articles]
  P0 --> P2[Phase2 Videos]
  P0 --> P3[Phase3 Courses]
  P1 --> HomeA[LatestArticlesSection]
  P3 --> HomeC[FeaturedCoursesSection]
  P3 --> Lesson[LessonPlayerChrome]
```

Phase 0 first so Fraunces / Routed Gothic / Projector Blue exist before any section consumes them; then Articles (teaching type bar), Videos (film + blue), Courses+Lesson (school loop).
