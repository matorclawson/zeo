---
sow: slides
project: profrod-site
rev: g
n: 7
schema_rev: 17
created: 2026-08-07
updated: 2026-08-07
supersedes: f
status: SHIPPED
lifecycle: DECISION-RECORD
incarnation: bb891ee3
resume_cost: 19
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site-slides
branch: feat/slides
last_host: matormini-01
last_head_sow_repo: 2f114c053c155c7da67d547c85fb9838c80632bb
last_head_work_repo: 3024aa513b22466493c4d7929cfb4a59691926d7
issue_first: true
done_when: "cd /Users/rodbot/code/profrodai/profrod-site-slides && make verify -> exits 0, ends '✓ verify complete — safe to deploy' AND git log --oneline -1 -- content/courses/claude-code-for-business == 3024aa5"
restaufwand: 2
ledger:
  - claim: claude-code-for-business-course-lands
    state: SHIPPED
    commit: profrod-site@3024aa5
    check: "cd profrod-site-slides && make verify -> full 6-stage run (boundary, gates, lint, typecheck, test, build), ends '✓ verify complete — safe to deploy'; content-collections built 9 collections / 54 documents; grep -c '\"claude-code-for-business\"' .content-collections/generated/allCourseLessons.js -> 6, one per lesson, schema-validated (a zod violation on courses/courseLessons would have failed typecheck/build, not passed silently)"
  - claim: source-deck-version-drift-flagged-not-blocking
    state: FINDING
    commit: self
    check: "wc -l /Users/rodbot/code/ducktyper-ai/quackslides/weeks/claude-code-business/{slides_v1.md,slides.md} -> 858 / 1618. slides_v1.md matches SLIDES-SOW-6's exact measurement byte-for-byte: 858 lines, grep -cx -- '---' -> 31, grep -c '^<!--' -> 66, and its narration timing markers land exactly on 10/18/31/48/59/69. The canonical slides.md path was rewritten by quackslides commit d3e360c4 at 2026-07-09T08:43:11+01:00 (the morning of the July 9 TUM delivery, hours before it); git diff / git status on slides.md shows zero uncommitted drift, so today's canonical file is genuinely a different, longer (roughly-doubled), later-edited deck than the one SOW-6 measured, not a stale read on my part"
requested_by: "unknown - pre-schema prose"
resolved_by: "ruling: 044"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by,resolved_by"
---

# SOW - `slides` Rev g - the course lands, and a source-version drift is flagged (not blocking)

## 0. Where this stream is

`RULING-043` unblocked this stream: the `profrod-site` worktree exists, verified at
`feat/slides`, base `9a6fc0b` (three commits newer than `SLIDES-SOW-6`'s cited `b085efe` —
confirmed below, §1). This rev does the write `SOW-6 §5` scoped — `content/` only, one
`_course.md` and six lesson files — runs the gate, and reports the real result.

**One thing this rev found that `SOW-6` couldn't have known: the source deck it measured
has since been superseded at its own canonical path**, by an edit that predates `SOW-6`
by a month but that `SOW-6`'s own numbers don't match. Full account at §2. **It does not
block the write** — the exact bytes `SOW-6` measured are still on disk under a different
name, and this stream used them. It is flagged because a future reader (Master, `build`,
or a successor migrating the next deck) needs to know the canonical path moved.

## 1. Base verification (the discrepancy the brief pre-reported)

Measured in the worktree:

    /Users/rodbot/code/profrodai/profrod-site-slides   branch feat/slides   HEAD 9a6fc0b
    git merge-base --is-ancestor HEAD origin/main       -> true (HEAD == origin/main)
    git log --oneline -5:
      9a6fc0b merge build: the webp conversion at 52MB to 3MB with its alpha gate, and the
              unwired prerender script parked in a ref
      7b5481d add the per-route prerender script, unwired and held
      94fd2f5 convert raster-wrapped SVG assets to RGBA WebP via uv and Pillow, gate the
              conversion inside make verify, and run it as a pre-commit hook
      b085efe Claude Code seat config for this repo   <- SLIDES-SOW-6's cited base
      9209817 author the ZEO Theory lineage piece per copy SOW-1

**Confirmed exactly as `RULING-043 §2` described it**: three commits newer than `SOW-6`'s
`b085efe` — the webp conversion, the parked prerender script, and their merge. Nothing
else differs from the ritual: `content/` present, `Makefile` present, `node_modules`
absent before this stream's own install (§3).

## 2. The source-deck finding — real, grounded, not a re-derivation

