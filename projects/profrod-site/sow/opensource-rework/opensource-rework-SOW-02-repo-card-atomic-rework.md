---
sow: opensource-rework
n: 2
supersedes: 1
schema_rev: 17
project: profrod-site
status: PROGRESS
lifecycle: DECISION-RECORD
created: '2026-08-17'
updated: '2026-08-17'
genre: sow
done_when: "npx astro check exits 0 errors/0 warnings (387 files, 134 hints — unchanged
  from SOW-01's own baseline); npx vitest run passes all 17 files/148 tests; node
  scripts/content-lint/index.mjs --all shows 166/166 files passing; npm run lint:ci
  is clean; a screenshot of /open-source at 1440px shows the new .schematic-card
  RepoCard (corner brackets, hexagon GitHub glyph, bracketed role tag, monospace
  readout footer) instead of the SOW-01 plain rounded-border box, holding up dense
  across all 17 cards/3 org groups at both 1440px and 390px — all met this session,
  see below"
restaufwand: "0 code work. Master still needs to (a) view the screenshots and give
  the visual/perceptual verdict this stream cannot rule on itself per doctrine's
  three-checkpoint list — does the new card actually read as atomic-futuristic to
  Master's own taste, not just to this stream's — and (b) commit — left uncommitted
  on explicit instruction, not an oversight."
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: rodbot
last_head_sow_repo: self
last_head_work_repo: 8a9eadc
requested_by: "Master (profrod-site), verbatim operator feedback relayed in spawn
  message: SOW-01's rework 'is better but the design and layout now became very
  generic, it uses default shadcn components... develop a dedicated in-universe
  component for these cards... fits into our atomic futuristic our friend the atom
  classroom'"
---

# SOW-02: RepoCard rework — a dedicated atomic-futuristic component, not another recycled motif

**Execution model: AGENT** (`RULING-038`, ACKNOWLEDGED in this stream's own inbox this
session — not `RULING-206`, which this corpus has already recorded as fictitious once).

This is a follow-on scope in the same `opensource-rework` stream as SOW-01
(`opensource-rework-SOW-01-open-source-page-full-rework.md`, landed at `463fe97` on
`profrod-site` main). SOW-01 fixed the text-wall and border-bleed defects. This rev
answers the operator's next complaint: the fixed card still looked like a generic
shadcn component with no brand identity, sitting oddly between the page's own
`ChalkAtom` hero decoration and its wood-framed chalkboard CTA.

## Problem, read directly off the SOW-01 baseline screenshot before touching anything

Started the dev server (`npm run dev`, port 8080 per `package.json`), confirmed `200`
on `/open-source`, and screenshotted the current (SOW-01) state as the real baseline —
no `chromium-cli` binary present on this host (as SOW-01 also found), so a small
Playwright driver was written against the local install at
`/private/tmp/ducktyper-before-baseline/node_modules/playwright` (absolute-path import,
same workaround SOW-01 used, since `playwright` is not a project dependency here).

The baseline crop (`opensource-card1` equivalent, retaken as `baseline-desktop-crop.png`)
confirms the complaint precisely: `rounded-lg border border-foreground/10 bg-card p-4
shadow-card` is a plain white rounded rectangle with a thin gray border and a soft pill
badge — the exact shape of a default shadcn `<Card>` + `<Badge>`, carrying zero
Prof-Rod-specific visual vocabulary. In the full-page shot this is visually jarring:
the hero above it has a hand-chalked `ChalkAtom` starburst, the CTA below it is a
wood-framed chalkboard panel, and between them sits what could be any SaaS dashboard's
card grid.

## Constraint: no recycled motif

Per the operator's explicit instruction, the new card was NOT built on any of the
site's existing card classes:

- **`.index-card`** (`src/index.css:387`) — library-index-card motif with a fixed red
  gutter rule, used by `Workshops.tsx`, `About.tsx`, `CourseSidebar.tsx`, and others.
  SOW-01 already pulled `RepoCard` off this class for the border-bleed fix; this rev
  confirms it stays off.
