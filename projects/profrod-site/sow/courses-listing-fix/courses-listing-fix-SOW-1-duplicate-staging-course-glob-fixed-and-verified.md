---
sow: courses-listing-fix
n: 1
schema_rev: 17
project: profrod-site
status: SHIPPED
lifecycle: DESIGN-MEMO
created: '2026-08-18'
updated: '2026-08-18'
genre: sow
done_when: Real Playwright screenshot of /courses shows 8 unique course cards, zero
  React console errors; level-filter interaction re-verified live; a course detail
  page confirmed unaffected; full gate suite (astro check, vitest, content-lint, images-check)
  green; profrod-site tree left uncommitted for Master's review.
restaufwand: '0 — the fix is applied, verified live, and gate-clean. The only remaining
  act is Master reviewing and committing src/data/courses.ts in profrod-site; nothing
  else is owed by this stream.'
sow_repo: profrodai/org
work_repo: profrod-site
requested_by: 'the operator, 2026-08-18, directly: /courses renders completely blank
  in production, urgent priority, relayed via CHARTER-courses-listing-fix.md'
branch: main
last_head_work_repo: 477743d56b3b35f316552b61e00396a4047fee4c
sow_worktree: /Users/rodbot/code/profrodai/org
work_worktree: /Users/rodbot/code/profrodai/profrod-site
ledger:
  - claim: staging-course-glob-exclusion
    state: SHIPPED
    commit: none — uncommitted in profrod-site, per this session's standing instruction
      to leave profrod-site changes for Master's review (see prose §5); applied and
      verified live against the real dev server, not just source-read
    check: "npx astro check -> 389 files, 0 errors, 0 warnings; npx vitest run -> 18 files,
      153/153 pass; node scripts/content-lint/index.mjs --all -> 170 files, all pass floor;
      make images-check -> all gates green; real Playwright screenshot of localhost:8081/courses
      post-fix -> 8 unique article cards, zero console messages of type error, level-filter
      counts All(8)/Beginner(3)/Intermediate(5)/Advanced(0) consistent (3+5=8)"
    gate: "the four checks the charter named explicitly (astro check, vitest run,
      content-lint --all, images-check), run individually — not the full make verify
      superset (which also runs build/discovery/client-deps/js-budget/content-ready);
      named honestly rather than claimed against a contract not actually run"
---

<!-- >>> [FROM: courses-listing-fix] [TO: MASTER (profrod-site)] -->

# COURSES-LISTING-FIX SOW-1: duplicate-staging-course glob bug found and fixed, root cause was a missing exclusion an existing ruling already required elsewhere

Opens this stream at n:1. Charter filed this same session, read in full before any code was
written: `/Users/rodbot/code/profrodai/org/projects/profrod-site/sow/courses-listing-fix/
CHARTER-courses-listing-fix.md`.

## 0 — Boot

`sow-lint --locate courses-listing-fix` (run from inside `/Users/rodbot/code/profrodai/org`,
`ZEO_SOWS_ROOT` set): no chain dir existed — genuinely a new stream, matching the spawn
message. `sow-lint --inbox courses-listing-fix`: 0 documents, nothing open, nothing to cite.
`git status` in `profrod-site` at session start was clean on `main`, up to date with
`origin/main`. Execution model per RULING-206: AGENT, commands run directly, no permission
prompts expected for routine tool use under this session's bypass mode.

## 1 — Reproduced live, before touching any code

Started the real dev server (`npm run dev`, which bound port 8081 since 8080 was already in
use by another process) and drove it with a real Playwright (1.62.1, installed fresh into the
scratchpad since this repo carries no Playwright dependency of its own) instance at a
1440×1200 viewport, console listeners attached before navigation.

**First real screenshot** (`scratchpad/courses-before.png`) showed the hero, the correctly-
counted level-filter pills (`All (9)`, `Beginner (3)`, `Intermediate (6)`, `Advanced (0)`),
and 9 course cards — **not** a fully blank grid, but "Voice Agents, Not Chatbots" rendered
twice (once as the 1st card, again as the 7th), with every other title distinct. Console
carried exactly the reported error, literal `6` at the end.

This is a materially different visual symptom than "completely BLANK grid" as first reported,
named here rather than silently reconciled — see the charter's own honest framing of this gap.
The mechanism traced below (a real duplicate `Course` object with `id: 6`) explains both the
console error and the visible duplication I actually observed; it is the same underlying
defect either way, and nothing in the investigation depended on which visual symptom fired.

## 2 — Root cause, traced to the actual file, not guessed

`src/views/Courses.tsx:142`'s `key={course.id}` was the proximate collision site, but the
`course.id` values themselves were traced upstream. `content/courses/*/_course.md` (8
directories, 8 files) all carry unique `id: 1`-`8` — confirmed by grep, matching the charter's
prior ruling-out of the ZEO ITAM course as the cause. The duplicate was NOT in the published
content tree.

