---
name: Quick Thoughts redesign
overview: "Replace the stacked-card layout on the homepage \"Quick Thoughts\" section and the /notes page with an in-universe \"index cards on a corkboard\" system: a rotating Embla card deck on the homepage, and a filmstrip shorts rail plus a filterable pinboard on /notes, backed by a shared card component family and an optional YouTube Shorts field in the note schema."
todos:
  - id: primitives
    content: Add src/components/thoughts/youtube.ts (extract the ID parser out of content/blocks/Embed.tsx and have Embed import it) and useCopyToClipboard.ts to replace the duplicated clipboard logic in LatestNotesSection.tsx, Notes.tsx, and Note.tsx
    status: completed
  - id: schema
    content: Add optional shortUrl and shortTitle to the socialNotes schema in content-collections.ts, mirror them in src/data/notes.ts (SocialNoteSchema, RawSocialNote, null-to-undefined mapping), and export a derived shorts list
    status: completed
  - id: card
    content: "Build ThoughtCard.tsx: index-card visual with margin rule, pin dot, ruled field, stamped date, chalk tag chips, hover-revealed copy buttons, and deck/board variants"
    status: completed
  - id: carousel
    content: "Build ThoughtsCarousel.tsx on Embla: looping centered deck with scroll-progress-driven rotation and scale, chalk dot pagination, chalk arrow buttons, drag, keyboard nav, hover-pausing autoplay, and reduced-motion fallback"
    status: completed
  - id: homepage
    content: Rewrite LatestNotesSection.tsx to keep the badge/heading/ChalkLine block and render ThoughtsCarousel with ~6 notes
    status: completed
  - id: shorts
    content: "Build ShortsRail.tsx, ShortCard.tsx, and ShortLightbox.tsx: filmstrip-edged horizontal rail of 9:16 poster facades that mount a youtube-nocookie iframe only on click, hiding entirely when no note has a shortUrl"
    status: completed
  - id: notespage
    content: Rewrite src/pages/Notes.tsx as hero, shorts rail, chalk filter bar (tags plus All/Notes/Shorts), and a CSS-columns pinboard of ThoughtCards, preserving the ComingSoonSection empty state
    status: completed
  - id: detail
    content: In src/pages/Note.tsx, render the vertical short player above the body when a note has shortUrl
    status: completed
  - id: verify
    content: Run build and lint, then check the homepage and /notes at desktop, tablet, and mobile widths; temporarily add a note with a shortUrl to verify the rail and lightbox, then remove it
    status: completed
isProject: false
---

# Quick Thoughts Redesign

## The design concept

Everything in this repo already speaks mid-century classroom: chalkboard green, warm cream paper, graph rules, gold stars. Notes are short handwritten takes, so the natural in-universe object is **Prof Rod's index cards, pinned to a board** — and vertical shorts become **filmstrip frames** hanging beside them.

Two surfaces, one card family:

- **Homepage `Quick Thoughts`** — a card deck carousel. Cards sit at slight, deterministic rotations; as you scroll the deck, the centered card straightens to 0deg, lifts, and gains a shadow, while neighbors tilt away and recede. That's the "rotation" you asked for, driven continuously by Embla's scroll progress rather than a static CSS transform.
- **`/notes`** — a filmstrip rail of shorts across the top, a chalk filter bar, then a masonry pinboard of index cards at mixed heights instead of the current uniform vertical stack.

## Card anatomy (the thing that makes it feel in-universe)

Each `ThoughtCard` is a library index card, not a generic rounded rectangle:

- Chalk-white card stock (`--card`) with a ruled-paper field and a red margin rule down the left, reusing the existing SVG element `[src/brand-local/motion/MarginRule.tsx](src/brand-local/motion/MarginRule.tsx)`
- A pin: `atomic-dot` at the top edge, with the pin's "shadow" grounding the card's tilt
- Title in `font-display`, preview in `Source Serif 4`, date set like a stamped due-date, tags as small chalk chips
- LinkedIn / X copy buttons that fade in on hover and focus (always visible on touch)
- `shadow-soft` at rest, `shadow-elevated` when active or hovered

## Files

### New — `src/components/thoughts/`

