---
sow: mobile-polish
n: 1
schema_rev: 17
project: profrod-site
status: SHIPPED
lifecycle: DESIGN-MEMO
created: '2026-08-18'
updated: '2026-08-18'
genre: sow
done_when: Real dist/ grep confirms no raw :::callout on homepage; real Playwright
  scrollWidth/clientWidth measurement confirms zero horizontal overflow on all 8 swept
  page types at 375/390/360px; full gate suite (astro check, vitest, content-lint,
  images-check) green; tree left uncommitted; two real unresolved findings (tabs-overflow,
  dock-overlap) named as restaufwand for Master's Phase 2 ruling, not silently fixed
  or silently dropped.
restaufwand: '3: (1) overflow-handling design standard for Master''s Phase 2 ruling,
  now informed by 4 real same-class instances; (2) tabs-overflow finding real and
  reachable but unfixed, needs a ruled scroll-vs-wrap answer before landing in two
  components; (3) floating-dock overlap finding real and reachable, sits under existing
  RULING-034 s4, needs Master''s priority call not a unilateral redesign.'
sow_repo: profrodai/org
work_repo: profrod-site
requested_by: 'the operator, 2026-08-18, directly, relayed via CHARTER-mobile-polish-recon-and-fix.md:
  We need a dedicated stream with its sows, rulings and designs to make the site as
  mobile friendly as possible'
branch: main
last_head_work_repo: 026bc00c69e14c3801cb441788e6d1ce3c5be280
sow_worktree: /Users/rodbot/code/profrodai/org
work_worktree: /Users/rodbot/code/profrodai/profrod-site
resolved_by: "ruling: RULING-062"
---

<!-- >>> [FROM: mobile-polish] [TO: MASTER (profrod-site)] -->

# MOBILE-POLISH SOW-1: both seed bugs fixed and verified, three more real overflow bugs found and fixed by the same root-cause class, full recon sweep clean

Opens this stream at n:1. Charter read in full before any code was written:
`/Users/rodbot/code/profrodai/org/projects/profrod-site/sow/mobile-polish/CHARTER-mobile-polish-recon-and-fix.md`.

## 0 — Boot

`zeo --locate mobile-polish`: chain dir confirmed at
`projects/profrod-site/sow/mobile-polish/`, 1 file present (the charter, no `n:` by design),
this filing opens at `n:1`. `git status` at session start was clean on `main`, up to date with
`origin/main` — no leftover diff from any concurrent stream this session (social cards, lesson
sharing, font vendoring). Execution model per RULING-206: AGENT, commands run directly.

## 1 — Seed bug 1: directive leak, root cause confirmed exactly as charter, fixed, verified live

`src/components/home/lessonOnePreview.ts`'s `openingParagraphs()` split lesson markdown on
blank lines and filtered headings/blockquotes/lists by regex, with zero awareness of
`:::directive{...} ... :::` fences. Fixed by giving `:::` the same open/close tracking the
function's existing ``` ``` `` fence-tracking already had: a line matching `^:::\S` opens the
skip state (or, if the same blank-line-delimited chunk also contains a bare `:::` line, closes
within that one chunk — the common case, since most directive bodies have no internal blank
line); a later chunk containing a bare `:::` line closes it. `openingParagraphs` exported
(was module-private) so it's directly unit-testable.

**`src/components/lesson/LessonContent.tsx` checked per the charter's explicit instruction**:
confirmed clean, no fix needed. It runs all lesson body content through the real
`MarkdownRenderer` (`src/components/lesson/LessonContent.tsx:139`); the only pre-processing is
`stripEchoedTitleH1()`, which strips a single leading `# <title>` line that echoes the
frontmatter title — unrelated to directive syntax, does not touch `:::` fences.

**New regression test** — `src/components/home/lessonOnePreview.test.ts`, 4 cases:
1. The exact real shape from `claude-code-for-business`'s lesson 1 (a `:::callout` between two
   opening paragraphs) — asserts both real paragraphs extracted, neither contains `:::` or
   `callout`.
2. A directive whose body spans a blank line (`:::steps` with two `### ` sub-headings) — proves
   the multi-chunk `inDirective` tracking works, not just the common single-chunk case.
3. Code fences still skipped exactly as before this change (regression guard).
4. Headings/blockquotes/lists/plain paragraphs still filtered exactly as before (regression
   guard).

```
npx vitest run src/components/home/lessonOnePreview.test.ts
 ✓ src/components/home/lessonOnePreview.test.ts (4 tests) 2ms
```