Found by listing `content/courses/` with `find`, not `ls -d` alone (which would have hidden
it if I'd only checked visible top-level dirs by memory): a NINTH directory,
`content/courses/_staging/`, holding `voice-agents-not-chatbots/_course.md` — an in-progress
authoring-workspace copy, frontmatter identical in its `id:` field (`id: 6`) to the later-
published `content/courses/voice-agents-not-chatbots/_course.md`. `git log --diff-filter=A`
on the staged file traces to commit `169a678` ("Course E: draft _course.md for
voice-agents-not-chatbots"), well before today's ZEO ITAM commit.

`src/data/courses.ts:117` and `:123` build `courseModules`/`lessonModules` via
`import.meta.glob("../../content/courses/**/_course.md", {...})` — a recursive `**` pattern
that also matches the nested `_staging/voice-agents-not-chatbots/_course.md`. The eager glob
read both files; `assembleCourse` produced two `Course` objects both `id: 6`; React's
`.map()` in `Courses.tsx` collided.

**This gap was already ruled and fixed once, just not everywhere.**
`src/content.config.ts:106` and `:153` (the `courses`/`courseLessons` `defineCollection`
loaders used by Astro's own SSG path) already carry `pattern: ["**/_course.md",
"!_staging/**"]`, with an inline comment citing the ground directly: *"'!_staging/**' excludes
in-progress course scaffolds (course-migration's staging path, RULING-049(c))... content-lint
already exempts _staging/... this glob needed the same exemption."* `src/data/courses.ts` is a
SEPARATE loader — an eager `import.meta.glob` read for the React island, not
`getCollection` — and was never given the matching exclusion when `_staging/` was introduced
(`bb9fbf5`, "stage: Course A deck-split + thematic regroup"). `npx astro check` stayed green
throughout because Astro's own content-collection typecheck never touches this second,
unguarded loader.

**Why counts read correctly while cards didn't**: `computeCourseStats` in `Courses.tsx` sums
whatever is in the `courses` array with no dedup step. A duplicate `id: 6` entry still counts
once per array position, so `Intermediate (6)` (pre-fix) was arithmetically self-consistent
with a 9-entry array — it was never actually counting 9 *distinct* courses, just 9 array
entries, one of which duplicated another's identity. The counts-right/cards-wrong split the
charter's spawn message flagged as a clue was real and pointed exactly here: the render layer
(`key={course.id}`) is where a duplicate ID becomes visible; the count layer (`.length`/
`.filter().length`) never notices.

## 3 — Fix, four-line diff, one file

`src/data/courses.ts`: both `import.meta.glob` calls changed from a bare string pattern to a
two-element array carrying a negative-match exclusion, the same syntax `content.config.ts`'s
`glob()` loader already uses. Confirmed this is the correct Vite API for this repo's installed
version (not assumed): read `node_modules/vite/types/importGlob.d.ts` directly — this version
of `ImportGlobOptions` has no `ignore:` field, so an options-object `ignore` key (my first,
wrong attempt) silently does nothing; the negative-pattern-in-the-glob-array form is the real
mechanism.

```ts
const courseModules = import.meta.glob(
  ["../../content/courses/**/_course.md", "!../../content/courses/_staging/**"],
  { eager: true, query: "?raw", import: "default" },
) as Record<string, string>;

const lessonModules = import.meta.glob(
  ["../../content/courses/**/lessons/*.md", "!../../content/courses/_staging/**"],
  { eager: true, query: "?raw", import: "default" },
) as Record<string, string>;
```

**Checked all other `import.meta.glob` call sites in the codebase before declaring this the
complete fix**, not assumed narrow: `grep -rn "import.meta.glob" src/` found 10 total call
sites across `src/data/*.ts`. Of the other 8 (`stackBuilder.ts`, `opensource.ts`, `videos.ts`,
`workflows.ts`, `stack.ts` ×2, `articles.ts`, `notes.ts`), every one uses a single-level `*`
glob against its own content directory, not a recursive `**` — none of them can reach into a
`_staging/`-shaped subdirectory the way the courses loader's `**` pattern could. Only
`src/data/courses.ts` needed the fix.

## 4 — Verified live, after the fix, not just source-reading

Re-ran the same Playwright script against the same running dev server (Vite HMR picked up the
change; server was not restarted).

**`scratchpad/courses-after.png`**: 8 unique course cards, all real, distinct titles readable
(Agentic Coding with Cursor, Claude Code for Business, Tools/Memory and Multi-Agent Systems,
The 12-Week Transformation Tracker, Two Architectures, Voice Agents Not Chatbots [now once],
Why Agents Fail, ZEO ITAM · Autumn 2026). Level-filter pills now read `All (8)` /
`Beginner (3)` / `Intermediate (5)` / `Advanced (0)` — 3+5=8, consistent with 8 REAL distinct
courses this time (pre-fix, 3+6=9 was consistent with a 9-entry array holding only 8 real
courses). Console carried zero messages of type `error` (one pre-existing, unrelated `warning`
about an unrecognized `profrodVariant` string persisted across both runs — confirmed
pre-existing, not introduced by this fix, not in this stream's write-set).

**Level-filter interaction tested live**, not assumed from the count alone: clicked the
"Intermediate" pill via Playwright, waited for the `AnimatePresence` transition, re-screenshot
(`scratchpad/courses-filtered.png`) — exactly 5 unique cards (Tools/Memory, Voice Agents,
Two Architectures, Why Agents Fail, ZEO ITAM), no duplicates, no console error. This also
confirms the operator's own hypothesis (that `CourseGrid`'s `key={selectedLevel}` +
`AnimatePresence mode="wait"` might be contributing via a hydration-timing race) was NOT the
mechanism — the filter transition behaves correctly once the underlying `courses` array itself
has no duplicate ids; nothing about the animation layer needed touching.

## 5 — Course detail page checked, confirmed unaffected

Per the charter's explicit instruction, checked whether the same bug class reaches
`/courses/<slug>`. Screenshotted `/courses/voice-agents-not-chatbots`
(`scratchpad/course-detail.png`) both before and after the fix: renders correctly in both
states — full hero, "What You'll Learn," prerequisites, three-part syllabus, no duplication,
no console error. This tracks from the code, not just the screenshot: detail pages read via
`getCourseBySlug` (`src/data/courses.ts`, `courses.find((c) => c.slug === slug)`), which
returns the FIRST array match regardless of how many entries share an id/slug — so a duplicate
never became visible on a single-course detail view the way it did on the listing's `.map()`.

## 6 — Full write-set

`src/data/courses.ts` only — the two `import.meta.glob` calls, four lines of net diff (plus a
6-line code comment naming the mechanism and citing RULING-049(c) for a future reader). No
other file touched. `git diff --stat` in `profrod-site`:
```
 src/data/courses.ts | 29 +++++++++++++++++++++++------
 1 file changed, 23 insertions(+), 6 deletions(-)
```

## 7 — Gate status, all run this session after the fix

- `npx astro check` → 389 files, 0 errors, 0 warnings (134 pre-existing hints, unrelated to
  this change, same as this corpus's prior sessions' baseline).
- `npx vitest run` → 18 files, 153/153 pass, no new tests added this rev (the fix is a glob
  pattern change, not new application logic — no new unit-testable surface was created; the
  live Playwright verification above is this fix's actual proof, matching the charter's own
  "verify the artifact, not the source" standard).
- `node scripts/content-lint/index.mjs --all` → 170 files, avg 81, min 48 (above the 40 floor),
  all pass.
- `make images-check` → all 5 gates green (16:9 shape check, card/social size budget,
  per-item social-card freshness).

## 8 — Left uncommitted, per instruction

`git status --short` in `profrod-site`: one modified file (`src/data/courses.ts`), matching
§6's write-set exactly. Left uncommitted for Master's review, per this session's standing
instruction (same pattern as `content-agents`/`content-skills` streams this corpus already
carries — `commit: none — uncommitted in profrod-site` is an established, accepted ledger
form here, not a gap in this filing).

This org-corpus charter + SOW filing itself IS committed by this stream (documentation, not
product code, per the same standing instruction).

## 9 — Carry-forward / restaufwand

**restaufwand: 0.** The fix is narrow, applied, live-verified, and gate-clean. Nothing is
owed by this stream beyond Master reviewing and committing `src/data/courses.ts`. Two things
named for awareness, not as open work this stream owns:

1. The `_staging/` exclusion convention now exists in three places
   (`content.config.ts` ×2, `courses.ts` ×2) with the same comment lineage back to
   RULING-049(c) — a future new eager-glob call site in `src/data/*.ts` that reaches into
   `content/courses/` recursively should carry the same exclusion from the start. Not filed as
   a ruling since the existing convention already covers this (three call sites now correctly
   cite it); a fourth recurrence would be the bar for elevating it to a lint rule.
2. The charter's own framing gap (spawn message said "completely BLANK," this session's first
   real screenshot showed 9 cards with one duplicated) is named plainly in §1 above rather than
   silently smoothed over, per this corpus's `SELF-CORRECTION` discipline — it did not change
   the root-cause investigation or the fix, only the descriptive precision of what was actually
   observed.

**Channel audit**: no ruling-request opened this rev. The bug was fully root-caused and fixed
without needing escalation; nothing here fences any future direction.

— courses-listing-fix, 2026-08-18