- `ThoughtCard.tsx` — the card, with `variant: "deck" | "board"`. Owns rotation, hover straighten, and the media thumbnail slot.
- `ThoughtsCarousel.tsx` — Embla deck. `loop: true`, `align: "center"`, neighbors peeking at the edges. Subscribes to `emblaApi.on("scroll")` and maps each slide's progress to `rotate` / `scale` / `opacity`. Chalk-dot pagination, circular chalk prev/next buttons, drag, keyboard arrows, autoplay every 6s that pauses on hover, focus, and tab-hidden.
- `ShortsRail.tsx` / `ShortCard.tsx` / `ShortLightbox.tsx` — 9:16 frames in a horizontally scrollable strip, using `[src/brand-local/motion/Filmstrip.tsx](src/brand-local/motion/Filmstrip.tsx)` for the sprocket edges. Cards render a **facade**: the YouTube poster (`https://i.ytimg.com/vi/<id>/hqdefault.jpg`) plus a play badge. The iframe is only mounted when a card is clicked, inside a `Dialog` lightbox pointed at `youtube-nocookie.com`. This keeps the page from loading a dozen iframes.
- `useCopyToClipboard.ts` — one hook to replace the three near-identical clipboard implementations currently duplicated in `LatestNotesSection.tsx`, `Notes.tsx`, and `Note.tsx`.
- `youtube.ts` — ID parsing and poster URL. The regex already exists inline in `[src/components/content/blocks/Embed.tsx](src/components/content/blocks/Embed.tsx)`; extract it there and have `Embed.tsx` import it so there's a single parser.

### Modified

- `[content-collections.ts](content-collections.ts)` — add two optional fields to the `socialNotes` schema, matching the existing flat frontmatter style:

```ts
shortUrl: NonEmptyString.optional(),
shortTitle: NonEmptyString.optional(),
```

- `[src/data/notes.ts](src/data/notes.ts)` — mirror those in `SocialNoteSchema`, `RawSocialNote`, and the `null → undefined` mapping. Export a derived `shorts` list (notes where `shortUrl` is set) so both surfaces can ask for shorts without refiltering.
- `[src/components/LatestNotesSection.tsx](src/components/LatestNotesSection.tsx)` — becomes a thin wrapper: existing badge/heading/`ChalkLine` block, then `ThoughtsCarousel`, then the "See all notes" link. Bump from 3 notes to ~6 so the deck has something to rotate through.
- `[src/pages/Notes.tsx](src/pages/Notes.tsx)` — restructured to `ListingPageHero` (unchanged, already on-brand) → `ShortsRail` → filter bar → pinboard. The board uses CSS columns (`columns-1 md:columns-2 lg:columns-3` with `break-inside-avoid`) so variable-height cards tile like a real corkboard. The filter bar derives tag chips from the notes and offers All / Notes / Shorts, with `chalk-underline` marking the active chip. `ComingSoonSection` empty state stays as-is.
- `[src/pages/Note.tsx](src/pages/Note.tsx)` — small addition only: if a note has `shortUrl`, render the vertical player above the body. Without this a short-bearing note would look empty on its own page. Not a redesign of the detail page.

## Behavior when there are no shorts

You said you'll add URLs later, so every media surface degrades cleanly: `ShortsRail` returns `null` when no note has a `shortUrl`, the Shorts filter chip hides itself, and the card's media slot collapses. The page looks intentional today and gains the rail the moment you add a `shortUrl:` line to any note's frontmatter.

## Polish and correctness details

- `prefers-reduced-motion`: autoplay off, rotation and scale flattened to a plain opacity fade — the codebase already respects this in `index.css` for `.chalk-underline`.
- Carousel is keyboard reachable, slides get `aria-roledescription="slide"`, and the live region announces position.
- Rotations are derived from the note index, not `Math.random()`, so prerendered HTML matches client render. This matters because `[scripts/prerender.mjs](scripts/prerender.mjs)` statically renders `/notes`.
- Poster images get `loading="lazy"` and explicit aspect ratios to avoid layout shift.

## Component relationships

```mermaid
flowchart TD
  notesData["src/data/notes.ts"] --> Latest["LatestNotesSection"]
  notesData --> NotesPage["pages/Notes"]
  Latest --> Carousel["ThoughtsCarousel"]
  Carousel --> Card["ThoughtCard"]
  NotesPage --> Rail["ShortsRail"]
  NotesPage --> Board["Pinboard grid"]
  Board --> Card
  Rail --> ShortCard
  ShortCard --> Lightbox["ShortLightbox (iframe on click)"]
  Card --> Copy["useCopyToClipboard"]
  ShortCard --> YT["youtube.ts"]
  Lightbox --> YT
```

## Verification

Build and lint, then load the homepage and `/notes` in the browser at 1440px, 768px, and 375px to confirm the deck rotation, the masonry tiling, and the empty-shorts state. I'll add one temporary local note with a `shortUrl` to confirm the rail and lightbox work, then remove it before finishing.