- **`.pencil-label`** (`src/index.css:580`) — still used for the org section headers
  and jump-nav label on this same page (`OpenSource.tsx`'s own `pencil-label` spans,
  left untouched — those are page chrome, not the card).
- **`.chalkboard-panel`** (`src/index.css:471`) — the cork/board treatment, used for
  this same page's own CTA section. Confirmed by grep this is a distinct visual
  system from anything a repo-listing card should reach for.
- **Anki/flashcard styling** — grepped for `anki` sitewide; no hits in `src/`. Confirmed
  not a live class name anywhere, so nothing to avoid reusing beyond the instruction's
  intent (no flip-card/index-card-adjacent treatment was built either).

Grepped the wider `src/` tree for other in-universe card systems already in use for
distinct content types, so "yet another reused motif" had a concrete referent:
`StackTool.tsx` uses a `rounded-2xl border-2 border-*/20/30 bg-card` treatment (visibly
different from both `.index-card` and the SOW-01 `RepoCard` — a third card language
already live on the site). The new component needed to be visually distinct from that
too, not just from the two paper/board motifs named explicitly.

## Grounding: real primitives and tokens, verified live before use

- **`ChalkAtom`** (`src/brand-local/primitives/ChalkShapes.tsx:33`) — read directly,
  confirmed hand-authored (irregular ellipse rotations, broken chalk-skip dasharrays,
  a non-circular nucleus, three off-center electron dots), and confirmed by its own
  doc comment as replacing `AtomicOrbital` "by ROLE, not shape." Used sitewide already
  (`ListingPageHero.tsx`, `School.tsx`, `Workshops.tsx`, `About.tsx`, `NotFound.tsx`,
  `ArticleBody.tsx`) via `@sa/brand/primitives/ChalkShapes`, including on this very
  page's hero. The new card does not reuse `ChalkAtom` itself (that would just be a
  fourth copy of the page's one big idea); instead it draws on the same file's
  **`ChalkOrbit`** — a single sweeping dashed ellipse — as a corner accent, so the card
  echoes the room's vocabulary without repeating its centerpiece shape.
- **`AtomicOrbital`** (`src/brand-local/primitives/RetroShapes.tsx`) — grepped for call
  sites: zero real usage found outside `brand-local/index.ts`'s re-export and its own
  file. Confirmed dead per the file's own predecessor status; not built on.
- **`Starburst` / `Boomerang`** (same file, non-`Chalk`-prefixed) — grepped for call
  sites: also effectively unused outside the `brand-local/index.ts` re-export barrel;
  every live call site in `src/views/*` and `src/components/*` uses the `Chalk*`
  versions (`ChalkStarburst`, `ChalkBoomerang`) instead. Confirmed by grep, not
  assumed from the name — neither the raw `RetroShapes` versions nor their names were
  used in the new card.
