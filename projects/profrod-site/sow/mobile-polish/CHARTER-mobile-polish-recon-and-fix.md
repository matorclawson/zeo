# CHARTER - mobile-polish (profrod-site)
> Created: 2026-08-18 · Status: PROPOSED · Authority when cut: the profrodai Master
> Requested by: the operator, 2026-08-18, directly: "We need a dedicated stream with its sows,
> rulings and designs to make the site as mobile friendly as possible... we are sharing the
> site among family and friends currently and everyone is checking using their phones. Their
> first impression using mobile matters... It should be a website that you enjoy and love
> reading during your commute."

## THE TWO SEED BUGS, CONFIRMED BY ROOT CAUSE (2026-08-18), NOT JUST SYMPTOM

The operator reported two concrete breakages. Both traced to a real root cause this session,
not just observed:

**1. A raw `:::callout{...}` directive renders as literal unparsed text on the homepage**,
below the hero, in the "Lesson One" preview section. Root cause:
`src/components/home/lessonOnePreview.ts`'s `openingParagraphs()` function deliberately does
NOT run lesson markdown through the real `MarkdownRenderer` (by design — the file's own
comment: "the renderer brings its own prose scale, which would fight the notebook ruling").
Instead it hand-splits on blank lines and filters out headings/blockquotes/list markers with
regex — but has NO awareness of `:::directive{...} ... :::` fenced blocks at all. When a
`:::callout` sits within the first two "paragraphs" of a lesson's opening prose (as
`claude-code-for-business`'s lesson 1 does), the directive's raw fence syntax passes straight
through the filter and prints as literal text. Confirmed isolated to this one function —
`grep`ed the codebase for the same hand-extraction pattern; only
`src/components/lesson/LessonContent.tsx` does anything similar and needs checking, everywhere
else content renders through the real `MarkdownRenderer`.

**2. Code blocks overflow the viewport on mobile** — confirmed live at
`profrod.ai/articles/build-a-working-agent-with-sovereign-agent`, a fenced ` ```bash ` block
(`git clone https://github.com/zeroemployeeorg/sovereign-agent`) bleeding past the frame.
Root cause: `grep`ed `src/index.css` and `MarkdownRenderer.tsx` directly — **no `overflow-x`
rule exists anywhere for code blocks**, meaning `<pre>`/`<code>` renders with no horizontal
scroll container, so any line longer than the viewport width pushes the layout wide.

## WHY THIS IS A RECON-FIRST CHARTER, NOT A TWO-LINE FIX

The operator's ask is explicitly broader than these two bugs: "as mobile friendly as
possible," evaluated across the WHOLE site and the WHOLE content-kit block vocabulary (11
directives per `content-kit` skill: callout, steps, tabs, diagram, checkpoint, solution, run,
files, scrolly, cta, subscribe/embed) — not just the two instances the operator happened to
hit. Guessing at the full defect list from two examples would under-scope this exactly the way
early social-card revs under-scoped "longest title" by looking only at current content instead
of the real design ceiling (RULING-060's lesson). This charter's Phase 1 is a real, evidenced
sweep — screenshots at real mobile widths, not a hunch-based fix list.

## THE JOB

**PHASE 1 - RECON.** A stream audits real, rendered mobile output (not source-reading) across:
- Every content-kit directive type, on at least one real page each, at real phone viewport
  widths (375px iPhone SE/mini class, 390-430px modern iPhone class, 360px common Android
  class — use Playwright device-emulation presets or explicit viewports, not guesses).
- The homepage (the operator's own flagged surface), course pages, lesson pages, article
  pages, and the listing pages already reworked this session (open-source, stack) — confirm
  those don't regress and aren't already carrying their own mobile issues.
- Common breakage classes to check explicitly, not just wait to stumble on: horizontal
  overflow (code blocks, tables, wide images, fixed-width flex/grid children), tap-target
  size, font-size floors, the hero/nav at narrow width, and any hand-extraction function
  (like `lessonOnePreview.ts`) that bypasses `MarkdownRenderer` and might carry the same
  directive-leak class of bug.
Findings are filed with real screenshots and file:line root causes — the same discipline
already proven this session (border-bleed, long-title legibility, YAML-scalar parsing), not a
generic "mobile is bad" report.

**PHASE 2 - RULING.** Master reviews Phase 1's findings and rules: fix priority/grouping (the
two seed bugs are confirmed and can be fixed immediately without waiting on the full sweep —
see NOT THIS below), a design standard for code-block/table overflow handling (a real UX
decision: horizontal scroll with a visible affordance vs. wrap vs. shrink-to-fit — needs a
ruled answer, not an implementation guess), and a fix priority order if the sweep surfaces more
than can land in one rev.

**PHASE 3 - BUILD + VERIFY.** Stream(s) fix per the ruling, verified the same way every visual
fix has been this session: real screenshots at real mobile widths, not just source correctness
or a desktop-only look.

## THE TWO SEED BUGS ARE NOT BLOCKED ON THE FULL RECON

Both root causes are already confirmed with file:line precision (this document, above). A
stream MAY fix these two immediately, in parallel with or ahead of the broader Phase 1 sweep,
PROVIDED each fix is verified with a real mobile-width screenshot before/after — do not wait
for the full audit to land two already-diagnosed, high-visibility bugs the operator hit
directly. File the fix under this same stream's SOW chain regardless of timing.

## WRITE-SET (declared)

`src/components/home/lessonOnePreview.ts` (directive-aware extraction), `src/index.css` (code
block / overflow handling), `src/components/content/MarkdownRenderer.tsx` if the fix belongs
there instead of pure CSS, `src/components/lesson/LessonContent.tsx` if it shares the same
hand-extraction gap, this stream's own SOW/ruling chain. Broader write-set for Phase 3 depends
on Phase 1's actual findings — not pre-declared past what's already confirmed above.

## DoD

Phase 1: a real, screenshotted findings report across the directive vocabulary and the site's
main page types, at real mobile viewport widths. The two seed bugs: fixed and verified with a
real before/after mobile screenshot, not source-reading. A ruling exists for the overflow
design standard (scroll vs. wrap vs. shrink) so future content-kit work doesn't reintroduce the
same gap.

## NOT THIS

Not a redesign of the visual identity system (chalkboard, index-card, etc.) — this charter is
about LAYOUT/READABILITY at mobile widths, not brand aesthetics, which is already well-
established across several rulings this session. Not blocking the two seed-bug fixes on the
full sweep completing first. Not guessing the full defect list without real screenshots —
Phase 1's job is specifically to replace guessing with evidence.