Before writing, this stream read `claude-code-business/slides.md` at the path `SOW-6 §1`
names, to pull the actual narration text for the six lessons. **The file at that path is
1618 lines** — not the 858 `SOW-6` measured. `git diff`/`git status` on it in the
`quackslides` repo show **zero drift**: the working tree matches its last commit exactly,
so this isn't a stale read on this stream's part. `git log --all -- .../slides.md` shows
two commits: `d08869c` (2026-07-08 20:53, 858 lines — **byte-identical to `SOW-6`'s
numbers**) and `d3e360c` (2026-07-09 08:43, 1618 lines — the version live at the path
today). The second commit lands **the morning of the July 9 delivery**, hours before the
TUM Chair session the deck credits itself to — almost certainly the final edit pass, not
noise.

**The exact bytes `SOW-6` measured are not lost.** The `quackslides` repo also carries
`slides_v1.md` (858 lines) and `slides_v3.md` (1290 lines) alongside the current
`slides.md`. `slides_v1.md` matches `SOW-6 §1`'s numbers exactly — 858 lines, 31 `---`
delimiters, 66 comment blocks — and its timing markers land precisely on `SOW-6 §2`'s
boundaries (10/18/31/48/59/69). **Positive control: this confirms `SOW-6`'s measurement
was real, not hallucinated — it measured a real prior state of the file, one that has
since been archived under a different name while the canonical path moved on.**

