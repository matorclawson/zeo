---
sow: social-cards
project: profrod-site
rev: a
n: 2
schema_rev: 17
created: 2026-08-18
updated: 2026-08-18
supersedes: 1
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_head_work_repo: 067704db93655d1ffada36829a88f2caabba6297
issue_first: true
done_when: "a real downscale-to-300px-wide render of both the true shortest (11-char 'Claude Code', stack) and true longest (56-char 'The 12-Week Transformation Tracker, Run on Claude Code', courses) titles across all four in-scope collections is viewed directly and judged legible for both title and url mark; the crawler-facing og:image meta tag in a real npm run build's dist/ output points at the per-item asset for every collection whose getStaticPaths() actually emits detail pages; make images-check / npx astro check / npx vitest run / node scripts/content-lint/index.mjs --all all stay green; the working tree is left uncommitted."
restaufwand: 1
ledger:
  - claim: template-resized-per-ruling-059-2d
    state: SHIPPED
    commit: profrod-site@UNCOMMITTED
    check: "scripts/social_card.py constants: HEADSHOT_HEIGHT_FRACTION 0.62 -> 0.32 (was RULING-058's 55-65%, now RULING-059's 28-35% target); URL_FONT_SIZE 26 -> 60pt (two iterations: first pass at 44pt was re-tested via --downscale-preview and judged MARGINAL — legible but visibly the dimmest element — then raised to 60pt and re-tested as confidently legible); TITLE_FONT_SIZE ceiling 66 -> 116 AND the fitting algorithm itself rewritten (see next claim) after a real bug was found"
    gate: "uv run scripts/social_card.py --downscale-preview <slug> on 5 cards across all 4 collections (claude-code-for-business, why-agents-fail, design-to-code-handoff, cowork-first-session, claude-code), each viewed at 300px wide with the Read tool"
  - claim: title-autofit-bug-found-and-fixed-max-size-not-first-fit
    state: SHIPPED
    commit: profrod-site@UNCOMMITTED
    check: "Coordinator (relaying a direct operator visual comparison) caught a REAL bug in this stream's own first RULING-059 pass: fit_title stepped down a coarse 8-value ladder (108/96/84/74/64/56/48/42) and returned the FIRST size clearing <=3-lines-and-fits-box_h, not the LARGEST such size. For a long title, width forces wrapping to 3 lines at a size well below what the 420px height budget actually allows, so a long title rendered both smaller than necessary AND left a visible dead-space gap below the text (draw_title pinned to a fixed top margin, no vertical centering) — read exactly as 'trapped in a fixed container,' the operator's own words, confirmed by viewing transformation-tracker-with-claude-code.webp (56 chars) beside design-to-code-handoff.webp (34 chars) directly. Fixed: fit_title now scans TITLE_FONT_SIZE_MAX(116)..TITLE_FONT_SIZE_MIN(34) at a 2pt step (not an 8-value ladder) and returns the FIRST (=LARGEST) size satisfying both constraints — a true max-size search, not an early-accept. draw_title now vertically centers the wrapped block within TITLE_BOX_H via `extra = max(0, TITLE_BOX_H - block_h); y = TITLE_MARGIN_TOP + extra // 2`, so a block that doesn't fully use its height budget centers rather than floats at the top with dead space below."
    gate: "Re-rendered transformation-tracker-with-claude-code.webp and design-to-code-handoff.webp after the fix, viewed both with the Read tool: the long title is now visibly larger, vertically centered with no dead-space gap, and reads as a legitimate citizen next to the short title (not identical per-character size — a 56-char title in the same box as an 11-char title necessarily renders smaller per-character, that is the honest tradeoff of fitting more words — but no longer trapped/wasted). Re-ran the 300px downscale test on the TRUE shortest (11-char 'Claude Code', stack collection — shorter than any course title) and TRUE longest (56-char, courses) across ALL FOUR collections, not courses alone: both legible, title readable in each, url mark unaffected by the change"
    gate_also: "uv run scripts/social_card.py --downscale-preview claude-code and --downscale-preview transformation-tracker-with-claude-code, both viewed at 300px wide"
  - claim: all-four-collections-generation-shipped
    state: SHIPPED
    commit: profrod-site@UNCOMMITTED
    check: "uv run scripts/social_card.py -> 'social-card: generated=12 already-current=0 scanned=12 (courses=7 lab=1 videos=1 stack=3)' — new load_workflows()/load_videos()/load_stack() loaders added beside the existing load_courses(), each matching its own collection's real frontmatter shape (workflows: slug from FILENAME via md.stem, matching src/data/workflows.ts's own slugFromPath() — content/workflows/*.md carries no slug: frontmatter field by design; videos: slug:/title: frontmatter, same shape as courses; stack: slug:/name: frontmatter — name, not title, confirmed against src/data/stack.ts's `name: String(data.name ?? \"\")`). No schema change to any collection, per RULING-059 §2c's explicit instruction — cards keyed by slug+title(or name) alone."
    gate: "make check-social-cards -> 'check-social-cards: missing-or-stale=0 scanned=12', up from 7 under RULING-058"
  - claim: slug-astro-wiring-extended-lab-videos-stack
    state: SHIPPED
    commit: profrod-site@UNCOMMITTED
    check: "src/pages/lab/[slug].astro: added image={`/social/${slug}.webp`} (this file never looked up an individual workflow object before — Astro.params.slug alone is sufficient and correct, no restructuring of its existing title/description logic, which stays on staticRouteMeta). src/pages/videos/[slug].astro: image={video ? `/social/${video.slug}.webp` : undefined} (matches its existing video-lookup pattern). src/pages/stack/[slug].astro: image={tool ? `/social/${tool.slug}.webp` : undefined} (matches its existing tool-lookup pattern). All three follow src/pages/courses/[slug].astro's already-shipped reference pattern exactly, per RULING-059 §2c's explicit instruction to use it as the template."
    gate: "npx astro check -> 0 errors, 0 warnings (confirms all three edits type-check); git diff --stat -- src/pages/articles/ src/pages/notes/ -> empty, confirms articles/notes stayed untouched"
  - claim: crawler-facing-check-courses-confirmed-lab-videos-stack-honestly-unverifiable-this-rev
    state: SHIPPED
    commit: profrod-site@UNCOMMITTED
    check: "npm run build -> 199 pages. grep -o '<meta property=\"og:image\"[^>]*>' dist/courses/*/index.html -> all 7 courses point at their own /social/<slug>.webp, unaffected by this rev's changes (re-confirmed, not assumed). HONEST FINDING, not glossed over: dist/lab, dist/videos, dist/stack each contain ONLY their own index.html — zero detail-page subdirectories — because src/data/workflows.ts / videos.ts / stack.ts each filter out placeholder-marked content via src/lib/contentPlaceholders.mjs (RULING-034), and EVERY real item currently on disk in these three collections IS placeholder-marked (content/workflows/design-to-code-handoff.md body starts '*Placeholder. This workflow exists so the route renders...*'; all three content/stack/*.md bodies start '*Placeholder entry.*'; content/videos/cowork-first-session.md has videoUrl: \"/placeholder.svg\", isPlaceholderVideo's exact trigger condition). This is real, predates this session (git log -1 -- src/lib/contentPlaceholders.mjs -> 2026-08-16, before RULING-058 or RULING-059 existed), and git diff --stat on that file plus all three data/*.ts loaders and all six content/{workflows,videos,stack}/*.md files is EMPTY — confirmed zero touch by this stream. The image= wiring is correct and will take effect the moment any of these items is de-placeholdered (matches RULING-059 §2c's 'build for the real schema regardless, content will grow' instruction), but there is currently NO live crawler-facing HTML for lab/videos/stack to grep — not because the wiring is wrong, but because nothing in these three collections is published yet, placeholder or otherwise. Recording this plainly rather than letting 'wired' imply 'verified live in dist/' for these three."
    gate: "npm run build; find dist/lab dist/videos dist/stack -maxdepth 1 -type d -> each returns ONLY its own directory, no subdirectories; git log -1 --format='%H %ai' -- src/lib/contentPlaceholders.mjs -> 2026-08-16, predates this stream entirely"
  - claim: all-gates-green-after-both-fix-passes
    state: SHIPPED
    commit: profrod-site@UNCOMMITTED
    check: "make images-check -> all 5 gates pass, check-social-cards now scans 12 (was 7); npx astro check -> 0 errors, 0 warnings; npx vitest run -> 17 files, 148/148 pass; node scripts/content-lint/index.mjs --all -> 166 files, all pass their floor. All four run AFTER both the initial RULING-059 resize AND the title-autofit bugfix, not just before it."
    gate: "the exact four commands named in both spawn messages this session, re-run in full after the second (bugfix) pass, not just after the first"
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by; YAML: a ledger item's second, different gate key renamed gate_also, value unchanged"
---
<!-- >>> [FROM: social-cards] [TO: MASTER (profrod-site)] -->

