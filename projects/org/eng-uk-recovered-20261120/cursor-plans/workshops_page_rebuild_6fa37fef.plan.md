---
name: Workshops page rebuild
overview: Rebuild /workshops around the six real workshop briefs already written in content/workshops/ (currently unused), replacing invented price tiers and placeholder testimonials with a scannable, in-universe syllabus that a faculty member can forward or print.
todos:
  - id: frontmatter
    content: Enrich the six content/workshops/*.md files with track, takeaways, and profrodVariant frontmatter
    status: pending
  - id: collection
    content: Register the workshops collection in content-collections.ts and create src/data/workshops.ts
    status: pending
  - id: page
    content: "Rebuild src/pages/Workshops.tsx: teaching-register hero, two-track session ledger, formats without prices, delivery record, practicalities, inline enquiry form"
    status: pending
  - id: print
    content: Add @media print rules to src/index.css and a Print this brief action on the page
    status: pending
  - id: looseends
    content: Unify contact email, update PageMeta copy, verify build and print preview
    status: pending
isProject: false
---

# Workshops page rebuild

## The core problem

The page invents four generic price tiers (Keynote / Half-Day / Full-Day / Multi-Day) while six real, specific, well-written workshop briefs sit unused in [content/workshops/](content/workshops/). Those six are the "array of battle-tested options" — the Zero-Employee Organization management-canon audit, harness engineering, verification gates, agent cost accounting. They are exactly what a London Business School reader would find interesting, and the page never shows them.

Three things get cut outright: prices (per your instruction), the two anonymous 5-star testimonials, and the `bg-foreground` + `blur-3xl` gradient CTA that [DismissalSection.tsx](src/components/home/DismissalSection.tsx) explicitly names as an anti-pattern.

## 1. Content layer: wire up the six briefs

**Enrich frontmatter** in each of the six files in [content/workshops/](content/workshops/). They currently carry `slug, title, duration, audience, format, order`. Add:

- `track: "leadership" | "engineering"` — so a business-school reader self-selects instantly
- `takeaways: string[]` — three lines of "participants leave able to…". This is the missing "what's in it for me"; the briefs currently describe the session, never the outcome.
- `profrodVariant` — one character per session, used in the margin

Body prose stays as the abstract; it is already good and stays verbatim.

**Register the collection** in [content-collections.ts](content-collections.ts), following the `workflows` pattern:

```ts
const workshops = defineCollection({
  name: "workshops", directory: "content/workshops", include: "**/*.md",
  schema: markdownSchema({
    slug: NonEmptyString, title: NonEmptyString, duration: NonEmptyString,
    audience: NonEmptyString, format: NonEmptyString, order: z.number(),
    track: z.enum(["leadership", "engineering"]),
    takeaways: NonEmptyStringArray.default([]),
    profrodVariant: NonEmptyString.optional(),
  }),
  transform: attachContent("abstract"),
});
```

Add to the `defineConfig` content array.

**New [src/data/workshops.ts](src/data/workshops.ts)** mirroring [src/data/courses.ts](src/data/courses.ts): zod schema, `Workshop` type, sorted by `order`, plus `workshopsByTrack` helper.

## 2. Page structure

Replaces [src/pages/Workshops.tsx](src/pages/Workshops.tsx) entirely. Every section is short — blocks, not prose.

- **Hero** — `ListingPageHero` with `register="teaching"` (Fraunces; this is a teaching surface, not a marketing masthead). Badge: "For universities, business schools and companies". One-sentence subhead. Children: a three-fact strip (six sessions, 90 minutes to five days, in person or remote).
- **The offer, in three lines** — School.tsx pattern: what a host institution actually receives. No paragraph longer than two sentences.
- **The catalogue** — the page's centre of gravity. Six sessions on `graph-paper-field`, grouped under two headed tracks (*For business and management audiences* / *For engineering and operator audiences*). Each session is a single-column ledger row using `.ledger-sheet` / `.syllabus-row` with a two-column inner split: left is the meta stack (`pencil-label` for duration, format, audience), right is the abstract plus a "Participants leave able to" list of three takeaways. Each row gets `id={slug}` so one session can be linked or sent on its own.
- **How a day is assembled** — replaces the pricing grid. Four formats (single session, half day, full day, series) as short cards, described by shape and no price. Ends on "scoped to your cohort, not to a package".
- **How it is taught** — four short lines drawn from the briefs themselves: real tasks run live with the failure modes left in, participants on their own repositories, no vendor pitch, materials retained.
- **Delivery record** — replaces testimonials. `FIELD_NOTES` pattern from [About.tsx](src/pages/About.tsx) (`border-l-2 border-primary/45` + `pencil-label` + value + note): ITAM Professor of the Practice, Nebius Academy, the TUM masterclass behind [content/courses/claude-code-for-business/_course.md](content/courses/claude-code-for-business/_course.md), NVIDIA, Rasa, 15+ years industrial ML, PhD and 20+ publications. Named and checkable, which is what a committee needs.
- **Who teaches it** — ProfRod `act-tipping-hat` in the margin plus three sentences.
- **Practicalities** — the ledger a programme director actually needs: group size, remote or in person, lead time, languages (five), what participants keep, recording policy.
- **Enquiry** — `chalkboard-panel wood-frame` block with an inline form (School's `ApplyForm` pattern, not the modal — a modal cannot be printed or forwarded). Posts via `submitToKit` with `intent: "workshop-enquiry"`, `placement: "workshops_foot"`, fields for institution and audience. Rendered twice: once mid-page after the catalogue, once at the foot.

## 3. Print stylesheet

New `@media print` block at the end of [src/index.css](src/index.css) — nothing exists today. A visible "Print this brief" button near the hero calls `window.print()`.

Rules: hide `Navigation`, `Footer`, `FloatingDock`, cookie banner, chalk decor, forms and buttons; neutralise `.chalkboard-panel` / `.wood-frame` to plain bordered blocks so slate does not burn a toner cartridge; force character images off; `break-inside: avoid` on each session row; print Rod's name and the contact email as a header block; expose `/workshops` as a footer URL. Target: six sessions plus credentials on two to three clean A4 pages.

## 4. Loose ends to fix while here

- Email inconsistency: this page uses `profrod@dreamhuggers.com`, [Contact.tsx](src/pages/Contact.tsx) uses `rod@dreamhuggers.com`. Unify on the contact page's address.
- The `b2b_advisory` auth modal is titled "Request an Architecture Diagnostic" — wrong ask for a workshop enquiry. The inline form replaces it here; the modal stays untouched for other surfaces.
- `PageMeta` description rewritten for the institutional reader.

## Verification

`npm run build` (content-collections regenerates on build), then check `/workshops` renders all six sessions, anchors resolve, and print preview produces a clean multi-page brief.