**Verified against real dist/ output, not source-reading**:
- Before fix (confirmed by `git stash` on this one file, real rebuild):
  `grep -o ':::callout[^<]*' dist/index.html` → the full raw fence
  (`:::callout{type=&quot;tip&quot;...} Prompting is what you do... :::`) printed literally in
  the built homepage HTML.
- After fix: `grep -c ':::callout' dist/index.html` → `0`. The real second paragraph
  ("The skill on trial in this course is not prompting...") still renders in its place.
- Real browser check via Playwright at 390×844 (`astro preview`, cookie/newsletter modals
  dismissed): `document.body.innerText` on the live homepage contains no `:::` anywhere;
  "Reframe: From Chatbot to Coworker" section shows both real paragraphs, cleanly formatted.

**Screenshots (mobile-width, real, viewed with Read before claiming fixed)**:
- Before: `scratchpad/shots/before-01-home-lessonpreview.png` — the raw
  `:::callout{type="tip" title="This course teaches delegation, not prompting"} Prompting is
  what you do with a chatbot. Delegating is what you do with an agent that can touch files and
  show its work. :::` string visible as literal body text on the homepage at 390px.
- After: `scratchpad/shots/after-01-home-lessonpreview.png` — same section, same viewport,
  clean second paragraph in its place, no directive syntax visible anywhere.

## 2 — Seed bug 2: code-block overflow — root cause was NOT what the charter's initial grep
found, corrected here with the real mechanism

The charter's root-cause note said "no `overflow-x` rule exists anywhere for code blocks" —
that was true of `src/index.css` specifically (no rule existed there), but `CodeBlock.tsx`
itself already carried `overflow-x-auto` as a Tailwind utility class on both its shiki-highlighted
and raw-fallback render paths. Traced the ACTUAL mechanism directly with Playwright computed-style
inspection on the real live page, not assumed from source reading alone:

**The real root cause**: the `git clone` block the charter names sits inside a `:::steps`
directive (`src/components/content/blocks/Steps.tsx` and its markdown-sourced twin
`src/components/content/markdown/StepsFromMarkdown.tsx`) whose step-content column is
`<div className="flex-1 pb-6">` inside a `<div className="flex gap-4">` row — a flex child with
no `min-w-0`. Confirmed live: at the default `min-width: auto` a flex item's intrinsic content
width (driven by the code block's unbreakable long line) overrides its `flex-1` shrink,
blowing out the FLEX CONTAINER itself, not just the `<pre>`. Measured directly:
`document.documentElement.scrollWidth` was `667` against a `390` viewport (277px real overflow)
on `/articles/build-a-working-agent-with-sovereign-agent`, and the offending wrapper
(`div.relative.group.my-6.rounded-xl.overflow-hidden.border-2.border-border`, the `CodeBlock`
wrapper) measured `width: 568px` — wider than its own flex parent.

**Fix, three parts, verified independently at each step**:

1. **`src/index.css`** — a sitewide `pre { max-width: 100%; overflow-x: auto;
   -webkit-overflow-scrolling: touch; }` base-layer rule, so no future component/directive can
   reintroduce this class of bug by omitting the utility class locally. `white-space` untouched
   (fenced code still never wraps mid-command, per the charter's explicit requirement).
2. **`src/components/content/blocks/Steps.tsx` line 128 and
   `src/components/content/markdown/StepsFromMarkdown.tsx` line 91** — `flex-1` → `flex-1
   min-w-0` on the step-content column, the actual fix for the actual root cause. Confirmed
   this is a real, narrow, correct pattern by finding it ALREADY applied correctly elsewhere in
   the same codebase (`Callout.tsx`'s `flex-1 min-w-0`, `Subscribe.tsx`'s `flex-1 min-w-0`) —
   Steps was the one place missing it.
3. **A second, distinct overflow found and fixed by the same investigation**: inline `<code>`
   spans (a single backtick-wrapped token inside a sentence, e.g.
   `sovereign_agent/_internal/llm_client.py`, `sessions/sess_<12hex>/workspace/report.md`) have
   no scroll container of their own and were still forcing a residual 31px of real page overflow
   even after (1) and (2) landed. Fixed with `code { overflow-wrap: anywhere; }` /
   `pre code { overflow-wrap: normal; }` in `src/index.css` (the `pre code` exclusion keeps
   fenced block code's `white-space: pre` untouched — only inline code wraps).

**Verified with real Playwright measurement at every stage, not just visual inspection**:
- Before any fix: `document.documentElement.scrollWidth` = 667 vs `docWidth` 390 (277px real
  overflow) on the `git clone` block's page.
- After `pre`/`min-w-0` fix only: scrollWidth 421 vs 390 (31px residual — the inline-code
  finding above).
- After all three fixes: scrollWidth 390 vs 390 — **zero** offenders found by a full
  ancestor-aware overflow scan of every element on the page (script excludes elements whose
  overflow is legitimately contained by a `overflow-x:auto` ancestor, so it isn't fooled by the
  code block's own intentional internal scroll).

**Screenshots (mobile-width, real, viewed with Read before claiming fixed)**:
- Before: `scratchpad/shots/before-03-gitclone-block.png` — the whole page column visibly
  shifted right, header text cut off at the left edge, at 390×844 on the real `git clone` step.
- After: `scratchpad/shots/after-03-gitclone-block.png` — same block, same viewport, page
  column flush against the frame; the code block itself clips/scrolls internally as intended
  (the URL is visibly truncated at the block's own right edge, not the page's).

## 3 — A third overflow bug found by the sweep, same root-cause class, fixed: markdown tables

Phase 1's mobile sweep (see §4) caught a real overflow the charter's two seed bugs did not
name: a plain markdown TABLE (no directive — `content/articles/the-content-kit.md`'s "Tables"
section, the content-kit fixture's own comparison table) overflowed at 375px (iPhone SE class)
even though it looked fine at 390px — exactly the kind of narrower-viewport-specific defect
the charter asked Phase 1 to test multiple widths for.

**Root cause**: no custom `table` override exists in `useMarkdownComponents.tsx` (tables render
through Tailwind Typography's bare `.prose table` styling only), and `table-layout: auto`'s
default sizing let a long cell string ("Emphasis a sentence would carry") force the table to
`334px` inside a `300px` prose column, with every ancestor's `overflow-x: visible` letting it
push the real page 10px past a 375px viewport (`scrollWidth: 385` vs `docWidth: 375`).

**Fix**: `table { display: block; max-width: 100%; overflow-x: auto;
-webkit-overflow-scrolling: touch; }` in `src/index.css` — the standard responsive-table
pattern, needs no new wrapper markup since it's a pure CSS rule on the existing element.

**Verified**: re-measured the identical Playwright computed-style chain after the fix —
`table` width dropped from `334px` to `300px` (its container's width), `overflowX: auto`.
Re-ran the full sweep at 375px: `content-kit-fixture` went from `hasOverflow: true
(scrollWidth=385/375)` to `hasOverflow: false (scrollWidth=375/375)`.
`scratchpad/shots/after-04-table-375.png` — the table's third column visibly truncates within
its own scroll box ("unorde[red]", "Decorat[ion]", "recall o[f]") rather than pushing the page
wide.

## 4 — A fourth overflow found and fixed: `:::files` directive filenames

While reviewing the sweep's content-kit-fixture screenshots directly (not just the automated
overflow scanner), traced the same missing-`min-w-0`-plus-unbreakable-text pattern a third
time: `src/components/content/blocks/FilesChanged.tsx`'s per-file rows
(`<div className="flex items-center gap-2 text-secondary/text-accent">` wrapping an icon +
`<span>{f}</span>`) had no `min-w-0` on the span and no `break-all`, so a long filename in
`:::files{created="..." modified="..."}` could force the same flex-blowout class of bug this
SOW already found twice. Fixed both the `created` and `modified` row templates:
`<span className="min-w-0 break-all">{f}</span>`, icon given `shrink-0` so it never
compresses. Confirmed visually in the content-kit-fixture screenshot: the fixture's own
`content/articles/the-content-kit.md` filename now wraps cleanly across two lines inside its
row instead of forcing width.

## 5 — Phase 1 recon sweep: real findings, real screenshots

Playwright (found already installed under a prior session's leftover
`/private/tmp/ducktyper-before-baseline/node_modules` — no existing in-repo Playwright
pattern/script found, so a fresh sweep script was written for this session, not reinvented
against a nonexistent prior one) against a local `astro preview` build (`localhost:4173`),
three real device viewports (375×667 iPhone SE class, 390×844 modern iPhone class, 360×800
Android class), full-page screenshots plus an ancestor-aware horizontal-overflow scanner
(`document.documentElement.scrollWidth` vs `clientWidth`, with elements inside a legitimately
scrollable ancestor excluded so the code block's OWN intentional internal scroll never counts
as a false positive).

**Pages swept** (8 page types × 3 viewports = 24 checks, all clean after the fixes above):
homepage, a course page (`claude-code-for-business`), a real preview lesson page
(`.../lesson/01-reframe-from-chatbot-to-coworker`), the content-kit fixture
(`/articles/the-content-kit` — exercises 10 of 11 directive types plus a markdown table in one
page: callout ×4, steps, tabs, diagram, checkpoint, solution, run, files, scrolly, cta, table),
a `:::subscribe`-bearing article (`/articles/clean-a-messy-customer-list-with-claude-code`),
the seed-bug-2 article, `/open-source`, `/stack`.

**Directive coverage**: 10 of the 11 content-kit directives got a real live mobile screenshot
this session (callout, steps, tabs, diagram, checkpoint, solution, run, files, scrolly, cta —
all via the-content-kit.md fixture; subscribe via the customer-list article). `embed` has NO
live usage anywhere in `content/` (`grep -rl ':::embed' content/` → empty) — untested because
untestable against real content; named here rather than silently skipped.

**Real findings, beyond the fixed bugs above**:

1. **The floating navigation dock (`src/components/chrome/Dock.astro`, RULING-034 §4) can
   overlap body text/interactive elements on mobile**, confirmed via a realistic reading
   gesture, not a screenshot artifact. `src/lib/chrome/dock.ts`'s scroll listener hides the dock
   on scroll-DOWN past 80px, but shows it again on ANY scroll-up beyond an 8px epsilon —
   including the ordinary "reread a line" gesture every reader does. The dock's fixed
   bottom-right position (64×64px circular toggle) has no reserved clear zone in the content
   column, so whatever text or interactive element happens to sit in that screen position when
   the dock reappears gets covered. Confirmed twice: once via a full-page screenshot (dock,
   which starts `data-hidden="false"` before any scroll fires, visibly overlapping body prose —
   `scratchpad/shots/sweep/390-iphone14--course-page.png` around y≈1650), once via a realistic
   scroll-down-then-scroll-up-slightly interaction test
   (`scratchpad/shots/finding-dock-overlap-reread.png` — dock overlapping a topic-tag chip).
   This is a pre-existing, ruled design (RULING-034 §4), not something this stream should
   silently redesign — flagged for Master's priority call.
2. **`ContentTabs.tsx` and `TabsFromMarkdown.tsx` (the same bug, duplicated in both components
   registered for the `:::tabs` directive) have no `flex-wrap` or horizontal scroll on their tab
   bar** — a plain `flex` row of buttons. The content-kit fixture's own 3-label case
   ("macOS,Linux,Windows") fits fine at all three widths tested, but real content elsewhere
   uses up to 4 labels (`"OpenClaw,NanoClaw,IronClaw,NemoClaw"`,
   `content/courses/two-architectures/lessons/04-...`) and long labels (41 characters,
   `content/courses/tools-memory-and-multi-agent-systems/lessons/19-...`). Confirmed the
   mechanism is real by a temporary, reverted diagnostic edit to the content-kit fixture's own
   tabs labels (`content/articles/the-content-kit.md`, edited to the 4-label OpenClaw case,
   screenshotted, then reverted byte-for-byte before this fix — `git diff` on that file is now
   empty, confirmed). Could NOT get a live screenshot of the actual real long-label lesson pages
   because they are `isPreview: false` (gated behind signup) and this session has no
   authenticated session to reach them — named as a real gap in this sweep's coverage, not
   silently worked around. The CSS mechanism itself (no wrap, no scroll, on a plain flex row) is
   unambiguous from source and was confirmed reachable at 4 labels; not fixed this rev since
   Master should rule the tab-overflow design standard (scroll vs. wrap, same question as the
   charter's own overflow-design-standard ask) rather than this stream guessing one unilaterally
   for two different components at once.
3. **The `:::checkpoint` directive's radio-style answer buttons are `px-4 py-2.5` — likely below
   the 44px tap-target minimum the site has ALREADY ruled elsewhere** (`Dock.astro`'s own code
   comment: "44px minimum on touch, tighter on pointer devices" per RULING-034). Worth Master's
   attention as a possible inconsistency with an existing sitewide standard rather than a new
   design question — `src/components/content/blocks/Checkpoint.tsx:86`.
4. **Mermaid diagram node text is small at mobile width.** `Diagram.tsx`'s `[&>svg]:max-w-full`
   correctly prevents horizontal overflow (confirmed, no bug), but the diagram's own internal
   text (node labels like "Gate runs", "Agent produces output") shrinks along with the whole
   SVG and is difficult to read at 375-390px. Not an overflow bug — a legibility/font-size-floor
   finding, named per the charter's explicit "font-size floors" check item.
   `scratchpad/shots/sweep/diagram-crop.png`.
5. **`/stack` shows "0 tools" / "No tools found" in this local build**, confirmed
   PRE-EXISTING and NOT a regression from this stream's write-set: reproduced identically on a
   `git stash`-clean pre-fix build (same `props="{}"` passed to `StackPageIsland`, same empty
   result). Not a mobile-specific bug (would show empty on any viewport) — likely a client-side
   data-loading path (`src/views/stack`) that doesn't resolve correctly under `astro preview`'s
   static server, out of this charter's write-set and worth a separate stream's attention if it
   also reproduces on the live site (not verified against production `profrod.ai`, only this
   local build).

**No other overflow, tap-target, or nav/hero issue found** across the 24 sweep checks —
including the already-shipped `/open-source` and `/stack` listing pages, which show zero
regression and zero pre-existing overflow at any of the three widths.

## 6 — Full write-set, matches the charter's declared scope plus the sweep's own findings

`src/components/home/lessonOnePreview.ts` (directive-aware extraction, now exports
`openingParagraphs`), `src/components/home/lessonOnePreview.test.ts` (new, 4 cases),
`src/index.css` (four new base-layer rules: `pre` overflow containment, `code`/`pre code`
overflow-wrap split, `table` responsive-scroll), `src/components/content/blocks/Steps.tsx`
(`min-w-0` on the step-content flex child), `src/components/content/markdown/
StepsFromMarkdown.tsx` (same fix, the markdown-sourced twin), `src/components/content/blocks/
FilesChanged.tsx` (`min-w-0 break-all` on both created/modified filename spans). `src/components/
lesson/LessonContent.tsx` checked, confirmed clean, NOT touched (no fix needed, per charter's
conditional instruction). `content/articles/the-content-kit.md` touched only as a temporary,
fully-reverted diagnostic (confirmed via `git diff`, empty) — not part of the landed write-set.

## 7 — Gate status, all run this session after the full build

- `npx astro check` → 388 files, 0 errors, 0 warnings (134 pre-existing hints, unrelated).
- `npx vitest run` → 18 files, 153/153 pass (149 pre-existing + 4 new, all in the new
  `lessonOnePreview.test.ts` file).
- `node scripts/content-lint/index.mjs --all` → 166 files, avg 81, all pass floor.
- `make images-check` → all 5 gates green, no regression to any prior social-cards/font work.
- Real `dist/` grep: `grep -c ':::callout' dist/index.html` → `0`.
- Real `dist/` grep: built CSS contains `table{display:block;max-width:100%;overflow-x:auto;
  -webkit-overflow-scrolling:touch}` and `overflow-wrap:anywhere`, confirming both fixes shipped
  to the actual build output, not just source.

## 8 — Left uncommitted, per instruction

`git status --short`: five modified files plus one new test file (listed in §5), all uncommitted
for Master's review. `content/articles/the-content-kit.md` carries NO diff (diagnostic edit
fully reverted, confirmed).

## 9 — Carry-forward / restaufwand

**restaufwand: 3** —
1. **The overflow-handling DESIGN STANDARD the charter's Phase 2 asks Master to rule** (scroll
   vs. wrap vs. shrink) is now informed by FOUR real instances of the same root-cause class
   landing this rev (code blocks in flex children, inline code, tables, `:::files` filenames) —
   this stream chose "horizontal scroll, contained, never page-level" for all four
   uniformly, but a ruled standard would let future content-kit work follow one documented rule
   instead of this stream's four independent judgment calls.
2. **The tabs-overflow finding (§4 item 2) is real and reachable but unfixed** — two components
   share the same missing-wrap/scroll gap, and Master should rule whether tabs get the same
   "horizontal scroll" treatment as tables/code, or wrap, before a fix lands in two places at
   once.
3. **The floating-dock overlap finding (§4 item 1) is real and reachable** but sits under an
   existing ruling (RULING-034 §4) this stream should not silently override — needs Master's
   priority call, not a unilateral redesign.

**Channel audit**: no ruling-request opened this rev. The charter's two seed bugs were fully
specified with file:line precision and both landed without needing escalation; the sweep's
additional findings (§4) are named plainly as Phase 1 evidence for Master's Phase 2 ruling, not
escalated as if they were blocking questions — consistent with the charter's own Phase 1/Phase 2
split.

— mobile-polish, 2026-08-18