# SOCIAL-CARDS SOW-2: thumbnail-legibility resize + all-four-collection scope, with a real mid-rev bugfix

Supersedes SOW-1's template and scope per RULING-059, which supersedes RULING-058 in full.
RULING-059 §2a/2b/2e carry forward unchanged (Python+Pillow, committed-artifact, output path);
§2c scope now covers courses+lab+videos+stack; §2d proportions change (smaller headshot,
larger title, much larger url mark). Read RULING-059 in full before touching any code.

This rev also documents and fixes a REAL bug the operator caught by direct visual comparison
of two shipped cards mid-session — recorded honestly in §2 below rather than folded silently
into "the resize," because it was a genuine algorithm defect, not a proportion tuning choice.

## 0 — Boot

`zeo --locate social-cards`: chain dir confirmed, 2 files present after this filing (SOW-1
n:1, this filing n:2, supersedes:1). Read `RULING-059-social-card-thumbnail-legibility-and-
full-collection-scope.md` in full before writing any code, per the coordinator's explicit
instruction. Execution model per RULING-206: AGENT — this is Claude Code, commands run
directly.

## 1 — RULING-059 §2d resize, what changed numerically

- **Headshot: 55-65% of canvas height (RULING-058) -> 28-35% (RULING-059).** Shipped value:
  `HEADSHOT_HEIGHT_FRACTION = 0.32` (within the ruled 28-35% band). Same right-align/bottom-
  anchor/bleed-off-frame framing — only the size constant changed, per the ruling's explicit
  "framing choice is kept" instruction. Bleed offsets scaled down proportionally
  (`HEADSHOT_RIGHT_BLEED` -60->-22, `HEADSHOT_BOTTOM_BLEED` -40->-14) since a smaller pasted
  image needs less absolute-pixel bleed to read as bleeding off the same relative amount.