**What this stream did with that:** wrote the six lessons from `slides_v1.md`, matching
`SOW-6 §2`'s fixed lesson boundaries and content exactly, per this stream's own
instruction not to re-derive the method (`SOW-6 §7`). It did **not** re-derive against
the current, longer `slides.md` — that would be unilaterally redoing `SOW-1`/`SOW-6`'s
analytical work, which is not this rev's call. **Flagged, not resolved:** whether the
July 8 draft (`SOW-6`'s basis, matching the archived `slides_v1.md`) or the July 9
final (the current canonical `slides.md`) is the deck this migration should represent is
an open question for Master — it does not change anything already written, and every
number/date above is measured, not assumed (`wc -l`, `git log`, `git diff`, `grep` — all
run and pasted, per `CLAUDE.md §3`).

## 3. Install

`node_modules` was absent on arrival (Master deliberately did not run it — `RULING-043
§2`, lane boundary). `npm ci` run inside the worktree: **721 packages, clean, 0 errors**
(6 npm-audit advisories reported, all pre-existing dependency advisories unrelated to
this stream's change, not investigated — out of scope).

## 4. What was written

`content/courses/claude-code-for-business/`:
- `_course.md` — `id: 2` (existing course holds `id: 1`), `slug:
  "claude-code-for-business"`, `lessons: 6`, `students: 0`, `rating: 0` (carried as the
  existing course does, per `SOW-6 §6`, pending `build`'s schema change at `SOW-6 §4(a)`),
  `duration: "17 min read"` (basis below).
- `lessons/01-chatbot-to-coworker.md` through `06-demo-vs-production-the-five-checks-and-monday-morning.md`
  — six lessons, one per `SOW-6 §2` segment, prose (not slide-bullet dumps) translating
  the narration per `SOW-6 §3`'s method: the argument and worked demos carry, room
  scaffolding (`[CO-HOST NAME]`, chat polls, "read the room out loud", run-sheet camera
  directions) drops. Attribution carries per `SOW-6 §3` / `RULING-017 §3(b)`: the
  Anthropic "Agentic coding and persistent returns to expertise" study (~400,000
  sessions, novice ~15%, expert ~33%) is credited by name in lesson 01; the Gartner
  40%-by-2027 figure and the Bitkom 41%/17% figure are credited by name in their
  respective lessons. No fabricated numbers introduced beyond what the source narration
  states (`RULING-007 §2` FORK 4).

**Duration basis, stated per `SOW-6 §2`'s instruction not to emit a number with no
ground:** reading duration is derived, not copied from delivered length. Measured word
count per lesson body (frontmatter excluded) against 200 words/minute silent-reading
convention, rounded up to the nearest minute:

    01  538 words -> 3 min      04  561 words -> 3 min
    02  691 words -> 4 min      05  352 words -> 2 min
    03  495 words -> 3 min      06  602 words -> 4 min
    total 3239 words -> course duration ceil(3239/200) = 17 min read

(Per-lesson minutes sum to 19; the course-level figure uses the raw word total rather
than the sum of roundings — stated so the arithmetic is checkable, not just asserted.)

**No `src/`, no config, no schema edit** — `content-collections.ts` was read (to confirm
the exact required fields) and not touched, matching the scope fence `SOW-6 §5` set and
`RULING-027 §1` assigns to `build`.

## 5. The gate — real, full-depth, run to completion

`make verify` in the worktree, all 6 stages, pasted in full to
`/private/tmp/.../slides-verify-1.log` (499 lines) and read back start to end — not
grepped for expected-failure markers only (`CLAUDE.md §6` full-log enumeration):

    [1/6] boundary   -> ✓ boundary intact
    [2/6] gates      -> check-vendor SKIP (ducktyper source repo absent on this host —
                         pre-existing, unrelated to this change, manifest is the record)
                         check-fonts OK (10/10 sha256 match); image conversions OK
    [3/6] lint       -> clean (zero-warning gate, no output = no warnings)
    [4/6] typecheck  -> tsc -p tsconfig.app.json --noEmit, clean
    [5/6] test       -> vitest: 1 file, 1 test, passed
    [6/6] build      -> vite build, 5072 modules, dist/ written
    -> "✓ verify complete — safe to deploy"

**Full-log grep for `error|fail|✗|✘` (case-insensitive, whole 499-line log, not just the
tail): zero matches.** The only warning is Vite's pre-existing >500kB chunk-size notice
on vendored syntax-highlighting/diagram libraries — unrelated to this stream's 7 files.

**Behavioral confirmation the content was actually validated, not just present**
(`CLAUDE.md §6` Level-4 trace): `grep -c '"claude-code-for-business"'
.content-collections/generated/allCourseLessons.js` → **6** — one hit per lesson file,
meaning content-collections' zod schema accepted all six `courseLessons` records (a
schema violation fails `typecheck`/`build`, not silently passes). This is the gate
proving behavior, not `ls`/`test -f` proving presence.

## 6. Commits

**`profrod-site` (`feat/slides`), 7 files, pathspec-explicit, per-seat identity, NOT
pushed** (Master pushes branches — `CLAUDE.md §4`/brief):

    git diff --cached --name-only  (pre-commit, pasted above the commit block):
      content/courses/claude-code-for-business/_course.md
      content/courses/claude-code-for-business/lessons/01-chatbot-to-coworker.md
      content/courses/claude-code-for-business/lessons/02-the-five-practices-framed.md
      content/courses/claude-code-for-business/lessons/03-demo-two-spreadsheets-that-dont-match.md
      content/courses/claude-code-for-business/lessons/04-demo-contract-folder-to-renewals-tracker.md
      content/courses/claude-code-for-business/lessons/05-demo-the-monthly-report-that-writes-itself.md
      content/courses/claude-code-for-business/lessons/06-demo-vs-production-the-five-checks-and-monday-morning.md
    GIT_AUTHOR_NAME="slides (stream)" GIT_COMMITTER_NAME="slides (stream)" git commit ...
    -> 3024aa513b22466493c4d7929cfb4a59691926d7 (author: slides (stream); no git config mutated)
    git status --short  (post-commit): clean on the 7 files (one pre-existing unrelated
      untracked file, tools/stream-instruments/session-costs.jsonl, left untouched —
      not this stream's)

**`profrodai/org` (`main`), concurrency-checked per `RULING-038` A4** (content-addressed,
not position): `HEAD` before this filing was `2f114c0` (`RULING-043`); `git fetch origin`
returned nothing new. This SOW commits by explicit pathspec after this file is written.

## 7. `SOW-6`'s stale `work_worktree:` corrected here

`SOW-6` carries `work_worktree: /Users/riverar/repos/profrodai/profrodai/org` — a path on
the retired `ENG-UK-0006` host. `SOW-6` is landed and append-only and is **not** edited
(`CLAUDE.md §5`). This rev's own identity block above states the real, verified path:
`sow_worktree: /Users/rodbot/code/profrodai/org`, `work_repo: profrod-site`,
`work_worktree: /Users/rodbot/code/profrodai/profrod-site-slides`.

## 8. What's left (`restaufwand: 2`, own unit = named open items)

1. **The source-version ruling (§2).** Whether the July 8 draft (`slides_v1.md`, what
   this migration used) or the July 9 final (current `slides.md`) should be the deck of
   record — affects only whether these six lessons get revised, not whether they exist.
2. **`SOW-6 §4`'s two schema findings, still `build`'s to execute** — the `students`/
   `rating` non-optional fields (`RULING-007 §2` FORK 4 concern: they render `0` today)
   and the missing `sourceDeck` provenance field on `courseLessons`. Unchanged by this
   rev; recorded again only so this SOW is self-contained for a reader who hasn't seen
   `SOW-6`.

Not counted as `restaufwand` (scope, not backlog): the five other shape families
`SOW-1 §3` names as future migration candidates — those are the stream's charter, not
this rev's unfinished work.

## Channel audit

All decisions/ruling-requests this session are filed in the SOW chain: **yes** — the
source-version question (§2, §8.1) is filed here, not left in chat.
