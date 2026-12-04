---
name: Classroom Homepage Redesign
overview: Rebuild the profrod.ai home page as one continuous mid-century classroom scene — chalkboard hero with an enrollment card on the chalk tray, the real first lesson served free below the fold, the trio as the room's inhabitants, and a ledger syllabus — with three inline in-universe email forms replacing today's modal-only capture.
todos:
  - id: kit-hook
    content: Extract src/hooks/useKitSubscribe.ts from the four duplicated Kit POST implementations, adding an sa_placement field
    status: completed
  - id: css-motifs
    content: Add .chalkboard-panel, .chalk-lettering, .chalk-tray, .wood-frame, .paper-grain to src/index.css with reduced-motion handling
    status: completed
  - id: tokens
    content: Align src/brand-local/tokens.ts to the Prof Rod palette (Sweater Red, Chalkboard Green, Warm Cream, Chalk White, Golden Brass) and fix --gradient-hero
    status: completed
  - id: enroll-card
    content: Build src/components/enroll/EnrollmentCard.tsx with tray, slip, and board variants and the gold-star success state
    status: completed
  - id: hero
    content: Build src/components/home/ChalkboardHero.tsx with wood-framed board, chalk-drawn headline, ChalkLine diagram, Prof Rod at the board, enrollment card on the tray
    status: completed
  - id: lesson-one
    content: Build src/components/home/LessonOneSection.tsx rendering the real preview lesson excerpt as a composition notebook spread, followed by the slip capture
    status: completed
  - id: the-class
    content: Build src/components/home/TheClassSection.tsx as pinned class portraits with pennants, replacing ProfRodEpisodesSection
    status: completed
  - id: syllabus
    content: Build src/components/home/SyllabusSection.tsx as a ruled ledger sheet replacing the bento grid and Lab section
    status: completed
  - id: journal-cork-rod
    content: Restyle LatestArticlesSection and LatestNotesSection headers, strengthen the corkboard field, and add RodStrip.tsx with halftone photo
    status: completed
  - id: dismissal
    content: Build src/components/home/DismissalSection.tsx as a chalkboard band with board-variant capture and filmstrip edge, replacing CTASection
    status: completed
  - id: assemble
    content: Rewrite src/pages/Index.tsx in the new section order and delete the six superseded home-only components
    status: completed
  - id: polish
    content: Light Chalkboard Green pass on Navigation, in-universe pass on AuthModal, fix the invalid "strategy" profrodVariant in the course frontmatter
    status: completed
  - id: verify
    content: Run tsc and build, then check the page at 390px / 768px / 1440px and with reduced motion
    status: completed
isProject: false
---

# Classroom Homepage Redesign

## The problem, precisely

[src/pages/Index.tsx](src/pages/Index.tsx) renders eight sections whose visual vocabulary is generic SaaS, not the classroom:

- Rounded-full badge pills (`bg-primary/10 px-4 py-2 rounded-full`) opening every section
- A bento feature grid headed "Start Anywhere / Pick How You Learn Best" in [ContentTypesSection.tsx](src/components/ContentTypesSection.tsx), with `rounded-3xl` cards and hardcoded orange glow shadows (`rgba(232,98,26,0.15)` — stale Atomic Orange, the palette moved to Sweater Red)
- Animated radial gradient blobs and decorative SVG "waves" in [CTASection.tsx](src/components/CTASection.tsx) and [HeroSection.tsx](src/components/HeroSection.tsx) — the single most SaaS-looking elements on the page
- Zero inline email fields. All three capture points are buttons that open [AuthModal.tsx](src/components/auth/AuthModal.tsx)

Meanwhile the classroom motifs are already built and stranded: `Filmstrip`, `GraphPaper`, `Halftone`, `GoldStar`, `ReportCard`, `Pennants`, `MarginRule`, `IndexCard` all live in `src/brand-local/motion/` and reach only `MotionPreview.tsx`. Fraunces and Routed Gothic are loaded and barely used. `.index-card`, `.journal-plate`, `.syllabus-row`, `.date-stamp`, `.chalkboard-field` exist in [src/index.css](src/index.css) and work well — [ArticleIssueCard.tsx](src/components/articles/ArticleIssueCard.tsx) is proof the register is achievable.