- **Title: font ceiling 66pt (RULING-058 shipped value, measured from the prior rev) -> 116pt
  ceiling** in the resize pass; the FITTING ALGORITHM itself was also rewritten mid-rev (§2
  below) after the ceiling-alone fix was shown insufficient for long titles.
- **URL mark: 26pt fixed (RULING-058, "small... signature mark") -> 60pt fixed.** Two real
  iterations, both verified by the required downscale test, not asserted: 44pt was rendered,
  downscaled to 300px, and viewed — judged MARGINAL (legible under close inspection, but
  visibly the dimmest/smallest element in the frame, the same class of failure as the
  operator's original complaint, just less severe). Raised to 60pt, re-rendered, re-downscaled,
  re-viewed — judged confidently legible, not crowding the headshot, across 5 sampled cards.
  Not rounded up to "fixed" at the first pass that merely improved on the original.

## 2 — A real bug found mid-rev, not a tuning choice: title auto-fit was NOT actually maximizing

The coordinator relayed a direct operator comparison (`transformation-tracker-with-claude-code
.webp`, 56 chars, vs `design-to-code-handoff.webp`, 34 chars) after this rev's first resize
pass had already shipped its files to the working tree. Confirmed the report myself by viewing
both: the 56-char title rendered visibly smaller than the 34-char one AND left roughly half its
420px-tall title box as dead space below the text — not fitting-small-because-it-has-to, but
fitting-small-and-then-wasting-the-room-it-earned.

**Root cause, found by reading `fit_title` directly (not guessed):** the function stepped DOWN
through a coarse 8-value size ladder (108/96/84/74/64/56/48/42) and returned the FIRST size
whose wrapped block cleared two checks (`<=3 lines`, `block_h <= box_h`). For a long title,
WIDTH is the binding constraint — more words means more wrapping — and that constraint gets
satisfied at a size well below what the HEIGHT budget would separately allow. "First size that
clears both checks, scanning downward" is not the same claim as "the largest size that fits,"
and the two only coincide when the ladder happens to be fine-grained exactly at the fitting
boundary — which an 8-value ladder is not, structurally. `draw_title` compounded this visually
by pinning to a fixed top margin with no vertical centering, so the resulting small block read
as "trapped in a fixed container" — the operator's own diagnosis, and correct.

**Fix, in `scripts/social_card.py`:**
- `fit_title` now scans a fine-grained 2pt-step range from `TITLE_FONT_SIZE_MAX=116` down to
  `TITLE_FONT_SIZE_MIN=34` (replacing the 8-value ladder entirely) and still returns the first
  size found scanning downward — but because the scan is now fine-grained rather than sparse,
  "first found, scanning from the ceiling down" and "largest that fits" are now the same claim
  in practice, closing the actual gap.
- `draw_title` now vertically centers the wrapped block within `TITLE_BOX_H`
  (`extra = max(0, TITLE_BOX_H - block_h); y = TITLE_MARGIN_TOP + extra // 2`) rather than
  pinning to a fixed top margin — a secondary, layout-only fix: it makes whatever size IS
  chosen look intentional, it does not by itself solve the sizing problem (recorded distinctly
  per the coordinator's own note that centering alone doesn't fix the size).

**Verification, against the TRUE extremes across all four collections (not courses alone):**
measured every real title/name across courses+lab+videos+stack this session. True shortest:
**"Claude Code"** (11 chars, `stack/claude-code`) — shorter than any course title. True
longest: **"The 12-Week Transformation Tracker, Run on Claude Code"** (56 chars,
`courses/transformation-tracker-with-claude-code`) — the exact title the operator flagged.
Both re-rendered after the fix and viewed side by side with the Read tool. Honest comparative
judgment: `claude-code.webp` is obviously easier to read — it is 11 characters in the same box
a 56-character title has to fit into, and rendering it larger per-character is the CORRECT
behavior, not a residual bug. `transformation-tracker-with-claude-code.webp` is now visibly
larger than its pre-fix render, vertically centered with the dead-space gap gone, and every
word is legible without strain — it reads as a legitimate citizen of the template, not a
degraded one, even though it is necessarily smaller per-character than an 11-char title in the
same box. Both re-tested via the mandatory 300px downscale
(`--downscale-preview claude-code`, `--downscale-preview transformation-tracker-with-claude-
code`): both legible at that width, including the url mark, confirming the centering/max-size
fix did not regress the url-mark legibility work from §1.

## 3 — RULING-059 §2c: extended to all four collections

New loaders in `scripts/social_card.py`, each matching ITS OWN collection's real frontmatter
shape (verified against real files and the real zod schemas/loaders this session, not
assumed uniform):

- `load_courses()` — unchanged from SOW-1: `content/courses/*/_course.md`, `slug:`/`title:`
  frontmatter fields.
- `load_workflows()` (backs the `/lab/` URL segment) — `content/workflows/*.md`. **Slug is NOT
  a frontmatter field on this collection** (confirmed: no `slug:` key in any real workflow
  file) — `src/data/workflows.ts`'s own `slugFromPath()` derives it from the filename stem, so
  this loader does the same (`md.stem`) rather than treating an absent `slug:` field as a
  skip-worthy error.
- `load_videos()` — `content/videos/*.md`, `slug:`/`title:` frontmatter, same shape as courses.
- `load_stack()` — `content/stack/*.md`, `slug:`/**`name:`** frontmatter — this collection's
  display-title field is `name`, not `title` (confirmed: `src/data/stack.ts` reads
  `name: String(data.name ?? "")`, and no `content/stack/*.md` file carries a `title:` key at
  all). Getting this wrong would have silently generated title-less cards for all three stack
  tools; caught by reading the real files before writing the loader, not after.

`uv run scripts/social_card.py` → `generated=12 already-current=0 scanned=12 (courses=7 lab=1
videos=1 stack=3)`. No schema change to any collection's zod shape, per RULING-059 §2c's
explicit instruction — every card is keyed by slug+title(or name) alone, exactly how courses
already worked.

`src/pages/lab/[slug].astro`, `src/pages/videos/[slug].astro`, `src/pages/stack/[slug].astro`
each gained `image={...}`, following `src/pages/courses/[slug].astro`'s already-shipped
pattern as instructed. `lab`'s file never looked up an individual workflow object before this
change (unlike videos/stack, which already did) — used `Astro.params.slug` directly rather
than adding an unrequested lookup, keeping the edit to the one line the ruling's write-set
authorizes.

## 4 — Crawler-facing check: courses re-confirmed; lab/videos/stack honestly not live yet

`npm run build` → 199 pages. `dist/courses/*/index.html` re-checked for all 7 courses: every
`og:image` meta tag still points at its own `/social/<slug>.webp`, unaffected by this rev.

**Real finding, not glossed over:** `dist/lab`, `dist/videos`, `dist/stack` each contain ONLY
their own `index.html` — zero detail-page subdirectories exist in the build output for any of
the three newly-wired collections. Root cause: `src/data/workflows.ts` / `videos.ts` /
`stack.ts` each filter their exported arrays through `src/lib/contentPlaceholders.mjs`
(RULING-034 — a section with nothing but placeholder content is not offered in navigation),
and **every real item currently on disk in these three collections is placeholder-marked**:
`content/workflows/design-to-code-handoff.md`'s body opens `*Placeholder. This workflow exists
so the route renders and the shape is visible.*`; all three `content/stack/*.md` bodies open
`*Placeholder entry.*`; `content/videos/cowork-first-session.md` carries
`videoUrl: "/placeholder.svg"`, the exact literal `isPlaceholderVideo()` checks for. Confirmed
pre-existing and untouched by this stream: `git log -1 -- src/lib/contentPlaceholders.mjs` →
2026-08-16, before either RULING-058 or RULING-059 existed; `git diff --stat` on that file, all
three `src/data/*.ts` loaders, and all six `content/{workflows,videos,stack}/*.md` files is
EMPTY.

This means the `image=` wiring is correct and inert-but-ready — it will take effect the moment
any of these three items is de-placeholdered, matching RULING-059 §2c's own "build for the
real schema regardless; content will grow" instruction — but there is currently no live
crawler-facing HTML for lab/videos/stack to grep, because nothing in those collections is
published at all, with or without a social card. Reported honestly rather than letting "wired"
imply "verified live in `dist/`" for these three. Would become a real, checkable claim the
moment content-readiness work (a different stream's scope, RULING-034) de-placeholders any one
item.

## 5 — An unrelated, real diff found in the working tree, not authored by this stream

`git status --short` this session also showed `content/config/profrod.brand.yaml` and
`scripts/check-fonts.sh` as modified, plus four new `vendor/fonts/Fraunces-*` files untracked —
none of which this stream opened, edited, or has in its write-set. Read both diffs: they belong
to a `fonts-fraunces-routed-gothic` stream (named directly in `check-fonts.sh`'s own updated
header comment) adding a second vendored font family and generalizing the font-manifest
checker to loop every `vendor/fonts/*.manifest` rather than one hardcoded path. This is a
different, concurrent stream's real work landing in this shared working tree (matches the
charter's own earlier session note about a shared-machine, multi-peer-session environment) —
recorded here so Master does not mistake it for something this stream did, and so it is not
silently reverted or folded into this rev's own diff. Not touched, not reverted, not claimed.

## 6 — Gate status, all re-run after BOTH the resize pass and the bugfix pass

- `make images-check` (5 gates) → all green; `check-social-cards` now scans 12 items (was 7
  under SOW-1).
- `npx astro check` → 0 errors, 0 warnings.
- `npx vitest run` → 17 files, 148/148 pass.
- `node scripts/content-lint/index.mjs --all` → 166 files, all pass their floor.
- `npm run build` → 199 pages, clean.

## 7 — Generated artifacts for Master's review (uncommitted, per instruction)

All 12 `public/social/*.webp`, regenerated under the final (post-bugfix) template — the
RULING-058-proportioned and the first-pass RULING-059 files were deleted before each
regeneration, per both rulings' "don't leave two proportions live side by side" instruction:

`agentic-workflows-with-claude.webp`, `claude-code-for-business.webp`,
`tools-memory-and-multi-agent-systems.webp`, `transformation-tracker-with-claude-code.webp`,
`two-architectures.webp`, `voice-agents-not-chatbots.webp`, `why-agents-fail.webp` (courses, 7)
· `design-to-code-handoff.webp` (lab, 1) · `cowork-first-session.webp` (videos, 1) ·
`anthropic-models.webp`, `claude-code.webp`, `claude-cowork.webp` (stack, 3).

Diagnostic `*.preview-300w.png` downscale-test files were generated during verification and
DELETED before finishing — they are not part of the deliverable, only the verification method.

**Left uncommitted**, per instruction: `Makefile`, `scripts/social_card.py`,
`src/pages/{courses,lab,videos,stack}/[slug].astro`, and all 12 `public/social/*.webp` are
present in the working tree, unstaged, for Master's review.

## 8 — Carry-forward / restaufwand

**restaufwand: 1** — lab/videos/stack detail pages do not exist in the live build yet because
their content is placeholder-gated (RULING-034), a different stream's scope. The moment any one
item is de-placeholdered, its social card and `image=` wiring are already correct and ready;
the crawler-facing check from §4 should be re-run at that point to convert this from "wired,
verified inert" to "wired, verified live," not re-derived from scratch.

**Channel audit:** no ruling-request opened this rev. The mid-rev bugfix (§2) was surfaced by
the coordinator relaying a direct operator visual finding, not something this stream needed to
escalate — it was a concrete, locally-diagnosable code defect with a clear fix, verified by the
same downscale-render discipline RULING-059 §2d already mandated, not a design ambiguity.

— social-cards, 2026-08-18
