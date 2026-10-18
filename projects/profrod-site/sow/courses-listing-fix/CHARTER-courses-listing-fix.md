# CHARTER - courses-listing-fix (profrod-site)
> Created: 2026-08-18 · Status: PROPOSED, filed retroactively alongside the shipped fix ·
> Authority when cut: the profrodai Master
> Requested by: the operator, 2026-08-18, directly: `/courses` renders completely blank — the
> level-filter pills show correct counts but zero course cards appear anywhere. Urgent priority,
> production bug. Fix first, charter it properly after, per the operator's own instruction this
> session ("file one yourself as part of this work, since it's a genuine production bug, not a
> design question needing Master's judgment call first — the fix target is unambiguous: the page
> must show its cards").

## THE BUG, CONFIRMED BY ROOT CAUSE, NOT SYMPTOM

Real Playwright screenshot at 1440×1200 full-page against a live `astro dev` server
(`localhost:8081`, port 8080 was in use) reproduced a browser console error on `/courses`:

```
Encountered two children with the same key, `%s`. Keys should be unique so that components
maintain their identity across updates. ... 6
```

**This session's own first screenshot did NOT show a fully blank grid** — 9 cards rendered, with
"Voice Agents, Not Chatbots" (course `id: 6`) duplicated in place of a missing 9th distinct
course, consistent with the literal `6` in the console error (React's duplicate-key warning
fires per colliding key, and `key={course.id}` in `src/views/Courses.tsx:142` collided at `6`).
Whether an earlier build/React-version combination bailed out to a fully blank grid on the same
underlying defect was not independently re-confirmed — the mechanism traced below explains the
console error and the visible duplication either way, and is the same defect regardless of which
visual symptom a given session hit.

**Root cause**: `src/data/courses.ts`'s `courseModules`/`lessonModules` `import.meta.glob(...)`
calls used the unguarded recursive pattern `"../../content/courses/**/_course.md"` (and the
lessons equivalent), which also matches files under `content/courses/_staging/` — an
in-progress authoring workspace. `content/courses/_staging/voice-agents-not-chatbots/_course.md`
carries the SAME `id: 6` as the later-published `content/courses/voice-agents-not-chatbots/
_course.md` (confirmed: `git log --diff-filter=A` shows the staged draft landed at commit
`169a678`, well before the ZEO ITAM course this session's bug report initially suspected and
ruled out). The eager glob read both files, `assembleCourse` produced two `Course` objects both
with `id: 6`, and `Courses.tsx`'s `.map((course) => <CourseSyllabusCard key={course.id} .../>)`
collided on that key.

**This is a re-derivation of an ALREADY-RULED exclusion, just missed in one file.**
`src/content.config.ts`'s `courses` and `courseLessons` `defineCollection` loaders already
carry `pattern: ["**/_course.md", "!_staging/**"]` / `["**/lessons/*.md", "!_staging/**"]`,
with an inline comment naming the ground directly: `RULING-049(c)`, "course-migration's staging
path." `src/data/courses.ts` is a SEPARATE loader — a `import.meta.glob`-based eager reader for
the React island, not Astro's `getCollection` — and was never given the same exclusion when
`_staging/` was introduced (commit `bb9fbf5`, "stage: Course A deck-split + thematic regroup").
`npx astro check` stayed clean throughout because Astro's own content-collection typecheck never
saw the duplicate — only the separate, unguarded glob did.

**Why counts were right while cards were wrong/duplicated**: `computeCourseStats` in
`Courses.tsx` sums whatever is in the `courses` array with no dedup — a duplicate `id: 6` still
counts once per array entry, so `Intermediate (6)` (pre-fix) was arithmetically consistent with
9 total entries even though one was a duplicate, not a distinct 9th course. The counts were never
"correct" in the sense of reflecting 9 real courses — they were internally consistent with a
9-entry array that in fact held 8 real courses plus one duplicate.

## THE FIX

`src/data/courses.ts`: both `import.meta.glob` calls changed from a single string pattern to an
array with a negative-match second entry, matching Vite's documented multi-pattern glob syntax
(confirmed against `node_modules/vite/types/importGlob.d.ts` — this Vite version has no separate
`ignore:` option, so the exclusion must be a `"!...")` pattern in the glob array itself, same
mechanism `content.config.ts`'s `glob()` loader already uses):

```ts
const courseModules = import.meta.glob(
  ["../../content/courses/**/_course.md", "!../../content/courses/_staging/**"],
  { eager: true, query: "?raw", import: "default" },
) as Record<string, string>;
```
(and the same pattern for `lessonModules`).

Verified after fix: 8 unique courses render, zero console errors, `All (8)` / `Beginner (3)` /
`Intermediate (5)` / `Advanced (0)` (3+5=8, consistent with 8 REAL distinct courses this time),
level-filter transition tested live (clicking "Intermediate" renders exactly 5 unique cards, no
duplicates, no console error). A course detail page (`/courses/voice-agents-not-chatbots`) was
checked and found unaffected both before and after — it reads via `getCourseBySlug`, which reads
the same now-fixed `courses` array, and was never observed duplicating content since a detail
page renders one slug's data regardless of how many array entries share an id (it takes the
first match).

## WRITE-SET

`src/data/courses.ts` only — a two-call, four-line diff. No other file needed a change; the
other seven `import.meta.glob` call sites in `src/data/*.ts` (`stackBuilder.ts`, `opensource.ts`,
`videos.ts`, `workflows.ts`, `stack.ts`, `articles.ts`, `notes.ts`) all use single-level `*`
globs, not recursive `**`, so none of them can reach into a `_staging/`-shaped subdirectory —
confirmed by grep, not assumed.

## DoD

`/courses` renders all real, distinct courses with zero React console errors, verified via real
Playwright screenshots (before showing the duplicate/error, after showing the clean render) —
not source-reading alone. Level-filter interaction re-verified live post-fix. A course detail
page confirmed unaffected. Full gate suite green (`astro check`, `vitest run`, `content-lint
--all`, `make images-check`). `profrod-site` left uncommitted for Master's review, per this
session's standing instruction. This charter + its SOW filed and self-linted in the org corpus.

## NOT THIS

Not a redesign of the course-listing UI or the `AnimatePresence`/`key={selectedLevel}` animation
pattern in `CourseGrid` — that mechanism was investigated as a possible contributor (per the
operator's own hypothesis) and found NOT to be the cause; it behaves correctly once the
underlying data array has no duplicate ids. Not a general audit of every `_staging/`-shaped
directory across the whole content tree — this charter's scope is the one glob pair in
`src/data/courses.ts` that lacked the exclusion `content.config.ts` already had; if a similar
gap exists elsewhere it was not found by this session's grep of all `import.meta.glob` call
sites (recorded above) and would need its own finding.