- **`src/brand-local/tokens.ts`** — read in full, including the 2026-08-10 resolution
  comment distinguishing live Prof Rod accents (Sweater Red as `primary`, Chalkboard
  Green as `secondary`, Golden Brass as `accent`, Projector Blue as `--projector`,
  scoped "tertiary, video surfaces only") from the demoted Zero-Employee-Organizations
  colors (`atomicOrange`, `retroTeal` — present only for cross-brand reference, not a
  Prof Rod layout accent per the file's own comment). The new card uses `--secondary`
  (Chalkboard Green) as its structural line color and `--accent` (Golden Brass) as its
  corner-bracket/role-tag color, leaving `--primary` (Sweater Red) as the hover-state
  accent — consistent with how the rest of the site reserves red for interactive/link
  emphasis. `--projector` was deliberately not used, respecting its own scoping comment.
  No new hex values were invented; every color in the new CSS is `hsl(var(--token) /
  opacity)` against an existing token.
- **`ClassroomDecoration.tsx`** — read as the reference composition: confirms
  `ChalkAtom` and `ChalkOrbit` are meant to sit at low opacity (10-20%) behind content,
  never on top of it, and that the room's "one big idea" is the atom, kept singular.
  The new card's `ChalkOrbit` corner accent follows the same discipline: `text-secondary/[0.08]`
  at rest, brightening to `/0.25` only on hover/focus — present but never louder than
  the card's own text.
- **`font-mono`** (JetBrains Mono, `tokens.ts` `fontTokens.mono`) and **`font-annotation`**
  (Routed Gothic, the site's existing "drawn annotation" face used for `.pencil-label`)
  — both existing type tokens, no new type system introduced.

## The new component: `.schematic-card`

Added a new CSS class (`src/index.css`, `§4.9`, inserted alongside the site's other
dedicated content-type classes — `.index-card`, `.chalkboard-panel`, `.graph-paper-field`,
`.ledger-sheet` — following that file's own established one-class-per-motif convention)
and rewrote `RepoCard` in `src/views/OpenSource.tsx` to use it instead of the SOW-01
plain box.

Visual concept: **the instrument panel / wall-diagram**, not the notebook page — the
science classroom's OTHER prop, distinct from the paper/pencil register used
everywhere else on the site. Concretely:

- **Corner brackets** (`.schematic-card::before`/`::after`) — two right-angle marks in
  Golden Brass at the card's top-left and top-right corners, echoing a schematic
  diagram's crop marks or a lab specimen's registration marks. Brighten to Sweater Red
  on hover/focus, giving the interactive state its own distinct signal beyond the
  existing focus ring.
- **Hairline top rule** — a 2px Chalkboard-Green rule across the full card width,
  reading as a readout baseline/panel seam rather than a notebook margin (the thing
  SOW-01 had to fix used the same green-adjacent secondary color as a decorative rule
  that collided with content; this rev's rule is deliberately at the card's very top
  edge, above all text, so it cannot repeat that defect).
- **Hexagon GitHub glyph** — the persistent icon SOW-01 required (clause 3) redrawn as
  a small hexagon-clipped mark (CSS `clip-path: polygon(...)`, no new SVG asset) rather
  than lucide's bare `<Github>` glyph floating unframed, giving the repo-identity signal
  its own technical-panel framing.
- **Bracketed role tag** — `[ AUTHOR ]` / `[ MAINTAINER ]` / `[ CREDITED ]` in
  monospace, replacing the SOW-01 soft rounded-pill badge (the single most
  shadcn-`Badge`-reading element in the old card). Brackets-as-punctuation read as a
  console/schematic label rather than a UI chip.
- **`ChalkOrbit` corner accent** — the single sweeping dashed ellipse primitive,
  absolutely positioned at low opacity behind the card's top-right corner, brightening
  on hover. This is the one hover/corner "nucleus and orbit" treatment the brief asked
  for, built from the real primitive rather than a new hand-drawn shape.
- **Monospace readout footer** — `language // receipt` replacing the SOW-01
  `language · receipt` line, keeping SOW-01's truncation/ellipsis behavior intact but
  swapping the separator glyph and type to read as a terminal/log line rather than
  prose, with a Chalkboard-Green top rule separating it from the tagline the way a
  panel's data row is separated from its label.
- **Square corners, not `rounded-lg`** — the old card's soft-rounded shadcn corners
  were dropped along with the shadcn shape they signaled; the schematic register reads
  through hard edges plus the corner-bracket accents instead.

Everything SOW-01 fixed stays intact: no text-wall (still just tagline + one-line
footer, the `description` body paragraph still not rendered on the card, unchanged
from SOW-01's own scope decision), unambiguous "this is a GitHub repo" signal
(hexagon-framed GitHub glyph + repo name, still persistent/non-hover), the role badge
(now bracketed instead of pill-shaped), works across the `sm:grid-cols-2 lg:grid-cols-3
xl:grid-cols-4` grid unchanged, and truncates long names with an ellipsis (unchanged
`truncate` class, verified still firing on the longest repo names in the screenshots
below, e.g. `transformation-tra…`, `agency-data-onboar…`, `why-voice-ai-agent…`).

## Iteration discipline (screenshots, looked at before proceeding at each step)

1. **Baseline** — SOW-01's card as currently shipped, full page + single-card crop,
   before any change in this rev. Confirmed the plain-shadcn-box read directly.
2. **Pass 1** — first `.schematic-card` build: corner brackets, hexagon icon, bracketed
   role tag, `ChalkOrbit` hover accent, monospace footer. Looked at the full-page grid
   and a single-card crop. At-rest legibility was too weak: corner brackets nearly
   invisible at card scale, role tag still read close to a plain label.
3. **Pass 2** — strengthened corner-bracket stroke width/size and opacity, added the
   hover-state color shift (Golden Brass → Sweater Red), confirmed via a dedicated
   hover screenshot (`page.hover()` + crop) that the interactive state actually renders
   as designed, not just in the stylesheet. Checked the full 17-card/3-org-group grid
   at 1440px: the treatment holds up densely, stays legible at grid scale, and reads
   distinct from both the chalkboard CTA below it and the `StackTool.tsx` card
   language elsewhere on the site.
4. **Mobile check** — 390px width, full page and a single-card crop. Single-column
   stack, brackets and bracketed tag remain crisp, no collision or noise at the
   narrower width.
5. **Final** — fixed a cosmetic-only screenshot artifact (the cookie-consent panel was
   covering part of the grid in earlier shots because the driver's localStorage seed
   used the wrong record shape; corrected to match `analyticsConsent.ts`'s actual
   `{version, status: "declined", updatedAt}` shape) and retook clean final desktop +
   mobile screenshots for this record.

## Done when

Met this session:

1. `npx astro check` → 387 files, 0 errors, 0 warnings, 134 hints — identical to
   SOW-01's own recorded baseline (same file count, same hint count; no new
   diagnostics introduced by the CSS/TSX change).
2. `npx vitest run` → 17 files, 148 tests, all pass — identical to SOW-01's baseline.
3. `node scripts/content-lint/index.mjs --all` → 166/166 files pass, avg 81 —
   consistent with SOW-01's own recorded 166/166, confirming the presentational-only
   change touched no content scoring.
4. `npm run lint:ci` (`ESLINT_STRICT=1`, `--max-warnings=0`) → clean.
5. `git status --short` → exactly two files touched, `src/index.css` and
   `src/views/OpenSource.tsx`. `content/opensource/*.md` and `src/data/opensource.ts`
   were not touched — no concrete reason surfaced during this rev to touch the data
   layer; this was presentational only, as scoped.
6. Screenshots at 1440px (full grid + single-card crop + a dedicated hover-state crop)
   and 390px (full page + single-card crop) confirm: the new `.schematic-card` renders
   distinctly from the SOW-01 plain-box card on every one of the 17 repo cards across
   all 3 org groups; corner brackets, hexagon glyph, bracketed role tag, and monospace
   readout footer are legible at both grid density and single-card scale; the hover
   state (brightened orbit ring, brackets shifting to Sweater Red, slight lift) renders
   as designed; long repo names still truncate with an ellipsis rather than overflowing
   the card.

## Screenshots (session-local, not committed — paths for Master's review)

- Baseline (SOW-01 card, before this rev's change), full page:
  `/private/tmp/claude-501/-Users-rodbot-code-profrodai-profrod-site/38e77ebb-2f56-4510-81c1-a180168435fc/scratchpad/baseline-desktop-full.png`
- Baseline, single-card crop:
  `/private/tmp/claude-501/-Users-rodbot-code-profrodai-profrod-site/38e77ebb-2f56-4510-81c1-a180168435fc/scratchpad/baseline-desktop-crop.png`
- Pass 1 (first schematic-card build), full page:
  `/private/tmp/claude-501/-Users-rodbot-code-profrodai-profrod-site/38e77ebb-2f56-4510-81c1-a180168435fc/scratchpad/pass1-desktop-full.png`
- Pass 1, single-card crop:
  `/private/tmp/claude-501/-Users-rodbot-code-profrodai-profrod-site/38e77ebb-2f56-4510-81c1-a180168435fc/scratchpad/pass1-desktop-crop.png`
- Pass 2 (strengthened brackets + hover state), full page:
  `/private/tmp/claude-501/-Users-rodbot-code-profrodai-profrod-site/38e77ebb-2f56-4510-81c1-a180168435fc/scratchpad/pass2-desktop-full.png`
- Pass 2, single-card crop:
  `/private/tmp/claude-501/-Users-rodbot-code-profrodai-profrod-site/38e77ebb-2f56-4510-81c1-a180168435fc/scratchpad/pass2-desktop-crop.png`
- Pass 2, hover-state crop (orbit brightened, brackets red, card lifted):
  `/private/tmp/claude-501/-Users-rodbot-code-profrodai-profrod-site/38e77ebb-2f56-4510-81c1-a180168435fc/scratchpad/pass2-hover-crop.png`
- Mobile (390px), full page:
  `/private/tmp/claude-501/-Users-rodbot-code-profrodai-profrod-site/38e77ebb-2f56-4510-81c1-a180168435fc/scratchpad/pass2-mobile-full.png`
- Mobile, single-card crop:
  `/private/tmp/claude-501/-Users-rodbot-code-profrodai-profrod-site/38e77ebb-2f56-4510-81c1-a180168435fc/scratchpad/pass2-mobile-crop-crop.png`
- **Final**, desktop 1440px, full page (cookie banner fixed, clean shot):
  `/private/tmp/claude-501/-Users-rodbot-code-profrodai-profrod-site/38e77ebb-2f56-4510-81c1-a180168435fc/scratchpad/FINAL-desktop-full.png`
- **Final**, desktop single-card crop:
  `/private/tmp/claude-501/-Users-rodbot-code-profrodai-profrod-site/38e77ebb-2f56-4510-81c1-a180168435fc/scratchpad/FINAL-desktop-crop.png`
- **Final**, mobile 390px, full page:
  `/private/tmp/claude-501/-Users-rodbot-code-profrodai-profrod-site/38e77ebb-2f56-4510-81c1-a180168435fc/scratchpad/FINAL-mobile-full.png`

These paths are under this session's scratchpad directory, not the repo — they will
not survive past this session/host, exactly as SOW-01 noted about its own screenshots.
If Master's review happens on a different host or after cleanup, re-run is a five-minute
job: `npm run dev`, then the Playwright driver pattern above (or `chromium-cli` if
present on the review host) against `http://localhost:8080/open-source`.

## Not done / explicitly out of scope this rev

- **Not committed**, per direct instruction — working tree left with exactly the two
  files this rev touched (`src/index.css`, `src/views/OpenSource.tsx`), nothing else.
- `content/opensource/*.md` and `src/data/opensource.ts` were not touched — this was
  scoped as presentational-layer only and no concrete reason surfaced to touch the
  data model or content during this rev.
- The `StackTool.tsx` card language (`rounded-2xl border-2`) was identified as a third
  distinct card system already live on the site but was not itself touched or
  reconciled with the new schematic register — out of scope for a repo-card-specific
  request; noted here in case a later stream wants a sitewide card-language audit.
- The corner-bracket/hexagon/bracketed-tag treatment was purpose-built for this one
  card type per the operator's "dedicated... new" instruction; it was not generalized
  into a reusable `.schematic-*` family beyond the single `.schematic-card` class, since
  nothing in this rev's scope asked for a second consumer.

## CHANNEL AUDIT

The design decisions (which primitives/tokens were grounded on, which motifs were
deliberately avoided and why, the corner-bracket/hexagon/bracketed-tag/orbit-accent
concept) are filed here, not asserted in chat. The one open item (Master's own
perceptual verdict on whether this actually reads as atomic-futuristic to their taste)
is named as `restaufwand`, not silently assumed passed — consistent with SOW-01's own
handling of the same class of open item.

**Blocks this rev:** none for the work itself. Commit is explicitly Master's act per
instruction, not a block on this stream.

— opensource-rework (profrod-site), 2026-08-17, AGENT execution model
