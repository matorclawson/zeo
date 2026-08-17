---
sow: opensource-rework
n: 1
schema_rev: 17
project: profrod-site
status: PROGRESS
lifecycle: DECISION-RECORD
created: '2026-08-17'
updated: '2026-08-17'
genre: sow
done_when: "npx astro check exits 0 errors/0 warnings; npx vitest run passes all files;
  node scripts/content-lint/index.mjs content/opensource/*.md shows zero failures against
  the frontmatter-pack floor; a Playwright screenshot of /open-source at 1440px and 390px
  shows no text crossing a card's border and a persistent GitHub icon + repo-name string
  on every card — all four met this session, see s2-s5 below"
restaufwand: "0 code/content work. Master still needs to (a) view the screenshots and
  confirm the redesign lands to their taste (a visual/perceptual verdict this stream
  cannot rule on itself per doctrine's three-checkpoint list) and (b) commit — left
  uncommitted on explicit instruction, not an oversight."
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: rodbot
last_head_sow_repo: self
last_head_work_repo: 8a9eadc
requested_by: "Master (profrod-site), verbatim operator feedback relayed in spawn message"
---

# SOW-01: Open Source page: full rework, border-bleed root-cause fix, AI-writing pass

**Execution model: AGENT** (`RULING-038` — the corpus's own local ruling on this, not the
non-existent `RULING-206` a prior spawn message cited; `zeo --inbox` confirmed RULING-206 has no
file on disk before this SOW cites anything).

## Problem

The prior, never-committed `/open-source` build failed on sight. Operator's verbatim complaint,
seven clauses: (1) verbose, a giant text wall; (2) card text bled past a red vertical border line
— a real CSS bug, not a taste complaint; (3) not obviously a GitHub-repo listing; (4) hard to
navigate; (5) looks amateur; (6) copy reads AI-generated, `avoid-ai-writing` was not used; (7)
needs a full rework, not a spacing patch.

## Root cause of clause (2), diagnosed from a real screenshot before any fix

Started the dev server, confirmed `200` on `/open-source`, and used Playwright (driven from
inside this repo so `node_modules` resolved — `npx playwright` itself only exists in an `npx`
cache dir, not a local dependency, so the launch script imported it by absolute path) to capture
the page as actually rendered, per the `run` skill's browser-driven pattern (no project skill
named launching this app; no `chromium-cli` binary present, so the Playwright fallback was used
directly, matching what the skill prescribes when that tool is absent).

The original `RepoCard` stacked three text blocks (tagline, `description` body paragraph,
`receipt`) inside an `.index-card`-classed `<article>`. `.index-card` carries a **decorative**
`::before` pseudo-element — a fixed red vertical rule at `left: 2.15rem`, a library-index-card
motif shared by a dozen other components sitewide (`Workshops.tsx`, `About.tsx`,
`CourseSidebar.tsx`, etc.) — positioned with zero relationship to the card's own text padding.
The `receipt` paragraph *also* carried its own `border-l-2 border-primary/40` rule at a different
x-offset. Two unrelated red lines on one card, one of them decorative and one of them content,
crossing directly through dense italic prose whenever a card ran tall (which every card did,
carrying three paragraphs).

**Measured, not assumed**: `card.scrollWidth === card.clientWidth` and
`receipt.scrollWidth === receipt.clientWidth` for the reproduction card (`transformation-tracker`)
at 1440px — confirmed via `page.evaluate` in the running browser. There was **no actual horizontal
overflow** (`scrollWidth` never exceeded `clientWidth`); the "text bleeds past the line" reading
was a real visual-composition defect (an unrelated decorative rule crossing through a content
column it was never positioned against), not a text-overflow/`min-width:0` layout bug as the
spawn message's own hypothesis guessed. Fixing it meant not putting text-dense cards inside
`.index-card` at all here, rather than hunting for a CSS overflow property that wasn't the cause.

## Approach

Full rework, not a patch, per clause (7):

- **`src/views/OpenSource.tsx`** — replaced `RepoCard` entirely. Dropped the shared `.index-card`
  class and its colliding decorative rule for this component; built a self-contained card
  (`rounded-lg border border-foreground/10 bg-card p-4`) with **one** possible border rule, never
  two competing ones. Card body cut from three text blocks to two: a persistent
  `<Github />` icon (not hover-only — clause 3 demanded this) plus the repo name in
  `font-mono`, then the tagline, then a compact one-line footer (`language · receipt`,
  truncating with an ellipsis instead of ever crossing a border). The `description` body
  paragraph is no longer rendered on the card at all — it was the single largest contributor to
  the text-wall complaint and added no information the tagline didn't already carry for a
  scanning reader. Grid tightened `sm:grid-cols-2 lg:grid-cols-3` → adds `xl:grid-cols-4`, and a
  `nav` jump-list (`zeroemployeeorg (10) / profrodai (5) / RasaHQ (2)`) was added directly under
  the hero, addressing clause (4) for a 17-repo, 3-org page that had no way to jump between
  sections before.
- **Hero `subhead` and `ORG_NOTES`** rewritten short and plain (`ListingPageHero` prop, `OpenSource.tsx`
  module constants) — the prior subhead ended on an aphorism-formula clause ("...the only metric
  that survives contact with a recruiter's second question") the `avoid-ai-writing` skill's
  aphorism-formula rule flags on sight; replaced with a one-sentence, concrete subhead.
- **`content/opensource/*.md`** — loaded `avoid-ai-writing` explicitly and hand-audited every
  tagline, receipt, and body paragraph against it (P0/P1 tells first, plus a `grep` sweep for
  em dashes and the Tier-1/2 word list across all 17 files). Fixed five real hits: three
  standalone em dashes converted to commas/colons (`business-transformation-tracker.md`,
  `claude-code-101.md`, `transformation-tracker.md`), one triple-repeated "real X, real Y, real Z"
  intensifier-inflation pattern with a second em dash rewritten to name the tools directly instead
  (`why-voice-ai-agents-fail.md`), one "a real graduation lint" hollow-intensifier plus its own
  em dash rewritten to a concrete claim (`zero-employee.md`), and one em-dash-bracketed clause
  with a second hollow "real work" intensifier rewritten to plain prose (`zeocore.md`). Every
  `"actually"` instance found by a full-file grep was read in context and kept — each marks a
  genuine expectation-gap correction (the skill's own keep condition), not filler. No fabricated
  numbers introduced or existing ones altered, per `rod-register`'s no-invented-number rule.
  Mechanically re-verified with the repo's own `scoreAiWriting()` (`ai-writing-lint.mjs`) against
  all 17 files after the edits: **zero findings**, not just a clean manual read.
- Did **not** touch `scripts/content-lint/collections.mjs` or `rules/schema.mjs` — both were
  already modified by the prior (uncommitted) session to register the `opensource` collection
  type, and the required-field list (`slug, name, org, tagline, role, url`) was never changed by
  this rework, so no schema/test update was needed. Confirmed by re-running the existing 3
  opensource-specific tests in `content-lint.test.mjs` (all pass).

## Iteration discipline (per instructions, not skipped)

Three screenshot rounds, each looked at with the `Read` tool before proceeding, not inferred from
JSX: (1) original page — confirmed the text wall and diagnosed the border collision as described
above; (2) first rework pass — caught a second, self-introduced defect (the new `org/repo-name`
mono string truncated the repo name off entirely because the org prefix ate the width budget on
narrower cards, e.g. `zeroemployeeorg/t…`) from a cropped single-card screenshot, not a full-page
one; (3) final pass after dropping the org prefix from the card (org is already the section
header) — repo names render in full on every card checked. A fixed-position `nav`/avatar widget
visible in the stitched full-page screenshot was checked with `getComputedStyle` and confirmed to
be pre-existing site chrome (`position: fixed`, unrelated to this page's own layout), not a defect
introduced here.

## Done when

Met this session:

1. `npx astro check` → 387 files, 0 errors, 0 warnings, 134 hints (132 pre-existing per
   `CONTENT-QUALITY-SOW-9` + 2 new, both `'Github' is deprecated` on the same lucide-react
   brand-icon deprecation `StackTool.tsx` already carries unchanged elsewhere in this codebase —
   not a regression, an existing accepted pattern).
2. `npx vitest run` → 17 files, 148 tests, all pass (includes the 3 pre-existing opensource
   schema/classification tests, untouched and still green).
3. `node scripts/content-lint/index.mjs content/opensource/*.md` → 17/17 files clear their floor
   (40), scores 51-60 (avg 55), consistent with the sibling `stack/` collection's own baseline
   (48-53) measured the same session for comparison — not a regression against the established
   norm for this `frontmatter`-pack collection type.
4. `node scripts/content-lint/index.mjs --all` → 166/166 files pass, zero failures.
5. `npm run lint:ci` (`ESLINT_STRICT=1`, `--max-warnings=0`) → clean, after removing a scratch
   Playwright driver script (`scratchpad-screenshot.mjs`) this session wrote to the repo root and
   then deleted once no longer needed — caught by this same lint run before being left behind.
6. Screenshots at 1440px and 390px viewports confirm: no text crosses any card border; a
   persistent (non-hover) GitHub glyph plus a `repo-name` string renders on every card; the jump
   nav and org section headers are present and functional; the page's full-page screenshot height
   dropped from ~4934px to ~2924px pre-footer (roughly 41% shorter) carrying the same 17 repos.

## Screenshots (session-local, not committed — paths for Master's review)

- Original, before any change: `/private/tmp/claude-501/-Users-rodbot-code-profrodai-profrod-site/38e77ebb-2f56-4510-81c1-a180168435fc/scratchpad/opensource-before-full.png`
- Single-card crop of the original (border-bleed visible): `/private/tmp/claude-501/-Users-rodbot-code-profrodai-profrod-site/38e77ebb-2f56-4510-81c1-a180168435fc/scratchpad/opensource-card1.png`
- Final, desktop 1440px, full page: `/private/tmp/claude-501/-Users-rodbot-code-profrodai-profrod-site/38e77ebb-2f56-4510-81c1-a180168435fc/scratchpad/opensource-DONE-desktop.png`
- Final, mobile 390px, full page: `/private/tmp/claude-501/-Users-rodbot-code-profrodai-profrod-site/38e77ebb-2f56-4510-81c1-a180168435fc/scratchpad/opensource-DONE-mobile.png`
- Final, single-card crop (border fixed): `/private/tmp/claude-501/-Users-rodbot-code-profrodai-profrod-site/38e77ebb-2f56-4510-81c1-a180168435fc/scratchpad/opensource-v3-card.png`

These paths are under this session's scratchpad directory, not the repo — they will not survive
past this session/host. If Master's review happens on a different host or after cleanup, the
screenshots will need to be retaken (five-minute re-run: dev server + the same Playwright pattern
described above); the paths are recorded here for immediate same-session review only.

## Not done / explicitly out of scope this rev

- **Not committed**, per direct instruction — working tree left staged/uncommitted exactly as
  handed off (`git status --short` matches the file set named in the spawn brief, plus the five
  content edits and one component rewrite listed above; scratch file removed, nothing else
  touched).
- The `description` (body paragraph) field in `content/opensource/*.md` and
  `src/data/opensource.ts`'s loader were **left in place** (only the card's *rendering* of it was
  dropped) — removing the field itself would touch the loader, the schema's optional-field
  surface, and SEO description fallbacks with no clause of the complaint requiring it; cutting the
  render was sufficient and lower-risk than cutting the data model.
- The two-hint `Github`-icon deprecation was left as-is (see done_when item 1) as a judgment call
  consistent with existing codebase precedent, not escalated — a Master or later stream may still
  prefer the simpleicons.org swap lucide's own deprecation notice recommends, sitewide, as a
  separate pass.

## CHANNEL AUDIT

The redesign decisions (drop `.index-card`, cut to two text blocks, persistent icon, jump nav,
copy rewrites) are filed here, not asserted in chat. The one open item (Master's own visual
verdict) is named as `restaufwand`, not silently assumed passed.

**Blocks this rev:** none for the work itself. Commit is explicitly Master's act per instruction,
not a block on this stream.

— opensource-rework (profrod-site), 2026-08-17, AGENT execution model
