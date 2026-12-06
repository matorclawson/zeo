---
name: Workshops page redesign
overview: Rebuild `src/pages/Workshops.tsx` as an in-universe classroom page that leads with outcomes and formats, turns the 16-session wall of text into a scannable syllabus ledger with expandable detail, replaces the fake testimonials with real credentials, and prints cleanly as a program brief a faculty member can forward internally.
todos:
  - id: data
    content: "Create src/data/workshops.ts: extract all 16 sessions, add hook, outcomes[], audience, formats fields; mine content/workshops/*.md frontmatter for audience/format lines. Add FORMATS and PRACTICALITIES data."
    status: completed
  - id: intent
    content: Add teaching_invite intent to src/contexts/auth/types.ts, INTENT_HEADERS/INTENT_TAGS in AuthModal.tsx, and generalize the isB2B field branch to collect institution/program and format/term for this intent.
    status: completed
  - id: hero
    content: "Rebuild the top of Workshops.tsx: wood-frame chalkboard hero with chalk-tray and index-card invitation CTA, replacing ListingPageHero."
    status: completed
  - id: value
    content: Build the 'What your program gets' and 'What participants leave with' sections (the missing what's-in-it-for-me layer).
    status: completed
  - id: formats
    content: Build the 'Choose a format' ledger-sheet section with five formats.
    status: completed
  - id: catalog
    content: "Build the two-track syllabus ledger with CSS-grid disclosure rows (scan layer: hook + duration chip; detail layer: body, outcomes, audience)."
    status: completed
  - id: credibility
    content: Replace testimonials with the halftone journal-plate 'Who is teaching this' block plus condensed field notes; tighten the 'Where this is taught' strip.
    status: completed
  - id: practical
    content: Build the administrator practicalities section (group size, location, languages, materials, recording, lead time, fees scoped privately).
    status: completed
  - id: close
    content: Build the chalkboard dismissal closing section with the teaching_invite form, mailto, and print link.
    status: completed
  - id: print
    content: "Add the @media print block to src/index.css: hide chrome and decor, force disclosures open, flatten dark/textured surfaces, avoid page breaks in rows, print contact and URL."
    status: completed
  - id: verify
    content: Run lint, typecheck and build; visually check the page and the print preview.
    status: completed
isProject: false
---

# Workshops page redesign

## Diagnosis

The current [src/pages/Workshops.tsx](src/pages/Workshops.tsx) fails on three axes at once:

- **Off-brand.** It uses shadcn `Card` grids with `border-2 border-border/50` and a dark closing band with `blur-3xl` gradient orbs — the exact generic-SaaS vocabulary the rest of the site avoids. None of the site's classroom surfaces (`chalkboard-panel`, `index-card`, `ledger-sheet`, `wood-frame`, `date-stamp`, `pushpin`) appear anywhere on the page.
- **Undifferentiated text wall.** 16 sessions × one dense paragraph each, all rendered at equal visual weight, all expanded, with no scan layer. A program administrator cannot answer "is there something here for my MBA elective?" in under two minutes.
- **No answer to "what's in it for me."** Sessions describe *what Rod will talk about*. Nothing states what a participant can **do** afterward, and nothing states what the **institution** gets. Decision-maker questions (formats, group size, prep burden, remote/in-person, lead time) are absent.

## Target structure

Replacing the current 8 sections with 9 that each do one job:

1. **Chalkboard hero** — `wood-frame` + `chalkboard-panel` + `chalk-tray`, following [src/components/home/ChalkboardHero.tsx](src/components/home/ChalkboardHero.tsx) and the research-question board in [src/pages/About.tsx](src/pages/About.tsx) (lines 228-253). One-sentence proposition in `chalk-lettering`, ProfRod `variant="act-pointing-at-data-insights-chalkboard"` at the board, and an `index-card` "Invitation" CTA sitting on the tray. Replaces `ListingPageHero`.
2. **What your program gets** — four short blocks answering the institution's question: material audited against the management canon with theorists credited; evidence including the failures (Project Vend, the Gartner 40% cancellation forecast); a live working example rather than slides about one; and zero prep burden on the host (materials shared, adaptation to level, recording per policy).
3. **What participants leave with** — the section that is entirely missing today. Outcome-first, split by track, written as capabilities: *read a token bill the way an analyst reads a cost center*; *design a verification gate and say what it catches*; *run Soll/Ist variance thinking over delegated AI work*; *give a defended verdict on which management theories survive the agentic era*.
4. **Choose a format** — a `ledger-sheet` of five formats (guest lecture 60-90 min · seminar 90 min · half-day workshop · full teaching day · multi-session module) with what each includes and who it suits. Lets an admin match Rod to a slot before reading any topic.
5. **The catalog, two tracks** — all 16 sessions kept, restructured as syllabus ledger rows (see below).
6. **Where this is taught** — the institution proof strip, kept, tightened.
7. **Who is teaching this** — `journal-plate` + `Halftone` portrait per [src/components/home/RodStrip.tsx](src/components/home/RodStrip.tsx) lines 26-62, plus condensed field notes drawn from the `FIELD_NOTES` array in [src/pages/About.tsx](src/pages/About.tsx): ITAM Professor of the Practice, 15+ years production ML (Alibaba Cloud, Huawei, Samsung, PMI, Rasa), PhD with 20+ publications, built and sold Emplido, five languages, runs a working agent organization. **This replaces the testimonials.**
8. **Practicalities** — a compact index-card FAQ for administrators: group size, in-person (London-based, regularly Munich and Mexico City) vs remote, languages, materials, recording, lead time, and one line that fees are scoped per engagement and discussed directly. No prices.
9. **Chalkboard closing** — `chalkboard-panel` + `Filmstrip` seam, per [src/components/home/DismissalSection.tsx](src/components/home/DismissalSection.tsx), with the invitation form and a print affordance.

## The catalog: scan layer over detail layer

Each session becomes a ledger row, collapsed by default:

- Number, short title, duration chip (`date-stamp`), and a **one-line hook** — the single sentence that makes someone want it.
- Expanding reveals: the full description (kept, lightly tightened), **"Participants leave able to…"** with 3 bullets, the audience fit line, and format options.

Collapsed, all 16 fit in roughly two screens and are genuinely scannable. Expanded, nothing informative is lost.

**Implementation note:** do not use Radix `Accordion` — it unmounts closed content, which would leave the printed brief empty. Instead use a CSS-grid disclosure that keeps content in the DOM:

```tsx
<div className="grid transition-[grid-template-rows] duration-300"
     style={{ gridTemplateRows: open ? "1fr" : "0fr" }}>
  <div className="overflow-hidden">{/* detail */}</div>
</div>
```

Print CSS then forces `grid-template-rows: 1fr` so every session prints in full.

## Data extraction

Move the catalog out of the page component into a new `src/data/workshops.ts`, since each session grows from 4 fields to ~7 (`n`, `title`, `hook`, `duration`, `formats`, `body`, `outcomes[]`, `audience`, `bridge?`). Keeps the page file readable and matches how [src/data/courses.ts](src/data/courses.ts) is used. Source material for hooks and audience lines already exists in the orphaned `content/workshops/*.md` frontmatter (`audience`, `format`, `duration`) — worth mining, though those six files stay unwired.

## Print stylesheet

No `@media print` rules exist anywhere in [src/index.css](src/index.css) today. Add a block that:

- Hides `Navigation`, `Footer`, `FloatingDock`, chalk decor, and animation wrappers (`print:hidden` Tailwind variants where the element is in the page; a CSS block for shared chrome).
- Forces all session disclosures open.
- Flattens `chalkboard-panel` / `paper-grain` / `corkboard-field` to plain white with black text so it does not burn ink or render as a dark rectangle.
- Prints Rod's email and the page URL in a footer rule.
- Sets `page-break-inside: avoid` on ledger rows.

Result: Cmd-P → Save as PDF produces a clean multi-page program brief. No new UI affordance is added (per your choice), though the closing section will carry a small "Print this page" text link.

## CTA fix

`openAuthModal({ intent: "b2b_advisory" })` currently opens a modal titled **"Request an Architecture Diagnostic"** with *company size* and *primary challenge* fields — wrong framing for a faculty member inviting a lecturer. Add a `teaching_invite` intent across three files:

- [src/contexts/auth/types.ts](src/contexts/auth/types.ts) — add to the `AuthIntent` union.
- [src/components/auth/AuthModal.tsx](src/components/auth/AuthModal.tsx) — add to `INTENT_HEADERS` ("Invite Rod to your program") and `INTENT_TAGS` (`teaching_lead`), and generalize the `isB2B` field branch so this intent collects *institution / program* and *format and term* instead of company size and challenge.
- The Workshops page calls it.

The `mailto:rod@dreamhuggers.com` escape hatch stays — for institutional contacts it is often the preferred path.

## Copy discipline

Following the site's teaching voice: `pencil-label` eyebrows, `font-teaching` headings with at most one `pencil-wash` accent per view, `font-serif` body, short blocks over prose. Every factual claim traces to something already asserted in the repo. Two claims found only on this page — the NVIDIA "tutorials and content partnership" and CDTM "where Rod himself trained" — are kept as written but flagged for your confirmation, since nothing else in the repo corroborates them.

## Diagram of the new page flow

```mermaid
flowchart TD
  Hero["Chalkboard hero: one-line proposition"] --> Gets["What your program gets"]
  Gets --> Outcomes["What participants leave with"]
  Outcomes --> Formats["Choose a format"]
  Formats --> Catalog["Catalog: 16 sessions, two tracks"]
  Catalog --> Proof["Where this is taught"]
  Proof --> Rod["Who is teaching this"]
  Rod --> Practical["Practicalities for administrators"]
  Practical --> Close["Chalkboard close: invitation form"]
```