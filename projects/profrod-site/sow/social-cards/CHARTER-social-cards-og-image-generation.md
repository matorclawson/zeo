# CHARTER - social-cards (profrod-site)
> Created: 2026-08-18 · Status: PROPOSED · Authority when cut: the profrodai Master
> Requested by: the operator, 2026-08-18, directly, after the site's first live Vercel
> deploy surfaced the gap: profrod.ai/courses/claude-code-for-business (and every other
> course/article/lab/video/note/stack detail page) shares to social media with the generic
> site-wide og-image.webp instead of a page-specific card.

## THE MEASUREMENT, RUN BEFORE THIS CHARTER (2026-08-18)

Verified directly against the live source, not asserted:

| page type | `[slug].astro` passes `image=` to BaseLayout? | file:line |
|---|---|---|
| articles | YES | `src/pages/articles/[slug].astro:50` |
| notes | YES | `src/pages/notes/[slug].astro:39` |
| **courses** | **NO** | `src/pages/courses/[slug].astro` — no `image` prop at all |
| lab | NO | `src/pages/lab/[slug].astro` |
| videos | NO | `src/pages/videos/[slug].astro` |
| stack | NO | `src/pages/stack/[slug].astro` |

Every course, lab, video, and stack-tool detail page silently falls through to
`BaseLayout.astro`'s `DEFAULT_OG_IMAGE` (`src/layouts/BaseLayout.astro:32`) — the same
`og-image.webp` on every single one of those pages, regardless of title. This confirms the
operator's report exactly: courses (named as the most-shared content type) currently render
zero page-specific social signal. `PageMeta.tsx`'s client-side `og:image` write
(`src/components/PageMeta.tsx:114-116`) is a hydration-time sync only — it does not reach a
crawler that does not execute JS, so `BaseLayout.astro`'s server-rendered tags are the ONLY
tags that matter for this feature. Any fix that only touches `PageMeta.tsx` fixes nothing a
crawler sees.

Existing `course.image` (from `content/courses/*/​_course.md`, `src/data/courses.ts:85`) is a
16:9 content-thumbnail, cream-padded by the existing `images-fit` pipeline
(`scripts/fit_card_webp.py`) for on-site card display — not a social-share-purpose render. It
was never meant to carry a title as legible overlay text at share-card scale, and does not.

## ASSETS ALREADY ON DISK, CONFIRMED REAL (not proposed, not fabricated)

- `public/profrod-graduation-headshot.png` — 2048×2048, **RGBA with real alpha**, 6.2MB,
  currently untracked in git. Confirmed via `PIL.Image.open(...).size, .mode` and `ls -la`
  this session.
- `vendor/fonts/routed-gothic.ttf` (+ weight/style siblings) — the canonical vendored Routed
  Gothic font files this repo already ships and gates (`make fonts`-adjacent checks).
  Confirmed present at that path this session.
- `.chalkboard-panel`'s exact wash (`src/index.css:471-508`): `bg-secondary`
  (Chalkboard Green, `164 22% 24%` → RGB `(48, 75, 67)`) plus three soft radial highlight
  overlays and an inset vignette shadow. This is the real, live "chalkboard" visual the site
  already uses for its CTA panels — the reference to replicate, not invent from scratch.
- `src/brand-local/tokens.ts` — every other color this render needs (`warmCream`,
  `sweaterRed`, `goldenBrass`, `chalkWhite`) already carries an exact HSL triple, converted
  to RGB this session for a rendering script's direct use:
  `warmCream (246, 238, 224)` · `sweaterRed (198, 64, 47)` · `goldenBrass (201, 149, 59)` ·
  `chalkWhite (255, 252, 245)` · `chalkboardGreen (48, 75, 67)`.
- The site's existing image pipeline (`scripts/svg_to_webp.py`, `scripts/fit_card_webp.py`,
  `make images`, `make images-check`) is Python + Pillow, gated pre-commit. No JS canvas/
  satori/resvg/puppeteer dependency exists in `package.json` today — confirmed by grep. This
  is a real, standing technical fact the design ruling must reckon with, not default past.

## THE JOB

**PHASE 1 - RULING.** Master files a project-scope ruling binding: the visual template (what
renders — chalkboard wash, headshot placement, title typography, url mark), the technical
approach (a new Python/Pillow script in `scripts/`, matching the existing pipeline's own
convention, OR a justified deviation), the generation trigger (pre-commit-generated and
committed, exactly like `.webp` conversions today — the operator's own stated model), and
which collections are in scope for v1 (courses first, per the operator's own priority
framing — "courses are the most shared" — with articles/lab/videos/stack/notes as an
explicitly named follow-on, not silently dropped).

**PHASE 2 - BUILD.** One or more streams, chartered by that ruling, build: the render script,
its font/asset wiring, the `Makefile` gate (`make social-cards` / folded into `make images`),
per-course generated `.webp` outputs, the `[slug].astro` wiring so `image=` is finally passed
for courses (and any other collection in phase-1 scope), and a `check-*` gate so a stale or
missing social card fails the same way a stale content `.webp` fails today.

**PHASE 3 - VERIFY.** Real screenshots of the actual rendered card (not source-reading), a
real crawler-facing check (curl the built HTML, confirm the `<meta property="og:image">` tag
in the SERVER-RENDERED output points at the new per-page asset, not the site-wide default —
a presence check on the file existing is not sufficient, the meta tag must actually reference
it), and confirmation the existing `.webp`/card gates stay green.

## WRITE-SET (declared)

`scripts/` (new render script + Makefile wiring), `src/pages/*/[slug].astro` (image= wiring,
scoped collections only), `src/layouts/BaseLayout.astro` if the default-image fallback itself
needs a change, `public/og/` or similar new generated-asset directory, this stream's own SOW
chain, and the binding ruling. **No other stream's filings, no unrelated page content.**

## DoD

A real crawler-facing check (see Phase 3) shows a course page's server-rendered `og:image`
meta tag pointing at a course-specific, chalkboard-styled, title-bearing, headshot-bearing
`.webp` — not the site default. The generation is committed-artifact, not runtime-rendered
(matches the operator's explicit "same as we do with the webp images... whenever we commit"
model). `make images-check` (or its social-card sibling) fails loudly on a stale/missing card,
the same way it fails today on a stale content `.webp`.

## NOT THIS

Not a runtime/edge-rendered image (e.g. a Vercel OG-image API route) unless the ruling
explicitly chooses that over the committed-artifact model — the operator named the committed-
at-commit-time model explicitly and it matches this repo's entire existing image discipline;
a stream should not default to a different architecture without that being the ruled choice.
Not touching articles/notes' *already-correct* `image=` wiring. Not inventing new brand colors
or fonts — every value this needs already exists in `tokens.ts` and `vendor/fonts/`.

## SESSION NOTE — mid-charter disk outage, 2026-08-18

Authoring this charter was interrupted by a shared-machine ENOSPC (disk full) event: every
Bash invocation in this session failed at the harness's own output-capture step, blocking all
writes for a period. Traced to another peer session (ducktyper) generating heavy output;
relayed an urgent cleanup request to all four active peer sessions on the machine. Disk
recovered to 226GB free / 5% used shortly after. Recorded here only because it delayed this
charter's filing, not because it bears on the charter's substance.