## The concept: one room, read top to bottom

The page is a single classroom scene in the order a class actually runs. Nothing is a "feature section."

```mermaid
flowchart TD
    Board["1. THE BOARD - chalkboard hero<br/>enrollment card on the chalk tray"]
    Lesson["2. LESSON ONE, FREE<br/>the real opening of 01-chatbot-to-coworker"]
    Trio["3. THE CLASS - Prof Rod, Mator, Quackster"]
    Slip["4. HALL-PASS SLIP - capture 2"]
    Syllabus["5. THE SYLLABUS - ledger sheet"]
    Journal["6. FROM THE JOURNAL - articles"]
    Cork["7. THE CORKBOARD - 28 thoughts"]
    Rod["8. WHO TEACHES THIS - Rod, halftone"]
    Dismissal["9. DISMISSAL - sign-up sheet, capture 3"]
    Board --> Lesson --> Trio --> Slip --> Syllabus --> Journal --> Cork --> Rod --> Dismissal
```

Capture sits above the fold, again right after the value is delivered, and again at the end — three placements, each tagged separately in Kit so we learn which one works.

## 1. The enrollment mechanism

**New:** `src/hooks/useKitSubscribe.ts` — extracts the Kit POST that is currently copy-pasted four times (`AuthModal.tsx`, [Subscribe.tsx](src/components/content/blocks/Subscribe.tsx), [School.tsx](src/pages/School.tsx), [useContactForm.ts](src/components/contact/useContactForm.ts)). Same endpoint `https://app.kit.com/forms/9079592/subscriptions`, same `no-cors` POST, plus a `sa_placement` field so the three home placements are distinguishable. Returns `{ email, setEmail, state, submit }`.

**New:** `src/components/enroll/EnrollmentCard.tsx` — one component, three variants, no modal:

- `variant="tray"` — cream index card with the red margin rule, sitting on the chalk tray of the hero board, slightly rotated (`-1.2deg`), casting a real shadow onto the green. Label lettered in Routed Gothic: `CLASS REGISTER`. One email input styled as a ruled fill-in line (underline, not a box), button in Sweater Red reading **Take a seat**.
- `variant="slip"` — a narrow hall-pass slip in the left margin flow after Lesson One, perforated top edge (dashed border), single line: "Lesson Two arrives Thursday."
- `variant="board"` — chalk-white form on Chalkboard Green for the closing dismissal band.

Success state is in-universe, not a toast: the card stamps itself with a `GoldStar` (already built at `src/brand-local/motion/GoldStar.tsx`) and Routed Gothic lettering "ENROLLED — check your inbox." Also calls `setAuthenticated(true)` from [AuthProvider.tsx](src/contexts/auth/AuthProvider.tsx) so the visitor's session reflects it.

`AuthModal` stays, but only for course unlocks and the B2B diagnostic. It gets a light in-universe pass (drop the `bg-gradient-to-r from-primary via-secondary` top bar, use the index-card treatment).

## 2. The chalkboard hero

**New:** `src/components/home/ChalkboardHero.tsx`, replacing `HeroSection`.

A near-full-viewport Chalkboard Green panel in a warm wood frame, with a chalk tray running along the bottom. Above it, cream wall. The headline is lettered in Chalk White with the existing `chalk-draw` stroke animation revealing it left to right. Prof Rod (`variant="act-pointing-at-data-insights-chalkboard"`) stands at the board, sized large, not floating in a vacuum.

Board contents, drawn as chalk:
- Small Routed Gothic annotation top-left: `TODAY'S LESSON`
- Headline (Space Grotesk per §6 — home is a show surface): the promise, one line
- A chalk diagram beneath it, using `ChalkLine` from `src/brand-local/motion/ChalkLine.tsx` — a simple three-box flow, drawn on scroll
- Chalk-dust smudges near the tray

On the tray: the `EnrollmentCard variant="tray"`, a stub of chalk, an eraser. Below the whole board, a quiet cream credibility line (Rod's ITAM / Alibaba / Huawei / Samsung / Rasa line, kept, restyled to Source Serif).

**Removed:** the bottom SVG wave, the `min-h-[90vh]` centered-text-with-two-buttons layout, the `Rocket` icon CTA.

**New CSS in [src/index.css](src/index.css):**

```css
.chalkboard-panel { /* Chalkboard Green + SVG feTurbulence dust + inset vignette */ }
.chalk-lettering  { /* Chalk White, soft text-shadow smudge, grain mask */ }
.chalk-tray       { /* wood ledge, top highlight, drop shadow onto the board */ }
.wood-frame       { /* layered inset box-shadows, warm brown */ }
.paper-grain      { /* faint fiber texture so cream fields are not flat */ }
```

All texture is CSS gradients plus one inline SVG filter — no image assets, no layout shift. Everything respects `prefers-reduced-motion` (the file already does this for `.chalk-underline`).

## 3. Lesson One, free — the value, immediately

**New:** `src/components/home/LessonOneSection.tsx`.

This is what the enrollment card promises, and it is delivered before it is asked for again. `content/courses/claude-code-for-business/lessons/01-chatbot-to-coworker.md` is already `isPreview: true`, so it is genuinely ungated. Use `getPreviewLesson()` from [src/data/courses.ts](src/data/courses.ts).

Rendered as an open composition notebook spread: `.index-card` ruling, red margin rule, Fraunces title (teaching register per §3), Source Serif body, the real first two paragraphs of the lesson, a `.date-stamp` chip with the 4-min read time, then a Sweater Red link **Continue the lesson** to `/courses/claude-code-for-business/lesson/01-chatbot-to-coworker`. Prof Rod `act-explaining-desk-edge` in the margin, small — margin presence, not hero presence, per §5.

Excerpt comes from the collection's `text` field, clamped; reuse the markdown components in `src/components/content/markdown/`.

Immediately after: `EnrollmentCard variant="slip"`.

## 4. The class — the teaching tamagotchis

**New:** `src/components/home/TheClassSection.tsx`, replacing `ProfRodEpisodesSection` and absorbing the better copy from the orphaned [TeachingTamagotchisSection.tsx](src/components/TeachingTamagotchisSection.tsx) (which is currently imported nowhere).

Three class portraits pinned to a wall — cream cards with a `Pennants` bunting strip above, each character's name in Fraunces, role in Routed Gothic chalk lettering, and their in-character line in Source Serif. Cards tilt slightly at different angles, with pushpin dots. No gradient card, no `rounded-3xl`, no emoji duck (the current orphan file renders a 🦆 emoji instead of the `Quackster` component).

The episodes are still unshipped, so the copy tells the truth in-universe: a small chalk note "First episodes are being drawn" rather than a "Get Notified When We Launch" button competing with the real capture points.

## 5. The syllabus ledger — replacing the bento grid

**New:** `src/components/home/SyllabusSection.tsx`, replacing `ContentTypesSection` and `LatestFromLabSection`.

The content inventory is lopsided — 28 notes, 10 articles, 6 workshops, 2 courses, 1 video, 1 workflow, 3 stack tools. A five-card bento grid gives a 1-item Lab the same visual weight as a 28-item corkboard, which is both dishonest and thin-looking. A ledger sheet does not: rows are equal by nature, and a small number in a ruled count column reads as a fact, not a failure.

Rendered with the existing `.syllabus-row` class and `ReportCard` motif from `src/brand-local/motion/ReportCard.tsx`: ruled lines, a Fraunces header "The Syllabus", rows for Courses / Articles / Thoughts / Videos / Lab / Stack, each with a one-line description and a right-aligned count in the ledger column. Golden Brass gold star only on rows that have earned depth. Faint `GraphPaper` behind the sheet.

## 6, 7, 8. Journal, corkboard, and Rod

- **Journal** — keep [LatestArticlesSection.tsx](src/components/LatestArticlesSection.tsx) largely as-is; `ArticleIssueCard` is already correct. Restyle only the section header to drop the pill badge.
- **Corkboard** — keep [LatestNotesSection.tsx](src/components/LatestNotesSection.tsx)'s carousel, strengthen the `.corkboard-field` background (it is currently a 60px grid at 5% — make it read as cork with pushpins) and drop the pill badge. 28 notes is the deepest content well on the site and deserves the volume it has.
- **Who teaches this** — small new strip, `src/components/home/RodStrip.tsx`: Rod Rivera's photo under the `Halftone` treatment from `src/brand-local/motion/Halftone.tsx` (§4.9 exists precisely for this), two sentences, link to `/about`. This is what makes the page read as a person's teaching surface rather than a product.

`FeaturedCoursesSection` stays (already uses `heading-teaching` and syllabus cards) but moves up next to the syllabus ledger, with its own pill badge removed.

## 9. Dismissal

**New:** `src/components/home/DismissalSection.tsx`, replacing `CTASection`.

A Chalkboard Green band — no gradient blobs, no waves. Chalk-lettered "Class dismissed. The next one's already written." with `EnrollmentCard variant="board"`, and Prof Rod `act-tipping-hat`. A `Filmstrip` strip runs along the bottom edge as the transition into the footer.

## Cross-cutting cleanups

- **Palette drift:** [tokens.ts](src/brand-local/tokens.ts) still declares Atomic Orange `#E8621A` as `primary` while [index.css](src/index.css) overrides it with Sweater Red `#C8402F`. Align `tokens.ts` to the brand spec values (Sweater Red, Chalkboard Green, Warm Cream `#F6EFE1`, Chalk White `#FFFDF7`, Golden Brass `#C9963B`) so the two sources agree — the brand doc is explicit that conflicts get flagged, not silently resolved. Also fix `--gradient-hero`, still built from the old orange/teal.
- **Broken asset:** `content/courses/claude-code-for-business/_course.md` sets `profrodVariant: "strategy"`, which is not a key in [ProfRodRegistry.ts](src/assets-local/characters/ProfRodRegistry.ts) — `resolveMatorVariant` casts it through, yielding an undefined image src on the course card. Change to a real variant.
- **Navigation:** [Navigation.tsx](src/components/Navigation.tsx) gets a light pass — §2 names navigation as a Chalkboard Green surface. Keep the link set unchanged (RULING-032).
- **Delete after the swap** (all are home-page-only, confirmed by grep): `HeroSection.tsx`, `ContentTypesSection.tsx`, `CTASection.tsx`, `LatestFromLabSection.tsx`, `ProfRodEpisodesSection.tsx`, `TeachingTamagotchisSection.tsx`.

## Brand compliance check

- Space Grotesk on the hero masthead (show register), Fraunces on Lesson One and the syllabus (teaching register) — the §3 two-rooms rule
- Routed Gothic only as drawn lettering inside the board and on card labels, never body or headings (§3 amendment A1(d), domain split)
- Sweater Red as the only accent; Chalkboard Green as the only structural dark; Golden Brass reserved for earned marks (the enrollment gold star, syllabus depth markers)
- Atomic Orange and Retro Teal removed from all home surfaces
- Projector Blue appears only on the closing filmstrip
- Prof Rod in the hero (show surface, permitted) and in the margin everywhere else (§5)
- No orbitals, no alchemy glyphs, no gradient meshes, no emoji

## Verification

`npm run build` and `npx tsc --noEmit` clean, then a dev server pass at 390px, 768px, and 1440px, and a reduced-motion pass. The render is the verdict — you look at the real page before anything else lands.